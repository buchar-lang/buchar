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

if.merge3:                                        ; preds = %skip_dtor.i34, %if.else4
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
  %putchar.i27 = tail call i32 @putchar(i32 10)
  %hdr.i28 = getelementptr i8, ptr %8, i64 -16
  %rc.i29 = load i64, ptr %hdr.i28, align 8
  %rc1.i30 = add i64 %rc.i29, -1
  store i64 %rc1.i30, ptr %hdr.i28, align 8
  %12 = icmp eq i64 %rc1.i30, 0
  br i1 %12, label %do_free.i31, label %if.merge3

do_free.i31:                                      ; preds = %if.else4
  %tidp.i32 = getelementptr i8, ptr %8, i64 -8
  %tid.i33 = load i32, ptr %tidp.i32, align 4
  %13 = add i32 %tid.i33, -1
  %14 = icmp ult i32 %13, 63
  br i1 %14, label %lookup_desc.i35, label %skip_dtor.i34

lookup_desc.i35:                                  ; preds = %do_free.i31
  %idx.i36 = zext nneg i32 %tid.i33 to i64
  %slot.i37 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i36
  %desc.i38 = load ptr, ptr %slot.i37, align 8
  %15 = icmp eq ptr %desc.i38, null
  br i1 %15, label %skip_dtor.i34, label %read_dtor.i39

read_dtor.i39:                                    ; preds = %lookup_desc.i35
  %dtorp.i40 = getelementptr inbounds nuw i8, ptr %desc.i38, i64 16
  %dtor.i41 = load ptr, ptr %dtorp.i40, align 8
  %16 = icmp eq ptr %dtor.i41, null
  br i1 %16, label %skip_dtor.i34, label %call_dtor.i42

call_dtor.i42:                                    ; preds = %read_dtor.i39
  tail call void %dtor.i41(ptr nonnull %8)
  br label %skip_dtor.i34

skip_dtor.i34:                                    ; preds = %call_dtor.i42, %read_dtor.i39, %lookup_desc.i35, %do_free.i31
  tail call void @bucle_pool_free(ptr %hdr.i28)
  br label %if.merge3

if.then7:                                         ; preds = %if.merge3
  %17 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.24, i64 10)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !16
  %20 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %19) #23
  %putchar.i44 = tail call i32 @putchar(i32 10)
  %hdr.i45 = getelementptr i8, ptr %17, i64 -16
  %rc.i46 = load i64, ptr %hdr.i45, align 8
  %rc1.i47 = add i64 %rc.i46, -1
  store i64 %rc1.i47, ptr %hdr.i45, align 8
  %21 = icmp eq i64 %rc1.i47, 0
  br i1 %21, label %do_free.i48, label %if.merge8

do_free.i48:                                      ; preds = %if.then7
  %tidp.i49 = getelementptr i8, ptr %17, i64 -8
  %tid.i50 = load i32, ptr %tidp.i49, align 4
  %22 = add i32 %tid.i50, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i52, label %if.merge8.sink.split

lookup_desc.i52:                                  ; preds = %do_free.i48
  %idx.i53 = zext nneg i32 %tid.i50 to i64
  %slot.i54 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i53
  %desc.i55 = load ptr, ptr %slot.i54, align 8
  %24 = icmp eq ptr %desc.i55, null
  br i1 %24, label %if.merge8.sink.split, label %read_dtor.i56

read_dtor.i56:                                    ; preds = %lookup_desc.i52
  %dtorp.i57 = getelementptr inbounds nuw i8, ptr %desc.i55, i64 16
  %dtor.i58 = load ptr, ptr %dtorp.i57, align 8
  %25 = icmp eq ptr %dtor.i58, null
  br i1 %25, label %if.merge8.sink.split, label %call_dtor.i59

call_dtor.i59:                                    ; preds = %read_dtor.i56
  tail call void %dtor.i58(ptr nonnull %17)
  br label %if.merge8.sink.split

