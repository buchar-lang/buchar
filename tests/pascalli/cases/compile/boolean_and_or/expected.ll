; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global i1 false
@__bucle.src.1.b = local_unnamed_addr global i1 false
@__bucle.src.1.c = local_unnamed_addr global i1 false
@__bucle.src.1.n = local_unnamed_addr global i64 0
@.str.lit.16 = private unnamed_addr constant [12 x i8] c"and1: false\00", align 1
@.str.lit.24 = private unnamed_addr constant [11 x i8] c"and2: true\00", align 1
@.str.lit.27 = private unnamed_addr constant [12 x i8] c"and2: false\00", align 1
@.str.lit.35 = private unnamed_addr constant [10 x i8] c"or1: true\00", align 1
@.str.lit.38 = private unnamed_addr constant [11 x i8] c"or1: false\00", align 1
@.str.lit.46 = private unnamed_addr constant [10 x i8] c"or2: true\00", align 1
@.str.lit.49 = private unnamed_addr constant [11 x i8] c"or2: false\00", align 1
@.str.lit.61 = private unnamed_addr constant [16 x i8] c"chain-and: true\00", align 1
@.str.lit.64 = private unnamed_addr constant [17 x i8] c"chain-and: false\00", align 1
@.str.lit.76 = private unnamed_addr constant [15 x i8] c"chain-or: true\00", align 1
@.str.lit.79 = private unnamed_addr constant [16 x i8] c"chain-or: false\00", align 1
@.str.lit.95 = private unnamed_addr constant [12 x i8] c"mixed: true\00", align 1
@.str.lit.98 = private unnamed_addr constant [13 x i8] c"mixed: false\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.14 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.15 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.16 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.18 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.27 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.28 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %2, label %if.else4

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
  br label %if.else4

if.merge3:                                        ; preds = %skip_dtor.i33, %if.else4
  %6 = load i1, ptr @__bucle.src.1.a, align 1
  %7 = load i1, ptr @__bucle.src.1.c, align 1
  %spec.select = select i1 %6, i1 %7, i1 false
  br i1 %spec.select, label %if.then7, label %if.else9

if.else4:                                         ; preds = %bucle_arc_register_type.exit.i, %entry
  store i1 true, ptr @__bucle.src.1.a, align 1
  store i1 false, ptr @__bucle.src.1.b, align 1
  store i1 true, ptr @__bucle.src.1.c, align 1
  %8 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.16, i64 11)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !16
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %10) #23
  %putchar.i26 = tail call i32 @putchar(i32 10)
  %hdr.i27 = getelementptr i8, ptr %8, i64 -16
  %rc.i28 = load i64, ptr %hdr.i27, align 8
  %rc1.i29 = add i64 %rc.i28, -1
  store i64 %rc1.i29, ptr %hdr.i27, align 8
  %12 = icmp eq i64 %rc1.i29, 0
  br i1 %12, label %do_free.i30, label %if.merge3

do_free.i30:                                      ; preds = %if.else4
  %tidp.i31 = getelementptr i8, ptr %8, i64 -8
  %tid.i32 = load i32, ptr %tidp.i31, align 4
  %13 = add i32 %tid.i32, -1
  %14 = icmp ult i32 %13, 63
  br i1 %14, label %lookup_desc.i34, label %skip_dtor.i33

lookup_desc.i34:                                  ; preds = %do_free.i30
  %idx.i35 = zext nneg i32 %tid.i32 to i64
  %slot.i36 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i35
  %desc.i37 = load ptr, ptr %slot.i36, align 8
  %15 = icmp eq ptr %desc.i37, null
  br i1 %15, label %skip_dtor.i33, label %read_dtor.i38

read_dtor.i38:                                    ; preds = %lookup_desc.i34
  %dtorp.i39 = getelementptr inbounds nuw i8, ptr %desc.i37, i64 16
  %dtor.i40 = load ptr, ptr %dtorp.i39, align 8
  %16 = icmp eq ptr %dtor.i40, null
  br i1 %16, label %skip_dtor.i33, label %call_dtor.i41

call_dtor.i41:                                    ; preds = %read_dtor.i38
  tail call void %dtor.i40(ptr nonnull %8)
  br label %skip_dtor.i33

skip_dtor.i33:                                    ; preds = %call_dtor.i41, %read_dtor.i38, %lookup_desc.i34, %do_free.i30
  tail call void @bucle_pool_free(ptr %hdr.i27)
  br label %if.merge3

