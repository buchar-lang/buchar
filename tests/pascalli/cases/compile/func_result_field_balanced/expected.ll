; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.x = local_unnamed_addr global { i64, ptr, [2 x i64] } zeroinitializer
@__bucle.src.1.g = local_unnamed_addr global ptr null
@__bucle.src.1.s = local_unnamed_addr global ptr null
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.6 = private unnamed_addr constant [29 x i8] c"runtime error: string index \00", align 1
@.str.7 = private unnamed_addr constant [38 x i8] c" out of range for a string of length \00", align 1
@.str.18 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.21 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.29 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.30 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.31 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.33 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.42 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.43 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  %6 = tail call { i64, ptr, [2 x i64] } @__bucle.src.4.make()
  %7 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %pascal_strings_init.exit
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
  tail call void %dtor.i(ptr nonnull %7)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %do_release.i, %skip_dtor.i
  %.elt = extractvalue { i64, ptr, [2 x i64] } %6, 0
  store i64 %.elt, ptr @__bucle.src.1.x, align 16
  %.elt78 = extractvalue { i64, ptr, [2 x i64] } %6, 1
  store ptr %.elt78, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %.elt79 = extractvalue { i64, ptr, [2 x i64] } %6, 2
  %.elt79.elt = extractvalue [2 x i64] %.elt79, 0
  store i64 %.elt79.elt, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 16), align 16
  %.elt79.elt80 = extractvalue [2 x i64] %.elt79, 1
  store i64 %.elt79.elt80, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 24), align 8
  %14 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.elt)
  %15 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !18
  store i8 32, ptr %17, align 1
  %18 = load ptr, ptr %16, align 8, !tbaa !18
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 1
  store i8 0, ptr %19, align 1, !tbaa !23
  store i64 1, ptr %15, align 8, !tbaa !24
  %20 = load ptr, ptr %16, align 8, !tbaa !18
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %20) #27
  %22 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %23 = icmp eq ptr %22, null
  br i1 %23, label %write_cstr.exit, label %24

24:                                               ; preds = %bucle_arc_release.exit
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !18
  br label %write_cstr.exit

write_cstr.exit:                                  ; preds = %bucle_arc_release.exit, %24
  %27 = phi ptr [ %26, %24 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit ]
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %27) #27
  %29 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !18
  store i8 32, ptr %31, align 1
  %32 = load ptr, ptr %30, align 8, !tbaa !18
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 1
  store i8 0, ptr %33, align 1, !tbaa !23
  store i64 1, ptr %29, align 8, !tbaa !24
  %34 = load ptr, ptr %30, align 8, !tbaa !18
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %34) #27
  %36 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 24), align 8
  %37 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %36)
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i86 = getelementptr i8, ptr %29, i64 -16
  %rc.i87 = load i64, ptr %hdr.i86, align 8
  %rc1.i88 = add i64 %rc.i87, -1
  store i64 %rc1.i88, ptr %hdr.i86, align 8
  %38 = icmp eq i64 %rc1.i88, 0
  br i1 %38, label %do_free.i89, label %bucle_arc_release.exit101

do_free.i89:                                      ; preds = %write_cstr.exit
  %tidp.i90 = getelementptr i8, ptr %29, i64 -8
  %tid.i91 = load i32, ptr %tidp.i90, align 4
  %39 = add i32 %tid.i91, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i93, label %skip_dtor.i92

lookup_desc.i93:                                  ; preds = %do_free.i89
  %idx.i94 = zext nneg i32 %tid.i91 to i64
  %slot.i95 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i94
  %desc.i96 = load ptr, ptr %slot.i95, align 8
  %41 = icmp eq ptr %desc.i96, null
  br i1 %41, label %skip_dtor.i92, label %read_dtor.i97

read_dtor.i97:                                    ; preds = %lookup_desc.i93
  %dtorp.i98 = getelementptr inbounds nuw i8, ptr %desc.i96, i64 16
  %dtor.i99 = load ptr, ptr %dtorp.i98, align 8
  %42 = icmp eq ptr %dtor.i99, null
  br i1 %42, label %skip_dtor.i92, label %call_dtor.i100

call_dtor.i100:                                   ; preds = %read_dtor.i97
  tail call void %dtor.i99(ptr nonnull %29)
  br label %skip_dtor.i92

skip_dtor.i92:                                    ; preds = %call_dtor.i100, %read_dtor.i97, %lookup_desc.i93, %do_free.i89
  tail call void @bucle_pool_free(ptr %hdr.i86)
  br label %bucle_arc_release.exit101

bucle_arc_release.exit101:                        ; preds = %write_cstr.exit, %skip_dtor.i92
  %hdr.i103 = getelementptr i8, ptr %15, i64 -16
  %rc.i104 = load i64, ptr %hdr.i103, align 4
  %rc1.i105 = add i64 %rc.i104, -1
  store i64 %rc1.i105, ptr %hdr.i103, align 4
  %43 = icmp eq i64 %rc1.i105, 0
  br i1 %43, label %do_free.i106, label %bucle_arc_release.exit118

do_free.i106:                                     ; preds = %bucle_arc_release.exit101
  %tidp.i107 = getelementptr i8, ptr %15, i64 -8
  %tid.i108 = load i32, ptr %tidp.i107, align 4
  %44 = add i32 %tid.i108, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i110, label %skip_dtor.i109

lookup_desc.i110:                                 ; preds = %do_free.i106
  %idx.i111 = zext nneg i32 %tid.i108 to i64
  %slot.i112 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i111
  %desc.i113 = load ptr, ptr %slot.i112, align 8
  %46 = icmp eq ptr %desc.i113, null
  br i1 %46, label %skip_dtor.i109, label %read_dtor.i114

read_dtor.i114:                                   ; preds = %lookup_desc.i110
  %dtorp.i115 = getelementptr inbounds nuw i8, ptr %desc.i113, i64 16
  %dtor.i116 = load ptr, ptr %dtorp.i115, align 8
  %47 = icmp eq ptr %dtor.i116, null
  br i1 %47, label %skip_dtor.i109, label %call_dtor.i117

call_dtor.i117:                                   ; preds = %read_dtor.i114
  tail call void %dtor.i116(ptr nonnull %15)
  br label %skip_dtor.i109

skip_dtor.i109:                                   ; preds = %call_dtor.i117, %read_dtor.i114, %lookup_desc.i110, %do_free.i106
  tail call void @bucle_pool_free(ptr %hdr.i103)
  br label %bucle_arc_release.exit118

bucle_arc_release.exit118:                        ; preds = %bucle_arc_release.exit101, %skip_dtor.i109
  %48 = tail call { i64, ptr, [2 x i64] } @__bucle.src.4.make()
  %.fca.0.extract66 = extractvalue { i64, ptr, [2 x i64] } %48, 0
  %.fca.1.extract68 = extractvalue { i64, ptr, [2 x i64] } %48, 1
  %49 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.0.extract66)
  %50 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !18
  store i8 32, ptr %52, align 1
  %53 = load ptr, ptr %51, align 8, !tbaa !18
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 1
  store i8 0, ptr %54, align 1, !tbaa !23
  store i64 1, ptr %50, align 8, !tbaa !24
  %55 = load ptr, ptr %51, align 8, !tbaa !18
  %56 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %55) #27
  %57 = tail call { i64, ptr, [2 x i64] } @__bucle.src.4.make()
  %.fca.1.extract55 = extractvalue { i64, ptr, [2 x i64] } %57, 1
  %58 = icmp eq ptr %.fca.1.extract55, null
  br i1 %58, label %write_cstr.exit119, label %59

59:                                               ; preds = %bucle_arc_release.exit118
  %60 = getelementptr inbounds nuw i8, ptr %.fca.1.extract55, i64 16
  %61 = load ptr, ptr %60, align 8, !tbaa !18
  br label %write_cstr.exit119

write_cstr.exit119:                               ; preds = %bucle_arc_release.exit118, %59
  %62 = phi ptr [ %61, %59 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit118 ]
  %63 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %62) #27
  %64 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !18
  store i8 32, ptr %66, align 1
  %67 = load ptr, ptr %65, align 8, !tbaa !18
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 1
  store i8 0, ptr %68, align 1, !tbaa !23
  store i64 1, ptr %64, align 8, !tbaa !24
  %69 = load ptr, ptr %65, align 8, !tbaa !18
  %70 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %69) #27
  %71 = tail call { i64, ptr, [2 x i64] } @__bucle.src.4.make()
  %.fca.1.extract44 = extractvalue { i64, ptr, [2 x i64] } %71, 1
  %.fca.2.1.extract48 = extractvalue { i64, ptr, [2 x i64] } %71, 2, 1
  %72 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.2.1.extract48)
  %73 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 16
  %75 = load ptr, ptr %74, align 8, !tbaa !18
  store i8 32, ptr %75, align 1
  %76 = load ptr, ptr %74, align 8, !tbaa !18
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 1
  store i8 0, ptr %77, align 1, !tbaa !23
  store i64 1, ptr %73, align 8, !tbaa !24
  %78 = load ptr, ptr %74, align 8, !tbaa !18
  %79 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %78) #27
  %80 = tail call { i64, ptr, [2 x i64] } @__bucle.src.4.make()
  %.fca.1.extract31 = extractvalue { i64, ptr, [2 x i64] } %80, 1
  %81 = icmp eq ptr %.fca.1.extract31, null
  br i1 %81, label %bucle_string_arc_length.exit.thread, label %bucle_string_arc_length.exit

bucle_string_arc_length.exit:                     ; preds = %write_cstr.exit119
  %82 = load i64, ptr %.fca.1.extract31, align 8, !tbaa !24
  %83 = icmp sgt i64 %82, 0
  br i1 %83, label %do_release.i122, label %bucle_string_arc_length.exit.thread

bucle_string_arc_length.exit.thread:              ; preds = %write_cstr.exit119, %bucle_string_arc_length.exit
  %84 = phi i64 [ %82, %bucle_string_arc_length.exit ], [ 0, %write_cstr.exit119 ]
  tail call fastcc void @string_index_error(i64 noundef 1, i64 noundef %84)
  unreachable

do_release.i122:                                  ; preds = %bucle_string_arc_length.exit
  %85 = getelementptr inbounds nuw i8, ptr %.fca.1.extract31, i64 16
  %86 = load ptr, ptr %85, align 8, !tbaa !18
  %87 = load i8, ptr %86, align 1, !tbaa !23
  %88 = zext i8 %87 to i32
  %putchar.i120 = tail call i32 @putchar(i32 %88)
  %putchar.i121 = tail call i32 @putchar(i32 10)
  %hdr.i123 = getelementptr i8, ptr %.fca.1.extract31, i64 -16
  %rc.i124 = load i64, ptr %hdr.i123, align 8
  %rc1.i125 = add i64 %rc.i124, -1
  store i64 %rc1.i125, ptr %hdr.i123, align 8
  %89 = icmp eq i64 %rc1.i125, 0
  br i1 %89, label %do_free.i126, label %bucle_arc_release.exit138