if.merge8.sink.split:                             ; preds = %do_free.i48, %lookup_desc.i52, %read_dtor.i56, %call_dtor.i59, %do_free.i65, %lookup_desc.i69, %read_dtor.i73, %call_dtor.i76
  %hdr.i62.sink = phi ptr [ %hdr.i62, %do_free.i65 ], [ %hdr.i62, %call_dtor.i76 ], [ %hdr.i62, %read_dtor.i73 ], [ %hdr.i62, %lookup_desc.i69 ], [ %hdr.i45, %call_dtor.i59 ], [ %hdr.i45, %read_dtor.i56 ], [ %hdr.i45, %lookup_desc.i52 ], [ %hdr.i45, %do_free.i48 ]
  tail call void @bucle_pool_free(ptr %hdr.i62.sink)
  br label %if.merge8

if.merge8:                                        ; preds = %if.merge8.sink.split, %if.else9, %if.then7
  %26 = load i1, ptr @__bucle.src.1.b, align 1
  br i1 %26, label %if.then12, label %if.else14

if.else9:                                         ; preds = %if.merge3
  %27 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.27, i64 11)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 16
  %29 = load ptr, ptr %28, align 8, !tbaa !16
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %29) #23
  %putchar.i61 = tail call i32 @putchar(i32 10)
  %hdr.i62 = getelementptr i8, ptr %27, i64 -16
  %rc.i63 = load i64, ptr %hdr.i62, align 8
  %rc1.i64 = add i64 %rc.i63, -1
  store i64 %rc1.i64, ptr %hdr.i62, align 8
  %31 = icmp eq i64 %rc1.i64, 0
  br i1 %31, label %do_free.i65, label %if.merge8

do_free.i65:                                      ; preds = %if.else9
  %tidp.i66 = getelementptr i8, ptr %27, i64 -8
  %tid.i67 = load i32, ptr %tidp.i66, align 4
  %32 = add i32 %tid.i67, -1
  %33 = icmp ult i32 %32, 63
  br i1 %33, label %lookup_desc.i69, label %if.merge8.sink.split

lookup_desc.i69:                                  ; preds = %do_free.i65
  %idx.i70 = zext nneg i32 %tid.i67 to i64
  %slot.i71 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i70
  %desc.i72 = load ptr, ptr %slot.i71, align 8
  %34 = icmp eq ptr %desc.i72, null
  br i1 %34, label %if.merge8.sink.split, label %read_dtor.i73

read_dtor.i73:                                    ; preds = %lookup_desc.i69
  %dtorp.i74 = getelementptr inbounds nuw i8, ptr %desc.i72, i64 16
  %dtor.i75 = load ptr, ptr %dtorp.i74, align 8
  %35 = icmp eq ptr %dtor.i75, null
  br i1 %35, label %if.merge8.sink.split, label %call_dtor.i76

call_dtor.i76:                                    ; preds = %read_dtor.i73
  tail call void %dtor.i75(ptr nonnull %27)
  br label %if.merge8.sink.split

if.then12:                                        ; preds = %if.merge8
  %36 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.35, i64 9)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %38 = load ptr, ptr %37, align 8, !tbaa !16
  %39 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %38) #23
  %putchar.i78 = tail call i32 @putchar(i32 10)
  %hdr.i79 = getelementptr i8, ptr %36, i64 -16
  %rc.i80 = load i64, ptr %hdr.i79, align 8
  %rc1.i81 = add i64 %rc.i80, -1
  store i64 %rc1.i81, ptr %hdr.i79, align 8
  %40 = icmp eq i64 %rc1.i81, 0
  br i1 %40, label %do_free.i82, label %if.merge13

do_free.i82:                                      ; preds = %if.then12
  %tidp.i83 = getelementptr i8, ptr %36, i64 -8
  %tid.i84 = load i32, ptr %tidp.i83, align 4
  %41 = add i32 %tid.i84, -1
  %42 = icmp ult i32 %41, 63
  br i1 %42, label %lookup_desc.i86, label %if.merge13.sink.split