if.then7:                                         ; preds = %if.merge3
  %17 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.24, i64 10)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %19) #23
  %putchar.i43 = tail call i32 @putchar(i32 10)
  %hdr.i44 = getelementptr i8, ptr %17, i64 -16
  %rc.i45 = load i64, ptr %hdr.i44, align 8
  %rc1.i46 = add i64 %rc.i45, -1
  store i64 %rc1.i46, ptr %hdr.i44, align 8
  %21 = icmp eq i64 %rc1.i46, 0
  br i1 %21, label %do_free.i47, label %if.merge8

do_free.i47:                                      ; preds = %if.then7
  %tidp.i48 = getelementptr i8, ptr %17, i64 -8
  %tid.i49 = load i32, ptr %tidp.i48, align 4
  %22 = add i32 %tid.i49, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i51, label %if.merge8.sink.split

lookup_desc.i51:                                  ; preds = %do_free.i47
  %idx.i52 = zext nneg i32 %tid.i49 to i64
  %slot.i53 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52
  %desc.i54 = load ptr, ptr %slot.i53, align 8
  %24 = icmp eq ptr %desc.i54, null
  br i1 %24, label %if.merge8.sink.split, label %read_dtor.i55

read_dtor.i55:                                    ; preds = %lookup_desc.i51
  %dtorp.i56 = getelementptr inbounds nuw i8, ptr %desc.i54, i64 16
  %dtor.i57 = load ptr, ptr %dtorp.i56, align 8
  %25 = icmp eq ptr %dtor.i57, null
  br i1 %25, label %if.merge8.sink.split, label %call_dtor.i58

call_dtor.i58:                                    ; preds = %read_dtor.i55
  tail call void %dtor.i57(ptr nonnull %17)
  br label %if.merge8.sink.split

if.merge8.sink.split:                             ; preds = %do_free.i47, %lookup_desc.i51, %read_dtor.i55, %call_dtor.i58, %do_free.i64, %lookup_desc.i68, %read_dtor.i72, %call_dtor.i75
  %hdr.i61.sink = phi ptr [ %hdr.i61, %do_free.i64 ], [ %hdr.i61, %call_dtor.i75 ], [ %hdr.i61, %read_dtor.i72 ], [ %hdr.i61, %lookup_desc.i68 ], [ %hdr.i44, %call_dtor.i58 ], [ %hdr.i44, %read_dtor.i55 ], [ %hdr.i44, %lookup_desc.i51 ], [ %hdr.i44, %do_free.i47 ]
  tail call void @bucle_pool_free(ptr %hdr.i61.sink)
  br label %if.merge8

if.merge8:                                        ; preds = %if.merge8.sink.split, %if.else9, %if.then7
  %26 = load i1, ptr @__bucle.src.1.b, align 1
  br i1 %26, label %if.then12, label %if.else14

if.else9:                                         ; preds = %if.merge3
  %27 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.27, i64 11)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load ptr, ptr %28, align 8, !tbaa !16
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %29) #23
  %putchar.i60 = tail call i32 @putchar(i32 10)
  %hdr.i61 = getelementptr i8, ptr %27, i64 -16
  %rc.i62 = load i64, ptr %hdr.i61, align 8
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i61, align 8
  %31 = icmp eq i64 %rc1.i63, 0
  br i1 %31, label %do_free.i64, label %if.merge8

do_free.i64:                                      ; preds = %if.else9
  %tidp.i65 = getelementptr i8, ptr %27, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %32 = add i32 %tid.i66, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i68, label %if.merge8.sink.split

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %34 = icmp eq ptr %desc.i71, null
  br i1 %34, label %if.merge8.sink.split, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %35 = icmp eq ptr %dtor.i74, null
  br i1 %35, label %if.merge8.sink.split, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  tail call void %dtor.i74(ptr nonnull %27)
  br label %if.merge8.sink.split

if.then12:                                        ; preds = %if.merge8
  %36 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.35, i64 9)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !16
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %38) #23
  %putchar.i77 = tail call i32 @putchar(i32 10)
  %hdr.i78 = getelementptr i8, ptr %36, i64 -16
  %rc.i79 = load i64, ptr %hdr.i78, align 8
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i78, align 8
  %40 = icmp eq i64 %rc1.i80, 0
  br i1 %40, label %do_free.i81, label %if.merge13