do_free.i126:                                     ; preds = %do_release.i122
  %tidp.i127 = getelementptr i8, ptr %.fca.1.extract31, i64 -8
  %tid.i128 = load i32, ptr %tidp.i127, align 4
  %90 = add i32 %tid.i128, -1
  %91 = icmp ult i32 %90, 63
  br i1 %91, label %lookup_desc.i130, label %skip_dtor.i129

lookup_desc.i130:                                 ; preds = %do_free.i126
  %idx.i131 = zext nneg i32 %tid.i128 to i64
  %slot.i132 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i131
  %desc.i133 = load ptr, ptr %slot.i132, align 8
  %92 = icmp eq ptr %desc.i133, null
  br i1 %92, label %skip_dtor.i129, label %read_dtor.i134

read_dtor.i134:                                   ; preds = %lookup_desc.i130
  %dtorp.i135 = getelementptr inbounds nuw i8, ptr %desc.i133, i64 16
  %dtor.i136 = load ptr, ptr %dtorp.i135, align 8
  %93 = icmp eq ptr %dtor.i136, null
  br i1 %93, label %skip_dtor.i129, label %call_dtor.i137

call_dtor.i137:                                   ; preds = %read_dtor.i134
  tail call void %dtor.i136(ptr nonnull %.fca.1.extract31)
  br label %skip_dtor.i129

skip_dtor.i129:                                   ; preds = %call_dtor.i137, %read_dtor.i134, %lookup_desc.i130, %do_free.i126
  tail call void @bucle_pool_free(ptr %hdr.i123)
  br label %bucle_arc_release.exit138

bucle_arc_release.exit138:                        ; preds = %do_release.i122, %skip_dtor.i129
  %94 = icmp eq ptr %.fca.1.extract44, null
  br i1 %94, label %bucle_arc_release.exit155, label %do_release.i139

do_release.i139:                                  ; preds = %bucle_arc_release.exit138
  %hdr.i140 = getelementptr i8, ptr %.fca.1.extract44, i64 -16
  %rc.i141 = load i64, ptr %hdr.i140, align 4
  %rc1.i142 = add i64 %rc.i141, -1
  store i64 %rc1.i142, ptr %hdr.i140, align 4
  %95 = icmp eq i64 %rc1.i142, 0
  br i1 %95, label %do_free.i143, label %bucle_arc_release.exit155

do_free.i143:                                     ; preds = %do_release.i139
  %tidp.i144 = getelementptr i8, ptr %.fca.1.extract44, i64 -8
  %tid.i145 = load i32, ptr %tidp.i144, align 4
  %96 = add i32 %tid.i145, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i147, label %skip_dtor.i146

lookup_desc.i147:                                 ; preds = %do_free.i143
  %idx.i148 = zext nneg i32 %tid.i145 to i64
  %slot.i149 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i148
  %desc.i150 = load ptr, ptr %slot.i149, align 8
  %98 = icmp eq ptr %desc.i150, null
  br i1 %98, label %skip_dtor.i146, label %read_dtor.i151

read_dtor.i151:                                   ; preds = %lookup_desc.i147
  %dtorp.i152 = getelementptr inbounds nuw i8, ptr %desc.i150, i64 16
  %dtor.i153 = load ptr, ptr %dtorp.i152, align 8
  %99 = icmp eq ptr %dtor.i153, null
  br i1 %99, label %skip_dtor.i146, label %call_dtor.i154

call_dtor.i154:                                   ; preds = %read_dtor.i151
  tail call void %dtor.i153(ptr nonnull %.fca.1.extract44)
  br label %skip_dtor.i146

skip_dtor.i146:                                   ; preds = %call_dtor.i154, %read_dtor.i151, %lookup_desc.i147, %do_free.i143
  tail call void @bucle_pool_free(ptr %hdr.i140)
  br label %bucle_arc_release.exit155

bucle_arc_release.exit155:                        ; preds = %bucle_arc_release.exit138, %do_release.i139, %skip_dtor.i146
  br i1 %58, label %bucle_arc_release.exit172, label %do_release.i156

do_release.i156:                                  ; preds = %bucle_arc_release.exit155
  %hdr.i157 = getelementptr i8, ptr %.fca.1.extract55, i64 -16
  %rc.i158 = load i64, ptr %hdr.i157, align 4
  %rc1.i159 = add i64 %rc.i158, -1
  store i64 %rc1.i159, ptr %hdr.i157, align 4
  %100 = icmp eq i64 %rc1.i159, 0
  br i1 %100, label %do_free.i160, label %bucle_arc_release.exit172

do_free.i160:                                     ; preds = %do_release.i156
  %tidp.i161 = getelementptr i8, ptr %.fca.1.extract55, i64 -8
  %tid.i162 = load i32, ptr %tidp.i161, align 4
  %101 = add i32 %tid.i162, -1
  %102 = icmp ult i32 %101, 63
  br i1 %102, label %lookup_desc.i164, label %skip_dtor.i163

lookup_desc.i164:                                 ; preds = %do_free.i160
  %idx.i165 = zext nneg i32 %tid.i162 to i64
  %slot.i166 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i165
  %desc.i167 = load ptr, ptr %slot.i166, align 8
  %103 = icmp eq ptr %desc.i167, null
  br i1 %103, label %skip_dtor.i163, label %read_dtor.i168

read_dtor.i168:                                   ; preds = %lookup_desc.i164
  %dtorp.i169 = getelementptr inbounds nuw i8, ptr %desc.i167, i64 16
  %dtor.i170 = load ptr, ptr %dtorp.i169, align 8
  %104 = icmp eq ptr %dtor.i170, null
  br i1 %104, label %skip_dtor.i163, label %call_dtor.i171

call_dtor.i171:                                   ; preds = %read_dtor.i168
  tail call void %dtor.i170(ptr nonnull %.fca.1.extract55)
  br label %skip_dtor.i163

skip_dtor.i163:                                   ; preds = %call_dtor.i171, %read_dtor.i168, %lookup_desc.i164, %do_free.i160
  tail call void @bucle_pool_free(ptr %hdr.i157)
  br label %bucle_arc_release.exit172

bucle_arc_release.exit172:                        ; preds = %bucle_arc_release.exit155, %do_release.i156, %skip_dtor.i163
  %105 = icmp eq ptr %.fca.1.extract68, null
  br i1 %105, label %bucle_arc_release.exit189, label %do_release.i173

do_release.i173:                                  ; preds = %bucle_arc_release.exit172
  %hdr.i174 = getelementptr i8, ptr %.fca.1.extract68, i64 -16
  %rc.i175 = load i64, ptr %hdr.i174, align 4
  %rc1.i176 = add i64 %rc.i175, -1
  store i64 %rc1.i176, ptr %hdr.i174, align 4
  %106 = icmp eq i64 %rc1.i176, 0
  br i1 %106, label %do_free.i177, label %bucle_arc_release.exit189

do_free.i177:                                     ; preds = %do_release.i173
  %tidp.i178 = getelementptr i8, ptr %.fca.1.extract68, i64 -8
  %tid.i179 = load i32, ptr %tidp.i178, align 4
  %107 = add i32 %tid.i179, -1
  %108 = icmp ult i32 %107, 63
  br i1 %108, label %lookup_desc.i181, label %skip_dtor.i180

lookup_desc.i181:                                 ; preds = %do_free.i177
  %idx.i182 = zext nneg i32 %tid.i179 to i64
  %slot.i183 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i182
  %desc.i184 = load ptr, ptr %slot.i183, align 8
  %109 = icmp eq ptr %desc.i184, null
  br i1 %109, label %skip_dtor.i180, label %read_dtor.i185

read_dtor.i185:                                   ; preds = %lookup_desc.i181
  %dtorp.i186 = getelementptr inbounds nuw i8, ptr %desc.i184, i64 16
  %dtor.i187 = load ptr, ptr %dtorp.i186, align 8
  %110 = icmp eq ptr %dtor.i187, null
  br i1 %110, label %skip_dtor.i180, label %call_dtor.i188

call_dtor.i188:                                   ; preds = %read_dtor.i185
  tail call void %dtor.i187(ptr nonnull %.fca.1.extract68)
  br label %skip_dtor.i180

skip_dtor.i180:                                   ; preds = %call_dtor.i188, %read_dtor.i185, %lookup_desc.i181, %do_free.i177
  tail call void @bucle_pool_free(ptr %hdr.i174)
  br label %bucle_arc_release.exit189

bucle_arc_release.exit189:                        ; preds = %bucle_arc_release.exit172, %do_release.i173, %skip_dtor.i180
  %hdr.i191 = getelementptr i8, ptr %73, i64 -16
  %rc.i192 = load i64, ptr %hdr.i191, align 4
  %rc1.i193 = add i64 %rc.i192, -1
  store i64 %rc1.i193, ptr %hdr.i191, align 4
  %111 = icmp eq i64 %rc1.i193, 0
  br i1 %111, label %do_free.i194, label %bucle_arc_release.exit206

do_free.i194:                                     ; preds = %bucle_arc_release.exit189
  %tidp.i195 = getelementptr i8, ptr %73, i64 -8
  %tid.i196 = load i32, ptr %tidp.i195, align 4
  %112 = add i32 %tid.i196, -1
  %113 = icmp ult i32 %112, 63
  br i1 %113, label %lookup_desc.i198, label %skip_dtor.i197

lookup_desc.i198:                                 ; preds = %do_free.i194
  %idx.i199 = zext nneg i32 %tid.i196 to i64
  %slot.i200 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i199
  %desc.i201 = load ptr, ptr %slot.i200, align 8
  %114 = icmp eq ptr %desc.i201, null
  br i1 %114, label %skip_dtor.i197, label %read_dtor.i202

read_dtor.i202:                                   ; preds = %lookup_desc.i198
  %dtorp.i203 = getelementptr inbounds nuw i8, ptr %desc.i201, i64 16
  %dtor.i204 = load ptr, ptr %dtorp.i203, align 8
  %115 = icmp eq ptr %dtor.i204, null
  br i1 %115, label %skip_dtor.i197, label %call_dtor.i205

call_dtor.i205:                                   ; preds = %read_dtor.i202
  tail call void %dtor.i204(ptr nonnull %73)
  br label %skip_dtor.i197

skip_dtor.i197:                                   ; preds = %call_dtor.i205, %read_dtor.i202, %lookup_desc.i198, %do_free.i194
  tail call void @bucle_pool_free(ptr %hdr.i191)
  br label %bucle_arc_release.exit206