lookup_desc.i86:                                  ; preds = %do_free.i82
  %idx.i87 = zext nneg i32 %tid.i84 to i64
  %slot.i88 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i87
  %desc.i89 = load ptr, ptr %slot.i88, align 8
  %43 = icmp eq ptr %desc.i89, null
  br i1 %43, label %if.merge13.sink.split, label %read_dtor.i90

read_dtor.i90:                                    ; preds = %lookup_desc.i86
  %dtorp.i91 = getelementptr inbounds nuw i8, ptr %desc.i89, i64 16
  %dtor.i92 = load ptr, ptr %dtorp.i91, align 8
  %44 = icmp eq ptr %dtor.i92, null
  br i1 %44, label %if.merge13.sink.split, label %call_dtor.i93

call_dtor.i93:                                    ; preds = %read_dtor.i90
  tail call void %dtor.i92(ptr nonnull %36)
  br label %if.merge13.sink.split

if.merge13.sink.split:                            ; preds = %do_free.i82, %lookup_desc.i86, %read_dtor.i90, %call_dtor.i93, %do_free.i99, %lookup_desc.i103, %read_dtor.i107, %call_dtor.i110
  %hdr.i96.sink = phi ptr [ %hdr.i96, %do_free.i99 ], [ %hdr.i96, %call_dtor.i110 ], [ %hdr.i96, %read_dtor.i107 ], [ %hdr.i96, %lookup_desc.i103 ], [ %hdr.i79, %call_dtor.i93 ], [ %hdr.i79, %read_dtor.i90 ], [ %hdr.i79, %lookup_desc.i86 ], [ %hdr.i79, %do_free.i82 ]
  tail call void @bucle_pool_free(ptr %hdr.i96.sink)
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
  %putchar.i95 = tail call i32 @putchar(i32 10)
  %hdr.i96 = getelementptr i8, ptr %47, i64 -16
  %rc.i97 = load i64, ptr %hdr.i96, align 8
  %rc1.i98 = add i64 %rc.i97, -1
  store i64 %rc1.i98, ptr %hdr.i96, align 8
  %51 = icmp eq i64 %rc1.i98, 0
  br i1 %51, label %do_free.i99, label %if.merge13

do_free.i99:                                      ; preds = %if.else14
  %tidp.i100 = getelementptr i8, ptr %47, i64 -8
  %tid.i101 = load i32, ptr %tidp.i100, align 4
  %52 = add i32 %tid.i101, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i103, label %if.merge13.sink.split

lookup_desc.i103:                                 ; preds = %do_free.i99
  %idx.i104 = zext nneg i32 %tid.i101 to i64
  %slot.i105 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i104
  %desc.i106 = load ptr, ptr %slot.i105, align 8
  %54 = icmp eq ptr %desc.i106, null
  br i1 %54, label %if.merge13.sink.split, label %read_dtor.i107

read_dtor.i107:                                   ; preds = %lookup_desc.i103
  %dtorp.i108 = getelementptr inbounds nuw i8, ptr %desc.i106, i64 16
  %dtor.i109 = load ptr, ptr %dtorp.i108, align 8
  %55 = icmp eq ptr %dtor.i109, null
  br i1 %55, label %if.merge13.sink.split, label %call_dtor.i110

call_dtor.i110:                                   ; preds = %read_dtor.i107
  tail call void %dtor.i109(ptr nonnull %47)
  br label %if.merge13.sink.split