do_free.i81:                                      ; preds = %if.then12
  %tidp.i82 = getelementptr i8, ptr %36, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %41 = add i32 %tid.i83, -1
  %42 = icmp ult i32 %41, 63
  br i1 %42, label %lookup_desc.i85, label %if.merge13.sink.split

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %43 = icmp eq ptr %desc.i88, null
  br i1 %43, label %if.merge13.sink.split, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %44 = icmp eq ptr %dtor.i91, null
  br i1 %44, label %if.merge13.sink.split, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  tail call void %dtor.i91(ptr nonnull %36)
  br label %if.merge13.sink.split

if.merge13.sink.split:                            ; preds = %do_free.i81, %lookup_desc.i85, %read_dtor.i89, %call_dtor.i92, %do_free.i98, %lookup_desc.i102, %read_dtor.i106, %call_dtor.i109
  %hdr.i95.sink = phi ptr [ %hdr.i95, %do_free.i98 ], [ %hdr.i95, %call_dtor.i109 ], [ %hdr.i95, %read_dtor.i106 ], [ %hdr.i95, %lookup_desc.i102 ], [ %hdr.i78, %call_dtor.i92 ], [ %hdr.i78, %read_dtor.i89 ], [ %hdr.i78, %lookup_desc.i85 ], [ %hdr.i78, %do_free.i81 ]
  tail call void @bucle_pool_free(ptr %hdr.i95.sink)
  br label %if.merge13

if.merge13:                                       ; preds = %if.merge13.sink.split, %if.else14, %if.then12
  %45 = load i1, ptr @__bucle.src.1.b, align 1
  %46 = load i1, ptr @__bucle.src.1.c, align 1
  %spec.select23 = select i1 %45, i1 true, i1 %46
  br i1 %spec.select23, label %if.then17, label %if.else19

if.else14:                                        ; preds = %if.merge8
  %47 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.38, i64 10)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %49 = load ptr, ptr %48, align 8, !tbaa !16
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %49) #23
  %putchar.i94 = tail call i32 @putchar(i32 10)
  %hdr.i95 = getelementptr i8, ptr %47, i64 -16
  %rc.i96 = load i64, ptr %hdr.i95, align 8
  %rc1.i97 = add i64 %rc.i96, -1
  store i64 %rc1.i97, ptr %hdr.i95, align 8
  %51 = icmp eq i64 %rc1.i97, 0
  br i1 %51, label %do_free.i98, label %if.merge13

do_free.i98:                                      ; preds = %if.else14
  %tidp.i99 = getelementptr i8, ptr %47, i64 -8
  %tid.i100 = load i32, ptr %tidp.i99, align 4
  %52 = add i32 %tid.i100, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i102, label %if.merge13.sink.split

lookup_desc.i102:                                 ; preds = %do_free.i98
  %idx.i103 = zext nneg i32 %tid.i100 to i64
  %slot.i104 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i103
  %desc.i105 = load ptr, ptr %slot.i104, align 8
  %54 = icmp eq ptr %desc.i105, null
  br i1 %54, label %if.merge13.sink.split, label %read_dtor.i106

read_dtor.i106:                                   ; preds = %lookup_desc.i102
  %dtorp.i107 = getelementptr inbounds nuw i8, ptr %desc.i105, i64 16
  %dtor.i108 = load ptr, ptr %dtorp.i107, align 8
  %55 = icmp eq ptr %dtor.i108, null
  br i1 %55, label %if.merge13.sink.split, label %call_dtor.i109

call_dtor.i109:                                   ; preds = %read_dtor.i106
  tail call void %dtor.i108(ptr nonnull %47)
  br label %if.merge13.sink.split

if.then17:                                        ; preds = %if.merge13
  %56 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.46, i64 9)
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %58 = load ptr, ptr %57, align 8, !tbaa !16
  %59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %58) #23
  %putchar.i111 = tail call i32 @putchar(i32 10)
  %hdr.i112 = getelementptr i8, ptr %56, i64 -16
  %rc.i113 = load i64, ptr %hdr.i112, align 8
  %rc1.i114 = add i64 %rc.i113, -1
  store i64 %rc1.i114, ptr %hdr.i112, align 8
  %60 = icmp eq i64 %rc1.i114, 0
  br i1 %60, label %do_free.i115, label %if.merge18