bucle_arc_release.exit206:                        ; preds = %bucle_arc_release.exit189, %skip_dtor.i197
  %hdr.i208 = getelementptr i8, ptr %64, i64 -16
  %rc.i209 = load i64, ptr %hdr.i208, align 4
  %rc1.i210 = add i64 %rc.i209, -1
  store i64 %rc1.i210, ptr %hdr.i208, align 4
  %116 = icmp eq i64 %rc1.i210, 0
  br i1 %116, label %do_free.i211, label %bucle_arc_release.exit223

do_free.i211:                                     ; preds = %bucle_arc_release.exit206
  %tidp.i212 = getelementptr i8, ptr %64, i64 -8
  %tid.i213 = load i32, ptr %tidp.i212, align 4
  %117 = add i32 %tid.i213, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i215, label %skip_dtor.i214

lookup_desc.i215:                                 ; preds = %do_free.i211
  %idx.i216 = zext nneg i32 %tid.i213 to i64
  %slot.i217 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i216
  %desc.i218 = load ptr, ptr %slot.i217, align 8
  %119 = icmp eq ptr %desc.i218, null
  br i1 %119, label %skip_dtor.i214, label %read_dtor.i219

read_dtor.i219:                                   ; preds = %lookup_desc.i215
  %dtorp.i220 = getelementptr inbounds nuw i8, ptr %desc.i218, i64 16
  %dtor.i221 = load ptr, ptr %dtorp.i220, align 8
  %120 = icmp eq ptr %dtor.i221, null
  br i1 %120, label %skip_dtor.i214, label %call_dtor.i222

call_dtor.i222:                                   ; preds = %read_dtor.i219
  tail call void %dtor.i221(ptr nonnull %64)
  br label %skip_dtor.i214

skip_dtor.i214:                                   ; preds = %call_dtor.i222, %read_dtor.i219, %lookup_desc.i215, %do_free.i211
  tail call void @bucle_pool_free(ptr %hdr.i208)
  br label %bucle_arc_release.exit223

bucle_arc_release.exit223:                        ; preds = %bucle_arc_release.exit206, %skip_dtor.i214
  %hdr.i225 = getelementptr i8, ptr %50, i64 -16
  %rc.i226 = load i64, ptr %hdr.i225, align 4
  %rc1.i227 = add i64 %rc.i226, -1
  store i64 %rc1.i227, ptr %hdr.i225, align 4
  %121 = icmp eq i64 %rc1.i227, 0
  br i1 %121, label %do_free.i228, label %bucle_arc_release.exit240

do_free.i228:                                     ; preds = %bucle_arc_release.exit223
  %tidp.i229 = getelementptr i8, ptr %50, i64 -8
  %tid.i230 = load i32, ptr %tidp.i229, align 4
  %122 = add i32 %tid.i230, -1
  %123 = icmp ult i32 %122, 63
  br i1 %123, label %lookup_desc.i232, label %skip_dtor.i231

lookup_desc.i232:                                 ; preds = %do_free.i228
  %idx.i233 = zext nneg i32 %tid.i230 to i64
  %slot.i234 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i233
  %desc.i235 = load ptr, ptr %slot.i234, align 8
  %124 = icmp eq ptr %desc.i235, null
  br i1 %124, label %skip_dtor.i231, label %read_dtor.i236

read_dtor.i236:                                   ; preds = %lookup_desc.i232
  %dtorp.i237 = getelementptr inbounds nuw i8, ptr %desc.i235, i64 16
  %dtor.i238 = load ptr, ptr %dtorp.i237, align 8
  %125 = icmp eq ptr %dtor.i238, null
  br i1 %125, label %skip_dtor.i231, label %call_dtor.i239

call_dtor.i239:                                   ; preds = %read_dtor.i236
  tail call void %dtor.i238(ptr nonnull %50)
  br label %skip_dtor.i231

skip_dtor.i231:                                   ; preds = %call_dtor.i239, %read_dtor.i236, %lookup_desc.i232, %do_free.i228
  tail call void @bucle_pool_free(ptr %hdr.i225)
  br label %bucle_arc_release.exit240

bucle_arc_release.exit240:                        ; preds = %bucle_arc_release.exit223, %skip_dtor.i231
  %126 = alloca [2 x { i64, ptr, [2 x i64] }], align 8
  call fastcc void @__bucle.src.4.pair(ptr %126)
  %.fca.1.gep4 = getelementptr inbounds nuw i8, ptr %126, i64 40
  %.fca.1.load5 = load ptr, ptr %.fca.1.gep4, align 8
  %127 = icmp eq ptr %.fca.1.load5, null
  br i1 %127, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %bucle_arc_release.exit240
  %hdr.i241 = getelementptr i8, ptr %.fca.1.load5, i64 -16
  %rc.i242 = load i64, ptr %hdr.i241, align 4
  %128 = add i64 %rc.i242, 1
  store i64 %128, ptr %hdr.i241, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %bucle_arc_release.exit240, %do_retain.i
  %129 = load ptr, ptr @__bucle.src.1.s, align 8
  %130 = icmp eq ptr %129, null
  br i1 %130, label %bucle_arc_release.exit259, label %do_release.i243

do_release.i243:                                  ; preds = %bucle_arc_retain.exit
  %hdr.i244 = getelementptr i8, ptr %129, i64 -16
  %rc.i245 = load i64, ptr %hdr.i244, align 4
  %rc1.i246 = add i64 %rc.i245, -1
  store i64 %rc1.i246, ptr %hdr.i244, align 4
  %131 = icmp eq i64 %rc1.i246, 0
  br i1 %131, label %do_free.i247, label %bucle_arc_release.exit259

do_free.i247:                                     ; preds = %do_release.i243
  %tidp.i248 = getelementptr i8, ptr %129, i64 -8
  %tid.i249 = load i32, ptr %tidp.i248, align 4
  %132 = add i32 %tid.i249, -1
  %133 = icmp ult i32 %132, 63
  br i1 %133, label %lookup_desc.i251, label %skip_dtor.i250

lookup_desc.i251:                                 ; preds = %do_free.i247
  %idx.i252 = zext nneg i32 %tid.i249 to i64
  %slot.i253 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i252
  %desc.i254 = load ptr, ptr %slot.i253, align 8
  %134 = icmp eq ptr %desc.i254, null
  br i1 %134, label %skip_dtor.i250, label %read_dtor.i255

read_dtor.i255:                                   ; preds = %lookup_desc.i251
  %dtorp.i256 = getelementptr inbounds nuw i8, ptr %desc.i254, i64 16
  %dtor.i257 = load ptr, ptr %dtorp.i256, align 8
  %135 = icmp eq ptr %dtor.i257, null
  br i1 %135, label %skip_dtor.i250, label %call_dtor.i258

call_dtor.i258:                                   ; preds = %read_dtor.i255
  tail call void %dtor.i257(ptr nonnull %129)
  br label %skip_dtor.i250

skip_dtor.i250:                                   ; preds = %call_dtor.i258, %read_dtor.i255, %lookup_desc.i251, %do_free.i247
  tail call void @bucle_pool_free(ptr %hdr.i244)
  br label %bucle_arc_release.exit259

bucle_arc_release.exit259:                        ; preds = %bucle_arc_retain.exit, %do_release.i243, %skip_dtor.i250
  store ptr %.fca.1.load5, ptr @__bucle.src.1.s, align 8
  %136 = getelementptr inbounds nuw i8, ptr %126, i64 8
  %137 = load ptr, ptr %136, align 8
  %138 = icmp eq ptr %137, null
  br i1 %138, label %bucle_arc_release.exit276, label %do_release.i260

do_release.i260:                                  ; preds = %bucle_arc_release.exit259
  %hdr.i261 = getelementptr i8, ptr %137, i64 -16
  %rc.i262 = load i64, ptr %hdr.i261, align 4
  %rc1.i263 = add i64 %rc.i262, -1
  store i64 %rc1.i263, ptr %hdr.i261, align 4
  %139 = icmp eq i64 %rc1.i263, 0
  br i1 %139, label %do_free.i264, label %bucle_arc_release.exit276

do_free.i264:                                     ; preds = %do_release.i260
  %tidp.i265 = getelementptr i8, ptr %137, i64 -8
  %tid.i266 = load i32, ptr %tidp.i265, align 4
  %140 = add i32 %tid.i266, -1
  %141 = icmp ult i32 %140, 63
  br i1 %141, label %lookup_desc.i268, label %skip_dtor.i267

lookup_desc.i268:                                 ; preds = %do_free.i264
  %idx.i269 = zext nneg i32 %tid.i266 to i64
  %slot.i270 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i269
  %desc.i271 = load ptr, ptr %slot.i270, align 8
  %142 = icmp eq ptr %desc.i271, null
  br i1 %142, label %skip_dtor.i267, label %read_dtor.i272

read_dtor.i272:                                   ; preds = %lookup_desc.i268
  %dtorp.i273 = getelementptr inbounds nuw i8, ptr %desc.i271, i64 16
  %dtor.i274 = load ptr, ptr %dtorp.i273, align 8
  %143 = icmp eq ptr %dtor.i274, null
  br i1 %143, label %skip_dtor.i267, label %call_dtor.i275

call_dtor.i275:                                   ; preds = %read_dtor.i272
  tail call void %dtor.i274(ptr nonnull %137)
  br label %skip_dtor.i267

skip_dtor.i267:                                   ; preds = %call_dtor.i275, %read_dtor.i272, %lookup_desc.i268, %do_free.i264
  tail call void @bucle_pool_free(ptr %hdr.i261)
  br label %bucle_arc_release.exit276

bucle_arc_release.exit276:                        ; preds = %bucle_arc_release.exit259, %do_release.i260, %skip_dtor.i267
  br i1 %127, label %bucle_arc_release.exit293, label %do_release.i277

do_release.i277:                                  ; preds = %bucle_arc_release.exit276
  %hdr.i278 = getelementptr i8, ptr %.fca.1.load5, i64 -16
  %rc.i279 = load i64, ptr %hdr.i278, align 4
  %rc1.i280 = add i64 %rc.i279, -1
  store i64 %rc1.i280, ptr %hdr.i278, align 4
  %144 = icmp eq i64 %rc1.i280, 0
  br i1 %144, label %do_free.i281, label %bucle_arc_release.exit293

do_free.i281:                                     ; preds = %do_release.i277
  %tidp.i282 = getelementptr i8, ptr %.fca.1.load5, i64 -8
  %tid.i283 = load i32, ptr %tidp.i282, align 4
  %145 = add i32 %tid.i283, -1
  %146 = icmp ult i32 %145, 63
  br i1 %146, label %lookup_desc.i285, label %skip_dtor.i284

lookup_desc.i285:                                 ; preds = %do_free.i281
  %idx.i286 = zext nneg i32 %tid.i283 to i64
  %slot.i287 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i286
  %desc.i288 = load ptr, ptr %slot.i287, align 8
  %147 = icmp eq ptr %desc.i288, null
  br i1 %147, label %skip_dtor.i284, label %read_dtor.i289