if.then17:                                        ; preds = %if.merge13
  %56 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.46, i64 9)
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %58 = load ptr, ptr %57, align 8, !tbaa !16
  %59 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %58) #23
  %putchar.i112 = tail call i32 @putchar(i32 10)
  %hdr.i113 = getelementptr i8, ptr %56, i64 -16
  %rc.i114 = load i64, ptr %hdr.i113, align 8
  %rc1.i115 = add i64 %rc.i114, -1
  store i64 %rc1.i115, ptr %hdr.i113, align 8
  %60 = icmp eq i64 %rc1.i115, 0
  br i1 %60, label %do_free.i116, label %if.merge18

do_free.i116:                                     ; preds = %if.then17
  %tidp.i117 = getelementptr i8, ptr %56, i64 -8
  %tid.i118 = load i32, ptr %tidp.i117, align 4
  %61 = add i32 %tid.i118, -1
  %62 = icmp ult i32 %61, 63
  br i1 %62, label %lookup_desc.i120, label %if.merge18.sink.split

lookup_desc.i120:                                 ; preds = %do_free.i116
  %idx.i121 = zext nneg i32 %tid.i118 to i64
  %slot.i122 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i121
  %desc.i123 = load ptr, ptr %slot.i122, align 8
  %63 = icmp eq ptr %desc.i123, null
  br i1 %63, label %if.merge18.sink.split, label %read_dtor.i124

read_dtor.i124:                                   ; preds = %lookup_desc.i120
  %dtorp.i125 = getelementptr inbounds nuw i8, ptr %desc.i123, i64 16
  %dtor.i126 = load ptr, ptr %dtorp.i125, align 8
  %64 = icmp eq ptr %dtor.i126, null
  br i1 %64, label %if.merge18.sink.split, label %call_dtor.i127

call_dtor.i127:                                   ; preds = %read_dtor.i124
  tail call void %dtor.i126(ptr nonnull %56)
  br label %if.merge18.sink.split

if.merge18.sink.split:                            ; preds = %do_free.i116, %lookup_desc.i120, %read_dtor.i124, %call_dtor.i127, %do_free.i133, %lookup_desc.i137, %read_dtor.i141, %call_dtor.i144
  %hdr.i130.sink = phi ptr [ %hdr.i130, %do_free.i133 ], [ %hdr.i130, %call_dtor.i144 ], [ %hdr.i130, %read_dtor.i141 ], [ %hdr.i130, %lookup_desc.i137 ], [ %hdr.i113, %call_dtor.i127 ], [ %hdr.i113, %read_dtor.i124 ], [ %hdr.i113, %lookup_desc.i120 ], [ %hdr.i113, %do_free.i116 ]
  tail call void @bucle_pool_free(ptr %hdr.i130.sink)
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
  %putchar.i129 = tail call i32 @putchar(i32 10)
  %hdr.i130 = getelementptr i8, ptr %67, i64 -16
  %rc.i131 = load i64, ptr %hdr.i130, align 8
  %rc1.i132 = add i64 %rc.i131, -1
  store i64 %rc1.i132, ptr %hdr.i130, align 8
  %71 = icmp eq i64 %rc1.i132, 0
  br i1 %71, label %do_free.i133, label %if.merge18

do_free.i133:                                     ; preds = %if.else19
  %tidp.i134 = getelementptr i8, ptr %67, i64 -8
  %tid.i135 = load i32, ptr %tidp.i134, align 4
  %72 = add i32 %tid.i135, -1
  %73 = icmp ult i32 %72, 63
  br i1 %73, label %lookup_desc.i137, label %if.merge18.sink.split

lookup_desc.i137:                                 ; preds = %do_free.i133
  %idx.i138 = zext nneg i32 %tid.i135 to i64
  %slot.i139 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i138
  %desc.i140 = load ptr, ptr %slot.i139, align 8
  %74 = icmp eq ptr %desc.i140, null
  br i1 %74, label %if.merge18.sink.split, label %read_dtor.i141

read_dtor.i141:                                   ; preds = %lookup_desc.i137
  %dtorp.i142 = getelementptr inbounds nuw i8, ptr %desc.i140, i64 16
  %dtor.i143 = load ptr, ptr %dtorp.i142, align 8
  %75 = icmp eq ptr %dtor.i143, null
  br i1 %75, label %if.merge18.sink.split, label %call_dtor.i144

