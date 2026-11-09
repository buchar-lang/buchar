; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.r = local_unnamed_addr global { ptr, [2 x ptr], { ptr }, i64 } zeroinitializer
@__bucle.src.1.q = local_unnamed_addr global { ptr, [2 x ptr], { ptr }, i64 } zeroinitializer
@__bucle.src.1.p = local_unnamed_addr global [2 x ptr] zeroinitializer
@__bucle.src.1.k = local_unnamed_addr global i64 0
@.str.lit.626 = private unnamed_addr constant [8 x i8] c"tagged \00", align 1
@.str.lit.673 = private unnamed_addr constant [8 x i8] c"caller \00", align 1
@.str.lit.42 = private unnamed_addr constant [7 x i8] c"field \00", align 1
@.str.lit.91 = private unnamed_addr constant [13 x i8] c"array field \00", align 1
@.str.lit.148 = private unnamed_addr constant [4 x i8] c"ner\00", align 1
@.str.lit.156 = private unnamed_addr constant [8 x i8] c"nested \00", align 1
@.str.lit.279 = private unnamed_addr constant [7 x i8] c"whole \00", align 1
@.str.lit.327 = private unnamed_addr constant [6 x i8] c"read \00", align 1
@.str.lit.381 = private unnamed_addr constant [7 x i8] c"const \00", align 1
@.str.lit.433 = private unnamed_addr constant [11 x i8] c"rewritten \00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.9 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.16 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.17 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.18 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.20 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.29 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.30 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !16
  store i16 25185, ptr %8, align 1
  %9 = load ptr, ptr %7, align 8, !tbaa !16
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2
  store i8 0, ptr %10, align 1, !tbaa !21
  store i64 2, ptr %6, align 8, !tbaa !22
  %11 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !16
  store i16 25699, ptr %13, align 1
  %14 = load ptr, ptr %12, align 8, !tbaa !16
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 2
  store i8 0, ptr %15, align 1, !tbaa !21
  store i64 2, ptr %11, align 8, !tbaa !22
  %16 = load i64, ptr %6, align 8, !tbaa !22
  %17 = add i64 %16, 2
  %18 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %17)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %20 = load ptr, ptr %19, align 8, !tbaa !16
  %21 = load ptr, ptr %7, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %20, ptr align 1 %21, i64 %16, i1 false)
  %22 = load ptr, ptr %19, align 8, !tbaa !16
  %23 = load ptr, ptr %12, align 8, !tbaa !16
  %24 = getelementptr inbounds i8, ptr %22, i64 %16
  %25 = load i16, ptr %23, align 1
  store i16 %25, ptr %24, align 1
  %26 = load ptr, ptr %19, align 8, !tbaa !16
  %27 = getelementptr inbounds i8, ptr %26, i64 %17
  store i8 0, ptr %27, align 1, !tbaa !21
  store i64 %17, ptr %18, align 8, !tbaa !22
  %hdr.i = getelementptr i8, ptr %18, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %28 = add i64 %rc.i, 1
  store i64 %28, ptr %hdr.i, align 8
  %29 = load ptr, ptr @__bucle.src.1.r, align 16
  %30 = icmp eq ptr %29, null
  br i1 %30, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
  %hdr.i57 = getelementptr i8, ptr %29, i64 -16
  %rc.i58 = load i64, ptr %hdr.i57, align 4
  %rc1.i = add i64 %rc.i58, -1
  store i64 %rc1.i, ptr %hdr.i57, align 4
  %31 = icmp eq i64 %rc1.i, 0
  br i1 %31, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %29, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %32 = add i32 %tid.i, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %34 = icmp eq ptr %desc.i, null
  br i1 %34, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %35 = icmp eq ptr %dtor.i, null
  br i1 %35, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %29)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i57)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  store ptr %18, ptr @__bucle.src.1.r, align 16
  %rc.i61 = load i64, ptr %hdr.i, align 4
  %rc1.i62 = add i64 %rc.i61, -1
  store i64 %rc1.i62, ptr %hdr.i, align 4
  %36 = icmp eq i64 %rc1.i62, 0
  br i1 %36, label %do_free.i63, label %bucle_arc_release.exit75

do_free.i63:                                      ; preds = %bucle_arc_release.exit
  %tidp.i64 = getelementptr i8, ptr %18, i64 -8
  %tid.i65 = load i32, ptr %tidp.i64, align 4
  %37 = add i32 %tid.i65, -1
  %38 = icmp ult i32 %37, 63
  br i1 %38, label %lookup_desc.i67, label %skip_dtor.i66

lookup_desc.i67:                                  ; preds = %do_free.i63
  %idx.i68 = zext nneg i32 %tid.i65 to i64
  %slot.i69 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i68
  %desc.i70 = load ptr, ptr %slot.i69, align 8
  %39 = icmp eq ptr %desc.i70, null
  br i1 %39, label %skip_dtor.i66, label %read_dtor.i71

read_dtor.i71:                                    ; preds = %lookup_desc.i67
  %dtorp.i72 = getelementptr inbounds nuw i8, ptr %desc.i70, i64 16
  %dtor.i73 = load ptr, ptr %dtorp.i72, align 8
  %40 = icmp eq ptr %dtor.i73, null
  br i1 %40, label %skip_dtor.i66, label %call_dtor.i74

call_dtor.i74:                                    ; preds = %read_dtor.i71
  tail call void %dtor.i73(ptr nonnull %18)
  br label %skip_dtor.i66

skip_dtor.i66:                                    ; preds = %call_dtor.i74, %read_dtor.i71, %lookup_desc.i67, %do_free.i63
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit75

bucle_arc_release.exit75:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i66
  %hdr.i77 = getelementptr i8, ptr %11, i64 -16
  %rc.i78 = load i64, ptr %hdr.i77, align 4
  %rc1.i79 = add i64 %rc.i78, -1
  store i64 %rc1.i79, ptr %hdr.i77, align 4
  %41 = icmp eq i64 %rc1.i79, 0
  br i1 %41, label %do_free.i80, label %bucle_arc_release.exit92

do_free.i80:                                      ; preds = %bucle_arc_release.exit75
  %tidp.i81 = getelementptr i8, ptr %11, i64 -8
  %tid.i82 = load i32, ptr %tidp.i81, align 4
  %42 = add i32 %tid.i82, -1
  %43 = icmp ult i32 %42, 63
  br i1 %43, label %lookup_desc.i84, label %skip_dtor.i83

lookup_desc.i84:                                  ; preds = %do_free.i80
  %idx.i85 = zext nneg i32 %tid.i82 to i64
  %slot.i86 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i85
  %desc.i87 = load ptr, ptr %slot.i86, align 8
  %44 = icmp eq ptr %desc.i87, null
  br i1 %44, label %skip_dtor.i83, label %read_dtor.i88

read_dtor.i88:                                    ; preds = %lookup_desc.i84
  %dtorp.i89 = getelementptr inbounds nuw i8, ptr %desc.i87, i64 16
  %dtor.i90 = load ptr, ptr %dtorp.i89, align 8
  %45 = icmp eq ptr %dtor.i90, null
  br i1 %45, label %skip_dtor.i83, label %call_dtor.i91

call_dtor.i91:                                    ; preds = %read_dtor.i88
  tail call void %dtor.i90(ptr nonnull %11)
  br label %skip_dtor.i83

skip_dtor.i83:                                    ; preds = %call_dtor.i91, %read_dtor.i88, %lookup_desc.i84, %do_free.i80
  tail call void @bucle_pool_free(ptr %hdr.i77)
  br label %bucle_arc_release.exit92

bucle_arc_release.exit92:                         ; preds = %bucle_arc_release.exit75, %skip_dtor.i83
  %hdr.i94 = getelementptr i8, ptr %6, i64 -16
  %rc.i95 = load i64, ptr %hdr.i94, align 4
  %rc1.i96 = add i64 %rc.i95, -1
  store i64 %rc1.i96, ptr %hdr.i94, align 4
  %46 = icmp eq i64 %rc1.i96, 0
  br i1 %46, label %do_free.i97, label %bucle_arc_release.exit109

do_free.i97:                                      ; preds = %bucle_arc_release.exit92
  %tidp.i98 = getelementptr i8, ptr %6, i64 -8
  %tid.i99 = load i32, ptr %tidp.i98, align 4
  %47 = add i32 %tid.i99, -1
  %48 = icmp ult i32 %47, 63
  br i1 %48, label %lookup_desc.i101, label %skip_dtor.i100

lookup_desc.i101:                                 ; preds = %do_free.i97
  %idx.i102 = zext nneg i32 %tid.i99 to i64
  %slot.i103 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i102
  %desc.i104 = load ptr, ptr %slot.i103, align 8
  %49 = icmp eq ptr %desc.i104, null
  br i1 %49, label %skip_dtor.i100, label %read_dtor.i105

read_dtor.i105:                                   ; preds = %lookup_desc.i101
  %dtorp.i106 = getelementptr inbounds nuw i8, ptr %desc.i104, i64 16
  %dtor.i107 = load ptr, ptr %dtorp.i106, align 8
  %50 = icmp eq ptr %dtor.i107, null
  br i1 %50, label %skip_dtor.i100, label %call_dtor.i108

call_dtor.i108:                                   ; preds = %read_dtor.i105
  tail call void %dtor.i107(ptr nonnull %6)
  br label %skip_dtor.i100

skip_dtor.i100:                                   ; preds = %call_dtor.i108, %read_dtor.i105, %lookup_desc.i101, %do_free.i97
  tail call void @bucle_pool_free(ptr %hdr.i94)
  br label %bucle_arc_release.exit109

bucle_arc_release.exit109:                        ; preds = %bucle_arc_release.exit92, %skip_dtor.i100
  %51 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %53 = load ptr, ptr %52, align 8, !tbaa !16
  store i8 97, ptr %53, align 1
  %54 = load ptr, ptr %52, align 8, !tbaa !16
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 1
  store i8 0, ptr %55, align 1, !tbaa !21
  store i64 1, ptr %51, align 8, !tbaa !22
  %56 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %58 = load ptr, ptr %57, align 8, !tbaa !16
  store i8 49, ptr %58, align 1
  %59 = load ptr, ptr %57, align 8, !tbaa !16
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 1
  store i8 0, ptr %60, align 1, !tbaa !21
  store i64 1, ptr %56, align 8, !tbaa !22
  %61 = load i64, ptr %51, align 8, !tbaa !22
  %62 = add i64 %61, 1
  %63 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %62)
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 16
  %65 = load ptr, ptr %64, align 8, !tbaa !16
  %66 = load ptr, ptr %52, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %65, ptr align 1 %66, i64 %61, i1 false)
  %67 = load ptr, ptr %64, align 8, !tbaa !16
  %68 = load ptr, ptr %57, align 8, !tbaa !16
  %69 = getelementptr inbounds i8, ptr %67, i64 %61
  %70 = load i8, ptr %68, align 1
  store i8 %70, ptr %69, align 1
  %71 = load ptr, ptr %64, align 8, !tbaa !16
  %72 = getelementptr inbounds i8, ptr %71, i64 %62
  store i8 0, ptr %72, align 1, !tbaa !21
  store i64 %62, ptr %63, align 8, !tbaa !22
  %hdr.i110 = getelementptr i8, ptr %63, i64 -16
  %rc.i111 = load i64, ptr %hdr.i110, align 8
  %73 = add i64 %rc.i111, 1
  store i64 %73, ptr %hdr.i110, align 8
  %74 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %75 = icmp eq ptr %74, null
  br i1 %75, label %bucle_arc_release.exit128, label %do_release.i112

do_release.i112:                                  ; preds = %bucle_arc_release.exit109
  %hdr.i113 = getelementptr i8, ptr %74, i64 -16
  %rc.i114 = load i64, ptr %hdr.i113, align 4
  %rc1.i115 = add i64 %rc.i114, -1
  store i64 %rc1.i115, ptr %hdr.i113, align 4
  %76 = icmp eq i64 %rc1.i115, 0
  br i1 %76, label %do_free.i116, label %bucle_arc_release.exit128

do_free.i116:                                     ; preds = %do_release.i112
  %tidp.i117 = getelementptr i8, ptr %74, i64 -8
  %tid.i118 = load i32, ptr %tidp.i117, align 4
  %77 = add i32 %tid.i118, -1
  %78 = icmp ult i32 %77, 63
  br i1 %78, label %lookup_desc.i120, label %skip_dtor.i119

lookup_desc.i120:                                 ; preds = %do_free.i116
  %idx.i121 = zext nneg i32 %tid.i118 to i64
  %slot.i122 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i121
  %desc.i123 = load ptr, ptr %slot.i122, align 8
  %79 = icmp eq ptr %desc.i123, null
  br i1 %79, label %skip_dtor.i119, label %read_dtor.i124

read_dtor.i124:                                   ; preds = %lookup_desc.i120
  %dtorp.i125 = getelementptr inbounds nuw i8, ptr %desc.i123, i64 16
  %dtor.i126 = load ptr, ptr %dtorp.i125, align 8
  %80 = icmp eq ptr %dtor.i126, null
  br i1 %80, label %skip_dtor.i119, label %call_dtor.i127

call_dtor.i127:                                   ; preds = %read_dtor.i124
  tail call void %dtor.i126(ptr nonnull %74)
  br label %skip_dtor.i119

skip_dtor.i119:                                   ; preds = %call_dtor.i127, %read_dtor.i124, %lookup_desc.i120, %do_free.i116
  tail call void @bucle_pool_free(ptr %hdr.i113)
  br label %bucle_arc_release.exit128

bucle_arc_release.exit128:                        ; preds = %bucle_arc_release.exit109, %do_release.i112, %skip_dtor.i119
  store ptr %63, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %rc.i131 = load i64, ptr %hdr.i110, align 4
  %rc1.i132 = add i64 %rc.i131, -1
  store i64 %rc1.i132, ptr %hdr.i110, align 4
  %81 = icmp eq i64 %rc1.i132, 0
  br i1 %81, label %do_free.i133, label %bucle_arc_release.exit145

do_free.i133:                                     ; preds = %bucle_arc_release.exit128
  %tidp.i134 = getelementptr i8, ptr %63, i64 -8
  %tid.i135 = load i32, ptr %tidp.i134, align 4
  %82 = add i32 %tid.i135, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i137, label %skip_dtor.i136

lookup_desc.i137:                                 ; preds = %do_free.i133
  %idx.i138 = zext nneg i32 %tid.i135 to i64
  %slot.i139 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i138
  %desc.i140 = load ptr, ptr %slot.i139, align 8
  %84 = icmp eq ptr %desc.i140, null
  br i1 %84, label %skip_dtor.i136, label %read_dtor.i141

read_dtor.i141:                                   ; preds = %lookup_desc.i137
  %dtorp.i142 = getelementptr inbounds nuw i8, ptr %desc.i140, i64 16
  %dtor.i143 = load ptr, ptr %dtorp.i142, align 8
  %85 = icmp eq ptr %dtor.i143, null
  br i1 %85, label %skip_dtor.i136, label %call_dtor.i144

call_dtor.i144:                                   ; preds = %read_dtor.i141
  tail call void %dtor.i143(ptr nonnull %63)
  br label %skip_dtor.i136

skip_dtor.i136:                                   ; preds = %call_dtor.i144, %read_dtor.i141, %lookup_desc.i137, %do_free.i133
  tail call void @bucle_pool_free(ptr %hdr.i110)
  br label %bucle_arc_release.exit145

bucle_arc_release.exit145:                        ; preds = %bucle_arc_release.exit128, %skip_dtor.i136
  %hdr.i147 = getelementptr i8, ptr %56, i64 -16
  %rc.i148 = load i64, ptr %hdr.i147, align 4
  %rc1.i149 = add i64 %rc.i148, -1
  store i64 %rc1.i149, ptr %hdr.i147, align 4
  %86 = icmp eq i64 %rc1.i149, 0
  br i1 %86, label %do_free.i150, label %bucle_arc_release.exit162

do_free.i150:                                     ; preds = %bucle_arc_release.exit145
  %tidp.i151 = getelementptr i8, ptr %56, i64 -8
  %tid.i152 = load i32, ptr %tidp.i151, align 4
  %87 = add i32 %tid.i152, -1
  %88 = icmp ult i32 %87, 63
  br i1 %88, label %lookup_desc.i154, label %skip_dtor.i153

lookup_desc.i154:                                 ; preds = %do_free.i150
  %idx.i155 = zext nneg i32 %tid.i152 to i64
  %slot.i156 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i155
  %desc.i157 = load ptr, ptr %slot.i156, align 8
  %89 = icmp eq ptr %desc.i157, null
  br i1 %89, label %skip_dtor.i153, label %read_dtor.i158

read_dtor.i158:                                   ; preds = %lookup_desc.i154
  %dtorp.i159 = getelementptr inbounds nuw i8, ptr %desc.i157, i64 16
  %dtor.i160 = load ptr, ptr %dtorp.i159, align 8
  %90 = icmp eq ptr %dtor.i160, null
  br i1 %90, label %skip_dtor.i153, label %call_dtor.i161

call_dtor.i161:                                   ; preds = %read_dtor.i158
  tail call void %dtor.i160(ptr nonnull %56)
  br label %skip_dtor.i153

skip_dtor.i153:                                   ; preds = %call_dtor.i161, %read_dtor.i158, %lookup_desc.i154, %do_free.i150
  tail call void @bucle_pool_free(ptr %hdr.i147)
  br label %bucle_arc_release.exit162

bucle_arc_release.exit162:                        ; preds = %bucle_arc_release.exit145, %skip_dtor.i153
  %hdr.i164 = getelementptr i8, ptr %51, i64 -16
  %rc.i165 = load i64, ptr %hdr.i164, align 4
  %rc1.i166 = add i64 %rc.i165, -1
  store i64 %rc1.i166, ptr %hdr.i164, align 4
  %91 = icmp eq i64 %rc1.i166, 0
  br i1 %91, label %do_free.i167, label %bucle_arc_release.exit179

do_free.i167:                                     ; preds = %bucle_arc_release.exit162
  %tidp.i168 = getelementptr i8, ptr %51, i64 -8
  %tid.i169 = load i32, ptr %tidp.i168, align 4
  %92 = add i32 %tid.i169, -1
  %93 = icmp ult i32 %92, 63
  br i1 %93, label %lookup_desc.i171, label %skip_dtor.i170

lookup_desc.i171:                                 ; preds = %do_free.i167
  %idx.i172 = zext nneg i32 %tid.i169 to i64
  %slot.i173 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i172
  %desc.i174 = load ptr, ptr %slot.i173, align 8
  %94 = icmp eq ptr %desc.i174, null
  br i1 %94, label %skip_dtor.i170, label %read_dtor.i175

read_dtor.i175:                                   ; preds = %lookup_desc.i171
  %dtorp.i176 = getelementptr inbounds nuw i8, ptr %desc.i174, i64 16
  %dtor.i177 = load ptr, ptr %dtorp.i176, align 8
  %95 = icmp eq ptr %dtor.i177, null
  br i1 %95, label %skip_dtor.i170, label %call_dtor.i178

call_dtor.i178:                                   ; preds = %read_dtor.i175
  tail call void %dtor.i177(ptr nonnull %51)
  br label %skip_dtor.i170

skip_dtor.i170:                                   ; preds = %call_dtor.i178, %read_dtor.i175, %lookup_desc.i171, %do_free.i167
  tail call void @bucle_pool_free(ptr %hdr.i164)
  br label %bucle_arc_release.exit179

bucle_arc_release.exit179:                        ; preds = %bucle_arc_release.exit162, %skip_dtor.i170
  %96 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 16
  %98 = load ptr, ptr %97, align 8, !tbaa !16
  store i8 97, ptr %98, align 1
  %99 = load ptr, ptr %97, align 8, !tbaa !16
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 1
  store i8 0, ptr %100, align 1, !tbaa !21
  store i64 1, ptr %96, align 8, !tbaa !22
  %101 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 16
  %103 = load ptr, ptr %102, align 8, !tbaa !16
  store i8 50, ptr %103, align 1
  %104 = load ptr, ptr %102, align 8, !tbaa !16
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 1
  store i8 0, ptr %105, align 1, !tbaa !21
  store i64 1, ptr %101, align 8, !tbaa !22
  %106 = load i64, ptr %96, align 8, !tbaa !22
  %107 = add i64 %106, 1
  %108 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %107)
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %110 = load ptr, ptr %109, align 8, !tbaa !16
  %111 = load ptr, ptr %97, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %110, ptr align 1 %111, i64 %106, i1 false)
  %112 = load ptr, ptr %109, align 8, !tbaa !16
  %113 = load ptr, ptr %102, align 8, !tbaa !16
  %114 = getelementptr inbounds i8, ptr %112, i64 %106
  %115 = load i8, ptr %113, align 1
  store i8 %115, ptr %114, align 1
  %116 = load ptr, ptr %109, align 8, !tbaa !16
  %117 = getelementptr inbounds i8, ptr %116, i64 %107
  store i8 0, ptr %117, align 1, !tbaa !21
  store i64 %107, ptr %108, align 8, !tbaa !22
  %hdr.i180 = getelementptr i8, ptr %108, i64 -16
  %rc.i181 = load i64, ptr %hdr.i180, align 8
  %118 = add i64 %rc.i181, 1
  store i64 %118, ptr %hdr.i180, align 8
  %119 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %120 = icmp eq ptr %119, null
  br i1 %120, label %bucle_arc_release.exit198, label %do_release.i182

do_release.i182:                                  ; preds = %bucle_arc_release.exit179
  %hdr.i183 = getelementptr i8, ptr %119, i64 -16
  %rc.i184 = load i64, ptr %hdr.i183, align 4
  %rc1.i185 = add i64 %rc.i184, -1
  store i64 %rc1.i185, ptr %hdr.i183, align 4
  %121 = icmp eq i64 %rc1.i185, 0
  br i1 %121, label %do_free.i186, label %bucle_arc_release.exit198

do_free.i186:                                     ; preds = %do_release.i182
  %tidp.i187 = getelementptr i8, ptr %119, i64 -8
  %tid.i188 = load i32, ptr %tidp.i187, align 4
  %122 = add i32 %tid.i188, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i190, label %skip_dtor.i189

lookup_desc.i190:                                 ; preds = %do_free.i186
  %idx.i191 = zext nneg i32 %tid.i188 to i64
  %slot.i192 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i191
  %desc.i193 = load ptr, ptr %slot.i192, align 8
  %124 = icmp eq ptr %desc.i193, null
  br i1 %124, label %skip_dtor.i189, label %read_dtor.i194

read_dtor.i194:                                   ; preds = %lookup_desc.i190
  %dtorp.i195 = getelementptr inbounds nuw i8, ptr %desc.i193, i64 16
  %dtor.i196 = load ptr, ptr %dtorp.i195, align 8
  %125 = icmp eq ptr %dtor.i196, null
  br i1 %125, label %skip_dtor.i189, label %call_dtor.i197

call_dtor.i197:                                   ; preds = %read_dtor.i194
  tail call void %dtor.i196(ptr nonnull %119)
  br label %skip_dtor.i189

skip_dtor.i189:                                   ; preds = %call_dtor.i197, %read_dtor.i194, %lookup_desc.i190, %do_free.i186
  tail call void @bucle_pool_free(ptr %hdr.i183)
  br label %bucle_arc_release.exit198

bucle_arc_release.exit198:                        ; preds = %bucle_arc_release.exit179, %do_release.i182, %skip_dtor.i189
  store ptr %108, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %rc.i201 = load i64, ptr %hdr.i180, align 4
  %rc1.i202 = add i64 %rc.i201, -1
  store i64 %rc1.i202, ptr %hdr.i180, align 4
  %126 = icmp eq i64 %rc1.i202, 0
  br i1 %126, label %do_free.i203, label %bucle_arc_release.exit215

do_free.i203:                                     ; preds = %bucle_arc_release.exit198
  %tidp.i204 = getelementptr i8, ptr %108, i64 -8
  %tid.i205 = load i32, ptr %tidp.i204, align 4
  %127 = add i32 %tid.i205, -1
  %128 = icmp ult i32 %127, 63
  br i1 %128, label %lookup_desc.i207, label %skip_dtor.i206

lookup_desc.i207:                                 ; preds = %do_free.i203
  %idx.i208 = zext nneg i32 %tid.i205 to i64
  %slot.i209 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i208
  %desc.i210 = load ptr, ptr %slot.i209, align 8
  %129 = icmp eq ptr %desc.i210, null
  br i1 %129, label %skip_dtor.i206, label %read_dtor.i211

read_dtor.i211:                                   ; preds = %lookup_desc.i207
  %dtorp.i212 = getelementptr inbounds nuw i8, ptr %desc.i210, i64 16
  %dtor.i213 = load ptr, ptr %dtorp.i212, align 8
  %130 = icmp eq ptr %dtor.i213, null
  br i1 %130, label %skip_dtor.i206, label %call_dtor.i214

call_dtor.i214:                                   ; preds = %read_dtor.i211
  tail call void %dtor.i213(ptr nonnull %108)
  br label %skip_dtor.i206

skip_dtor.i206:                                   ; preds = %call_dtor.i214, %read_dtor.i211, %lookup_desc.i207, %do_free.i203
  tail call void @bucle_pool_free(ptr %hdr.i180)
  br label %bucle_arc_release.exit215

bucle_arc_release.exit215:                        ; preds = %bucle_arc_release.exit198, %skip_dtor.i206
  %hdr.i217 = getelementptr i8, ptr %101, i64 -16
  %rc.i218 = load i64, ptr %hdr.i217, align 4
  %rc1.i219 = add i64 %rc.i218, -1
  store i64 %rc1.i219, ptr %hdr.i217, align 4
  %131 = icmp eq i64 %rc1.i219, 0
  br i1 %131, label %do_free.i220, label %bucle_arc_release.exit232

do_free.i220:                                     ; preds = %bucle_arc_release.exit215
  %tidp.i221 = getelementptr i8, ptr %101, i64 -8
  %tid.i222 = load i32, ptr %tidp.i221, align 4
  %132 = add i32 %tid.i222, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i224, label %skip_dtor.i223

lookup_desc.i224:                                 ; preds = %do_free.i220
  %idx.i225 = zext nneg i32 %tid.i222 to i64
  %slot.i226 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i225
  %desc.i227 = load ptr, ptr %slot.i226, align 8
  %134 = icmp eq ptr %desc.i227, null
  br i1 %134, label %skip_dtor.i223, label %read_dtor.i228

read_dtor.i228:                                   ; preds = %lookup_desc.i224
  %dtorp.i229 = getelementptr inbounds nuw i8, ptr %desc.i227, i64 16
  %dtor.i230 = load ptr, ptr %dtorp.i229, align 8
  %135 = icmp eq ptr %dtor.i230, null
  br i1 %135, label %skip_dtor.i223, label %call_dtor.i231

call_dtor.i231:                                   ; preds = %read_dtor.i228
  tail call void %dtor.i230(ptr nonnull %101)
  br label %skip_dtor.i223

skip_dtor.i223:                                   ; preds = %call_dtor.i231, %read_dtor.i228, %lookup_desc.i224, %do_free.i220
  tail call void @bucle_pool_free(ptr %hdr.i217)
  br label %bucle_arc_release.exit232

bucle_arc_release.exit232:                        ; preds = %bucle_arc_release.exit215, %skip_dtor.i223
  %hdr.i234 = getelementptr i8, ptr %96, i64 -16
  %rc.i235 = load i64, ptr %hdr.i234, align 4
  %rc1.i236 = add i64 %rc.i235, -1
  store i64 %rc1.i236, ptr %hdr.i234, align 4
  %136 = icmp eq i64 %rc1.i236, 0
  br i1 %136, label %do_free.i237, label %bucle_arc_release.exit249

do_free.i237:                                     ; preds = %bucle_arc_release.exit232
  %tidp.i238 = getelementptr i8, ptr %96, i64 -8
  %tid.i239 = load i32, ptr %tidp.i238, align 4
  %137 = add i32 %tid.i239, -1
  %138 = icmp ult i32 %137, 63
  br i1 %138, label %lookup_desc.i241, label %skip_dtor.i240

lookup_desc.i241:                                 ; preds = %do_free.i237
  %idx.i242 = zext nneg i32 %tid.i239 to i64
  %slot.i243 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i242
  %desc.i244 = load ptr, ptr %slot.i243, align 8
  %139 = icmp eq ptr %desc.i244, null
  br i1 %139, label %skip_dtor.i240, label %read_dtor.i245

read_dtor.i245:                                   ; preds = %lookup_desc.i241
  %dtorp.i246 = getelementptr inbounds nuw i8, ptr %desc.i244, i64 16
  %dtor.i247 = load ptr, ptr %dtorp.i246, align 8
  %140 = icmp eq ptr %dtor.i247, null
  br i1 %140, label %skip_dtor.i240, label %call_dtor.i248

call_dtor.i248:                                   ; preds = %read_dtor.i245
  tail call void %dtor.i247(ptr nonnull %96)
  br label %skip_dtor.i240

skip_dtor.i240:                                   ; preds = %call_dtor.i248, %read_dtor.i245, %lookup_desc.i241, %do_free.i237
  tail call void @bucle_pool_free(ptr %hdr.i234)
  br label %bucle_arc_release.exit249

bucle_arc_release.exit249:                        ; preds = %bucle_arc_release.exit232, %skip_dtor.i240
  %141 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 16
  %143 = load ptr, ptr %142, align 8, !tbaa !16
  store i8 105, ptr %143, align 1
  %144 = load ptr, ptr %142, align 8, !tbaa !16
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 1
  store i8 0, ptr %145, align 1, !tbaa !21
  store i64 1, ptr %141, align 8, !tbaa !22
  %146 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !16
  store i8 115, ptr %148, align 1
  %149 = load ptr, ptr %147, align 8, !tbaa !16
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 1
  store i8 0, ptr %150, align 1, !tbaa !21
  store i64 1, ptr %146, align 8, !tbaa !22
  %151 = load i64, ptr %141, align 8, !tbaa !22
  %152 = add i64 %151, 1
  %153 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %152)
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 16
  %155 = load ptr, ptr %154, align 8, !tbaa !16
  %156 = load ptr, ptr %142, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %155, ptr align 1 %156, i64 %151, i1 false)
  %157 = load ptr, ptr %154, align 8, !tbaa !16
  %158 = load ptr, ptr %147, align 8, !tbaa !16
  %159 = getelementptr inbounds i8, ptr %157, i64 %151
  %160 = load i8, ptr %158, align 1
  store i8 %160, ptr %159, align 1
  %161 = load ptr, ptr %154, align 8, !tbaa !16
  %162 = getelementptr inbounds i8, ptr %161, i64 %152
  store i8 0, ptr %162, align 1, !tbaa !21
  store i64 %152, ptr %153, align 8, !tbaa !22
  %hdr.i250 = getelementptr i8, ptr %153, i64 -16
  %rc.i251 = load i64, ptr %hdr.i250, align 8
  %163 = add i64 %rc.i251, 1
  store i64 %163, ptr %hdr.i250, align 8
  %164 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %165 = icmp eq ptr %164, null
  br i1 %165, label %bucle_arc_release.exit268, label %do_release.i252

do_release.i252:                                  ; preds = %bucle_arc_release.exit249
  %hdr.i253 = getelementptr i8, ptr %164, i64 -16
  %rc.i254 = load i64, ptr %hdr.i253, align 4
  %rc1.i255 = add i64 %rc.i254, -1
  store i64 %rc1.i255, ptr %hdr.i253, align 4
  %166 = icmp eq i64 %rc1.i255, 0
  br i1 %166, label %do_free.i256, label %bucle_arc_release.exit268

do_free.i256:                                     ; preds = %do_release.i252
  %tidp.i257 = getelementptr i8, ptr %164, i64 -8
  %tid.i258 = load i32, ptr %tidp.i257, align 4
  %167 = add i32 %tid.i258, -1
  %168 = icmp ult i32 %167, 63
  br i1 %168, label %lookup_desc.i260, label %skip_dtor.i259

lookup_desc.i260:                                 ; preds = %do_free.i256
  %idx.i261 = zext nneg i32 %tid.i258 to i64
  %slot.i262 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i261
  %desc.i263 = load ptr, ptr %slot.i262, align 8
  %169 = icmp eq ptr %desc.i263, null
  br i1 %169, label %skip_dtor.i259, label %read_dtor.i264

read_dtor.i264:                                   ; preds = %lookup_desc.i260
  %dtorp.i265 = getelementptr inbounds nuw i8, ptr %desc.i263, i64 16
  %dtor.i266 = load ptr, ptr %dtorp.i265, align 8
  %170 = icmp eq ptr %dtor.i266, null
  br i1 %170, label %skip_dtor.i259, label %call_dtor.i267

call_dtor.i267:                                   ; preds = %read_dtor.i264
  tail call void %dtor.i266(ptr nonnull %164)
  br label %skip_dtor.i259

skip_dtor.i259:                                   ; preds = %call_dtor.i267, %read_dtor.i264, %lookup_desc.i260, %do_free.i256
  tail call void @bucle_pool_free(ptr %hdr.i253)
  br label %bucle_arc_release.exit268

bucle_arc_release.exit268:                        ; preds = %bucle_arc_release.exit249, %do_release.i252, %skip_dtor.i259
  store ptr %153, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %rc.i271 = load i64, ptr %hdr.i250, align 4
  %rc1.i272 = add i64 %rc.i271, -1
  store i64 %rc1.i272, ptr %hdr.i250, align 4
  %171 = icmp eq i64 %rc1.i272, 0
  br i1 %171, label %do_free.i273, label %bucle_arc_release.exit285

do_free.i273:                                     ; preds = %bucle_arc_release.exit268
  %tidp.i274 = getelementptr i8, ptr %153, i64 -8
  %tid.i275 = load i32, ptr %tidp.i274, align 4
  %172 = add i32 %tid.i275, -1
  %173 = icmp ult i32 %172, 63
  br i1 %173, label %lookup_desc.i277, label %skip_dtor.i276

lookup_desc.i277:                                 ; preds = %do_free.i273
  %idx.i278 = zext nneg i32 %tid.i275 to i64
  %slot.i279 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i278
  %desc.i280 = load ptr, ptr %slot.i279, align 8
  %174 = icmp eq ptr %desc.i280, null
  br i1 %174, label %skip_dtor.i276, label %read_dtor.i281

read_dtor.i281:                                   ; preds = %lookup_desc.i277
  %dtorp.i282 = getelementptr inbounds nuw i8, ptr %desc.i280, i64 16
  %dtor.i283 = load ptr, ptr %dtorp.i282, align 8
  %175 = icmp eq ptr %dtor.i283, null
  br i1 %175, label %skip_dtor.i276, label %call_dtor.i284

call_dtor.i284:                                   ; preds = %read_dtor.i281
  tail call void %dtor.i283(ptr nonnull %153)
  br label %skip_dtor.i276

skip_dtor.i276:                                   ; preds = %call_dtor.i284, %read_dtor.i281, %lookup_desc.i277, %do_free.i273
  tail call void @bucle_pool_free(ptr %hdr.i250)
  br label %bucle_arc_release.exit285

bucle_arc_release.exit285:                        ; preds = %bucle_arc_release.exit268, %skip_dtor.i276
  %hdr.i287 = getelementptr i8, ptr %146, i64 -16
  %rc.i288 = load i64, ptr %hdr.i287, align 4
  %rc1.i289 = add i64 %rc.i288, -1
  store i64 %rc1.i289, ptr %hdr.i287, align 4
  %176 = icmp eq i64 %rc1.i289, 0
  br i1 %176, label %do_free.i290, label %bucle_arc_release.exit302

do_free.i290:                                     ; preds = %bucle_arc_release.exit285
  %tidp.i291 = getelementptr i8, ptr %146, i64 -8
  %tid.i292 = load i32, ptr %tidp.i291, align 4
  %177 = add i32 %tid.i292, -1
  %178 = icmp ult i32 %177, 63
  br i1 %178, label %lookup_desc.i294, label %skip_dtor.i293

lookup_desc.i294:                                 ; preds = %do_free.i290
  %idx.i295 = zext nneg i32 %tid.i292 to i64
  %slot.i296 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i295
  %desc.i297 = load ptr, ptr %slot.i296, align 8
  %179 = icmp eq ptr %desc.i297, null
  br i1 %179, label %skip_dtor.i293, label %read_dtor.i298

read_dtor.i298:                                   ; preds = %lookup_desc.i294
  %dtorp.i299 = getelementptr inbounds nuw i8, ptr %desc.i297, i64 16
  %dtor.i300 = load ptr, ptr %dtorp.i299, align 8
  %180 = icmp eq ptr %dtor.i300, null
  br i1 %180, label %skip_dtor.i293, label %call_dtor.i301

call_dtor.i301:                                   ; preds = %read_dtor.i298
  tail call void %dtor.i300(ptr nonnull %146)
  br label %skip_dtor.i293

skip_dtor.i293:                                   ; preds = %call_dtor.i301, %read_dtor.i298, %lookup_desc.i294, %do_free.i290
  tail call void @bucle_pool_free(ptr %hdr.i287)
  br label %bucle_arc_release.exit302

bucle_arc_release.exit302:                        ; preds = %bucle_arc_release.exit285, %skip_dtor.i293
  %hdr.i304 = getelementptr i8, ptr %141, i64 -16
  %rc.i305 = load i64, ptr %hdr.i304, align 4
  %rc1.i306 = add i64 %rc.i305, -1
  store i64 %rc1.i306, ptr %hdr.i304, align 4
  %181 = icmp eq i64 %rc1.i306, 0
  br i1 %181, label %do_free.i307, label %bucle_arc_release.exit319

do_free.i307:                                     ; preds = %bucle_arc_release.exit302
  %tidp.i308 = getelementptr i8, ptr %141, i64 -8
  %tid.i309 = load i32, ptr %tidp.i308, align 4
  %182 = add i32 %tid.i309, -1
  %183 = icmp ult i32 %182, 63
  br i1 %183, label %lookup_desc.i311, label %skip_dtor.i310

lookup_desc.i311:                                 ; preds = %do_free.i307
  %idx.i312 = zext nneg i32 %tid.i309 to i64
  %slot.i313 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i312
  %desc.i314 = load ptr, ptr %slot.i313, align 8
  %184 = icmp eq ptr %desc.i314, null
  br i1 %184, label %skip_dtor.i310, label %read_dtor.i315

read_dtor.i315:                                   ; preds = %lookup_desc.i311
  %dtorp.i316 = getelementptr inbounds nuw i8, ptr %desc.i314, i64 16
  %dtor.i317 = load ptr, ptr %dtorp.i316, align 8
  %185 = icmp eq ptr %dtor.i317, null
  br i1 %185, label %skip_dtor.i310, label %call_dtor.i318

call_dtor.i318:                                   ; preds = %read_dtor.i315
  tail call void %dtor.i317(ptr nonnull %141)
  br label %skip_dtor.i310

skip_dtor.i310:                                   ; preds = %call_dtor.i318, %read_dtor.i315, %lookup_desc.i311, %do_free.i307
  tail call void @bucle_pool_free(ptr %hdr.i304)
  br label %bucle_arc_release.exit319

bucle_arc_release.exit319:                        ; preds = %bucle_arc_release.exit302, %skip_dtor.i310
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %186 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 16
  %188 = load ptr, ptr %187, align 8, !tbaa !16
  store i8 113, ptr %188, align 1
  %189 = load ptr, ptr %187, align 8, !tbaa !16
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 1
  store i8 0, ptr %190, align 1, !tbaa !21
  store i64 1, ptr %186, align 8, !tbaa !22
  %191 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %192 = getelementptr inbounds nuw i8, ptr %191, i64 16
  %193 = load ptr, ptr %192, align 8, !tbaa !16
  store i8 115, ptr %193, align 1
  %194 = load ptr, ptr %192, align 8, !tbaa !16
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 1
  store i8 0, ptr %195, align 1, !tbaa !21
  store i64 1, ptr %191, align 8, !tbaa !22
  %196 = load i64, ptr %186, align 8, !tbaa !22
  %197 = add i64 %196, 1
  %198 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %197)
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 16
  %200 = load ptr, ptr %199, align 8, !tbaa !16
  %201 = load ptr, ptr %187, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %200, ptr align 1 %201, i64 %196, i1 false)
  %202 = load ptr, ptr %199, align 8, !tbaa !16
  %203 = load ptr, ptr %192, align 8, !tbaa !16
  %204 = getelementptr inbounds i8, ptr %202, i64 %196
  %205 = load i8, ptr %203, align 1
  store i8 %205, ptr %204, align 1
  %206 = load ptr, ptr %199, align 8, !tbaa !16
  %207 = getelementptr inbounds i8, ptr %206, i64 %197
  store i8 0, ptr %207, align 1, !tbaa !21
  store i64 %197, ptr %198, align 8, !tbaa !22
  %hdr.i320 = getelementptr i8, ptr %198, i64 -16
  %rc.i321 = load i64, ptr %hdr.i320, align 8
  %208 = add i64 %rc.i321, 1
  store i64 %208, ptr %hdr.i320, align 8
  %209 = load ptr, ptr @__bucle.src.1.q, align 16
  %210 = icmp eq ptr %209, null
  br i1 %210, label %bucle_arc_release.exit338, label %do_release.i322

do_release.i322:                                  ; preds = %bucle_arc_release.exit319
  %hdr.i323 = getelementptr i8, ptr %209, i64 -16
  %rc.i324 = load i64, ptr %hdr.i323, align 4
  %rc1.i325 = add i64 %rc.i324, -1
  store i64 %rc1.i325, ptr %hdr.i323, align 4
  %211 = icmp eq i64 %rc1.i325, 0
  br i1 %211, label %do_free.i326, label %bucle_arc_release.exit338

do_free.i326:                                     ; preds = %do_release.i322
  %tidp.i327 = getelementptr i8, ptr %209, i64 -8
  %tid.i328 = load i32, ptr %tidp.i327, align 4
  %212 = add i32 %tid.i328, -1
  %213 = icmp ult i32 %212, 63
  br i1 %213, label %lookup_desc.i330, label %skip_dtor.i329

lookup_desc.i330:                                 ; preds = %do_free.i326
  %idx.i331 = zext nneg i32 %tid.i328 to i64
  %slot.i332 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i331
  %desc.i333 = load ptr, ptr %slot.i332, align 8
  %214 = icmp eq ptr %desc.i333, null
  br i1 %214, label %skip_dtor.i329, label %read_dtor.i334

read_dtor.i334:                                   ; preds = %lookup_desc.i330
  %dtorp.i335 = getelementptr inbounds nuw i8, ptr %desc.i333, i64 16
  %dtor.i336 = load ptr, ptr %dtorp.i335, align 8
  %215 = icmp eq ptr %dtor.i336, null
  br i1 %215, label %skip_dtor.i329, label %call_dtor.i337

call_dtor.i337:                                   ; preds = %read_dtor.i334
  tail call void %dtor.i336(ptr nonnull %209)
  br label %skip_dtor.i329

skip_dtor.i329:                                   ; preds = %call_dtor.i337, %read_dtor.i334, %lookup_desc.i330, %do_free.i326
  tail call void @bucle_pool_free(ptr %hdr.i323)
  br label %bucle_arc_release.exit338

bucle_arc_release.exit338:                        ; preds = %bucle_arc_release.exit319, %do_release.i322, %skip_dtor.i329
  store ptr %198, ptr @__bucle.src.1.q, align 16
  %rc.i341 = load i64, ptr %hdr.i320, align 4
  %rc1.i342 = add i64 %rc.i341, -1
  store i64 %rc1.i342, ptr %hdr.i320, align 4
  %216 = icmp eq i64 %rc1.i342, 0
  br i1 %216, label %do_free.i343, label %bucle_arc_release.exit355

do_free.i343:                                     ; preds = %bucle_arc_release.exit338
  %tidp.i344 = getelementptr i8, ptr %198, i64 -8
  %tid.i345 = load i32, ptr %tidp.i344, align 4
  %217 = add i32 %tid.i345, -1
  %218 = icmp ult i32 %217, 63
  br i1 %218, label %lookup_desc.i347, label %skip_dtor.i346

lookup_desc.i347:                                 ; preds = %do_free.i343
  %idx.i348 = zext nneg i32 %tid.i345 to i64
  %slot.i349 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i348
  %desc.i350 = load ptr, ptr %slot.i349, align 8
  %219 = icmp eq ptr %desc.i350, null
  br i1 %219, label %skip_dtor.i346, label %read_dtor.i351

read_dtor.i351:                                   ; preds = %lookup_desc.i347
  %dtorp.i352 = getelementptr inbounds nuw i8, ptr %desc.i350, i64 16
  %dtor.i353 = load ptr, ptr %dtorp.i352, align 8
  %220 = icmp eq ptr %dtor.i353, null
  br i1 %220, label %skip_dtor.i346, label %call_dtor.i354

call_dtor.i354:                                   ; preds = %read_dtor.i351
  tail call void %dtor.i353(ptr nonnull %198)
  br label %skip_dtor.i346

skip_dtor.i346:                                   ; preds = %call_dtor.i354, %read_dtor.i351, %lookup_desc.i347, %do_free.i343
  tail call void @bucle_pool_free(ptr %hdr.i320)
  br label %bucle_arc_release.exit355

bucle_arc_release.exit355:                        ; preds = %bucle_arc_release.exit338, %skip_dtor.i346
  %hdr.i357 = getelementptr i8, ptr %191, i64 -16
  %rc.i358 = load i64, ptr %hdr.i357, align 4
  %rc1.i359 = add i64 %rc.i358, -1
  store i64 %rc1.i359, ptr %hdr.i357, align 4
  %221 = icmp eq i64 %rc1.i359, 0
  br i1 %221, label %do_free.i360, label %bucle_arc_release.exit372

do_free.i360:                                     ; preds = %bucle_arc_release.exit355
  %tidp.i361 = getelementptr i8, ptr %191, i64 -8
  %tid.i362 = load i32, ptr %tidp.i361, align 4
  %222 = add i32 %tid.i362, -1
  %223 = icmp ult i32 %222, 63
  br i1 %223, label %lookup_desc.i364, label %skip_dtor.i363

lookup_desc.i364:                                 ; preds = %do_free.i360
  %idx.i365 = zext nneg i32 %tid.i362 to i64
  %slot.i366 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i365
  %desc.i367 = load ptr, ptr %slot.i366, align 8
  %224 = icmp eq ptr %desc.i367, null
  br i1 %224, label %skip_dtor.i363, label %read_dtor.i368

read_dtor.i368:                                   ; preds = %lookup_desc.i364
  %dtorp.i369 = getelementptr inbounds nuw i8, ptr %desc.i367, i64 16
  %dtor.i370 = load ptr, ptr %dtorp.i369, align 8
  %225 = icmp eq ptr %dtor.i370, null
  br i1 %225, label %skip_dtor.i363, label %call_dtor.i371

call_dtor.i371:                                   ; preds = %read_dtor.i368
  tail call void %dtor.i370(ptr nonnull %191)
  br label %skip_dtor.i363

skip_dtor.i363:                                   ; preds = %call_dtor.i371, %read_dtor.i368, %lookup_desc.i364, %do_free.i360
  tail call void @bucle_pool_free(ptr %hdr.i357)
  br label %bucle_arc_release.exit372

bucle_arc_release.exit372:                        ; preds = %bucle_arc_release.exit355, %skip_dtor.i363
  %hdr.i374 = getelementptr i8, ptr %186, i64 -16
  %rc.i375 = load i64, ptr %hdr.i374, align 4
  %rc1.i376 = add i64 %rc.i375, -1
  store i64 %rc1.i376, ptr %hdr.i374, align 4
  %226 = icmp eq i64 %rc1.i376, 0
  br i1 %226, label %do_free.i377, label %bucle_arc_release.exit389

do_free.i377:                                     ; preds = %bucle_arc_release.exit372
  %tidp.i378 = getelementptr i8, ptr %186, i64 -8
  %tid.i379 = load i32, ptr %tidp.i378, align 4
  %227 = add i32 %tid.i379, -1
  %228 = icmp ult i32 %227, 63
  br i1 %228, label %lookup_desc.i381, label %skip_dtor.i380

lookup_desc.i381:                                 ; preds = %do_free.i377
  %idx.i382 = zext nneg i32 %tid.i379 to i64
  %slot.i383 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i382
  %desc.i384 = load ptr, ptr %slot.i383, align 8
  %229 = icmp eq ptr %desc.i384, null
  br i1 %229, label %skip_dtor.i380, label %read_dtor.i385

read_dtor.i385:                                   ; preds = %lookup_desc.i381
  %dtorp.i386 = getelementptr inbounds nuw i8, ptr %desc.i384, i64 16
  %dtor.i387 = load ptr, ptr %dtorp.i386, align 8
  %230 = icmp eq ptr %dtor.i387, null
  br i1 %230, label %skip_dtor.i380, label %call_dtor.i388

call_dtor.i388:                                   ; preds = %read_dtor.i385
  tail call void %dtor.i387(ptr nonnull %186)
  br label %skip_dtor.i380

skip_dtor.i380:                                   ; preds = %call_dtor.i388, %read_dtor.i385, %lookup_desc.i381, %do_free.i377
  tail call void @bucle_pool_free(ptr %hdr.i374)
  br label %bucle_arc_release.exit389

bucle_arc_release.exit389:                        ; preds = %bucle_arc_release.exit372, %skip_dtor.i380
  %231 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %232 = getelementptr inbounds nuw i8, ptr %231, i64 16
  %233 = load ptr, ptr %232, align 8, !tbaa !16
  store i8 113, ptr %233, align 1
  %234 = load ptr, ptr %232, align 8, !tbaa !16
  %235 = getelementptr inbounds nuw i8, ptr %234, i64 1
  store i8 0, ptr %235, align 1, !tbaa !21
  store i64 1, ptr %231, align 8, !tbaa !22
  %236 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 16
  %238 = load ptr, ptr %237, align 8, !tbaa !16
  store i8 50, ptr %238, align 1
  %239 = load ptr, ptr %237, align 8, !tbaa !16
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 1
  store i8 0, ptr %240, align 1, !tbaa !21
  store i64 1, ptr %236, align 8, !tbaa !22
  %241 = load i64, ptr %231, align 8, !tbaa !22
  %242 = add i64 %241, 1
  %243 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %242)
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 16
  %245 = load ptr, ptr %244, align 8, !tbaa !16
  %246 = load ptr, ptr %232, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %245, ptr align 1 %246, i64 %241, i1 false)
  %247 = load ptr, ptr %244, align 8, !tbaa !16
  %248 = load ptr, ptr %237, align 8, !tbaa !16
  %249 = getelementptr inbounds i8, ptr %247, i64 %241
  %250 = load i8, ptr %248, align 1
  store i8 %250, ptr %249, align 1
  %251 = load ptr, ptr %244, align 8, !tbaa !16
  %252 = getelementptr inbounds i8, ptr %251, i64 %242
  store i8 0, ptr %252, align 1, !tbaa !21
  store i64 %242, ptr %243, align 8, !tbaa !22
  %hdr.i390 = getelementptr i8, ptr %243, i64 -16
  %rc.i391 = load i64, ptr %hdr.i390, align 8
  %253 = add i64 %rc.i391, 1
  store i64 %253, ptr %hdr.i390, align 8
  %254 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 16), align 16
  %255 = icmp eq ptr %254, null
  br i1 %255, label %bucle_arc_release.exit408, label %do_release.i392

do_release.i392:                                  ; preds = %bucle_arc_release.exit389
  %hdr.i393 = getelementptr i8, ptr %254, i64 -16
  %rc.i394 = load i64, ptr %hdr.i393, align 4
  %rc1.i395 = add i64 %rc.i394, -1
  store i64 %rc1.i395, ptr %hdr.i393, align 4
  %256 = icmp eq i64 %rc1.i395, 0
  br i1 %256, label %do_free.i396, label %bucle_arc_release.exit408

do_free.i396:                                     ; preds = %do_release.i392
  %tidp.i397 = getelementptr i8, ptr %254, i64 -8
  %tid.i398 = load i32, ptr %tidp.i397, align 4
  %257 = add i32 %tid.i398, -1
  %258 = icmp ult i32 %257, 63
  br i1 %258, label %lookup_desc.i400, label %skip_dtor.i399

lookup_desc.i400:                                 ; preds = %do_free.i396
  %idx.i401 = zext nneg i32 %tid.i398 to i64
  %slot.i402 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i401
  %desc.i403 = load ptr, ptr %slot.i402, align 8
  %259 = icmp eq ptr %desc.i403, null
  br i1 %259, label %skip_dtor.i399, label %read_dtor.i404

read_dtor.i404:                                   ; preds = %lookup_desc.i400
  %dtorp.i405 = getelementptr inbounds nuw i8, ptr %desc.i403, i64 16
  %dtor.i406 = load ptr, ptr %dtorp.i405, align 8
  %260 = icmp eq ptr %dtor.i406, null
  br i1 %260, label %skip_dtor.i399, label %call_dtor.i407

call_dtor.i407:                                   ; preds = %read_dtor.i404
  tail call void %dtor.i406(ptr nonnull %254)
  br label %skip_dtor.i399

skip_dtor.i399:                                   ; preds = %call_dtor.i407, %read_dtor.i404, %lookup_desc.i400, %do_free.i396
  tail call void @bucle_pool_free(ptr %hdr.i393)
  br label %bucle_arc_release.exit408

bucle_arc_release.exit408:                        ; preds = %bucle_arc_release.exit389, %do_release.i392, %skip_dtor.i399
  store ptr %243, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 16), align 16
  %rc.i411 = load i64, ptr %hdr.i390, align 4
  %rc1.i412 = add i64 %rc.i411, -1
  store i64 %rc1.i412, ptr %hdr.i390, align 4
  %261 = icmp eq i64 %rc1.i412, 0
  br i1 %261, label %do_free.i413, label %bucle_arc_release.exit425

do_free.i413:                                     ; preds = %bucle_arc_release.exit408
  %tidp.i414 = getelementptr i8, ptr %243, i64 -8
  %tid.i415 = load i32, ptr %tidp.i414, align 4
  %262 = add i32 %tid.i415, -1
  %263 = icmp ult i32 %262, 63
  br i1 %263, label %lookup_desc.i417, label %skip_dtor.i416

lookup_desc.i417:                                 ; preds = %do_free.i413
  %idx.i418 = zext nneg i32 %tid.i415 to i64
  %slot.i419 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i418
  %desc.i420 = load ptr, ptr %slot.i419, align 8
  %264 = icmp eq ptr %desc.i420, null
  br i1 %264, label %skip_dtor.i416, label %read_dtor.i421

read_dtor.i421:                                   ; preds = %lookup_desc.i417
  %dtorp.i422 = getelementptr inbounds nuw i8, ptr %desc.i420, i64 16
  %dtor.i423 = load ptr, ptr %dtorp.i422, align 8
  %265 = icmp eq ptr %dtor.i423, null
  br i1 %265, label %skip_dtor.i416, label %call_dtor.i424

call_dtor.i424:                                   ; preds = %read_dtor.i421
  tail call void %dtor.i423(ptr nonnull %243)
  br label %skip_dtor.i416

skip_dtor.i416:                                   ; preds = %call_dtor.i424, %read_dtor.i421, %lookup_desc.i417, %do_free.i413
  tail call void @bucle_pool_free(ptr %hdr.i390)
  br label %bucle_arc_release.exit425

bucle_arc_release.exit425:                        ; preds = %bucle_arc_release.exit408, %skip_dtor.i416
  %hdr.i427 = getelementptr i8, ptr %236, i64 -16
  %rc.i428 = load i64, ptr %hdr.i427, align 4
  %rc1.i429 = add i64 %rc.i428, -1
  store i64 %rc1.i429, ptr %hdr.i427, align 4
  %266 = icmp eq i64 %rc1.i429, 0
  br i1 %266, label %do_free.i430, label %bucle_arc_release.exit442

do_free.i430:                                     ; preds = %bucle_arc_release.exit425
  %tidp.i431 = getelementptr i8, ptr %236, i64 -8
  %tid.i432 = load i32, ptr %tidp.i431, align 4
  %267 = add i32 %tid.i432, -1
  %268 = icmp ult i32 %267, 63
  br i1 %268, label %lookup_desc.i434, label %skip_dtor.i433

lookup_desc.i434:                                 ; preds = %do_free.i430
  %idx.i435 = zext nneg i32 %tid.i432 to i64
  %slot.i436 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i435
  %desc.i437 = load ptr, ptr %slot.i436, align 8
  %269 = icmp eq ptr %desc.i437, null
  br i1 %269, label %skip_dtor.i433, label %read_dtor.i438

read_dtor.i438:                                   ; preds = %lookup_desc.i434
  %dtorp.i439 = getelementptr inbounds nuw i8, ptr %desc.i437, i64 16
  %dtor.i440 = load ptr, ptr %dtorp.i439, align 8
  %270 = icmp eq ptr %dtor.i440, null
  br i1 %270, label %skip_dtor.i433, label %call_dtor.i441

call_dtor.i441:                                   ; preds = %read_dtor.i438
  tail call void %dtor.i440(ptr nonnull %236)
  br label %skip_dtor.i433

skip_dtor.i433:                                   ; preds = %call_dtor.i441, %read_dtor.i438, %lookup_desc.i434, %do_free.i430
  tail call void @bucle_pool_free(ptr %hdr.i427)
  br label %bucle_arc_release.exit442

bucle_arc_release.exit442:                        ; preds = %bucle_arc_release.exit425, %skip_dtor.i433
  %hdr.i444 = getelementptr i8, ptr %231, i64 -16
  %rc.i445 = load i64, ptr %hdr.i444, align 4
  %rc1.i446 = add i64 %rc.i445, -1
  store i64 %rc1.i446, ptr %hdr.i444, align 4
  %271 = icmp eq i64 %rc1.i446, 0
  br i1 %271, label %do_free.i447, label %bucle_arc_release.exit459

do_free.i447:                                     ; preds = %bucle_arc_release.exit442
  %tidp.i448 = getelementptr i8, ptr %231, i64 -8
  %tid.i449 = load i32, ptr %tidp.i448, align 4
  %272 = add i32 %tid.i449, -1
  %273 = icmp ult i32 %272, 63
  br i1 %273, label %lookup_desc.i451, label %skip_dtor.i450

lookup_desc.i451:                                 ; preds = %do_free.i447
  %idx.i452 = zext nneg i32 %tid.i449 to i64
  %slot.i453 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i452
  %desc.i454 = load ptr, ptr %slot.i453, align 8
  %274 = icmp eq ptr %desc.i454, null
  br i1 %274, label %skip_dtor.i450, label %read_dtor.i455

read_dtor.i455:                                   ; preds = %lookup_desc.i451
  %dtorp.i456 = getelementptr inbounds nuw i8, ptr %desc.i454, i64 16
  %dtor.i457 = load ptr, ptr %dtorp.i456, align 8
  %275 = icmp eq ptr %dtor.i457, null
  br i1 %275, label %skip_dtor.i450, label %call_dtor.i458

call_dtor.i458:                                   ; preds = %read_dtor.i455
  tail call void %dtor.i457(ptr nonnull %231)
  br label %skip_dtor.i450

skip_dtor.i450:                                   ; preds = %call_dtor.i458, %read_dtor.i455, %lookup_desc.i451, %do_free.i447
  tail call void @bucle_pool_free(ptr %hdr.i444)
  br label %bucle_arc_release.exit459

bucle_arc_release.exit459:                        ; preds = %bucle_arc_release.exit442, %skip_dtor.i450
  %276 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 16
  %278 = load ptr, ptr %277, align 8, !tbaa !16
  store i8 112, ptr %278, align 1
  %279 = load ptr, ptr %277, align 8, !tbaa !16
  %280 = getelementptr inbounds nuw i8, ptr %279, i64 1
  store i8 0, ptr %280, align 1, !tbaa !21
  store i64 1, ptr %276, align 8, !tbaa !22
  %281 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %283 = load ptr, ptr %282, align 8, !tbaa !16
  store i8 49, ptr %283, align 1
  %284 = load ptr, ptr %282, align 8, !tbaa !16
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 1
  store i8 0, ptr %285, align 1, !tbaa !21
  store i64 1, ptr %281, align 8, !tbaa !22
  %286 = load i64, ptr %276, align 8, !tbaa !22
  %287 = add i64 %286, 1
  %288 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %287)
  %289 = getelementptr inbounds nuw i8, ptr %288, i64 16
  %290 = load ptr, ptr %289, align 8, !tbaa !16
  %291 = load ptr, ptr %277, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %290, ptr align 1 %291, i64 %286, i1 false)
  %292 = load ptr, ptr %289, align 8, !tbaa !16
  %293 = load ptr, ptr %282, align 8, !tbaa !16
  %294 = getelementptr inbounds i8, ptr %292, i64 %286
  %295 = load i8, ptr %293, align 1
  store i8 %295, ptr %294, align 1
  %296 = load ptr, ptr %289, align 8, !tbaa !16
  %297 = getelementptr inbounds i8, ptr %296, i64 %287
  store i8 0, ptr %297, align 1, !tbaa !21
  store i64 %287, ptr %288, align 8, !tbaa !22
  %hdr.i460 = getelementptr i8, ptr %288, i64 -16
  %rc.i461 = load i64, ptr %hdr.i460, align 8
  %298 = add i64 %rc.i461, 1
  store i64 %298, ptr %hdr.i460, align 8
  %299 = load ptr, ptr @__bucle.src.1.p, align 8
  %300 = icmp eq ptr %299, null
  br i1 %300, label %bucle_arc_release.exit478, label %do_release.i462

do_release.i462:                                  ; preds = %bucle_arc_release.exit459
  %hdr.i463 = getelementptr i8, ptr %299, i64 -16
  %rc.i464 = load i64, ptr %hdr.i463, align 4
  %rc1.i465 = add i64 %rc.i464, -1
  store i64 %rc1.i465, ptr %hdr.i463, align 4
  %301 = icmp eq i64 %rc1.i465, 0
  br i1 %301, label %do_free.i466, label %bucle_arc_release.exit478

do_free.i466:                                     ; preds = %do_release.i462
  %tidp.i467 = getelementptr i8, ptr %299, i64 -8
  %tid.i468 = load i32, ptr %tidp.i467, align 4
  %302 = add i32 %tid.i468, -1
  %303 = icmp ult i32 %302, 63
  br i1 %303, label %lookup_desc.i470, label %skip_dtor.i469

lookup_desc.i470:                                 ; preds = %do_free.i466
  %idx.i471 = zext nneg i32 %tid.i468 to i64
  %slot.i472 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i471
  %desc.i473 = load ptr, ptr %slot.i472, align 8
  %304 = icmp eq ptr %desc.i473, null
  br i1 %304, label %skip_dtor.i469, label %read_dtor.i474

read_dtor.i474:                                   ; preds = %lookup_desc.i470
  %dtorp.i475 = getelementptr inbounds nuw i8, ptr %desc.i473, i64 16
  %dtor.i476 = load ptr, ptr %dtorp.i475, align 8
  %305 = icmp eq ptr %dtor.i476, null
  br i1 %305, label %skip_dtor.i469, label %call_dtor.i477

call_dtor.i477:                                   ; preds = %read_dtor.i474
  tail call void %dtor.i476(ptr nonnull %299)
  br label %skip_dtor.i469

skip_dtor.i469:                                   ; preds = %call_dtor.i477, %read_dtor.i474, %lookup_desc.i470, %do_free.i466
  tail call void @bucle_pool_free(ptr %hdr.i463)
  br label %bucle_arc_release.exit478

bucle_arc_release.exit478:                        ; preds = %bucle_arc_release.exit459, %do_release.i462, %skip_dtor.i469
  store ptr %288, ptr @__bucle.src.1.p, align 8
  %rc.i481 = load i64, ptr %hdr.i460, align 4
  %rc1.i482 = add i64 %rc.i481, -1
  store i64 %rc1.i482, ptr %hdr.i460, align 4
  %306 = icmp eq i64 %rc1.i482, 0
  br i1 %306, label %do_free.i483, label %bucle_arc_release.exit495

do_free.i483:                                     ; preds = %bucle_arc_release.exit478
  %tidp.i484 = getelementptr i8, ptr %288, i64 -8
  %tid.i485 = load i32, ptr %tidp.i484, align 4
  %307 = add i32 %tid.i485, -1
  %308 = icmp ult i32 %307, 63
  br i1 %308, label %lookup_desc.i487, label %skip_dtor.i486

lookup_desc.i487:                                 ; preds = %do_free.i483
  %idx.i488 = zext nneg i32 %tid.i485 to i64
  %slot.i489 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i488
  %desc.i490 = load ptr, ptr %slot.i489, align 8
  %309 = icmp eq ptr %desc.i490, null
  br i1 %309, label %skip_dtor.i486, label %read_dtor.i491

read_dtor.i491:                                   ; preds = %lookup_desc.i487
  %dtorp.i492 = getelementptr inbounds nuw i8, ptr %desc.i490, i64 16
  %dtor.i493 = load ptr, ptr %dtorp.i492, align 8
  %310 = icmp eq ptr %dtor.i493, null
  br i1 %310, label %skip_dtor.i486, label %call_dtor.i494

call_dtor.i494:                                   ; preds = %read_dtor.i491
  tail call void %dtor.i493(ptr nonnull %288)
  br label %skip_dtor.i486

skip_dtor.i486:                                   ; preds = %call_dtor.i494, %read_dtor.i491, %lookup_desc.i487, %do_free.i483
  tail call void @bucle_pool_free(ptr %hdr.i460)
  br label %bucle_arc_release.exit495

bucle_arc_release.exit495:                        ; preds = %bucle_arc_release.exit478, %skip_dtor.i486
  %hdr.i497 = getelementptr i8, ptr %281, i64 -16
  %rc.i498 = load i64, ptr %hdr.i497, align 4
  %rc1.i499 = add i64 %rc.i498, -1
  store i64 %rc1.i499, ptr %hdr.i497, align 4
  %311 = icmp eq i64 %rc1.i499, 0
  br i1 %311, label %do_free.i500, label %bucle_arc_release.exit512

do_free.i500:                                     ; preds = %bucle_arc_release.exit495
  %tidp.i501 = getelementptr i8, ptr %281, i64 -8
  %tid.i502 = load i32, ptr %tidp.i501, align 4
  %312 = add i32 %tid.i502, -1
  %313 = icmp ult i32 %312, 63
  br i1 %313, label %lookup_desc.i504, label %skip_dtor.i503

lookup_desc.i504:                                 ; preds = %do_free.i500
  %idx.i505 = zext nneg i32 %tid.i502 to i64
  %slot.i506 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i505
  %desc.i507 = load ptr, ptr %slot.i506, align 8
  %314 = icmp eq ptr %desc.i507, null
  br i1 %314, label %skip_dtor.i503, label %read_dtor.i508

read_dtor.i508:                                   ; preds = %lookup_desc.i504
  %dtorp.i509 = getelementptr inbounds nuw i8, ptr %desc.i507, i64 16
  %dtor.i510 = load ptr, ptr %dtorp.i509, align 8
  %315 = icmp eq ptr %dtor.i510, null
  br i1 %315, label %skip_dtor.i503, label %call_dtor.i511

call_dtor.i511:                                   ; preds = %read_dtor.i508
  tail call void %dtor.i510(ptr nonnull %281)
  br label %skip_dtor.i503

skip_dtor.i503:                                   ; preds = %call_dtor.i511, %read_dtor.i508, %lookup_desc.i504, %do_free.i500
  tail call void @bucle_pool_free(ptr %hdr.i497)
  br label %bucle_arc_release.exit512

bucle_arc_release.exit512:                        ; preds = %bucle_arc_release.exit495, %skip_dtor.i503
  %hdr.i514 = getelementptr i8, ptr %276, i64 -16
  %rc.i515 = load i64, ptr %hdr.i514, align 4
  %rc1.i516 = add i64 %rc.i515, -1
  store i64 %rc1.i516, ptr %hdr.i514, align 4
  %316 = icmp eq i64 %rc1.i516, 0
  br i1 %316, label %do_free.i517, label %bucle_arc_release.exit529

do_free.i517:                                     ; preds = %bucle_arc_release.exit512
  %tidp.i518 = getelementptr i8, ptr %276, i64 -8
  %tid.i519 = load i32, ptr %tidp.i518, align 4
  %317 = add i32 %tid.i519, -1
  %318 = icmp ult i32 %317, 63
  br i1 %318, label %lookup_desc.i521, label %skip_dtor.i520

lookup_desc.i521:                                 ; preds = %do_free.i517
  %idx.i522 = zext nneg i32 %tid.i519 to i64
  %slot.i523 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i522
  %desc.i524 = load ptr, ptr %slot.i523, align 8
  %319 = icmp eq ptr %desc.i524, null
  br i1 %319, label %skip_dtor.i520, label %read_dtor.i525

read_dtor.i525:                                   ; preds = %lookup_desc.i521
  %dtorp.i526 = getelementptr inbounds nuw i8, ptr %desc.i524, i64 16
  %dtor.i527 = load ptr, ptr %dtorp.i526, align 8
  %320 = icmp eq ptr %dtor.i527, null
  br i1 %320, label %skip_dtor.i520, label %call_dtor.i528

call_dtor.i528:                                   ; preds = %read_dtor.i525
  tail call void %dtor.i527(ptr nonnull %276)
  br label %skip_dtor.i520

skip_dtor.i520:                                   ; preds = %call_dtor.i528, %read_dtor.i525, %lookup_desc.i521, %do_free.i517
  tail call void @bucle_pool_free(ptr %hdr.i514)
  br label %bucle_arc_release.exit529

bucle_arc_release.exit529:                        ; preds = %bucle_arc_release.exit512, %skip_dtor.i520
  %321 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %322 = getelementptr inbounds nuw i8, ptr %321, i64 16
  %323 = load ptr, ptr %322, align 8, !tbaa !16
  store i8 112, ptr %323, align 1
  %324 = load ptr, ptr %322, align 8, !tbaa !16
  %325 = getelementptr inbounds nuw i8, ptr %324, i64 1
  store i8 0, ptr %325, align 1, !tbaa !21
  store i64 1, ptr %321, align 8, !tbaa !22
  %326 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %328 = load ptr, ptr %327, align 8, !tbaa !16
  store i8 50, ptr %328, align 1
  %329 = load ptr, ptr %327, align 8, !tbaa !16
  %330 = getelementptr inbounds nuw i8, ptr %329, i64 1
  store i8 0, ptr %330, align 1, !tbaa !21
  store i64 1, ptr %326, align 8, !tbaa !22
  %331 = load i64, ptr %321, align 8, !tbaa !22
  %332 = add i64 %331, 1
  %333 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %332)
  %334 = getelementptr inbounds nuw i8, ptr %333, i64 16
  %335 = load ptr, ptr %334, align 8, !tbaa !16
  %336 = load ptr, ptr %322, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %335, ptr align 1 %336, i64 %331, i1 false)
  %337 = load ptr, ptr %334, align 8, !tbaa !16
  %338 = load ptr, ptr %327, align 8, !tbaa !16
  %339 = getelementptr inbounds i8, ptr %337, i64 %331
  %340 = load i8, ptr %338, align 1
  store i8 %340, ptr %339, align 1
  %341 = load ptr, ptr %334, align 8, !tbaa !16
  %342 = getelementptr inbounds i8, ptr %341, i64 %332
  store i8 0, ptr %342, align 1, !tbaa !21
  store i64 %332, ptr %333, align 8, !tbaa !22
  %hdr.i530 = getelementptr i8, ptr %333, i64 -16
  %rc.i531 = load i64, ptr %hdr.i530, align 8
  %343 = add i64 %rc.i531, 1
  store i64 %343, ptr %hdr.i530, align 8
  %344 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %345 = icmp eq ptr %344, null
  br i1 %345, label %bucle_arc_release.exit548, label %do_release.i532

do_release.i532:                                  ; preds = %bucle_arc_release.exit529
  %hdr.i533 = getelementptr i8, ptr %344, i64 -16
  %rc.i534 = load i64, ptr %hdr.i533, align 4
  %rc1.i535 = add i64 %rc.i534, -1
  store i64 %rc1.i535, ptr %hdr.i533, align 4
  %346 = icmp eq i64 %rc1.i535, 0
  br i1 %346, label %do_free.i536, label %bucle_arc_release.exit548

do_free.i536:                                     ; preds = %do_release.i532
  %tidp.i537 = getelementptr i8, ptr %344, i64 -8
  %tid.i538 = load i32, ptr %tidp.i537, align 4
  %347 = add i32 %tid.i538, -1
  %348 = icmp ult i32 %347, 63
  br i1 %348, label %lookup_desc.i540, label %skip_dtor.i539

lookup_desc.i540:                                 ; preds = %do_free.i536
  %idx.i541 = zext nneg i32 %tid.i538 to i64
  %slot.i542 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i541
  %desc.i543 = load ptr, ptr %slot.i542, align 8
  %349 = icmp eq ptr %desc.i543, null
  br i1 %349, label %skip_dtor.i539, label %read_dtor.i544

read_dtor.i544:                                   ; preds = %lookup_desc.i540
  %dtorp.i545 = getelementptr inbounds nuw i8, ptr %desc.i543, i64 16
  %dtor.i546 = load ptr, ptr %dtorp.i545, align 8
  %350 = icmp eq ptr %dtor.i546, null
  br i1 %350, label %skip_dtor.i539, label %call_dtor.i547

call_dtor.i547:                                   ; preds = %read_dtor.i544
  tail call void %dtor.i546(ptr nonnull %344)
  br label %skip_dtor.i539

skip_dtor.i539:                                   ; preds = %call_dtor.i547, %read_dtor.i544, %lookup_desc.i540, %do_free.i536
  tail call void @bucle_pool_free(ptr %hdr.i533)
  br label %bucle_arc_release.exit548

bucle_arc_release.exit548:                        ; preds = %bucle_arc_release.exit529, %do_release.i532, %skip_dtor.i539
  store ptr %333, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %rc.i551 = load i64, ptr %hdr.i530, align 4
  %rc1.i552 = add i64 %rc.i551, -1
  store i64 %rc1.i552, ptr %hdr.i530, align 4
  %351 = icmp eq i64 %rc1.i552, 0
  br i1 %351, label %do_free.i553, label %bucle_arc_release.exit565

do_free.i553:                                     ; preds = %bucle_arc_release.exit548
  %tidp.i554 = getelementptr i8, ptr %333, i64 -8
  %tid.i555 = load i32, ptr %tidp.i554, align 4
  %352 = add i32 %tid.i555, -1
  %353 = icmp ult i32 %352, 63
  br i1 %353, label %lookup_desc.i557, label %skip_dtor.i556

lookup_desc.i557:                                 ; preds = %do_free.i553
  %idx.i558 = zext nneg i32 %tid.i555 to i64
  %slot.i559 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i558
  %desc.i560 = load ptr, ptr %slot.i559, align 8
  %354 = icmp eq ptr %desc.i560, null
  br i1 %354, label %skip_dtor.i556, label %read_dtor.i561

read_dtor.i561:                                   ; preds = %lookup_desc.i557
  %dtorp.i562 = getelementptr inbounds nuw i8, ptr %desc.i560, i64 16
  %dtor.i563 = load ptr, ptr %dtorp.i562, align 8
  %355 = icmp eq ptr %dtor.i563, null
  br i1 %355, label %skip_dtor.i556, label %call_dtor.i564

call_dtor.i564:                                   ; preds = %read_dtor.i561
  tail call void %dtor.i563(ptr nonnull %333)
  br label %skip_dtor.i556

skip_dtor.i556:                                   ; preds = %call_dtor.i564, %read_dtor.i561, %lookup_desc.i557, %do_free.i553
  tail call void @bucle_pool_free(ptr %hdr.i530)
  br label %bucle_arc_release.exit565

bucle_arc_release.exit565:                        ; preds = %bucle_arc_release.exit548, %skip_dtor.i556
  %hdr.i567 = getelementptr i8, ptr %326, i64 -16
  %rc.i568 = load i64, ptr %hdr.i567, align 4
  %rc1.i569 = add i64 %rc.i568, -1
  store i64 %rc1.i569, ptr %hdr.i567, align 4
  %356 = icmp eq i64 %rc1.i569, 0
  br i1 %356, label %do_free.i570, label %bucle_arc_release.exit582

do_free.i570:                                     ; preds = %bucle_arc_release.exit565
  %tidp.i571 = getelementptr i8, ptr %326, i64 -8
  %tid.i572 = load i32, ptr %tidp.i571, align 4
  %357 = add i32 %tid.i572, -1
  %358 = icmp ult i32 %357, 63
  br i1 %358, label %lookup_desc.i574, label %skip_dtor.i573

lookup_desc.i574:                                 ; preds = %do_free.i570
  %idx.i575 = zext nneg i32 %tid.i572 to i64
  %slot.i576 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i575
  %desc.i577 = load ptr, ptr %slot.i576, align 8
  %359 = icmp eq ptr %desc.i577, null
  br i1 %359, label %skip_dtor.i573, label %read_dtor.i578

read_dtor.i578:                                   ; preds = %lookup_desc.i574
  %dtorp.i579 = getelementptr inbounds nuw i8, ptr %desc.i577, i64 16
  %dtor.i580 = load ptr, ptr %dtorp.i579, align 8
  %360 = icmp eq ptr %dtor.i580, null
  br i1 %360, label %skip_dtor.i573, label %call_dtor.i581

call_dtor.i581:                                   ; preds = %read_dtor.i578
  tail call void %dtor.i580(ptr nonnull %326)
  br label %skip_dtor.i573

skip_dtor.i573:                                   ; preds = %call_dtor.i581, %read_dtor.i578, %lookup_desc.i574, %do_free.i570
  tail call void @bucle_pool_free(ptr %hdr.i567)
  br label %bucle_arc_release.exit582

bucle_arc_release.exit582:                        ; preds = %bucle_arc_release.exit565, %skip_dtor.i573
  %hdr.i584 = getelementptr i8, ptr %321, i64 -16
  %rc.i585 = load i64, ptr %hdr.i584, align 4
  %rc1.i586 = add i64 %rc.i585, -1
  store i64 %rc1.i586, ptr %hdr.i584, align 4
  %361 = icmp eq i64 %rc1.i586, 0
  br i1 %361, label %do_free.i587, label %bucle_arc_release.exit599

do_free.i587:                                     ; preds = %bucle_arc_release.exit582
  %tidp.i588 = getelementptr i8, ptr %321, i64 -8
  %tid.i589 = load i32, ptr %tidp.i588, align 4
  %362 = add i32 %tid.i589, -1
  %363 = icmp ult i32 %362, 63
  br i1 %363, label %lookup_desc.i591, label %skip_dtor.i590

lookup_desc.i591:                                 ; preds = %do_free.i587
  %idx.i592 = zext nneg i32 %tid.i589 to i64
  %slot.i593 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i592
  %desc.i594 = load ptr, ptr %slot.i593, align 8
  %364 = icmp eq ptr %desc.i594, null
  br i1 %364, label %skip_dtor.i590, label %read_dtor.i595

read_dtor.i595:                                   ; preds = %lookup_desc.i591
  %dtorp.i596 = getelementptr inbounds nuw i8, ptr %desc.i594, i64 16
  %dtor.i597 = load ptr, ptr %dtorp.i596, align 8
  %365 = icmp eq ptr %dtor.i597, null
  br i1 %365, label %skip_dtor.i590, label %call_dtor.i598

call_dtor.i598:                                   ; preds = %read_dtor.i595
  tail call void %dtor.i597(ptr nonnull %321)
  br label %skip_dtor.i590

skip_dtor.i590:                                   ; preds = %call_dtor.i598, %read_dtor.i595, %lookup_desc.i591, %do_free.i587
  tail call void @bucle_pool_free(ptr %hdr.i584)
  br label %bucle_arc_release.exit599

bucle_arc_release.exit599:                        ; preds = %bucle_arc_release.exit582, %skip_dtor.i590
  store i64 1, ptr @__bucle.src.1.k, align 8
  br label %for.body1

for.body1:                                        ; preds = %bucle_arc_release.exit599, %__bucle.src.14.constrewritten.exit
  %.unpack = load ptr, ptr @__bucle.src.1.r, align 16
  %.unpack1.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %.unpack1.unpack4 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %.unpack2.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %366 = icmp eq ptr %.unpack, null
  br i1 %366, label %bucle_arc_retain.exit.i, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %for.body1
  %hdr.i.i = getelementptr i8, ptr %.unpack, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %367 = add i64 %rc.i.i, 1
  store i64 %367, ptr %hdr.i.i, align 4
  br label %bucle_arc_retain.exit.i

bucle_arc_retain.exit.i:                          ; preds = %do_retain.i.i, %for.body1
  %368 = icmp eq ptr %.unpack1.unpack, null
  br i1 %368, label %bucle_arc_retain.exit13.i, label %do_retain.i10.i

do_retain.i10.i:                                  ; preds = %bucle_arc_retain.exit.i
  %hdr.i11.i = getelementptr i8, ptr %.unpack1.unpack, i64 -16
  %rc.i12.i = load i64, ptr %hdr.i11.i, align 4
  %369 = add i64 %rc.i12.i, 1
  store i64 %369, ptr %hdr.i11.i, align 4
  br label %bucle_arc_retain.exit13.i

bucle_arc_retain.exit13.i:                        ; preds = %do_retain.i10.i, %bucle_arc_retain.exit.i
  %370 = icmp eq ptr %.unpack1.unpack4, null
  br i1 %370, label %bucle_arc_retain.exit17.i, label %do_retain.i14.i

do_retain.i14.i:                                  ; preds = %bucle_arc_retain.exit13.i
  %hdr.i15.i = getelementptr i8, ptr %.unpack1.unpack4, i64 -16
  %rc.i16.i = load i64, ptr %hdr.i15.i, align 4
  %371 = add i64 %rc.i16.i, 1
  store i64 %371, ptr %hdr.i15.i, align 4
  br label %bucle_arc_retain.exit17.i

bucle_arc_retain.exit17.i:                        ; preds = %do_retain.i14.i, %bucle_arc_retain.exit13.i
  %372 = icmp eq ptr %.unpack2.unpack, null
  br i1 %372, label %bucle_arc_retain.exit21.i, label %do_retain.i18.i

do_retain.i18.i:                                  ; preds = %bucle_arc_retain.exit17.i
  %hdr.i19.i = getelementptr i8, ptr %.unpack2.unpack, i64 -16
  %rc.i20.i = load i64, ptr %hdr.i19.i, align 4
  %373 = add i64 %rc.i20.i, 1
  store i64 %373, ptr %hdr.i19.i, align 4
  br label %bucle_arc_retain.exit21.i

bucle_arc_retain.exit21.i:                        ; preds = %do_retain.i18.i, %bucle_arc_retain.exit17.i
  %374 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 16
  %376 = load ptr, ptr %375, align 8, !tbaa !16
  store i8 43, ptr %376, align 1
  %377 = load ptr, ptr %375, align 8, !tbaa !16
  %378 = getelementptr inbounds nuw i8, ptr %377, i64 1
  store i8 0, ptr %378, align 1, !tbaa !21
  store i64 1, ptr %374, align 8, !tbaa !22
  br i1 %366, label %.thread.i, label %380

.thread.i:                                        ; preds = %bucle_arc_retain.exit21.i
  %379 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit.i

380:                                              ; preds = %bucle_arc_retain.exit21.i
  %381 = load i64, ptr %.unpack, align 8, !tbaa !22
  %382 = add i64 %381, 1
  %383 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %382)
  %384 = getelementptr inbounds nuw i8, ptr %.unpack, i64 16
  %385 = load ptr, ptr %384, align 8, !tbaa !16
  br label %pascal_string_concat.exit.i

pascal_string_concat.exit.i:                      ; preds = %380, %.thread.i
  %386 = phi ptr [ %383, %380 ], [ %379, %.thread.i ]
  %387 = phi i64 [ %382, %380 ], [ 1, %.thread.i ]
  %388 = phi i64 [ %381, %380 ], [ 0, %.thread.i ]
  %389 = phi ptr [ %385, %380 ], [ @kPascalEmptyStringData, %.thread.i ]
  %390 = getelementptr inbounds nuw i8, ptr %386, i64 16
  %391 = load ptr, ptr %390, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %391, ptr align 1 %389, i64 %388, i1 false)
  %392 = load ptr, ptr %390, align 8, !tbaa !16
  %393 = load ptr, ptr %375, align 8, !tbaa !16
  %394 = getelementptr inbounds i8, ptr %392, i64 %388
  %395 = load i8, ptr %393, align 1
  store i8 %395, ptr %394, align 1
  %396 = load ptr, ptr %390, align 8, !tbaa !16
  %397 = getelementptr inbounds i8, ptr %396, i64 %387
  store i8 0, ptr %397, align 1, !tbaa !21
  store i64 %387, ptr %386, align 8, !tbaa !22
  %hdr.i23.i = getelementptr i8, ptr %386, i64 -16
  %rc.i24.i = load i64, ptr %hdr.i23.i, align 8
  %398 = add i64 %rc.i24.i, 1
  store i64 %398, ptr %hdr.i23.i, align 8
  br i1 %366, label %bucle_arc_release.exit.i, label %do_release.i.i

do_release.i.i:                                   ; preds = %pascal_string_concat.exit.i
  %hdr.i25.i = getelementptr i8, ptr %.unpack, i64 -16
  %rc.i26.i = load i64, ptr %hdr.i25.i, align 4
  %rc1.i.i = add i64 %rc.i26.i, -1
  store i64 %rc1.i.i, ptr %hdr.i25.i, align 4
  %399 = icmp eq i64 %rc1.i.i, 0
  br i1 %399, label %do_free.i.i, label %bucle_arc_release.exit.i

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %.unpack, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %400 = add i32 %tid.i.i, -1
  %401 = icmp ult i32 %400, 63
  br i1 %401, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i600 = zext nneg i32 %tid.i.i to i64
  %slot.i.i601 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i600
  %desc.i.i = load ptr, ptr %slot.i.i601, align 8
  %402 = icmp eq ptr %desc.i.i, null
  br i1 %402, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %403 = icmp eq ptr %dtor.i.i, null
  br i1 %403, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %.unpack)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i25.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i, %do_release.i.i, %pascal_string_concat.exit.i
  %rc.i29.i = load i64, ptr %hdr.i23.i, align 4
  %rc1.i30.i = add i64 %rc.i29.i, -1
  store i64 %rc1.i30.i, ptr %hdr.i23.i, align 4
  %404 = icmp eq i64 %rc1.i30.i, 0
  br i1 %404, label %do_free.i31.i, label %bucle_arc_release.exit43.i

do_free.i31.i:                                    ; preds = %bucle_arc_release.exit.i
  %tidp.i32.i = getelementptr i8, ptr %386, i64 -8
  %tid.i33.i = load i32, ptr %tidp.i32.i, align 4
  %405 = add i32 %tid.i33.i, -1
  %406 = icmp ult i32 %405, 63
  br i1 %406, label %lookup_desc.i35.i, label %skip_dtor.i34.i

lookup_desc.i35.i:                                ; preds = %do_free.i31.i
  %idx.i36.i = zext nneg i32 %tid.i33.i to i64
  %slot.i37.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36.i
  %desc.i38.i = load ptr, ptr %slot.i37.i, align 8
  %407 = icmp eq ptr %desc.i38.i, null
  br i1 %407, label %skip_dtor.i34.i, label %read_dtor.i39.i

read_dtor.i39.i:                                  ; preds = %lookup_desc.i35.i
  %dtorp.i40.i = getelementptr inbounds nuw i8, ptr %desc.i38.i, i64 16
  %dtor.i41.i = load ptr, ptr %dtorp.i40.i, align 8
  %408 = icmp eq ptr %dtor.i41.i, null
  br i1 %408, label %skip_dtor.i34.i, label %call_dtor.i42.i

call_dtor.i42.i:                                  ; preds = %read_dtor.i39.i
  tail call void %dtor.i41.i(ptr nonnull %386)
  br label %skip_dtor.i34.i

skip_dtor.i34.i:                                  ; preds = %call_dtor.i42.i, %read_dtor.i39.i, %lookup_desc.i35.i, %do_free.i31.i
  tail call void @bucle_pool_free(ptr %hdr.i23.i)
  br label %bucle_arc_release.exit43.i

bucle_arc_release.exit43.i:                       ; preds = %skip_dtor.i34.i, %bucle_arc_release.exit.i
  %hdr.i45.i = getelementptr i8, ptr %374, i64 -16
  %rc.i46.i = load i64, ptr %hdr.i45.i, align 4
  %rc1.i47.i = add i64 %rc.i46.i, -1
  store i64 %rc1.i47.i, ptr %hdr.i45.i, align 4
  %409 = icmp eq i64 %rc1.i47.i, 0
  br i1 %409, label %do_free.i48.i, label %bucle_arc_release.exit60.i

do_free.i48.i:                                    ; preds = %bucle_arc_release.exit43.i
  %tidp.i49.i = getelementptr i8, ptr %374, i64 -8
  %tid.i50.i = load i32, ptr %tidp.i49.i, align 4
  %410 = add i32 %tid.i50.i, -1
  %411 = icmp ult i32 %410, 63
  br i1 %411, label %lookup_desc.i52.i, label %skip_dtor.i51.i

lookup_desc.i52.i:                                ; preds = %do_free.i48.i
  %idx.i53.i = zext nneg i32 %tid.i50.i to i64
  %slot.i54.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53.i
  %desc.i55.i = load ptr, ptr %slot.i54.i, align 8
  %412 = icmp eq ptr %desc.i55.i, null
  br i1 %412, label %skip_dtor.i51.i, label %read_dtor.i56.i

read_dtor.i56.i:                                  ; preds = %lookup_desc.i52.i
  %dtorp.i57.i = getelementptr inbounds nuw i8, ptr %desc.i55.i, i64 16
  %dtor.i58.i = load ptr, ptr %dtorp.i57.i, align 8
  %413 = icmp eq ptr %dtor.i58.i, null
  br i1 %413, label %skip_dtor.i51.i, label %call_dtor.i59.i

call_dtor.i59.i:                                  ; preds = %read_dtor.i56.i
  tail call void %dtor.i58.i(ptr nonnull %374)
  br label %skip_dtor.i51.i

skip_dtor.i51.i:                                  ; preds = %call_dtor.i59.i, %read_dtor.i56.i, %lookup_desc.i52.i, %do_free.i48.i
  tail call void @bucle_pool_free(ptr %hdr.i45.i)
  br label %bucle_arc_release.exit60.i

bucle_arc_release.exit60.i:                       ; preds = %skip_dtor.i51.i, %bucle_arc_release.exit43.i
  %414 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %415 = getelementptr inbounds nuw i8, ptr %414, i64 16
  %416 = load ptr, ptr %415, align 8, !tbaa !16
  store i8 43, ptr %416, align 1
  %417 = load ptr, ptr %415, align 8, !tbaa !16
  %418 = getelementptr inbounds nuw i8, ptr %417, i64 1
  store i8 0, ptr %418, align 1, !tbaa !21
  store i64 1, ptr %414, align 8, !tbaa !22
  %419 = load i64, ptr %386, align 8, !tbaa !22
  %420 = add i64 %419, 1
  %421 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %420)
  %422 = getelementptr inbounds nuw i8, ptr %421, i64 16
  %423 = load ptr, ptr %422, align 8, !tbaa !16
  %424 = load ptr, ptr %390, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %423, ptr align 1 %424, i64 %419, i1 false)
  %425 = load ptr, ptr %422, align 8, !tbaa !16
  %426 = load ptr, ptr %415, align 8, !tbaa !16
  %427 = getelementptr inbounds i8, ptr %425, i64 %419
  %428 = load i8, ptr %426, align 1
  store i8 %428, ptr %427, align 1
  %429 = load ptr, ptr %422, align 8, !tbaa !16
  %430 = getelementptr inbounds i8, ptr %429, i64 %420
  store i8 0, ptr %430, align 1, !tbaa !21
  store i64 %420, ptr %421, align 8, !tbaa !22
  %hdr.i62.i = getelementptr i8, ptr %421, i64 -16
  %rc.i63.i = load i64, ptr %hdr.i62.i, align 8
  %431 = add i64 %rc.i63.i, 1
  store i64 %431, ptr %hdr.i62.i, align 8
  %rc.i66.i = load i64, ptr %hdr.i23.i, align 8
  %rc1.i67.i = add i64 %rc.i66.i, -1
  store i64 %rc1.i67.i, ptr %hdr.i23.i, align 8
  %432 = icmp eq i64 %rc1.i67.i, 0
  br i1 %432, label %do_free.i68.i, label %bucle_arc_release.exit80.i

do_free.i68.i:                                    ; preds = %bucle_arc_release.exit60.i
  %tidp.i69.i = getelementptr i8, ptr %386, i64 -8
  %tid.i70.i = load i32, ptr %tidp.i69.i, align 4
  %433 = add i32 %tid.i70.i, -1
  %434 = icmp ult i32 %433, 63
  br i1 %434, label %lookup_desc.i72.i, label %skip_dtor.i71.i

lookup_desc.i72.i:                                ; preds = %do_free.i68.i
  %idx.i73.i = zext nneg i32 %tid.i70.i to i64
  %slot.i74.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i73.i
  %desc.i75.i = load ptr, ptr %slot.i74.i, align 8
  %435 = icmp eq ptr %desc.i75.i, null
  br i1 %435, label %skip_dtor.i71.i, label %read_dtor.i76.i

read_dtor.i76.i:                                  ; preds = %lookup_desc.i72.i
  %dtorp.i77.i = getelementptr inbounds nuw i8, ptr %desc.i75.i, i64 16
  %dtor.i78.i = load ptr, ptr %dtorp.i77.i, align 8
  %436 = icmp eq ptr %dtor.i78.i, null
  br i1 %436, label %skip_dtor.i71.i, label %call_dtor.i79.i

call_dtor.i79.i:                                  ; preds = %read_dtor.i76.i
  tail call void %dtor.i78.i(ptr nonnull %386)
  br label %skip_dtor.i71.i

skip_dtor.i71.i:                                  ; preds = %call_dtor.i79.i, %read_dtor.i76.i, %lookup_desc.i72.i, %do_free.i68.i
  tail call void @bucle_pool_free(ptr %hdr.i23.i)
  br label %bucle_arc_release.exit80.i

bucle_arc_release.exit80.i:                       ; preds = %skip_dtor.i71.i, %bucle_arc_release.exit60.i
  %rc.i83.i = load i64, ptr %hdr.i62.i, align 4
  %rc1.i84.i = add i64 %rc.i83.i, -1
  store i64 %rc1.i84.i, ptr %hdr.i62.i, align 4
  %437 = icmp eq i64 %rc1.i84.i, 0
  br i1 %437, label %do_free.i85.i, label %bucle_arc_release.exit97.i

do_free.i85.i:                                    ; preds = %bucle_arc_release.exit80.i
  %tidp.i86.i = getelementptr i8, ptr %421, i64 -8
  %tid.i87.i = load i32, ptr %tidp.i86.i, align 4
  %438 = add i32 %tid.i87.i, -1
  %439 = icmp ult i32 %438, 63
  br i1 %439, label %lookup_desc.i89.i, label %skip_dtor.i88.i

lookup_desc.i89.i:                                ; preds = %do_free.i85.i
  %idx.i90.i = zext nneg i32 %tid.i87.i to i64
  %slot.i91.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i90.i
  %desc.i92.i = load ptr, ptr %slot.i91.i, align 8
  %440 = icmp eq ptr %desc.i92.i, null
  br i1 %440, label %skip_dtor.i88.i, label %read_dtor.i93.i

read_dtor.i93.i:                                  ; preds = %lookup_desc.i89.i
  %dtorp.i94.i = getelementptr inbounds nuw i8, ptr %desc.i92.i, i64 16
  %dtor.i95.i = load ptr, ptr %dtorp.i94.i, align 8
  %441 = icmp eq ptr %dtor.i95.i, null
  br i1 %441, label %skip_dtor.i88.i, label %call_dtor.i96.i

call_dtor.i96.i:                                  ; preds = %read_dtor.i93.i
  tail call void %dtor.i95.i(ptr nonnull %421)
  br label %skip_dtor.i88.i

skip_dtor.i88.i:                                  ; preds = %call_dtor.i96.i, %read_dtor.i93.i, %lookup_desc.i89.i, %do_free.i85.i
  tail call void @bucle_pool_free(ptr %hdr.i62.i)
  br label %bucle_arc_release.exit97.i

bucle_arc_release.exit97.i:                       ; preds = %skip_dtor.i88.i, %bucle_arc_release.exit80.i
  %hdr.i99.i = getelementptr i8, ptr %414, i64 -16
  %rc.i100.i = load i64, ptr %hdr.i99.i, align 4
  %rc1.i101.i = add i64 %rc.i100.i, -1
  store i64 %rc1.i101.i, ptr %hdr.i99.i, align 4
  %442 = icmp eq i64 %rc1.i101.i, 0
  br i1 %442, label %do_free.i102.i, label %bucle_arc_release.exit114.i

do_free.i102.i:                                   ; preds = %bucle_arc_release.exit97.i
  %tidp.i103.i = getelementptr i8, ptr %414, i64 -8
  %tid.i104.i = load i32, ptr %tidp.i103.i, align 4
  %443 = add i32 %tid.i104.i, -1
  %444 = icmp ult i32 %443, 63
  br i1 %444, label %lookup_desc.i106.i, label %skip_dtor.i105.i

lookup_desc.i106.i:                               ; preds = %do_free.i102.i
  %idx.i107.i = zext nneg i32 %tid.i104.i to i64
  %slot.i108.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i107.i
  %desc.i109.i = load ptr, ptr %slot.i108.i, align 8
  %445 = icmp eq ptr %desc.i109.i, null
  br i1 %445, label %skip_dtor.i105.i, label %read_dtor.i110.i

read_dtor.i110.i:                                 ; preds = %lookup_desc.i106.i
  %dtorp.i111.i = getelementptr inbounds nuw i8, ptr %desc.i109.i, i64 16
  %dtor.i112.i = load ptr, ptr %dtorp.i111.i, align 8
  %446 = icmp eq ptr %dtor.i112.i, null
  br i1 %446, label %skip_dtor.i105.i, label %call_dtor.i113.i

call_dtor.i113.i:                                 ; preds = %read_dtor.i110.i
  tail call void %dtor.i112.i(ptr nonnull %414)
  br label %skip_dtor.i105.i

skip_dtor.i105.i:                                 ; preds = %call_dtor.i113.i, %read_dtor.i110.i, %lookup_desc.i106.i, %do_free.i102.i
  tail call void @bucle_pool_free(ptr %hdr.i99.i)
  br label %bucle_arc_release.exit114.i

bucle_arc_release.exit114.i:                      ; preds = %skip_dtor.i105.i, %bucle_arc_release.exit97.i
  %447 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %448 = getelementptr inbounds nuw i8, ptr %447, i64 16
  %449 = load ptr, ptr %448, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %449, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.42, i64 6, i1 false)
  %450 = load ptr, ptr %448, align 8, !tbaa !16
  %451 = getelementptr inbounds nuw i8, ptr %450, i64 6
  store i8 0, ptr %451, align 1, !tbaa !21
  store i64 6, ptr %447, align 8, !tbaa !22
  %452 = load ptr, ptr %448, align 8, !tbaa !16
  %453 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %452) #23
  %454 = load ptr, ptr %422, align 8, !tbaa !16
  %455 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %454) #23
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %hdr.i116.i = getelementptr i8, ptr %447, i64 -16
  %rc.i117.i = load i64, ptr %hdr.i116.i, align 8
  %rc1.i118.i = add i64 %rc.i117.i, -1
  store i64 %rc1.i118.i, ptr %hdr.i116.i, align 8
  %456 = icmp eq i64 %rc1.i118.i, 0
  br i1 %456, label %do_free.i119.i, label %bucle_arc_release.exit131.i

do_free.i119.i:                                   ; preds = %bucle_arc_release.exit114.i
  %tidp.i120.i = getelementptr i8, ptr %447, i64 -8
  %tid.i121.i = load i32, ptr %tidp.i120.i, align 4
  %457 = add i32 %tid.i121.i, -1
  %458 = icmp ult i32 %457, 63
  br i1 %458, label %lookup_desc.i123.i, label %skip_dtor.i122.i

lookup_desc.i123.i:                               ; preds = %do_free.i119.i
  %idx.i124.i = zext nneg i32 %tid.i121.i to i64
  %slot.i125.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i124.i
  %desc.i126.i = load ptr, ptr %slot.i125.i, align 8
  %459 = icmp eq ptr %desc.i126.i, null
  br i1 %459, label %skip_dtor.i122.i, label %read_dtor.i127.i

read_dtor.i127.i:                                 ; preds = %lookup_desc.i123.i
  %dtorp.i128.i = getelementptr inbounds nuw i8, ptr %desc.i126.i, i64 16
  %dtor.i129.i = load ptr, ptr %dtorp.i128.i, align 8
  %460 = icmp eq ptr %dtor.i129.i, null
  br i1 %460, label %skip_dtor.i122.i, label %call_dtor.i130.i

call_dtor.i130.i:                                 ; preds = %read_dtor.i127.i
  tail call void %dtor.i129.i(ptr nonnull %447)
  br label %skip_dtor.i122.i

skip_dtor.i122.i:                                 ; preds = %call_dtor.i130.i, %read_dtor.i127.i, %lookup_desc.i123.i, %do_free.i119.i
  tail call void @bucle_pool_free(ptr %hdr.i116.i)
  br label %bucle_arc_release.exit131.i

bucle_arc_release.exit131.i:                      ; preds = %skip_dtor.i122.i, %bucle_arc_release.exit114.i
  %rc.i134.i = load i64, ptr %hdr.i62.i, align 4
  %rc1.i135.i = add i64 %rc.i134.i, -1
  store i64 %rc1.i135.i, ptr %hdr.i62.i, align 4
  %461 = icmp eq i64 %rc1.i135.i, 0
  br i1 %461, label %do_free.i136.i, label %bucle_arc_release.exit148.i

do_free.i136.i:                                   ; preds = %bucle_arc_release.exit131.i
  %tidp.i137.i = getelementptr i8, ptr %421, i64 -8
  %tid.i138.i = load i32, ptr %tidp.i137.i, align 4
  %462 = add i32 %tid.i138.i, -1
  %463 = icmp ult i32 %462, 63
  br i1 %463, label %lookup_desc.i140.i, label %skip_dtor.i139.i

lookup_desc.i140.i:                               ; preds = %do_free.i136.i
  %idx.i141.i = zext nneg i32 %tid.i138.i to i64
  %slot.i142.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i141.i
  %desc.i143.i = load ptr, ptr %slot.i142.i, align 8
  %464 = icmp eq ptr %desc.i143.i, null
  br i1 %464, label %skip_dtor.i139.i, label %read_dtor.i144.i

read_dtor.i144.i:                                 ; preds = %lookup_desc.i140.i
  %dtorp.i145.i = getelementptr inbounds nuw i8, ptr %desc.i143.i, i64 16
  %dtor.i146.i = load ptr, ptr %dtorp.i145.i, align 8
  %465 = icmp eq ptr %dtor.i146.i, null
  br i1 %465, label %skip_dtor.i139.i, label %call_dtor.i147.i

call_dtor.i147.i:                                 ; preds = %read_dtor.i144.i
  tail call void %dtor.i146.i(ptr nonnull %421)
  br label %skip_dtor.i139.i

skip_dtor.i139.i:                                 ; preds = %call_dtor.i147.i, %read_dtor.i144.i, %lookup_desc.i140.i, %do_free.i136.i
  tail call void @bucle_pool_free(ptr %hdr.i62.i)
  br label %bucle_arc_release.exit148.i

bucle_arc_release.exit148.i:                      ; preds = %skip_dtor.i139.i, %bucle_arc_release.exit131.i
  br i1 %368, label %bucle_arc_release.exit165.i, label %do_release.i149.i

do_release.i149.i:                                ; preds = %bucle_arc_release.exit148.i
  %hdr.i150.i = getelementptr i8, ptr %.unpack1.unpack, i64 -16
  %rc.i151.i = load i64, ptr %hdr.i150.i, align 4
  %rc1.i152.i = add i64 %rc.i151.i, -1
  store i64 %rc1.i152.i, ptr %hdr.i150.i, align 4
  %466 = icmp eq i64 %rc1.i152.i, 0
  br i1 %466, label %do_free.i153.i, label %bucle_arc_release.exit165.i

do_free.i153.i:                                   ; preds = %do_release.i149.i
  %tidp.i154.i = getelementptr i8, ptr %.unpack1.unpack, i64 -8
  %tid.i155.i = load i32, ptr %tidp.i154.i, align 4
  %467 = add i32 %tid.i155.i, -1
  %468 = icmp ult i32 %467, 63
  br i1 %468, label %lookup_desc.i157.i, label %skip_dtor.i156.i

lookup_desc.i157.i:                               ; preds = %do_free.i153.i
  %idx.i158.i = zext nneg i32 %tid.i155.i to i64
  %slot.i159.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i158.i
  %desc.i160.i = load ptr, ptr %slot.i159.i, align 8
  %469 = icmp eq ptr %desc.i160.i, null
  br i1 %469, label %skip_dtor.i156.i, label %read_dtor.i161.i

read_dtor.i161.i:                                 ; preds = %lookup_desc.i157.i
  %dtorp.i162.i = getelementptr inbounds nuw i8, ptr %desc.i160.i, i64 16
  %dtor.i163.i = load ptr, ptr %dtorp.i162.i, align 8
  %470 = icmp eq ptr %dtor.i163.i, null
  br i1 %470, label %skip_dtor.i156.i, label %call_dtor.i164.i

call_dtor.i164.i:                                 ; preds = %read_dtor.i161.i
  tail call void %dtor.i163.i(ptr nonnull %.unpack1.unpack)
  br label %skip_dtor.i156.i

skip_dtor.i156.i:                                 ; preds = %call_dtor.i164.i, %read_dtor.i161.i, %lookup_desc.i157.i, %do_free.i153.i
  tail call void @bucle_pool_free(ptr %hdr.i150.i)
  br label %bucle_arc_release.exit165.i

bucle_arc_release.exit165.i:                      ; preds = %skip_dtor.i156.i, %do_release.i149.i, %bucle_arc_release.exit148.i
  br i1 %370, label %bucle_arc_release.exit182.i, label %do_release.i166.i

do_release.i166.i:                                ; preds = %bucle_arc_release.exit165.i
  %hdr.i167.i = getelementptr i8, ptr %.unpack1.unpack4, i64 -16
  %rc.i168.i = load i64, ptr %hdr.i167.i, align 4
  %rc1.i169.i = add i64 %rc.i168.i, -1
  store i64 %rc1.i169.i, ptr %hdr.i167.i, align 4
  %471 = icmp eq i64 %rc1.i169.i, 0
  br i1 %471, label %do_free.i170.i, label %bucle_arc_release.exit182.i

do_free.i170.i:                                   ; preds = %do_release.i166.i
  %tidp.i171.i = getelementptr i8, ptr %.unpack1.unpack4, i64 -8
  %tid.i172.i = load i32, ptr %tidp.i171.i, align 4
  %472 = add i32 %tid.i172.i, -1
  %473 = icmp ult i32 %472, 63
  br i1 %473, label %lookup_desc.i174.i, label %skip_dtor.i173.i

lookup_desc.i174.i:                               ; preds = %do_free.i170.i
  %idx.i175.i = zext nneg i32 %tid.i172.i to i64
  %slot.i176.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i175.i
  %desc.i177.i = load ptr, ptr %slot.i176.i, align 8
  %474 = icmp eq ptr %desc.i177.i, null
  br i1 %474, label %skip_dtor.i173.i, label %read_dtor.i178.i

read_dtor.i178.i:                                 ; preds = %lookup_desc.i174.i
  %dtorp.i179.i = getelementptr inbounds nuw i8, ptr %desc.i177.i, i64 16
  %dtor.i180.i = load ptr, ptr %dtorp.i179.i, align 8
  %475 = icmp eq ptr %dtor.i180.i, null
  br i1 %475, label %skip_dtor.i173.i, label %call_dtor.i181.i

call_dtor.i181.i:                                 ; preds = %read_dtor.i178.i
  tail call void %dtor.i180.i(ptr nonnull %.unpack1.unpack4)
  br label %skip_dtor.i173.i

skip_dtor.i173.i:                                 ; preds = %call_dtor.i181.i, %read_dtor.i178.i, %lookup_desc.i174.i, %do_free.i170.i
  tail call void @bucle_pool_free(ptr %hdr.i167.i)
  br label %bucle_arc_release.exit182.i

bucle_arc_release.exit182.i:                      ; preds = %skip_dtor.i173.i, %do_release.i166.i, %bucle_arc_release.exit165.i
  br i1 %372, label %__bucle.src.10.writefield.exit, label %do_release.i183.i

do_release.i183.i:                                ; preds = %bucle_arc_release.exit182.i
  %hdr.i184.i = getelementptr i8, ptr %.unpack2.unpack, i64 -16
  %rc.i185.i = load i64, ptr %hdr.i184.i, align 4
  %rc1.i186.i = add i64 %rc.i185.i, -1
  store i64 %rc1.i186.i, ptr %hdr.i184.i, align 4
  %476 = icmp eq i64 %rc1.i186.i, 0
  br i1 %476, label %do_free.i187.i, label %__bucle.src.10.writefield.exit

do_free.i187.i:                                   ; preds = %do_release.i183.i
  %tidp.i188.i = getelementptr i8, ptr %.unpack2.unpack, i64 -8
  %tid.i189.i = load i32, ptr %tidp.i188.i, align 4
  %477 = add i32 %tid.i189.i, -1
  %478 = icmp ult i32 %477, 63
  br i1 %478, label %lookup_desc.i191.i, label %skip_dtor.i190.i

lookup_desc.i191.i:                               ; preds = %do_free.i187.i
  %idx.i192.i = zext nneg i32 %tid.i189.i to i64
  %slot.i193.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i192.i
  %desc.i194.i = load ptr, ptr %slot.i193.i, align 8
  %479 = icmp eq ptr %desc.i194.i, null
  br i1 %479, label %skip_dtor.i190.i, label %read_dtor.i195.i

read_dtor.i195.i:                                 ; preds = %lookup_desc.i191.i
  %dtorp.i196.i = getelementptr inbounds nuw i8, ptr %desc.i194.i, i64 16
  %dtor.i197.i = load ptr, ptr %dtorp.i196.i, align 8
  %480 = icmp eq ptr %dtor.i197.i, null
  br i1 %480, label %skip_dtor.i190.i, label %call_dtor.i198.i

call_dtor.i198.i:                                 ; preds = %read_dtor.i195.i
  tail call void %dtor.i197.i(ptr nonnull %.unpack2.unpack)
  br label %skip_dtor.i190.i

skip_dtor.i190.i:                                 ; preds = %call_dtor.i198.i, %read_dtor.i195.i, %lookup_desc.i191.i, %do_free.i187.i
  tail call void @bucle_pool_free(ptr %hdr.i184.i)
  br label %__bucle.src.10.writefield.exit

__bucle.src.10.writefield.exit:                   ; preds = %bucle_arc_release.exit182.i, %do_release.i183.i, %skip_dtor.i190.i
  %.unpack7 = load ptr, ptr @__bucle.src.1.r, align 16
  %.unpack8.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %.unpack8.unpack11 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %.unpack9.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %481 = icmp eq ptr %.unpack7, null
  br i1 %481, label %bucle_arc_retain.exit.i608, label %do_retain.i.i605

do_retain.i.i605:                                 ; preds = %__bucle.src.10.writefield.exit
  %hdr.i.i606 = getelementptr i8, ptr %.unpack7, i64 -16
  %rc.i.i607 = load i64, ptr %hdr.i.i606, align 4
  %482 = add i64 %rc.i.i607, 1
  store i64 %482, ptr %hdr.i.i606, align 4
  br label %bucle_arc_retain.exit.i608

bucle_arc_retain.exit.i608:                       ; preds = %do_retain.i.i605, %__bucle.src.10.writefield.exit
  %483 = icmp eq ptr %.unpack8.unpack, null
  br i1 %483, label %bucle_arc_retain.exit13.i612, label %do_retain.i10.i609

do_retain.i10.i609:                               ; preds = %bucle_arc_retain.exit.i608
  %hdr.i11.i610 = getelementptr i8, ptr %.unpack8.unpack, i64 -16
  %rc.i12.i611 = load i64, ptr %hdr.i11.i610, align 4
  %484 = add i64 %rc.i12.i611, 1
  store i64 %484, ptr %hdr.i11.i610, align 4
  br label %bucle_arc_retain.exit13.i612

bucle_arc_retain.exit13.i612:                     ; preds = %do_retain.i10.i609, %bucle_arc_retain.exit.i608
  %485 = icmp eq ptr %.unpack8.unpack11, null
  br i1 %485, label %bucle_arc_retain.exit17.i616, label %do_retain.i14.i613

do_retain.i14.i613:                               ; preds = %bucle_arc_retain.exit13.i612
  %hdr.i15.i614 = getelementptr i8, ptr %.unpack8.unpack11, i64 -16
  %rc.i16.i615 = load i64, ptr %hdr.i15.i614, align 4
  %486 = add i64 %rc.i16.i615, 1
  store i64 %486, ptr %hdr.i15.i614, align 4
  br label %bucle_arc_retain.exit17.i616

bucle_arc_retain.exit17.i616:                     ; preds = %do_retain.i14.i613, %bucle_arc_retain.exit13.i612
  %487 = icmp eq ptr %.unpack9.unpack, null
  br i1 %487, label %bucle_arc_retain.exit21.i620, label %do_retain.i18.i617

do_retain.i18.i617:                               ; preds = %bucle_arc_retain.exit17.i616
  %hdr.i19.i618 = getelementptr i8, ptr %.unpack9.unpack, i64 -16
  %rc.i20.i619 = load i64, ptr %hdr.i19.i618, align 4
  %488 = add i64 %rc.i20.i619, 1
  store i64 %488, ptr %hdr.i19.i618, align 4
  br label %bucle_arc_retain.exit21.i620

bucle_arc_retain.exit21.i620:                     ; preds = %do_retain.i18.i617, %bucle_arc_retain.exit17.i616
  %489 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %490 = getelementptr inbounds nuw i8, ptr %489, i64 16
  %491 = load ptr, ptr %490, align 8, !tbaa !16
  store i8 120, ptr %491, align 1
  %492 = load ptr, ptr %490, align 8, !tbaa !16
  %493 = getelementptr inbounds nuw i8, ptr %492, i64 1
  store i8 0, ptr %493, align 1, !tbaa !21
  store i64 1, ptr %489, align 8, !tbaa !22
  %hdr.i23.i621 = getelementptr i8, ptr %489, i64 -16
  %rc.i24.i622 = load i64, ptr %hdr.i23.i621, align 8
  %494 = add i64 %rc.i24.i622, 1
  store i64 %494, ptr %hdr.i23.i621, align 8
  br i1 %483, label %bucle_arc_release.exit.i627, label %do_release.i.i623

do_release.i.i623:                                ; preds = %bucle_arc_retain.exit21.i620
  %hdr.i25.i624 = getelementptr i8, ptr %.unpack8.unpack, i64 -16
  %rc.i26.i625 = load i64, ptr %hdr.i25.i624, align 4
  %rc1.i.i626 = add i64 %rc.i26.i625, -1
  store i64 %rc1.i.i626, ptr %hdr.i25.i624, align 4
  %495 = icmp eq i64 %rc1.i.i626, 0
  br i1 %495, label %do_free.i.i662, label %bucle_arc_release.exit.i627

do_free.i.i662:                                   ; preds = %do_release.i.i623
  %tidp.i.i663 = getelementptr i8, ptr %.unpack8.unpack, i64 -8
  %tid.i.i664 = load i32, ptr %tidp.i.i663, align 4
  %496 = add i32 %tid.i.i664, -1
  %497 = icmp ult i32 %496, 63
  br i1 %497, label %lookup_desc.i.i666, label %skip_dtor.i.i665

lookup_desc.i.i666:                               ; preds = %do_free.i.i662
  %idx.i.i667 = zext nneg i32 %tid.i.i664 to i64
  %slot.i.i668 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i667
  %desc.i.i669 = load ptr, ptr %slot.i.i668, align 8
  %498 = icmp eq ptr %desc.i.i669, null
  br i1 %498, label %skip_dtor.i.i665, label %read_dtor.i.i670

read_dtor.i.i670:                                 ; preds = %lookup_desc.i.i666
  %dtorp.i.i671 = getelementptr inbounds nuw i8, ptr %desc.i.i669, i64 16
  %dtor.i.i672 = load ptr, ptr %dtorp.i.i671, align 8
  %499 = icmp eq ptr %dtor.i.i672, null
  br i1 %499, label %skip_dtor.i.i665, label %call_dtor.i.i673

call_dtor.i.i673:                                 ; preds = %read_dtor.i.i670
  tail call void %dtor.i.i672(ptr nonnull %.unpack8.unpack)
  br label %skip_dtor.i.i665

skip_dtor.i.i665:                                 ; preds = %call_dtor.i.i673, %read_dtor.i.i670, %lookup_desc.i.i666, %do_free.i.i662
  tail call void @bucle_pool_free(ptr %hdr.i25.i624)
  br label %bucle_arc_release.exit.i627

bucle_arc_release.exit.i627:                      ; preds = %skip_dtor.i.i665, %do_release.i.i623, %bucle_arc_retain.exit21.i620
  %rc.i29.i628 = load i64, ptr %hdr.i23.i621, align 4
  %rc1.i30.i629 = add i64 %rc.i29.i628, -1
  store i64 %rc1.i30.i629, ptr %hdr.i23.i621, align 4
  %500 = icmp eq i64 %rc1.i30.i629, 0
  br i1 %500, label %do_free.i31.i650, label %bucle_arc_release.exit43.i630

do_free.i31.i650:                                 ; preds = %bucle_arc_release.exit.i627
  %tidp.i32.i651 = getelementptr i8, ptr %489, i64 -8
  %tid.i33.i652 = load i32, ptr %tidp.i32.i651, align 4
  %501 = add i32 %tid.i33.i652, -1
  %502 = icmp ult i32 %501, 63
  br i1 %502, label %lookup_desc.i35.i654, label %skip_dtor.i34.i653

lookup_desc.i35.i654:                             ; preds = %do_free.i31.i650
  %idx.i36.i655 = zext nneg i32 %tid.i33.i652 to i64
  %slot.i37.i656 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36.i655
  %desc.i38.i657 = load ptr, ptr %slot.i37.i656, align 8
  %503 = icmp eq ptr %desc.i38.i657, null
  br i1 %503, label %skip_dtor.i34.i653, label %read_dtor.i39.i658

read_dtor.i39.i658:                               ; preds = %lookup_desc.i35.i654
  %dtorp.i40.i659 = getelementptr inbounds nuw i8, ptr %desc.i38.i657, i64 16
  %dtor.i41.i660 = load ptr, ptr %dtorp.i40.i659, align 8
  %504 = icmp eq ptr %dtor.i41.i660, null
  br i1 %504, label %skip_dtor.i34.i653, label %call_dtor.i42.i661

call_dtor.i42.i661:                               ; preds = %read_dtor.i39.i658
  tail call void %dtor.i41.i660(ptr nonnull %489)
  br label %skip_dtor.i34.i653

skip_dtor.i34.i653:                               ; preds = %call_dtor.i42.i661, %read_dtor.i39.i658, %lookup_desc.i35.i654, %do_free.i31.i650
  tail call void @bucle_pool_free(ptr %hdr.i23.i621)
  br label %bucle_arc_release.exit43.i630

bucle_arc_release.exit43.i630:                    ; preds = %skip_dtor.i34.i653, %bucle_arc_release.exit.i627
  %505 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 12)
  %506 = getelementptr inbounds nuw i8, ptr %505, i64 16
  %507 = load ptr, ptr %506, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(12) %507, ptr noundef nonnull align 1 dereferenceable(12) @.str.lit.91, i64 12, i1 false)
  %508 = load ptr, ptr %506, align 8, !tbaa !16
  %509 = getelementptr inbounds nuw i8, ptr %508, i64 12
  store i8 0, ptr %509, align 1, !tbaa !21
  store i64 12, ptr %505, align 8, !tbaa !22
  %510 = load ptr, ptr %506, align 8, !tbaa !16
  %511 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %510) #23
  %512 = load ptr, ptr %490, align 8, !tbaa !16
  %513 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %512) #23
  %514 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %515 = getelementptr inbounds nuw i8, ptr %514, i64 16
  %516 = load ptr, ptr %515, align 8, !tbaa !16
  store i8 32, ptr %516, align 1
  %517 = load ptr, ptr %515, align 8, !tbaa !16
  %518 = getelementptr inbounds nuw i8, ptr %517, i64 1
  store i8 0, ptr %518, align 1, !tbaa !21
  store i64 1, ptr %514, align 8, !tbaa !22
  %519 = load ptr, ptr %515, align 8, !tbaa !16
  %520 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %519) #23
  br i1 %485, label %write_cstr.exit.i, label %521

521:                                              ; preds = %bucle_arc_release.exit43.i630
  %522 = getelementptr inbounds nuw i8, ptr %.unpack8.unpack11, i64 16
  %523 = load ptr, ptr %522, align 8, !tbaa !16
  br label %write_cstr.exit.i

write_cstr.exit.i:                                ; preds = %521, %bucle_arc_release.exit43.i630
  %524 = phi ptr [ %523, %521 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit43.i630 ]
  %525 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %524) #23
  %putchar.i.i631 = tail call i32 @putchar(i32 10)
  %hdr.i45.i632 = getelementptr i8, ptr %514, i64 -16
  %rc.i46.i633 = load i64, ptr %hdr.i45.i632, align 4
  %rc1.i47.i634 = add i64 %rc.i46.i633, -1
  store i64 %rc1.i47.i634, ptr %hdr.i45.i632, align 4
  %526 = icmp eq i64 %rc1.i47.i634, 0
  br i1 %526, label %do_free.i48.i638, label %bucle_arc_release.exit60.i635

do_free.i48.i638:                                 ; preds = %write_cstr.exit.i
  %tidp.i49.i639 = getelementptr i8, ptr %514, i64 -8
  %tid.i50.i640 = load i32, ptr %tidp.i49.i639, align 4
  %527 = add i32 %tid.i50.i640, -1
  %528 = icmp ult i32 %527, 63
  br i1 %528, label %lookup_desc.i52.i642, label %skip_dtor.i51.i641

lookup_desc.i52.i642:                             ; preds = %do_free.i48.i638
  %idx.i53.i643 = zext nneg i32 %tid.i50.i640 to i64
  %slot.i54.i644 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53.i643
  %desc.i55.i645 = load ptr, ptr %slot.i54.i644, align 8
  %529 = icmp eq ptr %desc.i55.i645, null
  br i1 %529, label %skip_dtor.i51.i641, label %read_dtor.i56.i646

read_dtor.i56.i646:                               ; preds = %lookup_desc.i52.i642
  %dtorp.i57.i647 = getelementptr inbounds nuw i8, ptr %desc.i55.i645, i64 16
  %dtor.i58.i648 = load ptr, ptr %dtorp.i57.i647, align 8
  %530 = icmp eq ptr %dtor.i58.i648, null
  br i1 %530, label %skip_dtor.i51.i641, label %call_dtor.i59.i649

call_dtor.i59.i649:                               ; preds = %read_dtor.i56.i646
  tail call void %dtor.i58.i648(ptr nonnull %514)
  br label %skip_dtor.i51.i641

skip_dtor.i51.i641:                               ; preds = %call_dtor.i59.i649, %read_dtor.i56.i646, %lookup_desc.i52.i642, %do_free.i48.i638
  tail call void @bucle_pool_free(ptr %hdr.i45.i632)
  br label %bucle_arc_release.exit60.i635

bucle_arc_release.exit60.i635:                    ; preds = %skip_dtor.i51.i641, %write_cstr.exit.i
  %hdr.i62.i636 = getelementptr i8, ptr %505, i64 -16
  %rc.i63.i637 = load i64, ptr %hdr.i62.i636, align 4
  %rc1.i64.i = add i64 %rc.i63.i637, -1
  store i64 %rc1.i64.i, ptr %hdr.i62.i636, align 4
  %531 = icmp eq i64 %rc1.i64.i, 0
  br i1 %531, label %do_free.i65.i, label %bucle_arc_release.exit77.i

do_free.i65.i:                                    ; preds = %bucle_arc_release.exit60.i635
  %tidp.i66.i = getelementptr i8, ptr %505, i64 -8
  %tid.i67.i = load i32, ptr %tidp.i66.i, align 4
  %532 = add i32 %tid.i67.i, -1
  %533 = icmp ult i32 %532, 63
  br i1 %533, label %lookup_desc.i69.i, label %skip_dtor.i68.i

lookup_desc.i69.i:                                ; preds = %do_free.i65.i
  %idx.i70.i = zext nneg i32 %tid.i67.i to i64
  %slot.i71.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i70.i
  %desc.i72.i = load ptr, ptr %slot.i71.i, align 8
  %534 = icmp eq ptr %desc.i72.i, null
  br i1 %534, label %skip_dtor.i68.i, label %read_dtor.i73.i

read_dtor.i73.i:                                  ; preds = %lookup_desc.i69.i
  %dtorp.i74.i = getelementptr inbounds nuw i8, ptr %desc.i72.i, i64 16
  %dtor.i75.i = load ptr, ptr %dtorp.i74.i, align 8
  %535 = icmp eq ptr %dtor.i75.i, null
  br i1 %535, label %skip_dtor.i68.i, label %call_dtor.i76.i

call_dtor.i76.i:                                  ; preds = %read_dtor.i73.i
  tail call void %dtor.i75.i(ptr nonnull %505)
  br label %skip_dtor.i68.i

skip_dtor.i68.i:                                  ; preds = %call_dtor.i76.i, %read_dtor.i73.i, %lookup_desc.i69.i, %do_free.i65.i
  tail call void @bucle_pool_free(ptr %hdr.i62.i636)
  br label %bucle_arc_release.exit77.i

bucle_arc_release.exit77.i:                       ; preds = %skip_dtor.i68.i, %bucle_arc_release.exit60.i635
  br i1 %481, label %bucle_arc_release.exit94.i, label %do_release.i78.i

do_release.i78.i:                                 ; preds = %bucle_arc_release.exit77.i
  %hdr.i79.i = getelementptr i8, ptr %.unpack7, i64 -16
  %rc.i80.i = load i64, ptr %hdr.i79.i, align 4
  %rc1.i81.i = add i64 %rc.i80.i, -1
  store i64 %rc1.i81.i, ptr %hdr.i79.i, align 4
  %536 = icmp eq i64 %rc1.i81.i, 0
  br i1 %536, label %do_free.i82.i, label %bucle_arc_release.exit94.i

do_free.i82.i:                                    ; preds = %do_release.i78.i
  %tidp.i83.i = getelementptr i8, ptr %.unpack7, i64 -8
  %tid.i84.i = load i32, ptr %tidp.i83.i, align 4
  %537 = add i32 %tid.i84.i, -1
  %538 = icmp ult i32 %537, 63
  br i1 %538, label %lookup_desc.i86.i, label %skip_dtor.i85.i

lookup_desc.i86.i:                                ; preds = %do_free.i82.i
  %idx.i87.i = zext nneg i32 %tid.i84.i to i64
  %slot.i88.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i87.i
  %desc.i89.i = load ptr, ptr %slot.i88.i, align 8
  %539 = icmp eq ptr %desc.i89.i, null
  br i1 %539, label %skip_dtor.i85.i, label %read_dtor.i90.i

read_dtor.i90.i:                                  ; preds = %lookup_desc.i86.i
  %dtorp.i91.i = getelementptr inbounds nuw i8, ptr %desc.i89.i, i64 16
  %dtor.i92.i = load ptr, ptr %dtorp.i91.i, align 8
  %540 = icmp eq ptr %dtor.i92.i, null
  br i1 %540, label %skip_dtor.i85.i, label %call_dtor.i93.i

call_dtor.i93.i:                                  ; preds = %read_dtor.i90.i
  tail call void %dtor.i92.i(ptr nonnull %.unpack7)
  br label %skip_dtor.i85.i

skip_dtor.i85.i:                                  ; preds = %call_dtor.i93.i, %read_dtor.i90.i, %lookup_desc.i86.i, %do_free.i82.i
  tail call void @bucle_pool_free(ptr %hdr.i79.i)
  br label %bucle_arc_release.exit94.i

bucle_arc_release.exit94.i:                       ; preds = %skip_dtor.i85.i, %do_release.i78.i, %bucle_arc_release.exit77.i
  %rc.i97.i = load i64, ptr %hdr.i23.i621, align 4
  %rc1.i98.i = add i64 %rc.i97.i, -1
  store i64 %rc1.i98.i, ptr %hdr.i23.i621, align 4
  %541 = icmp eq i64 %rc1.i98.i, 0
  br i1 %541, label %do_free.i99.i, label %bucle_arc_release.exit111.i

do_free.i99.i:                                    ; preds = %bucle_arc_release.exit94.i
  %tidp.i100.i = getelementptr i8, ptr %489, i64 -8
  %tid.i101.i = load i32, ptr %tidp.i100.i, align 4
  %542 = add i32 %tid.i101.i, -1
  %543 = icmp ult i32 %542, 63
  br i1 %543, label %lookup_desc.i103.i, label %skip_dtor.i102.i

lookup_desc.i103.i:                               ; preds = %do_free.i99.i
  %idx.i104.i = zext nneg i32 %tid.i101.i to i64
  %slot.i105.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i104.i
  %desc.i106.i = load ptr, ptr %slot.i105.i, align 8
  %544 = icmp eq ptr %desc.i106.i, null
  br i1 %544, label %skip_dtor.i102.i, label %read_dtor.i107.i

read_dtor.i107.i:                                 ; preds = %lookup_desc.i103.i
  %dtorp.i108.i = getelementptr inbounds nuw i8, ptr %desc.i106.i, i64 16
  %dtor.i109.i = load ptr, ptr %dtorp.i108.i, align 8
  %545 = icmp eq ptr %dtor.i109.i, null
  br i1 %545, label %skip_dtor.i102.i, label %call_dtor.i110.i

call_dtor.i110.i:                                 ; preds = %read_dtor.i107.i
  tail call void %dtor.i109.i(ptr nonnull %489)
  br label %skip_dtor.i102.i

skip_dtor.i102.i:                                 ; preds = %call_dtor.i110.i, %read_dtor.i107.i, %lookup_desc.i103.i, %do_free.i99.i
  tail call void @bucle_pool_free(ptr %hdr.i23.i621)
  br label %bucle_arc_release.exit111.i

bucle_arc_release.exit111.i:                      ; preds = %skip_dtor.i102.i, %bucle_arc_release.exit94.i
  br i1 %485, label %bucle_arc_release.exit128.i, label %do_release.i112.i

do_release.i112.i:                                ; preds = %bucle_arc_release.exit111.i
  %hdr.i113.i = getelementptr i8, ptr %.unpack8.unpack11, i64 -16
  %rc.i114.i = load i64, ptr %hdr.i113.i, align 4
  %rc1.i115.i = add i64 %rc.i114.i, -1
  store i64 %rc1.i115.i, ptr %hdr.i113.i, align 4
  %546 = icmp eq i64 %rc1.i115.i, 0
  br i1 %546, label %do_free.i116.i, label %bucle_arc_release.exit128.i

do_free.i116.i:                                   ; preds = %do_release.i112.i
  %tidp.i117.i = getelementptr i8, ptr %.unpack8.unpack11, i64 -8
  %tid.i118.i = load i32, ptr %tidp.i117.i, align 4
  %547 = add i32 %tid.i118.i, -1
  %548 = icmp ult i32 %547, 63
  br i1 %548, label %lookup_desc.i120.i, label %skip_dtor.i119.i

lookup_desc.i120.i:                               ; preds = %do_free.i116.i
  %idx.i121.i = zext nneg i32 %tid.i118.i to i64
  %slot.i122.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i121.i
  %desc.i123.i = load ptr, ptr %slot.i122.i, align 8
  %549 = icmp eq ptr %desc.i123.i, null
  br i1 %549, label %skip_dtor.i119.i, label %read_dtor.i124.i

read_dtor.i124.i:                                 ; preds = %lookup_desc.i120.i
  %dtorp.i125.i = getelementptr inbounds nuw i8, ptr %desc.i123.i, i64 16
  %dtor.i126.i = load ptr, ptr %dtorp.i125.i, align 8
  %550 = icmp eq ptr %dtor.i126.i, null
  br i1 %550, label %skip_dtor.i119.i, label %call_dtor.i127.i

call_dtor.i127.i:                                 ; preds = %read_dtor.i124.i
  tail call void %dtor.i126.i(ptr nonnull %.unpack8.unpack11)
  br label %skip_dtor.i119.i

skip_dtor.i119.i:                                 ; preds = %call_dtor.i127.i, %read_dtor.i124.i, %lookup_desc.i120.i, %do_free.i116.i
  tail call void @bucle_pool_free(ptr %hdr.i113.i)
  br label %bucle_arc_release.exit128.i

bucle_arc_release.exit128.i:                      ; preds = %skip_dtor.i119.i, %do_release.i112.i, %bucle_arc_release.exit111.i
  br i1 %487, label %__bucle.src.15.writearrayfield.exit, label %do_release.i129.i

do_release.i129.i:                                ; preds = %bucle_arc_release.exit128.i
  %hdr.i130.i = getelementptr i8, ptr %.unpack9.unpack, i64 -16
  %rc.i131.i = load i64, ptr %hdr.i130.i, align 4
  %rc1.i132.i = add i64 %rc.i131.i, -1
  store i64 %rc1.i132.i, ptr %hdr.i130.i, align 4
  %551 = icmp eq i64 %rc1.i132.i, 0
  br i1 %551, label %do_free.i133.i, label %__bucle.src.15.writearrayfield.exit

do_free.i133.i:                                   ; preds = %do_release.i129.i
  %tidp.i134.i = getelementptr i8, ptr %.unpack9.unpack, i64 -8
  %tid.i135.i = load i32, ptr %tidp.i134.i, align 4
  %552 = add i32 %tid.i135.i, -1
  %553 = icmp ult i32 %552, 63
  br i1 %553, label %lookup_desc.i137.i, label %skip_dtor.i136.i

lookup_desc.i137.i:                               ; preds = %do_free.i133.i
  %idx.i138.i = zext nneg i32 %tid.i135.i to i64
  %slot.i139.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i138.i
  %desc.i140.i = load ptr, ptr %slot.i139.i, align 8
  %554 = icmp eq ptr %desc.i140.i, null
  br i1 %554, label %skip_dtor.i136.i, label %read_dtor.i141.i

read_dtor.i141.i:                                 ; preds = %lookup_desc.i137.i
  %dtorp.i142.i = getelementptr inbounds nuw i8, ptr %desc.i140.i, i64 16
  %dtor.i143.i = load ptr, ptr %dtorp.i142.i, align 8
  %555 = icmp eq ptr %dtor.i143.i, null
  br i1 %555, label %skip_dtor.i136.i, label %call_dtor.i144.i

call_dtor.i144.i:                                 ; preds = %read_dtor.i141.i
  tail call void %dtor.i143.i(ptr nonnull %.unpack9.unpack)
  br label %skip_dtor.i136.i

skip_dtor.i136.i:                                 ; preds = %call_dtor.i144.i, %read_dtor.i141.i, %lookup_desc.i137.i, %do_free.i133.i
  tail call void @bucle_pool_free(ptr %hdr.i130.i)
  br label %__bucle.src.15.writearrayfield.exit

__bucle.src.15.writearrayfield.exit:              ; preds = %bucle_arc_release.exit128.i, %do_release.i129.i, %skip_dtor.i136.i
  %.unpack14 = load ptr, ptr @__bucle.src.1.r, align 16
  %.unpack16.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %.unpack16.unpack19 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %.unpack17.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %556 = icmp eq ptr %.unpack14, null
  br i1 %556, label %bucle_arc_retain.exit.i680, label %do_retain.i.i677

do_retain.i.i677:                                 ; preds = %__bucle.src.15.writearrayfield.exit
  %hdr.i.i678 = getelementptr i8, ptr %.unpack14, i64 -16
  %rc.i.i679 = load i64, ptr %hdr.i.i678, align 4
  %557 = add i64 %rc.i.i679, 1
  store i64 %557, ptr %hdr.i.i678, align 4
  br label %bucle_arc_retain.exit.i680

bucle_arc_retain.exit.i680:                       ; preds = %do_retain.i.i677, %__bucle.src.15.writearrayfield.exit
  %558 = icmp eq ptr %.unpack16.unpack, null
  br i1 %558, label %bucle_arc_retain.exit10.i, label %do_retain.i7.i

do_retain.i7.i:                                   ; preds = %bucle_arc_retain.exit.i680
  %hdr.i8.i = getelementptr i8, ptr %.unpack16.unpack, i64 -16
  %rc.i9.i = load i64, ptr %hdr.i8.i, align 4
  %559 = add i64 %rc.i9.i, 1
  store i64 %559, ptr %hdr.i8.i, align 4
  br label %bucle_arc_retain.exit10.i

bucle_arc_retain.exit10.i:                        ; preds = %do_retain.i7.i, %bucle_arc_retain.exit.i680
  %560 = icmp eq ptr %.unpack16.unpack19, null
  br i1 %560, label %bucle_arc_retain.exit14.i, label %do_retain.i11.i

do_retain.i11.i:                                  ; preds = %bucle_arc_retain.exit10.i
  %hdr.i12.i = getelementptr i8, ptr %.unpack16.unpack19, i64 -16
  %rc.i13.i = load i64, ptr %hdr.i12.i, align 4
  %561 = add i64 %rc.i13.i, 1
  store i64 %561, ptr %hdr.i12.i, align 4
  br label %bucle_arc_retain.exit14.i

bucle_arc_retain.exit14.i:                        ; preds = %do_retain.i11.i, %bucle_arc_retain.exit10.i
  %562 = icmp eq ptr %.unpack17.unpack, null
  br i1 %562, label %bucle_arc_retain.exit18.i, label %do_retain.i15.i

do_retain.i15.i:                                  ; preds = %bucle_arc_retain.exit14.i
  %hdr.i16.i = getelementptr i8, ptr %.unpack17.unpack, i64 -16
  %rc.i17.i = load i64, ptr %hdr.i16.i, align 4
  %563 = add i64 %rc.i17.i, 1
  store i64 %563, ptr %hdr.i16.i, align 4
  br label %bucle_arc_retain.exit18.i

bucle_arc_retain.exit18.i:                        ; preds = %do_retain.i15.i, %bucle_arc_retain.exit14.i
  %564 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %565 = getelementptr inbounds nuw i8, ptr %564, i64 16
  %566 = load ptr, ptr %565, align 8, !tbaa !16
  store i16 28265, ptr %566, align 1
  %567 = load ptr, ptr %565, align 8, !tbaa !16
  %568 = getelementptr inbounds nuw i8, ptr %567, i64 2
  store i8 0, ptr %568, align 1, !tbaa !21
  store i64 2, ptr %564, align 8, !tbaa !22
  %569 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 3)
  %570 = getelementptr inbounds nuw i8, ptr %569, i64 16
  %571 = load ptr, ptr %570, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %571, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.148, i64 3, i1 false)
  %572 = load ptr, ptr %570, align 8, !tbaa !16
  %573 = getelementptr inbounds nuw i8, ptr %572, i64 3
  store i8 0, ptr %573, align 1, !tbaa !21
  store i64 3, ptr %569, align 8, !tbaa !22
  %574 = load i64, ptr %564, align 8, !tbaa !22
  %575 = add i64 %574, 3
  %576 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %575)
  %577 = getelementptr inbounds nuw i8, ptr %576, i64 16
  %578 = load ptr, ptr %577, align 8, !tbaa !16
  %579 = load ptr, ptr %565, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %578, ptr align 1 %579, i64 %574, i1 false)
  %580 = load ptr, ptr %577, align 8, !tbaa !16
  %581 = load ptr, ptr %570, align 8, !tbaa !16
  %582 = getelementptr inbounds i8, ptr %580, i64 %574
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %582, ptr noundef nonnull align 1 dereferenceable(3) %581, i64 3, i1 false)
  %583 = load ptr, ptr %577, align 8, !tbaa !16
  %584 = getelementptr inbounds i8, ptr %583, i64 %575
  store i8 0, ptr %584, align 1, !tbaa !21
  store i64 %575, ptr %576, align 8, !tbaa !22
  %hdr.i20.i = getelementptr i8, ptr %576, i64 -16
  %rc.i21.i = load i64, ptr %hdr.i20.i, align 8
  %585 = add i64 %rc.i21.i, 1
  store i64 %585, ptr %hdr.i20.i, align 8
  br i1 %562, label %bucle_arc_release.exit.i683, label %do_release.i.i681

do_release.i.i681:                                ; preds = %bucle_arc_retain.exit18.i
  %hdr.i22.i = getelementptr i8, ptr %.unpack17.unpack, i64 -16
  %rc.i23.i = load i64, ptr %hdr.i22.i, align 4
  %rc1.i.i682 = add i64 %rc.i23.i, -1
  store i64 %rc1.i.i682, ptr %hdr.i22.i, align 4
  %586 = icmp eq i64 %rc1.i.i682, 0
  br i1 %586, label %do_free.i.i686, label %bucle_arc_release.exit.i683

do_free.i.i686:                                   ; preds = %do_release.i.i681
  %tidp.i.i687 = getelementptr i8, ptr %.unpack17.unpack, i64 -8
  %tid.i.i688 = load i32, ptr %tidp.i.i687, align 4
  %587 = add i32 %tid.i.i688, -1
  %588 = icmp ult i32 %587, 63
  br i1 %588, label %lookup_desc.i.i690, label %skip_dtor.i.i689

lookup_desc.i.i690:                               ; preds = %do_free.i.i686
  %idx.i.i691 = zext nneg i32 %tid.i.i688 to i64
  %slot.i.i692 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i691
  %desc.i.i693 = load ptr, ptr %slot.i.i692, align 8
  %589 = icmp eq ptr %desc.i.i693, null
  br i1 %589, label %skip_dtor.i.i689, label %read_dtor.i.i694

read_dtor.i.i694:                                 ; preds = %lookup_desc.i.i690
  %dtorp.i.i695 = getelementptr inbounds nuw i8, ptr %desc.i.i693, i64 16
  %dtor.i.i696 = load ptr, ptr %dtorp.i.i695, align 8
  %590 = icmp eq ptr %dtor.i.i696, null
  br i1 %590, label %skip_dtor.i.i689, label %call_dtor.i.i697

call_dtor.i.i697:                                 ; preds = %read_dtor.i.i694
  tail call void %dtor.i.i696(ptr nonnull %.unpack17.unpack)
  br label %skip_dtor.i.i689

skip_dtor.i.i689:                                 ; preds = %call_dtor.i.i697, %read_dtor.i.i694, %lookup_desc.i.i690, %do_free.i.i686
  tail call void @bucle_pool_free(ptr %hdr.i22.i)
  br label %bucle_arc_release.exit.i683

bucle_arc_release.exit.i683:                      ; preds = %skip_dtor.i.i689, %do_release.i.i681, %bucle_arc_retain.exit18.i
  %rc.i26.i684 = load i64, ptr %hdr.i20.i, align 4
  %rc1.i27.i = add i64 %rc.i26.i684, -1
  store i64 %rc1.i27.i, ptr %hdr.i20.i, align 4
  %591 = icmp eq i64 %rc1.i27.i, 0
  br i1 %591, label %do_free.i28.i, label %bucle_arc_release.exit40.i

do_free.i28.i:                                    ; preds = %bucle_arc_release.exit.i683
  %tidp.i29.i = getelementptr i8, ptr %576, i64 -8
  %tid.i30.i = load i32, ptr %tidp.i29.i, align 4
  %592 = add i32 %tid.i30.i, -1
  %593 = icmp ult i32 %592, 63
  br i1 %593, label %lookup_desc.i32.i, label %skip_dtor.i31.i

lookup_desc.i32.i:                                ; preds = %do_free.i28.i
  %idx.i33.i = zext nneg i32 %tid.i30.i to i64
  %slot.i34.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i33.i
  %desc.i35.i = load ptr, ptr %slot.i34.i, align 8
  %594 = icmp eq ptr %desc.i35.i, null
  br i1 %594, label %skip_dtor.i31.i, label %read_dtor.i36.i

read_dtor.i36.i:                                  ; preds = %lookup_desc.i32.i
  %dtorp.i37.i = getelementptr inbounds nuw i8, ptr %desc.i35.i, i64 16
  %dtor.i38.i = load ptr, ptr %dtorp.i37.i, align 8
  %595 = icmp eq ptr %dtor.i38.i, null
  br i1 %595, label %skip_dtor.i31.i, label %call_dtor.i39.i

call_dtor.i39.i:                                  ; preds = %read_dtor.i36.i
  tail call void %dtor.i38.i(ptr nonnull %576)
  br label %skip_dtor.i31.i

skip_dtor.i31.i:                                  ; preds = %call_dtor.i39.i, %read_dtor.i36.i, %lookup_desc.i32.i, %do_free.i28.i
  tail call void @bucle_pool_free(ptr %hdr.i20.i)
  br label %bucle_arc_release.exit40.i

bucle_arc_release.exit40.i:                       ; preds = %skip_dtor.i31.i, %bucle_arc_release.exit.i683
  %hdr.i42.i = getelementptr i8, ptr %569, i64 -16
  %rc.i43.i = load i64, ptr %hdr.i42.i, align 4
  %rc1.i44.i = add i64 %rc.i43.i, -1
  store i64 %rc1.i44.i, ptr %hdr.i42.i, align 4
  %596 = icmp eq i64 %rc1.i44.i, 0
  br i1 %596, label %do_free.i45.i, label %bucle_arc_release.exit57.i

do_free.i45.i:                                    ; preds = %bucle_arc_release.exit40.i
  %tidp.i46.i = getelementptr i8, ptr %569, i64 -8
  %tid.i47.i = load i32, ptr %tidp.i46.i, align 4
  %597 = add i32 %tid.i47.i, -1
  %598 = icmp ult i32 %597, 63
  br i1 %598, label %lookup_desc.i49.i, label %skip_dtor.i48.i

lookup_desc.i49.i:                                ; preds = %do_free.i45.i
  %idx.i50.i = zext nneg i32 %tid.i47.i to i64
  %slot.i51.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i50.i
  %desc.i52.i = load ptr, ptr %slot.i51.i, align 8
  %599 = icmp eq ptr %desc.i52.i, null
  br i1 %599, label %skip_dtor.i48.i, label %read_dtor.i53.i

read_dtor.i53.i:                                  ; preds = %lookup_desc.i49.i
  %dtorp.i54.i = getelementptr inbounds nuw i8, ptr %desc.i52.i, i64 16
  %dtor.i55.i = load ptr, ptr %dtorp.i54.i, align 8
  %600 = icmp eq ptr %dtor.i55.i, null
  br i1 %600, label %skip_dtor.i48.i, label %call_dtor.i56.i

call_dtor.i56.i:                                  ; preds = %read_dtor.i53.i
  tail call void %dtor.i55.i(ptr nonnull %569)
  br label %skip_dtor.i48.i

skip_dtor.i48.i:                                  ; preds = %call_dtor.i56.i, %read_dtor.i53.i, %lookup_desc.i49.i, %do_free.i45.i
  tail call void @bucle_pool_free(ptr %hdr.i42.i)
  br label %bucle_arc_release.exit57.i

bucle_arc_release.exit57.i:                       ; preds = %skip_dtor.i48.i, %bucle_arc_release.exit40.i
  %hdr.i59.i = getelementptr i8, ptr %564, i64 -16
  %rc.i60.i = load i64, ptr %hdr.i59.i, align 4
  %rc1.i61.i = add i64 %rc.i60.i, -1
  store i64 %rc1.i61.i, ptr %hdr.i59.i, align 4
  %601 = icmp eq i64 %rc1.i61.i, 0
  br i1 %601, label %do_free.i62.i, label %bucle_arc_release.exit74.i

do_free.i62.i:                                    ; preds = %bucle_arc_release.exit57.i
  %tidp.i63.i = getelementptr i8, ptr %564, i64 -8
  %tid.i64.i = load i32, ptr %tidp.i63.i, align 4
  %602 = add i32 %tid.i64.i, -1
  %603 = icmp ult i32 %602, 63
  br i1 %603, label %lookup_desc.i66.i, label %skip_dtor.i65.i

lookup_desc.i66.i:                                ; preds = %do_free.i62.i
  %idx.i67.i = zext nneg i32 %tid.i64.i to i64
  %slot.i68.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i67.i
  %desc.i69.i = load ptr, ptr %slot.i68.i, align 8
  %604 = icmp eq ptr %desc.i69.i, null
  br i1 %604, label %skip_dtor.i65.i, label %read_dtor.i70.i

read_dtor.i70.i:                                  ; preds = %lookup_desc.i66.i
  %dtorp.i71.i = getelementptr inbounds nuw i8, ptr %desc.i69.i, i64 16
  %dtor.i72.i = load ptr, ptr %dtorp.i71.i, align 8
  %605 = icmp eq ptr %dtor.i72.i, null
  br i1 %605, label %skip_dtor.i65.i, label %call_dtor.i73.i

call_dtor.i73.i:                                  ; preds = %read_dtor.i70.i
  tail call void %dtor.i72.i(ptr nonnull %564)
  br label %skip_dtor.i65.i

skip_dtor.i65.i:                                  ; preds = %call_dtor.i73.i, %read_dtor.i70.i, %lookup_desc.i66.i, %do_free.i62.i
  tail call void @bucle_pool_free(ptr %hdr.i59.i)
  br label %bucle_arc_release.exit74.i

bucle_arc_release.exit74.i:                       ; preds = %skip_dtor.i65.i, %bucle_arc_release.exit57.i
  %606 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %607 = getelementptr inbounds nuw i8, ptr %606, i64 16
  %608 = load ptr, ptr %607, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %608, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.156, i64 7, i1 false)
  %609 = load ptr, ptr %607, align 8, !tbaa !16
  %610 = getelementptr inbounds nuw i8, ptr %609, i64 7
  store i8 0, ptr %610, align 1, !tbaa !21
  store i64 7, ptr %606, align 8, !tbaa !22
  %611 = load ptr, ptr %607, align 8, !tbaa !16
  %612 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %611) #23
  %613 = load ptr, ptr %577, align 8, !tbaa !16
  %614 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %613) #23
  %putchar.i.i685 = tail call i32 @putchar(i32 10)
  %hdr.i76.i = getelementptr i8, ptr %606, i64 -16
  %rc.i77.i = load i64, ptr %hdr.i76.i, align 8
  %rc1.i78.i = add i64 %rc.i77.i, -1
  store i64 %rc1.i78.i, ptr %hdr.i76.i, align 8
  %615 = icmp eq i64 %rc1.i78.i, 0
  br i1 %615, label %do_free.i79.i, label %bucle_arc_release.exit91.i

do_free.i79.i:                                    ; preds = %bucle_arc_release.exit74.i
  %tidp.i80.i = getelementptr i8, ptr %606, i64 -8
  %tid.i81.i = load i32, ptr %tidp.i80.i, align 4
  %616 = add i32 %tid.i81.i, -1
  %617 = icmp ult i32 %616, 63
  br i1 %617, label %lookup_desc.i83.i, label %skip_dtor.i82.i

lookup_desc.i83.i:                                ; preds = %do_free.i79.i
  %idx.i84.i = zext nneg i32 %tid.i81.i to i64
  %slot.i85.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i84.i
  %desc.i86.i = load ptr, ptr %slot.i85.i, align 8
  %618 = icmp eq ptr %desc.i86.i, null
  br i1 %618, label %skip_dtor.i82.i, label %read_dtor.i87.i

read_dtor.i87.i:                                  ; preds = %lookup_desc.i83.i
  %dtorp.i88.i = getelementptr inbounds nuw i8, ptr %desc.i86.i, i64 16
  %dtor.i89.i = load ptr, ptr %dtorp.i88.i, align 8
  %619 = icmp eq ptr %dtor.i89.i, null
  br i1 %619, label %skip_dtor.i82.i, label %call_dtor.i90.i

call_dtor.i90.i:                                  ; preds = %read_dtor.i87.i
  tail call void %dtor.i89.i(ptr nonnull %606)
  br label %skip_dtor.i82.i

skip_dtor.i82.i:                                  ; preds = %call_dtor.i90.i, %read_dtor.i87.i, %lookup_desc.i83.i, %do_free.i79.i
  tail call void @bucle_pool_free(ptr %hdr.i76.i)
  br label %bucle_arc_release.exit91.i

bucle_arc_release.exit91.i:                       ; preds = %skip_dtor.i82.i, %bucle_arc_release.exit74.i
  br i1 %556, label %bucle_arc_release.exit108.i, label %do_release.i92.i

do_release.i92.i:                                 ; preds = %bucle_arc_release.exit91.i
  %hdr.i93.i = getelementptr i8, ptr %.unpack14, i64 -16
  %rc.i94.i = load i64, ptr %hdr.i93.i, align 4
  %rc1.i95.i = add i64 %rc.i94.i, -1
  store i64 %rc1.i95.i, ptr %hdr.i93.i, align 4
  %620 = icmp eq i64 %rc1.i95.i, 0
  br i1 %620, label %do_free.i96.i, label %bucle_arc_release.exit108.i

do_free.i96.i:                                    ; preds = %do_release.i92.i
  %tidp.i97.i = getelementptr i8, ptr %.unpack14, i64 -8
  %tid.i98.i = load i32, ptr %tidp.i97.i, align 4
  %621 = add i32 %tid.i98.i, -1
  %622 = icmp ult i32 %621, 63
  br i1 %622, label %lookup_desc.i100.i, label %skip_dtor.i99.i

lookup_desc.i100.i:                               ; preds = %do_free.i96.i
  %idx.i101.i = zext nneg i32 %tid.i98.i to i64
  %slot.i102.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101.i
  %desc.i103.i = load ptr, ptr %slot.i102.i, align 8
  %623 = icmp eq ptr %desc.i103.i, null
  br i1 %623, label %skip_dtor.i99.i, label %read_dtor.i104.i

read_dtor.i104.i:                                 ; preds = %lookup_desc.i100.i
  %dtorp.i105.i = getelementptr inbounds nuw i8, ptr %desc.i103.i, i64 16
  %dtor.i106.i = load ptr, ptr %dtorp.i105.i, align 8
  %624 = icmp eq ptr %dtor.i106.i, null
  br i1 %624, label %skip_dtor.i99.i, label %call_dtor.i107.i

call_dtor.i107.i:                                 ; preds = %read_dtor.i104.i
  tail call void %dtor.i106.i(ptr nonnull %.unpack14)
  br label %skip_dtor.i99.i

skip_dtor.i99.i:                                  ; preds = %call_dtor.i107.i, %read_dtor.i104.i, %lookup_desc.i100.i, %do_free.i96.i
  tail call void @bucle_pool_free(ptr %hdr.i93.i)
  br label %bucle_arc_release.exit108.i

bucle_arc_release.exit108.i:                      ; preds = %skip_dtor.i99.i, %do_release.i92.i, %bucle_arc_release.exit91.i
  br i1 %558, label %bucle_arc_release.exit125.i, label %do_release.i109.i

do_release.i109.i:                                ; preds = %bucle_arc_release.exit108.i
  %hdr.i110.i = getelementptr i8, ptr %.unpack16.unpack, i64 -16
  %rc.i111.i = load i64, ptr %hdr.i110.i, align 4
  %rc1.i112.i = add i64 %rc.i111.i, -1
  store i64 %rc1.i112.i, ptr %hdr.i110.i, align 4
  %625 = icmp eq i64 %rc1.i112.i, 0
  br i1 %625, label %do_free.i113.i, label %bucle_arc_release.exit125.i

do_free.i113.i:                                   ; preds = %do_release.i109.i
  %tidp.i114.i = getelementptr i8, ptr %.unpack16.unpack, i64 -8
  %tid.i115.i = load i32, ptr %tidp.i114.i, align 4
  %626 = add i32 %tid.i115.i, -1
  %627 = icmp ult i32 %626, 63
  br i1 %627, label %lookup_desc.i117.i, label %skip_dtor.i116.i

lookup_desc.i117.i:                               ; preds = %do_free.i113.i
  %idx.i118.i = zext nneg i32 %tid.i115.i to i64
  %slot.i119.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118.i
  %desc.i120.i = load ptr, ptr %slot.i119.i, align 8
  %628 = icmp eq ptr %desc.i120.i, null
  br i1 %628, label %skip_dtor.i116.i, label %read_dtor.i121.i

read_dtor.i121.i:                                 ; preds = %lookup_desc.i117.i
  %dtorp.i122.i = getelementptr inbounds nuw i8, ptr %desc.i120.i, i64 16
  %dtor.i123.i = load ptr, ptr %dtorp.i122.i, align 8
  %629 = icmp eq ptr %dtor.i123.i, null
  br i1 %629, label %skip_dtor.i116.i, label %call_dtor.i124.i

call_dtor.i124.i:                                 ; preds = %read_dtor.i121.i
  tail call void %dtor.i123.i(ptr nonnull %.unpack16.unpack)
  br label %skip_dtor.i116.i

skip_dtor.i116.i:                                 ; preds = %call_dtor.i124.i, %read_dtor.i121.i, %lookup_desc.i117.i, %do_free.i113.i
  tail call void @bucle_pool_free(ptr %hdr.i110.i)
  br label %bucle_arc_release.exit125.i

bucle_arc_release.exit125.i:                      ; preds = %skip_dtor.i116.i, %do_release.i109.i, %bucle_arc_release.exit108.i
  br i1 %560, label %bucle_arc_release.exit142.i, label %do_release.i126.i

do_release.i126.i:                                ; preds = %bucle_arc_release.exit125.i
  %hdr.i127.i = getelementptr i8, ptr %.unpack16.unpack19, i64 -16
  %rc.i128.i = load i64, ptr %hdr.i127.i, align 4
  %rc1.i129.i = add i64 %rc.i128.i, -1
  store i64 %rc1.i129.i, ptr %hdr.i127.i, align 4
  %630 = icmp eq i64 %rc1.i129.i, 0
  br i1 %630, label %do_free.i130.i, label %bucle_arc_release.exit142.i

do_free.i130.i:                                   ; preds = %do_release.i126.i
  %tidp.i131.i = getelementptr i8, ptr %.unpack16.unpack19, i64 -8
  %tid.i132.i = load i32, ptr %tidp.i131.i, align 4
  %631 = add i32 %tid.i132.i, -1
  %632 = icmp ult i32 %631, 63
  br i1 %632, label %lookup_desc.i134.i, label %skip_dtor.i133.i

lookup_desc.i134.i:                               ; preds = %do_free.i130.i
  %idx.i135.i = zext nneg i32 %tid.i132.i to i64
  %slot.i136.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i135.i
  %desc.i137.i = load ptr, ptr %slot.i136.i, align 8
  %633 = icmp eq ptr %desc.i137.i, null
  br i1 %633, label %skip_dtor.i133.i, label %read_dtor.i138.i

read_dtor.i138.i:                                 ; preds = %lookup_desc.i134.i
  %dtorp.i139.i = getelementptr inbounds nuw i8, ptr %desc.i137.i, i64 16
  %dtor.i140.i = load ptr, ptr %dtorp.i139.i, align 8
  %634 = icmp eq ptr %dtor.i140.i, null
  br i1 %634, label %skip_dtor.i133.i, label %call_dtor.i141.i

call_dtor.i141.i:                                 ; preds = %read_dtor.i138.i
  tail call void %dtor.i140.i(ptr nonnull %.unpack16.unpack19)
  br label %skip_dtor.i133.i

skip_dtor.i133.i:                                 ; preds = %call_dtor.i141.i, %read_dtor.i138.i, %lookup_desc.i134.i, %do_free.i130.i
  tail call void @bucle_pool_free(ptr %hdr.i127.i)
  br label %bucle_arc_release.exit142.i

bucle_arc_release.exit142.i:                      ; preds = %skip_dtor.i133.i, %do_release.i126.i, %bucle_arc_release.exit125.i
  %rc.i145.i = load i64, ptr %hdr.i20.i, align 4
  %rc1.i146.i = add i64 %rc.i145.i, -1
  store i64 %rc1.i146.i, ptr %hdr.i20.i, align 4
  %635 = icmp eq i64 %rc1.i146.i, 0
  br i1 %635, label %do_free.i147.i, label %__bucle.src.11.writenested.exit

do_free.i147.i:                                   ; preds = %bucle_arc_release.exit142.i
  %tidp.i148.i = getelementptr i8, ptr %576, i64 -8
  %tid.i149.i = load i32, ptr %tidp.i148.i, align 4
  %636 = add i32 %tid.i149.i, -1
  %637 = icmp ult i32 %636, 63
  br i1 %637, label %lookup_desc.i151.i, label %skip_dtor.i150.i

lookup_desc.i151.i:                               ; preds = %do_free.i147.i
  %idx.i152.i = zext nneg i32 %tid.i149.i to i64
  %slot.i153.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i152.i
  %desc.i154.i = load ptr, ptr %slot.i153.i, align 8
  %638 = icmp eq ptr %desc.i154.i, null
  br i1 %638, label %skip_dtor.i150.i, label %read_dtor.i155.i

read_dtor.i155.i:                                 ; preds = %lookup_desc.i151.i
  %dtorp.i156.i = getelementptr inbounds nuw i8, ptr %desc.i154.i, i64 16
  %dtor.i157.i = load ptr, ptr %dtorp.i156.i, align 8
  %639 = icmp eq ptr %dtor.i157.i, null
  br i1 %639, label %skip_dtor.i150.i, label %call_dtor.i158.i

call_dtor.i158.i:                                 ; preds = %read_dtor.i155.i
  tail call void %dtor.i157.i(ptr nonnull %576)
  br label %skip_dtor.i150.i

skip_dtor.i150.i:                                 ; preds = %call_dtor.i158.i, %read_dtor.i155.i, %lookup_desc.i151.i, %do_free.i147.i
  tail call void @bucle_pool_free(ptr %hdr.i20.i)
  br label %__bucle.src.11.writenested.exit

__bucle.src.11.writenested.exit:                  ; preds = %bucle_arc_release.exit142.i, %skip_dtor.i150.i
  %.sroa.0.0.copyload.i = load ptr, ptr @__bucle.src.1.p, align 8
  %.sroa.4.0.copyload.i = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %640 = icmp eq ptr %.sroa.0.0.copyload.i, null
  br i1 %640, label %bucle_arc_retain.exit.i701, label %do_retain.i.i698

do_retain.i.i698:                                 ; preds = %__bucle.src.11.writenested.exit
  %hdr.i.i699 = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -16
  %rc.i.i700 = load i64, ptr %hdr.i.i699, align 4
  %641 = add i64 %rc.i.i700, 1
  store i64 %641, ptr %hdr.i.i699, align 4
  br label %bucle_arc_retain.exit.i701

bucle_arc_retain.exit.i701:                       ; preds = %do_retain.i.i698, %__bucle.src.11.writenested.exit
  %642 = icmp eq ptr %.sroa.4.0.copyload.i, null
  br i1 %642, label %bucle_arc_retain.exit10.i705, label %do_retain.i7.i702

do_retain.i7.i702:                                ; preds = %bucle_arc_retain.exit.i701
  %hdr.i8.i703 = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -16
  %rc.i9.i704 = load i64, ptr %hdr.i8.i703, align 4
  %643 = add i64 %rc.i9.i704, 1
  store i64 %643, ptr %hdr.i8.i703, align 4
  br label %bucle_arc_retain.exit10.i705

bucle_arc_retain.exit10.i705:                     ; preds = %do_retain.i7.i702, %bucle_arc_retain.exit.i701
  %644 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %645 = getelementptr inbounds nuw i8, ptr %644, i64 16
  %646 = load ptr, ptr %645, align 8, !tbaa !16
  store i8 33, ptr %646, align 1
  %647 = load ptr, ptr %645, align 8, !tbaa !16
  %648 = getelementptr inbounds nuw i8, ptr %647, i64 1
  store i8 0, ptr %648, align 1, !tbaa !21
  store i64 1, ptr %644, align 8, !tbaa !22
  br i1 %642, label %.thread.i726, label %650

.thread.i726:                                     ; preds = %bucle_arc_retain.exit10.i705
  %649 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit.i706

650:                                              ; preds = %bucle_arc_retain.exit10.i705
  %651 = load i64, ptr %.sroa.4.0.copyload.i, align 8, !tbaa !22
  %652 = add i64 %651, 1
  %653 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %652)
  %654 = getelementptr inbounds nuw i8, ptr %.sroa.4.0.copyload.i, i64 16
  %655 = load ptr, ptr %654, align 8, !tbaa !16
  br label %pascal_string_concat.exit.i706

pascal_string_concat.exit.i706:                   ; preds = %650, %.thread.i726
  %656 = phi ptr [ %653, %650 ], [ %649, %.thread.i726 ]
  %657 = phi i64 [ %652, %650 ], [ 1, %.thread.i726 ]
  %658 = phi i64 [ %651, %650 ], [ 0, %.thread.i726 ]
  %659 = phi ptr [ %655, %650 ], [ @kPascalEmptyStringData, %.thread.i726 ]
  %660 = getelementptr inbounds nuw i8, ptr %656, i64 16
  %661 = load ptr, ptr %660, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %661, ptr align 1 %659, i64 %658, i1 false)
  %662 = load ptr, ptr %660, align 8, !tbaa !16
  %663 = load ptr, ptr %645, align 8, !tbaa !16
  %664 = getelementptr inbounds i8, ptr %662, i64 %658
  %665 = load i8, ptr %663, align 1
  store i8 %665, ptr %664, align 1
  %666 = load ptr, ptr %660, align 8, !tbaa !16
  %667 = getelementptr inbounds i8, ptr %666, i64 %657
  store i8 0, ptr %667, align 1, !tbaa !21
  store i64 %657, ptr %656, align 8, !tbaa !22
  %hdr.i12.i707 = getelementptr i8, ptr %656, i64 -16
  %rc.i13.i708 = load i64, ptr %hdr.i12.i707, align 8
  %668 = add i64 %rc.i13.i708, 1
  store i64 %668, ptr %hdr.i12.i707, align 8
  br i1 %642, label %bucle_arc_release.exit.i711, label %do_release.i.i709

do_release.i.i709:                                ; preds = %pascal_string_concat.exit.i706
  %hdr.i14.i = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -16
  %rc.i15.i = load i64, ptr %hdr.i14.i, align 4
  %rc1.i.i710 = add i64 %rc.i15.i, -1
  store i64 %rc1.i.i710, ptr %hdr.i14.i, align 4
  %669 = icmp eq i64 %rc1.i.i710, 0
  br i1 %669, label %do_free.i.i714, label %bucle_arc_release.exit.i711

do_free.i.i714:                                   ; preds = %do_release.i.i709
  %tidp.i.i715 = getelementptr i8, ptr %.sroa.4.0.copyload.i, i64 -8
  %tid.i.i716 = load i32, ptr %tidp.i.i715, align 4
  %670 = add i32 %tid.i.i716, -1
  %671 = icmp ult i32 %670, 63
  br i1 %671, label %lookup_desc.i.i718, label %skip_dtor.i.i717

lookup_desc.i.i718:                               ; preds = %do_free.i.i714
  %idx.i.i719 = zext nneg i32 %tid.i.i716 to i64
  %slot.i.i720 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i719
  %desc.i.i721 = load ptr, ptr %slot.i.i720, align 8
  %672 = icmp eq ptr %desc.i.i721, null
  br i1 %672, label %skip_dtor.i.i717, label %read_dtor.i.i722

read_dtor.i.i722:                                 ; preds = %lookup_desc.i.i718
  %dtorp.i.i723 = getelementptr inbounds nuw i8, ptr %desc.i.i721, i64 16
  %dtor.i.i724 = load ptr, ptr %dtorp.i.i723, align 8
  %673 = icmp eq ptr %dtor.i.i724, null
  br i1 %673, label %skip_dtor.i.i717, label %call_dtor.i.i725

call_dtor.i.i725:                                 ; preds = %read_dtor.i.i722
  tail call void %dtor.i.i724(ptr nonnull %.sroa.4.0.copyload.i)
  br label %skip_dtor.i.i717

skip_dtor.i.i717:                                 ; preds = %call_dtor.i.i725, %read_dtor.i.i722, %lookup_desc.i.i718, %do_free.i.i714
  tail call void @bucle_pool_free(ptr %hdr.i14.i)
  br label %bucle_arc_release.exit.i711

bucle_arc_release.exit.i711:                      ; preds = %skip_dtor.i.i717, %do_release.i.i709, %pascal_string_concat.exit.i706
  %rc.i18.i = load i64, ptr %hdr.i12.i707, align 4
  %rc1.i19.i = add i64 %rc.i18.i, -1
  store i64 %rc1.i19.i, ptr %hdr.i12.i707, align 4
  %674 = icmp eq i64 %rc1.i19.i, 0
  br i1 %674, label %do_free.i20.i, label %bucle_arc_release.exit32.i

do_free.i20.i:                                    ; preds = %bucle_arc_release.exit.i711
  %tidp.i21.i = getelementptr i8, ptr %656, i64 -8
  %tid.i22.i = load i32, ptr %tidp.i21.i, align 4
  %675 = add i32 %tid.i22.i, -1
  %676 = icmp ult i32 %675, 63
  br i1 %676, label %lookup_desc.i24.i, label %skip_dtor.i23.i

lookup_desc.i24.i:                                ; preds = %do_free.i20.i
  %idx.i25.i = zext nneg i32 %tid.i22.i to i64
  %slot.i26.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25.i
  %desc.i27.i = load ptr, ptr %slot.i26.i, align 8
  %677 = icmp eq ptr %desc.i27.i, null
  br i1 %677, label %skip_dtor.i23.i, label %read_dtor.i28.i

read_dtor.i28.i:                                  ; preds = %lookup_desc.i24.i
  %dtorp.i29.i = getelementptr inbounds nuw i8, ptr %desc.i27.i, i64 16
  %dtor.i30.i = load ptr, ptr %dtorp.i29.i, align 8
  %678 = icmp eq ptr %dtor.i30.i, null
  br i1 %678, label %skip_dtor.i23.i, label %call_dtor.i31.i

call_dtor.i31.i:                                  ; preds = %read_dtor.i28.i
  tail call void %dtor.i30.i(ptr nonnull %656)
  br label %skip_dtor.i23.i

skip_dtor.i23.i:                                  ; preds = %call_dtor.i31.i, %read_dtor.i28.i, %lookup_desc.i24.i, %do_free.i20.i
  tail call void @bucle_pool_free(ptr %hdr.i12.i707)
  br label %bucle_arc_release.exit32.i

bucle_arc_release.exit32.i:                       ; preds = %skip_dtor.i23.i, %bucle_arc_release.exit.i711
  %hdr.i34.i = getelementptr i8, ptr %644, i64 -16
  %rc.i35.i = load i64, ptr %hdr.i34.i, align 4
  %rc1.i36.i = add i64 %rc.i35.i, -1
  store i64 %rc1.i36.i, ptr %hdr.i34.i, align 4
  %679 = icmp eq i64 %rc1.i36.i, 0
  br i1 %679, label %do_free.i37.i, label %bucle_arc_release.exit49.i

do_free.i37.i:                                    ; preds = %bucle_arc_release.exit32.i
  %tidp.i38.i = getelementptr i8, ptr %644, i64 -8
  %tid.i39.i = load i32, ptr %tidp.i38.i, align 4
  %680 = add i32 %tid.i39.i, -1
  %681 = icmp ult i32 %680, 63
  br i1 %681, label %lookup_desc.i41.i, label %skip_dtor.i40.i

lookup_desc.i41.i:                                ; preds = %do_free.i37.i
  %idx.i42.i = zext nneg i32 %tid.i39.i to i64
  %slot.i43.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i42.i
  %desc.i44.i = load ptr, ptr %slot.i43.i, align 8
  %682 = icmp eq ptr %desc.i44.i, null
  br i1 %682, label %skip_dtor.i40.i, label %read_dtor.i45.i

read_dtor.i45.i:                                  ; preds = %lookup_desc.i41.i
  %dtorp.i46.i = getelementptr inbounds nuw i8, ptr %desc.i44.i, i64 16
  %dtor.i47.i = load ptr, ptr %dtorp.i46.i, align 8
  %683 = icmp eq ptr %dtor.i47.i, null
  br i1 %683, label %skip_dtor.i40.i, label %call_dtor.i48.i

call_dtor.i48.i:                                  ; preds = %read_dtor.i45.i
  tail call void %dtor.i47.i(ptr nonnull %644)
  br label %skip_dtor.i40.i

skip_dtor.i40.i:                                  ; preds = %call_dtor.i48.i, %read_dtor.i45.i, %lookup_desc.i41.i, %do_free.i37.i
  tail call void @bucle_pool_free(ptr %hdr.i34.i)
  br label %bucle_arc_release.exit49.i

bucle_arc_release.exit49.i:                       ; preds = %skip_dtor.i40.i, %bucle_arc_release.exit32.i
  %684 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 8)
  %685 = getelementptr inbounds nuw i8, ptr %684, i64 16
  %686 = load ptr, ptr %685, align 8, !tbaa !16
  store i64 2338615488418245733, ptr %686, align 1
  %687 = load ptr, ptr %685, align 8, !tbaa !16
  %688 = getelementptr inbounds nuw i8, ptr %687, i64 8
  store i8 0, ptr %688, align 1, !tbaa !21
  store i64 8, ptr %684, align 8, !tbaa !22
  %689 = load ptr, ptr %685, align 8, !tbaa !16
  %690 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %689) #23
  br i1 %640, label %write_cstr.exit.i712, label %691

691:                                              ; preds = %bucle_arc_release.exit49.i
  %692 = getelementptr inbounds nuw i8, ptr %.sroa.0.0.copyload.i, i64 16
  %693 = load ptr, ptr %692, align 8, !tbaa !16
  br label %write_cstr.exit.i712

write_cstr.exit.i712:                             ; preds = %691, %bucle_arc_release.exit49.i
  %694 = phi ptr [ %693, %691 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit49.i ]
  %695 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %694) #23
  %696 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %697 = getelementptr inbounds nuw i8, ptr %696, i64 16
  %698 = load ptr, ptr %697, align 8, !tbaa !16
  store i8 32, ptr %698, align 1
  %699 = load ptr, ptr %697, align 8, !tbaa !16
  %700 = getelementptr inbounds nuw i8, ptr %699, i64 1
  store i8 0, ptr %700, align 1, !tbaa !21
  store i64 1, ptr %696, align 8, !tbaa !22
  %701 = load ptr, ptr %697, align 8, !tbaa !16
  %702 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %701) #23
  %703 = load ptr, ptr %660, align 8, !tbaa !16
  %704 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %703) #23
  %putchar.i.i713 = tail call i32 @putchar(i32 10)
  %hdr.i51.i = getelementptr i8, ptr %696, i64 -16
  %rc.i52.i = load i64, ptr %hdr.i51.i, align 8
  %rc1.i53.i = add i64 %rc.i52.i, -1
  store i64 %rc1.i53.i, ptr %hdr.i51.i, align 8
  %705 = icmp eq i64 %rc1.i53.i, 0
  br i1 %705, label %do_free.i54.i, label %bucle_arc_release.exit66.i

do_free.i54.i:                                    ; preds = %write_cstr.exit.i712
  %tidp.i55.i = getelementptr i8, ptr %696, i64 -8
  %tid.i56.i = load i32, ptr %tidp.i55.i, align 4
  %706 = add i32 %tid.i56.i, -1
  %707 = icmp ult i32 %706, 63
  br i1 %707, label %lookup_desc.i58.i, label %skip_dtor.i57.i

lookup_desc.i58.i:                                ; preds = %do_free.i54.i
  %idx.i59.i = zext nneg i32 %tid.i56.i to i64
  %slot.i60.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i59.i
  %desc.i61.i = load ptr, ptr %slot.i60.i, align 8
  %708 = icmp eq ptr %desc.i61.i, null
  br i1 %708, label %skip_dtor.i57.i, label %read_dtor.i62.i

read_dtor.i62.i:                                  ; preds = %lookup_desc.i58.i
  %dtorp.i63.i = getelementptr inbounds nuw i8, ptr %desc.i61.i, i64 16
  %dtor.i64.i = load ptr, ptr %dtorp.i63.i, align 8
  %709 = icmp eq ptr %dtor.i64.i, null
  br i1 %709, label %skip_dtor.i57.i, label %call_dtor.i65.i

call_dtor.i65.i:                                  ; preds = %read_dtor.i62.i
  tail call void %dtor.i64.i(ptr nonnull %696)
  br label %skip_dtor.i57.i

skip_dtor.i57.i:                                  ; preds = %call_dtor.i65.i, %read_dtor.i62.i, %lookup_desc.i58.i, %do_free.i54.i
  tail call void @bucle_pool_free(ptr %hdr.i51.i)
  br label %bucle_arc_release.exit66.i

bucle_arc_release.exit66.i:                       ; preds = %skip_dtor.i57.i, %write_cstr.exit.i712
  %hdr.i68.i = getelementptr i8, ptr %684, i64 -16
  %rc.i69.i = load i64, ptr %hdr.i68.i, align 4
  %rc1.i70.i = add i64 %rc.i69.i, -1
  store i64 %rc1.i70.i, ptr %hdr.i68.i, align 4
  %710 = icmp eq i64 %rc1.i70.i, 0
  br i1 %710, label %do_free.i71.i, label %bucle_arc_release.exit83.i

do_free.i71.i:                                    ; preds = %bucle_arc_release.exit66.i
  %tidp.i72.i = getelementptr i8, ptr %684, i64 -8
  %tid.i73.i = load i32, ptr %tidp.i72.i, align 4
  %711 = add i32 %tid.i73.i, -1
  %712 = icmp ult i32 %711, 63
  br i1 %712, label %lookup_desc.i75.i, label %skip_dtor.i74.i

lookup_desc.i75.i:                                ; preds = %do_free.i71.i
  %idx.i76.i = zext nneg i32 %tid.i73.i to i64
  %slot.i77.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i76.i
  %desc.i78.i = load ptr, ptr %slot.i77.i, align 8
  %713 = icmp eq ptr %desc.i78.i, null
  br i1 %713, label %skip_dtor.i74.i, label %read_dtor.i79.i

read_dtor.i79.i:                                  ; preds = %lookup_desc.i75.i
  %dtorp.i80.i = getelementptr inbounds nuw i8, ptr %desc.i78.i, i64 16
  %dtor.i81.i = load ptr, ptr %dtorp.i80.i, align 8
  %714 = icmp eq ptr %dtor.i81.i, null
  br i1 %714, label %skip_dtor.i74.i, label %call_dtor.i82.i

call_dtor.i82.i:                                  ; preds = %read_dtor.i79.i
  tail call void %dtor.i81.i(ptr nonnull %684)
  br label %skip_dtor.i74.i

skip_dtor.i74.i:                                  ; preds = %call_dtor.i82.i, %read_dtor.i79.i, %lookup_desc.i75.i, %do_free.i71.i
  tail call void @bucle_pool_free(ptr %hdr.i68.i)
  br label %bucle_arc_release.exit83.i

bucle_arc_release.exit83.i:                       ; preds = %skip_dtor.i74.i, %bucle_arc_release.exit66.i
  br i1 %640, label %bucle_arc_release.exit100.i, label %do_release.i84.i

do_release.i84.i:                                 ; preds = %bucle_arc_release.exit83.i
  %hdr.i85.i = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -16
  %rc.i86.i = load i64, ptr %hdr.i85.i, align 4
  %rc1.i87.i = add i64 %rc.i86.i, -1
  store i64 %rc1.i87.i, ptr %hdr.i85.i, align 4
  %715 = icmp eq i64 %rc1.i87.i, 0
  br i1 %715, label %do_free.i88.i, label %bucle_arc_release.exit100.i

do_free.i88.i:                                    ; preds = %do_release.i84.i
  %tidp.i89.i = getelementptr i8, ptr %.sroa.0.0.copyload.i, i64 -8
  %tid.i90.i = load i32, ptr %tidp.i89.i, align 4
  %716 = add i32 %tid.i90.i, -1
  %717 = icmp ult i32 %716, 63
  br i1 %717, label %lookup_desc.i92.i, label %skip_dtor.i91.i

lookup_desc.i92.i:                                ; preds = %do_free.i88.i
  %idx.i93.i = zext nneg i32 %tid.i90.i to i64
  %slot.i94.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i93.i
  %desc.i95.i = load ptr, ptr %slot.i94.i, align 8
  %718 = icmp eq ptr %desc.i95.i, null
  br i1 %718, label %skip_dtor.i91.i, label %read_dtor.i96.i

read_dtor.i96.i:                                  ; preds = %lookup_desc.i92.i
  %dtorp.i97.i = getelementptr inbounds nuw i8, ptr %desc.i95.i, i64 16
  %dtor.i98.i = load ptr, ptr %dtorp.i97.i, align 8
  %719 = icmp eq ptr %dtor.i98.i, null
  br i1 %719, label %skip_dtor.i91.i, label %call_dtor.i99.i

call_dtor.i99.i:                                  ; preds = %read_dtor.i96.i
  tail call void %dtor.i98.i(ptr nonnull %.sroa.0.0.copyload.i)
  br label %skip_dtor.i91.i

skip_dtor.i91.i:                                  ; preds = %call_dtor.i99.i, %read_dtor.i96.i, %lookup_desc.i92.i, %do_free.i88.i
  tail call void @bucle_pool_free(ptr %hdr.i85.i)
  br label %bucle_arc_release.exit100.i

bucle_arc_release.exit100.i:                      ; preds = %skip_dtor.i91.i, %do_release.i84.i, %bucle_arc_release.exit83.i
  %rc.i103.i = load i64, ptr %hdr.i12.i707, align 4
  %rc1.i104.i = add i64 %rc.i103.i, -1
  store i64 %rc1.i104.i, ptr %hdr.i12.i707, align 4
  %720 = icmp eq i64 %rc1.i104.i, 0
  br i1 %720, label %do_free.i105.i, label %__bucle.src.12.writeelement.exit

do_free.i105.i:                                   ; preds = %bucle_arc_release.exit100.i
  %tidp.i106.i = getelementptr i8, ptr %656, i64 -8
  %tid.i107.i = load i32, ptr %tidp.i106.i, align 4
  %721 = add i32 %tid.i107.i, -1
  %722 = icmp ult i32 %721, 63
  br i1 %722, label %lookup_desc.i109.i, label %skip_dtor.i108.i

lookup_desc.i109.i:                               ; preds = %do_free.i105.i
  %idx.i110.i = zext nneg i32 %tid.i107.i to i64
  %slot.i111.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i110.i
  %desc.i112.i = load ptr, ptr %slot.i111.i, align 8
  %723 = icmp eq ptr %desc.i112.i, null
  br i1 %723, label %skip_dtor.i108.i, label %read_dtor.i113.i

read_dtor.i113.i:                                 ; preds = %lookup_desc.i109.i
  %dtorp.i114.i = getelementptr inbounds nuw i8, ptr %desc.i112.i, i64 16
  %dtor.i115.i = load ptr, ptr %dtorp.i114.i, align 8
  %724 = icmp eq ptr %dtor.i115.i, null
  br i1 %724, label %skip_dtor.i108.i, label %call_dtor.i116.i

call_dtor.i116.i:                                 ; preds = %read_dtor.i113.i
  tail call void %dtor.i115.i(ptr nonnull %656)
  br label %skip_dtor.i108.i

skip_dtor.i108.i:                                 ; preds = %call_dtor.i116.i, %read_dtor.i113.i, %lookup_desc.i109.i, %do_free.i105.i
  tail call void @bucle_pool_free(ptr %hdr.i12.i707)
  br label %__bucle.src.12.writeelement.exit

__bucle.src.12.writeelement.exit:                 ; preds = %bucle_arc_release.exit100.i, %skip_dtor.i108.i
  %.unpack22 = load ptr, ptr @__bucle.src.1.r, align 16
  %.unpack23.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %.unpack23.unpack26 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %.unpack24.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %725 = icmp eq ptr %.unpack22, null
  br i1 %725, label %bucle_arc_retain.exit.i733, label %do_retain.i.i730

do_retain.i.i730:                                 ; preds = %__bucle.src.12.writeelement.exit
  %hdr.i.i731 = getelementptr i8, ptr %.unpack22, i64 -16
  %rc.i.i732 = load i64, ptr %hdr.i.i731, align 4
  %726 = add i64 %rc.i.i732, 1
  store i64 %726, ptr %hdr.i.i731, align 4
  br label %bucle_arc_retain.exit.i733

bucle_arc_retain.exit.i733:                       ; preds = %do_retain.i.i730, %__bucle.src.12.writeelement.exit
  %727 = icmp eq ptr %.unpack23.unpack, null
  br i1 %727, label %bucle_arc_retain.exit19.i, label %do_retain.i16.i

do_retain.i16.i:                                  ; preds = %bucle_arc_retain.exit.i733
  %hdr.i17.i = getelementptr i8, ptr %.unpack23.unpack, i64 -16
  %rc.i18.i734 = load i64, ptr %hdr.i17.i, align 4
  %728 = add i64 %rc.i18.i734, 1
  store i64 %728, ptr %hdr.i17.i, align 4
  br label %bucle_arc_retain.exit19.i

bucle_arc_retain.exit19.i:                        ; preds = %do_retain.i16.i, %bucle_arc_retain.exit.i733
  %729 = icmp eq ptr %.unpack23.unpack26, null
  br i1 %729, label %bucle_arc_retain.exit23.i, label %do_retain.i20.i

do_retain.i20.i:                                  ; preds = %bucle_arc_retain.exit19.i
  %hdr.i21.i = getelementptr i8, ptr %.unpack23.unpack26, i64 -16
  %rc.i22.i = load i64, ptr %hdr.i21.i, align 4
  %730 = add i64 %rc.i22.i, 1
  store i64 %730, ptr %hdr.i21.i, align 4
  br label %bucle_arc_retain.exit23.i

bucle_arc_retain.exit23.i:                        ; preds = %do_retain.i20.i, %bucle_arc_retain.exit19.i
  %731 = icmp eq ptr %.unpack24.unpack, null
  br i1 %731, label %bucle_arc_retain.exit27.i, label %do_retain.i24.i

do_retain.i24.i:                                  ; preds = %bucle_arc_retain.exit23.i
  %hdr.i25.i735 = getelementptr i8, ptr %.unpack24.unpack, i64 -16
  %rc.i26.i736 = load i64, ptr %hdr.i25.i735, align 4
  %732 = add i64 %rc.i26.i736, 1
  store i64 %732, ptr %hdr.i25.i735, align 4
  br label %bucle_arc_retain.exit27.i

bucle_arc_retain.exit27.i:                        ; preds = %do_retain.i24.i, %bucle_arc_retain.exit23.i
  br i1 %725, label %bucle_arc_release.exit.i740, label %do_release.i.i737

do_release.i.i737:                                ; preds = %bucle_arc_retain.exit27.i
  %hdr.i28.i = getelementptr i8, ptr %.unpack22, i64 -16
  %rc.i29.i738 = load i64, ptr %hdr.i28.i, align 4
  %rc1.i.i739 = add i64 %rc.i29.i738, -1
  store i64 %rc1.i.i739, ptr %hdr.i28.i, align 4
  %733 = icmp eq i64 %rc1.i.i739, 0
  br i1 %733, label %do_free.i.i857, label %bucle_arc_release.exit.i740

do_free.i.i857:                                   ; preds = %do_release.i.i737
  %tidp.i.i858 = getelementptr i8, ptr %.unpack22, i64 -8
  %tid.i.i859 = load i32, ptr %tidp.i.i858, align 4
  %734 = add i32 %tid.i.i859, -1
  %735 = icmp ult i32 %734, 63
  br i1 %735, label %lookup_desc.i.i861, label %skip_dtor.i.i860

lookup_desc.i.i861:                               ; preds = %do_free.i.i857
  %idx.i.i862 = zext nneg i32 %tid.i.i859 to i64
  %slot.i.i863 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i862
  %desc.i.i864 = load ptr, ptr %slot.i.i863, align 8
  %736 = icmp eq ptr %desc.i.i864, null
  br i1 %736, label %skip_dtor.i.i860, label %read_dtor.i.i865

read_dtor.i.i865:                                 ; preds = %lookup_desc.i.i861
  %dtorp.i.i866 = getelementptr inbounds nuw i8, ptr %desc.i.i864, i64 16
  %dtor.i.i867 = load ptr, ptr %dtorp.i.i866, align 8
  %737 = icmp eq ptr %dtor.i.i867, null
  br i1 %737, label %skip_dtor.i.i860, label %call_dtor.i.i868

call_dtor.i.i868:                                 ; preds = %read_dtor.i.i865
  tail call void %dtor.i.i867(ptr nonnull %.unpack22)
  br label %skip_dtor.i.i860

skip_dtor.i.i860:                                 ; preds = %call_dtor.i.i868, %read_dtor.i.i865, %lookup_desc.i.i861, %do_free.i.i857
  tail call void @bucle_pool_free(ptr %hdr.i28.i)
  br label %bucle_arc_release.exit.i740

bucle_arc_release.exit.i740:                      ; preds = %skip_dtor.i.i860, %do_release.i.i737, %bucle_arc_retain.exit27.i
  br i1 %727, label %bucle_arc_release.exit46.i, label %do_release.i30.i

do_release.i30.i:                                 ; preds = %bucle_arc_release.exit.i740
  %hdr.i31.i = getelementptr i8, ptr %.unpack23.unpack, i64 -16
  %rc.i32.i = load i64, ptr %hdr.i31.i, align 4
  %rc1.i33.i = add i64 %rc.i32.i, -1
  store i64 %rc1.i33.i, ptr %hdr.i31.i, align 4
  %738 = icmp eq i64 %rc1.i33.i, 0
  br i1 %738, label %do_free.i34.i, label %bucle_arc_release.exit46.i

do_free.i34.i:                                    ; preds = %do_release.i30.i
  %tidp.i35.i = getelementptr i8, ptr %.unpack23.unpack, i64 -8
  %tid.i36.i = load i32, ptr %tidp.i35.i, align 4
  %739 = add i32 %tid.i36.i, -1
  %740 = icmp ult i32 %739, 63
  br i1 %740, label %lookup_desc.i38.i, label %skip_dtor.i37.i

lookup_desc.i38.i:                                ; preds = %do_free.i34.i
  %idx.i39.i = zext nneg i32 %tid.i36.i to i64
  %slot.i40.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i39.i
  %desc.i41.i = load ptr, ptr %slot.i40.i, align 8
  %741 = icmp eq ptr %desc.i41.i, null
  br i1 %741, label %skip_dtor.i37.i, label %read_dtor.i42.i

read_dtor.i42.i:                                  ; preds = %lookup_desc.i38.i
  %dtorp.i43.i = getelementptr inbounds nuw i8, ptr %desc.i41.i, i64 16
  %dtor.i44.i = load ptr, ptr %dtorp.i43.i, align 8
  %742 = icmp eq ptr %dtor.i44.i, null
  br i1 %742, label %skip_dtor.i37.i, label %call_dtor.i45.i

call_dtor.i45.i:                                  ; preds = %read_dtor.i42.i
  tail call void %dtor.i44.i(ptr nonnull %.unpack23.unpack)
  br label %skip_dtor.i37.i

skip_dtor.i37.i:                                  ; preds = %call_dtor.i45.i, %read_dtor.i42.i, %lookup_desc.i38.i, %do_free.i34.i
  tail call void @bucle_pool_free(ptr %hdr.i31.i)
  br label %bucle_arc_release.exit46.i

bucle_arc_release.exit46.i:                       ; preds = %skip_dtor.i37.i, %do_release.i30.i, %bucle_arc_release.exit.i740
  br i1 %729, label %bucle_arc_release.exit63.i, label %do_release.i47.i

do_release.i47.i:                                 ; preds = %bucle_arc_release.exit46.i
  %hdr.i48.i = getelementptr i8, ptr %.unpack23.unpack26, i64 -16
  %rc.i49.i = load i64, ptr %hdr.i48.i, align 4
  %rc1.i50.i = add i64 %rc.i49.i, -1
  store i64 %rc1.i50.i, ptr %hdr.i48.i, align 4
  %743 = icmp eq i64 %rc1.i50.i, 0
  br i1 %743, label %do_free.i51.i, label %bucle_arc_release.exit63.i

do_free.i51.i:                                    ; preds = %do_release.i47.i
  %tidp.i52.i = getelementptr i8, ptr %.unpack23.unpack26, i64 -8
  %tid.i53.i = load i32, ptr %tidp.i52.i, align 4
  %744 = add i32 %tid.i53.i, -1
  %745 = icmp ult i32 %744, 63
  br i1 %745, label %lookup_desc.i55.i, label %skip_dtor.i54.i

lookup_desc.i55.i:                                ; preds = %do_free.i51.i
  %idx.i56.i = zext nneg i32 %tid.i53.i to i64
  %slot.i57.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i56.i
  %desc.i58.i = load ptr, ptr %slot.i57.i, align 8
  %746 = icmp eq ptr %desc.i58.i, null
  br i1 %746, label %skip_dtor.i54.i, label %read_dtor.i59.i

read_dtor.i59.i:                                  ; preds = %lookup_desc.i55.i
  %dtorp.i60.i = getelementptr inbounds nuw i8, ptr %desc.i58.i, i64 16
  %dtor.i61.i = load ptr, ptr %dtorp.i60.i, align 8
  %747 = icmp eq ptr %dtor.i61.i, null
  br i1 %747, label %skip_dtor.i54.i, label %call_dtor.i62.i

call_dtor.i62.i:                                  ; preds = %read_dtor.i59.i
  tail call void %dtor.i61.i(ptr nonnull %.unpack23.unpack26)
  br label %skip_dtor.i54.i

skip_dtor.i54.i:                                  ; preds = %call_dtor.i62.i, %read_dtor.i59.i, %lookup_desc.i55.i, %do_free.i51.i
  tail call void @bucle_pool_free(ptr %hdr.i48.i)
  br label %bucle_arc_release.exit63.i

bucle_arc_release.exit63.i:                       ; preds = %skip_dtor.i54.i, %do_release.i47.i, %bucle_arc_release.exit46.i
  br i1 %731, label %bucle_arc_release.exit80.i743, label %do_release.i64.i

do_release.i64.i:                                 ; preds = %bucle_arc_release.exit63.i
  %hdr.i65.i = getelementptr i8, ptr %.unpack24.unpack, i64 -16
  %rc.i66.i741 = load i64, ptr %hdr.i65.i, align 4
  %rc1.i67.i742 = add i64 %rc.i66.i741, -1
  store i64 %rc1.i67.i742, ptr %hdr.i65.i, align 4
  %748 = icmp eq i64 %rc1.i67.i742, 0
  br i1 %748, label %do_free.i68.i845, label %bucle_arc_release.exit80.i743

do_free.i68.i845:                                 ; preds = %do_release.i64.i
  %tidp.i69.i846 = getelementptr i8, ptr %.unpack24.unpack, i64 -8
  %tid.i70.i847 = load i32, ptr %tidp.i69.i846, align 4
  %749 = add i32 %tid.i70.i847, -1
  %750 = icmp ult i32 %749, 63
  br i1 %750, label %lookup_desc.i72.i849, label %skip_dtor.i71.i848

lookup_desc.i72.i849:                             ; preds = %do_free.i68.i845
  %idx.i73.i850 = zext nneg i32 %tid.i70.i847 to i64
  %slot.i74.i851 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i73.i850
  %desc.i75.i852 = load ptr, ptr %slot.i74.i851, align 8
  %751 = icmp eq ptr %desc.i75.i852, null
  br i1 %751, label %skip_dtor.i71.i848, label %read_dtor.i76.i853

read_dtor.i76.i853:                               ; preds = %lookup_desc.i72.i849
  %dtorp.i77.i854 = getelementptr inbounds nuw i8, ptr %desc.i75.i852, i64 16
  %dtor.i78.i855 = load ptr, ptr %dtorp.i77.i854, align 8
  %752 = icmp eq ptr %dtor.i78.i855, null
  br i1 %752, label %skip_dtor.i71.i848, label %call_dtor.i79.i856

call_dtor.i79.i856:                               ; preds = %read_dtor.i76.i853
  tail call void %dtor.i78.i855(ptr nonnull %.unpack24.unpack)
  br label %skip_dtor.i71.i848

skip_dtor.i71.i848:                               ; preds = %call_dtor.i79.i856, %read_dtor.i76.i853, %lookup_desc.i72.i849, %do_free.i68.i845
  tail call void @bucle_pool_free(ptr %hdr.i65.i)
  br label %bucle_arc_release.exit80.i743

bucle_arc_release.exit80.i743:                    ; preds = %skip_dtor.i71.i848, %do_release.i64.i, %bucle_arc_release.exit63.i
  %.sroa.0.0.copyload.i744 = load ptr, ptr @__bucle.src.1.q, align 16
  %.sroa.7.0.copyload.i = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 8), align 8
  %.sroa.13.0.copyload.i = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 16), align 16
  %.sroa.19.0.copyload.i = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 24), align 8
  %753 = icmp eq ptr %.sroa.0.0.copyload.i744, null
  br i1 %753, label %bucle_arc_retain.exit84.i, label %do_retain.i81.i

do_retain.i81.i:                                  ; preds = %bucle_arc_release.exit80.i743
  %hdr.i82.i = getelementptr i8, ptr %.sroa.0.0.copyload.i744, i64 -16
  %rc.i83.i745 = load i64, ptr %hdr.i82.i, align 4
  %754 = add i64 %rc.i83.i745, 1
  store i64 %754, ptr %hdr.i82.i, align 4
  br label %bucle_arc_retain.exit84.i

bucle_arc_retain.exit84.i:                        ; preds = %do_retain.i81.i, %bucle_arc_release.exit80.i743
  %755 = icmp eq ptr %.sroa.7.0.copyload.i, null
  br i1 %755, label %bucle_arc_retain.exit88.i, label %do_retain.i85.i

do_retain.i85.i:                                  ; preds = %bucle_arc_retain.exit84.i
  %hdr.i86.i = getelementptr i8, ptr %.sroa.7.0.copyload.i, i64 -16
  %rc.i87.i = load i64, ptr %hdr.i86.i, align 4
  %756 = add i64 %rc.i87.i, 1
  store i64 %756, ptr %hdr.i86.i, align 4
  br label %bucle_arc_retain.exit88.i

bucle_arc_retain.exit88.i:                        ; preds = %do_retain.i85.i, %bucle_arc_retain.exit84.i
  %757 = icmp eq ptr %.sroa.13.0.copyload.i, null
  br i1 %757, label %bucle_arc_retain.exit92.i, label %do_retain.i89.i

do_retain.i89.i:                                  ; preds = %bucle_arc_retain.exit88.i
  %hdr.i90.i = getelementptr i8, ptr %.sroa.13.0.copyload.i, i64 -16
  %rc.i91.i = load i64, ptr %hdr.i90.i, align 4
  %758 = add i64 %rc.i91.i, 1
  store i64 %758, ptr %hdr.i90.i, align 4
  br label %bucle_arc_retain.exit92.i

bucle_arc_retain.exit92.i:                        ; preds = %do_retain.i89.i, %bucle_arc_retain.exit88.i
  %759 = icmp eq ptr %.sroa.19.0.copyload.i, null
  br i1 %759, label %bucle_arc_retain.exit96.i, label %do_retain.i93.i

do_retain.i93.i:                                  ; preds = %bucle_arc_retain.exit92.i
  %hdr.i94.i = getelementptr i8, ptr %.sroa.19.0.copyload.i, i64 -16
  %rc.i95.i = load i64, ptr %hdr.i94.i, align 4
  %760 = add i64 %rc.i95.i, 1
  store i64 %760, ptr %hdr.i94.i, align 4
  br label %bucle_arc_retain.exit96.i

bucle_arc_retain.exit96.i:                        ; preds = %do_retain.i93.i, %bucle_arc_retain.exit92.i
  %761 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %762 = getelementptr inbounds nuw i8, ptr %761, i64 16
  %763 = load ptr, ptr %762, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %763, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.279, i64 6, i1 false)
  %764 = load ptr, ptr %762, align 8, !tbaa !16
  %765 = getelementptr inbounds nuw i8, ptr %764, i64 6
  store i8 0, ptr %765, align 1, !tbaa !21
  store i64 6, ptr %761, align 8, !tbaa !22
  %766 = load ptr, ptr %762, align 8, !tbaa !16
  %767 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %766) #23
  br i1 %753, label %write_cstr.exit.i746, label %768

768:                                              ; preds = %bucle_arc_retain.exit96.i
  %769 = getelementptr inbounds nuw i8, ptr %.sroa.0.0.copyload.i744, i64 16
  %770 = load ptr, ptr %769, align 8, !tbaa !16
  br label %write_cstr.exit.i746

write_cstr.exit.i746:                             ; preds = %768, %bucle_arc_retain.exit96.i
  %771 = phi ptr [ %770, %768 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit96.i ]
  %772 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %771) #23
  %773 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %774 = getelementptr inbounds nuw i8, ptr %773, i64 16
  %775 = load ptr, ptr %774, align 8, !tbaa !16
  store i8 32, ptr %775, align 1
  %776 = load ptr, ptr %774, align 8, !tbaa !16
  %777 = getelementptr inbounds nuw i8, ptr %776, i64 1
  store i8 0, ptr %777, align 1, !tbaa !21
  store i64 1, ptr %773, align 8, !tbaa !22
  %778 = load ptr, ptr %774, align 8, !tbaa !16
  %779 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %778) #23
  br i1 %757, label %write_cstr.exit97.i, label %780

780:                                              ; preds = %write_cstr.exit.i746
  %781 = getelementptr inbounds nuw i8, ptr %.sroa.13.0.copyload.i, i64 16
  %782 = load ptr, ptr %781, align 8, !tbaa !16
  br label %write_cstr.exit97.i

write_cstr.exit97.i:                              ; preds = %780, %write_cstr.exit.i746
  %783 = phi ptr [ %782, %780 ], [ @kPascalEmptyStringData, %write_cstr.exit.i746 ]
  %784 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %783) #23
  %putchar.i.i747 = tail call i32 @putchar(i32 10)
  %hdr.i99.i748 = getelementptr i8, ptr %773, i64 -16
  %rc.i100.i749 = load i64, ptr %hdr.i99.i748, align 4
  %rc1.i101.i750 = add i64 %rc.i100.i749, -1
  store i64 %rc1.i101.i750, ptr %hdr.i99.i748, align 4
  %785 = icmp eq i64 %rc1.i101.i750, 0
  br i1 %785, label %do_free.i102.i833, label %bucle_arc_release.exit114.i751

do_free.i102.i833:                                ; preds = %write_cstr.exit97.i
  %tidp.i103.i834 = getelementptr i8, ptr %773, i64 -8
  %tid.i104.i835 = load i32, ptr %tidp.i103.i834, align 4
  %786 = add i32 %tid.i104.i835, -1
  %787 = icmp ult i32 %786, 63
  br i1 %787, label %lookup_desc.i106.i837, label %skip_dtor.i105.i836

lookup_desc.i106.i837:                            ; preds = %do_free.i102.i833
  %idx.i107.i838 = zext nneg i32 %tid.i104.i835 to i64
  %slot.i108.i839 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i107.i838
  %desc.i109.i840 = load ptr, ptr %slot.i108.i839, align 8
  %788 = icmp eq ptr %desc.i109.i840, null
  br i1 %788, label %skip_dtor.i105.i836, label %read_dtor.i110.i841

read_dtor.i110.i841:                              ; preds = %lookup_desc.i106.i837
  %dtorp.i111.i842 = getelementptr inbounds nuw i8, ptr %desc.i109.i840, i64 16
  %dtor.i112.i843 = load ptr, ptr %dtorp.i111.i842, align 8
  %789 = icmp eq ptr %dtor.i112.i843, null
  br i1 %789, label %skip_dtor.i105.i836, label %call_dtor.i113.i844

call_dtor.i113.i844:                              ; preds = %read_dtor.i110.i841
  tail call void %dtor.i112.i843(ptr nonnull %773)
  br label %skip_dtor.i105.i836

skip_dtor.i105.i836:                              ; preds = %call_dtor.i113.i844, %read_dtor.i110.i841, %lookup_desc.i106.i837, %do_free.i102.i833
  tail call void @bucle_pool_free(ptr %hdr.i99.i748)
  br label %bucle_arc_release.exit114.i751

bucle_arc_release.exit114.i751:                   ; preds = %skip_dtor.i105.i836, %write_cstr.exit97.i
  %hdr.i116.i752 = getelementptr i8, ptr %761, i64 -16
  %rc.i117.i753 = load i64, ptr %hdr.i116.i752, align 4
  %rc1.i118.i754 = add i64 %rc.i117.i753, -1
  store i64 %rc1.i118.i754, ptr %hdr.i116.i752, align 4
  %790 = icmp eq i64 %rc1.i118.i754, 0
  br i1 %790, label %do_free.i119.i821, label %bucle_arc_release.exit131.i755

do_free.i119.i821:                                ; preds = %bucle_arc_release.exit114.i751
  %tidp.i120.i822 = getelementptr i8, ptr %761, i64 -8
  %tid.i121.i823 = load i32, ptr %tidp.i120.i822, align 4
  %791 = add i32 %tid.i121.i823, -1
  %792 = icmp ult i32 %791, 63
  br i1 %792, label %lookup_desc.i123.i825, label %skip_dtor.i122.i824

lookup_desc.i123.i825:                            ; preds = %do_free.i119.i821
  %idx.i124.i826 = zext nneg i32 %tid.i121.i823 to i64
  %slot.i125.i827 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i124.i826
  %desc.i126.i828 = load ptr, ptr %slot.i125.i827, align 8
  %793 = icmp eq ptr %desc.i126.i828, null
  br i1 %793, label %skip_dtor.i122.i824, label %read_dtor.i127.i829

read_dtor.i127.i829:                              ; preds = %lookup_desc.i123.i825
  %dtorp.i128.i830 = getelementptr inbounds nuw i8, ptr %desc.i126.i828, i64 16
  %dtor.i129.i831 = load ptr, ptr %dtorp.i128.i830, align 8
  %794 = icmp eq ptr %dtor.i129.i831, null
  br i1 %794, label %skip_dtor.i122.i824, label %call_dtor.i130.i832

call_dtor.i130.i832:                              ; preds = %read_dtor.i127.i829
  tail call void %dtor.i129.i831(ptr nonnull %761)
  br label %skip_dtor.i122.i824

skip_dtor.i122.i824:                              ; preds = %call_dtor.i130.i832, %read_dtor.i127.i829, %lookup_desc.i123.i825, %do_free.i119.i821
  tail call void @bucle_pool_free(ptr %hdr.i116.i752)
  br label %bucle_arc_release.exit131.i755

bucle_arc_release.exit131.i755:                   ; preds = %skip_dtor.i122.i824, %bucle_arc_release.exit114.i751
  br i1 %753, label %bucle_arc_release.exit148.i758, label %do_release.i132.i

do_release.i132.i:                                ; preds = %bucle_arc_release.exit131.i755
  %hdr.i133.i = getelementptr i8, ptr %.sroa.0.0.copyload.i744, i64 -16
  %rc.i134.i756 = load i64, ptr %hdr.i133.i, align 4
  %rc1.i135.i757 = add i64 %rc.i134.i756, -1
  store i64 %rc1.i135.i757, ptr %hdr.i133.i, align 4
  %795 = icmp eq i64 %rc1.i135.i757, 0
  br i1 %795, label %do_free.i136.i809, label %bucle_arc_release.exit148.i758

do_free.i136.i809:                                ; preds = %do_release.i132.i
  %tidp.i137.i810 = getelementptr i8, ptr %.sroa.0.0.copyload.i744, i64 -8
  %tid.i138.i811 = load i32, ptr %tidp.i137.i810, align 4
  %796 = add i32 %tid.i138.i811, -1
  %797 = icmp ult i32 %796, 63
  br i1 %797, label %lookup_desc.i140.i813, label %skip_dtor.i139.i812

lookup_desc.i140.i813:                            ; preds = %do_free.i136.i809
  %idx.i141.i814 = zext nneg i32 %tid.i138.i811 to i64
  %slot.i142.i815 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i141.i814
  %desc.i143.i816 = load ptr, ptr %slot.i142.i815, align 8
  %798 = icmp eq ptr %desc.i143.i816, null
  br i1 %798, label %skip_dtor.i139.i812, label %read_dtor.i144.i817

read_dtor.i144.i817:                              ; preds = %lookup_desc.i140.i813
  %dtorp.i145.i818 = getelementptr inbounds nuw i8, ptr %desc.i143.i816, i64 16
  %dtor.i146.i819 = load ptr, ptr %dtorp.i145.i818, align 8
  %799 = icmp eq ptr %dtor.i146.i819, null
  br i1 %799, label %skip_dtor.i139.i812, label %call_dtor.i147.i820

call_dtor.i147.i820:                              ; preds = %read_dtor.i144.i817
  tail call void %dtor.i146.i819(ptr nonnull %.sroa.0.0.copyload.i744)
  br label %skip_dtor.i139.i812

skip_dtor.i139.i812:                              ; preds = %call_dtor.i147.i820, %read_dtor.i144.i817, %lookup_desc.i140.i813, %do_free.i136.i809
  tail call void @bucle_pool_free(ptr %hdr.i133.i)
  br label %bucle_arc_release.exit148.i758

bucle_arc_release.exit148.i758:                   ; preds = %skip_dtor.i139.i812, %do_release.i132.i, %bucle_arc_release.exit131.i755
  br i1 %755, label %bucle_arc_release.exit165.i763, label %do_release.i149.i759

do_release.i149.i759:                             ; preds = %bucle_arc_release.exit148.i758
  %hdr.i150.i760 = getelementptr i8, ptr %.sroa.7.0.copyload.i, i64 -16
  %rc.i151.i761 = load i64, ptr %hdr.i150.i760, align 4
  %rc1.i152.i762 = add i64 %rc.i151.i761, -1
  store i64 %rc1.i152.i762, ptr %hdr.i150.i760, align 4
  %800 = icmp eq i64 %rc1.i152.i762, 0
  br i1 %800, label %do_free.i153.i797, label %bucle_arc_release.exit165.i763

do_free.i153.i797:                                ; preds = %do_release.i149.i759
  %tidp.i154.i798 = getelementptr i8, ptr %.sroa.7.0.copyload.i, i64 -8
  %tid.i155.i799 = load i32, ptr %tidp.i154.i798, align 4
  %801 = add i32 %tid.i155.i799, -1
  %802 = icmp ult i32 %801, 63
  br i1 %802, label %lookup_desc.i157.i801, label %skip_dtor.i156.i800

lookup_desc.i157.i801:                            ; preds = %do_free.i153.i797
  %idx.i158.i802 = zext nneg i32 %tid.i155.i799 to i64
  %slot.i159.i803 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i158.i802
  %desc.i160.i804 = load ptr, ptr %slot.i159.i803, align 8
  %803 = icmp eq ptr %desc.i160.i804, null
  br i1 %803, label %skip_dtor.i156.i800, label %read_dtor.i161.i805

read_dtor.i161.i805:                              ; preds = %lookup_desc.i157.i801
  %dtorp.i162.i806 = getelementptr inbounds nuw i8, ptr %desc.i160.i804, i64 16
  %dtor.i163.i807 = load ptr, ptr %dtorp.i162.i806, align 8
  %804 = icmp eq ptr %dtor.i163.i807, null
  br i1 %804, label %skip_dtor.i156.i800, label %call_dtor.i164.i808

call_dtor.i164.i808:                              ; preds = %read_dtor.i161.i805
  tail call void %dtor.i163.i807(ptr nonnull %.sroa.7.0.copyload.i)
  br label %skip_dtor.i156.i800

skip_dtor.i156.i800:                              ; preds = %call_dtor.i164.i808, %read_dtor.i161.i805, %lookup_desc.i157.i801, %do_free.i153.i797
  tail call void @bucle_pool_free(ptr %hdr.i150.i760)
  br label %bucle_arc_release.exit165.i763

bucle_arc_release.exit165.i763:                   ; preds = %skip_dtor.i156.i800, %do_release.i149.i759, %bucle_arc_release.exit148.i758
  br i1 %757, label %bucle_arc_release.exit182.i768, label %do_release.i166.i764

do_release.i166.i764:                             ; preds = %bucle_arc_release.exit165.i763
  %hdr.i167.i765 = getelementptr i8, ptr %.sroa.13.0.copyload.i, i64 -16
  %rc.i168.i766 = load i64, ptr %hdr.i167.i765, align 4
  %rc1.i169.i767 = add i64 %rc.i168.i766, -1
  store i64 %rc1.i169.i767, ptr %hdr.i167.i765, align 4
  %805 = icmp eq i64 %rc1.i169.i767, 0
  br i1 %805, label %do_free.i170.i785, label %bucle_arc_release.exit182.i768

do_free.i170.i785:                                ; preds = %do_release.i166.i764
  %tidp.i171.i786 = getelementptr i8, ptr %.sroa.13.0.copyload.i, i64 -8
  %tid.i172.i787 = load i32, ptr %tidp.i171.i786, align 4
  %806 = add i32 %tid.i172.i787, -1
  %807 = icmp ult i32 %806, 63
  br i1 %807, label %lookup_desc.i174.i789, label %skip_dtor.i173.i788

lookup_desc.i174.i789:                            ; preds = %do_free.i170.i785
  %idx.i175.i790 = zext nneg i32 %tid.i172.i787 to i64
  %slot.i176.i791 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i175.i790
  %desc.i177.i792 = load ptr, ptr %slot.i176.i791, align 8
  %808 = icmp eq ptr %desc.i177.i792, null
  br i1 %808, label %skip_dtor.i173.i788, label %read_dtor.i178.i793

read_dtor.i178.i793:                              ; preds = %lookup_desc.i174.i789
  %dtorp.i179.i794 = getelementptr inbounds nuw i8, ptr %desc.i177.i792, i64 16
  %dtor.i180.i795 = load ptr, ptr %dtorp.i179.i794, align 8
  %809 = icmp eq ptr %dtor.i180.i795, null
  br i1 %809, label %skip_dtor.i173.i788, label %call_dtor.i181.i796

call_dtor.i181.i796:                              ; preds = %read_dtor.i178.i793
  tail call void %dtor.i180.i795(ptr nonnull %.sroa.13.0.copyload.i)
  br label %skip_dtor.i173.i788

skip_dtor.i173.i788:                              ; preds = %call_dtor.i181.i796, %read_dtor.i178.i793, %lookup_desc.i174.i789, %do_free.i170.i785
  tail call void @bucle_pool_free(ptr %hdr.i167.i765)
  br label %bucle_arc_release.exit182.i768

bucle_arc_release.exit182.i768:                   ; preds = %skip_dtor.i173.i788, %do_release.i166.i764, %bucle_arc_release.exit165.i763
  br i1 %759, label %__bucle.src.10.writewhole.exit, label %do_release.i183.i769

do_release.i183.i769:                             ; preds = %bucle_arc_release.exit182.i768
  %hdr.i184.i770 = getelementptr i8, ptr %.sroa.19.0.copyload.i, i64 -16
  %rc.i185.i771 = load i64, ptr %hdr.i184.i770, align 4
  %rc1.i186.i772 = add i64 %rc.i185.i771, -1
  store i64 %rc1.i186.i772, ptr %hdr.i184.i770, align 4
  %810 = icmp eq i64 %rc1.i186.i772, 0
  br i1 %810, label %do_free.i187.i773, label %__bucle.src.10.writewhole.exit

do_free.i187.i773:                                ; preds = %do_release.i183.i769
  %tidp.i188.i774 = getelementptr i8, ptr %.sroa.19.0.copyload.i, i64 -8
  %tid.i189.i775 = load i32, ptr %tidp.i188.i774, align 4
  %811 = add i32 %tid.i189.i775, -1
  %812 = icmp ult i32 %811, 63
  br i1 %812, label %lookup_desc.i191.i777, label %skip_dtor.i190.i776

lookup_desc.i191.i777:                            ; preds = %do_free.i187.i773
  %idx.i192.i778 = zext nneg i32 %tid.i189.i775 to i64
  %slot.i193.i779 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i192.i778
  %desc.i194.i780 = load ptr, ptr %slot.i193.i779, align 8
  %813 = icmp eq ptr %desc.i194.i780, null
  br i1 %813, label %skip_dtor.i190.i776, label %read_dtor.i195.i781

read_dtor.i195.i781:                              ; preds = %lookup_desc.i191.i777
  %dtorp.i196.i782 = getelementptr inbounds nuw i8, ptr %desc.i194.i780, i64 16
  %dtor.i197.i783 = load ptr, ptr %dtorp.i196.i782, align 8
  %814 = icmp eq ptr %dtor.i197.i783, null
  br i1 %814, label %skip_dtor.i190.i776, label %call_dtor.i198.i784

call_dtor.i198.i784:                              ; preds = %read_dtor.i195.i781
  tail call void %dtor.i197.i783(ptr nonnull %.sroa.19.0.copyload.i)
  br label %skip_dtor.i190.i776

skip_dtor.i190.i776:                              ; preds = %call_dtor.i198.i784, %read_dtor.i195.i781, %lookup_desc.i191.i777, %do_free.i187.i773
  tail call void @bucle_pool_free(ptr %hdr.i184.i770)
  br label %__bucle.src.10.writewhole.exit

__bucle.src.10.writewhole.exit:                   ; preds = %bucle_arc_release.exit182.i768, %do_release.i183.i769, %skip_dtor.i190.i776
  %.unpack29 = load ptr, ptr @__bucle.src.1.r, align 16
  %.unpack30.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %.unpack30.unpack33 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %.unpack31.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %815 = icmp eq ptr %.unpack29, null
  br i1 %815, label %bucle_arc_retain.exit.i875, label %do_retain.i.i872

do_retain.i.i872:                                 ; preds = %__bucle.src.10.writewhole.exit
  %hdr.i.i873 = getelementptr i8, ptr %.unpack29, i64 -16
  %rc.i.i874 = load i64, ptr %hdr.i.i873, align 4
  %816 = add i64 %rc.i.i874, 1
  store i64 %816, ptr %hdr.i.i873, align 4
  br label %bucle_arc_retain.exit.i875

bucle_arc_retain.exit.i875:                       ; preds = %do_retain.i.i872, %__bucle.src.10.writewhole.exit
  %817 = icmp eq ptr %.unpack30.unpack, null
  br i1 %817, label %bucle_arc_retain.exit11.i, label %do_retain.i8.i

do_retain.i8.i:                                   ; preds = %bucle_arc_retain.exit.i875
  %hdr.i9.i = getelementptr i8, ptr %.unpack30.unpack, i64 -16
  %rc.i10.i = load i64, ptr %hdr.i9.i, align 4
  %818 = add i64 %rc.i10.i, 1
  store i64 %818, ptr %hdr.i9.i, align 4
  br label %bucle_arc_retain.exit11.i

bucle_arc_retain.exit11.i:                        ; preds = %do_retain.i8.i, %bucle_arc_retain.exit.i875
  %819 = icmp eq ptr %.unpack30.unpack33, null
  br i1 %819, label %bucle_arc_retain.exit15.i, label %do_retain.i12.i

do_retain.i12.i:                                  ; preds = %bucle_arc_retain.exit11.i
  %hdr.i13.i = getelementptr i8, ptr %.unpack30.unpack33, i64 -16
  %rc.i14.i = load i64, ptr %hdr.i13.i, align 4
  %820 = add i64 %rc.i14.i, 1
  store i64 %820, ptr %hdr.i13.i, align 4
  br label %bucle_arc_retain.exit15.i

bucle_arc_retain.exit15.i:                        ; preds = %do_retain.i12.i, %bucle_arc_retain.exit11.i
  %821 = icmp eq ptr %.unpack31.unpack, null
  br i1 %821, label %bucle_arc_retain.exit19.i879, label %do_retain.i16.i876

do_retain.i16.i876:                               ; preds = %bucle_arc_retain.exit15.i
  %hdr.i17.i877 = getelementptr i8, ptr %.unpack31.unpack, i64 -16
  %rc.i18.i878 = load i64, ptr %hdr.i17.i877, align 4
  %822 = add i64 %rc.i18.i878, 1
  store i64 %822, ptr %hdr.i17.i877, align 4
  br label %bucle_arc_retain.exit19.i879

bucle_arc_retain.exit19.i879:                     ; preds = %do_retain.i16.i876, %bucle_arc_retain.exit15.i
  %823 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 5)
  %824 = getelementptr inbounds nuw i8, ptr %823, i64 16
  %825 = load ptr, ptr %824, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %825, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.327, i64 5, i1 false)
  %826 = load ptr, ptr %824, align 8, !tbaa !16
  %827 = getelementptr inbounds nuw i8, ptr %826, i64 5
  store i8 0, ptr %827, align 1, !tbaa !21
  store i64 5, ptr %823, align 8, !tbaa !22
  %828 = load ptr, ptr %824, align 8, !tbaa !16
  %829 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %828) #23
  br i1 %815, label %write_cstr.exit.i880, label %830

830:                                              ; preds = %bucle_arc_retain.exit19.i879
  %831 = getelementptr inbounds nuw i8, ptr %.unpack29, i64 16
  %832 = load ptr, ptr %831, align 8, !tbaa !16
  br label %write_cstr.exit.i880

write_cstr.exit.i880:                             ; preds = %830, %bucle_arc_retain.exit19.i879
  %833 = phi ptr [ %832, %830 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit19.i879 ]
  %834 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %833) #23
  %835 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %836 = getelementptr inbounds nuw i8, ptr %835, i64 16
  %837 = load ptr, ptr %836, align 8, !tbaa !16
  store i8 32, ptr %837, align 1
  %838 = load ptr, ptr %836, align 8, !tbaa !16
  %839 = getelementptr inbounds nuw i8, ptr %838, i64 1
  store i8 0, ptr %839, align 1, !tbaa !21
  store i64 1, ptr %835, align 8, !tbaa !22
  %840 = load ptr, ptr %836, align 8, !tbaa !16
  %841 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %840) #23
  br i1 %817, label %write_cstr.exit20.i, label %842

842:                                              ; preds = %write_cstr.exit.i880
  %843 = getelementptr inbounds nuw i8, ptr %.unpack30.unpack, i64 16
  %844 = load ptr, ptr %843, align 8, !tbaa !16
  br label %write_cstr.exit20.i

write_cstr.exit20.i:                              ; preds = %842, %write_cstr.exit.i880
  %845 = phi ptr [ %844, %842 ], [ @kPascalEmptyStringData, %write_cstr.exit.i880 ]
  %846 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %845) #23
  %847 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %848 = getelementptr inbounds nuw i8, ptr %847, i64 16
  %849 = load ptr, ptr %848, align 8, !tbaa !16
  store i8 32, ptr %849, align 1
  %850 = load ptr, ptr %848, align 8, !tbaa !16
  %851 = getelementptr inbounds nuw i8, ptr %850, i64 1
  store i8 0, ptr %851, align 1, !tbaa !21
  store i64 1, ptr %847, align 8, !tbaa !22
  %852 = load ptr, ptr %848, align 8, !tbaa !16
  %853 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %852) #23
  br i1 %821, label %write_cstr.exit21.i, label %854

854:                                              ; preds = %write_cstr.exit20.i
  %855 = getelementptr inbounds nuw i8, ptr %.unpack31.unpack, i64 16
  %856 = load ptr, ptr %855, align 8, !tbaa !16
  br label %write_cstr.exit21.i

write_cstr.exit21.i:                              ; preds = %854, %write_cstr.exit20.i
  %857 = phi ptr [ %856, %854 ], [ @kPascalEmptyStringData, %write_cstr.exit20.i ]
  %858 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %857) #23
  %putchar.i.i881 = tail call i32 @putchar(i32 10)
  %hdr.i22.i882 = getelementptr i8, ptr %847, i64 -16
  %rc.i23.i883 = load i64, ptr %hdr.i22.i882, align 4
  %rc1.i.i884 = add i64 %rc.i23.i883, -1
  store i64 %rc1.i.i884, ptr %hdr.i22.i882, align 4
  %859 = icmp eq i64 %rc1.i.i884, 0
  br i1 %859, label %do_free.i.i889, label %bucle_arc_release.exit.i885

do_free.i.i889:                                   ; preds = %write_cstr.exit21.i
  %tidp.i.i890 = getelementptr i8, ptr %847, i64 -8
  %tid.i.i891 = load i32, ptr %tidp.i.i890, align 4
  %860 = add i32 %tid.i.i891, -1
  %861 = icmp ult i32 %860, 63
  br i1 %861, label %lookup_desc.i.i893, label %skip_dtor.i.i892

lookup_desc.i.i893:                               ; preds = %do_free.i.i889
  %idx.i.i894 = zext nneg i32 %tid.i.i891 to i64
  %slot.i.i895 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i894
  %desc.i.i896 = load ptr, ptr %slot.i.i895, align 8
  %862 = icmp eq ptr %desc.i.i896, null
  br i1 %862, label %skip_dtor.i.i892, label %read_dtor.i.i897

read_dtor.i.i897:                                 ; preds = %lookup_desc.i.i893
  %dtorp.i.i898 = getelementptr inbounds nuw i8, ptr %desc.i.i896, i64 16
  %dtor.i.i899 = load ptr, ptr %dtorp.i.i898, align 8
  %863 = icmp eq ptr %dtor.i.i899, null
  br i1 %863, label %skip_dtor.i.i892, label %call_dtor.i.i900

call_dtor.i.i900:                                 ; preds = %read_dtor.i.i897
  tail call void %dtor.i.i899(ptr nonnull %847)
  br label %skip_dtor.i.i892

skip_dtor.i.i892:                                 ; preds = %call_dtor.i.i900, %read_dtor.i.i897, %lookup_desc.i.i893, %do_free.i.i889
  tail call void @bucle_pool_free(ptr %hdr.i22.i882)
  br label %bucle_arc_release.exit.i885

bucle_arc_release.exit.i885:                      ; preds = %skip_dtor.i.i892, %write_cstr.exit21.i
  %hdr.i24.i = getelementptr i8, ptr %835, i64 -16
  %rc.i25.i = load i64, ptr %hdr.i24.i, align 4
  %rc1.i26.i = add i64 %rc.i25.i, -1
  store i64 %rc1.i26.i, ptr %hdr.i24.i, align 4
  %864 = icmp eq i64 %rc1.i26.i, 0
  br i1 %864, label %do_free.i27.i, label %bucle_arc_release.exit39.i

do_free.i27.i:                                    ; preds = %bucle_arc_release.exit.i885
  %tidp.i28.i = getelementptr i8, ptr %835, i64 -8
  %tid.i29.i = load i32, ptr %tidp.i28.i, align 4
  %865 = add i32 %tid.i29.i, -1
  %866 = icmp ult i32 %865, 63
  br i1 %866, label %lookup_desc.i31.i, label %skip_dtor.i30.i

lookup_desc.i31.i:                                ; preds = %do_free.i27.i
  %idx.i32.i = zext nneg i32 %tid.i29.i to i64
  %slot.i33.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32.i
  %desc.i34.i = load ptr, ptr %slot.i33.i, align 8
  %867 = icmp eq ptr %desc.i34.i, null
  br i1 %867, label %skip_dtor.i30.i, label %read_dtor.i35.i

read_dtor.i35.i:                                  ; preds = %lookup_desc.i31.i
  %dtorp.i36.i = getelementptr inbounds nuw i8, ptr %desc.i34.i, i64 16
  %dtor.i37.i = load ptr, ptr %dtorp.i36.i, align 8
  %868 = icmp eq ptr %dtor.i37.i, null
  br i1 %868, label %skip_dtor.i30.i, label %call_dtor.i38.i

call_dtor.i38.i:                                  ; preds = %read_dtor.i35.i
  tail call void %dtor.i37.i(ptr nonnull %835)
  br label %skip_dtor.i30.i

skip_dtor.i30.i:                                  ; preds = %call_dtor.i38.i, %read_dtor.i35.i, %lookup_desc.i31.i, %do_free.i27.i
  tail call void @bucle_pool_free(ptr %hdr.i24.i)
  br label %bucle_arc_release.exit39.i

bucle_arc_release.exit39.i:                       ; preds = %skip_dtor.i30.i, %bucle_arc_release.exit.i885
  %hdr.i40.i = getelementptr i8, ptr %823, i64 -16
  %rc.i41.i = load i64, ptr %hdr.i40.i, align 4
  %rc1.i42.i = add i64 %rc.i41.i, -1
  store i64 %rc1.i42.i, ptr %hdr.i40.i, align 4
  %869 = icmp eq i64 %rc1.i42.i, 0
  br i1 %869, label %do_free.i43.i, label %bucle_arc_release.exit55.i

do_free.i43.i:                                    ; preds = %bucle_arc_release.exit39.i
  %tidp.i44.i = getelementptr i8, ptr %823, i64 -8
  %tid.i45.i = load i32, ptr %tidp.i44.i, align 4
  %870 = add i32 %tid.i45.i, -1
  %871 = icmp ult i32 %870, 63
  br i1 %871, label %lookup_desc.i47.i, label %skip_dtor.i46.i

lookup_desc.i47.i:                                ; preds = %do_free.i43.i
  %idx.i48.i = zext nneg i32 %tid.i45.i to i64
  %slot.i49.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i48.i
  %desc.i50.i = load ptr, ptr %slot.i49.i, align 8
  %872 = icmp eq ptr %desc.i50.i, null
  br i1 %872, label %skip_dtor.i46.i, label %read_dtor.i51.i

read_dtor.i51.i:                                  ; preds = %lookup_desc.i47.i
  %dtorp.i52.i = getelementptr inbounds nuw i8, ptr %desc.i50.i, i64 16
  %dtor.i53.i = load ptr, ptr %dtorp.i52.i, align 8
  %873 = icmp eq ptr %dtor.i53.i, null
  br i1 %873, label %skip_dtor.i46.i, label %call_dtor.i54.i

call_dtor.i54.i:                                  ; preds = %read_dtor.i51.i
  tail call void %dtor.i53.i(ptr nonnull %823)
  br label %skip_dtor.i46.i

skip_dtor.i46.i:                                  ; preds = %call_dtor.i54.i, %read_dtor.i51.i, %lookup_desc.i47.i, %do_free.i43.i
  tail call void @bucle_pool_free(ptr %hdr.i40.i)
  br label %bucle_arc_release.exit55.i

bucle_arc_release.exit55.i:                       ; preds = %skip_dtor.i46.i, %bucle_arc_release.exit39.i
  br i1 %815, label %bucle_arc_release.exit71.i, label %do_release.i.i886

do_release.i.i886:                                ; preds = %bucle_arc_release.exit55.i
  %hdr.i56.i = getelementptr i8, ptr %.unpack29, i64 -16
  %rc.i57.i = load i64, ptr %hdr.i56.i, align 4
  %rc1.i58.i = add i64 %rc.i57.i, -1
  store i64 %rc1.i58.i, ptr %hdr.i56.i, align 4
  %874 = icmp eq i64 %rc1.i58.i, 0
  br i1 %874, label %do_free.i59.i, label %bucle_arc_release.exit71.i

do_free.i59.i:                                    ; preds = %do_release.i.i886
  %tidp.i60.i = getelementptr i8, ptr %.unpack29, i64 -8
  %tid.i61.i = load i32, ptr %tidp.i60.i, align 4
  %875 = add i32 %tid.i61.i, -1
  %876 = icmp ult i32 %875, 63
  br i1 %876, label %lookup_desc.i63.i, label %skip_dtor.i62.i

lookup_desc.i63.i:                                ; preds = %do_free.i59.i
  %idx.i64.i = zext nneg i32 %tid.i61.i to i64
  %slot.i65.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i64.i
  %desc.i66.i = load ptr, ptr %slot.i65.i, align 8
  %877 = icmp eq ptr %desc.i66.i, null
  br i1 %877, label %skip_dtor.i62.i, label %read_dtor.i67.i

read_dtor.i67.i:                                  ; preds = %lookup_desc.i63.i
  %dtorp.i68.i = getelementptr inbounds nuw i8, ptr %desc.i66.i, i64 16
  %dtor.i69.i = load ptr, ptr %dtorp.i68.i, align 8
  %878 = icmp eq ptr %dtor.i69.i, null
  br i1 %878, label %skip_dtor.i62.i, label %call_dtor.i70.i

call_dtor.i70.i:                                  ; preds = %read_dtor.i67.i
  tail call void %dtor.i69.i(ptr nonnull %.unpack29)
  br label %skip_dtor.i62.i

skip_dtor.i62.i:                                  ; preds = %call_dtor.i70.i, %read_dtor.i67.i, %lookup_desc.i63.i, %do_free.i59.i
  tail call void @bucle_pool_free(ptr %hdr.i56.i)
  br label %bucle_arc_release.exit71.i

bucle_arc_release.exit71.i:                       ; preds = %skip_dtor.i62.i, %do_release.i.i886, %bucle_arc_release.exit55.i
  br i1 %817, label %bucle_arc_release.exit88.i, label %do_release.i72.i

do_release.i72.i:                                 ; preds = %bucle_arc_release.exit71.i
  %hdr.i73.i = getelementptr i8, ptr %.unpack30.unpack, i64 -16
  %rc.i74.i = load i64, ptr %hdr.i73.i, align 4
  %rc1.i75.i = add i64 %rc.i74.i, -1
  store i64 %rc1.i75.i, ptr %hdr.i73.i, align 4
  %879 = icmp eq i64 %rc1.i75.i, 0
  br i1 %879, label %do_free.i76.i, label %bucle_arc_release.exit88.i

do_free.i76.i:                                    ; preds = %do_release.i72.i
  %tidp.i77.i = getelementptr i8, ptr %.unpack30.unpack, i64 -8
  %tid.i78.i = load i32, ptr %tidp.i77.i, align 4
  %880 = add i32 %tid.i78.i, -1
  %881 = icmp ult i32 %880, 63
  br i1 %881, label %lookup_desc.i80.i, label %skip_dtor.i79.i

lookup_desc.i80.i:                                ; preds = %do_free.i76.i
  %idx.i81.i = zext nneg i32 %tid.i78.i to i64
  %slot.i82.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i81.i
  %desc.i83.i = load ptr, ptr %slot.i82.i, align 8
  %882 = icmp eq ptr %desc.i83.i, null
  br i1 %882, label %skip_dtor.i79.i, label %read_dtor.i84.i

read_dtor.i84.i:                                  ; preds = %lookup_desc.i80.i
  %dtorp.i85.i = getelementptr inbounds nuw i8, ptr %desc.i83.i, i64 16
  %dtor.i86.i = load ptr, ptr %dtorp.i85.i, align 8
  %883 = icmp eq ptr %dtor.i86.i, null
  br i1 %883, label %skip_dtor.i79.i, label %call_dtor.i87.i

call_dtor.i87.i:                                  ; preds = %read_dtor.i84.i
  tail call void %dtor.i86.i(ptr nonnull %.unpack30.unpack)
  br label %skip_dtor.i79.i

skip_dtor.i79.i:                                  ; preds = %call_dtor.i87.i, %read_dtor.i84.i, %lookup_desc.i80.i, %do_free.i76.i
  tail call void @bucle_pool_free(ptr %hdr.i73.i)
  br label %bucle_arc_release.exit88.i

bucle_arc_release.exit88.i:                       ; preds = %skip_dtor.i79.i, %do_release.i72.i, %bucle_arc_release.exit71.i
  br i1 %819, label %bucle_arc_release.exit105.i, label %do_release.i89.i

do_release.i89.i:                                 ; preds = %bucle_arc_release.exit88.i
  %hdr.i90.i887 = getelementptr i8, ptr %.unpack30.unpack33, i64 -16
  %rc.i91.i888 = load i64, ptr %hdr.i90.i887, align 4
  %rc1.i92.i = add i64 %rc.i91.i888, -1
  store i64 %rc1.i92.i, ptr %hdr.i90.i887, align 4
  %884 = icmp eq i64 %rc1.i92.i, 0
  br i1 %884, label %do_free.i93.i, label %bucle_arc_release.exit105.i

do_free.i93.i:                                    ; preds = %do_release.i89.i
  %tidp.i94.i = getelementptr i8, ptr %.unpack30.unpack33, i64 -8
  %tid.i95.i = load i32, ptr %tidp.i94.i, align 4
  %885 = add i32 %tid.i95.i, -1
  %886 = icmp ult i32 %885, 63
  br i1 %886, label %lookup_desc.i97.i, label %skip_dtor.i96.i

lookup_desc.i97.i:                                ; preds = %do_free.i93.i
  %idx.i98.i = zext nneg i32 %tid.i95.i to i64
  %slot.i99.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i98.i
  %desc.i100.i = load ptr, ptr %slot.i99.i, align 8
  %887 = icmp eq ptr %desc.i100.i, null
  br i1 %887, label %skip_dtor.i96.i, label %read_dtor.i101.i

read_dtor.i101.i:                                 ; preds = %lookup_desc.i97.i
  %dtorp.i102.i = getelementptr inbounds nuw i8, ptr %desc.i100.i, i64 16
  %dtor.i103.i = load ptr, ptr %dtorp.i102.i, align 8
  %888 = icmp eq ptr %dtor.i103.i, null
  br i1 %888, label %skip_dtor.i96.i, label %call_dtor.i104.i

call_dtor.i104.i:                                 ; preds = %read_dtor.i101.i
  tail call void %dtor.i103.i(ptr nonnull %.unpack30.unpack33)
  br label %skip_dtor.i96.i

skip_dtor.i96.i:                                  ; preds = %call_dtor.i104.i, %read_dtor.i101.i, %lookup_desc.i97.i, %do_free.i93.i
  tail call void @bucle_pool_free(ptr %hdr.i90.i887)
  br label %bucle_arc_release.exit105.i

bucle_arc_release.exit105.i:                      ; preds = %skip_dtor.i96.i, %do_release.i89.i, %bucle_arc_release.exit88.i
  br i1 %821, label %__bucle.src.8.readonly.exit, label %do_release.i106.i

do_release.i106.i:                                ; preds = %bucle_arc_release.exit105.i
  %hdr.i107.i = getelementptr i8, ptr %.unpack31.unpack, i64 -16
  %rc.i108.i = load i64, ptr %hdr.i107.i, align 4
  %rc1.i109.i = add i64 %rc.i108.i, -1
  store i64 %rc1.i109.i, ptr %hdr.i107.i, align 4
  %889 = icmp eq i64 %rc1.i109.i, 0
  br i1 %889, label %do_free.i110.i, label %__bucle.src.8.readonly.exit

do_free.i110.i:                                   ; preds = %do_release.i106.i
  %tidp.i111.i = getelementptr i8, ptr %.unpack31.unpack, i64 -8
  %tid.i112.i = load i32, ptr %tidp.i111.i, align 4
  %890 = add i32 %tid.i112.i, -1
  %891 = icmp ult i32 %890, 63
  br i1 %891, label %lookup_desc.i114.i, label %skip_dtor.i113.i

lookup_desc.i114.i:                               ; preds = %do_free.i110.i
  %idx.i115.i = zext nneg i32 %tid.i112.i to i64
  %slot.i116.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i115.i
  %desc.i117.i = load ptr, ptr %slot.i116.i, align 8
  %892 = icmp eq ptr %desc.i117.i, null
  br i1 %892, label %skip_dtor.i113.i, label %read_dtor.i118.i

read_dtor.i118.i:                                 ; preds = %lookup_desc.i114.i
  %dtorp.i119.i = getelementptr inbounds nuw i8, ptr %desc.i117.i, i64 16
  %dtor.i120.i = load ptr, ptr %dtorp.i119.i, align 8
  %893 = icmp eq ptr %dtor.i120.i, null
  br i1 %893, label %skip_dtor.i113.i, label %call_dtor.i121.i

call_dtor.i121.i:                                 ; preds = %read_dtor.i118.i
  tail call void %dtor.i120.i(ptr nonnull %.unpack31.unpack)
  br label %skip_dtor.i113.i

skip_dtor.i113.i:                                 ; preds = %call_dtor.i121.i, %read_dtor.i118.i, %lookup_desc.i114.i, %do_free.i110.i
  tail call void @bucle_pool_free(ptr %hdr.i107.i)
  br label %__bucle.src.8.readonly.exit

__bucle.src.8.readonly.exit:                      ; preds = %bucle_arc_release.exit105.i, %do_release.i106.i, %skip_dtor.i113.i
  %.unpack36 = load ptr, ptr @__bucle.src.1.r, align 16
  %.unpack37.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %.unpack37.unpack40 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %.unpack38.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %.unpack39 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %894 = icmp eq ptr %.unpack36, null
  br i1 %894, label %bucle_arc_retain.exit.i907, label %do_retain.i.i904

do_retain.i.i904:                                 ; preds = %__bucle.src.8.readonly.exit
  %hdr.i.i905 = getelementptr i8, ptr %.unpack36, i64 -16
  %rc.i.i906 = load i64, ptr %hdr.i.i905, align 4
  %895 = add i64 %rc.i.i906, 1
  store i64 %895, ptr %hdr.i.i905, align 4
  br label %bucle_arc_retain.exit.i907

bucle_arc_retain.exit.i907:                       ; preds = %do_retain.i.i904, %__bucle.src.8.readonly.exit
  %896 = icmp eq ptr %.unpack37.unpack, null
  br i1 %896, label %bucle_arc_retain.exit9.i, label %do_retain.i6.i

do_retain.i6.i:                                   ; preds = %bucle_arc_retain.exit.i907
  %hdr.i7.i = getelementptr i8, ptr %.unpack37.unpack, i64 -16
  %rc.i8.i = load i64, ptr %hdr.i7.i, align 4
  %897 = add i64 %rc.i8.i, 1
  store i64 %897, ptr %hdr.i7.i, align 4
  br label %bucle_arc_retain.exit9.i

bucle_arc_retain.exit9.i:                         ; preds = %do_retain.i6.i, %bucle_arc_retain.exit.i907
  %898 = icmp eq ptr %.unpack37.unpack40, null
  br i1 %898, label %bucle_arc_retain.exit13.i911, label %do_retain.i10.i908

do_retain.i10.i908:                               ; preds = %bucle_arc_retain.exit9.i
  %hdr.i11.i909 = getelementptr i8, ptr %.unpack37.unpack40, i64 -16
  %rc.i12.i910 = load i64, ptr %hdr.i11.i909, align 4
  %899 = add i64 %rc.i12.i910, 1
  store i64 %899, ptr %hdr.i11.i909, align 4
  br label %bucle_arc_retain.exit13.i911

bucle_arc_retain.exit13.i911:                     ; preds = %do_retain.i10.i908, %bucle_arc_retain.exit9.i
  %900 = icmp eq ptr %.unpack38.unpack, null
  br i1 %900, label %bucle_arc_retain.exit17.i915, label %do_retain.i14.i912

do_retain.i14.i912:                               ; preds = %bucle_arc_retain.exit13.i911
  %hdr.i15.i913 = getelementptr i8, ptr %.unpack38.unpack, i64 -16
  %rc.i16.i914 = load i64, ptr %hdr.i15.i913, align 4
  %901 = add i64 %rc.i16.i914, 1
  store i64 %901, ptr %hdr.i15.i913, align 4
  br label %bucle_arc_retain.exit17.i915

bucle_arc_retain.exit17.i915:                     ; preds = %do_retain.i14.i912, %bucle_arc_retain.exit13.i911
  %902 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 6)
  %903 = getelementptr inbounds nuw i8, ptr %902, i64 16
  %904 = load ptr, ptr %903, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %904, ptr noundef nonnull align 1 dereferenceable(6) @.str.lit.381, i64 6, i1 false)
  %905 = load ptr, ptr %903, align 8, !tbaa !16
  %906 = getelementptr inbounds nuw i8, ptr %905, i64 6
  store i8 0, ptr %906, align 1, !tbaa !21
  store i64 6, ptr %902, align 8, !tbaa !22
  %907 = load ptr, ptr %903, align 8, !tbaa !16
  %908 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %907) #23
  br i1 %894, label %write_cstr.exit.i916, label %909

909:                                              ; preds = %bucle_arc_retain.exit17.i915
  %910 = getelementptr inbounds nuw i8, ptr %.unpack36, i64 16
  %911 = load ptr, ptr %910, align 8, !tbaa !16
  br label %write_cstr.exit.i916

write_cstr.exit.i916:                             ; preds = %909, %bucle_arc_retain.exit17.i915
  %912 = phi ptr [ %911, %909 ], [ @kPascalEmptyStringData, %bucle_arc_retain.exit17.i915 ]
  %913 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %912) #23
  %914 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %915 = getelementptr inbounds nuw i8, ptr %914, i64 16
  %916 = load ptr, ptr %915, align 8, !tbaa !16
  store i8 32, ptr %916, align 1
  %917 = load ptr, ptr %915, align 8, !tbaa !16
  %918 = getelementptr inbounds nuw i8, ptr %917, i64 1
  store i8 0, ptr %918, align 1, !tbaa !21
  store i64 1, ptr %914, align 8, !tbaa !22
  %919 = load ptr, ptr %915, align 8, !tbaa !16
  %920 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %919) #23
  %921 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.unpack39)
  %putchar.i.i917 = tail call i32 @putchar(i32 10)
  %hdr.i18.i = getelementptr i8, ptr %914, i64 -16
  %rc.i19.i = load i64, ptr %hdr.i18.i, align 8
  %rc1.i.i918 = add i64 %rc.i19.i, -1
  store i64 %rc1.i.i918, ptr %hdr.i18.i, align 8
  %922 = icmp eq i64 %rc1.i.i918, 0
  br i1 %922, label %do_free.i.i923, label %bucle_arc_release.exit.i919

do_free.i.i923:                                   ; preds = %write_cstr.exit.i916
  %tidp.i.i924 = getelementptr i8, ptr %914, i64 -8
  %tid.i.i925 = load i32, ptr %tidp.i.i924, align 4
  %923 = add i32 %tid.i.i925, -1
  %924 = icmp ult i32 %923, 63
  br i1 %924, label %lookup_desc.i.i927, label %skip_dtor.i.i926

lookup_desc.i.i927:                               ; preds = %do_free.i.i923
  %idx.i.i928 = zext nneg i32 %tid.i.i925 to i64
  %slot.i.i929 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i928
  %desc.i.i930 = load ptr, ptr %slot.i.i929, align 8
  %925 = icmp eq ptr %desc.i.i930, null
  br i1 %925, label %skip_dtor.i.i926, label %read_dtor.i.i931

read_dtor.i.i931:                                 ; preds = %lookup_desc.i.i927
  %dtorp.i.i932 = getelementptr inbounds nuw i8, ptr %desc.i.i930, i64 16
  %dtor.i.i933 = load ptr, ptr %dtorp.i.i932, align 8
  %926 = icmp eq ptr %dtor.i.i933, null
  br i1 %926, label %skip_dtor.i.i926, label %call_dtor.i.i934

call_dtor.i.i934:                                 ; preds = %read_dtor.i.i931
  tail call void %dtor.i.i933(ptr nonnull %914)
  br label %skip_dtor.i.i926

skip_dtor.i.i926:                                 ; preds = %call_dtor.i.i934, %read_dtor.i.i931, %lookup_desc.i.i927, %do_free.i.i923
  tail call void @bucle_pool_free(ptr %hdr.i18.i)
  br label %bucle_arc_release.exit.i919

bucle_arc_release.exit.i919:                      ; preds = %skip_dtor.i.i926, %write_cstr.exit.i916
  %hdr.i20.i920 = getelementptr i8, ptr %902, i64 -16
  %rc.i21.i921 = load i64, ptr %hdr.i20.i920, align 4
  %rc1.i22.i = add i64 %rc.i21.i921, -1
  store i64 %rc1.i22.i, ptr %hdr.i20.i920, align 4
  %927 = icmp eq i64 %rc1.i22.i, 0
  br i1 %927, label %do_free.i23.i, label %bucle_arc_release.exit35.i

do_free.i23.i:                                    ; preds = %bucle_arc_release.exit.i919
  %tidp.i24.i = getelementptr i8, ptr %902, i64 -8
  %tid.i25.i = load i32, ptr %tidp.i24.i, align 4
  %928 = add i32 %tid.i25.i, -1
  %929 = icmp ult i32 %928, 63
  br i1 %929, label %lookup_desc.i27.i, label %skip_dtor.i26.i

lookup_desc.i27.i:                                ; preds = %do_free.i23.i
  %idx.i28.i = zext nneg i32 %tid.i25.i to i64
  %slot.i29.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i28.i
  %desc.i30.i = load ptr, ptr %slot.i29.i, align 8
  %930 = icmp eq ptr %desc.i30.i, null
  br i1 %930, label %skip_dtor.i26.i, label %read_dtor.i31.i

read_dtor.i31.i:                                  ; preds = %lookup_desc.i27.i
  %dtorp.i32.i = getelementptr inbounds nuw i8, ptr %desc.i30.i, i64 16
  %dtor.i33.i = load ptr, ptr %dtorp.i32.i, align 8
  %931 = icmp eq ptr %dtor.i33.i, null
  br i1 %931, label %skip_dtor.i26.i, label %call_dtor.i34.i

call_dtor.i34.i:                                  ; preds = %read_dtor.i31.i
  tail call void %dtor.i33.i(ptr nonnull %902)
  br label %skip_dtor.i26.i

skip_dtor.i26.i:                                  ; preds = %call_dtor.i34.i, %read_dtor.i31.i, %lookup_desc.i27.i, %do_free.i23.i
  tail call void @bucle_pool_free(ptr %hdr.i20.i920)
  br label %bucle_arc_release.exit35.i

bucle_arc_release.exit35.i:                       ; preds = %skip_dtor.i26.i, %bucle_arc_release.exit.i919
  br i1 %894, label %bucle_arc_release.exit51.i, label %do_release.i.i922

do_release.i.i922:                                ; preds = %bucle_arc_release.exit35.i
  %hdr.i36.i = getelementptr i8, ptr %.unpack36, i64 -16
  %rc.i37.i = load i64, ptr %hdr.i36.i, align 4
  %rc1.i38.i = add i64 %rc.i37.i, -1
  store i64 %rc1.i38.i, ptr %hdr.i36.i, align 4
  %932 = icmp eq i64 %rc1.i38.i, 0
  br i1 %932, label %do_free.i39.i, label %bucle_arc_release.exit51.i

do_free.i39.i:                                    ; preds = %do_release.i.i922
  %tidp.i40.i = getelementptr i8, ptr %.unpack36, i64 -8
  %tid.i41.i = load i32, ptr %tidp.i40.i, align 4
  %933 = add i32 %tid.i41.i, -1
  %934 = icmp ult i32 %933, 63
  br i1 %934, label %lookup_desc.i43.i, label %skip_dtor.i42.i

lookup_desc.i43.i:                                ; preds = %do_free.i39.i
  %idx.i44.i = zext nneg i32 %tid.i41.i to i64
  %slot.i45.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44.i
  %desc.i46.i = load ptr, ptr %slot.i45.i, align 8
  %935 = icmp eq ptr %desc.i46.i, null
  br i1 %935, label %skip_dtor.i42.i, label %read_dtor.i47.i

read_dtor.i47.i:                                  ; preds = %lookup_desc.i43.i
  %dtorp.i48.i = getelementptr inbounds nuw i8, ptr %desc.i46.i, i64 16
  %dtor.i49.i = load ptr, ptr %dtorp.i48.i, align 8
  %936 = icmp eq ptr %dtor.i49.i, null
  br i1 %936, label %skip_dtor.i42.i, label %call_dtor.i50.i

call_dtor.i50.i:                                  ; preds = %read_dtor.i47.i
  tail call void %dtor.i49.i(ptr nonnull %.unpack36)
  br label %skip_dtor.i42.i

skip_dtor.i42.i:                                  ; preds = %call_dtor.i50.i, %read_dtor.i47.i, %lookup_desc.i43.i, %do_free.i39.i
  tail call void @bucle_pool_free(ptr %hdr.i36.i)
  br label %bucle_arc_release.exit51.i

bucle_arc_release.exit51.i:                       ; preds = %skip_dtor.i42.i, %do_release.i.i922, %bucle_arc_release.exit35.i
  br i1 %896, label %bucle_arc_release.exit68.i, label %do_release.i52.i

do_release.i52.i:                                 ; preds = %bucle_arc_release.exit51.i
  %hdr.i53.i = getelementptr i8, ptr %.unpack37.unpack, i64 -16
  %rc.i54.i = load i64, ptr %hdr.i53.i, align 4
  %rc1.i55.i = add i64 %rc.i54.i, -1
  store i64 %rc1.i55.i, ptr %hdr.i53.i, align 4
  %937 = icmp eq i64 %rc1.i55.i, 0
  br i1 %937, label %do_free.i56.i, label %bucle_arc_release.exit68.i

do_free.i56.i:                                    ; preds = %do_release.i52.i
  %tidp.i57.i = getelementptr i8, ptr %.unpack37.unpack, i64 -8
  %tid.i58.i = load i32, ptr %tidp.i57.i, align 4
  %938 = add i32 %tid.i58.i, -1
  %939 = icmp ult i32 %938, 63
  br i1 %939, label %lookup_desc.i60.i, label %skip_dtor.i59.i

lookup_desc.i60.i:                                ; preds = %do_free.i56.i
  %idx.i61.i = zext nneg i32 %tid.i58.i to i64
  %slot.i62.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i61.i
  %desc.i63.i = load ptr, ptr %slot.i62.i, align 8
  %940 = icmp eq ptr %desc.i63.i, null
  br i1 %940, label %skip_dtor.i59.i, label %read_dtor.i64.i

read_dtor.i64.i:                                  ; preds = %lookup_desc.i60.i
  %dtorp.i65.i = getelementptr inbounds nuw i8, ptr %desc.i63.i, i64 16
  %dtor.i66.i = load ptr, ptr %dtorp.i65.i, align 8
  %941 = icmp eq ptr %dtor.i66.i, null
  br i1 %941, label %skip_dtor.i59.i, label %call_dtor.i67.i

call_dtor.i67.i:                                  ; preds = %read_dtor.i64.i
  tail call void %dtor.i66.i(ptr nonnull %.unpack37.unpack)
  br label %skip_dtor.i59.i

skip_dtor.i59.i:                                  ; preds = %call_dtor.i67.i, %read_dtor.i64.i, %lookup_desc.i60.i, %do_free.i56.i
  tail call void @bucle_pool_free(ptr %hdr.i53.i)
  br label %bucle_arc_release.exit68.i

bucle_arc_release.exit68.i:                       ; preds = %skip_dtor.i59.i, %do_release.i52.i, %bucle_arc_release.exit51.i
  br i1 %898, label %bucle_arc_release.exit85.i, label %do_release.i69.i

do_release.i69.i:                                 ; preds = %bucle_arc_release.exit68.i
  %hdr.i70.i = getelementptr i8, ptr %.unpack37.unpack40, i64 -16
  %rc.i71.i = load i64, ptr %hdr.i70.i, align 4
  %rc1.i72.i = add i64 %rc.i71.i, -1
  store i64 %rc1.i72.i, ptr %hdr.i70.i, align 4
  %942 = icmp eq i64 %rc1.i72.i, 0
  br i1 %942, label %do_free.i73.i, label %bucle_arc_release.exit85.i

do_free.i73.i:                                    ; preds = %do_release.i69.i
  %tidp.i74.i = getelementptr i8, ptr %.unpack37.unpack40, i64 -8
  %tid.i75.i = load i32, ptr %tidp.i74.i, align 4
  %943 = add i32 %tid.i75.i, -1
  %944 = icmp ult i32 %943, 63
  br i1 %944, label %lookup_desc.i77.i, label %skip_dtor.i76.i

lookup_desc.i77.i:                                ; preds = %do_free.i73.i
  %idx.i78.i = zext nneg i32 %tid.i75.i to i64
  %slot.i79.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i78.i
  %desc.i80.i = load ptr, ptr %slot.i79.i, align 8
  %945 = icmp eq ptr %desc.i80.i, null
  br i1 %945, label %skip_dtor.i76.i, label %read_dtor.i81.i

read_dtor.i81.i:                                  ; preds = %lookup_desc.i77.i
  %dtorp.i82.i = getelementptr inbounds nuw i8, ptr %desc.i80.i, i64 16
  %dtor.i83.i = load ptr, ptr %dtorp.i82.i, align 8
  %946 = icmp eq ptr %dtor.i83.i, null
  br i1 %946, label %skip_dtor.i76.i, label %call_dtor.i84.i

call_dtor.i84.i:                                  ; preds = %read_dtor.i81.i
  tail call void %dtor.i83.i(ptr nonnull %.unpack37.unpack40)
  br label %skip_dtor.i76.i

skip_dtor.i76.i:                                  ; preds = %call_dtor.i84.i, %read_dtor.i81.i, %lookup_desc.i77.i, %do_free.i73.i
  tail call void @bucle_pool_free(ptr %hdr.i70.i)
  br label %bucle_arc_release.exit85.i

bucle_arc_release.exit85.i:                       ; preds = %skip_dtor.i76.i, %do_release.i69.i, %bucle_arc_release.exit68.i
  br i1 %900, label %__bucle.src.9.readconst.exit, label %do_release.i86.i

do_release.i86.i:                                 ; preds = %bucle_arc_release.exit85.i
  %hdr.i87.i = getelementptr i8, ptr %.unpack38.unpack, i64 -16
  %rc.i88.i = load i64, ptr %hdr.i87.i, align 4
  %rc1.i89.i = add i64 %rc.i88.i, -1
  store i64 %rc1.i89.i, ptr %hdr.i87.i, align 4
  %947 = icmp eq i64 %rc1.i89.i, 0
  br i1 %947, label %do_free.i90.i, label %__bucle.src.9.readconst.exit

do_free.i90.i:                                    ; preds = %do_release.i86.i
  %tidp.i91.i = getelementptr i8, ptr %.unpack38.unpack, i64 -8
  %tid.i92.i = load i32, ptr %tidp.i91.i, align 4
  %948 = add i32 %tid.i92.i, -1
  %949 = icmp ult i32 %948, 63
  br i1 %949, label %lookup_desc.i94.i, label %skip_dtor.i93.i

lookup_desc.i94.i:                                ; preds = %do_free.i90.i
  %idx.i95.i = zext nneg i32 %tid.i92.i to i64
  %slot.i96.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i95.i
  %desc.i97.i = load ptr, ptr %slot.i96.i, align 8
  %950 = icmp eq ptr %desc.i97.i, null
  br i1 %950, label %skip_dtor.i93.i, label %read_dtor.i98.i

read_dtor.i98.i:                                  ; preds = %lookup_desc.i94.i
  %dtorp.i99.i = getelementptr inbounds nuw i8, ptr %desc.i97.i, i64 16
  %dtor.i100.i = load ptr, ptr %dtorp.i99.i, align 8
  %951 = icmp eq ptr %dtor.i100.i, null
  br i1 %951, label %skip_dtor.i93.i, label %call_dtor.i101.i

call_dtor.i101.i:                                 ; preds = %read_dtor.i98.i
  tail call void %dtor.i100.i(ptr nonnull %.unpack38.unpack)
  br label %skip_dtor.i93.i

skip_dtor.i93.i:                                  ; preds = %call_dtor.i101.i, %read_dtor.i98.i, %lookup_desc.i94.i, %do_free.i90.i
  tail call void @bucle_pool_free(ptr %hdr.i87.i)
  br label %__bucle.src.9.readconst.exit

__bucle.src.9.readconst.exit:                     ; preds = %bucle_arc_release.exit85.i, %do_release.i86.i, %skip_dtor.i93.i
  %952 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %953 = getelementptr inbounds nuw i8, ptr %952, i64 16
  %954 = load ptr, ptr %953, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %954, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.626, i64 7, i1 false)
  %955 = load ptr, ptr %953, align 8, !tbaa !16
  %956 = getelementptr inbounds nuw i8, ptr %955, i64 7
  store i8 0, ptr %956, align 1, !tbaa !21
  store i64 7, ptr %952, align 8, !tbaa !22
  %957 = load ptr, ptr %953, align 8, !tbaa !16
  %958 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %957) #23
  %.unpack43 = load ptr, ptr @__bucle.src.1.r, align 16
  %.unpack44.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %.unpack44.unpack47 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %.unpack45.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %959 = icmp eq ptr %.unpack43, null
  br i1 %959, label %bucle_arc_retain.exit.i941, label %do_retain.i.i938

do_retain.i.i938:                                 ; preds = %__bucle.src.9.readconst.exit
  %hdr.i.i939 = getelementptr i8, ptr %.unpack43, i64 -16
  %rc.i.i940 = load i64, ptr %hdr.i.i939, align 4
  %960 = add i64 %rc.i.i940, 1
  store i64 %960, ptr %hdr.i.i939, align 4
  br label %bucle_arc_retain.exit.i941

bucle_arc_retain.exit.i941:                       ; preds = %do_retain.i.i938, %__bucle.src.9.readconst.exit
  %961 = icmp eq ptr %.unpack44.unpack, null
  br i1 %961, label %bucle_arc_retain.exit12.i, label %do_retain.i9.i

do_retain.i9.i:                                   ; preds = %bucle_arc_retain.exit.i941
  %hdr.i10.i = getelementptr i8, ptr %.unpack44.unpack, i64 -16
  %rc.i11.i = load i64, ptr %hdr.i10.i, align 4
  %962 = add i64 %rc.i11.i, 1
  store i64 %962, ptr %hdr.i10.i, align 4
  br label %bucle_arc_retain.exit12.i

bucle_arc_retain.exit12.i:                        ; preds = %do_retain.i9.i, %bucle_arc_retain.exit.i941
  %963 = icmp eq ptr %.unpack44.unpack47, null
  br i1 %963, label %bucle_arc_retain.exit16.i, label %do_retain.i13.i

do_retain.i13.i:                                  ; preds = %bucle_arc_retain.exit12.i
  %hdr.i14.i942 = getelementptr i8, ptr %.unpack44.unpack47, i64 -16
  %rc.i15.i943 = load i64, ptr %hdr.i14.i942, align 4
  %964 = add i64 %rc.i15.i943, 1
  store i64 %964, ptr %hdr.i14.i942, align 4
  br label %bucle_arc_retain.exit16.i

bucle_arc_retain.exit16.i:                        ; preds = %do_retain.i13.i, %bucle_arc_retain.exit12.i
  %965 = icmp eq ptr %.unpack45.unpack, null
  br i1 %965, label %bucle_arc_retain.exit20.i, label %do_retain.i17.i

do_retain.i17.i:                                  ; preds = %bucle_arc_retain.exit16.i
  %hdr.i18.i944 = getelementptr i8, ptr %.unpack45.unpack, i64 -16
  %rc.i19.i945 = load i64, ptr %hdr.i18.i944, align 4
  %966 = add i64 %rc.i19.i945, 1
  store i64 %966, ptr %hdr.i18.i944, align 4
  br label %bucle_arc_retain.exit20.i

bucle_arc_retain.exit20.i:                        ; preds = %do_retain.i17.i, %bucle_arc_retain.exit16.i
  %967 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %968 = getelementptr inbounds nuw i8, ptr %967, i64 16
  %969 = load ptr, ptr %968, align 8, !tbaa !16
  store i8 35, ptr %969, align 1
  %970 = load ptr, ptr %968, align 8, !tbaa !16
  %971 = getelementptr inbounds nuw i8, ptr %970, i64 1
  store i8 0, ptr %971, align 1, !tbaa !21
  store i64 1, ptr %967, align 8, !tbaa !22
  br i1 %959, label %.thread.i966, label %973

.thread.i966:                                     ; preds = %bucle_arc_retain.exit20.i
  %972 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit.i946

973:                                              ; preds = %bucle_arc_retain.exit20.i
  %974 = load i64, ptr %.unpack43, align 8, !tbaa !22
  %975 = add i64 %974, 1
  %976 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %975)
  %977 = getelementptr inbounds nuw i8, ptr %.unpack43, i64 16
  %978 = load ptr, ptr %977, align 8, !tbaa !16
  br label %pascal_string_concat.exit.i946

pascal_string_concat.exit.i946:                   ; preds = %973, %.thread.i966
  %979 = phi ptr [ %976, %973 ], [ %972, %.thread.i966 ]
  %980 = phi i64 [ %975, %973 ], [ 1, %.thread.i966 ]
  %981 = phi i64 [ %974, %973 ], [ 0, %.thread.i966 ]
  %982 = phi ptr [ %978, %973 ], [ @kPascalEmptyStringData, %.thread.i966 ]
  %983 = getelementptr inbounds nuw i8, ptr %979, i64 16
  %984 = load ptr, ptr %983, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %984, ptr align 1 %982, i64 %981, i1 false)
  %985 = load ptr, ptr %983, align 8, !tbaa !16
  %986 = load ptr, ptr %968, align 8, !tbaa !16
  %987 = getelementptr inbounds i8, ptr %985, i64 %981
  %988 = load i8, ptr %986, align 1
  store i8 %988, ptr %987, align 1
  %989 = load ptr, ptr %983, align 8, !tbaa !16
  %990 = getelementptr inbounds i8, ptr %989, i64 %980
  store i8 0, ptr %990, align 1, !tbaa !21
  store i64 %980, ptr %979, align 8, !tbaa !22
  %hdr.i22.i947 = getelementptr i8, ptr %979, i64 -16
  %rc.i23.i948 = load i64, ptr %hdr.i22.i947, align 8
  %991 = add i64 %rc.i23.i948, 1
  store i64 %991, ptr %hdr.i22.i947, align 8
  br i1 %959, label %bucle_arc_release.exit.i953, label %do_release.i.i949

do_release.i.i949:                                ; preds = %pascal_string_concat.exit.i946
  %hdr.i24.i950 = getelementptr i8, ptr %.unpack43, i64 -16
  %rc.i25.i951 = load i64, ptr %hdr.i24.i950, align 4
  %rc1.i.i952 = add i64 %rc.i25.i951, -1
  store i64 %rc1.i.i952, ptr %hdr.i24.i950, align 4
  %992 = icmp eq i64 %rc1.i.i952, 0
  br i1 %992, label %do_free.i.i954, label %bucle_arc_release.exit.i953

do_free.i.i954:                                   ; preds = %do_release.i.i949
  %tidp.i.i955 = getelementptr i8, ptr %.unpack43, i64 -8
  %tid.i.i956 = load i32, ptr %tidp.i.i955, align 4
  %993 = add i32 %tid.i.i956, -1
  %994 = icmp ult i32 %993, 63
  br i1 %994, label %lookup_desc.i.i958, label %skip_dtor.i.i957

lookup_desc.i.i958:                               ; preds = %do_free.i.i954
  %idx.i.i959 = zext nneg i32 %tid.i.i956 to i64
  %slot.i.i960 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i959
  %desc.i.i961 = load ptr, ptr %slot.i.i960, align 8
  %995 = icmp eq ptr %desc.i.i961, null
  br i1 %995, label %skip_dtor.i.i957, label %read_dtor.i.i962

read_dtor.i.i962:                                 ; preds = %lookup_desc.i.i958
  %dtorp.i.i963 = getelementptr inbounds nuw i8, ptr %desc.i.i961, i64 16
  %dtor.i.i964 = load ptr, ptr %dtorp.i.i963, align 8
  %996 = icmp eq ptr %dtor.i.i964, null
  br i1 %996, label %skip_dtor.i.i957, label %call_dtor.i.i965

call_dtor.i.i965:                                 ; preds = %read_dtor.i.i962
  tail call void %dtor.i.i964(ptr nonnull %.unpack43)
  br label %skip_dtor.i.i957

skip_dtor.i.i957:                                 ; preds = %call_dtor.i.i965, %read_dtor.i.i962, %lookup_desc.i.i958, %do_free.i.i954
  tail call void @bucle_pool_free(ptr %hdr.i24.i950)
  br label %bucle_arc_release.exit.i953

bucle_arc_release.exit.i953:                      ; preds = %skip_dtor.i.i957, %do_release.i.i949, %pascal_string_concat.exit.i946
  %rc.i28.i = load i64, ptr %hdr.i22.i947, align 4
  %rc1.i29.i = add i64 %rc.i28.i, -1
  store i64 %rc1.i29.i, ptr %hdr.i22.i947, align 4
  %997 = icmp eq i64 %rc1.i29.i, 0
  br i1 %997, label %do_free.i30.i, label %bucle_arc_release.exit42.i

do_free.i30.i:                                    ; preds = %bucle_arc_release.exit.i953
  %tidp.i31.i = getelementptr i8, ptr %979, i64 -8
  %tid.i32.i = load i32, ptr %tidp.i31.i, align 4
  %998 = add i32 %tid.i32.i, -1
  %999 = icmp ult i32 %998, 63
  br i1 %999, label %lookup_desc.i34.i, label %skip_dtor.i33.i

lookup_desc.i34.i:                                ; preds = %do_free.i30.i
  %idx.i35.i = zext nneg i32 %tid.i32.i to i64
  %slot.i36.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i35.i
  %desc.i37.i = load ptr, ptr %slot.i36.i, align 8
  %1000 = icmp eq ptr %desc.i37.i, null
  br i1 %1000, label %skip_dtor.i33.i, label %read_dtor.i38.i

read_dtor.i38.i:                                  ; preds = %lookup_desc.i34.i
  %dtorp.i39.i = getelementptr inbounds nuw i8, ptr %desc.i37.i, i64 16
  %dtor.i40.i = load ptr, ptr %dtorp.i39.i, align 8
  %1001 = icmp eq ptr %dtor.i40.i, null
  br i1 %1001, label %skip_dtor.i33.i, label %call_dtor.i41.i

call_dtor.i41.i:                                  ; preds = %read_dtor.i38.i
  tail call void %dtor.i40.i(ptr nonnull %979)
  br label %skip_dtor.i33.i

skip_dtor.i33.i:                                  ; preds = %call_dtor.i41.i, %read_dtor.i38.i, %lookup_desc.i34.i, %do_free.i30.i
  tail call void @bucle_pool_free(ptr %hdr.i22.i947)
  br label %bucle_arc_release.exit42.i

bucle_arc_release.exit42.i:                       ; preds = %skip_dtor.i33.i, %bucle_arc_release.exit.i953
  %hdr.i44.i = getelementptr i8, ptr %967, i64 -16
  %rc.i45.i = load i64, ptr %hdr.i44.i, align 4
  %rc1.i46.i = add i64 %rc.i45.i, -1
  store i64 %rc1.i46.i, ptr %hdr.i44.i, align 4
  %1002 = icmp eq i64 %rc1.i46.i, 0
  br i1 %1002, label %do_free.i47.i, label %bucle_arc_release.exit59.i

do_free.i47.i:                                    ; preds = %bucle_arc_release.exit42.i
  %tidp.i48.i = getelementptr i8, ptr %967, i64 -8
  %tid.i49.i = load i32, ptr %tidp.i48.i, align 4
  %1003 = add i32 %tid.i49.i, -1
  %1004 = icmp ult i32 %1003, 63
  br i1 %1004, label %lookup_desc.i51.i, label %skip_dtor.i50.i

lookup_desc.i51.i:                                ; preds = %do_free.i47.i
  %idx.i52.i = zext nneg i32 %tid.i49.i to i64
  %slot.i53.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52.i
  %desc.i54.i = load ptr, ptr %slot.i53.i, align 8
  %1005 = icmp eq ptr %desc.i54.i, null
  br i1 %1005, label %skip_dtor.i50.i, label %read_dtor.i55.i

read_dtor.i55.i:                                  ; preds = %lookup_desc.i51.i
  %dtorp.i56.i = getelementptr inbounds nuw i8, ptr %desc.i54.i, i64 16
  %dtor.i57.i = load ptr, ptr %dtorp.i56.i, align 8
  %1006 = icmp eq ptr %dtor.i57.i, null
  br i1 %1006, label %skip_dtor.i50.i, label %call_dtor.i58.i

call_dtor.i58.i:                                  ; preds = %read_dtor.i55.i
  tail call void %dtor.i57.i(ptr nonnull %967)
  br label %skip_dtor.i50.i

skip_dtor.i50.i:                                  ; preds = %call_dtor.i58.i, %read_dtor.i55.i, %lookup_desc.i51.i, %do_free.i47.i
  tail call void @bucle_pool_free(ptr %hdr.i44.i)
  br label %bucle_arc_release.exit59.i

bucle_arc_release.exit59.i:                       ; preds = %skip_dtor.i50.i, %bucle_arc_release.exit42.i
  %rc.i62.i = load i64, ptr %hdr.i22.i947, align 4
  %1007 = icmp eq i64 %rc.i62.i, 0
  br i1 %1007, label %do_free.i67.i, label %bucle_arc_release.exit79.i

do_free.i67.i:                                    ; preds = %bucle_arc_release.exit59.i
  %tidp.i68.i = getelementptr i8, ptr %979, i64 -8
  %tid.i69.i = load i32, ptr %tidp.i68.i, align 4
  %1008 = add i32 %tid.i69.i, -1
  %1009 = icmp ult i32 %1008, 63
  br i1 %1009, label %lookup_desc.i71.i, label %skip_dtor.i70.i

lookup_desc.i71.i:                                ; preds = %do_free.i67.i
  %idx.i72.i = zext nneg i32 %tid.i69.i to i64
  %slot.i73.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i72.i
  %desc.i74.i = load ptr, ptr %slot.i73.i, align 8
  %1010 = icmp eq ptr %desc.i74.i, null
  br i1 %1010, label %skip_dtor.i70.i, label %read_dtor.i75.i

read_dtor.i75.i:                                  ; preds = %lookup_desc.i71.i
  %dtorp.i76.i = getelementptr inbounds nuw i8, ptr %desc.i74.i, i64 16
  %dtor.i77.i = load ptr, ptr %dtorp.i76.i, align 8
  %1011 = icmp eq ptr %dtor.i77.i, null
  br i1 %1011, label %skip_dtor.i70.i, label %call_dtor.i78.i

call_dtor.i78.i:                                  ; preds = %read_dtor.i75.i
  tail call void %dtor.i77.i(ptr nonnull %979)
  br label %skip_dtor.i70.i

skip_dtor.i70.i:                                  ; preds = %call_dtor.i78.i, %read_dtor.i75.i, %lookup_desc.i71.i, %do_free.i67.i
  tail call void @bucle_pool_free(ptr %hdr.i22.i947)
  br label %bucle_arc_release.exit79.i

bucle_arc_release.exit79.i:                       ; preds = %skip_dtor.i70.i, %bucle_arc_release.exit59.i
  br i1 %961, label %bucle_arc_release.exit96.i, label %do_release.i80.i

do_release.i80.i:                                 ; preds = %bucle_arc_release.exit79.i
  %hdr.i81.i = getelementptr i8, ptr %.unpack44.unpack, i64 -16
  %rc.i82.i = load i64, ptr %hdr.i81.i, align 4
  %rc1.i83.i = add i64 %rc.i82.i, -1
  store i64 %rc1.i83.i, ptr %hdr.i81.i, align 4
  %1012 = icmp eq i64 %rc1.i83.i, 0
  br i1 %1012, label %do_free.i84.i, label %bucle_arc_release.exit96.i

do_free.i84.i:                                    ; preds = %do_release.i80.i
  %tidp.i85.i = getelementptr i8, ptr %.unpack44.unpack, i64 -8
  %tid.i86.i = load i32, ptr %tidp.i85.i, align 4
  %1013 = add i32 %tid.i86.i, -1
  %1014 = icmp ult i32 %1013, 63
  br i1 %1014, label %lookup_desc.i88.i, label %skip_dtor.i87.i

lookup_desc.i88.i:                                ; preds = %do_free.i84.i
  %idx.i89.i = zext nneg i32 %tid.i86.i to i64
  %slot.i90.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i89.i
  %desc.i91.i = load ptr, ptr %slot.i90.i, align 8
  %1015 = icmp eq ptr %desc.i91.i, null
  br i1 %1015, label %skip_dtor.i87.i, label %read_dtor.i92.i

read_dtor.i92.i:                                  ; preds = %lookup_desc.i88.i
  %dtorp.i93.i = getelementptr inbounds nuw i8, ptr %desc.i91.i, i64 16
  %dtor.i94.i = load ptr, ptr %dtorp.i93.i, align 8
  %1016 = icmp eq ptr %dtor.i94.i, null
  br i1 %1016, label %skip_dtor.i87.i, label %call_dtor.i95.i

call_dtor.i95.i:                                  ; preds = %read_dtor.i92.i
  tail call void %dtor.i94.i(ptr nonnull %.unpack44.unpack)
  br label %skip_dtor.i87.i

skip_dtor.i87.i:                                  ; preds = %call_dtor.i95.i, %read_dtor.i92.i, %lookup_desc.i88.i, %do_free.i84.i
  tail call void @bucle_pool_free(ptr %hdr.i81.i)
  br label %bucle_arc_release.exit96.i

bucle_arc_release.exit96.i:                       ; preds = %skip_dtor.i87.i, %do_release.i80.i, %bucle_arc_release.exit79.i
  br i1 %963, label %bucle_arc_release.exit113.i, label %do_release.i97.i

do_release.i97.i:                                 ; preds = %bucle_arc_release.exit96.i
  %hdr.i98.i = getelementptr i8, ptr %.unpack44.unpack47, i64 -16
  %rc.i99.i = load i64, ptr %hdr.i98.i, align 4
  %rc1.i100.i = add i64 %rc.i99.i, -1
  store i64 %rc1.i100.i, ptr %hdr.i98.i, align 4
  %1017 = icmp eq i64 %rc1.i100.i, 0
  br i1 %1017, label %do_free.i101.i, label %bucle_arc_release.exit113.i

do_free.i101.i:                                   ; preds = %do_release.i97.i
  %tidp.i102.i = getelementptr i8, ptr %.unpack44.unpack47, i64 -8
  %tid.i103.i = load i32, ptr %tidp.i102.i, align 4
  %1018 = add i32 %tid.i103.i, -1
  %1019 = icmp ult i32 %1018, 63
  br i1 %1019, label %lookup_desc.i105.i, label %skip_dtor.i104.i

lookup_desc.i105.i:                               ; preds = %do_free.i101.i
  %idx.i106.i = zext nneg i32 %tid.i103.i to i64
  %slot.i107.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i106.i
  %desc.i108.i = load ptr, ptr %slot.i107.i, align 8
  %1020 = icmp eq ptr %desc.i108.i, null
  br i1 %1020, label %skip_dtor.i104.i, label %read_dtor.i109.i

read_dtor.i109.i:                                 ; preds = %lookup_desc.i105.i
  %dtorp.i110.i = getelementptr inbounds nuw i8, ptr %desc.i108.i, i64 16
  %dtor.i111.i = load ptr, ptr %dtorp.i110.i, align 8
  %1021 = icmp eq ptr %dtor.i111.i, null
  br i1 %1021, label %skip_dtor.i104.i, label %call_dtor.i112.i

call_dtor.i112.i:                                 ; preds = %read_dtor.i109.i
  tail call void %dtor.i111.i(ptr nonnull %.unpack44.unpack47)
  br label %skip_dtor.i104.i

skip_dtor.i104.i:                                 ; preds = %call_dtor.i112.i, %read_dtor.i109.i, %lookup_desc.i105.i, %do_free.i101.i
  tail call void @bucle_pool_free(ptr %hdr.i98.i)
  br label %bucle_arc_release.exit113.i

bucle_arc_release.exit113.i:                      ; preds = %skip_dtor.i104.i, %do_release.i97.i, %bucle_arc_release.exit96.i
  br i1 %965, label %__bucle.src.6.tagged.exit, label %do_release.i114.i

do_release.i114.i:                                ; preds = %bucle_arc_release.exit113.i
  %hdr.i115.i = getelementptr i8, ptr %.unpack45.unpack, i64 -16
  %rc.i116.i = load i64, ptr %hdr.i115.i, align 4
  %rc1.i117.i = add i64 %rc.i116.i, -1
  store i64 %rc1.i117.i, ptr %hdr.i115.i, align 4
  %1022 = icmp eq i64 %rc1.i117.i, 0
  br i1 %1022, label %do_free.i118.i, label %__bucle.src.6.tagged.exit

do_free.i118.i:                                   ; preds = %do_release.i114.i
  %tidp.i119.i = getelementptr i8, ptr %.unpack45.unpack, i64 -8
  %tid.i120.i = load i32, ptr %tidp.i119.i, align 4
  %1023 = add i32 %tid.i120.i, -1
  %1024 = icmp ult i32 %1023, 63
  br i1 %1024, label %lookup_desc.i122.i, label %skip_dtor.i121.i

lookup_desc.i122.i:                               ; preds = %do_free.i118.i
  %idx.i123.i = zext nneg i32 %tid.i120.i to i64
  %slot.i124.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i123.i
  %desc.i125.i = load ptr, ptr %slot.i124.i, align 8
  %1025 = icmp eq ptr %desc.i125.i, null
  br i1 %1025, label %skip_dtor.i121.i, label %read_dtor.i126.i

read_dtor.i126.i:                                 ; preds = %lookup_desc.i122.i
  %dtorp.i127.i = getelementptr inbounds nuw i8, ptr %desc.i125.i, i64 16
  %dtor.i128.i = load ptr, ptr %dtorp.i127.i, align 8
  %1026 = icmp eq ptr %dtor.i128.i, null
  br i1 %1026, label %skip_dtor.i121.i, label %call_dtor.i129.i

call_dtor.i129.i:                                 ; preds = %read_dtor.i126.i
  tail call void %dtor.i128.i(ptr nonnull %.unpack45.unpack)
  br label %skip_dtor.i121.i

skip_dtor.i121.i:                                 ; preds = %call_dtor.i129.i, %read_dtor.i126.i, %lookup_desc.i122.i, %do_free.i118.i
  tail call void @bucle_pool_free(ptr %hdr.i115.i)
  br label %__bucle.src.6.tagged.exit

__bucle.src.6.tagged.exit:                        ; preds = %bucle_arc_release.exit113.i, %do_release.i114.i, %skip_dtor.i121.i
  %1027 = load ptr, ptr %983, align 8, !tbaa !16
  %1028 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1027) #23
  %putchar.i = tail call i32 @putchar(i32 10)
  %rc.i969 = load i64, ptr %hdr.i22.i947, align 8
  %rc1.i970 = add i64 %rc.i969, -1
  store i64 %rc1.i970, ptr %hdr.i22.i947, align 8
  %1029 = icmp eq i64 %rc1.i970, 0
  br i1 %1029, label %do_free.i971, label %bucle_arc_release.exit983

do_free.i971:                                     ; preds = %__bucle.src.6.tagged.exit
  %tidp.i972 = getelementptr i8, ptr %979, i64 -8
  %tid.i973 = load i32, ptr %tidp.i972, align 4
  %1030 = add i32 %tid.i973, -1
  %1031 = icmp ult i32 %1030, 63
  br i1 %1031, label %lookup_desc.i975, label %skip_dtor.i974

lookup_desc.i975:                                 ; preds = %do_free.i971
  %idx.i976 = zext nneg i32 %tid.i973 to i64
  %slot.i977 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i976
  %desc.i978 = load ptr, ptr %slot.i977, align 8
  %1032 = icmp eq ptr %desc.i978, null
  br i1 %1032, label %skip_dtor.i974, label %read_dtor.i979

read_dtor.i979:                                   ; preds = %lookup_desc.i975
  %dtorp.i980 = getelementptr inbounds nuw i8, ptr %desc.i978, i64 16
  %dtor.i981 = load ptr, ptr %dtorp.i980, align 8
  %1033 = icmp eq ptr %dtor.i981, null
  br i1 %1033, label %skip_dtor.i974, label %call_dtor.i982

call_dtor.i982:                                   ; preds = %read_dtor.i979
  tail call void %dtor.i981(ptr nonnull %979)
  br label %skip_dtor.i974

skip_dtor.i974:                                   ; preds = %call_dtor.i982, %read_dtor.i979, %lookup_desc.i975, %do_free.i971
  tail call void @bucle_pool_free(ptr %hdr.i22.i947)
  br label %bucle_arc_release.exit983

bucle_arc_release.exit983:                        ; preds = %__bucle.src.6.tagged.exit, %skip_dtor.i974
  %hdr.i985 = getelementptr i8, ptr %952, i64 -16
  %rc.i986 = load i64, ptr %hdr.i985, align 4
  %rc1.i987 = add i64 %rc.i986, -1
  store i64 %rc1.i987, ptr %hdr.i985, align 4
  %1034 = icmp eq i64 %rc1.i987, 0
  br i1 %1034, label %do_free.i988, label %bucle_arc_release.exit1000

do_free.i988:                                     ; preds = %bucle_arc_release.exit983
  %tidp.i989 = getelementptr i8, ptr %952, i64 -8
  %tid.i990 = load i32, ptr %tidp.i989, align 4
  %1035 = add i32 %tid.i990, -1
  %1036 = icmp ult i32 %1035, 63
  br i1 %1036, label %lookup_desc.i992, label %skip_dtor.i991

lookup_desc.i992:                                 ; preds = %do_free.i988
  %idx.i993 = zext nneg i32 %tid.i990 to i64
  %slot.i994 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i993
  %desc.i995 = load ptr, ptr %slot.i994, align 8
  %1037 = icmp eq ptr %desc.i995, null
  br i1 %1037, label %skip_dtor.i991, label %read_dtor.i996

read_dtor.i996:                                   ; preds = %lookup_desc.i992
  %dtorp.i997 = getelementptr inbounds nuw i8, ptr %desc.i995, i64 16
  %dtor.i998 = load ptr, ptr %dtorp.i997, align 8
  %1038 = icmp eq ptr %dtor.i998, null
  br i1 %1038, label %skip_dtor.i991, label %call_dtor.i999

call_dtor.i999:                                   ; preds = %read_dtor.i996
  tail call void %dtor.i998(ptr nonnull %952)
  br label %skip_dtor.i991

skip_dtor.i991:                                   ; preds = %call_dtor.i999, %read_dtor.i996, %lookup_desc.i992, %do_free.i988
  tail call void @bucle_pool_free(ptr %hdr.i985)
  br label %bucle_arc_release.exit1000

bucle_arc_release.exit1000:                       ; preds = %bucle_arc_release.exit983, %skip_dtor.i991
  %.unpack50 = load ptr, ptr @__bucle.src.1.q, align 16
  %.unpack51.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 8), align 8
  %.unpack51.unpack54 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 16), align 16
  %.unpack52.unpack = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 24), align 8
  %1039 = icmp eq ptr %.unpack50, null
  br i1 %1039, label %bucle_arc_retain.exit.i1007, label %do_retain.i.i1004

do_retain.i.i1004:                                ; preds = %bucle_arc_release.exit1000
  %hdr.i.i1005 = getelementptr i8, ptr %.unpack50, i64 -16
  %rc.i.i1006 = load i64, ptr %hdr.i.i1005, align 4
  %1040 = add i64 %rc.i.i1006, 1
  store i64 %1040, ptr %hdr.i.i1005, align 4
  br label %bucle_arc_retain.exit.i1007

bucle_arc_retain.exit.i1007:                      ; preds = %do_retain.i.i1004, %bucle_arc_release.exit1000
  %1041 = icmp eq ptr %.unpack51.unpack, null
  br i1 %1041, label %bucle_arc_retain.exit9.i1011, label %do_retain.i6.i1008

do_retain.i6.i1008:                               ; preds = %bucle_arc_retain.exit.i1007
  %hdr.i7.i1009 = getelementptr i8, ptr %.unpack51.unpack, i64 -16
  %rc.i8.i1010 = load i64, ptr %hdr.i7.i1009, align 4
  %1042 = add i64 %rc.i8.i1010, 1
  store i64 %1042, ptr %hdr.i7.i1009, align 4
  br label %bucle_arc_retain.exit9.i1011

bucle_arc_retain.exit9.i1011:                     ; preds = %do_retain.i6.i1008, %bucle_arc_retain.exit.i1007
  %1043 = icmp eq ptr %.unpack51.unpack54, null
  br i1 %1043, label %bucle_arc_retain.exit13.i1015, label %do_retain.i10.i1012

do_retain.i10.i1012:                              ; preds = %bucle_arc_retain.exit9.i1011
  %hdr.i11.i1013 = getelementptr i8, ptr %.unpack51.unpack54, i64 -16
  %rc.i12.i1014 = load i64, ptr %hdr.i11.i1013, align 4
  %1044 = add i64 %rc.i12.i1014, 1
  store i64 %1044, ptr %hdr.i11.i1013, align 4
  br label %bucle_arc_retain.exit13.i1015

bucle_arc_retain.exit13.i1015:                    ; preds = %do_retain.i10.i1012, %bucle_arc_retain.exit9.i1011
  %1045 = icmp eq ptr %.unpack52.unpack, null
  br i1 %1045, label %bucle_arc_retain.exit17.i1019, label %do_retain.i14.i1016

do_retain.i14.i1016:                              ; preds = %bucle_arc_retain.exit13.i1015
  %hdr.i15.i1017 = getelementptr i8, ptr %.unpack52.unpack, i64 -16
  %rc.i16.i1018 = load i64, ptr %hdr.i15.i1017, align 4
  %1046 = add i64 %rc.i16.i1018, 1
  store i64 %1046, ptr %hdr.i15.i1017, align 4
  br label %bucle_arc_retain.exit17.i1019

bucle_arc_retain.exit17.i1019:                    ; preds = %do_retain.i14.i1016, %bucle_arc_retain.exit13.i1015
  %1047 = load ptr, ptr @__bucle.src.1.q, align 16
  %1048 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1049 = getelementptr inbounds nuw i8, ptr %1048, i64 16
  %1050 = load ptr, ptr %1049, align 8, !tbaa !16
  store i8 126, ptr %1050, align 1
  %1051 = load ptr, ptr %1049, align 8, !tbaa !16
  %1052 = getelementptr inbounds nuw i8, ptr %1051, i64 1
  store i8 0, ptr %1052, align 1, !tbaa !21
  store i64 1, ptr %1048, align 8, !tbaa !22
  %1053 = icmp eq ptr %1047, null
  br i1 %1053, label %.thread.i1154, label %1055

.thread.i1154:                                    ; preds = %bucle_arc_retain.exit17.i1019
  %1054 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  br label %pascal_string_concat.exit.i1020

1055:                                             ; preds = %bucle_arc_retain.exit17.i1019
  %1056 = load i64, ptr %1047, align 8, !tbaa !22
  %1057 = add i64 %1056, 1
  %1058 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1057)
  %1059 = getelementptr inbounds nuw i8, ptr %1047, i64 16
  %1060 = load ptr, ptr %1059, align 8, !tbaa !16
  br label %pascal_string_concat.exit.i1020

pascal_string_concat.exit.i1020:                  ; preds = %1055, %.thread.i1154
  %1061 = phi ptr [ %1058, %1055 ], [ %1054, %.thread.i1154 ]
  %1062 = phi i64 [ %1057, %1055 ], [ 1, %.thread.i1154 ]
  %1063 = phi i64 [ %1056, %1055 ], [ 0, %.thread.i1154 ]
  %1064 = phi ptr [ %1060, %1055 ], [ @kPascalEmptyStringData, %.thread.i1154 ]
  %1065 = getelementptr inbounds nuw i8, ptr %1061, i64 16
  %1066 = load ptr, ptr %1065, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %1066, ptr align 1 %1064, i64 %1063, i1 false)
  %1067 = load ptr, ptr %1065, align 8, !tbaa !16
  %1068 = load ptr, ptr %1049, align 8, !tbaa !16
  %1069 = getelementptr inbounds i8, ptr %1067, i64 %1063
  %1070 = load i8, ptr %1068, align 1
  store i8 %1070, ptr %1069, align 1
  %1071 = load ptr, ptr %1065, align 8, !tbaa !16
  %1072 = getelementptr inbounds i8, ptr %1071, i64 %1062
  store i8 0, ptr %1072, align 1, !tbaa !21
  store i64 %1062, ptr %1061, align 8, !tbaa !22
  %hdr.i19.i1021 = getelementptr i8, ptr %1061, i64 -16
  %rc.i20.i1022 = load i64, ptr %hdr.i19.i1021, align 8
  %1073 = add i64 %rc.i20.i1022, 1
  store i64 %1073, ptr %hdr.i19.i1021, align 8
  %1074 = load ptr, ptr @__bucle.src.1.q, align 16
  %1075 = icmp eq ptr %1074, null
  br i1 %1075, label %bucle_arc_release.exit.i1027, label %do_release.i.i1023

do_release.i.i1023:                               ; preds = %pascal_string_concat.exit.i1020
  %hdr.i21.i1024 = getelementptr i8, ptr %1074, i64 -16
  %rc.i22.i1025 = load i64, ptr %hdr.i21.i1024, align 4
  %rc1.i.i1026 = add i64 %rc.i22.i1025, -1
  store i64 %rc1.i.i1026, ptr %hdr.i21.i1024, align 4
  %1076 = icmp eq i64 %rc1.i.i1026, 0
  br i1 %1076, label %do_free.i.i1142, label %bucle_arc_release.exit.i1027

do_free.i.i1142:                                  ; preds = %do_release.i.i1023
  %tidp.i.i1143 = getelementptr i8, ptr %1074, i64 -8
  %tid.i.i1144 = load i32, ptr %tidp.i.i1143, align 4
  %1077 = add i32 %tid.i.i1144, -1
  %1078 = icmp ult i32 %1077, 63
  br i1 %1078, label %lookup_desc.i.i1146, label %skip_dtor.i.i1145

lookup_desc.i.i1146:                              ; preds = %do_free.i.i1142
  %idx.i.i1147 = zext nneg i32 %tid.i.i1144 to i64
  %slot.i.i1148 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i1147
  %desc.i.i1149 = load ptr, ptr %slot.i.i1148, align 8
  %1079 = icmp eq ptr %desc.i.i1149, null
  br i1 %1079, label %skip_dtor.i.i1145, label %read_dtor.i.i1150

read_dtor.i.i1150:                                ; preds = %lookup_desc.i.i1146
  %dtorp.i.i1151 = getelementptr inbounds nuw i8, ptr %desc.i.i1149, i64 16
  %dtor.i.i1152 = load ptr, ptr %dtorp.i.i1151, align 8
  %1080 = icmp eq ptr %dtor.i.i1152, null
  br i1 %1080, label %skip_dtor.i.i1145, label %call_dtor.i.i1153

call_dtor.i.i1153:                                ; preds = %read_dtor.i.i1150
  tail call void %dtor.i.i1152(ptr nonnull %1074)
  br label %skip_dtor.i.i1145

skip_dtor.i.i1145:                                ; preds = %call_dtor.i.i1153, %read_dtor.i.i1150, %lookup_desc.i.i1146, %do_free.i.i1142
  tail call void @bucle_pool_free(ptr %hdr.i21.i1024)
  br label %bucle_arc_release.exit.i1027

bucle_arc_release.exit.i1027:                     ; preds = %skip_dtor.i.i1145, %do_release.i.i1023, %pascal_string_concat.exit.i1020
  store ptr %1061, ptr @__bucle.src.1.q, align 16
  %rc.i25.i1028 = load i64, ptr %hdr.i19.i1021, align 4
  %rc1.i26.i1029 = add i64 %rc.i25.i1028, -1
  store i64 %rc1.i26.i1029, ptr %hdr.i19.i1021, align 4
  %1081 = icmp eq i64 %rc1.i26.i1029, 0
  br i1 %1081, label %do_free.i27.i1130, label %bucle_arc_release.exit39.i1030

do_free.i27.i1130:                                ; preds = %bucle_arc_release.exit.i1027
  %tidp.i28.i1131 = getelementptr i8, ptr %1061, i64 -8
  %tid.i29.i1132 = load i32, ptr %tidp.i28.i1131, align 4
  %1082 = add i32 %tid.i29.i1132, -1
  %1083 = icmp ult i32 %1082, 63
  br i1 %1083, label %lookup_desc.i31.i1134, label %skip_dtor.i30.i1133

lookup_desc.i31.i1134:                            ; preds = %do_free.i27.i1130
  %idx.i32.i1135 = zext nneg i32 %tid.i29.i1132 to i64
  %slot.i33.i1136 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i32.i1135
  %desc.i34.i1137 = load ptr, ptr %slot.i33.i1136, align 8
  %1084 = icmp eq ptr %desc.i34.i1137, null
  br i1 %1084, label %skip_dtor.i30.i1133, label %read_dtor.i35.i1138

read_dtor.i35.i1138:                              ; preds = %lookup_desc.i31.i1134
  %dtorp.i36.i1139 = getelementptr inbounds nuw i8, ptr %desc.i34.i1137, i64 16
  %dtor.i37.i1140 = load ptr, ptr %dtorp.i36.i1139, align 8
  %1085 = icmp eq ptr %dtor.i37.i1140, null
  br i1 %1085, label %skip_dtor.i30.i1133, label %call_dtor.i38.i1141

call_dtor.i38.i1141:                              ; preds = %read_dtor.i35.i1138
  tail call void %dtor.i37.i1140(ptr nonnull %1061)
  br label %skip_dtor.i30.i1133

skip_dtor.i30.i1133:                              ; preds = %call_dtor.i38.i1141, %read_dtor.i35.i1138, %lookup_desc.i31.i1134, %do_free.i27.i1130
  tail call void @bucle_pool_free(ptr %hdr.i19.i1021)
  br label %bucle_arc_release.exit39.i1030

bucle_arc_release.exit39.i1030:                   ; preds = %skip_dtor.i30.i1133, %bucle_arc_release.exit.i1027
  %hdr.i41.i = getelementptr i8, ptr %1048, i64 -16
  %rc.i42.i = load i64, ptr %hdr.i41.i, align 4
  %rc1.i43.i = add i64 %rc.i42.i, -1
  store i64 %rc1.i43.i, ptr %hdr.i41.i, align 4
  %1086 = icmp eq i64 %rc1.i43.i, 0
  br i1 %1086, label %do_free.i44.i, label %bucle_arc_release.exit56.i

do_free.i44.i:                                    ; preds = %bucle_arc_release.exit39.i1030
  %tidp.i45.i = getelementptr i8, ptr %1048, i64 -8
  %tid.i46.i = load i32, ptr %tidp.i45.i, align 4
  %1087 = add i32 %tid.i46.i, -1
  %1088 = icmp ult i32 %1087, 63
  br i1 %1088, label %lookup_desc.i48.i, label %skip_dtor.i47.i

lookup_desc.i48.i:                                ; preds = %do_free.i44.i
  %idx.i49.i = zext nneg i32 %tid.i46.i to i64
  %slot.i50.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i49.i
  %desc.i51.i = load ptr, ptr %slot.i50.i, align 8
  %1089 = icmp eq ptr %desc.i51.i, null
  br i1 %1089, label %skip_dtor.i47.i, label %read_dtor.i52.i

read_dtor.i52.i:                                  ; preds = %lookup_desc.i48.i
  %dtorp.i53.i = getelementptr inbounds nuw i8, ptr %desc.i51.i, i64 16
  %dtor.i54.i = load ptr, ptr %dtorp.i53.i, align 8
  %1090 = icmp eq ptr %dtor.i54.i, null
  br i1 %1090, label %skip_dtor.i47.i, label %call_dtor.i55.i

call_dtor.i55.i:                                  ; preds = %read_dtor.i52.i
  tail call void %dtor.i54.i(ptr nonnull %1048)
  br label %skip_dtor.i47.i

skip_dtor.i47.i:                                  ; preds = %call_dtor.i55.i, %read_dtor.i52.i, %lookup_desc.i48.i, %do_free.i44.i
  tail call void @bucle_pool_free(ptr %hdr.i41.i)
  br label %bucle_arc_release.exit56.i

bucle_arc_release.exit56.i:                       ; preds = %skip_dtor.i47.i, %bucle_arc_release.exit39.i1030
  %1091 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 10)
  %1092 = getelementptr inbounds nuw i8, ptr %1091, i64 16
  %1093 = load ptr, ptr %1092, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(10) %1093, ptr noundef nonnull align 1 dereferenceable(10) @.str.lit.433, i64 10, i1 false)
  %1094 = load ptr, ptr %1092, align 8, !tbaa !16
  %1095 = getelementptr inbounds nuw i8, ptr %1094, i64 10
  store i8 0, ptr %1095, align 1, !tbaa !21
  store i64 10, ptr %1091, align 8, !tbaa !22
  %1096 = load ptr, ptr %1092, align 8, !tbaa !16
  %1097 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1096) #23
  br i1 %1039, label %write_cstr.exit.i1031, label %1098

1098:                                             ; preds = %bucle_arc_release.exit56.i
  %1099 = getelementptr inbounds nuw i8, ptr %.unpack50, i64 16
  %1100 = load ptr, ptr %1099, align 8, !tbaa !16
  br label %write_cstr.exit.i1031

write_cstr.exit.i1031:                            ; preds = %1098, %bucle_arc_release.exit56.i
  %1101 = phi ptr [ %1100, %1098 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit56.i ]
  %1102 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1101) #23
  %1103 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1104 = getelementptr inbounds nuw i8, ptr %1103, i64 16
  %1105 = load ptr, ptr %1104, align 8, !tbaa !16
  store i8 32, ptr %1105, align 1
  %1106 = load ptr, ptr %1104, align 8, !tbaa !16
  %1107 = getelementptr inbounds nuw i8, ptr %1106, i64 1
  store i8 0, ptr %1107, align 1, !tbaa !21
  store i64 1, ptr %1103, align 8, !tbaa !22
  %1108 = load ptr, ptr %1104, align 8, !tbaa !16
  %1109 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1108) #23
  %1110 = load ptr, ptr @__bucle.src.1.q, align 16
  %1111 = icmp eq ptr %1110, null
  br i1 %1111, label %write_cstr.exit57.i, label %1112

1112:                                             ; preds = %write_cstr.exit.i1031
  %1113 = getelementptr inbounds nuw i8, ptr %1110, i64 16
  %1114 = load ptr, ptr %1113, align 8, !tbaa !16
  br label %write_cstr.exit57.i

write_cstr.exit57.i:                              ; preds = %1112, %write_cstr.exit.i1031
  %1115 = phi ptr [ %1114, %1112 ], [ @kPascalEmptyStringData, %write_cstr.exit.i1031 ]
  %1116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1115) #23
  %putchar.i.i1032 = tail call i32 @putchar(i32 10)
  %hdr.i59.i1033 = getelementptr i8, ptr %1103, i64 -16
  %rc.i60.i1034 = load i64, ptr %hdr.i59.i1033, align 4
  %rc1.i61.i1035 = add i64 %rc.i60.i1034, -1
  store i64 %rc1.i61.i1035, ptr %hdr.i59.i1033, align 4
  %1117 = icmp eq i64 %rc1.i61.i1035, 0
  br i1 %1117, label %do_free.i62.i1118, label %bucle_arc_release.exit74.i1036

do_free.i62.i1118:                                ; preds = %write_cstr.exit57.i
  %tidp.i63.i1119 = getelementptr i8, ptr %1103, i64 -8
  %tid.i64.i1120 = load i32, ptr %tidp.i63.i1119, align 4
  %1118 = add i32 %tid.i64.i1120, -1
  %1119 = icmp ult i32 %1118, 63
  br i1 %1119, label %lookup_desc.i66.i1122, label %skip_dtor.i65.i1121

lookup_desc.i66.i1122:                            ; preds = %do_free.i62.i1118
  %idx.i67.i1123 = zext nneg i32 %tid.i64.i1120 to i64
  %slot.i68.i1124 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i67.i1123
  %desc.i69.i1125 = load ptr, ptr %slot.i68.i1124, align 8
  %1120 = icmp eq ptr %desc.i69.i1125, null
  br i1 %1120, label %skip_dtor.i65.i1121, label %read_dtor.i70.i1126

read_dtor.i70.i1126:                              ; preds = %lookup_desc.i66.i1122
  %dtorp.i71.i1127 = getelementptr inbounds nuw i8, ptr %desc.i69.i1125, i64 16
  %dtor.i72.i1128 = load ptr, ptr %dtorp.i71.i1127, align 8
  %1121 = icmp eq ptr %dtor.i72.i1128, null
  br i1 %1121, label %skip_dtor.i65.i1121, label %call_dtor.i73.i1129

call_dtor.i73.i1129:                              ; preds = %read_dtor.i70.i1126
  tail call void %dtor.i72.i1128(ptr nonnull %1103)
  br label %skip_dtor.i65.i1121

skip_dtor.i65.i1121:                              ; preds = %call_dtor.i73.i1129, %read_dtor.i70.i1126, %lookup_desc.i66.i1122, %do_free.i62.i1118
  tail call void @bucle_pool_free(ptr %hdr.i59.i1033)
  br label %bucle_arc_release.exit74.i1036

bucle_arc_release.exit74.i1036:                   ; preds = %skip_dtor.i65.i1121, %write_cstr.exit57.i
  %hdr.i76.i1037 = getelementptr i8, ptr %1091, i64 -16
  %rc.i77.i1038 = load i64, ptr %hdr.i76.i1037, align 4
  %rc1.i78.i1039 = add i64 %rc.i77.i1038, -1
  store i64 %rc1.i78.i1039, ptr %hdr.i76.i1037, align 4
  %1122 = icmp eq i64 %rc1.i78.i1039, 0
  br i1 %1122, label %do_free.i79.i1106, label %bucle_arc_release.exit91.i1040

do_free.i79.i1106:                                ; preds = %bucle_arc_release.exit74.i1036
  %tidp.i80.i1107 = getelementptr i8, ptr %1091, i64 -8
  %tid.i81.i1108 = load i32, ptr %tidp.i80.i1107, align 4
  %1123 = add i32 %tid.i81.i1108, -1
  %1124 = icmp ult i32 %1123, 63
  br i1 %1124, label %lookup_desc.i83.i1110, label %skip_dtor.i82.i1109

lookup_desc.i83.i1110:                            ; preds = %do_free.i79.i1106
  %idx.i84.i1111 = zext nneg i32 %tid.i81.i1108 to i64
  %slot.i85.i1112 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i84.i1111
  %desc.i86.i1113 = load ptr, ptr %slot.i85.i1112, align 8
  %1125 = icmp eq ptr %desc.i86.i1113, null
  br i1 %1125, label %skip_dtor.i82.i1109, label %read_dtor.i87.i1114

read_dtor.i87.i1114:                              ; preds = %lookup_desc.i83.i1110
  %dtorp.i88.i1115 = getelementptr inbounds nuw i8, ptr %desc.i86.i1113, i64 16
  %dtor.i89.i1116 = load ptr, ptr %dtorp.i88.i1115, align 8
  %1126 = icmp eq ptr %dtor.i89.i1116, null
  br i1 %1126, label %skip_dtor.i82.i1109, label %call_dtor.i90.i1117

call_dtor.i90.i1117:                              ; preds = %read_dtor.i87.i1114
  tail call void %dtor.i89.i1116(ptr nonnull %1091)
  br label %skip_dtor.i82.i1109

skip_dtor.i82.i1109:                              ; preds = %call_dtor.i90.i1117, %read_dtor.i87.i1114, %lookup_desc.i83.i1110, %do_free.i79.i1106
  tail call void @bucle_pool_free(ptr %hdr.i76.i1037)
  br label %bucle_arc_release.exit91.i1040

bucle_arc_release.exit91.i1040:                   ; preds = %skip_dtor.i82.i1109, %bucle_arc_release.exit74.i1036
  br i1 %1039, label %bucle_arc_release.exit108.i1045, label %do_release.i92.i1041

do_release.i92.i1041:                             ; preds = %bucle_arc_release.exit91.i1040
  %hdr.i93.i1042 = getelementptr i8, ptr %.unpack50, i64 -16
  %rc.i94.i1043 = load i64, ptr %hdr.i93.i1042, align 4
  %rc1.i95.i1044 = add i64 %rc.i94.i1043, -1
  store i64 %rc1.i95.i1044, ptr %hdr.i93.i1042, align 4
  %1127 = icmp eq i64 %rc1.i95.i1044, 0
  br i1 %1127, label %do_free.i96.i1094, label %bucle_arc_release.exit108.i1045

do_free.i96.i1094:                                ; preds = %do_release.i92.i1041
  %tidp.i97.i1095 = getelementptr i8, ptr %.unpack50, i64 -8
  %tid.i98.i1096 = load i32, ptr %tidp.i97.i1095, align 4
  %1128 = add i32 %tid.i98.i1096, -1
  %1129 = icmp ult i32 %1128, 63
  br i1 %1129, label %lookup_desc.i100.i1098, label %skip_dtor.i99.i1097

lookup_desc.i100.i1098:                           ; preds = %do_free.i96.i1094
  %idx.i101.i1099 = zext nneg i32 %tid.i98.i1096 to i64
  %slot.i102.i1100 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i101.i1099
  %desc.i103.i1101 = load ptr, ptr %slot.i102.i1100, align 8
  %1130 = icmp eq ptr %desc.i103.i1101, null
  br i1 %1130, label %skip_dtor.i99.i1097, label %read_dtor.i104.i1102

read_dtor.i104.i1102:                             ; preds = %lookup_desc.i100.i1098
  %dtorp.i105.i1103 = getelementptr inbounds nuw i8, ptr %desc.i103.i1101, i64 16
  %dtor.i106.i1104 = load ptr, ptr %dtorp.i105.i1103, align 8
  %1131 = icmp eq ptr %dtor.i106.i1104, null
  br i1 %1131, label %skip_dtor.i99.i1097, label %call_dtor.i107.i1105

call_dtor.i107.i1105:                             ; preds = %read_dtor.i104.i1102
  tail call void %dtor.i106.i1104(ptr nonnull %.unpack50)
  br label %skip_dtor.i99.i1097

skip_dtor.i99.i1097:                              ; preds = %call_dtor.i107.i1105, %read_dtor.i104.i1102, %lookup_desc.i100.i1098, %do_free.i96.i1094
  tail call void @bucle_pool_free(ptr %hdr.i93.i1042)
  br label %bucle_arc_release.exit108.i1045

bucle_arc_release.exit108.i1045:                  ; preds = %skip_dtor.i99.i1097, %do_release.i92.i1041, %bucle_arc_release.exit91.i1040
  br i1 %1041, label %bucle_arc_release.exit125.i1050, label %do_release.i109.i1046

do_release.i109.i1046:                            ; preds = %bucle_arc_release.exit108.i1045
  %hdr.i110.i1047 = getelementptr i8, ptr %.unpack51.unpack, i64 -16
  %rc.i111.i1048 = load i64, ptr %hdr.i110.i1047, align 4
  %rc1.i112.i1049 = add i64 %rc.i111.i1048, -1
  store i64 %rc1.i112.i1049, ptr %hdr.i110.i1047, align 4
  %1132 = icmp eq i64 %rc1.i112.i1049, 0
  br i1 %1132, label %do_free.i113.i1082, label %bucle_arc_release.exit125.i1050

do_free.i113.i1082:                               ; preds = %do_release.i109.i1046
  %tidp.i114.i1083 = getelementptr i8, ptr %.unpack51.unpack, i64 -8
  %tid.i115.i1084 = load i32, ptr %tidp.i114.i1083, align 4
  %1133 = add i32 %tid.i115.i1084, -1
  %1134 = icmp ult i32 %1133, 63
  br i1 %1134, label %lookup_desc.i117.i1086, label %skip_dtor.i116.i1085

lookup_desc.i117.i1086:                           ; preds = %do_free.i113.i1082
  %idx.i118.i1087 = zext nneg i32 %tid.i115.i1084 to i64
  %slot.i119.i1088 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i118.i1087
  %desc.i120.i1089 = load ptr, ptr %slot.i119.i1088, align 8
  %1135 = icmp eq ptr %desc.i120.i1089, null
  br i1 %1135, label %skip_dtor.i116.i1085, label %read_dtor.i121.i1090

read_dtor.i121.i1090:                             ; preds = %lookup_desc.i117.i1086
  %dtorp.i122.i1091 = getelementptr inbounds nuw i8, ptr %desc.i120.i1089, i64 16
  %dtor.i123.i1092 = load ptr, ptr %dtorp.i122.i1091, align 8
  %1136 = icmp eq ptr %dtor.i123.i1092, null
  br i1 %1136, label %skip_dtor.i116.i1085, label %call_dtor.i124.i1093

call_dtor.i124.i1093:                             ; preds = %read_dtor.i121.i1090
  tail call void %dtor.i123.i1092(ptr nonnull %.unpack51.unpack)
  br label %skip_dtor.i116.i1085

skip_dtor.i116.i1085:                             ; preds = %call_dtor.i124.i1093, %read_dtor.i121.i1090, %lookup_desc.i117.i1086, %do_free.i113.i1082
  tail call void @bucle_pool_free(ptr %hdr.i110.i1047)
  br label %bucle_arc_release.exit125.i1050

bucle_arc_release.exit125.i1050:                  ; preds = %skip_dtor.i116.i1085, %do_release.i109.i1046, %bucle_arc_release.exit108.i1045
  br i1 %1043, label %bucle_arc_release.exit142.i1055, label %do_release.i126.i1051

do_release.i126.i1051:                            ; preds = %bucle_arc_release.exit125.i1050
  %hdr.i127.i1052 = getelementptr i8, ptr %.unpack51.unpack54, i64 -16
  %rc.i128.i1053 = load i64, ptr %hdr.i127.i1052, align 4
  %rc1.i129.i1054 = add i64 %rc.i128.i1053, -1
  store i64 %rc1.i129.i1054, ptr %hdr.i127.i1052, align 4
  %1137 = icmp eq i64 %rc1.i129.i1054, 0
  br i1 %1137, label %do_free.i130.i1070, label %bucle_arc_release.exit142.i1055

do_free.i130.i1070:                               ; preds = %do_release.i126.i1051
  %tidp.i131.i1071 = getelementptr i8, ptr %.unpack51.unpack54, i64 -8
  %tid.i132.i1072 = load i32, ptr %tidp.i131.i1071, align 4
  %1138 = add i32 %tid.i132.i1072, -1
  %1139 = icmp ult i32 %1138, 63
  br i1 %1139, label %lookup_desc.i134.i1074, label %skip_dtor.i133.i1073

lookup_desc.i134.i1074:                           ; preds = %do_free.i130.i1070
  %idx.i135.i1075 = zext nneg i32 %tid.i132.i1072 to i64
  %slot.i136.i1076 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i135.i1075
  %desc.i137.i1077 = load ptr, ptr %slot.i136.i1076, align 8
  %1140 = icmp eq ptr %desc.i137.i1077, null
  br i1 %1140, label %skip_dtor.i133.i1073, label %read_dtor.i138.i1078

read_dtor.i138.i1078:                             ; preds = %lookup_desc.i134.i1074
  %dtorp.i139.i1079 = getelementptr inbounds nuw i8, ptr %desc.i137.i1077, i64 16
  %dtor.i140.i1080 = load ptr, ptr %dtorp.i139.i1079, align 8
  %1141 = icmp eq ptr %dtor.i140.i1080, null
  br i1 %1141, label %skip_dtor.i133.i1073, label %call_dtor.i141.i1081

call_dtor.i141.i1081:                             ; preds = %read_dtor.i138.i1078
  tail call void %dtor.i140.i1080(ptr nonnull %.unpack51.unpack54)
  br label %skip_dtor.i133.i1073

skip_dtor.i133.i1073:                             ; preds = %call_dtor.i141.i1081, %read_dtor.i138.i1078, %lookup_desc.i134.i1074, %do_free.i130.i1070
  tail call void @bucle_pool_free(ptr %hdr.i127.i1052)
  br label %bucle_arc_release.exit142.i1055

bucle_arc_release.exit142.i1055:                  ; preds = %skip_dtor.i133.i1073, %do_release.i126.i1051, %bucle_arc_release.exit125.i1050
  br i1 %1045, label %__bucle.src.14.constrewritten.exit, label %do_release.i143.i

do_release.i143.i:                                ; preds = %bucle_arc_release.exit142.i1055
  %hdr.i144.i = getelementptr i8, ptr %.unpack52.unpack, i64 -16
  %rc.i145.i1056 = load i64, ptr %hdr.i144.i, align 4
  %rc1.i146.i1057 = add i64 %rc.i145.i1056, -1
  store i64 %rc1.i146.i1057, ptr %hdr.i144.i, align 4
  %1142 = icmp eq i64 %rc1.i146.i1057, 0
  br i1 %1142, label %do_free.i147.i1058, label %__bucle.src.14.constrewritten.exit

do_free.i147.i1058:                               ; preds = %do_release.i143.i
  %tidp.i148.i1059 = getelementptr i8, ptr %.unpack52.unpack, i64 -8
  %tid.i149.i1060 = load i32, ptr %tidp.i148.i1059, align 4
  %1143 = add i32 %tid.i149.i1060, -1
  %1144 = icmp ult i32 %1143, 63
  br i1 %1144, label %lookup_desc.i151.i1062, label %skip_dtor.i150.i1061

lookup_desc.i151.i1062:                           ; preds = %do_free.i147.i1058
  %idx.i152.i1063 = zext nneg i32 %tid.i149.i1060 to i64
  %slot.i153.i1064 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i152.i1063
  %desc.i154.i1065 = load ptr, ptr %slot.i153.i1064, align 8
  %1145 = icmp eq ptr %desc.i154.i1065, null
  br i1 %1145, label %skip_dtor.i150.i1061, label %read_dtor.i155.i1066

read_dtor.i155.i1066:                             ; preds = %lookup_desc.i151.i1062
  %dtorp.i156.i1067 = getelementptr inbounds nuw i8, ptr %desc.i154.i1065, i64 16
  %dtor.i157.i1068 = load ptr, ptr %dtorp.i156.i1067, align 8
  %1146 = icmp eq ptr %dtor.i157.i1068, null
  br i1 %1146, label %skip_dtor.i150.i1061, label %call_dtor.i158.i1069

call_dtor.i158.i1069:                             ; preds = %read_dtor.i155.i1066
  tail call void %dtor.i157.i1068(ptr nonnull %.unpack52.unpack)
  br label %skip_dtor.i150.i1061

skip_dtor.i150.i1061:                             ; preds = %call_dtor.i158.i1069, %read_dtor.i155.i1066, %lookup_desc.i151.i1062, %do_free.i147.i1058
  tail call void @bucle_pool_free(ptr %hdr.i144.i)
  br label %__bucle.src.14.constrewritten.exit

__bucle.src.14.constrewritten.exit:               ; preds = %bucle_arc_release.exit142.i1055, %do_release.i143.i, %skip_dtor.i150.i1061
  %1147 = load i64, ptr @__bucle.src.1.k, align 8
  %1148 = add i64 %1147, 1
  store i64 %1148, ptr @__bucle.src.1.k, align 8
  %1149 = icmp slt i64 %1148, 4
  br i1 %1149, label %for.body1, label %for.exit3

for.exit3:                                        ; preds = %__bucle.src.14.constrewritten.exit
  %1150 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %1151 = getelementptr inbounds nuw i8, ptr %1150, i64 16
  %1152 = load ptr, ptr %1151, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %1152, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.673, i64 7, i1 false)
  %1153 = load ptr, ptr %1151, align 8, !tbaa !16
  %1154 = getelementptr inbounds nuw i8, ptr %1153, i64 7
  store i8 0, ptr %1154, align 1, !tbaa !21
  store i64 7, ptr %1150, align 8, !tbaa !22
  %1155 = load ptr, ptr %1151, align 8, !tbaa !16
  %1156 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1155) #23
  %1157 = load ptr, ptr @__bucle.src.1.r, align 16
  %1158 = icmp eq ptr %1157, null
  br i1 %1158, label %write_cstr.exit, label %1159

1159:                                             ; preds = %for.exit3
  %1160 = getelementptr inbounds nuw i8, ptr %1157, i64 16
  %1161 = load ptr, ptr %1160, align 8, !tbaa !16
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %for.exit3, %1159
  %1162 = phi ptr [ %1161, %1159 ], [ @kPascalEmptyStringData, %for.exit3 ]
  %1163 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1162) #23
  %1164 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1165 = getelementptr inbounds nuw i8, ptr %1164, i64 16
  %1166 = load ptr, ptr %1165, align 8, !tbaa !16
  store i8 32, ptr %1166, align 1
  %1167 = load ptr, ptr %1165, align 8, !tbaa !16
  %1168 = getelementptr inbounds nuw i8, ptr %1167, i64 1
  store i8 0, ptr %1168, align 1, !tbaa !21
  store i64 1, ptr %1164, align 8, !tbaa !22
  %1169 = load ptr, ptr %1165, align 8, !tbaa !16
  %1170 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1169) #23
  %1171 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %1172 = icmp eq ptr %1171, null
  br i1 %1172, label %write_cstr.exit1155, label %1173

1173:                                             ; preds = %write_cstr.exit
  %1174 = getelementptr inbounds nuw i8, ptr %1171, i64 16
  %1175 = load ptr, ptr %1174, align 8, !tbaa !16
  br label %write_cstr.exit1155

write_cstr.exit1155:                              ; preds = %write_cstr.exit, %1173
  %1176 = phi ptr [ %1175, %1173 ], [ @kPascalEmptyStringData, %write_cstr.exit ]
  %1177 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1176) #23
  %1178 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1179 = getelementptr inbounds nuw i8, ptr %1178, i64 16
  %1180 = load ptr, ptr %1179, align 8, !tbaa !16
  store i8 32, ptr %1180, align 1
  %1181 = load ptr, ptr %1179, align 8, !tbaa !16
  %1182 = getelementptr inbounds nuw i8, ptr %1181, i64 1
  store i8 0, ptr %1182, align 1, !tbaa !21
  store i64 1, ptr %1178, align 8, !tbaa !22
  %1183 = load ptr, ptr %1179, align 8, !tbaa !16
  %1184 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1183) #23
  %1185 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %1186 = icmp eq ptr %1185, null
  br i1 %1186, label %write_cstr.exit1156, label %1187

1187:                                             ; preds = %write_cstr.exit1155
  %1188 = getelementptr inbounds nuw i8, ptr %1185, i64 16
  %1189 = load ptr, ptr %1188, align 8, !tbaa !16
  br label %write_cstr.exit1156

write_cstr.exit1156:                              ; preds = %write_cstr.exit1155, %1187
  %1190 = phi ptr [ %1189, %1187 ], [ @kPascalEmptyStringData, %write_cstr.exit1155 ]
  %1191 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1190) #23
  %1192 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1193 = getelementptr inbounds nuw i8, ptr %1192, i64 16
  %1194 = load ptr, ptr %1193, align 8, !tbaa !16
  store i8 32, ptr %1194, align 1
  %1195 = load ptr, ptr %1193, align 8, !tbaa !16
  %1196 = getelementptr inbounds nuw i8, ptr %1195, i64 1
  store i8 0, ptr %1196, align 1, !tbaa !21
  store i64 1, ptr %1192, align 8, !tbaa !22
  %1197 = load ptr, ptr %1193, align 8, !tbaa !16
  %1198 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1197) #23
  %1199 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %1200 = icmp eq ptr %1199, null
  br i1 %1200, label %write_cstr.exit1157, label %1201

1201:                                             ; preds = %write_cstr.exit1156
  %1202 = getelementptr inbounds nuw i8, ptr %1199, i64 16
  %1203 = load ptr, ptr %1202, align 8, !tbaa !16
  br label %write_cstr.exit1157

write_cstr.exit1157:                              ; preds = %write_cstr.exit1156, %1201
  %1204 = phi ptr [ %1203, %1201 ], [ @kPascalEmptyStringData, %write_cstr.exit1156 ]
  %1205 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1204) #23
  %1206 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1207 = getelementptr inbounds nuw i8, ptr %1206, i64 16
  %1208 = load ptr, ptr %1207, align 8, !tbaa !16
  store i8 32, ptr %1208, align 1
  %1209 = load ptr, ptr %1207, align 8, !tbaa !16
  %1210 = getelementptr inbounds nuw i8, ptr %1209, i64 1
  store i8 0, ptr %1210, align 1, !tbaa !21
  store i64 1, ptr %1206, align 8, !tbaa !22
  %1211 = load ptr, ptr %1207, align 8, !tbaa !16
  %1212 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1211) #23
  %1213 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 32), align 16
  %1214 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %1213)
  %putchar.i1158 = tail call i32 @putchar(i32 10)
  %hdr.i1160 = getelementptr i8, ptr %1206, i64 -16
  %rc.i1161 = load i64, ptr %hdr.i1160, align 8
  %rc1.i1162 = add i64 %rc.i1161, -1
  store i64 %rc1.i1162, ptr %hdr.i1160, align 8
  %1215 = icmp eq i64 %rc1.i1162, 0
  br i1 %1215, label %do_free.i1163, label %bucle_arc_release.exit1175

do_free.i1163:                                    ; preds = %write_cstr.exit1157
  %tidp.i1164 = getelementptr i8, ptr %1206, i64 -8
  %tid.i1165 = load i32, ptr %tidp.i1164, align 4
  %1216 = add i32 %tid.i1165, -1
  %1217 = icmp ult i32 %1216, 63
  br i1 %1217, label %lookup_desc.i1167, label %skip_dtor.i1166

lookup_desc.i1167:                                ; preds = %do_free.i1163
  %idx.i1168 = zext nneg i32 %tid.i1165 to i64
  %slot.i1169 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1168
  %desc.i1170 = load ptr, ptr %slot.i1169, align 8
  %1218 = icmp eq ptr %desc.i1170, null
  br i1 %1218, label %skip_dtor.i1166, label %read_dtor.i1171

read_dtor.i1171:                                  ; preds = %lookup_desc.i1167
  %dtorp.i1172 = getelementptr inbounds nuw i8, ptr %desc.i1170, i64 16
  %dtor.i1173 = load ptr, ptr %dtorp.i1172, align 8
  %1219 = icmp eq ptr %dtor.i1173, null
  br i1 %1219, label %skip_dtor.i1166, label %call_dtor.i1174

call_dtor.i1174:                                  ; preds = %read_dtor.i1171
  tail call void %dtor.i1173(ptr nonnull %1206)
  br label %skip_dtor.i1166

skip_dtor.i1166:                                  ; preds = %call_dtor.i1174, %read_dtor.i1171, %lookup_desc.i1167, %do_free.i1163
  tail call void @bucle_pool_free(ptr %hdr.i1160)
  br label %bucle_arc_release.exit1175

bucle_arc_release.exit1175:                       ; preds = %write_cstr.exit1157, %skip_dtor.i1166
  %hdr.i1177 = getelementptr i8, ptr %1192, i64 -16
  %rc.i1178 = load i64, ptr %hdr.i1177, align 4
  %rc1.i1179 = add i64 %rc.i1178, -1
  store i64 %rc1.i1179, ptr %hdr.i1177, align 4
  %1220 = icmp eq i64 %rc1.i1179, 0
  br i1 %1220, label %do_free.i1180, label %bucle_arc_release.exit1192

do_free.i1180:                                    ; preds = %bucle_arc_release.exit1175
  %tidp.i1181 = getelementptr i8, ptr %1192, i64 -8
  %tid.i1182 = load i32, ptr %tidp.i1181, align 4
  %1221 = add i32 %tid.i1182, -1
  %1222 = icmp ult i32 %1221, 63
  br i1 %1222, label %lookup_desc.i1184, label %skip_dtor.i1183

lookup_desc.i1184:                                ; preds = %do_free.i1180
  %idx.i1185 = zext nneg i32 %tid.i1182 to i64
  %slot.i1186 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1185
  %desc.i1187 = load ptr, ptr %slot.i1186, align 8
  %1223 = icmp eq ptr %desc.i1187, null
  br i1 %1223, label %skip_dtor.i1183, label %read_dtor.i1188

read_dtor.i1188:                                  ; preds = %lookup_desc.i1184
  %dtorp.i1189 = getelementptr inbounds nuw i8, ptr %desc.i1187, i64 16
  %dtor.i1190 = load ptr, ptr %dtorp.i1189, align 8
  %1224 = icmp eq ptr %dtor.i1190, null
  br i1 %1224, label %skip_dtor.i1183, label %call_dtor.i1191

call_dtor.i1191:                                  ; preds = %read_dtor.i1188
  tail call void %dtor.i1190(ptr nonnull %1192)
  br label %skip_dtor.i1183

skip_dtor.i1183:                                  ; preds = %call_dtor.i1191, %read_dtor.i1188, %lookup_desc.i1184, %do_free.i1180
  tail call void @bucle_pool_free(ptr %hdr.i1177)
  br label %bucle_arc_release.exit1192

bucle_arc_release.exit1192:                       ; preds = %bucle_arc_release.exit1175, %skip_dtor.i1183
  %hdr.i1194 = getelementptr i8, ptr %1178, i64 -16
  %rc.i1195 = load i64, ptr %hdr.i1194, align 4
  %rc1.i1196 = add i64 %rc.i1195, -1
  store i64 %rc1.i1196, ptr %hdr.i1194, align 4
  %1225 = icmp eq i64 %rc1.i1196, 0
  br i1 %1225, label %do_free.i1197, label %bucle_arc_release.exit1209

do_free.i1197:                                    ; preds = %bucle_arc_release.exit1192
  %tidp.i1198 = getelementptr i8, ptr %1178, i64 -8
  %tid.i1199 = load i32, ptr %tidp.i1198, align 4
  %1226 = add i32 %tid.i1199, -1
  %1227 = icmp ult i32 %1226, 63
  br i1 %1227, label %lookup_desc.i1201, label %skip_dtor.i1200

lookup_desc.i1201:                                ; preds = %do_free.i1197
  %idx.i1202 = zext nneg i32 %tid.i1199 to i64
  %slot.i1203 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1202
  %desc.i1204 = load ptr, ptr %slot.i1203, align 8
  %1228 = icmp eq ptr %desc.i1204, null
  br i1 %1228, label %skip_dtor.i1200, label %read_dtor.i1205

read_dtor.i1205:                                  ; preds = %lookup_desc.i1201
  %dtorp.i1206 = getelementptr inbounds nuw i8, ptr %desc.i1204, i64 16
  %dtor.i1207 = load ptr, ptr %dtorp.i1206, align 8
  %1229 = icmp eq ptr %dtor.i1207, null
  br i1 %1229, label %skip_dtor.i1200, label %call_dtor.i1208

call_dtor.i1208:                                  ; preds = %read_dtor.i1205
  tail call void %dtor.i1207(ptr nonnull %1178)
  br label %skip_dtor.i1200

skip_dtor.i1200:                                  ; preds = %call_dtor.i1208, %read_dtor.i1205, %lookup_desc.i1201, %do_free.i1197
  tail call void @bucle_pool_free(ptr %hdr.i1194)
  br label %bucle_arc_release.exit1209

bucle_arc_release.exit1209:                       ; preds = %bucle_arc_release.exit1192, %skip_dtor.i1200
  %hdr.i1211 = getelementptr i8, ptr %1164, i64 -16
  %rc.i1212 = load i64, ptr %hdr.i1211, align 4
  %rc1.i1213 = add i64 %rc.i1212, -1
  store i64 %rc1.i1213, ptr %hdr.i1211, align 4
  %1230 = icmp eq i64 %rc1.i1213, 0
  br i1 %1230, label %do_free.i1214, label %bucle_arc_release.exit1226

do_free.i1214:                                    ; preds = %bucle_arc_release.exit1209
  %tidp.i1215 = getelementptr i8, ptr %1164, i64 -8
  %tid.i1216 = load i32, ptr %tidp.i1215, align 4
  %1231 = add i32 %tid.i1216, -1
  %1232 = icmp ult i32 %1231, 63
  br i1 %1232, label %lookup_desc.i1218, label %skip_dtor.i1217

lookup_desc.i1218:                                ; preds = %do_free.i1214
  %idx.i1219 = zext nneg i32 %tid.i1216 to i64
  %slot.i1220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1219
  %desc.i1221 = load ptr, ptr %slot.i1220, align 8
  %1233 = icmp eq ptr %desc.i1221, null
  br i1 %1233, label %skip_dtor.i1217, label %read_dtor.i1222

read_dtor.i1222:                                  ; preds = %lookup_desc.i1218
  %dtorp.i1223 = getelementptr inbounds nuw i8, ptr %desc.i1221, i64 16
  %dtor.i1224 = load ptr, ptr %dtorp.i1223, align 8
  %1234 = icmp eq ptr %dtor.i1224, null
  br i1 %1234, label %skip_dtor.i1217, label %call_dtor.i1225

call_dtor.i1225:                                  ; preds = %read_dtor.i1222
  tail call void %dtor.i1224(ptr nonnull %1164)
  br label %skip_dtor.i1217

skip_dtor.i1217:                                  ; preds = %call_dtor.i1225, %read_dtor.i1222, %lookup_desc.i1218, %do_free.i1214
  tail call void @bucle_pool_free(ptr %hdr.i1211)
  br label %bucle_arc_release.exit1226

bucle_arc_release.exit1226:                       ; preds = %bucle_arc_release.exit1209, %skip_dtor.i1217
  %hdr.i1228 = getelementptr i8, ptr %1150, i64 -16
  %rc.i1229 = load i64, ptr %hdr.i1228, align 4
  %rc1.i1230 = add i64 %rc.i1229, -1
  store i64 %rc1.i1230, ptr %hdr.i1228, align 4
  %1235 = icmp eq i64 %rc1.i1230, 0
  br i1 %1235, label %do_free.i1231, label %bucle_arc_release.exit1243

do_free.i1231:                                    ; preds = %bucle_arc_release.exit1226
  %tidp.i1232 = getelementptr i8, ptr %1150, i64 -8
  %tid.i1233 = load i32, ptr %tidp.i1232, align 4
  %1236 = add i32 %tid.i1233, -1
  %1237 = icmp ult i32 %1236, 63
  br i1 %1237, label %lookup_desc.i1235, label %skip_dtor.i1234

lookup_desc.i1235:                                ; preds = %do_free.i1231
  %idx.i1236 = zext nneg i32 %tid.i1233 to i64
  %slot.i1237 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1236
  %desc.i1238 = load ptr, ptr %slot.i1237, align 8
  %1238 = icmp eq ptr %desc.i1238, null
  br i1 %1238, label %skip_dtor.i1234, label %read_dtor.i1239

read_dtor.i1239:                                  ; preds = %lookup_desc.i1235
  %dtorp.i1240 = getelementptr inbounds nuw i8, ptr %desc.i1238, i64 16
  %dtor.i1241 = load ptr, ptr %dtorp.i1240, align 8
  %1239 = icmp eq ptr %dtor.i1241, null
  br i1 %1239, label %skip_dtor.i1234, label %call_dtor.i1242

call_dtor.i1242:                                  ; preds = %read_dtor.i1239
  tail call void %dtor.i1241(ptr nonnull %1150)
  br label %skip_dtor.i1234

skip_dtor.i1234:                                  ; preds = %call_dtor.i1242, %read_dtor.i1239, %lookup_desc.i1235, %do_free.i1231
  tail call void @bucle_pool_free(ptr %hdr.i1228)
  br label %bucle_arc_release.exit1243

bucle_arc_release.exit1243:                       ; preds = %bucle_arc_release.exit1226, %skip_dtor.i1234
  %1240 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 7)
  %1241 = getelementptr inbounds nuw i8, ptr %1240, i64 16
  %1242 = load ptr, ptr %1241, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(7) %1242, ptr noundef nonnull align 1 dereferenceable(7) @.str.lit.673, i64 7, i1 false)
  %1243 = load ptr, ptr %1241, align 8, !tbaa !16
  %1244 = getelementptr inbounds nuw i8, ptr %1243, i64 7
  store i8 0, ptr %1244, align 1, !tbaa !21
  store i64 7, ptr %1240, align 8, !tbaa !22
  %1245 = load ptr, ptr %1241, align 8, !tbaa !16
  %1246 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1245) #23
  %1247 = load ptr, ptr @__bucle.src.1.p, align 8
  %1248 = icmp eq ptr %1247, null
  br i1 %1248, label %write_cstr.exit1244, label %1249

1249:                                             ; preds = %bucle_arc_release.exit1243
  %1250 = getelementptr inbounds nuw i8, ptr %1247, i64 16
  %1251 = load ptr, ptr %1250, align 8, !tbaa !16
  br label %write_cstr.exit1244

write_cstr.exit1244:                              ; preds = %bucle_arc_release.exit1243, %1249
  %1252 = phi ptr [ %1251, %1249 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit1243 ]
  %1253 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1252) #23
  %1254 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1255 = getelementptr inbounds nuw i8, ptr %1254, i64 16
  %1256 = load ptr, ptr %1255, align 8, !tbaa !16
  store i8 32, ptr %1256, align 1
  %1257 = load ptr, ptr %1255, align 8, !tbaa !16
  %1258 = getelementptr inbounds nuw i8, ptr %1257, i64 1
  store i8 0, ptr %1258, align 1, !tbaa !21
  store i64 1, ptr %1254, align 8, !tbaa !22
  %1259 = load ptr, ptr %1255, align 8, !tbaa !16
  %1260 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1259) #23
  %1261 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %1262 = icmp eq ptr %1261, null
  br i1 %1262, label %write_cstr.exit1245, label %1263

1263:                                             ; preds = %write_cstr.exit1244
  %1264 = getelementptr inbounds nuw i8, ptr %1261, i64 16
  %1265 = load ptr, ptr %1264, align 8, !tbaa !16
  br label %write_cstr.exit1245

write_cstr.exit1245:                              ; preds = %write_cstr.exit1244, %1263
  %1266 = phi ptr [ %1265, %1263 ], [ @kPascalEmptyStringData, %write_cstr.exit1244 ]
  %1267 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1266) #23
  %1268 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %1269 = getelementptr inbounds nuw i8, ptr %1268, i64 16
  %1270 = load ptr, ptr %1269, align 8, !tbaa !16
  store i8 32, ptr %1270, align 1
  %1271 = load ptr, ptr %1269, align 8, !tbaa !16
  %1272 = getelementptr inbounds nuw i8, ptr %1271, i64 1
  store i8 0, ptr %1272, align 1, !tbaa !21
  store i64 1, ptr %1268, align 8, !tbaa !22
  %1273 = load ptr, ptr %1269, align 8, !tbaa !16
  %1274 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1273) #23
  %1275 = load ptr, ptr @__bucle.src.1.q, align 16
  %1276 = icmp eq ptr %1275, null
  br i1 %1276, label %write_cstr.exit1246, label %1277

1277:                                             ; preds = %write_cstr.exit1245
  %1278 = getelementptr inbounds nuw i8, ptr %1275, i64 16
  %1279 = load ptr, ptr %1278, align 8, !tbaa !16
  br label %write_cstr.exit1246

write_cstr.exit1246:                              ; preds = %write_cstr.exit1245, %1277
  %1280 = phi ptr [ %1279, %1277 ], [ @kPascalEmptyStringData, %write_cstr.exit1245 ]
  %1281 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %1280) #23
  %putchar.i1247 = tail call i32 @putchar(i32 10)
  %hdr.i1249 = getelementptr i8, ptr %1268, i64 -16
  %rc.i1250 = load i64, ptr %hdr.i1249, align 4
  %rc1.i1251 = add i64 %rc.i1250, -1
  store i64 %rc1.i1251, ptr %hdr.i1249, align 4
  %1282 = icmp eq i64 %rc1.i1251, 0
  br i1 %1282, label %do_free.i1252, label %bucle_arc_release.exit1264

do_free.i1252:                                    ; preds = %write_cstr.exit1246
  %tidp.i1253 = getelementptr i8, ptr %1268, i64 -8
  %tid.i1254 = load i32, ptr %tidp.i1253, align 4
  %1283 = add i32 %tid.i1254, -1
  %1284 = icmp ult i32 %1283, 63
  br i1 %1284, label %lookup_desc.i1256, label %skip_dtor.i1255

lookup_desc.i1256:                                ; preds = %do_free.i1252
  %idx.i1257 = zext nneg i32 %tid.i1254 to i64
  %slot.i1258 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1257
  %desc.i1259 = load ptr, ptr %slot.i1258, align 8
  %1285 = icmp eq ptr %desc.i1259, null
  br i1 %1285, label %skip_dtor.i1255, label %read_dtor.i1260

read_dtor.i1260:                                  ; preds = %lookup_desc.i1256
  %dtorp.i1261 = getelementptr inbounds nuw i8, ptr %desc.i1259, i64 16
  %dtor.i1262 = load ptr, ptr %dtorp.i1261, align 8
  %1286 = icmp eq ptr %dtor.i1262, null
  br i1 %1286, label %skip_dtor.i1255, label %call_dtor.i1263

call_dtor.i1263:                                  ; preds = %read_dtor.i1260
  tail call void %dtor.i1262(ptr nonnull %1268)
  br label %skip_dtor.i1255

skip_dtor.i1255:                                  ; preds = %call_dtor.i1263, %read_dtor.i1260, %lookup_desc.i1256, %do_free.i1252
  tail call void @bucle_pool_free(ptr %hdr.i1249)
  br label %bucle_arc_release.exit1264

bucle_arc_release.exit1264:                       ; preds = %write_cstr.exit1246, %skip_dtor.i1255
  %hdr.i1266 = getelementptr i8, ptr %1254, i64 -16
  %rc.i1267 = load i64, ptr %hdr.i1266, align 4
  %rc1.i1268 = add i64 %rc.i1267, -1
  store i64 %rc1.i1268, ptr %hdr.i1266, align 4
  %1287 = icmp eq i64 %rc1.i1268, 0
  br i1 %1287, label %do_free.i1269, label %bucle_arc_release.exit1281

do_free.i1269:                                    ; preds = %bucle_arc_release.exit1264
  %tidp.i1270 = getelementptr i8, ptr %1254, i64 -8
  %tid.i1271 = load i32, ptr %tidp.i1270, align 4
  %1288 = add i32 %tid.i1271, -1
  %1289 = icmp ult i32 %1288, 63
  br i1 %1289, label %lookup_desc.i1273, label %skip_dtor.i1272

lookup_desc.i1273:                                ; preds = %do_free.i1269
  %idx.i1274 = zext nneg i32 %tid.i1271 to i64
  %slot.i1275 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1274
  %desc.i1276 = load ptr, ptr %slot.i1275, align 8
  %1290 = icmp eq ptr %desc.i1276, null
  br i1 %1290, label %skip_dtor.i1272, label %read_dtor.i1277

read_dtor.i1277:                                  ; preds = %lookup_desc.i1273
  %dtorp.i1278 = getelementptr inbounds nuw i8, ptr %desc.i1276, i64 16
  %dtor.i1279 = load ptr, ptr %dtorp.i1278, align 8
  %1291 = icmp eq ptr %dtor.i1279, null
  br i1 %1291, label %skip_dtor.i1272, label %call_dtor.i1280

call_dtor.i1280:                                  ; preds = %read_dtor.i1277
  tail call void %dtor.i1279(ptr nonnull %1254)
  br label %skip_dtor.i1272

skip_dtor.i1272:                                  ; preds = %call_dtor.i1280, %read_dtor.i1277, %lookup_desc.i1273, %do_free.i1269
  tail call void @bucle_pool_free(ptr %hdr.i1266)
  br label %bucle_arc_release.exit1281

bucle_arc_release.exit1281:                       ; preds = %bucle_arc_release.exit1264, %skip_dtor.i1272
  %hdr.i1283 = getelementptr i8, ptr %1240, i64 -16
  %rc.i1284 = load i64, ptr %hdr.i1283, align 4
  %rc1.i1285 = add i64 %rc.i1284, -1
  store i64 %rc1.i1285, ptr %hdr.i1283, align 4
  %1292 = icmp eq i64 %rc1.i1285, 0
  br i1 %1292, label %do_free.i1286, label %bucle_arc_release.exit1298

do_free.i1286:                                    ; preds = %bucle_arc_release.exit1281
  %tidp.i1287 = getelementptr i8, ptr %1240, i64 -8
  %tid.i1288 = load i32, ptr %tidp.i1287, align 4
  %1293 = add i32 %tid.i1288, -1
  %1294 = icmp ult i32 %1293, 63
  br i1 %1294, label %lookup_desc.i1290, label %skip_dtor.i1289

lookup_desc.i1290:                                ; preds = %do_free.i1286
  %idx.i1291 = zext nneg i32 %tid.i1288 to i64
  %slot.i1292 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1291
  %desc.i1293 = load ptr, ptr %slot.i1292, align 8
  %1295 = icmp eq ptr %desc.i1293, null
  br i1 %1295, label %skip_dtor.i1289, label %read_dtor.i1294

read_dtor.i1294:                                  ; preds = %lookup_desc.i1290
  %dtorp.i1295 = getelementptr inbounds nuw i8, ptr %desc.i1293, i64 16
  %dtor.i1296 = load ptr, ptr %dtorp.i1295, align 8
  %1296 = icmp eq ptr %dtor.i1296, null
  br i1 %1296, label %skip_dtor.i1289, label %call_dtor.i1297

call_dtor.i1297:                                  ; preds = %read_dtor.i1294
  tail call void %dtor.i1296(ptr nonnull %1240)
  br label %skip_dtor.i1289

skip_dtor.i1289:                                  ; preds = %call_dtor.i1297, %read_dtor.i1294, %lookup_desc.i1290, %do_free.i1286
  tail call void @bucle_pool_free(ptr %hdr.i1283)
  br label %bucle_arc_release.exit1298

bucle_arc_release.exit1298:                       ; preds = %bucle_arc_release.exit1281, %skip_dtor.i1289
  %1297 = load ptr, ptr @__bucle.src.1.r, align 16
  %1298 = icmp eq ptr %1297, null
  br i1 %1298, label %bucle_arc_release.exit1315, label %do_release.i1299

do_release.i1299:                                 ; preds = %bucle_arc_release.exit1298
  %hdr.i1300 = getelementptr i8, ptr %1297, i64 -16
  %rc.i1301 = load i64, ptr %hdr.i1300, align 4
  %rc1.i1302 = add i64 %rc.i1301, -1
  store i64 %rc1.i1302, ptr %hdr.i1300, align 4
  %1299 = icmp eq i64 %rc1.i1302, 0
  br i1 %1299, label %do_free.i1303, label %bucle_arc_release.exit1315

do_free.i1303:                                    ; preds = %do_release.i1299
  %tidp.i1304 = getelementptr i8, ptr %1297, i64 -8
  %tid.i1305 = load i32, ptr %tidp.i1304, align 4
  %1300 = add i32 %tid.i1305, -1
  %1301 = icmp ult i32 %1300, 63
  br i1 %1301, label %lookup_desc.i1307, label %skip_dtor.i1306

lookup_desc.i1307:                                ; preds = %do_free.i1303
  %idx.i1308 = zext nneg i32 %tid.i1305 to i64
  %slot.i1309 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1308
  %desc.i1310 = load ptr, ptr %slot.i1309, align 8
  %1302 = icmp eq ptr %desc.i1310, null
  br i1 %1302, label %skip_dtor.i1306, label %read_dtor.i1311

read_dtor.i1311:                                  ; preds = %lookup_desc.i1307
  %dtorp.i1312 = getelementptr inbounds nuw i8, ptr %desc.i1310, i64 16
  %dtor.i1313 = load ptr, ptr %dtorp.i1312, align 8
  %1303 = icmp eq ptr %dtor.i1313, null
  br i1 %1303, label %skip_dtor.i1306, label %call_dtor.i1314

call_dtor.i1314:                                  ; preds = %read_dtor.i1311
  tail call void %dtor.i1313(ptr nonnull %1297)
  br label %skip_dtor.i1306

skip_dtor.i1306:                                  ; preds = %call_dtor.i1314, %read_dtor.i1311, %lookup_desc.i1307, %do_free.i1303
  tail call void @bucle_pool_free(ptr %hdr.i1300)
  br label %bucle_arc_release.exit1315

bucle_arc_release.exit1315:                       ; preds = %bucle_arc_release.exit1298, %do_release.i1299, %skip_dtor.i1306
  %1304 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 8), align 8
  %1305 = icmp eq ptr %1304, null
  br i1 %1305, label %bucle_arc_release.exit1332, label %do_release.i1316

do_release.i1316:                                 ; preds = %bucle_arc_release.exit1315
  %hdr.i1317 = getelementptr i8, ptr %1304, i64 -16
  %rc.i1318 = load i64, ptr %hdr.i1317, align 4
  %rc1.i1319 = add i64 %rc.i1318, -1
  store i64 %rc1.i1319, ptr %hdr.i1317, align 4
  %1306 = icmp eq i64 %rc1.i1319, 0
  br i1 %1306, label %do_free.i1320, label %bucle_arc_release.exit1332

do_free.i1320:                                    ; preds = %do_release.i1316
  %tidp.i1321 = getelementptr i8, ptr %1304, i64 -8
  %tid.i1322 = load i32, ptr %tidp.i1321, align 4
  %1307 = add i32 %tid.i1322, -1
  %1308 = icmp ult i32 %1307, 63
  br i1 %1308, label %lookup_desc.i1324, label %skip_dtor.i1323

lookup_desc.i1324:                                ; preds = %do_free.i1320
  %idx.i1325 = zext nneg i32 %tid.i1322 to i64
  %slot.i1326 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1325
  %desc.i1327 = load ptr, ptr %slot.i1326, align 8
  %1309 = icmp eq ptr %desc.i1327, null
  br i1 %1309, label %skip_dtor.i1323, label %read_dtor.i1328

read_dtor.i1328:                                  ; preds = %lookup_desc.i1324
  %dtorp.i1329 = getelementptr inbounds nuw i8, ptr %desc.i1327, i64 16
  %dtor.i1330 = load ptr, ptr %dtorp.i1329, align 8
  %1310 = icmp eq ptr %dtor.i1330, null
  br i1 %1310, label %skip_dtor.i1323, label %call_dtor.i1331

call_dtor.i1331:                                  ; preds = %read_dtor.i1328
  tail call void %dtor.i1330(ptr nonnull %1304)
  br label %skip_dtor.i1323

skip_dtor.i1323:                                  ; preds = %call_dtor.i1331, %read_dtor.i1328, %lookup_desc.i1324, %do_free.i1320
  tail call void @bucle_pool_free(ptr %hdr.i1317)
  br label %bucle_arc_release.exit1332

bucle_arc_release.exit1332:                       ; preds = %bucle_arc_release.exit1315, %do_release.i1316, %skip_dtor.i1323
  %1311 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 16), align 16
  %1312 = icmp eq ptr %1311, null
  br i1 %1312, label %bucle_arc_release.exit1349, label %do_release.i1333

do_release.i1333:                                 ; preds = %bucle_arc_release.exit1332
  %hdr.i1334 = getelementptr i8, ptr %1311, i64 -16
  %rc.i1335 = load i64, ptr %hdr.i1334, align 4
  %rc1.i1336 = add i64 %rc.i1335, -1
  store i64 %rc1.i1336, ptr %hdr.i1334, align 4
  %1313 = icmp eq i64 %rc1.i1336, 0
  br i1 %1313, label %do_free.i1337, label %bucle_arc_release.exit1349

do_free.i1337:                                    ; preds = %do_release.i1333
  %tidp.i1338 = getelementptr i8, ptr %1311, i64 -8
  %tid.i1339 = load i32, ptr %tidp.i1338, align 4
  %1314 = add i32 %tid.i1339, -1
  %1315 = icmp ult i32 %1314, 63
  br i1 %1315, label %lookup_desc.i1341, label %skip_dtor.i1340

lookup_desc.i1341:                                ; preds = %do_free.i1337
  %idx.i1342 = zext nneg i32 %tid.i1339 to i64
  %slot.i1343 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1342
  %desc.i1344 = load ptr, ptr %slot.i1343, align 8
  %1316 = icmp eq ptr %desc.i1344, null
  br i1 %1316, label %skip_dtor.i1340, label %read_dtor.i1345

read_dtor.i1345:                                  ; preds = %lookup_desc.i1341
  %dtorp.i1346 = getelementptr inbounds nuw i8, ptr %desc.i1344, i64 16
  %dtor.i1347 = load ptr, ptr %dtorp.i1346, align 8
  %1317 = icmp eq ptr %dtor.i1347, null
  br i1 %1317, label %skip_dtor.i1340, label %call_dtor.i1348

call_dtor.i1348:                                  ; preds = %read_dtor.i1345
  tail call void %dtor.i1347(ptr nonnull %1311)
  br label %skip_dtor.i1340

skip_dtor.i1340:                                  ; preds = %call_dtor.i1348, %read_dtor.i1345, %lookup_desc.i1341, %do_free.i1337
  tail call void @bucle_pool_free(ptr %hdr.i1334)
  br label %bucle_arc_release.exit1349

bucle_arc_release.exit1349:                       ; preds = %bucle_arc_release.exit1332, %do_release.i1333, %skip_dtor.i1340
  %1318 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.r, i64 24), align 8
  %1319 = icmp eq ptr %1318, null
  br i1 %1319, label %bucle_arc_release.exit1366, label %do_release.i1350

do_release.i1350:                                 ; preds = %bucle_arc_release.exit1349
  %hdr.i1351 = getelementptr i8, ptr %1318, i64 -16
  %rc.i1352 = load i64, ptr %hdr.i1351, align 4
  %rc1.i1353 = add i64 %rc.i1352, -1
  store i64 %rc1.i1353, ptr %hdr.i1351, align 4
  %1320 = icmp eq i64 %rc1.i1353, 0
  br i1 %1320, label %do_free.i1354, label %bucle_arc_release.exit1366

do_free.i1354:                                    ; preds = %do_release.i1350
  %tidp.i1355 = getelementptr i8, ptr %1318, i64 -8
  %tid.i1356 = load i32, ptr %tidp.i1355, align 4
  %1321 = add i32 %tid.i1356, -1
  %1322 = icmp ult i32 %1321, 63
  br i1 %1322, label %lookup_desc.i1358, label %skip_dtor.i1357

lookup_desc.i1358:                                ; preds = %do_free.i1354
  %idx.i1359 = zext nneg i32 %tid.i1356 to i64
  %slot.i1360 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1359
  %desc.i1361 = load ptr, ptr %slot.i1360, align 8
  %1323 = icmp eq ptr %desc.i1361, null
  br i1 %1323, label %skip_dtor.i1357, label %read_dtor.i1362

read_dtor.i1362:                                  ; preds = %lookup_desc.i1358
  %dtorp.i1363 = getelementptr inbounds nuw i8, ptr %desc.i1361, i64 16
  %dtor.i1364 = load ptr, ptr %dtorp.i1363, align 8
  %1324 = icmp eq ptr %dtor.i1364, null
  br i1 %1324, label %skip_dtor.i1357, label %call_dtor.i1365

call_dtor.i1365:                                  ; preds = %read_dtor.i1362
  tail call void %dtor.i1364(ptr nonnull %1318)
  br label %skip_dtor.i1357

skip_dtor.i1357:                                  ; preds = %call_dtor.i1365, %read_dtor.i1362, %lookup_desc.i1358, %do_free.i1354
  tail call void @bucle_pool_free(ptr %hdr.i1351)
  br label %bucle_arc_release.exit1366

bucle_arc_release.exit1366:                       ; preds = %bucle_arc_release.exit1349, %do_release.i1350, %skip_dtor.i1357
  %1325 = load ptr, ptr @__bucle.src.1.q, align 16
  %1326 = icmp eq ptr %1325, null
  br i1 %1326, label %bucle_arc_release.exit1383, label %do_release.i1367

do_release.i1367:                                 ; preds = %bucle_arc_release.exit1366
  %hdr.i1368 = getelementptr i8, ptr %1325, i64 -16
  %rc.i1369 = load i64, ptr %hdr.i1368, align 4
  %rc1.i1370 = add i64 %rc.i1369, -1
  store i64 %rc1.i1370, ptr %hdr.i1368, align 4
  %1327 = icmp eq i64 %rc1.i1370, 0
  br i1 %1327, label %do_free.i1371, label %bucle_arc_release.exit1383

do_free.i1371:                                    ; preds = %do_release.i1367
  %tidp.i1372 = getelementptr i8, ptr %1325, i64 -8
  %tid.i1373 = load i32, ptr %tidp.i1372, align 4
  %1328 = add i32 %tid.i1373, -1
  %1329 = icmp ult i32 %1328, 63
  br i1 %1329, label %lookup_desc.i1375, label %skip_dtor.i1374

lookup_desc.i1375:                                ; preds = %do_free.i1371
  %idx.i1376 = zext nneg i32 %tid.i1373 to i64
  %slot.i1377 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1376
  %desc.i1378 = load ptr, ptr %slot.i1377, align 8
  %1330 = icmp eq ptr %desc.i1378, null
  br i1 %1330, label %skip_dtor.i1374, label %read_dtor.i1379

read_dtor.i1379:                                  ; preds = %lookup_desc.i1375
  %dtorp.i1380 = getelementptr inbounds nuw i8, ptr %desc.i1378, i64 16
  %dtor.i1381 = load ptr, ptr %dtorp.i1380, align 8
  %1331 = icmp eq ptr %dtor.i1381, null
  br i1 %1331, label %skip_dtor.i1374, label %call_dtor.i1382

call_dtor.i1382:                                  ; preds = %read_dtor.i1379
  tail call void %dtor.i1381(ptr nonnull %1325)
  br label %skip_dtor.i1374

skip_dtor.i1374:                                  ; preds = %call_dtor.i1382, %read_dtor.i1379, %lookup_desc.i1375, %do_free.i1371
  tail call void @bucle_pool_free(ptr %hdr.i1368)
  br label %bucle_arc_release.exit1383

bucle_arc_release.exit1383:                       ; preds = %bucle_arc_release.exit1366, %do_release.i1367, %skip_dtor.i1374
  %1332 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 8), align 8
  %1333 = icmp eq ptr %1332, null
  br i1 %1333, label %bucle_arc_release.exit1400, label %do_release.i1384

do_release.i1384:                                 ; preds = %bucle_arc_release.exit1383
  %hdr.i1385 = getelementptr i8, ptr %1332, i64 -16
  %rc.i1386 = load i64, ptr %hdr.i1385, align 4
  %rc1.i1387 = add i64 %rc.i1386, -1
  store i64 %rc1.i1387, ptr %hdr.i1385, align 4
  %1334 = icmp eq i64 %rc1.i1387, 0
  br i1 %1334, label %do_free.i1388, label %bucle_arc_release.exit1400

do_free.i1388:                                    ; preds = %do_release.i1384
  %tidp.i1389 = getelementptr i8, ptr %1332, i64 -8
  %tid.i1390 = load i32, ptr %tidp.i1389, align 4
  %1335 = add i32 %tid.i1390, -1
  %1336 = icmp ult i32 %1335, 63
  br i1 %1336, label %lookup_desc.i1392, label %skip_dtor.i1391

lookup_desc.i1392:                                ; preds = %do_free.i1388
  %idx.i1393 = zext nneg i32 %tid.i1390 to i64
  %slot.i1394 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1393
  %desc.i1395 = load ptr, ptr %slot.i1394, align 8
  %1337 = icmp eq ptr %desc.i1395, null
  br i1 %1337, label %skip_dtor.i1391, label %read_dtor.i1396

read_dtor.i1396:                                  ; preds = %lookup_desc.i1392
  %dtorp.i1397 = getelementptr inbounds nuw i8, ptr %desc.i1395, i64 16
  %dtor.i1398 = load ptr, ptr %dtorp.i1397, align 8
  %1338 = icmp eq ptr %dtor.i1398, null
  br i1 %1338, label %skip_dtor.i1391, label %call_dtor.i1399

call_dtor.i1399:                                  ; preds = %read_dtor.i1396
  tail call void %dtor.i1398(ptr nonnull %1332)
  br label %skip_dtor.i1391

skip_dtor.i1391:                                  ; preds = %call_dtor.i1399, %read_dtor.i1396, %lookup_desc.i1392, %do_free.i1388
  tail call void @bucle_pool_free(ptr %hdr.i1385)
  br label %bucle_arc_release.exit1400

bucle_arc_release.exit1400:                       ; preds = %bucle_arc_release.exit1383, %do_release.i1384, %skip_dtor.i1391
  %1339 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 16), align 16
  %1340 = icmp eq ptr %1339, null
  br i1 %1340, label %bucle_arc_release.exit1417, label %do_release.i1401

do_release.i1401:                                 ; preds = %bucle_arc_release.exit1400
  %hdr.i1402 = getelementptr i8, ptr %1339, i64 -16
  %rc.i1403 = load i64, ptr %hdr.i1402, align 4
  %rc1.i1404 = add i64 %rc.i1403, -1
  store i64 %rc1.i1404, ptr %hdr.i1402, align 4
  %1341 = icmp eq i64 %rc1.i1404, 0
  br i1 %1341, label %do_free.i1405, label %bucle_arc_release.exit1417

do_free.i1405:                                    ; preds = %do_release.i1401
  %tidp.i1406 = getelementptr i8, ptr %1339, i64 -8
  %tid.i1407 = load i32, ptr %tidp.i1406, align 4
  %1342 = add i32 %tid.i1407, -1
  %1343 = icmp ult i32 %1342, 63
  br i1 %1343, label %lookup_desc.i1409, label %skip_dtor.i1408

lookup_desc.i1409:                                ; preds = %do_free.i1405
  %idx.i1410 = zext nneg i32 %tid.i1407 to i64
  %slot.i1411 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1410
  %desc.i1412 = load ptr, ptr %slot.i1411, align 8
  %1344 = icmp eq ptr %desc.i1412, null
  br i1 %1344, label %skip_dtor.i1408, label %read_dtor.i1413

read_dtor.i1413:                                  ; preds = %lookup_desc.i1409
  %dtorp.i1414 = getelementptr inbounds nuw i8, ptr %desc.i1412, i64 16
  %dtor.i1415 = load ptr, ptr %dtorp.i1414, align 8
  %1345 = icmp eq ptr %dtor.i1415, null
  br i1 %1345, label %skip_dtor.i1408, label %call_dtor.i1416

call_dtor.i1416:                                  ; preds = %read_dtor.i1413
  tail call void %dtor.i1415(ptr nonnull %1339)
  br label %skip_dtor.i1408

skip_dtor.i1408:                                  ; preds = %call_dtor.i1416, %read_dtor.i1413, %lookup_desc.i1409, %do_free.i1405
  tail call void @bucle_pool_free(ptr %hdr.i1402)
  br label %bucle_arc_release.exit1417

bucle_arc_release.exit1417:                       ; preds = %bucle_arc_release.exit1400, %do_release.i1401, %skip_dtor.i1408
  %1346 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.q, i64 24), align 8
  %1347 = icmp eq ptr %1346, null
  br i1 %1347, label %bucle_arc_release.exit1434, label %do_release.i1418

do_release.i1418:                                 ; preds = %bucle_arc_release.exit1417
  %hdr.i1419 = getelementptr i8, ptr %1346, i64 -16
  %rc.i1420 = load i64, ptr %hdr.i1419, align 4
  %rc1.i1421 = add i64 %rc.i1420, -1
  store i64 %rc1.i1421, ptr %hdr.i1419, align 4
  %1348 = icmp eq i64 %rc1.i1421, 0
  br i1 %1348, label %do_free.i1422, label %bucle_arc_release.exit1434

do_free.i1422:                                    ; preds = %do_release.i1418
  %tidp.i1423 = getelementptr i8, ptr %1346, i64 -8
  %tid.i1424 = load i32, ptr %tidp.i1423, align 4
  %1349 = add i32 %tid.i1424, -1
  %1350 = icmp ult i32 %1349, 63
  br i1 %1350, label %lookup_desc.i1426, label %skip_dtor.i1425

lookup_desc.i1426:                                ; preds = %do_free.i1422
  %idx.i1427 = zext nneg i32 %tid.i1424 to i64
  %slot.i1428 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1427
  %desc.i1429 = load ptr, ptr %slot.i1428, align 8
  %1351 = icmp eq ptr %desc.i1429, null
  br i1 %1351, label %skip_dtor.i1425, label %read_dtor.i1430

read_dtor.i1430:                                  ; preds = %lookup_desc.i1426
  %dtorp.i1431 = getelementptr inbounds nuw i8, ptr %desc.i1429, i64 16
  %dtor.i1432 = load ptr, ptr %dtorp.i1431, align 8
  %1352 = icmp eq ptr %dtor.i1432, null
  br i1 %1352, label %skip_dtor.i1425, label %call_dtor.i1433

call_dtor.i1433:                                  ; preds = %read_dtor.i1430
  tail call void %dtor.i1432(ptr nonnull %1346)
  br label %skip_dtor.i1425

skip_dtor.i1425:                                  ; preds = %call_dtor.i1433, %read_dtor.i1430, %lookup_desc.i1426, %do_free.i1422
  tail call void @bucle_pool_free(ptr %hdr.i1419)
  br label %bucle_arc_release.exit1434

bucle_arc_release.exit1434:                       ; preds = %bucle_arc_release.exit1417, %do_release.i1418, %skip_dtor.i1425
  %1353 = load ptr, ptr @__bucle.src.1.p, align 8
  %1354 = icmp eq ptr %1353, null
  br i1 %1354, label %bucle_arc_release.exit1451, label %do_release.i1435

do_release.i1435:                                 ; preds = %bucle_arc_release.exit1434
  %hdr.i1436 = getelementptr i8, ptr %1353, i64 -16
  %rc.i1437 = load i64, ptr %hdr.i1436, align 4
  %rc1.i1438 = add i64 %rc.i1437, -1
  store i64 %rc1.i1438, ptr %hdr.i1436, align 4
  %1355 = icmp eq i64 %rc1.i1438, 0
  br i1 %1355, label %do_free.i1439, label %bucle_arc_release.exit1451

do_free.i1439:                                    ; preds = %do_release.i1435
  %tidp.i1440 = getelementptr i8, ptr %1353, i64 -8
  %tid.i1441 = load i32, ptr %tidp.i1440, align 4
  %1356 = add i32 %tid.i1441, -1
  %1357 = icmp ult i32 %1356, 63
  br i1 %1357, label %lookup_desc.i1443, label %skip_dtor.i1442

lookup_desc.i1443:                                ; preds = %do_free.i1439
  %idx.i1444 = zext nneg i32 %tid.i1441 to i64
  %slot.i1445 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1444
  %desc.i1446 = load ptr, ptr %slot.i1445, align 8
  %1358 = icmp eq ptr %desc.i1446, null
  br i1 %1358, label %skip_dtor.i1442, label %read_dtor.i1447

read_dtor.i1447:                                  ; preds = %lookup_desc.i1443
  %dtorp.i1448 = getelementptr inbounds nuw i8, ptr %desc.i1446, i64 16
  %dtor.i1449 = load ptr, ptr %dtorp.i1448, align 8
  %1359 = icmp eq ptr %dtor.i1449, null
  br i1 %1359, label %skip_dtor.i1442, label %call_dtor.i1450

call_dtor.i1450:                                  ; preds = %read_dtor.i1447
  tail call void %dtor.i1449(ptr nonnull %1353)
  br label %skip_dtor.i1442

skip_dtor.i1442:                                  ; preds = %call_dtor.i1450, %read_dtor.i1447, %lookup_desc.i1443, %do_free.i1439
  tail call void @bucle_pool_free(ptr %hdr.i1436)
  br label %bucle_arc_release.exit1451

bucle_arc_release.exit1451:                       ; preds = %bucle_arc_release.exit1434, %do_release.i1435, %skip_dtor.i1442
  %1360 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.p, i64 8), align 8
  %1361 = icmp eq ptr %1360, null
  br i1 %1361, label %bucle_arc_release.exit1468, label %do_release.i1452

do_release.i1452:                                 ; preds = %bucle_arc_release.exit1451
  %hdr.i1453 = getelementptr i8, ptr %1360, i64 -16
  %rc.i1454 = load i64, ptr %hdr.i1453, align 4
  %rc1.i1455 = add i64 %rc.i1454, -1
  store i64 %rc1.i1455, ptr %hdr.i1453, align 4
  %1362 = icmp eq i64 %rc1.i1455, 0
  br i1 %1362, label %do_free.i1456, label %bucle_arc_release.exit1468

do_free.i1456:                                    ; preds = %do_release.i1452
  %tidp.i1457 = getelementptr i8, ptr %1360, i64 -8
  %tid.i1458 = load i32, ptr %tidp.i1457, align 4
  %1363 = add i32 %tid.i1458, -1
  %1364 = icmp ult i32 %1363, 63
  br i1 %1364, label %lookup_desc.i1460, label %skip_dtor.i1459

lookup_desc.i1460:                                ; preds = %do_free.i1456
  %idx.i1461 = zext nneg i32 %tid.i1458 to i64
  %slot.i1462 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i1461
  %desc.i1463 = load ptr, ptr %slot.i1462, align 8
  %1365 = icmp eq ptr %desc.i1463, null
  br i1 %1365, label %skip_dtor.i1459, label %read_dtor.i1464

read_dtor.i1464:                                  ; preds = %lookup_desc.i1460
  %dtorp.i1465 = getelementptr inbounds nuw i8, ptr %desc.i1463, i64 16
  %dtor.i1466 = load ptr, ptr %dtorp.i1465, align 8
  %1366 = icmp eq ptr %dtor.i1466, null
  br i1 %1366, label %skip_dtor.i1459, label %call_dtor.i1467

call_dtor.i1467:                                  ; preds = %read_dtor.i1464
  tail call void %dtor.i1466(ptr nonnull %1360)
  br label %skip_dtor.i1459

skip_dtor.i1459:                                  ; preds = %call_dtor.i1467, %read_dtor.i1464, %lookup_desc.i1460, %do_free.i1456
  tail call void @bucle_pool_free(ptr %hdr.i1453)
  br label %bucle_arc_release.exit1468

bucle_arc_release.exit1468:                       ; preds = %bucle_arc_release.exit1451, %do_release.i1452, %skip_dtor.i1459
  ret i32 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #2 {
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
  tail call void @bucle_pool_free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = icmp eq ptr %3, %4
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  tail call void @bucle_pool_free(ptr noundef %3)
  br label %7

7:                                                ; preds = %1, %6
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #6 {
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %7

7:                                                ; preds = %0, %bucle_arc_register_type.exit
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #6 {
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

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @pascal_string_alloc(i64 noundef %0) unnamed_addr #6 {
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %count.i = load i32, ptr @bucle_arc_count, align 4
  %5 = icmp ugt i32 %count.i, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kPascalStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #23
  unreachable

12:                                               ; preds = %8
  %13 = add nuw nsw i64 %0, 56
  %14 = and i64 %13, 9223372036854775792
  %count.i5 = load i32, ptr @bucle_arc_count, align 4
  %15 = icmp eq i32 %9, 0
  %16 = icmp uge i32 %9, %count.i5
  %17 = or i1 %15, %16
  br i1 %17, label %bucle_arc_alloc_sized.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %12
  %idx.i6 = sext i32 %9 to i64
  %slot.i7 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6
  %desc.i = load ptr, ptr %slot.i7, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %14)
  %19 = icmp eq ptr %hdr.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread, label %bucle_arc_alloc_sized.exit

bucle_arc_alloc_sized.exit:                       ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %20 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %21, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %22 = icmp eq ptr %payload.i, null
  br i1 %22, label %bucle_arc_alloc_sized.exit.thread, label %23

bucle_arc_alloc_sized.exit.thread:                ; preds = %12, %lookup.i, %alloc.i, %bucle_arc_alloc_sized.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #23
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !22
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !23
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !16
  store i8 0, ptr %26, align 8, !tbaa !21
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #7 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %2 = icmp eq i32 %0, 0
  %3 = icmp uge i32 %0, %count
  %4 = or i1 %2, %3
  %5 = icmp ugt i64 %1, 9223372036854775791
  %6 = or i1 %5, %4
  br i1 %6, label %common.ret, label %lookup

lookup:                                           ; preds = %entry
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %7 = icmp eq ptr %desc, null
  br i1 %7, label %common.ret, label %alloc

alloc:                                            ; preds = %lookup
  %total = add nuw nsw i64 %1, 16
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %10, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !16
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !21
  store i64 %1, ptr %3, align 8, !tbaa !22
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #8 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !22
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !22
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !16
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !16
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !16
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !16
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !21
  store i64 %13, ptr %14, align 8, !tbaa !22
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %7) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.9) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.3) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.29)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #15 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !26
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !29
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !30
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !24
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !31
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !32
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !32
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !33
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !24
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !31
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !24
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !32
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !24
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !7
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !7
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #25
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !29
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !34
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !33
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !26
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !30
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !35
  store ptr %58, ptr %9, align 8, !tbaa !24
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !34
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !26
  store ptr %27, ptr %9, align 8, !tbaa !24
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !30
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !36
  store ptr %75, ptr %74, align 8, !tbaa !26
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !30
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !35
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !35
  store ptr %82, ptr %83, align 8, !tbaa !38
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #25
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !38
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !40
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #17 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !40
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !41

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.16) #26
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !38
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !26
  store ptr %15, ptr %9, align 8, !tbaa !36
  store ptr %9, ptr %14, align 8, !tbaa !26
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !35
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !35
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !33
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !24
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !26
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !30
  store i32 0, ptr %16, align 8, !tbaa !35
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !34
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !31
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !32
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !32
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !24
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !31
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !34
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !7
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !24
  store ptr %53, ptr %10, align 8, !tbaa !32
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !24
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !7
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !24
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !31
  store ptr %58, ptr %10, align 8, !tbaa !32
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !31
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !24
  store i32 1, ptr %31, align 8, !tbaa !34
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #18 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef nonnull @.str.2.18) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.20, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.30)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %0)
  %6 = extractvalue { i64, i1 } %5, 1
  br i1 %6, label %23, label %7

7:                                                ; preds = %4, %2
  %8 = mul i64 %1, %0
  %9 = icmp ult i64 %8, 257
  br i1 %9, label %10, label %14

10:                                               ; preds = %7
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %8)
  %12 = icmp eq ptr %11, null
  br i1 %12, label %23, label %13

13:                                               ; preds = %10
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %11, i8 0, i64 range(i64 0, 257) %8, i1 false)
  br label %23

14:                                               ; preds = %7
  %15 = icmp ugt i64 %8, -17
  br i1 %15, label %23, label %16

16:                                               ; preds = %14
  %17 = add nuw i64 %8, 16
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #27
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !40
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #20

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #21 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !40
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !41

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.17) #26
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !38
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #28
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !33
  %29 = zext i32 %28 to i64
  %30 = shl nuw nsw i64 %29, 4
  %31 = icmp ugt i64 %1, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %26
  %33 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  %34 = icmp eq ptr %33, null
  br i1 %34, label %36, label %35

35:                                               ; preds = %32
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %33, ptr nonnull align 1 %0, i64 range(i64 0, 68719476721) %30, i1 false)
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

36:                                               ; preds = %14, %26, %32, %35, %18, %20, %4
  %37 = phi ptr [ %5, %4 ], [ null, %14 ], [ null, %18 ], [ %25, %20 ], [ %0, %26 ], [ %33, %35 ], [ null, %32 ]
  ret ptr %37
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nounwind }
attributes #24 = { cold noreturn nounwind }
attributes #25 = { allocsize(0) }
attributes #26 = { cold noreturn }
attributes #27 = { allocsize(0,1) }
attributes #28 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!6 = !{!"clang version 22.1.8"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{!17, !19, i64 16}
!17 = !{!"BucleString", !18, i64 0, !18, i64 8, !19, i64 16}
!18 = !{!"long long", !9, i64 0}
!19 = !{!"p1 omnipotent char", !20, i64 0}
!20 = !{!"any pointer", !9, i64 0}
!21 = !{!9, !9, i64 0}
!22 = !{!17, !18, i64 0}
!23 = !{!17, !18, i64 8}
!24 = !{!25, !25, i64 0}
!25 = !{!"p1 _ZTS8PoolPage", !20, i64 0}
!26 = !{!27, !28, i64 16}
!27 = !{!"PoolPage", !25, i64 0, !25, i64 8, !28, i64 16, !19, i64 24, !19, i64 32, !8, i64 40, !8, i64 44, !8, i64 48}
!28 = !{!"p1 _ZTS8PoolFree", !20, i64 0}
!29 = !{!27, !19, i64 32}
!30 = !{!27, !19, i64 24}
!31 = !{!27, !25, i64 8}
!32 = !{!27, !25, i64 0}
!33 = !{!27, !8, i64 44}
!34 = !{!27, !8, i64 48}
!35 = !{!27, !8, i64 40}
!36 = !{!37, !28, i64 0}
!37 = !{!"PoolFree", !28, i64 0}
!38 = !{!39, !25, i64 0}
!39 = !{!"PoolHeader", !25, i64 0, !18, i64 8}
!40 = !{!39, !18, i64 8}
!41 = !{!"branch_weights", !"expected", i32 2000, i32 1}