read_dtor.i289:                                   ; preds = %lookup_desc.i285
  %dtorp.i290 = getelementptr inbounds nuw i8, ptr %desc.i288, i64 16
  %dtor.i291 = load ptr, ptr %dtorp.i290, align 8
  %148 = icmp eq ptr %dtor.i291, null
  br i1 %148, label %skip_dtor.i284, label %call_dtor.i292

call_dtor.i292:                                   ; preds = %read_dtor.i289
  tail call void %dtor.i291(ptr nonnull %.fca.1.load5)
  br label %skip_dtor.i284

skip_dtor.i284:                                   ; preds = %call_dtor.i292, %read_dtor.i289, %lookup_desc.i285, %do_free.i281
  tail call void @bucle_pool_free(ptr %hdr.i278)
  br label %bucle_arc_release.exit293

bucle_arc_release.exit293:                        ; preds = %bucle_arc_release.exit276, %do_release.i277, %skip_dtor.i284
  %149 = alloca [2 x { i64, ptr, [2 x i64] }], align 8
  call fastcc void @__bucle.src.4.pair(ptr %149)
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 32
  %.fca.0.load = load i64, ptr %150, align 8
  %.fca.1.gep = getelementptr inbounds nuw i8, ptr %149, i64 40
  %151 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.0.load)
  %152 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %154 = load ptr, ptr %153, align 8, !tbaa !18
  store i8 32, ptr %154, align 1
  %155 = load ptr, ptr %153, align 8, !tbaa !18
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 1
  store i8 0, ptr %156, align 1, !tbaa !23
  store i64 1, ptr %152, align 8, !tbaa !24
  %157 = load ptr, ptr %153, align 8, !tbaa !18
  %158 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %157) #27
  %159 = load ptr, ptr @__bucle.src.1.s, align 8
  %160 = icmp eq ptr %159, null
  br i1 %160, label %write_cstr.exit294, label %161

161:                                              ; preds = %bucle_arc_release.exit293
  %162 = getelementptr inbounds nuw i8, ptr %159, i64 16
  %163 = load ptr, ptr %162, align 8, !tbaa !18
  br label %write_cstr.exit294

write_cstr.exit294:                               ; preds = %bucle_arc_release.exit293, %161
  %164 = phi ptr [ %163, %161 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit293 ]
  %165 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %164) #27
  %putchar.i295 = tail call i32 @putchar(i32 10)
  %166 = getelementptr inbounds nuw i8, ptr %149, i64 8
  %167 = load ptr, ptr %166, align 8
  %168 = icmp eq ptr %167, null
  br i1 %168, label %bucle_arc_release.exit312, label %do_release.i296

do_release.i296:                                  ; preds = %write_cstr.exit294
  %hdr.i297 = getelementptr i8, ptr %167, i64 -16
  %rc.i298 = load i64, ptr %hdr.i297, align 4
  %rc1.i299 = add i64 %rc.i298, -1
  store i64 %rc1.i299, ptr %hdr.i297, align 4
  %169 = icmp eq i64 %rc1.i299, 0
  br i1 %169, label %do_free.i300, label %bucle_arc_release.exit312

do_free.i300:                                     ; preds = %do_release.i296
  %tidp.i301 = getelementptr i8, ptr %167, i64 -8
  %tid.i302 = load i32, ptr %tidp.i301, align 4
  %170 = add i32 %tid.i302, -1
  %171 = icmp ult i32 %170, 63
  br i1 %171, label %lookup_desc.i304, label %skip_dtor.i303

lookup_desc.i304:                                 ; preds = %do_free.i300
  %idx.i305 = zext nneg i32 %tid.i302 to i64
  %slot.i306 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i305
  %desc.i307 = load ptr, ptr %slot.i306, align 8
  %172 = icmp eq ptr %desc.i307, null
  br i1 %172, label %skip_dtor.i303, label %read_dtor.i308

read_dtor.i308:                                   ; preds = %lookup_desc.i304
  %dtorp.i309 = getelementptr inbounds nuw i8, ptr %desc.i307, i64 16
  %dtor.i310 = load ptr, ptr %dtorp.i309, align 8
  %173 = icmp eq ptr %dtor.i310, null
  br i1 %173, label %skip_dtor.i303, label %call_dtor.i311

call_dtor.i311:                                   ; preds = %read_dtor.i308
  tail call void %dtor.i310(ptr nonnull %167)
  br label %skip_dtor.i303

skip_dtor.i303:                                   ; preds = %call_dtor.i311, %read_dtor.i308, %lookup_desc.i304, %do_free.i300
  tail call void @bucle_pool_free(ptr %hdr.i297)
  br label %bucle_arc_release.exit312

bucle_arc_release.exit312:                        ; preds = %write_cstr.exit294, %do_release.i296, %skip_dtor.i303
  %174 = load ptr, ptr %.fca.1.gep, align 8
  %175 = icmp eq ptr %174, null
  br i1 %175, label %bucle_arc_release.exit329, label %do_release.i313

do_release.i313:                                  ; preds = %bucle_arc_release.exit312
  %hdr.i314 = getelementptr i8, ptr %174, i64 -16
  %rc.i315 = load i64, ptr %hdr.i314, align 4
  %rc1.i316 = add i64 %rc.i315, -1
  store i64 %rc1.i316, ptr %hdr.i314, align 4
  %176 = icmp eq i64 %rc1.i316, 0
  br i1 %176, label %do_free.i317, label %bucle_arc_release.exit329

do_free.i317:                                     ; preds = %do_release.i313
  %tidp.i318 = getelementptr i8, ptr %174, i64 -8
  %tid.i319 = load i32, ptr %tidp.i318, align 4
  %177 = add i32 %tid.i319, -1
  %178 = icmp ult i32 %177, 63
  br i1 %178, label %lookup_desc.i321, label %skip_dtor.i320

lookup_desc.i321:                                 ; preds = %do_free.i317
  %idx.i322 = zext nneg i32 %tid.i319 to i64
  %slot.i323 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i322
  %desc.i324 = load ptr, ptr %slot.i323, align 8
  %179 = icmp eq ptr %desc.i324, null
  br i1 %179, label %skip_dtor.i320, label %read_dtor.i325

read_dtor.i325:                                   ; preds = %lookup_desc.i321
  %dtorp.i326 = getelementptr inbounds nuw i8, ptr %desc.i324, i64 16
  %dtor.i327 = load ptr, ptr %dtorp.i326, align 8
  %180 = icmp eq ptr %dtor.i327, null
  br i1 %180, label %skip_dtor.i320, label %call_dtor.i328

call_dtor.i328:                                   ; preds = %read_dtor.i325
  tail call void %dtor.i327(ptr nonnull %174)
  br label %skip_dtor.i320

skip_dtor.i320:                                   ; preds = %call_dtor.i328, %read_dtor.i325, %lookup_desc.i321, %do_free.i317
  tail call void @bucle_pool_free(ptr %hdr.i314)
  br label %bucle_arc_release.exit329

bucle_arc_release.exit329:                        ; preds = %bucle_arc_release.exit312, %do_release.i313, %skip_dtor.i320
  %hdr.i331 = getelementptr i8, ptr %152, i64 -16
  %rc.i332 = load i64, ptr %hdr.i331, align 4
  %rc1.i333 = add i64 %rc.i332, -1
  store i64 %rc1.i333, ptr %hdr.i331, align 4
  %181 = icmp eq i64 %rc1.i333, 0
  br i1 %181, label %do_free.i334, label %bucle_arc_release.exit346

do_free.i334:                                     ; preds = %bucle_arc_release.exit329
  %tidp.i335 = getelementptr i8, ptr %152, i64 -8
  %tid.i336 = load i32, ptr %tidp.i335, align 4
  %182 = add i32 %tid.i336, -1
  %183 = icmp ult i32 %182, 63
  br i1 %183, label %lookup_desc.i338, label %skip_dtor.i337

lookup_desc.i338:                                 ; preds = %do_free.i334
  %idx.i339 = zext nneg i32 %tid.i336 to i64
  %slot.i340 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i339
  %desc.i341 = load ptr, ptr %slot.i340, align 8
  %184 = icmp eq ptr %desc.i341, null
  br i1 %184, label %skip_dtor.i337, label %read_dtor.i342

read_dtor.i342:                                   ; preds = %lookup_desc.i338
  %dtorp.i343 = getelementptr inbounds nuw i8, ptr %desc.i341, i64 16
  %dtor.i344 = load ptr, ptr %dtorp.i343, align 8
  %185 = icmp eq ptr %dtor.i344, null
  br i1 %185, label %skip_dtor.i337, label %call_dtor.i345

call_dtor.i345:                                   ; preds = %read_dtor.i342
  tail call void %dtor.i344(ptr nonnull %152)
  br label %skip_dtor.i337

skip_dtor.i337:                                   ; preds = %call_dtor.i345, %read_dtor.i342, %lookup_desc.i338, %do_free.i334
  tail call void @bucle_pool_free(ptr %hdr.i331)
  br label %bucle_arc_release.exit346

bucle_arc_release.exit346:                        ; preds = %bucle_arc_release.exit329, %skip_dtor.i337
  store ptr @__bucle.src.4.make, ptr @__bucle.src.1.g, align 8
  %186 = tail call { i64, ptr, [2 x i64] } @__bucle.src.4.make()
  %.fca.0.extract18 = extractvalue { i64, ptr, [2 x i64] } %186, 0
  %.fca.1.extract20 = extractvalue { i64, ptr, [2 x i64] } %186, 1
  %187 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.fca.0.extract18)
  %188 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 16
  %190 = load ptr, ptr %189, align 8, !tbaa !18
  store i8 32, ptr %190, align 1
  %191 = load ptr, ptr %189, align 8, !tbaa !18
  %192 = getelementptr inbounds nuw i8, ptr %191, i64 1
  store i8 0, ptr %192, align 1, !tbaa !23
  store i64 1, ptr %188, align 8, !tbaa !24
  %193 = load ptr, ptr %189, align 8, !tbaa !18
  %194 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %193) #27
  %195 = load ptr, ptr @__bucle.src.1.g, align 8
  %196 = tail call { i64, ptr, [2 x i64] } %195()
  %.fca.1.extract = extractvalue { i64, ptr, [2 x i64] } %196, 1
  %197 = icmp eq ptr %.fca.1.extract, null
  br i1 %197, label %bucle_arc_release.exit365.critedge, label %write_cstr.exit347