call_dtor.i144:                                   ; preds = %read_dtor.i141
  tail call void %dtor.i143(ptr nonnull %67)
  br label %if.merge18.sink.split

and.rhs22:                                        ; preds = %if.merge18
  %76 = load i1, ptr @__bucle.src.1.b, align 1
  br i1 %76, label %if.then24, label %if.else26

if.then24:                                        ; preds = %and.rhs22
  %77 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.61, i64 15)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %79 = load ptr, ptr %78, align 8, !tbaa !16
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %79) #23
  %putchar.i146 = tail call i32 @putchar(i32 10)
  %hdr.i147 = getelementptr i8, ptr %77, i64 -16
  %rc.i148 = load i64, ptr %hdr.i147, align 8
  %rc1.i149 = add i64 %rc.i148, -1
  store i64 %rc1.i149, ptr %hdr.i147, align 8
  %81 = icmp eq i64 %rc1.i149, 0
  br i1 %81, label %do_free.i150, label %if.merge25

do_free.i150:                                     ; preds = %if.then24
  %tidp.i151 = getelementptr i8, ptr %77, i64 -8
  %tid.i152 = load i32, ptr %tidp.i151, align 4
  %82 = add i32 %tid.i152, -1
  %83 = icmp ult i32 %82, 63
  br i1 %83, label %lookup_desc.i154, label %if.merge25.sink.split

lookup_desc.i154:                                 ; preds = %do_free.i150
  %idx.i155 = zext nneg i32 %tid.i152 to i64
  %slot.i156 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i155
  %desc.i157 = load ptr, ptr %slot.i156, align 8
  %84 = icmp eq ptr %desc.i157, null
  br i1 %84, label %if.merge25.sink.split, label %read_dtor.i158

read_dtor.i158:                                   ; preds = %lookup_desc.i154
  %dtorp.i159 = getelementptr inbounds nuw i8, ptr %desc.i157, i64 16
  %dtor.i160 = load ptr, ptr %dtorp.i159, align 8
  %85 = icmp eq ptr %dtor.i160, null
  br i1 %85, label %if.merge25.sink.split, label %call_dtor.i161

call_dtor.i161:                                   ; preds = %read_dtor.i158
  tail call void %dtor.i160(ptr nonnull %77)
  br label %if.merge25.sink.split

if.merge25.sink.split:                            ; preds = %do_free.i150, %lookup_desc.i154, %read_dtor.i158, %call_dtor.i161, %do_free.i167, %lookup_desc.i171, %read_dtor.i175, %call_dtor.i178
  %hdr.i164.sink = phi ptr [ %hdr.i164, %do_free.i167 ], [ %hdr.i164, %call_dtor.i178 ], [ %hdr.i164, %read_dtor.i175 ], [ %hdr.i164, %lookup_desc.i171 ], [ %hdr.i147, %call_dtor.i161 ], [ %hdr.i147, %read_dtor.i158 ], [ %hdr.i147, %lookup_desc.i154 ], [ %hdr.i147, %do_free.i150 ]
  tail call void @bucle_pool_free(ptr %hdr.i164.sink)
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
  %putchar.i163 = tail call i32 @putchar(i32 10)
  %hdr.i164 = getelementptr i8, ptr %88, i64 -16
  %rc.i165 = load i64, ptr %hdr.i164, align 8
  %rc1.i166 = add i64 %rc.i165, -1
  store i64 %rc1.i166, ptr %hdr.i164, align 8
  %92 = icmp eq i64 %rc1.i166, 0
  br i1 %92, label %do_free.i167, label %if.merge25