do_free.i115:                                     ; preds = %if.then17
  %tidp.i116 = getelementptr i8, ptr %56, i64 -8
  %tid.i117 = load i32, ptr %tidp.i116, align 4
  %61 = add i32 %tid.i117, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i119, label %if.merge18.sink.split

lookup_desc.i119:                                 ; preds = %do_free.i115
  %idx.i120 = zext nneg i32 %tid.i117 to i64
  %slot.i121 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i120
  %desc.i122 = load ptr, ptr %slot.i121, align 8
  %63 = icmp eq ptr %desc.i122, null
  br i1 %63, label %if.merge18.sink.split, label %read_dtor.i123

read_dtor.i123:                                   ; preds = %lookup_desc.i119
  %dtorp.i124 = getelementptr inbounds nuw i8, ptr %desc.i122, i64 16
  %dtor.i125 = load ptr, ptr %dtorp.i124, align 8
  %64 = icmp eq ptr %dtor.i125, null
  br i1 %64, label %if.merge18.sink.split, label %call_dtor.i126

call_dtor.i126:                                   ; preds = %read_dtor.i123
  tail call void %dtor.i125(ptr nonnull %56)
  br label %if.merge18.sink.split

if.merge18.sink.split:                            ; preds = %do_free.i115, %lookup_desc.i119, %read_dtor.i123, %call_dtor.i126, %do_free.i132, %lookup_desc.i136, %read_dtor.i140, %call_dtor.i143
  %hdr.i129.sink = phi ptr [ %hdr.i129, %do_free.i132 ], [ %hdr.i129, %call_dtor.i143 ], [ %hdr.i129, %read_dtor.i140 ], [ %hdr.i129, %lookup_desc.i136 ], [ %hdr.i112, %call_dtor.i126 ], [ %hdr.i112, %read_dtor.i123 ], [ %hdr.i112, %lookup_desc.i119 ], [ %hdr.i112, %do_free.i115 ]
  tail call void @bucle_pool_free(ptr %hdr.i129.sink)
  br label %if.merge18

if.merge18:                                       ; preds = %if.merge18.sink.split, %if.else19, %if.then17
  %65 = load i1, ptr @__bucle.src.1.a, align 1
  %66 = load i1, ptr @__bucle.src.1.c, align 1
  %spec.select24 = select i1 %65, i1 %66, i1 false
  br i1 %spec.select24, label %and.rhs22, label %if.else26

if.else19:                                        ; preds = %if.merge13
  %67 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.49, i64 10)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %69 = load ptr, ptr %68, align 8, !tbaa !16
  %70 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %69) #23
  %putchar.i128 = tail call i32 @putchar(i32 10)
  %hdr.i129 = getelementptr i8, ptr %67, i64 -16
  %rc.i130 = load i64, ptr %hdr.i129, align 8
  %rc1.i131 = add i64 %rc.i130, -1
  store i64 %rc1.i131, ptr %hdr.i129, align 8
  %71 = icmp eq i64 %rc1.i131, 0
  br i1 %71, label %do_free.i132, label %if.merge18

do_free.i132:                                     ; preds = %if.else19
  %tidp.i133 = getelementptr i8, ptr %67, i64 -8
  %tid.i134 = load i32, ptr %tidp.i133, align 4
  %72 = add i32 %tid.i134, -1
  %73 = icmp ult i32 %72, 63
  br i1 %73, label %lookup_desc.i136, label %if.merge18.sink.split

lookup_desc.i136:                                 ; preds = %do_free.i132
  %idx.i137 = zext nneg i32 %tid.i134 to i64
  %slot.i138 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i137
  %desc.i139 = load ptr, ptr %slot.i138, align 8
  %74 = icmp eq ptr %desc.i139, null
  br i1 %74, label %if.merge18.sink.split, label %read_dtor.i140

read_dtor.i140:                                   ; preds = %lookup_desc.i136
  %dtorp.i141 = getelementptr inbounds nuw i8, ptr %desc.i139, i64 16
  %dtor.i142 = load ptr, ptr %dtorp.i141, align 8
  %75 = icmp eq ptr %dtor.i142, null
  br i1 %75, label %if.merge18.sink.split, label %call_dtor.i143

call_dtor.i143:                                   ; preds = %read_dtor.i140
  tail call void %dtor.i142(ptr nonnull %67)
  br label %if.merge18.sink.split