write_cstr.exit347:                               ; preds = %bucle_arc_release.exit346
  %198 = getelementptr inbounds nuw i8, ptr %.fca.1.extract, i64 16
  %199 = load ptr, ptr %198, align 8, !tbaa !18
  %200 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %199) #27
  %putchar.i348 = tail call i32 @putchar(i32 10)
  %hdr.i350 = getelementptr i8, ptr %.fca.1.extract, i64 -16
  %rc.i351 = load i64, ptr %hdr.i350, align 8
  %rc1.i352 = add i64 %rc.i351, -1
  store i64 %rc1.i352, ptr %hdr.i350, align 8
  %201 = icmp eq i64 %rc1.i352, 0
  br i1 %201, label %do_free.i353, label %bucle_arc_release.exit365

do_free.i353:                                     ; preds = %write_cstr.exit347
  %tidp.i354 = getelementptr i8, ptr %.fca.1.extract, i64 -8
  %tid.i355 = load i32, ptr %tidp.i354, align 4
  %202 = add i32 %tid.i355, -1
  %203 = icmp ult i32 %202, 63
  br i1 %203, label %lookup_desc.i357, label %skip_dtor.i356

lookup_desc.i357:                                 ; preds = %do_free.i353
  %idx.i358 = zext nneg i32 %tid.i355 to i64
  %slot.i359 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i358
  %desc.i360 = load ptr, ptr %slot.i359, align 8
  %204 = icmp eq ptr %desc.i360, null
  br i1 %204, label %skip_dtor.i356, label %read_dtor.i361

read_dtor.i361:                                   ; preds = %lookup_desc.i357
  %dtorp.i362 = getelementptr inbounds nuw i8, ptr %desc.i360, i64 16
  %dtor.i363 = load ptr, ptr %dtorp.i362, align 8
  %205 = icmp eq ptr %dtor.i363, null
  br i1 %205, label %skip_dtor.i356, label %call_dtor.i364

call_dtor.i364:                                   ; preds = %read_dtor.i361
  tail call void %dtor.i363(ptr nonnull %.fca.1.extract)
  br label %skip_dtor.i356

skip_dtor.i356:                                   ; preds = %call_dtor.i364, %read_dtor.i361, %lookup_desc.i357, %do_free.i353
  tail call void @bucle_pool_free(ptr %hdr.i350)
  br label %bucle_arc_release.exit365

bucle_arc_release.exit365.critedge:               ; preds = %bucle_arc_release.exit346
  %206 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @kPascalEmptyStringData) #27
  %putchar.i348.c = tail call i32 @putchar(i32 10)
  br label %bucle_arc_release.exit365

bucle_arc_release.exit365:                        ; preds = %bucle_arc_release.exit365.critedge, %write_cstr.exit347, %skip_dtor.i356
  %207 = icmp eq ptr %.fca.1.extract20, null
  br i1 %207, label %bucle_arc_release.exit382, label %do_release.i366

do_release.i366:                                  ; preds = %bucle_arc_release.exit365
  %hdr.i367 = getelementptr i8, ptr %.fca.1.extract20, i64 -16
  %rc.i368 = load i64, ptr %hdr.i367, align 4
  %rc1.i369 = add i64 %rc.i368, -1
  store i64 %rc1.i369, ptr %hdr.i367, align 4
  %208 = icmp eq i64 %rc1.i369, 0
  br i1 %208, label %do_free.i370, label %bucle_arc_release.exit382

do_free.i370:                                     ; preds = %do_release.i366
  %tidp.i371 = getelementptr i8, ptr %.fca.1.extract20, i64 -8
  %tid.i372 = load i32, ptr %tidp.i371, align 4
  %209 = add i32 %tid.i372, -1
  %210 = icmp ult i32 %209, 63
  br i1 %210, label %lookup_desc.i374, label %skip_dtor.i373

lookup_desc.i374:                                 ; preds = %do_free.i370
  %idx.i375 = zext nneg i32 %tid.i372 to i64
  %slot.i376 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i375
  %desc.i377 = load ptr, ptr %slot.i376, align 8
  %211 = icmp eq ptr %desc.i377, null
  br i1 %211, label %skip_dtor.i373, label %read_dtor.i378

read_dtor.i378:                                   ; preds = %lookup_desc.i374
  %dtorp.i379 = getelementptr inbounds nuw i8, ptr %desc.i377, i64 16
  %dtor.i380 = load ptr, ptr %dtorp.i379, align 8
  %212 = icmp eq ptr %dtor.i380, null
  br i1 %212, label %skip_dtor.i373, label %call_dtor.i381

call_dtor.i381:                                   ; preds = %read_dtor.i378
  tail call void %dtor.i380(ptr nonnull %.fca.1.extract20)
  br label %skip_dtor.i373

skip_dtor.i373:                                   ; preds = %call_dtor.i381, %read_dtor.i378, %lookup_desc.i374, %do_free.i370
  tail call void @bucle_pool_free(ptr %hdr.i367)
  br label %bucle_arc_release.exit382

bucle_arc_release.exit382:                        ; preds = %bucle_arc_release.exit365, %do_release.i366, %skip_dtor.i373
  %hdr.i384 = getelementptr i8, ptr %188, i64 -16
  %rc.i385 = load i64, ptr %hdr.i384, align 4
  %rc1.i386 = add i64 %rc.i385, -1
  store i64 %rc1.i386, ptr %hdr.i384, align 4
  %213 = icmp eq i64 %rc1.i386, 0
  br i1 %213, label %do_free.i387, label %bucle_arc_release.exit399

do_free.i387:                                     ; preds = %bucle_arc_release.exit382
  %tidp.i388 = getelementptr i8, ptr %188, i64 -8
  %tid.i389 = load i32, ptr %tidp.i388, align 4
  %214 = add i32 %tid.i389, -1
  %215 = icmp ult i32 %214, 63
  br i1 %215, label %lookup_desc.i391, label %skip_dtor.i390

lookup_desc.i391:                                 ; preds = %do_free.i387
  %idx.i392 = zext nneg i32 %tid.i389 to i64
  %slot.i393 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i392
  %desc.i394 = load ptr, ptr %slot.i393, align 8
  %216 = icmp eq ptr %desc.i394, null
  br i1 %216, label %skip_dtor.i390, label %read_dtor.i395

read_dtor.i395:                                   ; preds = %lookup_desc.i391
  %dtorp.i396 = getelementptr inbounds nuw i8, ptr %desc.i394, i64 16
  %dtor.i397 = load ptr, ptr %dtorp.i396, align 8
  %217 = icmp eq ptr %dtor.i397, null
  br i1 %217, label %skip_dtor.i390, label %call_dtor.i398

call_dtor.i398:                                   ; preds = %read_dtor.i395
  tail call void %dtor.i397(ptr nonnull %188)
  br label %skip_dtor.i390

skip_dtor.i390:                                   ; preds = %call_dtor.i398, %read_dtor.i395, %lookup_desc.i391, %do_free.i387
  tail call void @bucle_pool_free(ptr %hdr.i384)
  br label %bucle_arc_release.exit399

bucle_arc_release.exit399:                        ; preds = %bucle_arc_release.exit382, %skip_dtor.i390
  %218 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 16
  %220 = load ptr, ptr %219, align 8, !tbaa !18
  store i8 110, ptr %220, align 1
  %221 = load ptr, ptr %219, align 8, !tbaa !18
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 1
  store i8 0, ptr %222, align 1, !tbaa !23
  store i64 1, ptr %218, align 8, !tbaa !24
  %hdr.i.i = getelementptr i8, ptr %218, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 8
  %223 = icmp eq i64 %rc.i.i, 0
  br i1 %223, label %do_free.i.i, label %__bucle.src.5.maken.exit

do_free.i.i:                                      ; preds = %bucle_arc_release.exit399
  %tidp.i.i = getelementptr i8, ptr %218, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %224 = add i32 %tid.i.i, -1
  %225 = icmp ult i32 %224, 63
  br i1 %225, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i400 = zext nneg i32 %tid.i.i to i64
  %slot.i.i401 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i400
  %desc.i.i = load ptr, ptr %slot.i.i401, align 8
  %226 = icmp eq ptr %desc.i.i, null
  br i1 %226, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %227 = icmp eq ptr %dtor.i.i, null
  br i1 %227, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %218)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i)
  br label %__bucle.src.5.maken.exit

__bucle.src.5.maken.exit:                         ; preds = %bucle_arc_release.exit399, %skip_dtor.i.i
  %228 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %229 = icmp eq ptr %228, null
  br i1 %229, label %bucle_arc_release.exit418, label %do_release.i402

do_release.i402:                                  ; preds = %__bucle.src.5.maken.exit
  %hdr.i403 = getelementptr i8, ptr %228, i64 -16
  %rc.i404 = load i64, ptr %hdr.i403, align 4
  %rc1.i405 = add i64 %rc.i404, -1
  store i64 %rc1.i405, ptr %hdr.i403, align 4
  %230 = icmp eq i64 %rc1.i405, 0
  br i1 %230, label %do_free.i406, label %bucle_arc_release.exit418

do_free.i406:                                     ; preds = %do_release.i402
  %tidp.i407 = getelementptr i8, ptr %228, i64 -8
  %tid.i408 = load i32, ptr %tidp.i407, align 4
  %231 = add i32 %tid.i408, -1
  %232 = icmp ult i32 %231, 63
  br i1 %232, label %lookup_desc.i410, label %skip_dtor.i409

lookup_desc.i410:                                 ; preds = %do_free.i406
  %idx.i411 = zext nneg i32 %tid.i408 to i64
  %slot.i412 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i411
  %desc.i413 = load ptr, ptr %slot.i412, align 8
  %233 = icmp eq ptr %desc.i413, null
  br i1 %233, label %skip_dtor.i409, label %read_dtor.i414

read_dtor.i414:                                   ; preds = %lookup_desc.i410
  %dtorp.i415 = getelementptr inbounds nuw i8, ptr %desc.i413, i64 16
  %dtor.i416 = load ptr, ptr %dtorp.i415, align 8
  %234 = icmp eq ptr %dtor.i416, null
  br i1 %234, label %skip_dtor.i409, label %call_dtor.i417

call_dtor.i417:                                   ; preds = %read_dtor.i414
  tail call void %dtor.i416(ptr nonnull %228)
  br label %skip_dtor.i409

skip_dtor.i409:                                   ; preds = %call_dtor.i417, %read_dtor.i414, %lookup_desc.i410, %do_free.i406
  tail call void @bucle_pool_free(ptr %hdr.i403)
  br label %bucle_arc_release.exit418