do_free.i167:                                     ; preds = %if.else26
  %tidp.i168 = getelementptr i8, ptr %88, i64 -8
  %tid.i169 = load i32, ptr %tidp.i168, align 4
  %93 = add i32 %tid.i169, -1
  %94 = icmp ult i32 %93, 63
  br i1 %94, label %lookup_desc.i171, label %if.merge25.sink.split

lookup_desc.i171:                                 ; preds = %do_free.i167
  %idx.i172 = zext nneg i32 %tid.i169 to i64
  %slot.i173 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i172
  %desc.i174 = load ptr, ptr %slot.i173, align 8
  %95 = icmp eq ptr %desc.i174, null
  br i1 %95, label %if.merge25.sink.split, label %read_dtor.i175

read_dtor.i175:                                   ; preds = %lookup_desc.i171
  %dtorp.i176 = getelementptr inbounds nuw i8, ptr %desc.i174, i64 16
  %dtor.i177 = load ptr, ptr %dtorp.i176, align 8
  %96 = icmp eq ptr %dtor.i177, null
  br i1 %96, label %if.merge25.sink.split, label %call_dtor.i178

call_dtor.i178:                                   ; preds = %read_dtor.i175
  tail call void %dtor.i177(ptr nonnull %88)
  br label %if.merge25.sink.split

if.then31:                                        ; preds = %if.merge25
  %97 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.76, i64 14)
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 16
  %99 = load ptr, ptr %98, align 8, !tbaa !16
  %100 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %99) #23
  %putchar.i180 = tail call i32 @putchar(i32 10)
  %hdr.i181 = getelementptr i8, ptr %97, i64 -16
  %rc.i182 = load i64, ptr %hdr.i181, align 8
  %rc1.i183 = add i64 %rc.i182, -1
  store i64 %rc1.i183, ptr %hdr.i181, align 8
  %101 = icmp eq i64 %rc1.i183, 0
  br i1 %101, label %do_free.i184, label %if.merge32

do_free.i184:                                     ; preds = %if.then31
  %tidp.i185 = getelementptr i8, ptr %97, i64 -8
  %tid.i186 = load i32, ptr %tidp.i185, align 4
  %102 = add i32 %tid.i186, -1
  %103 = icmp ult i32 %102, 63
  br i1 %103, label %lookup_desc.i188, label %if.merge32.sink.split

lookup_desc.i188:                                 ; preds = %do_free.i184
  %idx.i189 = zext nneg i32 %tid.i186 to i64
  %slot.i190 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i189
  %desc.i191 = load ptr, ptr %slot.i190, align 8
  %104 = icmp eq ptr %desc.i191, null
  br i1 %104, label %if.merge32.sink.split, label %read_dtor.i192

read_dtor.i192:                                   ; preds = %lookup_desc.i188
  %dtorp.i193 = getelementptr inbounds nuw i8, ptr %desc.i191, i64 16
  %dtor.i194 = load ptr, ptr %dtorp.i193, align 8
  %105 = icmp eq ptr %dtor.i194, null
  br i1 %105, label %if.merge32.sink.split, label %call_dtor.i195

call_dtor.i195:                                   ; preds = %read_dtor.i192
  tail call void %dtor.i194(ptr nonnull %97)
  br label %if.merge32.sink.split

if.merge32.sink.split:                            ; preds = %do_free.i184, %lookup_desc.i188, %read_dtor.i192, %call_dtor.i195, %do_free.i201, %lookup_desc.i205, %read_dtor.i209, %call_dtor.i212
  %hdr.i198.sink = phi ptr [ %hdr.i198, %do_free.i201 ], [ %hdr.i198, %call_dtor.i212 ], [ %hdr.i198, %read_dtor.i209 ], [ %hdr.i198, %lookup_desc.i205 ], [ %hdr.i181, %call_dtor.i195 ], [ %hdr.i181, %read_dtor.i192 ], [ %hdr.i181, %lookup_desc.i188 ], [ %hdr.i181, %do_free.i184 ]
  tail call void @bucle_pool_free(ptr %hdr.i198.sink)
  br label %if.merge32