and.rhs22:                                        ; preds = %if.merge18
  %76 = load i1, ptr @__bucle.src.1.b, align 1
  br i1 %76, label %if.then24, label %if.else26

if.then24:                                        ; preds = %and.rhs22
  %77 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.61, i64 15)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %79 = load ptr, ptr %78, align 8, !tbaa !16
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %79) #23
  %putchar.i145 = tail call i32 @putchar(i32 10)
  %hdr.i146 = getelementptr i8, ptr %77, i64 -16
  %rc.i147 = load i64, ptr %hdr.i146, align 8
  %rc1.i148 = add i64 %rc.i147, -1
  store i64 %rc1.i148, ptr %hdr.i146, align 8
  %81 = icmp eq i64 %rc1.i148, 0
  br i1 %81, label %do_free.i149, label %if.merge25

do_free.i149:                                     ; preds = %if.then24
  %tidp.i150 = getelementptr i8, ptr %77, i64 -8
  %tid.i151 = load i32, ptr %tidp.i150, align 4
  %82 = add i32 %tid.i151, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i153, label %if.merge25.sink.split

lookup_desc.i153:                                 ; preds = %do_free.i149
  %idx.i154 = zext nneg i32 %tid.i151 to i64
  %slot.i155 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i154
  %desc.i156 = load ptr, ptr %slot.i155, align 8
  %84 = icmp eq ptr %desc.i156, null
  br i1 %84, label %if.merge25.sink.split, label %read_dtor.i157

read_dtor.i157:                                   ; preds = %lookup_desc.i153
  %dtorp.i158 = getelementptr inbounds nuw i8, ptr %desc.i156, i64 16
  %dtor.i159 = load ptr, ptr %dtorp.i158, align 8
  %85 = icmp eq ptr %dtor.i159, null
  br i1 %85, label %if.merge25.sink.split, label %call_dtor.i160

call_dtor.i160:                                   ; preds = %read_dtor.i157
  tail call void %dtor.i159(ptr nonnull %77)
  br label %if.merge25.sink.split

if.merge25.sink.split:                            ; preds = %do_free.i149, %lookup_desc.i153, %read_dtor.i157, %call_dtor.i160, %do_free.i166, %lookup_desc.i170, %read_dtor.i174, %call_dtor.i177
  %hdr.i163.sink = phi ptr [ %hdr.i163, %do_free.i166 ], [ %hdr.i163, %call_dtor.i177 ], [ %hdr.i163, %read_dtor.i174 ], [ %hdr.i163, %lookup_desc.i170 ], [ %hdr.i146, %call_dtor.i160 ], [ %hdr.i146, %read_dtor.i157 ], [ %hdr.i146, %lookup_desc.i153 ], [ %hdr.i146, %do_free.i149 ]
  tail call void @bucle_pool_free(ptr %hdr.i163.sink)
  br label %if.merge25

if.merge25:                                       ; preds = %if.merge25.sink.split, %if.else26, %if.then24
  %86 = load i1, ptr @__bucle.src.1.b, align 1
  %87 = load i1, ptr @__bucle.src.1.a, align 1
  %.014 = select i1 %86, i1 true, i1 %87
  br i1 %.014, label %if.then31, label %if.else33

if.else26:                                        ; preds = %if.merge18, %and.rhs22
  %88 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.64, i64 16)
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %90 = load ptr, ptr %89, align 8, !tbaa !16
  %91 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %90) #23
  %putchar.i162 = tail call i32 @putchar(i32 10)
  %hdr.i163 = getelementptr i8, ptr %88, i64 -16
  %rc.i164 = load i64, ptr %hdr.i163, align 8
  %rc1.i165 = add i64 %rc.i164, -1
  store i64 %rc1.i165, ptr %hdr.i163, align 8
  %92 = icmp eq i64 %rc1.i165, 0
  br i1 %92, label %do_free.i166, label %if.merge25

do_free.i166:                                     ; preds = %if.else26
  %tidp.i167 = getelementptr i8, ptr %88, i64 -8
  %tid.i168 = load i32, ptr %tidp.i167, align 4
  %93 = add i32 %tid.i168, -1
  %94 = icmp ult i32 %93, 63
  br i1 %94, label %lookup_desc.i170, label %if.merge25.sink.split