bucle_arc_release.exit418:                        ; preds = %__bucle.src.5.maken.exit, %do_release.i402, %skip_dtor.i409
  store i64 6, ptr @__bucle.src.1.x, align 16
  store ptr %218, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  store i64 12, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 16), align 16
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 24), align 8
  %235 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 6)
  %236 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 16
  %238 = load ptr, ptr %237, align 8, !tbaa !18
  store i8 32, ptr %238, align 1
  %239 = load ptr, ptr %237, align 8, !tbaa !18
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 1
  store i8 0, ptr %240, align 1, !tbaa !23
  store i64 1, ptr %236, align 8, !tbaa !24
  %241 = load ptr, ptr %237, align 8, !tbaa !18
  %242 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %241) #27
  %243 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %244 = icmp eq ptr %243, null
  br i1 %244, label %write_cstr.exit419, label %245

245:                                              ; preds = %bucle_arc_release.exit418
  %246 = getelementptr inbounds nuw i8, ptr %243, i64 16
  %247 = load ptr, ptr %246, align 8, !tbaa !18
  br label %write_cstr.exit419

write_cstr.exit419:                               ; preds = %bucle_arc_release.exit418, %245
  %248 = phi ptr [ %247, %245 ], [ @kPascalEmptyStringData, %bucle_arc_release.exit418 ]
  %249 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %248) #27
  %250 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 1)
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 16
  %252 = load ptr, ptr %251, align 8, !tbaa !18
  store i8 32, ptr %252, align 1
  %253 = load ptr, ptr %251, align 8, !tbaa !18
  %254 = getelementptr inbounds nuw i8, ptr %253, i64 1
  store i8 0, ptr %254, align 1, !tbaa !23
  store i64 1, ptr %250, align 8, !tbaa !24
  %255 = load ptr, ptr %251, align 8, !tbaa !18
  %256 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %255) #27
  %257 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 16), align 16
  %258 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %257)
  %putchar.i420 = tail call i32 @putchar(i32 10)
  %hdr.i422 = getelementptr i8, ptr %250, i64 -16
  %rc.i423 = load i64, ptr %hdr.i422, align 8
  %rc1.i424 = add i64 %rc.i423, -1
  store i64 %rc1.i424, ptr %hdr.i422, align 8
  %259 = icmp eq i64 %rc1.i424, 0
  br i1 %259, label %do_free.i425, label %bucle_arc_release.exit437

do_free.i425:                                     ; preds = %write_cstr.exit419
  %tidp.i426 = getelementptr i8, ptr %250, i64 -8
  %tid.i427 = load i32, ptr %tidp.i426, align 4
  %260 = add i32 %tid.i427, -1
  %261 = icmp ult i32 %260, 63
  br i1 %261, label %lookup_desc.i429, label %skip_dtor.i428

lookup_desc.i429:                                 ; preds = %do_free.i425
  %idx.i430 = zext nneg i32 %tid.i427 to i64
  %slot.i431 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i430
  %desc.i432 = load ptr, ptr %slot.i431, align 8
  %262 = icmp eq ptr %desc.i432, null
  br i1 %262, label %skip_dtor.i428, label %read_dtor.i433

read_dtor.i433:                                   ; preds = %lookup_desc.i429
  %dtorp.i434 = getelementptr inbounds nuw i8, ptr %desc.i432, i64 16
  %dtor.i435 = load ptr, ptr %dtorp.i434, align 8
  %263 = icmp eq ptr %dtor.i435, null
  br i1 %263, label %skip_dtor.i428, label %call_dtor.i436

call_dtor.i436:                                   ; preds = %read_dtor.i433
  tail call void %dtor.i435(ptr nonnull %250)
  br label %skip_dtor.i428

skip_dtor.i428:                                   ; preds = %call_dtor.i436, %read_dtor.i433, %lookup_desc.i429, %do_free.i425
  tail call void @bucle_pool_free(ptr %hdr.i422)
  br label %bucle_arc_release.exit437

bucle_arc_release.exit437:                        ; preds = %write_cstr.exit419, %skip_dtor.i428
  %hdr.i439 = getelementptr i8, ptr %236, i64 -16
  %rc.i440 = load i64, ptr %hdr.i439, align 4
  %rc1.i441 = add i64 %rc.i440, -1
  store i64 %rc1.i441, ptr %hdr.i439, align 4
  %264 = icmp eq i64 %rc1.i441, 0
  br i1 %264, label %do_free.i442, label %bucle_arc_release.exit454

do_free.i442:                                     ; preds = %bucle_arc_release.exit437
  %tidp.i443 = getelementptr i8, ptr %236, i64 -8
  %tid.i444 = load i32, ptr %tidp.i443, align 4
  %265 = add i32 %tid.i444, -1
  %266 = icmp ult i32 %265, 63
  br i1 %266, label %lookup_desc.i446, label %skip_dtor.i445

lookup_desc.i446:                                 ; preds = %do_free.i442
  %idx.i447 = zext nneg i32 %tid.i444 to i64
  %slot.i448 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i447
  %desc.i449 = load ptr, ptr %slot.i448, align 8
  %267 = icmp eq ptr %desc.i449, null
  br i1 %267, label %skip_dtor.i445, label %read_dtor.i450

read_dtor.i450:                                   ; preds = %lookup_desc.i446
  %dtorp.i451 = getelementptr inbounds nuw i8, ptr %desc.i449, i64 16
  %dtor.i452 = load ptr, ptr %dtorp.i451, align 8
  %268 = icmp eq ptr %dtor.i452, null
  br i1 %268, label %skip_dtor.i445, label %call_dtor.i453

call_dtor.i453:                                   ; preds = %read_dtor.i450
  tail call void %dtor.i452(ptr nonnull %236)
  br label %skip_dtor.i445

skip_dtor.i445:                                   ; preds = %call_dtor.i453, %read_dtor.i450, %lookup_desc.i446, %do_free.i442
  tail call void @bucle_pool_free(ptr %hdr.i439)
  br label %bucle_arc_release.exit454

bucle_arc_release.exit454:                        ; preds = %bucle_arc_release.exit437, %skip_dtor.i445
  %269 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.1.x, i64 8), align 8
  %270 = icmp eq ptr %269, null
  br i1 %270, label %bucle_arc_release.exit471, label %do_release.i455

do_release.i455:                                  ; preds = %bucle_arc_release.exit454
  %hdr.i456 = getelementptr i8, ptr %269, i64 -16
  %rc.i457 = load i64, ptr %hdr.i456, align 4
  %rc1.i458 = add i64 %rc.i457, -1
  store i64 %rc1.i458, ptr %hdr.i456, align 4
  %271 = icmp eq i64 %rc1.i458, 0
  br i1 %271, label %do_free.i459, label %bucle_arc_release.exit471

do_free.i459:                                     ; preds = %do_release.i455
  %tidp.i460 = getelementptr i8, ptr %269, i64 -8
  %tid.i461 = load i32, ptr %tidp.i460, align 4
  %272 = add i32 %tid.i461, -1
  %273 = icmp ult i32 %272, 63
  br i1 %273, label %lookup_desc.i463, label %skip_dtor.i462

lookup_desc.i463:                                 ; preds = %do_free.i459
  %idx.i464 = zext nneg i32 %tid.i461 to i64
  %slot.i465 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i464
  %desc.i466 = load ptr, ptr %slot.i465, align 8
  %274 = icmp eq ptr %desc.i466, null
  br i1 %274, label %skip_dtor.i462, label %read_dtor.i467

read_dtor.i467:                                   ; preds = %lookup_desc.i463
  %dtorp.i468 = getelementptr inbounds nuw i8, ptr %desc.i466, i64 16
  %dtor.i469 = load ptr, ptr %dtorp.i468, align 8
  %275 = icmp eq ptr %dtor.i469, null
  br i1 %275, label %skip_dtor.i462, label %call_dtor.i470

call_dtor.i470:                                   ; preds = %read_dtor.i467
  tail call void %dtor.i469(ptr nonnull %269)
  br label %skip_dtor.i462

skip_dtor.i462:                                   ; preds = %call_dtor.i470, %read_dtor.i467, %lookup_desc.i463, %do_free.i459
  tail call void @bucle_pool_free(ptr %hdr.i456)
  br label %bucle_arc_release.exit471

bucle_arc_release.exit471:                        ; preds = %bucle_arc_release.exit454, %do_release.i455, %skip_dtor.i462
  %276 = load ptr, ptr @__bucle.src.1.s, align 8
  %277 = icmp eq ptr %276, null
  br i1 %277, label %bucle_arc_release.exit488, label %do_release.i472

do_release.i472:                                  ; preds = %bucle_arc_release.exit471
  %hdr.i473 = getelementptr i8, ptr %276, i64 -16
  %rc.i474 = load i64, ptr %hdr.i473, align 4
  %rc1.i475 = add i64 %rc.i474, -1
  store i64 %rc1.i475, ptr %hdr.i473, align 4
  %278 = icmp eq i64 %rc1.i475, 0
  br i1 %278, label %do_free.i476, label %bucle_arc_release.exit488

do_free.i476:                                     ; preds = %do_release.i472
  %tidp.i477 = getelementptr i8, ptr %276, i64 -8
  %tid.i478 = load i32, ptr %tidp.i477, align 4
  %279 = add i32 %tid.i478, -1
  %280 = icmp ult i32 %279, 63
  br i1 %280, label %lookup_desc.i480, label %skip_dtor.i479

lookup_desc.i480:                                 ; preds = %do_free.i476
  %idx.i481 = zext nneg i32 %tid.i478 to i64
  %slot.i482 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i481
  %desc.i483 = load ptr, ptr %slot.i482, align 8
  %281 = icmp eq ptr %desc.i483, null
  br i1 %281, label %skip_dtor.i479, label %read_dtor.i484

read_dtor.i484:                                   ; preds = %lookup_desc.i480
  %dtorp.i485 = getelementptr inbounds nuw i8, ptr %desc.i483, i64 16
  %dtor.i486 = load ptr, ptr %dtorp.i485, align 8
  %282 = icmp eq ptr %dtor.i486, null
  br i1 %282, label %skip_dtor.i479, label %call_dtor.i487

call_dtor.i487:                                   ; preds = %read_dtor.i484
  tail call void %dtor.i486(ptr nonnull %276)
  br label %skip_dtor.i479

skip_dtor.i479:                                   ; preds = %call_dtor.i487, %read_dtor.i484, %lookup_desc.i480, %do_free.i476
  tail call void @bucle_pool_free(ptr %hdr.i473)
  br label %bucle_arc_release.exit488

bucle_arc_release.exit488:                        ; preds = %bucle_arc_release.exit471, %do_release.i472, %skip_dtor.i479
  ret i32 0
}