if.merge32:                                       ; preds = %if.merge32.sink.split, %if.else33, %if.then31
  %106 = load i1, ptr @__bucle.src.1.b, align 1
  %107 = load i1, ptr @__bucle.src.1.a, align 1
  %spec.select25 = select i1 %106, i1 true, i1 %107
  %108 = load i1, ptr @__bucle.src.1.c, align 1
  %spec.select26 = and i1 %106, %108
  %or.cond = select i1 %spec.select25, i1 %spec.select26, i1 false
  br i1 %or.cond, label %if.then40, label %if.else42

if.else33:                                        ; preds = %if.merge25
  %109 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.79, i64 15)
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %111 = load ptr, ptr %110, align 8, !tbaa !16
  %112 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %111) #23
  %putchar.i197 = tail call i32 @putchar(i32 10)
  %hdr.i198 = getelementptr i8, ptr %109, i64 -16
  %rc.i199 = load i64, ptr %hdr.i198, align 8
  %rc1.i200 = add i64 %rc.i199, -1
  store i64 %rc1.i200, ptr %hdr.i198, align 8
  %113 = icmp eq i64 %rc1.i200, 0
  br i1 %113, label %do_free.i201, label %if.merge32

do_free.i201:                                     ; preds = %if.else33
  %tidp.i202 = getelementptr i8, ptr %109, i64 -8
  %tid.i203 = load i32, ptr %tidp.i202, align 4
  %114 = add i32 %tid.i203, -1
  %115 = icmp ult i32 %114, 63
  br i1 %115, label %lookup_desc.i205, label %if.merge32.sink.split

lookup_desc.i205:                                 ; preds = %do_free.i201
  %idx.i206 = zext nneg i32 %tid.i203 to i64
  %slot.i207 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i206
  %desc.i208 = load ptr, ptr %slot.i207, align 8
  %116 = icmp eq ptr %desc.i208, null
  br i1 %116, label %if.merge32.sink.split, label %read_dtor.i209

read_dtor.i209:                                   ; preds = %lookup_desc.i205
  %dtorp.i210 = getelementptr inbounds nuw i8, ptr %desc.i208, i64 16
  %dtor.i211 = load ptr, ptr %dtorp.i210, align 8
  %117 = icmp eq ptr %dtor.i211, null
  br i1 %117, label %if.merge32.sink.split, label %call_dtor.i212

call_dtor.i212:                                   ; preds = %read_dtor.i209
  tail call void %dtor.i211(ptr nonnull %109)
  br label %if.merge32.sink.split

if.then40:                                        ; preds = %if.merge32
  %118 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.95, i64 11)
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 16
  %120 = load ptr, ptr %119, align 8, !tbaa !16
  %121 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %120) #23
  %putchar.i214 = tail call i32 @putchar(i32 10)
  %hdr.i215 = getelementptr i8, ptr %118, i64 -16
  %rc.i216 = load i64, ptr %hdr.i215, align 8
  %rc1.i217 = add i64 %rc.i216, -1
  store i64 %rc1.i217, ptr %hdr.i215, align 8
  %122 = icmp eq i64 %rc1.i217, 0
  br i1 %122, label %do_free.i218, label %if.merge41

do_free.i218:                                     ; preds = %if.then40
  %tidp.i219 = getelementptr i8, ptr %118, i64 -8
  %tid.i220 = load i32, ptr %tidp.i219, align 4
  %123 = add i32 %tid.i220, -1
  %124 = icmp ult i32 %123, 63
  br i1 %124, label %lookup_desc.i222, label %if.merge41.sink.split

lookup_desc.i222:                                 ; preds = %do_free.i218
  %idx.i223 = zext nneg i32 %tid.i220 to i64
  %slot.i224 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i223
  %desc.i225 = load ptr, ptr %slot.i224, align 8
  %125 = icmp eq ptr %desc.i225, null
  br i1 %125, label %if.merge41.sink.split, label %read_dtor.i226