lookup_desc.i170:                                 ; preds = %do_free.i166
  %idx.i171 = zext nneg i32 %tid.i168 to i64
  %slot.i172 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i171
  %desc.i173 = load ptr, ptr %slot.i172, align 8
  %95 = icmp eq ptr %desc.i173, null
  br i1 %95, label %if.merge25.sink.split, label %read_dtor.i174

read_dtor.i174:                                   ; preds = %lookup_desc.i170
  %dtorp.i175 = getelementptr inbounds nuw i8, ptr %desc.i173, i64 16
  %dtor.i176 = load ptr, ptr %dtorp.i175, align 8
  %96 = icmp eq ptr %dtor.i176, null
  br i1 %96, label %if.merge25.sink.split, label %call_dtor.i177

call_dtor.i177:                                   ; preds = %read_dtor.i174
  tail call void %dtor.i176(ptr nonnull %88)
  br label %if.merge25.sink.split

if.then31:                                        ; preds = %if.merge25
  %97 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.76, i64 14)
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 16
  %99 = load ptr, ptr %98, align 8, !tbaa !16
  %100 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %99) #23
  %putchar.i179 = tail call i32 @putchar(i32 10)
  %hdr.i180 = getelementptr i8, ptr %97, i64 -16
  %rc.i181 = load i64, ptr %hdr.i180, align 8
  %rc1.i182 = add i64 %rc.i181, -1
  store i64 %rc1.i182, ptr %hdr.i180, align 8
  %101 = icmp eq i64 %rc1.i182, 0
  br i1 %101, label %do_free.i183, label %if.merge32

do_free.i183:                                     ; preds = %if.then31
  %tidp.i184 = getelementptr i8, ptr %97, i64 -8
  %tid.i185 = load i32, ptr %tidp.i184, align 4
  %102 = add i32 %tid.i185, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i187, label %if.merge32.sink.split

lookup_desc.i187:                                 ; preds = %do_free.i183
  %idx.i188 = zext nneg i32 %tid.i185 to i64
  %slot.i189 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i188
  %desc.i190 = load ptr, ptr %slot.i189, align 8
  %104 = icmp eq ptr %desc.i190, null
  br i1 %104, label %if.merge32.sink.split, label %read_dtor.i191

read_dtor.i191:                                   ; preds = %lookup_desc.i187
  %dtorp.i192 = getelementptr inbounds nuw i8, ptr %desc.i190, i64 16
  %dtor.i193 = load ptr, ptr %dtorp.i192, align 8
  %105 = icmp eq ptr %dtor.i193, null
  br i1 %105, label %if.merge32.sink.split, label %call_dtor.i194

call_dtor.i194:                                   ; preds = %read_dtor.i191
  tail call void %dtor.i193(ptr nonnull %97)
  br label %if.merge32.sink.split

if.merge32.sink.split:                            ; preds = %do_free.i183, %lookup_desc.i187, %read_dtor.i191, %call_dtor.i194, %do_free.i200, %lookup_desc.i204, %read_dtor.i208, %call_dtor.i211
  %hdr.i197.sink = phi ptr [ %hdr.i197, %do_free.i200 ], [ %hdr.i197, %call_dtor.i211 ], [ %hdr.i197, %read_dtor.i208 ], [ %hdr.i197, %lookup_desc.i204 ], [ %hdr.i180, %call_dtor.i194 ], [ %hdr.i180, %read_dtor.i191 ], [ %hdr.i180, %lookup_desc.i187 ], [ %hdr.i180, %do_free.i183 ]
  tail call void @bucle_pool_free(ptr %hdr.i197.sink)
  br label %if.merge32

if.merge32:                                       ; preds = %if.merge32.sink.split, %if.else33, %if.then31
  %106 = load i1, ptr @__bucle.src.1.b, align 1
  %107 = load i1, ptr @__bucle.src.1.a, align 1
  %spec.select25 = select i1 %106, i1 true, i1 %107
  %108 = load i1, ptr @__bucle.src.1.c, align 1
  %.012 = and i1 %106, %108
  %109 = select i1 %spec.select25, i1 %.012, i1 false
  br i1 %109, label %if.then40, label %if.else42

if.else33:                                        ; preds = %if.merge25
  %110 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.79, i64 15)
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 16
  %112 = load ptr, ptr %111, align 8, !tbaa !16
  %113 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %112) #23
  %putchar.i196 = tail call i32 @putchar(i32 10)
  %hdr.i197 = getelementptr i8, ptr %110, i64 -16
  %rc.i198 = load i64, ptr %hdr.i197, align 8
  %rc1.i199 = add i64 %rc.i198, -1
  store i64 %rc1.i199, ptr %hdr.i197, align 8
  %114 = icmp eq i64 %rc1.i199, 0
  br i1 %114, label %do_free.i200, label %if.merge32