; Function Attrs: uwtable
define internal { i64, ptr, [2 x i64] } @__bucle.src.4.make() #0 {
entry:
  %0 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8, !tbaa !18
  store i16 24941, ptr %2, align 1
  %3 = load ptr, ptr %1, align 8, !tbaa !18
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2
  store i8 0, ptr %4, align 1, !tbaa !23
  store i64 2, ptr %0, align 8, !tbaa !24
  %5 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !18
  store i16 25956, ptr %7, align 1
  %8 = load ptr, ptr %6, align 8, !tbaa !18
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 2
  store i8 0, ptr %9, align 1, !tbaa !23
  store i64 2, ptr %5, align 8, !tbaa !24
  %10 = load i64, ptr %0, align 8, !tbaa !24
  %11 = add i64 %10, 2
  %12 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %11)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !18
  %15 = load ptr, ptr %1, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %14, ptr align 1 %15, i64 %10, i1 false)
  %16 = load ptr, ptr %13, align 8, !tbaa !18
  %17 = load ptr, ptr %6, align 8, !tbaa !18
  %18 = getelementptr inbounds i8, ptr %16, i64 %10
  %19 = load i16, ptr %17, align 1
  store i16 %19, ptr %18, align 1
  %20 = load ptr, ptr %13, align 8, !tbaa !18
  %21 = getelementptr inbounds i8, ptr %20, i64 %11
  store i8 0, ptr %21, align 1, !tbaa !23
  store i64 %11, ptr %12, align 8, !tbaa !24
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %22 = icmp eq i64 %rc.i, 0
  br i1 %22, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %23 = add i32 %tid.i, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %25 = icmp eq ptr %desc.i, null
  br i1 %25, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %26 = icmp eq ptr %dtor.i, null
  br i1 %26, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  %hdr.i65 = getelementptr i8, ptr %5, i64 -16
  %rc.i66 = load i64, ptr %hdr.i65, align 4
  %rc1.i67 = add i64 %rc.i66, -1
  store i64 %rc1.i67, ptr %hdr.i65, align 4
  %27 = icmp eq i64 %rc1.i67, 0
  br i1 %27, label %do_free.i68, label %bucle_arc_release.exit80

do_free.i68:                                      ; preds = %bucle_arc_release.exit
  %tidp.i69 = getelementptr i8, ptr %5, i64 -8
  %tid.i70 = load i32, ptr %tidp.i69, align 4
  %28 = add i32 %tid.i70, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i72, label %skip_dtor.i71

lookup_desc.i72:                                  ; preds = %do_free.i68
  %idx.i73 = zext nneg i32 %tid.i70 to i64
  %slot.i74 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i73
  %desc.i75 = load ptr, ptr %slot.i74, align 8
  %30 = icmp eq ptr %desc.i75, null
  br i1 %30, label %skip_dtor.i71, label %read_dtor.i76

read_dtor.i76:                                    ; preds = %lookup_desc.i72
  %dtorp.i77 = getelementptr inbounds nuw i8, ptr %desc.i75, i64 16
  %dtor.i78 = load ptr, ptr %dtorp.i77, align 8
  %31 = icmp eq ptr %dtor.i78, null
  br i1 %31, label %skip_dtor.i71, label %call_dtor.i79

call_dtor.i79:                                    ; preds = %read_dtor.i76
  tail call void %dtor.i78(ptr nonnull %5)
  br label %skip_dtor.i71

skip_dtor.i71:                                    ; preds = %call_dtor.i79, %read_dtor.i76, %lookup_desc.i72, %do_free.i68
  tail call void @bucle_pool_free(ptr %hdr.i65)
  br label %bucle_arc_release.exit80

bucle_arc_release.exit80:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i71
  %hdr.i81 = getelementptr i8, ptr %0, i64 -16
  %rc.i82 = load i64, ptr %hdr.i81, align 4
  %rc1.i83 = add i64 %rc.i82, -1
  store i64 %rc1.i83, ptr %hdr.i81, align 4
  %32 = icmp eq i64 %rc1.i83, 0
  br i1 %32, label %do_free.i84, label %bucle_arc_release.exit96

do_free.i84:                                      ; preds = %bucle_arc_release.exit80
  %tidp.i85 = getelementptr i8, ptr %0, i64 -8
  %tid.i86 = load i32, ptr %tidp.i85, align 4
  %33 = add i32 %tid.i86, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i88, label %skip_dtor.i87

lookup_desc.i88:                                  ; preds = %do_free.i84
  %idx.i89 = zext nneg i32 %tid.i86 to i64
  %slot.i90 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i89
  %desc.i91 = load ptr, ptr %slot.i90, align 8
  %35 = icmp eq ptr %desc.i91, null
  br i1 %35, label %skip_dtor.i87, label %read_dtor.i92

read_dtor.i92:                                    ; preds = %lookup_desc.i88
  %dtorp.i93 = getelementptr inbounds nuw i8, ptr %desc.i91, i64 16
  %dtor.i94 = load ptr, ptr %dtorp.i93, align 8
  %36 = icmp eq ptr %dtor.i94, null
  br i1 %36, label %skip_dtor.i87, label %call_dtor.i95

call_dtor.i95:                                    ; preds = %read_dtor.i92
  tail call void %dtor.i94(ptr nonnull %0)
  br label %skip_dtor.i87

skip_dtor.i87:                                    ; preds = %call_dtor.i95, %read_dtor.i92, %lookup_desc.i88, %do_free.i84
  tail call void @bucle_pool_free(ptr %hdr.i81)
  br label %bucle_arc_release.exit96

bucle_arc_release.exit96:                         ; preds = %bucle_arc_release.exit80, %skip_dtor.i87
  %.fca.1.insert18 = insertvalue { i64, ptr, [2 x i64] } { i64 3, ptr poison, [2 x i64] poison }, ptr %12, 1
  %.fca.2.0.insert21 = insertvalue { i64, ptr, [2 x i64] } %.fca.1.insert18, i64 0, 2, 0
  %.fca.2.1.insert48 = insertvalue { i64, ptr, [2 x i64] } %.fca.2.0.insert21, i64 8, 2, 1
  ret { i64, ptr, [2 x i64] } %.fca.2.1.insert48
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.4.pair(ptr nonnull captures(none) initializes((0, 64)) %0) unnamed_addr #0 {
entry:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(64) %0, i8 0, i64 64, i1 false)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store i64 4, ptr %1, align 4
  %2 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %4 = load ptr, ptr %3, align 8, !tbaa !18
  store i16 24944, ptr %4, align 1
  %5 = load ptr, ptr %3, align 8, !tbaa !18
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 2
  store i8 0, ptr %6, align 1, !tbaa !23
  store i64 2, ptr %2, align 8, !tbaa !24
  %7 = tail call fastcc ptr @pascal_string_alloc(i64 noundef 2)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !18
  store i16 29289, ptr %9, align 1
  %10 = load ptr, ptr %8, align 8, !tbaa !18
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 2
  store i8 0, ptr %11, align 1, !tbaa !23
  store i64 2, ptr %7, align 8, !tbaa !24
  %12 = load i64, ptr %2, align 8, !tbaa !24
  %13 = add i64 %12, 2
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  %17 = load ptr, ptr %3, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %17, i64 %12, i1 false)
  %18 = load ptr, ptr %15, align 8, !tbaa !18
  %19 = load ptr, ptr %8, align 8, !tbaa !18
  %20 = getelementptr inbounds i8, ptr %18, i64 %12
  %21 = load i16, ptr %19, align 1
  store i16 %21, ptr %20, align 1
  %22 = load ptr, ptr %15, align 8, !tbaa !18
  %23 = getelementptr inbounds i8, ptr %22, i64 %13
  store i8 0, ptr %23, align 1, !tbaa !23
  store i64 %13, ptr %14, align 8, !tbaa !24
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %hdr.i = getelementptr i8, ptr %14, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %25 = add i64 %rc.i, 1
  store i64 %25, ptr %hdr.i, align 8
  %26 = load ptr, ptr %24, align 8
  %27 = icmp eq ptr %26, null
  br i1 %27, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %entry
  %hdr.i1 = getelementptr i8, ptr %26, i64 -16
  %rc.i2 = load i64, ptr %hdr.i1, align 4
  %rc1.i = add i64 %rc.i2, -1
  store i64 %rc1.i, ptr %hdr.i1, align 4
  %28 = icmp eq i64 %rc1.i, 0
  br i1 %28, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %26, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %29 = add i32 %tid.i, -1
  %30 = icmp ult i32 %29, 63
  br i1 %30, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %31 = icmp eq ptr %desc.i, null
  br i1 %31, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %32 = icmp eq ptr %dtor.i, null
  br i1 %32, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %26)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i1)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %do_release.i, %skip_dtor.i
  store ptr %14, ptr %24, align 8
  %rc.i5 = load i64, ptr %hdr.i, align 4
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i, align 4
  %33 = icmp eq i64 %rc1.i6, 0
  br i1 %33, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %bucle_arc_release.exit
  %tidp.i8 = getelementptr i8, ptr %14, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %34 = add i32 %tid.i9, -1
  %35 = icmp ult i32 %34, 63
  br i1 %35, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %36 = icmp eq ptr %desc.i14, null
  br i1 %36, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %37 = icmp eq ptr %dtor.i17, null
  br i1 %37, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %14)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i10
  %hdr.i21 = getelementptr i8, ptr %7, i64 -16
  %rc.i22 = load i64, ptr %hdr.i21, align 4
  %rc1.i23 = add i64 %rc.i22, -1
  store i64 %rc1.i23, ptr %hdr.i21, align 4
  %38 = icmp eq i64 %rc1.i23, 0
  br i1 %38, label %do_free.i24, label %bucle_arc_release.exit36

do_free.i24:                                      ; preds = %bucle_arc_release.exit19
  %tidp.i25 = getelementptr i8, ptr %7, i64 -8
  %tid.i26 = load i32, ptr %tidp.i25, align 4
  %39 = add i32 %tid.i26, -1
  %40 = icmp ult i32 %39, 63
  br i1 %40, label %lookup_desc.i28, label %skip_dtor.i27

lookup_desc.i28:                                  ; preds = %do_free.i24
  %idx.i29 = zext nneg i32 %tid.i26 to i64
  %slot.i30 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i29
  %desc.i31 = load ptr, ptr %slot.i30, align 8
  %41 = icmp eq ptr %desc.i31, null
  br i1 %41, label %skip_dtor.i27, label %read_dtor.i32

read_dtor.i32:                                    ; preds = %lookup_desc.i28
  %dtorp.i33 = getelementptr inbounds nuw i8, ptr %desc.i31, i64 16
  %dtor.i34 = load ptr, ptr %dtorp.i33, align 8
  %42 = icmp eq ptr %dtor.i34, null
  br i1 %42, label %skip_dtor.i27, label %call_dtor.i35

call_dtor.i35:                                    ; preds = %read_dtor.i32
  tail call void %dtor.i34(ptr nonnull %7)
  br label %skip_dtor.i27

skip_dtor.i27:                                    ; preds = %call_dtor.i35, %read_dtor.i32, %lookup_desc.i28, %do_free.i24
  tail call void @bucle_pool_free(ptr %hdr.i21)
  br label %bucle_arc_release.exit36