read_dtor.i226:                                   ; preds = %lookup_desc.i222
  %dtorp.i227 = getelementptr inbounds nuw i8, ptr %desc.i225, i64 16
  %dtor.i228 = load ptr, ptr %dtorp.i227, align 8
  %126 = icmp eq ptr %dtor.i228, null
  br i1 %126, label %if.merge41.sink.split, label %call_dtor.i229

call_dtor.i229:                                   ; preds = %read_dtor.i226
  tail call void %dtor.i228(ptr nonnull %118)
  br label %if.merge41.sink.split

if.merge41.sink.split:                            ; preds = %do_free.i218, %lookup_desc.i222, %read_dtor.i226, %call_dtor.i229, %do_free.i237, %lookup_desc.i241, %read_dtor.i245, %call_dtor.i248
  %hdr.i234.sink = phi ptr [ %hdr.i234, %do_free.i237 ], [ %hdr.i234, %call_dtor.i248 ], [ %hdr.i234, %read_dtor.i245 ], [ %hdr.i234, %lookup_desc.i241 ], [ %hdr.i215, %call_dtor.i229 ], [ %hdr.i215, %read_dtor.i226 ], [ %hdr.i215, %lookup_desc.i222 ], [ %hdr.i215, %do_free.i218 ]
  tail call void @bucle_pool_free(ptr %hdr.i234.sink)
  br label %if.merge41

if.merge41:                                       ; preds = %if.merge41.sink.split, %if.else42, %if.then40
  store i64 2, ptr @__bucle.src.1.n, align 8
  %127 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 2)
  %putchar.i231 = tail call i32 @putchar(i32 10)
  store i64 7, ptr @__bucle.src.1.n, align 8
  %128 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 7)
  %putchar.i232 = tail call i32 @putchar(i32 10)
  ret i32 0

if.else42:                                        ; preds = %if.merge32
  %129 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.98, i64 12)
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 16
  %131 = load ptr, ptr %130, align 8, !tbaa !16
  %132 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.18, ptr noundef %131) #23
  %putchar.i233 = tail call i32 @putchar(i32 10)
  %hdr.i234 = getelementptr i8, ptr %129, i64 -16
  %rc.i235 = load i64, ptr %hdr.i234, align 8
  %rc1.i236 = add i64 %rc.i235, -1
  store i64 %rc1.i236, ptr %hdr.i234, align 8
  %133 = icmp eq i64 %rc1.i236, 0
  br i1 %133, label %do_free.i237, label %if.merge41

do_free.i237:                                     ; preds = %if.else42
  %tidp.i238 = getelementptr i8, ptr %129, i64 -8
  %tid.i239 = load i32, ptr %tidp.i238, align 4
  %134 = add i32 %tid.i239, -1
  %135 = icmp ult i32 %134, 63
  br i1 %135, label %lookup_desc.i241, label %if.merge41.sink.split

lookup_desc.i241:                                 ; preds = %do_free.i237
  %idx.i242 = zext nneg i32 %tid.i239 to i64
  %slot.i243 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i242
  %desc.i244 = load ptr, ptr %slot.i243, align 8
  %136 = icmp eq ptr %desc.i244, null
  br i1 %136, label %if.merge41.sink.split, label %read_dtor.i245

read_dtor.i245:                                   ; preds = %lookup_desc.i241
  %dtorp.i246 = getelementptr inbounds nuw i8, ptr %desc.i244, i64 16
  %dtor.i247 = load ptr, ptr %dtorp.i246, align 8
  %137 = icmp eq ptr %dtor.i247, null
  br i1 %137, label %if.merge41.sink.split, label %call_dtor.i248

call_dtor.i248:                                   ; preds = %read_dtor.i245
  tail call void %dtor.i247(ptr nonnull %129)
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