do_free.i200:                                     ; preds = %if.else33
  %tidp.i201 = getelementptr i8, ptr %110, i64 -8
  %tid.i202 = load i32, ptr %tidp.i201, align 4
  %115 = add i32 %tid.i202, -1
  %116 = icmp ult i32 %115, 63
  br i1 %116, label %lookup_desc.i204, label %if.merge32.sink.split

lookup_desc.i204:                                 ; preds = %do_free.i200
  %idx.i205 = zext nneg i32 %tid.i202 to i64
  %slot.i206 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i205
  %desc.i207 = load ptr, ptr %slot.i206, align 8
  %117 = icmp eq ptr %desc.i207, null
  br i1 %117, label %if.merge32.sink.split, label %read_dtor.i208

read_dtor.i208:                                   ; preds = %lookup_desc.i204
  %dtorp.i209 = getelementptr inbounds nuw i8, ptr %desc.i207, i64 16
  %dtor.i210 = load ptr, ptr %dtorp.i209, align 8
  %118 = icmp eq ptr %dtor.i210, null
  br i1 %118, label %if.merge32.sink.split, label %call_dtor.i211

call_dtor.i211:                                   ; preds = %read_dtor.i208
  tail call void %dtor.i210(ptr nonnull %110)
  br label %if.merge32.sink.split

if.then40:                                        ; preds = %if.merge32
  %119 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.95, i64 11)
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 16
  %121 = load ptr, ptr %120, align 8, !tbaa !16
  %122 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %121) #23
  %putchar.i213 = tail call i32 @putchar(i32 10)
  %hdr.i214 = getelementptr i8, ptr %119, i64 -16
  %rc.i215 = load i64, ptr %hdr.i214, align 8
  %rc1.i216 = add i64 %rc.i215, -1
  store i64 %rc1.i216, ptr %hdr.i214, align 8
  %123 = icmp eq i64 %rc1.i216, 0
  br i1 %123, label %do_free.i217, label %if.merge41

do_free.i217:                                     ; preds = %if.then40
  %tidp.i218 = getelementptr i8, ptr %119, i64 -8
  %tid.i219 = load i32, ptr %tidp.i218, align 4
  %124 = add i32 %tid.i219, -1
  %125 = icmp ult i32 %124, 63
  br i1 %125, label %lookup_desc.i221, label %if.merge41.sink.split

lookup_desc.i221:                                 ; preds = %do_free.i217
  %idx.i222 = zext nneg i32 %tid.i219 to i64
  %slot.i223 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i222
  %desc.i224 = load ptr, ptr %slot.i223, align 8
  %126 = icmp eq ptr %desc.i224, null
  br i1 %126, label %if.merge41.sink.split, label %read_dtor.i225

read_dtor.i225:                                   ; preds = %lookup_desc.i221
  %dtorp.i226 = getelementptr inbounds nuw i8, ptr %desc.i224, i64 16
  %dtor.i227 = load ptr, ptr %dtorp.i226, align 8
  %127 = icmp eq ptr %dtor.i227, null
  br i1 %127, label %if.merge41.sink.split, label %call_dtor.i228

call_dtor.i228:                                   ; preds = %read_dtor.i225
  tail call void %dtor.i227(ptr nonnull %119)
  br label %if.merge41.sink.split

if.merge41.sink.split:                            ; preds = %do_free.i217, %lookup_desc.i221, %read_dtor.i225, %call_dtor.i228, %do_free.i236, %lookup_desc.i240, %read_dtor.i244, %call_dtor.i247
  %hdr.i233.sink = phi ptr [ %hdr.i233, %do_free.i236 ], [ %hdr.i233, %call_dtor.i247 ], [ %hdr.i233, %read_dtor.i244 ], [ %hdr.i233, %lookup_desc.i240 ], [ %hdr.i214, %call_dtor.i228 ], [ %hdr.i214, %read_dtor.i225 ], [ %hdr.i214, %lookup_desc.i221 ], [ %hdr.i214, %do_free.i217 ]
  tail call void @bucle_pool_free(ptr %hdr.i233.sink)
  br label %if.merge41