bucle_arc_release.exit36:                         ; preds = %bucle_arc_release.exit19, %skip_dtor.i27
  %hdr.i38 = getelementptr i8, ptr %2, i64 -16
  %rc.i39 = load i64, ptr %hdr.i38, align 4
  %rc1.i40 = add i64 %rc.i39, -1
  store i64 %rc1.i40, ptr %hdr.i38, align 4
  %43 = icmp eq i64 %rc1.i40, 0
  br i1 %43, label %do_free.i41, label %bucle_arc_release.exit53

do_free.i41:                                      ; preds = %bucle_arc_release.exit36
  %tidp.i42 = getelementptr i8, ptr %2, i64 -8
  %tid.i43 = load i32, ptr %tidp.i42, align 4
  %44 = add i32 %tid.i43, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i45, label %skip_dtor.i44

lookup_desc.i45:                                  ; preds = %do_free.i41
  %idx.i46 = zext nneg i32 %tid.i43 to i64
  %slot.i47 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i46
  %desc.i48 = load ptr, ptr %slot.i47, align 8
  %46 = icmp eq ptr %desc.i48, null
  br i1 %46, label %skip_dtor.i44, label %read_dtor.i49

read_dtor.i49:                                    ; preds = %lookup_desc.i45
  %dtorp.i50 = getelementptr inbounds nuw i8, ptr %desc.i48, i64 16
  %dtor.i51 = load ptr, ptr %dtorp.i50, align 8
  %47 = icmp eq ptr %dtor.i51, null
  br i1 %47, label %skip_dtor.i44, label %call_dtor.i52

call_dtor.i52:                                    ; preds = %read_dtor.i49
  tail call void %dtor.i51(ptr nonnull %2)
  br label %skip_dtor.i44

skip_dtor.i44:                                    ; preds = %call_dtor.i52, %read_dtor.i49, %lookup_desc.i45, %do_free.i41
  tail call void @bucle_pool_free(ptr %hdr.i38)
  br label %bucle_arc_release.exit53

bucle_arc_release.exit53:                         ; preds = %bucle_arc_release.exit36, %skip_dtor.i44
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_char_i64(i64 %0) local_unnamed_addr #1 {
entry:
  %1 = trunc i64 %0 to i32
  %putchar = tail call i32 @putchar(i32 %1)
  ret void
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !18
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
  %1 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !9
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
  store i32 %count.i, ptr @kPascalStringTypeId, align 4, !tbaa !9
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %0) #27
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #27
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !24
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !25
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !18
  store i8 0, ptr %26, align 8, !tbaa !23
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
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 %1, ptr %3, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !24
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @bucle_string_arc_length_address(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #11 {
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_capacity(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !25
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %1 ]
  ret i64 %7
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !18
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !23
  store i64 %1, ptr %3, align 8, !tbaa !24
  ret ptr %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bucle_string_arc_reserve(ptr noundef captures(address) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !25
  %5 = icmp ugt i64 %1, %4
  br i1 %5, label %6, label %31

6:                                                ; preds = %2
  %7 = icmp ugt i64 %1, 9223372036854775791
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #27
  unreachable

9:                                                ; preds = %6
  %10 = and i64 %1, 9223372036854775792
  %11 = add nuw nsw i64 %10, 16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !18
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %15 = icmp eq ptr %13, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %9
  %17 = tail call ptr @bucle_pool_malloc(i64 noundef range(i64 0, -15) %11) #28
  %18 = icmp eq ptr %17, null
  br i1 %18, label %19, label %20

19:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #27
  unreachable

20:                                               ; preds = %16
  %21 = load ptr, ptr %12, align 8, !tbaa !18
  %22 = load i64, ptr %0, align 8, !tbaa !24
  %23 = add i64 %22, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %17, ptr align 1 %21, i64 %23, i1 false)
  br label %28

24:                                               ; preds = %9
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %13, i64 noundef range(i64 0, -15) %11) #29
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #27
  unreachable

28:                                               ; preds = %24, %20
  %29 = phi ptr [ %17, %20 ], [ %25, %24 ]
  store ptr %29, ptr %12, align 8, !tbaa !18
  %30 = or i64 %1, 15
  store i64 %30, ptr %3, align 8, !tbaa !25
  br label %31

31:                                               ; preds = %2, %28
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #13

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @pascal_string_concat(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #8 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %6, label %4

4:                                                ; preds = %2
  %5 = load i64, ptr %0, align 8, !tbaa !24
  br label %6

6:                                                ; preds = %2, %4
  %7 = phi i64 [ %5, %4 ], [ 0, %2 ]
  %8 = icmp eq ptr %1, null
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = load i64, ptr %1, align 8, !tbaa !24
  br label %11

11:                                               ; preds = %6, %9
  %12 = phi i64 [ %10, %9 ], [ 0, %6 ]
  %13 = add i64 %12, %7
  %14 = tail call fastcc ptr @pascal_string_alloc(i64 noundef %13)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %3, label %20, label %17

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !18
  br label %20

20:                                               ; preds = %11, %17
  %21 = phi ptr [ %19, %17 ], [ @kPascalEmptyStringData, %11 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 %21, i64 %7, i1 false)
  %22 = load ptr, ptr %15, align 8, !tbaa !18
  br i1 %8, label %26, label %23

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !18
  br label %26

26:                                               ; preds = %20, %23
  %27 = phi ptr [ %25, %23 ], [ @kPascalEmptyStringData, %20 ]
  %28 = getelementptr inbounds i8, ptr %22, i64 %7
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %28, ptr align 1 %27, i64 %12, i1 false)
  %29 = load ptr, ptr %15, align 8, !tbaa !18
  %30 = getelementptr inbounds i8, ptr %29, i64 %13
  store i8 0, ptr %30, align 1, !tbaa !23
  store i64 %13, ptr %14, align 8, !tbaa !24
  ret ptr %14
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !18
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %7) #27
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #16

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #18 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %common.ret, label %read

common.ret:                                       ; preds = %entry, %read
  %common.ret.op = phi i64 [ %2, %read ], [ 0, %entry ]
  ret i64 %common.ret.op

read:                                             ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %2 = load i64, ptr %hdr, align 4
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, 256) i64 @bucle_string_view_index(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #8 {
  %5 = sub i64 %2, %3
  %6 = icmp sgt i64 %5, -1
  %7 = icmp slt i64 %5, %1
  %8 = and i1 %6, %7
  br i1 %8, label %10, label %9

9:                                                ; preds = %4
  tail call fastcc void @string_index_error(i64 noundef %2, i64 noundef %1)
  unreachable

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %5
  %12 = load i8, ptr %11, align 1, !tbaa !23
  %13 = zext i8 %12 to i64
  ret i64 %13
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @string_index_error(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.6) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.7) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #27
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.18) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.2.31) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.3.21) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.42)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #20 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !26
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !28
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !31
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !32
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !26
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !33
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !34
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !34
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !35
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !26
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !33
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !26
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !34
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !26
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !9
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #28
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !31
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !36
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !35
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !28
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !32
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !37
  store ptr %58, ptr %9, align 8, !tbaa !26
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !36
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !28
  store ptr %27, ptr %9, align 8, !tbaa !26
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !32
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !38
  store ptr %75, ptr %74, align 8, !tbaa !28
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !32
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !37
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !37
  store ptr %82, ptr %83, align 8, !tbaa !40
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #28
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !40
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !42
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #21 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !42
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !43

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.29) #31
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !40
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !28
  store ptr %15, ptr %9, align 8, !tbaa !38
  store ptr %9, ptr %14, align 8, !tbaa !28
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !37
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !37
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !35
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !26
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !28
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !32
  store i32 0, ptr %16, align 8, !tbaa !37
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !36
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !33
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !34
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !34
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !26
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !33
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !36
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !9
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !26
  store ptr %53, ptr %10, align 8, !tbaa !34
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !26
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !9
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !26
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !33
  store ptr %58, ptr %10, align 8, !tbaa !34
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !33
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !26
  store i32 1, ptr %31, align 8, !tbaa !36
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef nonnull @.str.2.31) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.33, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.43)
  tail call void @exit(i32 noundef 1) #30
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #23 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #32
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !42
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #13

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #24

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #25 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !42
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !43

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.30) #31
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !40
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #29
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !35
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0) }
attributes #29 = { allocsize(1) }
attributes #30 = { cold noreturn nounwind }
attributes #31 = { cold noreturn }
attributes #32 = { allocsize(0,1) }

!llvm.dbg.cu = !{!0, !2, !4, !6}
!llvm.ident = !{!8}
!llvm.errno.tbaa = !{!9}
!llvm.module.flags = !{!13, !14, !15, !16, !17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!8 = !{!"clang version 22.1.8"}
!9 = !{!10, !10, i64 0}
!10 = !{!"int", !11, i64 0}
!11 = !{!"omnipotent char", !12, i64 0}
!12 = !{!"Simple C/C++ TBAA"}
!13 = !{i32 2, !"Debug Info Version", i32 3}
!14 = !{i32 1, !"wchar_size", i32 2}
!15 = !{i32 8, !"PIC Level", i32 2}
!16 = !{i32 7, !"uwtable", i32 2}
!17 = !{i32 1, !"MaxTLSAlign", i32 65536}
!18 = !{!19, !21, i64 16}
!19 = !{!"BucleString", !20, i64 0, !20, i64 8, !21, i64 16}
!20 = !{!"long long", !11, i64 0}
!21 = !{!"p1 omnipotent char", !22, i64 0}
!22 = !{!"any pointer", !11, i64 0}
!23 = !{!11, !11, i64 0}
!24 = !{!19, !20, i64 0}
!25 = !{!19, !20, i64 8}
!26 = !{!27, !27, i64 0}
!27 = !{!"p1 _ZTS8PoolPage", !22, i64 0}
!28 = !{!29, !30, i64 16}
!29 = !{!"PoolPage", !27, i64 0, !27, i64 8, !30, i64 16, !21, i64 24, !21, i64 32, !10, i64 40, !10, i64 44, !10, i64 48}
!30 = !{!"p1 _ZTS8PoolFree", !22, i64 0}
!31 = !{!29, !21, i64 32}
!32 = !{!29, !21, i64 24}
!33 = !{!29, !27, i64 8}
!34 = !{!29, !27, i64 0}
!35 = !{!29, !10, i64 44}
!36 = !{!29, !10, i64 48}
!37 = !{!29, !10, i64 40}
!38 = !{!39, !30, i64 0}
!39 = !{!"PoolFree", !30, i64 0}
!40 = !{!41, !27, i64 0}
!41 = !{!"PoolHeader", !27, i64 0, !20, i64 8}
!42 = !{!41, !20, i64 8}
!43 = !{!"branch_weights", !"expected", i32 2000, i32 1}