if.merge41:                                       ; preds = %if.merge41.sink.split, %if.else42, %if.then40
  store i64 2, ptr @__bucle.src.1.n, align 8
  %128 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 2)
  %putchar.i230 = tail call i32 @putchar(i32 10)
  store i64 7, ptr @__bucle.src.1.n, align 8
  %129 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i231 = tail call i32 @putchar(i32 10)
  ret i32 0

if.else42:                                        ; preds = %if.merge32
  %130 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 12)
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 16
  %132 = load ptr, ptr %131, align 8, !tbaa !16
  %133 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %132) #23
  %putchar.i232 = tail call i32 @putchar(i32 10)
  %hdr.i233 = getelementptr i8, ptr %130, i64 -16
  %rc.i234 = load i64, ptr %hdr.i233, align 8
  %rc1.i235 = add i64 %rc.i234, -1
  store i64 %rc1.i235, ptr %hdr.i233, align 8
  %134 = icmp eq i64 %rc1.i235, 0
  br i1 %134, label %do_free.i236, label %if.merge41

do_free.i236:                                     ; preds = %if.else42
  %tidp.i237 = getelementptr i8, ptr %130, i64 -8
  %tid.i238 = load i32, ptr %tidp.i237, align 4
  %135 = add i32 %tid.i238, -1
  %136 = icmp ult i32 %135, 63
  br i1 %136, label %lookup_desc.i240, label %if.merge41.sink.split

lookup_desc.i240:                                 ; preds = %do_free.i236
  %idx.i241 = zext nneg i32 %tid.i238 to i64
  %slot.i242 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i241
  %desc.i243 = load ptr, ptr %slot.i242, align 8
  %137 = icmp eq ptr %desc.i243, null
  br i1 %137, label %if.merge41.sink.split, label %read_dtor.i244

read_dtor.i244:                                   ; preds = %lookup_desc.i240
  %dtorp.i245 = getelementptr inbounds nuw i8, ptr %desc.i243, i64 16
  %dtor.i246 = load ptr, ptr %dtorp.i245, align 8
  %138 = icmp eq ptr %dtor.i246, null
  br i1 %138, label %if.merge41.sink.split, label %call_dtor.i247

call_dtor.i247:                                   ; preds = %read_dtor.i244
  tail call void %dtor.i246(ptr nonnull %130)
  br label %if.merge41.sink.split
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(address) %0) #2 {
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #4 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #5 {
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
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %6 = icmp ugt i32 %count.i.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %1) #23
  unreachable

13:                                               ; preds = %9
  %14 = add nuw nsw i64 %1, 56
  %15 = and i64 %14, 9223372036854775792
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %16 = icmp eq i32 %10, 0
  %17 = icmp uge i32 %10, %count.i5.i
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %13
  %idx.i6.i = sext i32 %10 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %19 = icmp eq ptr %desc.i.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %hdr.i.i = tail call ptr @bucle_pool_malloc(i64 %15)
  %20 = icmp eq ptr %hdr.i.i, null
  br i1 %20, label %bucle_arc_alloc_sized.exit.thread.i, label %bucle_arc_alloc_sized.exit.i

bucle_arc_alloc_sized.exit.i:                     ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %22, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %23 = icmp eq ptr %payload.i.i, null
  br i1 %23, label %bucle_arc_alloc_sized.exit.thread.i, label %pascal_string_alloc.exit

bucle_arc_alloc_sized.exit.thread.i:              ; preds = %bucle_arc_alloc_sized.exit.i, %alloc.i.i, %lookup.i.i, %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #23
  unreachable

pascal_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !21
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !16
  store i8 0, ptr %26, align 8, !tbaa !22
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !22
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !23
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef ptr @bucle_arc_retain(ptr noundef returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #7 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local void @write_cstr(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %6, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !16
  br label %6

6:                                                ; preds = %1, %3
  %7 = phi ptr [ %5, %3 ], [ @kPascalEmptyStringData, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %7) #23
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #12

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #13 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.7) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #24
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #14

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.2.16) #23
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %0) #23
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.3) #23
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.27)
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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.14) #26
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef nonnull @.str.2.16) #23
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %0) #23
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.28)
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
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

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
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.15) #26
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
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
!21 = !{!17, !18, i64 8}
!22 = !{!9, !9, i64 0}
!23 = !{!17, !18, i64 0}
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
