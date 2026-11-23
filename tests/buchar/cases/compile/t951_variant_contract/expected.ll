; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.13.default_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.5.value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.9.int_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.11.float_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.13.complex_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.string_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.4.copy = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.11.transitions = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.8.returned = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.record_value = global { { i64, [2 x i64] } } zeroinitializer
@__bucle.src.11.tuple_value = local_unnamed_addr global { { i64, [2 x i64] }, i64 } zeroinitializer
@__bucle.src.13.tuple_payload = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.tuple_number = local_unnamed_addr global i64 0
@__bucle.src.6.values = global [4 x { i64, [2 x i64] }] zeroinitializer
@__bucle.src.5.items = local_unnamed_addr global ptr null
@__bucle.src.6.target = local_unnamed_addr global { i64, [2 x i64] } zeroinitializer
@.str.lit.223 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.277 = private unnamed_addr constant [6 x i8] c"again\00", align 1
@.str.lit.293 = private unnamed_addr constant [5 x i8] c"last\00", align 1
@.str.lit.345 = private unnamed_addr constant [6 x i8] c"seven\00", align 1
@.str.lit.380 = private unnamed_addr constant [7 x i8] c"twelve\00", align 1
@.str.lit.401 = private unnamed_addr constant [8 x i8] c"fifteen\00", align 1
@.str.lit.456 = private unnamed_addr constant [7 x i8] c"record\00", align 1
@.str.lit.486 = private unnamed_addr constant [6 x i8] c"tuple\00", align 1
@.str.lit.581 = private unnamed_addr constant [6 x i8] c"array\00", align 1
@.str.lit.672 = private unnamed_addr constant [5 x i8] c"tail\00", align 1
@.str.lit.441 = private unnamed_addr constant [9 x i8] c"fallback\00", align 1
@.str.lit.437 = private unnamed_addr constant [11 x i8] c"unexpected\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.6.77, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.71 = private unnamed_addr constant [31 x i8] c"runtime error: variant holds '\00", align 1
@.str.1.72 = private unnamed_addr constant [14 x i8] c"', expected '\00", align 1
@.str.3.74 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.4.75 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.5.76 = private unnamed_addr constant [8 x i8] c"complex\00", align 1
@.str.6.77 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.7.78 = private unnamed_addr constant [10 x i8] c"<invalid>\00", align 1
@switch.table.variant_type_name = private unnamed_addr constant [4 x ptr] [ptr @.str.3.74, ptr @.str.4.75, ptr @.str.5.76, ptr @.str.6.77], align 8
@.str.3.97 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.101, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.101 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.102 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.23.117 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@.str.6.157 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.7.158 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.8.159 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.166 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.169 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.172 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.177 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.178 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.179 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.181 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str.191 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.192 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.193 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.194 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
buchar_variant_typename.exit:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.9.int_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.float_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.complex_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.12.string_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.8.returned, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.12.record_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) @__bucle.src.11.tuple_value, i8 0, i64 32, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.tuple_payload, i8 0, i64 24, i1 false)
  store ptr null, ptr @__bucle.src.5.items, align 8
  %0 = alloca { i64, [2 x i64] }, align 8
  %1 = alloca { i64, [2 x i64] }, align 8
  %2 = alloca { i64, [2 x i64] }, align 8
  %3 = alloca { i64, [2 x i64] }, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i8 0, i64 24, i1 false)
  %4 = alloca { i64, [2 x i64] }, align 8
  %5 = alloca { i64, [2 x i64] }, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.default_value, i8 0, i64 24, i1 false)
  %6 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #31
  %7 = load i64, ptr @__bucle.src.13.default_value, align 16
  %8 = icmp eq i64 %7, 0
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.default_value)
  %putchar.i = tail call i32 @putchar(i32 32)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %10) #31
  %putchar.i68 = tail call i32 @putchar(i32 32)
  %12 = select i1 %8, ptr @.str.3, ptr @.str.4
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %12) #31
  %putchar.i69 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %buchar_variant_typename.exit70

do_free.i:                                        ; preds = %buchar_variant_typename.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %15 = add i32 %tid.i, -1
  %16 = icmp ult i32 %15, 63
  br i1 %16, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %17 = icmp eq ptr %desc.i, null
  br i1 %17, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %18 = icmp eq ptr %dtor.i, null
  br i1 %18, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %buchar_variant_typename.exit70

buchar_variant_typename.exit70:                   ; preds = %buchar_variant_typename.exit, %skip_dtor.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %19 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #31
  %20 = load i64, ptr @__bucle.src.5.value, align 16
  %21 = icmp eq i64 %20, 0
  %22 = icmp eq i64 %20, 1
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i71 = tail call i32 @putchar(i32 32)
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !44
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %24) #31
  %putchar.i72 = tail call i32 @putchar(i32 32)
  %26 = select i1 %21, ptr @.str.3, ptr @.str.4
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %26) #31
  %putchar.i73 = tail call i32 @putchar(i32 32)
  %28 = select i1 %22, ptr @.str.3, ptr @.str.4
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %28) #31
  %putchar.i74 = tail call i32 @putchar(i32 10)
  %hdr.i75 = getelementptr i8, ptr %19, i64 -16
  %rc.i76 = load i64, ptr %hdr.i75, align 8
  %rc1.i77 = add i64 %rc.i76, -1
  store i64 %rc1.i77, ptr %hdr.i75, align 8
  %30 = icmp eq i64 %rc1.i77, 0
  br i1 %30, label %do_free.i78, label %bucle_arc_release.exit90

do_free.i78:                                      ; preds = %buchar_variant_typename.exit70
  %tidp.i79 = getelementptr i8, ptr %19, i64 -8
  %tid.i80 = load i32, ptr %tidp.i79, align 4
  %31 = add i32 %tid.i80, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i82, label %skip_dtor.i81

lookup_desc.i82:                                  ; preds = %do_free.i78
  %idx.i83 = zext nneg i32 %tid.i80 to i64
  %slot.i84 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i83
  %desc.i85 = load ptr, ptr %slot.i84, align 8
  %33 = icmp eq ptr %desc.i85, null
  br i1 %33, label %skip_dtor.i81, label %read_dtor.i86

read_dtor.i86:                                    ; preds = %lookup_desc.i82
  %dtorp.i87 = getelementptr inbounds nuw i8, ptr %desc.i85, i64 16
  %dtor.i88 = load ptr, ptr %dtorp.i87, align 8
  %34 = icmp eq ptr %dtor.i88, null
  br i1 %34, label %skip_dtor.i81, label %call_dtor.i89

call_dtor.i89:                                    ; preds = %read_dtor.i86
  tail call void %dtor.i88(ptr nonnull %19)
  br label %skip_dtor.i81

skip_dtor.i81:                                    ; preds = %call_dtor.i89, %read_dtor.i86, %lookup_desc.i82, %do_free.i78
  tail call void @bucle_pool_free(ptr %hdr.i75)
  br label %bucle_arc_release.exit90

bucle_arc_release.exit90:                         ; preds = %buchar_variant_typename.exit70, %skip_dtor.i81
  %35 = load i64, ptr @__bucle.src.5.value, align 16
  %36 = icmp eq i64 %35, 0
  br i1 %36, label %variant_as_ok_11, label %if.merge10

if.merge10:                                       ; preds = %variant_as_ok_11, %bucle_arc_release.exit90
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.9.int_value, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i64 24, i1 false)
  %37 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !49
  %38 = icmp eq i64 %37, 3
  br i1 %38, label %39, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

39:                                               ; preds = %if.merge10
  %40 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !51
  %41 = icmp eq i64 %40, 0
  br i1 %41, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit, label %do_retain.i.i.i

do_retain.i.i.i:                                  ; preds = %39
  %42 = inttoptr i64 %40 to ptr
  %hdr.i.i.i = getelementptr i8, ptr %42, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %43 = add i64 %rc.i.i.i, 1
  store i64 %43, ptr %hdr.i.i.i, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

__arc_elem_witness_tagged_union_int_float_complex_string.exit: ; preds = %if.merge10, %39, %do_retain.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.float_value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8
  store i64 2, ptr @__bucle.src.13.complex_value, align 16
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8
  %44 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.223, i64 5)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  store i64 3, ptr @__bucle.src.12.string_value, align 16
  store ptr %44, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.9.int_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.11.float_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.13.complex_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.12.string_value)
  %45 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %46 = icmp eq i64 %45, 3
  br i1 %46, label %47, label %buchar_variant_typename.exit92

47:                                               ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit
  %48 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %49 = inttoptr i64 %48 to ptr
  %50 = icmp eq i64 %48, 0
  br i1 %50, label %buchar_variant_typename.exit92, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %47
  %hdr.i.i4.i = getelementptr i8, ptr %49, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %51 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %51, label %do_free.i.i.i, label %buchar_variant_typename.exit92

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %49, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %52 = add i32 %tid.i.i.i, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %54 = icmp eq ptr %desc.i.i.i, null
  br i1 %54, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %55 = icmp eq ptr %dtor.i.i.i, null
  br i1 %55, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %49) #31
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i)
  br label %buchar_variant_typename.exit92

buchar_variant_typename.exit92:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit, %47, %do_release.i.i.i, %skip_dtor.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 1, ptr @__bucle.src.5.value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %56 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.4.75, i64 noundef 5) #31
  %57 = load i64, ptr @__bucle.src.5.value, align 16
  %58 = icmp eq i64 %57, 1
  br i1 %58, label %variant_as_ok_13, label %variant_as_fail_14

variant_as_ok_11:                                 ; preds = %bucle_arc_release.exit90
  %59 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %60 = add i64 %59, 1
  %61 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %60) #31
  %putchar.i93 = tail call i32 @putchar(i32 10)
  br label %if.merge10

variant_as_fail_14:                               ; preds = %buchar_variant_typename.exit92
  tail call void @buchar_variant_type_error(i64 %57, i64 1)
  unreachable

variant_as_ok_13:                                 ; preds = %buchar_variant_typename.exit92
  %62 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i94 = tail call i32 @putchar(i32 32)
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !44
  %65 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %64) #31
  %putchar.i95 = tail call i32 @putchar(i32 32)
  %66 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %62) #31
  %putchar.i96 = tail call i32 @putchar(i32 10)
  %hdr.i97 = getelementptr i8, ptr %56, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 8
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 8
  %67 = icmp eq i64 %rc1.i99, 0
  br i1 %67, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %variant_as_ok_13
  %tidp.i101 = getelementptr i8, ptr %56, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %68 = add i32 %tid.i102, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %70 = icmp eq ptr %desc.i107, null
  br i1 %70, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %71 = icmp eq ptr %dtor.i110, null
  br i1 %71, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %56)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @bucle_pool_free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %variant_as_ok_13, %skip_dtor.i103
  %72 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %73 = icmp eq i64 %72, 3
  br i1 %73, label %74, label %buchar_variant_typename.exit130

74:                                               ; preds = %bucle_arc_release.exit112
  %75 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %76 = inttoptr i64 %75 to ptr
  %77 = icmp eq i64 %75, 0
  br i1 %77, label %buchar_variant_typename.exit130, label %do_release.i.i.i113

do_release.i.i.i113:                              ; preds = %74
  %hdr.i.i4.i114 = getelementptr i8, ptr %76, i64 -16
  %rc.i.i5.i115 = load i64, ptr %hdr.i.i4.i114, align 4
  %rc1.i.i.i116 = add i64 %rc.i.i5.i115, -1
  store i64 %rc1.i.i.i116, ptr %hdr.i.i4.i114, align 4
  %78 = icmp eq i64 %rc1.i.i.i116, 0
  br i1 %78, label %do_free.i.i.i117, label %buchar_variant_typename.exit130

do_free.i.i.i117:                                 ; preds = %do_release.i.i.i113
  %tidp.i.i.i118 = getelementptr i8, ptr %76, i64 -8
  %tid.i.i.i119 = load i32, ptr %tidp.i.i.i118, align 4
  %79 = add i32 %tid.i.i.i119, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i.i.i121, label %skip_dtor.i.i.i120

lookup_desc.i.i.i121:                             ; preds = %do_free.i.i.i117
  %idx.i.i.i122 = zext nneg i32 %tid.i.i.i119 to i64
  %slot.i.i.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i122
  %desc.i.i.i124 = load ptr, ptr %slot.i.i.i123, align 8
  %81 = icmp eq ptr %desc.i.i.i124, null
  br i1 %81, label %skip_dtor.i.i.i120, label %read_dtor.i.i.i125

read_dtor.i.i.i125:                               ; preds = %lookup_desc.i.i.i121
  %dtorp.i.i.i126 = getelementptr inbounds nuw i8, ptr %desc.i.i.i124, i64 16
  %dtor.i.i.i127 = load ptr, ptr %dtorp.i.i.i126, align 8
  %82 = icmp eq ptr %dtor.i.i.i127, null
  br i1 %82, label %skip_dtor.i.i.i120, label %call_dtor.i.i.i128

call_dtor.i.i.i128:                               ; preds = %read_dtor.i.i.i125
  tail call void %dtor.i.i.i127(ptr nonnull %76) #31
  br label %skip_dtor.i.i.i120

skip_dtor.i.i.i120:                               ; preds = %call_dtor.i.i.i128, %read_dtor.i.i.i125, %lookup_desc.i.i.i121, %do_free.i.i.i117
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i114)
  br label %buchar_variant_typename.exit130

buchar_variant_typename.exit130:                  ; preds = %bucle_arc_release.exit112, %74, %do_release.i.i.i113, %skip_dtor.i.i.i120
  store i64 2, ptr @__bucle.src.5.value, align 16
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %83 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.5.76, i64 noundef 7) #31
  %84 = load i64, ptr @__bucle.src.5.value, align 16
  %85 = icmp eq i64 %84, 2
  br i1 %85, label %variant_as_ok_15, label %variant_as_fail_16

variant_as_fail_16:                               ; preds = %buchar_variant_typename.exit130
  tail call void @buchar_variant_type_error(i64 %84, i64 2)
  unreachable

variant_as_ok_15:                                 ; preds = %buchar_variant_typename.exit130
  %.unpack = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %.unpack61 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i131 = tail call i32 @putchar(i32 32)
  %86 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %87 = load ptr, ptr %86, align 8, !tbaa !44
  %88 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %87) #31
  %putchar.i132 = tail call i32 @putchar(i32 32)
  %89 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #31
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack61) #31
  %putchar.i133 = tail call i32 @putchar(i32 105)
  %putchar.i134 = tail call i32 @putchar(i32 10)
  %hdr.i135 = getelementptr i8, ptr %83, i64 -16
  %rc.i136 = load i64, ptr %hdr.i135, align 8
  %rc1.i137 = add i64 %rc.i136, -1
  store i64 %rc1.i137, ptr %hdr.i135, align 8
  %91 = icmp eq i64 %rc1.i137, 0
  br i1 %91, label %do_free.i138, label %bucle_arc_release.exit150

do_free.i138:                                     ; preds = %variant_as_ok_15
  %tidp.i139 = getelementptr i8, ptr %83, i64 -8
  %tid.i140 = load i32, ptr %tidp.i139, align 4
  %92 = add i32 %tid.i140, -1
  %93 = icmp ult i32 %92, 63
  br i1 %93, label %lookup_desc.i142, label %skip_dtor.i141

lookup_desc.i142:                                 ; preds = %do_free.i138
  %idx.i143 = zext nneg i32 %tid.i140 to i64
  %slot.i144 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i143
  %desc.i145 = load ptr, ptr %slot.i144, align 8
  %94 = icmp eq ptr %desc.i145, null
  br i1 %94, label %skip_dtor.i141, label %read_dtor.i146

read_dtor.i146:                                   ; preds = %lookup_desc.i142
  %dtorp.i147 = getelementptr inbounds nuw i8, ptr %desc.i145, i64 16
  %dtor.i148 = load ptr, ptr %dtorp.i147, align 8
  %95 = icmp eq ptr %dtor.i148, null
  br i1 %95, label %skip_dtor.i141, label %call_dtor.i149

call_dtor.i149:                                   ; preds = %read_dtor.i146
  tail call void %dtor.i148(ptr nonnull %83)
  br label %skip_dtor.i141

skip_dtor.i141:                                   ; preds = %call_dtor.i149, %read_dtor.i146, %lookup_desc.i142, %do_free.i138
  tail call void @bucle_pool_free(ptr %hdr.i135)
  br label %bucle_arc_release.exit150

bucle_arc_release.exit150:                        ; preds = %variant_as_ok_15, %skip_dtor.i141
  %96 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.223, i64 5)
  %97 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %98 = icmp eq i64 %97, 3
  br i1 %98, label %99, label %buchar_variant_typename.exit168

99:                                               ; preds = %bucle_arc_release.exit150
  %100 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %101 = inttoptr i64 %100 to ptr
  %102 = icmp eq i64 %100, 0
  br i1 %102, label %buchar_variant_typename.exit168, label %do_release.i.i.i151

do_release.i.i.i151:                              ; preds = %99
  %hdr.i.i4.i152 = getelementptr i8, ptr %101, i64 -16
  %rc.i.i5.i153 = load i64, ptr %hdr.i.i4.i152, align 4
  %rc1.i.i.i154 = add i64 %rc.i.i5.i153, -1
  store i64 %rc1.i.i.i154, ptr %hdr.i.i4.i152, align 4
  %103 = icmp eq i64 %rc1.i.i.i154, 0
  br i1 %103, label %do_free.i.i.i155, label %buchar_variant_typename.exit168

do_free.i.i.i155:                                 ; preds = %do_release.i.i.i151
  %tidp.i.i.i156 = getelementptr i8, ptr %101, i64 -8
  %tid.i.i.i157 = load i32, ptr %tidp.i.i.i156, align 4
  %104 = add i32 %tid.i.i.i157, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i.i.i159, label %skip_dtor.i.i.i158

lookup_desc.i.i.i159:                             ; preds = %do_free.i.i.i155
  %idx.i.i.i160 = zext nneg i32 %tid.i.i.i157 to i64
  %slot.i.i.i161 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i160
  %desc.i.i.i162 = load ptr, ptr %slot.i.i.i161, align 8
  %106 = icmp eq ptr %desc.i.i.i162, null
  br i1 %106, label %skip_dtor.i.i.i158, label %read_dtor.i.i.i163

read_dtor.i.i.i163:                               ; preds = %lookup_desc.i.i.i159
  %dtorp.i.i.i164 = getelementptr inbounds nuw i8, ptr %desc.i.i.i162, i64 16
  %dtor.i.i.i165 = load ptr, ptr %dtorp.i.i.i164, align 8
  %107 = icmp eq ptr %dtor.i.i.i165, null
  br i1 %107, label %skip_dtor.i.i.i158, label %call_dtor.i.i.i166

call_dtor.i.i.i166:                               ; preds = %read_dtor.i.i.i163
  tail call void %dtor.i.i.i165(ptr nonnull %101) #31
  br label %skip_dtor.i.i.i158

skip_dtor.i.i.i158:                               ; preds = %call_dtor.i.i.i166, %read_dtor.i.i.i163, %lookup_desc.i.i.i159, %do_free.i.i.i155
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i152)
  br label %buchar_variant_typename.exit168

buchar_variant_typename.exit168:                  ; preds = %bucle_arc_release.exit150, %99, %do_release.i.i.i151, %skip_dtor.i.i.i158
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 3, ptr @__bucle.src.5.value, align 16
  store ptr %96, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %108 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.6.77, i64 noundef 6) #31
  %109 = load i64, ptr @__bucle.src.5.value, align 16
  %110 = icmp eq i64 %109, 3
  br i1 %110, label %variant_as_ok_17, label %variant_as_fail_18

variant_as_fail_18:                               ; preds = %buchar_variant_typename.exit168
  tail call void @buchar_variant_type_error(i64 %109, i64 3)
  unreachable

variant_as_ok_17:                                 ; preds = %buchar_variant_typename.exit168
  %111 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %112 = icmp eq ptr %111, null
  br i1 %112, label %do_release.i, label %do_retain.i

do_retain.i:                                      ; preds = %variant_as_ok_17
  %hdr.i169 = getelementptr i8, ptr %111, i64 -16
  %rc.i170 = load i64, ptr %hdr.i169, align 4
  %113 = add i64 %rc.i170, 1
  store i64 %113, ptr %hdr.i169, align 4
  br label %do_release.i

do_release.i:                                     ; preds = %do_retain.i, %variant_as_ok_17
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i171 = tail call i32 @putchar(i32 32)
  %114 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %115 = load ptr, ptr %114, align 8, !tbaa !44
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %115) #31
  %putchar.i172 = tail call i32 @putchar(i32 32)
  %117 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !44
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %118) #31
  %putchar.i173 = tail call i32 @putchar(i32 10)
  %hdr.i174 = getelementptr i8, ptr %111, i64 -16
  %rc.i175 = load i64, ptr %hdr.i174, align 8
  %rc1.i176 = add i64 %rc.i175, -1
  store i64 %rc1.i176, ptr %hdr.i174, align 8
  %120 = icmp eq i64 %rc1.i176, 0
  br i1 %120, label %do_free.i177, label %bucle_arc_release.exit189

do_free.i177:                                     ; preds = %do_release.i
  %tidp.i178 = getelementptr i8, ptr %111, i64 -8
  %tid.i179 = load i32, ptr %tidp.i178, align 4
  %121 = add i32 %tid.i179, -1
  %122 = icmp ult i32 %121, 63
  br i1 %122, label %lookup_desc.i181, label %skip_dtor.i180

lookup_desc.i181:                                 ; preds = %do_free.i177
  %idx.i182 = zext nneg i32 %tid.i179 to i64
  %slot.i183 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i182
  %desc.i184 = load ptr, ptr %slot.i183, align 8
  %123 = icmp eq ptr %desc.i184, null
  br i1 %123, label %skip_dtor.i180, label %read_dtor.i185

read_dtor.i185:                                   ; preds = %lookup_desc.i181
  %dtorp.i186 = getelementptr inbounds nuw i8, ptr %desc.i184, i64 16
  %dtor.i187 = load ptr, ptr %dtorp.i186, align 8
  %124 = icmp eq ptr %dtor.i187, null
  br i1 %124, label %skip_dtor.i180, label %call_dtor.i188

call_dtor.i188:                                   ; preds = %read_dtor.i185
  tail call void %dtor.i187(ptr nonnull %111)
  br label %skip_dtor.i180

skip_dtor.i180:                                   ; preds = %call_dtor.i188, %read_dtor.i185, %lookup_desc.i181, %do_free.i177
  tail call void @bucle_pool_free(ptr %hdr.i174)
  br label %bucle_arc_release.exit189

bucle_arc_release.exit189:                        ; preds = %do_release.i, %skip_dtor.i180
  %hdr.i191 = getelementptr i8, ptr %108, i64 -16
  %rc.i192 = load i64, ptr %hdr.i191, align 4
  %rc1.i193 = add i64 %rc.i192, -1
  store i64 %rc1.i193, ptr %hdr.i191, align 4
  %125 = icmp eq i64 %rc1.i193, 0
  br i1 %125, label %do_free.i194, label %bucle_arc_release.exit206

do_free.i194:                                     ; preds = %bucle_arc_release.exit189
  %tidp.i195 = getelementptr i8, ptr %108, i64 -8
  %tid.i196 = load i32, ptr %tidp.i195, align 4
  %126 = add i32 %tid.i196, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i198, label %skip_dtor.i197

lookup_desc.i198:                                 ; preds = %do_free.i194
  %idx.i199 = zext nneg i32 %tid.i196 to i64
  %slot.i200 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i199
  %desc.i201 = load ptr, ptr %slot.i200, align 8
  %128 = icmp eq ptr %desc.i201, null
  br i1 %128, label %skip_dtor.i197, label %read_dtor.i202

read_dtor.i202:                                   ; preds = %lookup_desc.i198
  %dtorp.i203 = getelementptr inbounds nuw i8, ptr %desc.i201, i64 16
  %dtor.i204 = load ptr, ptr %dtorp.i203, align 8
  %129 = icmp eq ptr %dtor.i204, null
  br i1 %129, label %skip_dtor.i197, label %call_dtor.i205

call_dtor.i205:                                   ; preds = %read_dtor.i202
  tail call void %dtor.i204(ptr nonnull %108)
  br label %skip_dtor.i197

skip_dtor.i197:                                   ; preds = %call_dtor.i205, %read_dtor.i202, %lookup_desc.i198, %do_free.i194
  tail call void @bucle_pool_free(ptr %hdr.i191)
  br label %bucle_arc_release.exit206

bucle_arc_release.exit206:                        ; preds = %bucle_arc_release.exit189, %skip_dtor.i197
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i64 24, i1 false)
  %130 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %131 = icmp eq i64 %130, 3
  br i1 %131, label %132, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit210

132:                                              ; preds = %bucle_arc_release.exit206
  %133 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %134 = icmp eq i64 %133, 0
  br i1 %134, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit210, label %do_retain.i.i.i207

do_retain.i.i.i207:                               ; preds = %132
  %135 = inttoptr i64 %133 to ptr
  %hdr.i.i.i208 = getelementptr i8, ptr %135, i64 -16
  %rc.i.i.i209 = load i64, ptr %hdr.i.i.i208, align 4
  %136 = add i64 %rc.i.i.i209, 1
  store i64 %136, ptr %hdr.i.i.i208, align 4
  %.pr = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit210

__arc_elem_witness_tagged_union_int_float_complex_string.exit210: ; preds = %bucle_arc_release.exit206, %132, %do_retain.i.i.i207
  %137 = phi i64 [ %130, %bucle_arc_release.exit206 ], [ 3, %132 ], [ %.pr, %do_retain.i.i.i207 ]
  %138 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %139 = icmp eq i64 %137, %138
  br i1 %139, label %140, label %buchar_variant_eq.exit218.thread

140:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit210
  switch i64 %137, label %buchar_variant_eq.exit.thread [
    i64 0, label %buchar_variant_eq.exit.thread.thread1035
    i64 1, label %buchar_variant_eq.exit.thread.thread1038
    i64 2, label %149
    i64 3, label %158
  ]

buchar_variant_eq.exit.thread.thread1035:         ; preds = %140
  %141 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %142 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %143 = icmp eq i64 %141, %142
  %144 = icmp ne i64 %141, %142
  %cond.fr10231045 = freeze i1 %143
  br i1 %cond.fr10231045, label %229, label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit.thread.thread1038:         ; preds = %140
  %145 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %146 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %147 = fcmp oeq double %145, %146
  %148 = fcmp une double %145, %146
  %cond.fr10251047 = freeze i1 %147
  br i1 %cond.fr10251047, label %229, label %buchar_variant_eq.exit218.thread

149:                                              ; preds = %140
  %150 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %151 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %152 = fcmp oeq double %150, %151
  br i1 %152, label %153, label %buchar_variant_eq.exit218.thread

153:                                              ; preds = %149
  %154 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  %155 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  %156 = fcmp oeq double %154, %155
  %157 = freeze i1 %156
  br label %buchar_variant_eq.exit.thread.thread

158:                                              ; preds = %140
  %159 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %160 = inttoptr i64 %159 to ptr
  %161 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %162 = inttoptr i64 %161 to ptr
  %163 = load i64, ptr %160, align 8, !tbaa !52
  %164 = load i64, ptr %162, align 8, !tbaa !52
  %165 = icmp eq i64 %163, %164
  br i1 %165, label %166, label %buchar_variant_eq.exit218.thread

166:                                              ; preds = %158
  %167 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !44
  %169 = getelementptr inbounds nuw i8, ptr %162, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !44
  br label %171

171:                                              ; preds = %176, %166
  %172 = phi i64 [ 0, %166 ], [ %173, %176 ]
  %173 = add i64 %172, 8
  %.not.not.i.not.not.not.i.not.not.not.not = icmp sgt i64 %173, %163
  br i1 %.not.not.i.not.not.not.i.not.not.not.not, label %174, label %176

174:                                              ; preds = %171
  %175 = icmp slt i64 %172, %163
  br i1 %175, label %.preheader.i.i, label %buchar_variant_eq.exit.thread

176:                                              ; preds = %171
  %177 = getelementptr inbounds i8, ptr %168, i64 %172
  %178 = load i64, ptr %177, align 1
  %179 = getelementptr inbounds i8, ptr %170, i64 %172
  %180 = load i64, ptr %179, align 1
  %181 = icmp eq i64 %178, %180
  br i1 %181, label %171, label %buchar_variant_eq.exit.thread, !llvm.loop !53

.preheader.i.i:                                   ; preds = %174, %.preheader.i.i
  %182 = phi i64 [ %188, %.preheader.i.i ], [ %172, %174 ]
  %183 = getelementptr inbounds i8, ptr %168, i64 %182
  %184 = load i8, ptr %183, align 1, !tbaa !58
  %185 = getelementptr inbounds i8, ptr %170, i64 %182
  %186 = load i8, ptr %185, align 1, !tbaa !58
  %187 = icmp eq i8 %184, %186
  %188 = add i64 %182, 1
  %189 = icmp ne i64 %188, %163
  %or.cond.not = and i1 %189, %187
  br i1 %or.cond.not, label %.preheader.i.i, label %buchar_variant_eq.exit.thread, !llvm.loop !59

buchar_variant_eq.exit.thread:                    ; preds = %176, %.preheader.i.i, %174, %140
  %.shrunk.i1011 = phi i1 [ false, %140 ], [ true, %174 ], [ %187, %.preheader.i.i ], [ false, %176 ]
  switch i64 %137, label %buchar_variant_eq.exit218 [
    i64 0, label %190
    i64 1, label %194
    i64 2, label %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge
    i64 3, label %buchar_variant_eq.exit.thread.thread1041
  ]

buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge: ; preds = %buchar_variant_eq.exit.thread
  %.pre1081 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %.pre1082 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  br label %buchar_variant_eq.exit.thread.thread

190:                                              ; preds = %buchar_variant_eq.exit.thread
  %191 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %192 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %193 = icmp ne i64 %191, %192
  br i1 %.shrunk.i1011, label %229, label %buchar_variant_eq.exit218.thread

194:                                              ; preds = %buchar_variant_eq.exit.thread
  %195 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %196 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %197 = fcmp une double %195, %196
  br i1 %.shrunk.i1011, label %229, label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit.thread.thread:             ; preds = %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge, %153
  %198 = phi double [ %.pre1082, %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge ], [ %151, %153 ]
  %199 = phi double [ %.pre1081, %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge ], [ %150, %153 ]
  %.shrunk.i10111034 = phi i1 [ %.shrunk.i1011, %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge ], [ %157, %153 ]
  %200 = fcmp oeq double %199, %198
  br i1 %200, label %201, label %buchar_variant_eq.exit218

201:                                              ; preds = %buchar_variant_eq.exit.thread.thread
  %202 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  %203 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  %204 = fcmp une double %202, %203
  br i1 %.shrunk.i10111034, label %229, label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit.thread.thread1041:         ; preds = %buchar_variant_eq.exit.thread
  %.pre = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %.pre1077 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %.phi.trans.insert = inttoptr i64 %.pre to ptr
  %.pre1078 = load i64, ptr %.phi.trans.insert, align 8, !tbaa !52
  %.phi.trans.insert1079 = inttoptr i64 %.pre1077 to ptr
  %.pre1080 = load i64, ptr %.phi.trans.insert1079, align 8, !tbaa !52
  %205 = icmp eq i64 %.pre1078, %.pre1080
  br i1 %205, label %206, label %buchar_variant_eq.exit218

206:                                              ; preds = %buchar_variant_eq.exit.thread.thread1041
  %207 = getelementptr inbounds nuw i8, ptr %.phi.trans.insert, i64 16
  %208 = load ptr, ptr %207, align 8, !tbaa !44
  %209 = getelementptr inbounds nuw i8, ptr %.phi.trans.insert1079, i64 16
  %210 = load ptr, ptr %209, align 8, !tbaa !44
  br label %211

211:                                              ; preds = %216, %206
  %212 = phi i64 [ 0, %206 ], [ %213, %216 ]
  %213 = add i64 %212, 8
  %.not.not.i.not.not.not.i212.not.not.not.not = icmp sgt i64 %213, %.pre1080
  br i1 %.not.not.i.not.not.not.i212.not.not.not.not, label %214, label %216

214:                                              ; preds = %211
  %215 = icmp slt i64 %212, %.pre1080
  br i1 %215, label %.preheader.i.i214, label %buchar_variant_eq.exit218

216:                                              ; preds = %211
  %217 = getelementptr inbounds i8, ptr %208, i64 %212
  %218 = load i64, ptr %217, align 1
  %219 = getelementptr inbounds i8, ptr %210, i64 %212
  %220 = load i64, ptr %219, align 1
  %221 = icmp eq i64 %218, %220
  br i1 %221, label %211, label %buchar_variant_eq.exit218, !llvm.loop !53

.preheader.i.i214:                                ; preds = %214, %.preheader.i.i214
  %222 = phi i64 [ %227, %.preheader.i.i214 ], [ %212, %214 ]
  %223 = getelementptr inbounds i8, ptr %208, i64 %222
  %224 = load i8, ptr %223, align 1, !tbaa !58
  %225 = getelementptr inbounds i8, ptr %210, i64 %222
  %226 = load i8, ptr %225, align 1, !tbaa !58
  %.not1141 = icmp ne i8 %224, %226
  %227 = add i64 %222, 1
  %228 = icmp eq i64 %227, %.pre1080
  %or.cond1153 = or i1 %.not1141, %228
  br i1 %or.cond1153, label %buchar_variant_eq.exit218, label %.preheader.i.i214, !llvm.loop !59

buchar_variant_eq.exit218:                        ; preds = %216, %.preheader.i.i214, %buchar_variant_eq.exit.thread, %buchar_variant_eq.exit.thread.thread, %buchar_variant_eq.exit.thread.thread1041, %214
  %.shrunk.i1010 = phi i1 [ %.shrunk.i1011, %buchar_variant_eq.exit.thread ], [ %.shrunk.i1011, %buchar_variant_eq.exit.thread.thread1041 ], [ %.shrunk.i1011, %214 ], [ %.shrunk.i10111034, %buchar_variant_eq.exit.thread.thread ], [ %.shrunk.i1011, %.preheader.i.i214 ], [ %.shrunk.i1011, %216 ]
  %.not = phi i1 [ true, %buchar_variant_eq.exit.thread ], [ true, %buchar_variant_eq.exit.thread.thread1041 ], [ false, %214 ], [ true, %buchar_variant_eq.exit.thread.thread ], [ %.not1141, %.preheader.i.i214 ], [ true, %216 ]
  br i1 %.shrunk.i1010, label %229, label %buchar_variant_eq.exit218.thread

229:                                              ; preds = %buchar_variant_eq.exit.thread.thread1038, %buchar_variant_eq.exit.thread.thread1035, %194, %190, %201, %buchar_variant_eq.exit218
  %.not1021 = phi i1 [ %204, %201 ], [ %.not, %buchar_variant_eq.exit218 ], [ %193, %190 ], [ %197, %194 ], [ %144, %buchar_variant_eq.exit.thread.thread1035 ], [ %148, %buchar_variant_eq.exit.thread.thread1038 ]
  br label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit218.thread:                 ; preds = %149, %158, %buchar_variant_eq.exit.thread.thread1038, %buchar_variant_eq.exit.thread.thread1035, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210, %194, %190, %201, %buchar_variant_eq.exit218, %229
  %.not1018 = phi i1 [ %.not1021, %229 ], [ %.not, %buchar_variant_eq.exit218 ], [ %197, %194 ], [ %204, %201 ], [ %193, %190 ], [ true, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210 ], [ %144, %buchar_variant_eq.exit.thread.thread1035 ], [ %148, %buchar_variant_eq.exit.thread.thread1038 ], [ true, %158 ], [ true, %149 ]
  %230 = phi ptr [ @.str.3, %229 ], [ @.str.4, %buchar_variant_eq.exit218 ], [ @.str.4, %194 ], [ @.str.4, %201 ], [ @.str.4, %190 ], [ @.str.4, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210 ], [ @.str.4, %buchar_variant_eq.exit.thread.thread1035 ], [ @.str.4, %buchar_variant_eq.exit.thread.thread1038 ], [ @.str.4, %158 ], [ @.str.4, %149 ]
  %231 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %230) #31
  %putchar.i219 = tail call i32 @putchar(i32 32)
  %cond.fr1026 = freeze i1 %.not1018
  %spec.select = select i1 %cond.fr1026, ptr @.str.3, ptr @.str.4
  %232 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %spec.select) #31
  %putchar.i220 = tail call i32 @putchar(i32 10)
  %233 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %234 = icmp eq i64 %233, 3
  br i1 %234, label %235, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237

235:                                              ; preds = %buchar_variant_eq.exit218.thread
  %236 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %237 = inttoptr i64 %236 to ptr
  %238 = icmp eq i64 %236, 0
  br i1 %238, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237, label %do_release.i.i.i221

do_release.i.i.i221:                              ; preds = %235
  %hdr.i.i4.i222 = getelementptr i8, ptr %237, i64 -16
  %rc.i.i5.i223 = load i64, ptr %hdr.i.i4.i222, align 4
  %rc1.i.i.i224 = add i64 %rc.i.i5.i223, -1
  store i64 %rc1.i.i.i224, ptr %hdr.i.i4.i222, align 4
  %239 = icmp eq i64 %rc1.i.i.i224, 0
  br i1 %239, label %do_free.i.i.i225, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237

do_free.i.i.i225:                                 ; preds = %do_release.i.i.i221
  %tidp.i.i.i226 = getelementptr i8, ptr %237, i64 -8
  %tid.i.i.i227 = load i32, ptr %tidp.i.i.i226, align 4
  %240 = add i32 %tid.i.i.i227, -1
  %241 = icmp ult i32 %240, 63
  br i1 %241, label %lookup_desc.i.i.i229, label %skip_dtor.i.i.i228

lookup_desc.i.i.i229:                             ; preds = %do_free.i.i.i225
  %idx.i.i.i230 = zext nneg i32 %tid.i.i.i227 to i64
  %slot.i.i.i231 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i230
  %desc.i.i.i232 = load ptr, ptr %slot.i.i.i231, align 8
  %242 = icmp eq ptr %desc.i.i.i232, null
  br i1 %242, label %skip_dtor.i.i.i228, label %read_dtor.i.i.i233

read_dtor.i.i.i233:                               ; preds = %lookup_desc.i.i.i229
  %dtorp.i.i.i234 = getelementptr inbounds nuw i8, ptr %desc.i.i.i232, i64 16
  %dtor.i.i.i235 = load ptr, ptr %dtorp.i.i.i234, align 8
  %243 = icmp eq ptr %dtor.i.i.i235, null
  br i1 %243, label %skip_dtor.i.i.i228, label %call_dtor.i.i.i236

call_dtor.i.i.i236:                               ; preds = %read_dtor.i.i.i233
  tail call void %dtor.i.i.i235(ptr nonnull %237) #31
  br label %skip_dtor.i.i.i228

skip_dtor.i.i.i228:                               ; preds = %call_dtor.i.i.i236, %read_dtor.i.i.i233, %lookup_desc.i.i.i229, %do_free.i.i.i225
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i222)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237

__arc_elem_witness_tagged_union_int_float_complex_string.exit237: ; preds = %buchar_variant_eq.exit218.thread, %235, %do_release.i.i.i221, %skip_dtor.i.i.i228
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %244 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %245 = icmp eq i64 %244, 0
  %246 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %.fr = freeze i64 %246
  %247 = icmp eq i64 %.fr, 7
  %248 = and i1 %245, %247
  %249 = select i1 %248, ptr @.str.3, ptr @.str.4
  %250 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %249) #31
  %putchar.i246 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i247 = tail call i32 @putchar(i32 10)
  %251 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.277, i64 5)
  %252 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %253 = icmp eq i64 %252, 3
  br i1 %253, label %254, label %do_release.i.i.i265

254:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit237
  %255 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %256 = inttoptr i64 %255 to ptr
  %257 = icmp eq i64 %255, 0
  br i1 %257, label %do_release.i.i.i265, label %do_release.i.i.i248

do_release.i.i.i248:                              ; preds = %254
  %hdr.i.i4.i249 = getelementptr i8, ptr %256, i64 -16
  %rc.i.i5.i250 = load i64, ptr %hdr.i.i4.i249, align 4
  %rc1.i.i.i251 = add i64 %rc.i.i5.i250, -1
  store i64 %rc1.i.i.i251, ptr %hdr.i.i4.i249, align 4
  %258 = icmp eq i64 %rc1.i.i.i251, 0
  br i1 %258, label %do_free.i.i.i252, label %do_release.i.i.i265

do_free.i.i.i252:                                 ; preds = %do_release.i.i.i248
  %tidp.i.i.i253 = getelementptr i8, ptr %256, i64 -8
  %tid.i.i.i254 = load i32, ptr %tidp.i.i.i253, align 4
  %259 = add i32 %tid.i.i.i254, -1
  %260 = icmp ult i32 %259, 63
  br i1 %260, label %lookup_desc.i.i.i256, label %skip_dtor.i.i.i255

lookup_desc.i.i.i256:                             ; preds = %do_free.i.i.i252
  %idx.i.i.i257 = zext nneg i32 %tid.i.i.i254 to i64
  %slot.i.i.i258 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i257
  %desc.i.i.i259 = load ptr, ptr %slot.i.i.i258, align 8
  %261 = icmp eq ptr %desc.i.i.i259, null
  br i1 %261, label %skip_dtor.i.i.i255, label %read_dtor.i.i.i260

read_dtor.i.i.i260:                               ; preds = %lookup_desc.i.i.i256
  %dtorp.i.i.i261 = getelementptr inbounds nuw i8, ptr %desc.i.i.i259, i64 16
  %dtor.i.i.i262 = load ptr, ptr %dtorp.i.i.i261, align 8
  %262 = icmp eq ptr %dtor.i.i.i262, null
  br i1 %262, label %skip_dtor.i.i.i255, label %call_dtor.i.i.i263

call_dtor.i.i.i263:                               ; preds = %read_dtor.i.i.i260
  tail call void %dtor.i.i.i262(ptr nonnull %256) #31
  br label %skip_dtor.i.i.i255

skip_dtor.i.i.i255:                               ; preds = %call_dtor.i.i.i263, %read_dtor.i.i.i260, %lookup_desc.i.i.i256, %do_free.i.i.i252
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i249)
  br label %do_release.i.i.i265

do_release.i.i.i265:                              ; preds = %skip_dtor.i.i.i255, %do_release.i.i.i248, %254, %__arc_elem_witness_tagged_union_int_float_complex_string.exit237
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %251, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %hdr.i.i4.i266 = getelementptr i8, ptr %251, i64 -16
  %rc.i.i5.i267 = load i64, ptr %hdr.i.i4.i266, align 4
  %rc1.i.i.i268 = add i64 %rc.i.i5.i267, -1
  store i64 %rc1.i.i.i268, ptr %hdr.i.i4.i266, align 4
  %263 = icmp eq i64 %rc1.i.i.i268, 0
  br i1 %263, label %do_free.i.i.i269, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit281

do_free.i.i.i269:                                 ; preds = %do_release.i.i.i265
  %tidp.i.i.i270 = getelementptr i8, ptr %251, i64 -8
  %tid.i.i.i271 = load i32, ptr %tidp.i.i.i270, align 4
  %264 = add i32 %tid.i.i.i271, -1
  %265 = icmp ult i32 %264, 63
  br i1 %265, label %lookup_desc.i.i.i273, label %skip_dtor.i.i.i272

lookup_desc.i.i.i273:                             ; preds = %do_free.i.i.i269
  %idx.i.i.i274 = zext nneg i32 %tid.i.i.i271 to i64
  %slot.i.i.i275 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i274
  %desc.i.i.i276 = load ptr, ptr %slot.i.i.i275, align 8
  %266 = icmp eq ptr %desc.i.i.i276, null
  br i1 %266, label %skip_dtor.i.i.i272, label %read_dtor.i.i.i277

read_dtor.i.i.i277:                               ; preds = %lookup_desc.i.i.i273
  %dtorp.i.i.i278 = getelementptr inbounds nuw i8, ptr %desc.i.i.i276, i64 16
  %dtor.i.i.i279 = load ptr, ptr %dtorp.i.i.i278, align 8
  %267 = icmp eq ptr %dtor.i.i.i279, null
  br i1 %267, label %skip_dtor.i.i.i272, label %call_dtor.i.i.i280

call_dtor.i.i.i280:                               ; preds = %read_dtor.i.i.i277
  tail call void %dtor.i.i.i279(ptr nonnull %251) #31
  br label %skip_dtor.i.i.i272

skip_dtor.i.i.i272:                               ; preds = %call_dtor.i.i.i280, %read_dtor.i.i.i277, %lookup_desc.i.i.i273, %do_free.i.i.i269
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i266)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit281

__arc_elem_witness_tagged_union_int_float_complex_string.exit281: ; preds = %do_release.i.i.i265, %skip_dtor.i.i.i272
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %268 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.293, i64 4)
  %269 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %270 = icmp eq i64 %269, 3
  br i1 %270, label %271, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367

271:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit281
  %272 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %273 = inttoptr i64 %272 to ptr
  %274 = icmp eq i64 %272, 0
  br i1 %274, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367, label %do_release.i.i.i282

do_release.i.i.i282:                              ; preds = %271
  %hdr.i.i4.i283 = getelementptr i8, ptr %273, i64 -16
  %rc.i.i5.i284 = load i64, ptr %hdr.i.i4.i283, align 4
  %rc1.i.i.i285 = add i64 %rc.i.i5.i284, -1
  store i64 %rc1.i.i.i285, ptr %hdr.i.i4.i283, align 4
  %275 = icmp eq i64 %rc1.i.i.i285, 0
  br i1 %275, label %do_free.i.i.i286, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367

do_free.i.i.i286:                                 ; preds = %do_release.i.i.i282
  %tidp.i.i.i287 = getelementptr i8, ptr %273, i64 -8
  %tid.i.i.i288 = load i32, ptr %tidp.i.i.i287, align 4
  %276 = add i32 %tid.i.i.i288, -1
  %277 = icmp ult i32 %276, 63
  br i1 %277, label %lookup_desc.i.i.i290, label %skip_dtor.i.i.i289

lookup_desc.i.i.i290:                             ; preds = %do_free.i.i.i286
  %idx.i.i.i291 = zext nneg i32 %tid.i.i.i288 to i64
  %slot.i.i.i292 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i291
  %desc.i.i.i293 = load ptr, ptr %slot.i.i.i292, align 8
  %278 = icmp eq ptr %desc.i.i.i293, null
  br i1 %278, label %skip_dtor.i.i.i289, label %read_dtor.i.i.i294

read_dtor.i.i.i294:                               ; preds = %lookup_desc.i.i.i290
  %dtorp.i.i.i295 = getelementptr inbounds nuw i8, ptr %desc.i.i.i293, i64 16
  %dtor.i.i.i296 = load ptr, ptr %dtorp.i.i.i295, align 8
  %279 = icmp eq ptr %dtor.i.i.i296, null
  br i1 %279, label %skip_dtor.i.i.i289, label %call_dtor.i.i.i297

call_dtor.i.i.i297:                               ; preds = %read_dtor.i.i.i294
  tail call void %dtor.i.i.i296(ptr nonnull %273) #31
  br label %skip_dtor.i.i.i289

skip_dtor.i.i.i289:                               ; preds = %call_dtor.i.i.i297, %read_dtor.i.i.i294, %lookup_desc.i.i.i290, %do_free.i.i.i286
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i283)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367

__arc_elem_witness_tagged_union_int_float_complex_string.exit367: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit281, %271, %do_release.i.i.i282, %skip_dtor.i.i.i289
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %268, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i299 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %280 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.345, i64 5)
  %281 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %282 = icmp eq i64 %281, 3
  br i1 %282, label %283, label %do_release.i.i.i385

283:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit367
  %284 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %285 = inttoptr i64 %284 to ptr
  %286 = icmp eq i64 %284, 0
  br i1 %286, label %do_release.i.i.i385, label %do_release.i.i.i368

do_release.i.i.i368:                              ; preds = %283
  %hdr.i.i4.i369 = getelementptr i8, ptr %285, i64 -16
  %rc.i.i5.i370 = load i64, ptr %hdr.i.i4.i369, align 4
  %rc1.i.i.i371 = add i64 %rc.i.i5.i370, -1
  store i64 %rc1.i.i.i371, ptr %hdr.i.i4.i369, align 4
  %287 = icmp eq i64 %rc1.i.i.i371, 0
  br i1 %287, label %do_free.i.i.i372, label %do_release.i.i.i385

do_free.i.i.i372:                                 ; preds = %do_release.i.i.i368
  %tidp.i.i.i373 = getelementptr i8, ptr %285, i64 -8
  %tid.i.i.i374 = load i32, ptr %tidp.i.i.i373, align 4
  %288 = add i32 %tid.i.i.i374, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i.i.i376, label %skip_dtor.i.i.i375

lookup_desc.i.i.i376:                             ; preds = %do_free.i.i.i372
  %idx.i.i.i377 = zext nneg i32 %tid.i.i.i374 to i64
  %slot.i.i.i378 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i377
  %desc.i.i.i379 = load ptr, ptr %slot.i.i.i378, align 8
  %290 = icmp eq ptr %desc.i.i.i379, null
  br i1 %290, label %skip_dtor.i.i.i375, label %read_dtor.i.i.i380

read_dtor.i.i.i380:                               ; preds = %lookup_desc.i.i.i376
  %dtorp.i.i.i381 = getelementptr inbounds nuw i8, ptr %desc.i.i.i379, i64 16
  %dtor.i.i.i382 = load ptr, ptr %dtorp.i.i.i381, align 8
  %291 = icmp eq ptr %dtor.i.i.i382, null
  br i1 %291, label %skip_dtor.i.i.i375, label %call_dtor.i.i.i383

call_dtor.i.i.i383:                               ; preds = %read_dtor.i.i.i380
  tail call void %dtor.i.i.i382(ptr nonnull %285) #31
  br label %skip_dtor.i.i.i375

skip_dtor.i.i.i375:                               ; preds = %call_dtor.i.i.i383, %read_dtor.i.i.i380, %lookup_desc.i.i.i376, %do_free.i.i.i372
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i369)
  br label %do_release.i.i.i385

do_release.i.i.i385:                              ; preds = %skip_dtor.i.i.i375, %do_release.i.i.i368, %283, %__arc_elem_witness_tagged_union_int_float_complex_string.exit367
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %280, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i386 = getelementptr i8, ptr %280, i64 -16
  %rc.i.i5.i387 = load i64, ptr %hdr.i.i4.i386, align 4
  %rc1.i.i.i388 = add i64 %rc.i.i5.i387, -1
  store i64 %rc1.i.i.i388, ptr %hdr.i.i4.i386, align 4
  %292 = icmp eq i64 %rc1.i.i.i388, 0
  br i1 %292, label %do_free.i.i.i389, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit435

do_free.i.i.i389:                                 ; preds = %do_release.i.i.i385
  %tidp.i.i.i390 = getelementptr i8, ptr %280, i64 -8
  %tid.i.i.i391 = load i32, ptr %tidp.i.i.i390, align 4
  %293 = add i32 %tid.i.i.i391, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i.i.i393, label %skip_dtor.i.i.i392

lookup_desc.i.i.i393:                             ; preds = %do_free.i.i.i389
  %idx.i.i.i394 = zext nneg i32 %tid.i.i.i391 to i64
  %slot.i.i.i395 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i394
  %desc.i.i.i396 = load ptr, ptr %slot.i.i.i395, align 8
  %295 = icmp eq ptr %desc.i.i.i396, null
  br i1 %295, label %skip_dtor.i.i.i392, label %read_dtor.i.i.i397

read_dtor.i.i.i397:                               ; preds = %lookup_desc.i.i.i393
  %dtorp.i.i.i398 = getelementptr inbounds nuw i8, ptr %desc.i.i.i396, i64 16
  %dtor.i.i.i399 = load ptr, ptr %dtorp.i.i.i398, align 8
  %296 = icmp eq ptr %dtor.i.i.i399, null
  br i1 %296, label %skip_dtor.i.i.i392, label %call_dtor.i.i.i400

call_dtor.i.i.i400:                               ; preds = %read_dtor.i.i.i397
  tail call void %dtor.i.i.i399(ptr nonnull %280) #31
  br label %skip_dtor.i.i.i392

skip_dtor.i.i.i392:                               ; preds = %call_dtor.i.i.i400, %read_dtor.i.i.i397, %lookup_desc.i.i.i393, %do_free.i.i.i389
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i386)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit435

__arc_elem_witness_tagged_union_int_float_complex_string.exit435: ; preds = %do_release.i.i.i385, %skip_dtor.i.i.i392
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.transitions, align 16
  store double 1.100000e+01, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %297 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.380, i64 6)
  %298 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %299 = icmp eq i64 %298, 3
  br i1 %299, label %300, label %do_release.i.i.i453

300:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit435
  %301 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %302 = inttoptr i64 %301 to ptr
  %303 = icmp eq i64 %301, 0
  br i1 %303, label %do_release.i.i.i453, label %do_release.i.i.i436

do_release.i.i.i436:                              ; preds = %300
  %hdr.i.i4.i437 = getelementptr i8, ptr %302, i64 -16
  %rc.i.i5.i438 = load i64, ptr %hdr.i.i4.i437, align 4
  %rc1.i.i.i439 = add i64 %rc.i.i5.i438, -1
  store i64 %rc1.i.i.i439, ptr %hdr.i.i4.i437, align 4
  %304 = icmp eq i64 %rc1.i.i.i439, 0
  br i1 %304, label %do_free.i.i.i440, label %do_release.i.i.i453

do_free.i.i.i440:                                 ; preds = %do_release.i.i.i436
  %tidp.i.i.i441 = getelementptr i8, ptr %302, i64 -8
  %tid.i.i.i442 = load i32, ptr %tidp.i.i.i441, align 4
  %305 = add i32 %tid.i.i.i442, -1
  %306 = icmp ult i32 %305, 63
  br i1 %306, label %lookup_desc.i.i.i444, label %skip_dtor.i.i.i443

lookup_desc.i.i.i444:                             ; preds = %do_free.i.i.i440
  %idx.i.i.i445 = zext nneg i32 %tid.i.i.i442 to i64
  %slot.i.i.i446 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i445
  %desc.i.i.i447 = load ptr, ptr %slot.i.i.i446, align 8
  %307 = icmp eq ptr %desc.i.i.i447, null
  br i1 %307, label %skip_dtor.i.i.i443, label %read_dtor.i.i.i448

read_dtor.i.i.i448:                               ; preds = %lookup_desc.i.i.i444
  %dtorp.i.i.i449 = getelementptr inbounds nuw i8, ptr %desc.i.i.i447, i64 16
  %dtor.i.i.i450 = load ptr, ptr %dtorp.i.i.i449, align 8
  %308 = icmp eq ptr %dtor.i.i.i450, null
  br i1 %308, label %skip_dtor.i.i.i443, label %call_dtor.i.i.i451

call_dtor.i.i.i451:                               ; preds = %read_dtor.i.i.i448
  tail call void %dtor.i.i.i450(ptr nonnull %302) #31
  br label %skip_dtor.i.i.i443

skip_dtor.i.i.i443:                               ; preds = %call_dtor.i.i.i451, %read_dtor.i.i.i448, %lookup_desc.i.i.i444, %do_free.i.i.i440
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i437)
  br label %do_release.i.i.i453

do_release.i.i.i453:                              ; preds = %skip_dtor.i.i.i443, %do_release.i.i.i436, %300, %__arc_elem_witness_tagged_union_int_float_complex_string.exit435
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %297, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i454 = getelementptr i8, ptr %297, i64 -16
  %rc.i.i5.i455 = load i64, ptr %hdr.i.i4.i454, align 4
  %rc1.i.i.i456 = add i64 %rc.i.i5.i455, -1
  store i64 %rc1.i.i.i456, ptr %hdr.i.i4.i454, align 4
  %309 = icmp eq i64 %rc1.i.i.i456, 0
  br i1 %309, label %do_free.i.i.i457, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit469

do_free.i.i.i457:                                 ; preds = %do_release.i.i.i453
  %tidp.i.i.i458 = getelementptr i8, ptr %297, i64 -8
  %tid.i.i.i459 = load i32, ptr %tidp.i.i.i458, align 4
  %310 = add i32 %tid.i.i.i459, -1
  %311 = icmp ult i32 %310, 63
  br i1 %311, label %lookup_desc.i.i.i461, label %skip_dtor.i.i.i460

lookup_desc.i.i.i461:                             ; preds = %do_free.i.i.i457
  %idx.i.i.i462 = zext nneg i32 %tid.i.i.i459 to i64
  %slot.i.i.i463 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i462
  %desc.i.i.i464 = load ptr, ptr %slot.i.i.i463, align 8
  %312 = icmp eq ptr %desc.i.i.i464, null
  br i1 %312, label %skip_dtor.i.i.i460, label %read_dtor.i.i.i465

read_dtor.i.i.i465:                               ; preds = %lookup_desc.i.i.i461
  %dtorp.i.i.i466 = getelementptr inbounds nuw i8, ptr %desc.i.i.i464, i64 16
  %dtor.i.i.i467 = load ptr, ptr %dtorp.i.i.i466, align 8
  %313 = icmp eq ptr %dtor.i.i.i467, null
  br i1 %313, label %skip_dtor.i.i.i460, label %call_dtor.i.i.i468

call_dtor.i.i.i468:                               ; preds = %read_dtor.i.i.i465
  tail call void %dtor.i.i.i467(ptr nonnull %297) #31
  br label %skip_dtor.i.i.i460

skip_dtor.i.i.i460:                               ; preds = %call_dtor.i.i.i468, %read_dtor.i.i.i465, %lookup_desc.i.i.i461, %do_free.i.i.i457
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i454)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit469

__arc_elem_witness_tagged_union_int_float_complex_string.exit469: ; preds = %do_release.i.i.i453, %skip_dtor.i.i.i460
  store i64 2, ptr @__bucle.src.11.transitions, align 16
  store <2 x double> <double 1.300000e+01, double 1.400000e+01>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %314 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.401, i64 7)
  %315 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %316 = icmp eq i64 %315, 3
  br i1 %316, label %317, label %do_release.i.i.i487

317:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit469
  %318 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %319 = inttoptr i64 %318 to ptr
  %320 = icmp eq i64 %318, 0
  br i1 %320, label %do_release.i.i.i487, label %do_release.i.i.i470

do_release.i.i.i470:                              ; preds = %317
  %hdr.i.i4.i471 = getelementptr i8, ptr %319, i64 -16
  %rc.i.i5.i472 = load i64, ptr %hdr.i.i4.i471, align 4
  %rc1.i.i.i473 = add i64 %rc.i.i5.i472, -1
  store i64 %rc1.i.i.i473, ptr %hdr.i.i4.i471, align 4
  %321 = icmp eq i64 %rc1.i.i.i473, 0
  br i1 %321, label %do_free.i.i.i474, label %do_release.i.i.i487

do_free.i.i.i474:                                 ; preds = %do_release.i.i.i470
  %tidp.i.i.i475 = getelementptr i8, ptr %319, i64 -8
  %tid.i.i.i476 = load i32, ptr %tidp.i.i.i475, align 4
  %322 = add i32 %tid.i.i.i476, -1
  %323 = icmp ult i32 %322, 63
  br i1 %323, label %lookup_desc.i.i.i478, label %skip_dtor.i.i.i477

lookup_desc.i.i.i478:                             ; preds = %do_free.i.i.i474
  %idx.i.i.i479 = zext nneg i32 %tid.i.i.i476 to i64
  %slot.i.i.i480 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i479
  %desc.i.i.i481 = load ptr, ptr %slot.i.i.i480, align 8
  %324 = icmp eq ptr %desc.i.i.i481, null
  br i1 %324, label %skip_dtor.i.i.i477, label %read_dtor.i.i.i482

read_dtor.i.i.i482:                               ; preds = %lookup_desc.i.i.i478
  %dtorp.i.i.i483 = getelementptr inbounds nuw i8, ptr %desc.i.i.i481, i64 16
  %dtor.i.i.i484 = load ptr, ptr %dtorp.i.i.i483, align 8
  %325 = icmp eq ptr %dtor.i.i.i484, null
  br i1 %325, label %skip_dtor.i.i.i477, label %call_dtor.i.i.i485

call_dtor.i.i.i485:                               ; preds = %read_dtor.i.i.i482
  tail call void %dtor.i.i.i484(ptr nonnull %319) #31
  br label %skip_dtor.i.i.i477

skip_dtor.i.i.i477:                               ; preds = %call_dtor.i.i.i485, %read_dtor.i.i.i482, %lookup_desc.i.i.i478, %do_free.i.i.i474
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i471)
  br label %do_release.i.i.i487

do_release.i.i.i487:                              ; preds = %skip_dtor.i.i.i477, %do_release.i.i.i470, %317, %__arc_elem_witness_tagged_union_int_float_complex_string.exit469
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %314, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i488 = getelementptr i8, ptr %314, i64 -16
  %rc.i.i5.i489 = load i64, ptr %hdr.i.i4.i488, align 4
  %rc1.i.i.i490 = add i64 %rc.i.i5.i489, -1
  store i64 %rc1.i.i.i490, ptr %hdr.i.i4.i488, align 4
  %326 = icmp eq i64 %rc1.i.i.i490, 0
  br i1 %326, label %do_free.i.i.i491, label %buchar_variant_typename.exit504

do_free.i.i.i491:                                 ; preds = %do_release.i.i.i487
  %tidp.i.i.i492 = getelementptr i8, ptr %314, i64 -8
  %tid.i.i.i493 = load i32, ptr %tidp.i.i.i492, align 4
  %327 = add i32 %tid.i.i.i493, -1
  %328 = icmp ult i32 %327, 63
  br i1 %328, label %lookup_desc.i.i.i495, label %skip_dtor.i.i.i494

lookup_desc.i.i.i495:                             ; preds = %do_free.i.i.i491
  %idx.i.i.i496 = zext nneg i32 %tid.i.i.i493 to i64
  %slot.i.i.i497 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i496
  %desc.i.i.i498 = load ptr, ptr %slot.i.i.i497, align 8
  %329 = icmp eq ptr %desc.i.i.i498, null
  br i1 %329, label %skip_dtor.i.i.i494, label %read_dtor.i.i.i499

read_dtor.i.i.i499:                               ; preds = %lookup_desc.i.i.i495
  %dtorp.i.i.i500 = getelementptr inbounds nuw i8, ptr %desc.i.i.i498, i64 16
  %dtor.i.i.i501 = load ptr, ptr %dtorp.i.i.i500, align 8
  %330 = icmp eq ptr %dtor.i.i.i501, null
  br i1 %330, label %skip_dtor.i.i.i494, label %call_dtor.i.i.i502

call_dtor.i.i.i502:                               ; preds = %read_dtor.i.i.i499
  tail call void %dtor.i.i.i501(ptr nonnull %314) #31
  br label %skip_dtor.i.i.i494

skip_dtor.i.i.i494:                               ; preds = %call_dtor.i.i.i502, %read_dtor.i.i.i499, %lookup_desc.i.i.i495, %do_free.i.i.i491
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i488)
  br label %buchar_variant_typename.exit504

buchar_variant_typename.exit504:                  ; preds = %do_release.i.i.i487, %skip_dtor.i.i.i494
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 16, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %331 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #31
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.11.transitions)
  %putchar.i505 = tail call i32 @putchar(i32 32)
  %332 = getelementptr inbounds nuw i8, ptr %331, i64 16
  %333 = load ptr, ptr %332, align 8, !tbaa !44
  %334 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %333) #31
  %putchar.i506 = tail call i32 @putchar(i32 10)
  %hdr.i508 = getelementptr i8, ptr %331, i64 -16
  %rc.i509 = load i64, ptr %hdr.i508, align 8
  %rc1.i510 = add i64 %rc.i509, -1
  store i64 %rc1.i510, ptr %hdr.i508, align 8
  %335 = icmp eq i64 %rc1.i510, 0
  br i1 %335, label %do_free.i511, label %bucle_arc_release.exit523

do_free.i511:                                     ; preds = %buchar_variant_typename.exit504
  %tidp.i512 = getelementptr i8, ptr %331, i64 -8
  %tid.i513 = load i32, ptr %tidp.i512, align 4
  %336 = add i32 %tid.i513, -1
  %337 = icmp ult i32 %336, 63
  br i1 %337, label %lookup_desc.i515, label %skip_dtor.i514

lookup_desc.i515:                                 ; preds = %do_free.i511
  %idx.i516 = zext nneg i32 %tid.i513 to i64
  %slot.i517 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i516
  %desc.i518 = load ptr, ptr %slot.i517, align 8
  %338 = icmp eq ptr %desc.i518, null
  br i1 %338, label %skip_dtor.i514, label %read_dtor.i519

read_dtor.i519:                                   ; preds = %lookup_desc.i515
  %dtorp.i520 = getelementptr inbounds nuw i8, ptr %desc.i518, i64 16
  %dtor.i521 = load ptr, ptr %dtorp.i520, align 8
  %339 = icmp eq ptr %dtor.i521, null
  br i1 %339, label %skip_dtor.i514, label %call_dtor.i522

call_dtor.i522:                                   ; preds = %read_dtor.i519
  tail call void %dtor.i521(ptr nonnull %331)
  br label %skip_dtor.i514

skip_dtor.i514:                                   ; preds = %call_dtor.i522, %read_dtor.i519, %lookup_desc.i515, %do_free.i511
  tail call void @bucle_pool_free(ptr %hdr.i508)
  br label %bucle_arc_release.exit523

bucle_arc_release.exit523:                        ; preds = %buchar_variant_typename.exit504, %skip_dtor.i514
  %.sroa.0.0.copyload.i = load i64, ptr @__bucle.src.12.string_value, align 16
  %.sroa.4.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  %.sroa.6.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  %340 = icmp eq i64 %.sroa.0.0.copyload.i, 3
  br i1 %340, label %341, label %__bucle.src.4.echo.exit

341:                                              ; preds = %bucle_arc_release.exit523
  %342 = icmp eq i64 %.sroa.4.0.copyload.i, 0
  br i1 %342, label %__bucle.src.4.echo.exit.thread, label %do_release.i.i.i.i

do_release.i.i.i.i:                               ; preds = %341
  %343 = inttoptr i64 %.sroa.4.0.copyload.i to ptr
  %hdr.i.i2.i.i = getelementptr i8, ptr %343, i64 -16
  %rc.i.i3.i.i = load i64, ptr %hdr.i.i2.i.i, align 4
  %344 = add i64 %rc.i.i3.i.i, 1
  store i64 %344, ptr %hdr.i.i2.i.i, align 4
  %345 = icmp eq i64 %344, 0
  br i1 %345, label %do_free.i.i.i.i, label %__bucle.src.4.echo.exit.thread

do_free.i.i.i.i:                                  ; preds = %do_release.i.i.i.i
  %tidp.i.i.i.i = getelementptr i8, ptr %343, i64 -8
  %tid.i.i.i.i = load i32, ptr %tidp.i.i.i.i, align 4
  %346 = add i32 %tid.i.i.i.i, -1
  %347 = icmp ult i32 %346, 63
  br i1 %347, label %lookup_desc.i.i.i.i, label %skip_dtor.i.i.i.i

lookup_desc.i.i.i.i:                              ; preds = %do_free.i.i.i.i
  %idx.i.i.i.i = zext nneg i32 %tid.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  %desc.i.i.i.i = load ptr, ptr %slot.i.i.i.i, align 8
  %348 = icmp eq ptr %desc.i.i.i.i, null
  br i1 %348, label %skip_dtor.i.i.i.i, label %read_dtor.i.i.i.i

read_dtor.i.i.i.i:                                ; preds = %lookup_desc.i.i.i.i
  %dtorp.i.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i, i64 16
  %dtor.i.i.i.i = load ptr, ptr %dtorp.i.i.i.i, align 8
  %349 = icmp eq ptr %dtor.i.i.i.i, null
  br i1 %349, label %skip_dtor.i.i.i.i, label %call_dtor.i.i.i.i

call_dtor.i.i.i.i:                                ; preds = %read_dtor.i.i.i.i
  tail call void %dtor.i.i.i.i(ptr nonnull %343) #31
  br label %skip_dtor.i.i.i.i

skip_dtor.i.i.i.i:                                ; preds = %call_dtor.i.i.i.i, %read_dtor.i.i.i.i, %lookup_desc.i.i.i.i, %do_free.i.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i2.i.i)
  br label %__bucle.src.4.echo.exit.thread

__bucle.src.4.echo.exit.thread:                   ; preds = %341, %skip_dtor.i.i.i.i, %do_release.i.i.i.i
  store i64 3, ptr @__bucle.src.8.returned, align 16
  store i64 %.sroa.4.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  store i64 %.sroa.6.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 16), align 16
  br label %351

__bucle.src.4.echo.exit:                          ; preds = %bucle_arc_release.exit523
  store i64 %.sroa.0.0.copyload.i, ptr @__bucle.src.8.returned, align 16
  store i64 %.sroa.4.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  store i64 %.sroa.6.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 16), align 16
  %350 = icmp ult i64 %.sroa.0.0.copyload.i, 4
  br i1 %350, label %351, label %buchar_variant_typename.exit524

351:                                              ; preds = %__bucle.src.4.echo.exit.thread, %__bucle.src.4.echo.exit
  %352 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %.sroa.0.0.copyload.i
  %353 = load ptr, ptr %352, align 8
  br label %buchar_variant_typename.exit524

buchar_variant_typename.exit524:                  ; preds = %__bucle.src.4.echo.exit, %351
  %354 = phi ptr [ %353, %351 ], [ @.str.7.78, %__bucle.src.4.echo.exit ]
  %355 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %354)
  %356 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull %354, i64 noundef %355) #31
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.8.returned)
  %putchar.i525 = tail call i32 @putchar(i32 32)
  %357 = getelementptr inbounds nuw i8, ptr %356, i64 16
  %358 = load ptr, ptr %357, align 8, !tbaa !44
  %359 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %358) #31
  %putchar.i526 = tail call i32 @putchar(i32 10)
  %hdr.i528 = getelementptr i8, ptr %356, i64 -16
  %rc.i529 = load i64, ptr %hdr.i528, align 8
  %rc1.i530 = add i64 %rc.i529, -1
  store i64 %rc1.i530, ptr %hdr.i528, align 8
  %360 = icmp eq i64 %rc1.i530, 0
  br i1 %360, label %do_free.i531, label %bucle_arc_release.exit543

do_free.i531:                                     ; preds = %buchar_variant_typename.exit524
  %tidp.i532 = getelementptr i8, ptr %356, i64 -8
  %tid.i533 = load i32, ptr %tidp.i532, align 4
  %361 = add i32 %tid.i533, -1
  %362 = icmp ult i32 %361, 63
  br i1 %362, label %lookup_desc.i535, label %skip_dtor.i534

lookup_desc.i535:                                 ; preds = %do_free.i531
  %idx.i536 = zext nneg i32 %tid.i533 to i64
  %slot.i537 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i536
  %desc.i538 = load ptr, ptr %slot.i537, align 8
  %363 = icmp eq ptr %desc.i538, null
  br i1 %363, label %skip_dtor.i534, label %read_dtor.i539

read_dtor.i539:                                   ; preds = %lookup_desc.i535
  %dtorp.i540 = getelementptr inbounds nuw i8, ptr %desc.i538, i64 16
  %dtor.i541 = load ptr, ptr %dtorp.i540, align 8
  %364 = icmp eq ptr %dtor.i541, null
  br i1 %364, label %skip_dtor.i534, label %call_dtor.i542

call_dtor.i542:                                   ; preds = %read_dtor.i539
  tail call void %dtor.i541(ptr nonnull %356)
  br label %skip_dtor.i534

skip_dtor.i534:                                   ; preds = %call_dtor.i542, %read_dtor.i539, %lookup_desc.i535, %do_free.i531
  tail call void @bucle_pool_free(ptr %hdr.i528)
  br label %bucle_arc_release.exit543

bucle_arc_release.exit543:                        ; preds = %buchar_variant_typename.exit524, %skip_dtor.i534
  %365 = load i64, ptr @__bucle.src.8.returned, align 16
  %366 = icmp eq i64 %365, 0
  br i1 %366, label %variant.match.body.22, label %variant.match.otherwise.20

__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split: ; preds = %do_free.i974, %lookup_desc.i978, %read_dtor.i982, %call_dtor.i985, %do_free.i955, %lookup_desc.i959, %read_dtor.i963, %call_dtor.i966
  %hdr.i971.sink = phi ptr [ %hdr.i952, %do_free.i955 ], [ %hdr.i952, %call_dtor.i966 ], [ %hdr.i952, %read_dtor.i963 ], [ %hdr.i952, %lookup_desc.i959 ], [ %hdr.i971, %call_dtor.i985 ], [ %hdr.i971, %read_dtor.i982 ], [ %hdr.i971, %lookup_desc.i978 ], [ %hdr.i971, %do_free.i974 ]
  tail call void @bucle_pool_free(ptr %hdr.i971.sink)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565

__arc_elem_witness_tagged_union_int_float_complex_string.exit565: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, %variant.match.body.22, %variant.match.otherwise.20
  %367 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.456, i64 6)
  store i64 3, ptr @__bucle.src.12.record_value, align 16
  store ptr %367, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.12.record_value)
  %putchar.i544 = tail call i32 @putchar(i32 10)
  %368 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.486, i64 5)
  %369 = ptrtoint ptr %368 to i64
  store i64 3, ptr @__bucle.src.11.tuple_value, align 16
  store i64 %369, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 16), align 16
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 24), align 8
  store i64 0, ptr @__bucle.src.12.tuple_number, align 8
  store i64 3, ptr @__bucle.src.13.tuple_payload, align 16
  store i64 %369, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 16), align 16
  %hdr.i.i.i563 = getelementptr i8, ptr %368, i64 -16
  %rc.i.i.i564 = load i64, ptr %hdr.i.i.i563, align 4
  %370 = add i64 %rc.i.i.i564, 1
  store i64 %370, ptr %hdr.i.i.i563, align 4
  store i64 9, ptr @__bucle.src.12.tuple_number, align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.tuple_payload)
  %putchar.i566 = tail call i32 @putchar(i32 32)
  %371 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef 9) #31
  %putchar.i567 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) @__bucle.src.6.values, i8 0, i64 96, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), i8 0, i64 16, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8
  %372 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.581, i64 5)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), i8 0, i64 16, i1 false)
  store i64 3, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8
  store ptr %372, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.6.values)
  %putchar.i568 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24))
  %putchar.i569 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48))
  %putchar.i570 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72))
  %putchar.i571 = tail call i32 @putchar(i32 10)
  %373 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.101, i64 4)
  %374 = tail call ptr @buchar_list_new(i64 24)
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 32
  store ptr @__arc_elem_witness_tagged_union_int_float_complex_string, ptr %375, align 8, !tbaa !60
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  %.8..8..8..sroa_idx1166 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 1, ptr %.8..8..8..sroa_idx1166, align 8
  %376 = getelementptr inbounds nuw i8, ptr %374, i64 8
  %377 = load i64, ptr %376, align 8, !tbaa !63
  %378 = add i64 %377, 1
  %379 = getelementptr inbounds nuw i8, ptr %374, i64 16
  %380 = load i64, ptr %379, align 8, !tbaa !64
  %381 = icmp slt i64 %380, %378
  br i1 %381, label %382, label %383

382:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit565
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %378) #32
  br label %383

383:                                              ; preds = %382, %__arc_elem_witness_tagged_union_int_float_complex_string.exit565
  %384 = load ptr, ptr %374, align 8, !tbaa !65
  %385 = getelementptr inbounds nuw i8, ptr %374, i64 24
  %386 = load i64, ptr %385, align 8, !tbaa !66
  %387 = mul i64 %386, %377
  %388 = getelementptr inbounds i8, ptr %384, i64 %387
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %388, ptr nonnull readonly align 8 %0, i64 %386, i1 false)
  %389 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i = icmp eq ptr %389, null
  br i1 %.not.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit588, label %do.i.i

do.i.i:                                           ; preds = %383
  tail call void %389(i64 0, ptr %388) #31
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit588

__arc_elem_witness_tagged_union_int_float_complex_string.exit588: ; preds = %do.i.i, %383
  store i64 %378, ptr %376, align 8, !tbaa !63
  %.16..sroa_idx1165 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 0, ptr %.16..sroa_idx1165, align 8
  store i64 1, ptr %1, align 8
  %.8..8..8..sroa_idx1164 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 2.500000e+00, ptr %.8..8..8..sroa_idx1164, align 8
  %390 = add i64 %377, 2
  %391 = load i64, ptr %379, align 8, !tbaa !64
  %392 = icmp slt i64 %391, %390
  br i1 %392, label %393, label %394

393:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit588
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %390) #32
  br label %394

394:                                              ; preds = %393, %__arc_elem_witness_tagged_union_int_float_complex_string.exit588
  %395 = load ptr, ptr %374, align 8, !tbaa !65
  %396 = load i64, ptr %385, align 8, !tbaa !66
  %397 = mul i64 %396, %378
  %398 = getelementptr inbounds i8, ptr %395, i64 %397
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %398, ptr nonnull readonly align 8 %1, i64 %396, i1 false)
  %399 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i589 = icmp eq ptr %399, null
  br i1 %.not.i.i589, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit608, label %do.i.i590

do.i.i590:                                        ; preds = %394
  tail call void %399(i64 0, ptr %398) #31
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit608

__arc_elem_witness_tagged_union_int_float_complex_string.exit608: ; preds = %do.i.i590, %394
  store i64 %390, ptr %376, align 8, !tbaa !63
  store i64 2, ptr %2, align 8
  %.8..8..8..sroa_idx1163 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr %.8..8..8..sroa_idx1163, align 8
  %400 = add i64 %377, 3
  %401 = load i64, ptr %379, align 8, !tbaa !64
  %402 = icmp slt i64 %401, %400
  br i1 %402, label %403, label %404

403:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit608
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %400) #32
  br label %404

404:                                              ; preds = %403, %__arc_elem_witness_tagged_union_int_float_complex_string.exit608
  %405 = load ptr, ptr %374, align 8, !tbaa !65
  %406 = load i64, ptr %385, align 8, !tbaa !66
  %407 = mul i64 %406, %390
  %408 = getelementptr inbounds i8, ptr %405, i64 %407
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %408, ptr nonnull readonly align 8 %2, i64 %406, i1 false)
  %409 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i609 = icmp eq ptr %409, null
  br i1 %.not.i.i609, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit628, label %do.i.i610

do.i.i610:                                        ; preds = %404
  tail call void %409(i64 0, ptr %408) #31
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit628

__arc_elem_witness_tagged_union_int_float_complex_string.exit628: ; preds = %do.i.i610, %404
  store i64 %400, ptr %376, align 8, !tbaa !63
  %.16..sroa_idx1162 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %.16..sroa_idx1162, align 8
  store i64 3, ptr %3, align 8
  %.8..8..8..sroa_idx1161 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %373, ptr %.8..8..8..sroa_idx1161, align 8
  %410 = add i64 %377, 4
  %411 = load i64, ptr %379, align 8, !tbaa !64
  %412 = icmp slt i64 %411, %410
  br i1 %412, label %413, label %414

413:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit628
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %410) #32
  br label %414

414:                                              ; preds = %413, %__arc_elem_witness_tagged_union_int_float_complex_string.exit628
  %415 = load ptr, ptr %374, align 8, !tbaa !65
  %416 = load i64, ptr %385, align 8, !tbaa !66
  %417 = mul i64 %416, %400
  %418 = getelementptr inbounds i8, ptr %415, i64 %417
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %418, ptr nonnull readonly align 8 %3, i64 %416, i1 false)
  %419 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i629 = icmp eq ptr %419, null
  br i1 %.not.i.i629, label %do_release.i.i.i632, label %do.i.i630

do.i.i630:                                        ; preds = %414
  tail call void %419(i64 0, ptr %418) #31
  br label %do_release.i.i.i632

do_release.i.i.i632:                              ; preds = %414, %do.i.i630
  store i64 %410, ptr %376, align 8, !tbaa !63
  %hdr.i.i4.i633 = getelementptr i8, ptr %373, i64 -16
  %rc.i.i5.i634 = load i64, ptr %hdr.i.i4.i633, align 4
  %rc1.i.i.i635 = add i64 %rc.i.i5.i634, -1
  store i64 %rc1.i.i.i635, ptr %hdr.i.i4.i633, align 4
  %420 = icmp eq i64 %rc1.i.i.i635, 0
  br i1 %420, label %do_free.i.i.i636, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit648

do_free.i.i.i636:                                 ; preds = %do_release.i.i.i632
  %tidp.i.i.i637 = getelementptr i8, ptr %373, i64 -8
  %tid.i.i.i638 = load i32, ptr %tidp.i.i.i637, align 4
  %421 = add i32 %tid.i.i.i638, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i.i.i640, label %skip_dtor.i.i.i639

lookup_desc.i.i.i640:                             ; preds = %do_free.i.i.i636
  %idx.i.i.i641 = zext nneg i32 %tid.i.i.i638 to i64
  %slot.i.i.i642 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i641
  %desc.i.i.i643 = load ptr, ptr %slot.i.i.i642, align 8
  %423 = icmp eq ptr %desc.i.i.i643, null
  br i1 %423, label %skip_dtor.i.i.i639, label %read_dtor.i.i.i644

read_dtor.i.i.i644:                               ; preds = %lookup_desc.i.i.i640
  %dtorp.i.i.i645 = getelementptr inbounds nuw i8, ptr %desc.i.i.i643, i64 16
  %dtor.i.i.i646 = load ptr, ptr %dtorp.i.i.i645, align 8
  %424 = icmp eq ptr %dtor.i.i.i646, null
  br i1 %424, label %skip_dtor.i.i.i639, label %call_dtor.i.i.i647

call_dtor.i.i.i647:                               ; preds = %read_dtor.i.i.i644
  tail call void %dtor.i.i.i646(ptr nonnull %373) #31
  br label %skip_dtor.i.i.i639

skip_dtor.i.i.i639:                               ; preds = %call_dtor.i.i.i647, %read_dtor.i.i.i644, %lookup_desc.i.i.i640, %do_free.i.i.i636
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i633)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit648

__arc_elem_witness_tagged_union_int_float_complex_string.exit648: ; preds = %do_release.i.i.i632, %skip_dtor.i.i.i639
  store ptr %374, ptr @__bucle.src.5.items, align 8
  %425 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.101, i64 4)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 16), align 16
  store i64 3, ptr @__bucle.src.6.target, align 16
  store ptr %425, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8
  %426 = load ptr, ptr @__bucle.src.5.items, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i64 24, i1 false)
  %427 = load i64, ptr %4, align 8, !tbaa !49
  %428 = icmp eq i64 %427, 3
  br i1 %428, label %429, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit652

429:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit648
  %430 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %431 = load i64, ptr %430, align 8, !tbaa !51
  %432 = icmp eq i64 %431, 0
  br i1 %432, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669.critedge, label %do_retain.i.i.i649

do_retain.i.i.i649:                               ; preds = %429
  %433 = inttoptr i64 %431 to ptr
  %hdr.i.i.i650 = getelementptr i8, ptr %433, i64 -16
  %rc.i.i.i651 = load i64, ptr %hdr.i.i.i650, align 4
  %434 = add i64 %rc.i.i.i651, 1
  store i64 %434, ptr %hdr.i.i.i650, align 4
  call void @buchar_list_remove_variant(ptr %426, ptr nonnull %4)
  %rc.i.i5.i655 = load i64, ptr %hdr.i.i.i650, align 4
  %rc1.i.i.i656 = add i64 %rc.i.i5.i655, -1
  store i64 %rc1.i.i.i656, ptr %hdr.i.i.i650, align 4
  %435 = icmp eq i64 %rc1.i.i.i656, 0
  br i1 %435, label %do_free.i.i.i657, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

__arc_elem_witness_tagged_union_int_float_complex_string.exit652: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit648
  call void @buchar_list_remove_variant(ptr %426, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

do_free.i.i.i657:                                 ; preds = %do_retain.i.i.i649
  %tidp.i.i.i658 = getelementptr i8, ptr %433, i64 -8
  %tid.i.i.i659 = load i32, ptr %tidp.i.i.i658, align 4
  %436 = add i32 %tid.i.i.i659, -1
  %437 = icmp ult i32 %436, 63
  br i1 %437, label %lookup_desc.i.i.i661, label %skip_dtor.i.i.i660

lookup_desc.i.i.i661:                             ; preds = %do_free.i.i.i657
  %idx.i.i.i662 = zext nneg i32 %tid.i.i.i659 to i64
  %slot.i.i.i663 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i662
  %desc.i.i.i664 = load ptr, ptr %slot.i.i.i663, align 8
  %438 = icmp eq ptr %desc.i.i.i664, null
  br i1 %438, label %skip_dtor.i.i.i660, label %read_dtor.i.i.i665

read_dtor.i.i.i665:                               ; preds = %lookup_desc.i.i.i661
  %dtorp.i.i.i666 = getelementptr inbounds nuw i8, ptr %desc.i.i.i664, i64 16
  %dtor.i.i.i667 = load ptr, ptr %dtorp.i.i.i666, align 8
  %439 = icmp eq ptr %dtor.i.i.i667, null
  br i1 %439, label %skip_dtor.i.i.i660, label %call_dtor.i.i.i668

call_dtor.i.i.i668:                               ; preds = %read_dtor.i.i.i665
  tail call void %dtor.i.i.i667(ptr nonnull %433) #31
  br label %skip_dtor.i.i.i660

skip_dtor.i.i.i660:                               ; preds = %call_dtor.i.i.i668, %read_dtor.i.i.i665, %lookup_desc.i.i.i661, %do_free.i.i.i657
  tail call void @bucle_pool_free(ptr %hdr.i.i.i650)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

__arc_elem_witness_tagged_union_int_float_complex_string.exit669.critedge: ; preds = %429
  call void @buchar_list_remove_variant(ptr %426, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

__arc_elem_witness_tagged_union_int_float_complex_string.exit669: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit669.critedge, %__arc_elem_witness_tagged_union_int_float_complex_string.exit652, %do_retain.i.i.i649, %skip_dtor.i.i.i660
  %440 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.672, i64 4)
  %441 = load ptr, ptr @__bucle.src.5.items, align 8
  %.16..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 0, ptr %.16..sroa_idx, align 8
  store i64 3, ptr %5, align 8
  %.8..8..8..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %440, ptr %.8..8..8..sroa_idx, align 8
  %442 = getelementptr inbounds nuw i8, ptr %441, i64 8
  %443 = load i64, ptr %442, align 8, !tbaa !63
  %444 = add i64 %443, 1
  %445 = getelementptr inbounds nuw i8, ptr %441, i64 16
  %446 = load i64, ptr %445, align 8, !tbaa !64
  %447 = icmp slt i64 %446, %444
  br i1 %447, label %448, label %449

448:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit669
  tail call fastcc void @list_grow(ptr noundef nonnull %441, i64 noundef %444) #32
  br label %449

449:                                              ; preds = %448, %__arc_elem_witness_tagged_union_int_float_complex_string.exit669
  %450 = load ptr, ptr %441, align 8, !tbaa !65
  %451 = getelementptr inbounds nuw i8, ptr %441, i64 24
  %452 = load i64, ptr %451, align 8, !tbaa !66
  %453 = mul i64 %452, %443
  %454 = getelementptr inbounds i8, ptr %450, i64 %453
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %454, ptr nonnull readonly align 8 %5, i64 %452, i1 false)
  %455 = getelementptr inbounds nuw i8, ptr %441, i64 32
  %456 = load ptr, ptr %455, align 8, !tbaa !60
  %.not.i.i670 = icmp eq ptr %456, null
  br i1 %.not.i.i670, label %do_release.i.i.i673, label %do.i.i671

do.i.i671:                                        ; preds = %449
  tail call void %456(i64 0, ptr %454) #31
  br label %do_release.i.i.i673

do_release.i.i.i673:                              ; preds = %449, %do.i.i671
  store i64 %444, ptr %442, align 8, !tbaa !63
  %hdr.i.i4.i674 = getelementptr i8, ptr %440, i64 -16
  %rc.i.i5.i675 = load i64, ptr %hdr.i.i4.i674, align 4
  %rc1.i.i.i676 = add i64 %rc.i.i5.i675, -1
  store i64 %rc1.i.i.i676, ptr %hdr.i.i4.i674, align 4
  %457 = icmp eq i64 %rc1.i.i.i676, 0
  br i1 %457, label %do_free.i.i.i677, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit689

do_free.i.i.i677:                                 ; preds = %do_release.i.i.i673
  %tidp.i.i.i678 = getelementptr i8, ptr %440, i64 -8
  %tid.i.i.i679 = load i32, ptr %tidp.i.i.i678, align 4
  %458 = add i32 %tid.i.i.i679, -1
  %459 = icmp ult i32 %458, 63
  br i1 %459, label %lookup_desc.i.i.i681, label %skip_dtor.i.i.i680

lookup_desc.i.i.i681:                             ; preds = %do_free.i.i.i677
  %idx.i.i.i682 = zext nneg i32 %tid.i.i.i679 to i64
  %slot.i.i.i683 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i682
  %desc.i.i.i684 = load ptr, ptr %slot.i.i.i683, align 8
  %460 = icmp eq ptr %desc.i.i.i684, null
  br i1 %460, label %skip_dtor.i.i.i680, label %read_dtor.i.i.i685

read_dtor.i.i.i685:                               ; preds = %lookup_desc.i.i.i681
  %dtorp.i.i.i686 = getelementptr inbounds nuw i8, ptr %desc.i.i.i684, i64 16
  %dtor.i.i.i687 = load ptr, ptr %dtorp.i.i.i686, align 8
  %461 = icmp eq ptr %dtor.i.i.i687, null
  br i1 %461, label %skip_dtor.i.i.i680, label %call_dtor.i.i.i688

call_dtor.i.i.i688:                               ; preds = %read_dtor.i.i.i685
  tail call void %dtor.i.i.i687(ptr nonnull %440) #31
  br label %skip_dtor.i.i.i680

skip_dtor.i.i.i680:                               ; preds = %call_dtor.i.i.i688, %read_dtor.i.i.i685, %lookup_desc.i.i.i681, %do_free.i.i.i677
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i674)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit689

__arc_elem_witness_tagged_union_int_float_complex_string.exit689: ; preds = %do_release.i.i.i673, %skip_dtor.i.i.i680
  %462 = load ptr, ptr @__bucle.src.5.items, align 8
  %463 = getelementptr inbounds nuw i8, ptr %462, i64 8
  %464 = load i64, ptr %463, align 8, !tbaa !63
  %465 = icmp sgt i64 %464, 0
  br i1 %465, label %buchar_list_addr.exit, label %466

466:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit689
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %464)
  unreachable

buchar_list_addr.exit:                            ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit689
  %467 = load ptr, ptr %462, align 8, !tbaa !65
  %.not1049 = icmp eq i64 %464, 1
  br i1 %.not1049, label %468, label %buchar_list_addr.exit690

468:                                              ; preds = %buchar_list_addr.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_list_addr.exit690:                         ; preds = %buchar_list_addr.exit
  %469 = getelementptr inbounds nuw i8, ptr %462, i64 24
  %470 = load i64, ptr %469, align 8, !tbaa !66
  %471 = getelementptr inbounds i8, ptr %467, i64 %470
  %472 = icmp samesign ugt i64 %464, 2
  br i1 %472, label %buchar_list_addr.exit691, label %473

473:                                              ; preds = %buchar_list_addr.exit690
  tail call fastcc void @buchar_list_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_list_addr.exit691:                         ; preds = %buchar_list_addr.exit690
  %.not1050 = icmp eq i64 %464, 3
  br i1 %.not1050, label %474, label %buchar_list_addr.exit692

474:                                              ; preds = %buchar_list_addr.exit691
  tail call fastcc void @buchar_list_oob(i64 noundef 3, i64 noundef 3)
  unreachable

buchar_list_addr.exit692:                         ; preds = %buchar_list_addr.exit691
  %475 = shl i64 %470, 1
  %476 = getelementptr inbounds i8, ptr %467, i64 %475
  %477 = mul i64 %470, 3
  %478 = getelementptr inbounds i8, ptr %467, i64 %477
  %479 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %464) #31
  %putchar.i693 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %467)
  %putchar.i694 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %471)
  %putchar.i695 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %476)
  %putchar.i696 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %478)
  %putchar.i697 = tail call i32 @putchar(i32 10)
  %480 = load i64, ptr @__bucle.src.13.default_value, align 16, !tbaa !49
  %481 = icmp eq i64 %480, 3
  br i1 %481, label %482, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714

482:                                              ; preds = %buchar_list_addr.exit692
  %483 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.default_value, i64 8), align 8, !tbaa !51
  %484 = inttoptr i64 %483 to ptr
  %485 = icmp eq i64 %483, 0
  br i1 %485, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714, label %do_release.i.i.i698

do_release.i.i.i698:                              ; preds = %482
  %hdr.i.i4.i699 = getelementptr i8, ptr %484, i64 -16
  %rc.i.i5.i700 = load i64, ptr %hdr.i.i4.i699, align 4
  %rc1.i.i.i701 = add i64 %rc.i.i5.i700, -1
  store i64 %rc1.i.i.i701, ptr %hdr.i.i4.i699, align 4
  %486 = icmp eq i64 %rc1.i.i.i701, 0
  br i1 %486, label %do_free.i.i.i702, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714

do_free.i.i.i702:                                 ; preds = %do_release.i.i.i698
  %tidp.i.i.i703 = getelementptr i8, ptr %484, i64 -8
  %tid.i.i.i704 = load i32, ptr %tidp.i.i.i703, align 4
  %487 = add i32 %tid.i.i.i704, -1
  %488 = icmp ult i32 %487, 63
  br i1 %488, label %lookup_desc.i.i.i706, label %skip_dtor.i.i.i705

lookup_desc.i.i.i706:                             ; preds = %do_free.i.i.i702
  %idx.i.i.i707 = zext nneg i32 %tid.i.i.i704 to i64
  %slot.i.i.i708 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i707
  %desc.i.i.i709 = load ptr, ptr %slot.i.i.i708, align 8
  %489 = icmp eq ptr %desc.i.i.i709, null
  br i1 %489, label %skip_dtor.i.i.i705, label %read_dtor.i.i.i710

read_dtor.i.i.i710:                               ; preds = %lookup_desc.i.i.i706
  %dtorp.i.i.i711 = getelementptr inbounds nuw i8, ptr %desc.i.i.i709, i64 16
  %dtor.i.i.i712 = load ptr, ptr %dtorp.i.i.i711, align 8
  %490 = icmp eq ptr %dtor.i.i.i712, null
  br i1 %490, label %skip_dtor.i.i.i705, label %call_dtor.i.i.i713

call_dtor.i.i.i713:                               ; preds = %read_dtor.i.i.i710
  tail call void %dtor.i.i.i712(ptr nonnull %484) #31
  br label %skip_dtor.i.i.i705

skip_dtor.i.i.i705:                               ; preds = %call_dtor.i.i.i713, %read_dtor.i.i.i710, %lookup_desc.i.i.i706, %do_free.i.i.i702
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i699)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714

__arc_elem_witness_tagged_union_int_float_complex_string.exit714: ; preds = %buchar_list_addr.exit692, %482, %do_release.i.i.i698, %skip_dtor.i.i.i705
  %491 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %492 = icmp eq i64 %491, 3
  br i1 %492, label %493, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731

493:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit714
  %494 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %495 = inttoptr i64 %494 to ptr
  %496 = icmp eq i64 %494, 0
  br i1 %496, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731, label %do_release.i.i.i715

do_release.i.i.i715:                              ; preds = %493
  %hdr.i.i4.i716 = getelementptr i8, ptr %495, i64 -16
  %rc.i.i5.i717 = load i64, ptr %hdr.i.i4.i716, align 4
  %rc1.i.i.i718 = add i64 %rc.i.i5.i717, -1
  store i64 %rc1.i.i.i718, ptr %hdr.i.i4.i716, align 4
  %497 = icmp eq i64 %rc1.i.i.i718, 0
  br i1 %497, label %do_free.i.i.i719, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731

do_free.i.i.i719:                                 ; preds = %do_release.i.i.i715
  %tidp.i.i.i720 = getelementptr i8, ptr %495, i64 -8
  %tid.i.i.i721 = load i32, ptr %tidp.i.i.i720, align 4
  %498 = add i32 %tid.i.i.i721, -1
  %499 = icmp ult i32 %498, 63
  br i1 %499, label %lookup_desc.i.i.i723, label %skip_dtor.i.i.i722

lookup_desc.i.i.i723:                             ; preds = %do_free.i.i.i719
  %idx.i.i.i724 = zext nneg i32 %tid.i.i.i721 to i64
  %slot.i.i.i725 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i724
  %desc.i.i.i726 = load ptr, ptr %slot.i.i.i725, align 8
  %500 = icmp eq ptr %desc.i.i.i726, null
  br i1 %500, label %skip_dtor.i.i.i722, label %read_dtor.i.i.i727

read_dtor.i.i.i727:                               ; preds = %lookup_desc.i.i.i723
  %dtorp.i.i.i728 = getelementptr inbounds nuw i8, ptr %desc.i.i.i726, i64 16
  %dtor.i.i.i729 = load ptr, ptr %dtorp.i.i.i728, align 8
  %501 = icmp eq ptr %dtor.i.i.i729, null
  br i1 %501, label %skip_dtor.i.i.i722, label %call_dtor.i.i.i730

call_dtor.i.i.i730:                               ; preds = %read_dtor.i.i.i727
  tail call void %dtor.i.i.i729(ptr nonnull %495) #31
  br label %skip_dtor.i.i.i722

skip_dtor.i.i.i722:                               ; preds = %call_dtor.i.i.i730, %read_dtor.i.i.i727, %lookup_desc.i.i.i723, %do_free.i.i.i719
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i716)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731

__arc_elem_witness_tagged_union_int_float_complex_string.exit731: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit714, %493, %do_release.i.i.i715, %skip_dtor.i.i.i722
  %502 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !49
  %503 = icmp eq i64 %502, 3
  br i1 %503, label %504, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748

504:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit731
  %505 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !51
  %506 = inttoptr i64 %505 to ptr
  %507 = icmp eq i64 %505, 0
  br i1 %507, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748, label %do_release.i.i.i732

do_release.i.i.i732:                              ; preds = %504
  %hdr.i.i4.i733 = getelementptr i8, ptr %506, i64 -16
  %rc.i.i5.i734 = load i64, ptr %hdr.i.i4.i733, align 4
  %rc1.i.i.i735 = add i64 %rc.i.i5.i734, -1
  store i64 %rc1.i.i.i735, ptr %hdr.i.i4.i733, align 4
  %508 = icmp eq i64 %rc1.i.i.i735, 0
  br i1 %508, label %do_free.i.i.i736, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748

do_free.i.i.i736:                                 ; preds = %do_release.i.i.i732
  %tidp.i.i.i737 = getelementptr i8, ptr %506, i64 -8
  %tid.i.i.i738 = load i32, ptr %tidp.i.i.i737, align 4
  %509 = add i32 %tid.i.i.i738, -1
  %510 = icmp ult i32 %509, 63
  br i1 %510, label %lookup_desc.i.i.i740, label %skip_dtor.i.i.i739

lookup_desc.i.i.i740:                             ; preds = %do_free.i.i.i736
  %idx.i.i.i741 = zext nneg i32 %tid.i.i.i738 to i64
  %slot.i.i.i742 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i741
  %desc.i.i.i743 = load ptr, ptr %slot.i.i.i742, align 8
  %511 = icmp eq ptr %desc.i.i.i743, null
  br i1 %511, label %skip_dtor.i.i.i739, label %read_dtor.i.i.i744

read_dtor.i.i.i744:                               ; preds = %lookup_desc.i.i.i740
  %dtorp.i.i.i745 = getelementptr inbounds nuw i8, ptr %desc.i.i.i743, i64 16
  %dtor.i.i.i746 = load ptr, ptr %dtorp.i.i.i745, align 8
  %512 = icmp eq ptr %dtor.i.i.i746, null
  br i1 %512, label %skip_dtor.i.i.i739, label %call_dtor.i.i.i747

call_dtor.i.i.i747:                               ; preds = %read_dtor.i.i.i744
  tail call void %dtor.i.i.i746(ptr nonnull %506) #31
  br label %skip_dtor.i.i.i739

skip_dtor.i.i.i739:                               ; preds = %call_dtor.i.i.i747, %read_dtor.i.i.i744, %lookup_desc.i.i.i740, %do_free.i.i.i736
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i733)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748

__arc_elem_witness_tagged_union_int_float_complex_string.exit748: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit731, %504, %do_release.i.i.i732, %skip_dtor.i.i.i739
  %513 = load i64, ptr @__bucle.src.11.float_value, align 16, !tbaa !49
  %514 = icmp eq i64 %513, 3
  br i1 %514, label %515, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765

515:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit748
  %516 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8, !tbaa !51
  %517 = inttoptr i64 %516 to ptr
  %518 = icmp eq i64 %516, 0
  br i1 %518, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765, label %do_release.i.i.i749

do_release.i.i.i749:                              ; preds = %515
  %hdr.i.i4.i750 = getelementptr i8, ptr %517, i64 -16
  %rc.i.i5.i751 = load i64, ptr %hdr.i.i4.i750, align 4
  %rc1.i.i.i752 = add i64 %rc.i.i5.i751, -1
  store i64 %rc1.i.i.i752, ptr %hdr.i.i4.i750, align 4
  %519 = icmp eq i64 %rc1.i.i.i752, 0
  br i1 %519, label %do_free.i.i.i753, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765

do_free.i.i.i753:                                 ; preds = %do_release.i.i.i749
  %tidp.i.i.i754 = getelementptr i8, ptr %517, i64 -8
  %tid.i.i.i755 = load i32, ptr %tidp.i.i.i754, align 4
  %520 = add i32 %tid.i.i.i755, -1
  %521 = icmp ult i32 %520, 63
  br i1 %521, label %lookup_desc.i.i.i757, label %skip_dtor.i.i.i756

lookup_desc.i.i.i757:                             ; preds = %do_free.i.i.i753
  %idx.i.i.i758 = zext nneg i32 %tid.i.i.i755 to i64
  %slot.i.i.i759 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i758
  %desc.i.i.i760 = load ptr, ptr %slot.i.i.i759, align 8
  %522 = icmp eq ptr %desc.i.i.i760, null
  br i1 %522, label %skip_dtor.i.i.i756, label %read_dtor.i.i.i761

read_dtor.i.i.i761:                               ; preds = %lookup_desc.i.i.i757
  %dtorp.i.i.i762 = getelementptr inbounds nuw i8, ptr %desc.i.i.i760, i64 16
  %dtor.i.i.i763 = load ptr, ptr %dtorp.i.i.i762, align 8
  %523 = icmp eq ptr %dtor.i.i.i763, null
  br i1 %523, label %skip_dtor.i.i.i756, label %call_dtor.i.i.i764

call_dtor.i.i.i764:                               ; preds = %read_dtor.i.i.i761
  tail call void %dtor.i.i.i763(ptr nonnull %517) #31
  br label %skip_dtor.i.i.i756

skip_dtor.i.i.i756:                               ; preds = %call_dtor.i.i.i764, %read_dtor.i.i.i761, %lookup_desc.i.i.i757, %do_free.i.i.i753
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i750)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765

__arc_elem_witness_tagged_union_int_float_complex_string.exit765: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit748, %515, %do_release.i.i.i749, %skip_dtor.i.i.i756
  %524 = load i64, ptr @__bucle.src.13.complex_value, align 16, !tbaa !49
  %525 = icmp eq i64 %524, 3
  br i1 %525, label %526, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782

526:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit765
  %527 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8, !tbaa !51
  %528 = inttoptr i64 %527 to ptr
  %529 = icmp eq i64 %527, 0
  br i1 %529, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782, label %do_release.i.i.i766

do_release.i.i.i766:                              ; preds = %526
  %hdr.i.i4.i767 = getelementptr i8, ptr %528, i64 -16
  %rc.i.i5.i768 = load i64, ptr %hdr.i.i4.i767, align 4
  %rc1.i.i.i769 = add i64 %rc.i.i5.i768, -1
  store i64 %rc1.i.i.i769, ptr %hdr.i.i4.i767, align 4
  %530 = icmp eq i64 %rc1.i.i.i769, 0
  br i1 %530, label %do_free.i.i.i770, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782

do_free.i.i.i770:                                 ; preds = %do_release.i.i.i766
  %tidp.i.i.i771 = getelementptr i8, ptr %528, i64 -8
  %tid.i.i.i772 = load i32, ptr %tidp.i.i.i771, align 4
  %531 = add i32 %tid.i.i.i772, -1
  %532 = icmp ult i32 %531, 63
  br i1 %532, label %lookup_desc.i.i.i774, label %skip_dtor.i.i.i773

lookup_desc.i.i.i774:                             ; preds = %do_free.i.i.i770
  %idx.i.i.i775 = zext nneg i32 %tid.i.i.i772 to i64
  %slot.i.i.i776 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i775
  %desc.i.i.i777 = load ptr, ptr %slot.i.i.i776, align 8
  %533 = icmp eq ptr %desc.i.i.i777, null
  br i1 %533, label %skip_dtor.i.i.i773, label %read_dtor.i.i.i778

read_dtor.i.i.i778:                               ; preds = %lookup_desc.i.i.i774
  %dtorp.i.i.i779 = getelementptr inbounds nuw i8, ptr %desc.i.i.i777, i64 16
  %dtor.i.i.i780 = load ptr, ptr %dtorp.i.i.i779, align 8
  %534 = icmp eq ptr %dtor.i.i.i780, null
  br i1 %534, label %skip_dtor.i.i.i773, label %call_dtor.i.i.i781

call_dtor.i.i.i781:                               ; preds = %read_dtor.i.i.i778
  tail call void %dtor.i.i.i780(ptr nonnull %528) #31
  br label %skip_dtor.i.i.i773

skip_dtor.i.i.i773:                               ; preds = %call_dtor.i.i.i781, %read_dtor.i.i.i778, %lookup_desc.i.i.i774, %do_free.i.i.i770
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i767)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782

__arc_elem_witness_tagged_union_int_float_complex_string.exit782: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit765, %526, %do_release.i.i.i766, %skip_dtor.i.i.i773
  %535 = load i64, ptr @__bucle.src.12.string_value, align 16, !tbaa !49
  %536 = icmp eq i64 %535, 3
  br i1 %536, label %537, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799

537:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit782
  %538 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8, !tbaa !51
  %539 = inttoptr i64 %538 to ptr
  %540 = icmp eq i64 %538, 0
  br i1 %540, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799, label %do_release.i.i.i783

do_release.i.i.i783:                              ; preds = %537
  %hdr.i.i4.i784 = getelementptr i8, ptr %539, i64 -16
  %rc.i.i5.i785 = load i64, ptr %hdr.i.i4.i784, align 4
  %rc1.i.i.i786 = add i64 %rc.i.i5.i785, -1
  store i64 %rc1.i.i.i786, ptr %hdr.i.i4.i784, align 4
  %541 = icmp eq i64 %rc1.i.i.i786, 0
  br i1 %541, label %do_free.i.i.i787, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799

do_free.i.i.i787:                                 ; preds = %do_release.i.i.i783
  %tidp.i.i.i788 = getelementptr i8, ptr %539, i64 -8
  %tid.i.i.i789 = load i32, ptr %tidp.i.i.i788, align 4
  %542 = add i32 %tid.i.i.i789, -1
  %543 = icmp ult i32 %542, 63
  br i1 %543, label %lookup_desc.i.i.i791, label %skip_dtor.i.i.i790

lookup_desc.i.i.i791:                             ; preds = %do_free.i.i.i787
  %idx.i.i.i792 = zext nneg i32 %tid.i.i.i789 to i64
  %slot.i.i.i793 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i792
  %desc.i.i.i794 = load ptr, ptr %slot.i.i.i793, align 8
  %544 = icmp eq ptr %desc.i.i.i794, null
  br i1 %544, label %skip_dtor.i.i.i790, label %read_dtor.i.i.i795

read_dtor.i.i.i795:                               ; preds = %lookup_desc.i.i.i791
  %dtorp.i.i.i796 = getelementptr inbounds nuw i8, ptr %desc.i.i.i794, i64 16
  %dtor.i.i.i797 = load ptr, ptr %dtorp.i.i.i796, align 8
  %545 = icmp eq ptr %dtor.i.i.i797, null
  br i1 %545, label %skip_dtor.i.i.i790, label %call_dtor.i.i.i798

call_dtor.i.i.i798:                               ; preds = %read_dtor.i.i.i795
  tail call void %dtor.i.i.i797(ptr nonnull %539) #31
  br label %skip_dtor.i.i.i790

skip_dtor.i.i.i790:                               ; preds = %call_dtor.i.i.i798, %read_dtor.i.i.i795, %lookup_desc.i.i.i791, %do_free.i.i.i787
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i784)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799

__arc_elem_witness_tagged_union_int_float_complex_string.exit799: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit782, %537, %do_release.i.i.i783, %skip_dtor.i.i.i790
  %546 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %547 = icmp eq i64 %546, 3
  br i1 %547, label %548, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816

548:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit799
  %549 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %550 = inttoptr i64 %549 to ptr
  %551 = icmp eq i64 %549, 0
  br i1 %551, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816, label %do_release.i.i.i800

do_release.i.i.i800:                              ; preds = %548
  %hdr.i.i4.i801 = getelementptr i8, ptr %550, i64 -16
  %rc.i.i5.i802 = load i64, ptr %hdr.i.i4.i801, align 4
  %rc1.i.i.i803 = add i64 %rc.i.i5.i802, -1
  store i64 %rc1.i.i.i803, ptr %hdr.i.i4.i801, align 4
  %552 = icmp eq i64 %rc1.i.i.i803, 0
  br i1 %552, label %do_free.i.i.i804, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816

do_free.i.i.i804:                                 ; preds = %do_release.i.i.i800
  %tidp.i.i.i805 = getelementptr i8, ptr %550, i64 -8
  %tid.i.i.i806 = load i32, ptr %tidp.i.i.i805, align 4
  %553 = add i32 %tid.i.i.i806, -1
  %554 = icmp ult i32 %553, 63
  br i1 %554, label %lookup_desc.i.i.i808, label %skip_dtor.i.i.i807

lookup_desc.i.i.i808:                             ; preds = %do_free.i.i.i804
  %idx.i.i.i809 = zext nneg i32 %tid.i.i.i806 to i64
  %slot.i.i.i810 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i809
  %desc.i.i.i811 = load ptr, ptr %slot.i.i.i810, align 8
  %555 = icmp eq ptr %desc.i.i.i811, null
  br i1 %555, label %skip_dtor.i.i.i807, label %read_dtor.i.i.i812

read_dtor.i.i.i812:                               ; preds = %lookup_desc.i.i.i808
  %dtorp.i.i.i813 = getelementptr inbounds nuw i8, ptr %desc.i.i.i811, i64 16
  %dtor.i.i.i814 = load ptr, ptr %dtorp.i.i.i813, align 8
  %556 = icmp eq ptr %dtor.i.i.i814, null
  br i1 %556, label %skip_dtor.i.i.i807, label %call_dtor.i.i.i815

call_dtor.i.i.i815:                               ; preds = %read_dtor.i.i.i812
  tail call void %dtor.i.i.i814(ptr nonnull %550) #31
  br label %skip_dtor.i.i.i807

skip_dtor.i.i.i807:                               ; preds = %call_dtor.i.i.i815, %read_dtor.i.i.i812, %lookup_desc.i.i.i808, %do_free.i.i.i804
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i801)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816

__arc_elem_witness_tagged_union_int_float_complex_string.exit816: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit799, %548, %do_release.i.i.i800, %skip_dtor.i.i.i807
  %557 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %558 = icmp eq i64 %557, 3
  br i1 %558, label %559, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833

559:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit816
  %560 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %561 = inttoptr i64 %560 to ptr
  %562 = icmp eq i64 %560, 0
  br i1 %562, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833, label %do_release.i.i.i817

do_release.i.i.i817:                              ; preds = %559
  %hdr.i.i4.i818 = getelementptr i8, ptr %561, i64 -16
  %rc.i.i5.i819 = load i64, ptr %hdr.i.i4.i818, align 4
  %rc1.i.i.i820 = add i64 %rc.i.i5.i819, -1
  store i64 %rc1.i.i.i820, ptr %hdr.i.i4.i818, align 4
  %563 = icmp eq i64 %rc1.i.i.i820, 0
  br i1 %563, label %do_free.i.i.i821, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833

do_free.i.i.i821:                                 ; preds = %do_release.i.i.i817
  %tidp.i.i.i822 = getelementptr i8, ptr %561, i64 -8
  %tid.i.i.i823 = load i32, ptr %tidp.i.i.i822, align 4
  %564 = add i32 %tid.i.i.i823, -1
  %565 = icmp ult i32 %564, 63
  br i1 %565, label %lookup_desc.i.i.i825, label %skip_dtor.i.i.i824

lookup_desc.i.i.i825:                             ; preds = %do_free.i.i.i821
  %idx.i.i.i826 = zext nneg i32 %tid.i.i.i823 to i64
  %slot.i.i.i827 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i826
  %desc.i.i.i828 = load ptr, ptr %slot.i.i.i827, align 8
  %566 = icmp eq ptr %desc.i.i.i828, null
  br i1 %566, label %skip_dtor.i.i.i824, label %read_dtor.i.i.i829

read_dtor.i.i.i829:                               ; preds = %lookup_desc.i.i.i825
  %dtorp.i.i.i830 = getelementptr inbounds nuw i8, ptr %desc.i.i.i828, i64 16
  %dtor.i.i.i831 = load ptr, ptr %dtorp.i.i.i830, align 8
  %567 = icmp eq ptr %dtor.i.i.i831, null
  br i1 %567, label %skip_dtor.i.i.i824, label %call_dtor.i.i.i832

call_dtor.i.i.i832:                               ; preds = %read_dtor.i.i.i829
  tail call void %dtor.i.i.i831(ptr nonnull %561) #31
  br label %skip_dtor.i.i.i824

skip_dtor.i.i.i824:                               ; preds = %call_dtor.i.i.i832, %read_dtor.i.i.i829, %lookup_desc.i.i.i825, %do_free.i.i.i821
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i818)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833

__arc_elem_witness_tagged_union_int_float_complex_string.exit833: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit816, %559, %do_release.i.i.i817, %skip_dtor.i.i.i824
  %568 = load i64, ptr @__bucle.src.8.returned, align 16, !tbaa !49
  %569 = icmp eq i64 %568, 3
  br i1 %569, label %570, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850

570:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit833
  %571 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8, !tbaa !51
  %572 = inttoptr i64 %571 to ptr
  %573 = icmp eq i64 %571, 0
  br i1 %573, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850, label %do_release.i.i.i834

do_release.i.i.i834:                              ; preds = %570
  %hdr.i.i4.i835 = getelementptr i8, ptr %572, i64 -16
  %rc.i.i5.i836 = load i64, ptr %hdr.i.i4.i835, align 4
  %rc1.i.i.i837 = add i64 %rc.i.i5.i836, -1
  store i64 %rc1.i.i.i837, ptr %hdr.i.i4.i835, align 4
  %574 = icmp eq i64 %rc1.i.i.i837, 0
  br i1 %574, label %do_free.i.i.i838, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850

do_free.i.i.i838:                                 ; preds = %do_release.i.i.i834
  %tidp.i.i.i839 = getelementptr i8, ptr %572, i64 -8
  %tid.i.i.i840 = load i32, ptr %tidp.i.i.i839, align 4
  %575 = add i32 %tid.i.i.i840, -1
  %576 = icmp ult i32 %575, 63
  br i1 %576, label %lookup_desc.i.i.i842, label %skip_dtor.i.i.i841

lookup_desc.i.i.i842:                             ; preds = %do_free.i.i.i838
  %idx.i.i.i843 = zext nneg i32 %tid.i.i.i840 to i64
  %slot.i.i.i844 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i843
  %desc.i.i.i845 = load ptr, ptr %slot.i.i.i844, align 8
  %577 = icmp eq ptr %desc.i.i.i845, null
  br i1 %577, label %skip_dtor.i.i.i841, label %read_dtor.i.i.i846

read_dtor.i.i.i846:                               ; preds = %lookup_desc.i.i.i842
  %dtorp.i.i.i847 = getelementptr inbounds nuw i8, ptr %desc.i.i.i845, i64 16
  %dtor.i.i.i848 = load ptr, ptr %dtorp.i.i.i847, align 8
  %578 = icmp eq ptr %dtor.i.i.i848, null
  br i1 %578, label %skip_dtor.i.i.i841, label %call_dtor.i.i.i849

call_dtor.i.i.i849:                               ; preds = %read_dtor.i.i.i846
  tail call void %dtor.i.i.i848(ptr nonnull %572) #31
  br label %skip_dtor.i.i.i841

skip_dtor.i.i.i841:                               ; preds = %call_dtor.i.i.i849, %read_dtor.i.i.i846, %lookup_desc.i.i.i842, %do_free.i.i.i838
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i835)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850

__arc_elem_witness_tagged_union_int_float_complex_string.exit850: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit833, %570, %do_release.i.i.i834, %skip_dtor.i.i.i841
  %579 = load i64, ptr @__bucle.src.12.record_value, align 16, !tbaa !49
  %580 = icmp eq i64 %579, 3
  br i1 %580, label %581, label %__arc_elem_witness_holder.exit

581:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit850
  %582 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8, !tbaa !51
  %583 = inttoptr i64 %582 to ptr
  %584 = icmp eq i64 %582, 0
  br i1 %584, label %__arc_elem_witness_holder.exit, label %do_release.i.i.i851

do_release.i.i.i851:                              ; preds = %581
  %hdr.i.i.i852 = getelementptr i8, ptr %583, i64 -16
  %rc.i.i.i853 = load i64, ptr %hdr.i.i.i852, align 4
  %rc1.i.i.i854 = add i64 %rc.i.i.i853, -1
  store i64 %rc1.i.i.i854, ptr %hdr.i.i.i852, align 4
  %585 = icmp eq i64 %rc1.i.i.i854, 0
  br i1 %585, label %do_free.i.i.i855, label %__arc_elem_witness_holder.exit

do_free.i.i.i855:                                 ; preds = %do_release.i.i.i851
  %tidp.i.i.i856 = getelementptr i8, ptr %583, i64 -8
  %tid.i.i.i857 = load i32, ptr %tidp.i.i.i856, align 4
  %586 = add i32 %tid.i.i.i857, -1
  %587 = icmp ult i32 %586, 63
  br i1 %587, label %lookup_desc.i.i.i859, label %skip_dtor.i.i.i858

lookup_desc.i.i.i859:                             ; preds = %do_free.i.i.i855
  %idx.i.i.i860 = zext nneg i32 %tid.i.i.i857 to i64
  %slot.i.i.i861 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i860
  %desc.i.i.i862 = load ptr, ptr %slot.i.i.i861, align 8
  %588 = icmp eq ptr %desc.i.i.i862, null
  br i1 %588, label %skip_dtor.i.i.i858, label %read_dtor.i.i.i863

read_dtor.i.i.i863:                               ; preds = %lookup_desc.i.i.i859
  %dtorp.i.i.i864 = getelementptr inbounds nuw i8, ptr %desc.i.i.i862, i64 16
  %dtor.i.i.i865 = load ptr, ptr %dtorp.i.i.i864, align 8
  %589 = icmp eq ptr %dtor.i.i.i865, null
  br i1 %589, label %skip_dtor.i.i.i858, label %call_dtor.i.i.i866

call_dtor.i.i.i866:                               ; preds = %read_dtor.i.i.i863
  tail call void %dtor.i.i.i865(ptr nonnull %583) #31
  br label %skip_dtor.i.i.i858

skip_dtor.i.i.i858:                               ; preds = %call_dtor.i.i.i866, %read_dtor.i.i.i863, %lookup_desc.i.i.i859, %do_free.i.i.i855
  tail call void @bucle_pool_free(ptr %hdr.i.i.i852)
  br label %__arc_elem_witness_holder.exit

__arc_elem_witness_holder.exit:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit850, %581, %do_release.i.i.i851, %skip_dtor.i.i.i858
  %590 = load i64, ptr @__bucle.src.11.tuple_value, align 16, !tbaa !49
  %591 = icmp eq i64 %590, 3
  br i1 %591, label %592, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

592:                                              ; preds = %__arc_elem_witness_holder.exit
  %593 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8, !tbaa !51
  %594 = inttoptr i64 %593 to ptr
  %595 = icmp eq i64 %593, 0
  br i1 %595, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, label %do_release.i.i.i867

do_release.i.i.i867:                              ; preds = %592
  %hdr.i.i.i868 = getelementptr i8, ptr %594, i64 -16
  %rc.i.i.i869 = load i64, ptr %hdr.i.i.i868, align 4
  %rc1.i.i.i870 = add i64 %rc.i.i.i869, -1
  store i64 %rc1.i.i.i870, ptr %hdr.i.i.i868, align 4
  %596 = icmp eq i64 %rc1.i.i.i870, 0
  br i1 %596, label %do_free.i.i.i871, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

do_free.i.i.i871:                                 ; preds = %do_release.i.i.i867
  %tidp.i.i.i872 = getelementptr i8, ptr %594, i64 -8
  %tid.i.i.i873 = load i32, ptr %tidp.i.i.i872, align 4
  %597 = add i32 %tid.i.i.i873, -1
  %598 = icmp ult i32 %597, 63
  br i1 %598, label %lookup_desc.i.i.i875, label %skip_dtor.i.i.i874

lookup_desc.i.i.i875:                             ; preds = %do_free.i.i.i871
  %idx.i.i.i876 = zext nneg i32 %tid.i.i.i873 to i64
  %slot.i.i.i877 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i876
  %desc.i.i.i878 = load ptr, ptr %slot.i.i.i877, align 8
  %599 = icmp eq ptr %desc.i.i.i878, null
  br i1 %599, label %skip_dtor.i.i.i874, label %read_dtor.i.i.i879

read_dtor.i.i.i879:                               ; preds = %lookup_desc.i.i.i875
  %dtorp.i.i.i880 = getelementptr inbounds nuw i8, ptr %desc.i.i.i878, i64 16
  %dtor.i.i.i881 = load ptr, ptr %dtorp.i.i.i880, align 8
  %600 = icmp eq ptr %dtor.i.i.i881, null
  br i1 %600, label %skip_dtor.i.i.i874, label %call_dtor.i.i.i882

call_dtor.i.i.i882:                               ; preds = %read_dtor.i.i.i879
  tail call void %dtor.i.i.i881(ptr nonnull %594) #31
  br label %skip_dtor.i.i.i874

skip_dtor.i.i.i874:                               ; preds = %call_dtor.i.i.i882, %read_dtor.i.i.i879, %lookup_desc.i.i.i875, %do_free.i.i.i871
  tail call void @bucle_pool_free(ptr %hdr.i.i.i868)
  br label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit: ; preds = %__arc_elem_witness_holder.exit, %592, %do_release.i.i.i867, %skip_dtor.i.i.i874
  %601 = load i64, ptr @__bucle.src.13.tuple_payload, align 16, !tbaa !49
  %602 = icmp eq i64 %601, 3
  br i1 %602, label %603, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899

603:                                              ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit
  %604 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8, !tbaa !51
  %605 = inttoptr i64 %604 to ptr
  %606 = icmp eq i64 %604, 0
  br i1 %606, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899, label %do_release.i.i.i883

do_release.i.i.i883:                              ; preds = %603
  %hdr.i.i4.i884 = getelementptr i8, ptr %605, i64 -16
  %rc.i.i5.i885 = load i64, ptr %hdr.i.i4.i884, align 4
  %rc1.i.i.i886 = add i64 %rc.i.i5.i885, -1
  store i64 %rc1.i.i.i886, ptr %hdr.i.i4.i884, align 4
  %607 = icmp eq i64 %rc1.i.i.i886, 0
  br i1 %607, label %do_free.i.i.i887, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899

do_free.i.i.i887:                                 ; preds = %do_release.i.i.i883
  %tidp.i.i.i888 = getelementptr i8, ptr %605, i64 -8
  %tid.i.i.i889 = load i32, ptr %tidp.i.i.i888, align 4
  %608 = add i32 %tid.i.i.i889, -1
  %609 = icmp ult i32 %608, 63
  br i1 %609, label %lookup_desc.i.i.i891, label %skip_dtor.i.i.i890

lookup_desc.i.i.i891:                             ; preds = %do_free.i.i.i887
  %idx.i.i.i892 = zext nneg i32 %tid.i.i.i889 to i64
  %slot.i.i.i893 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i892
  %desc.i.i.i894 = load ptr, ptr %slot.i.i.i893, align 8
  %610 = icmp eq ptr %desc.i.i.i894, null
  br i1 %610, label %skip_dtor.i.i.i890, label %read_dtor.i.i.i895

read_dtor.i.i.i895:                               ; preds = %lookup_desc.i.i.i891
  %dtorp.i.i.i896 = getelementptr inbounds nuw i8, ptr %desc.i.i.i894, i64 16
  %dtor.i.i.i897 = load ptr, ptr %dtorp.i.i.i896, align 8
  %611 = icmp eq ptr %dtor.i.i.i897, null
  br i1 %611, label %skip_dtor.i.i.i890, label %call_dtor.i.i.i898

call_dtor.i.i.i898:                               ; preds = %read_dtor.i.i.i895
  tail call void %dtor.i.i.i897(ptr nonnull %605) #31
  br label %skip_dtor.i.i.i890

skip_dtor.i.i.i890:                               ; preds = %call_dtor.i.i.i898, %read_dtor.i.i.i895, %lookup_desc.i.i.i891, %do_free.i.i.i887
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i884)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899

__arc_elem_witness_tagged_union_int_float_complex_string.exit899: ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, %603, %do_release.i.i.i883, %skip_dtor.i.i.i890
  %612 = load i64, ptr @__bucle.src.6.values, align 16, !tbaa !49
  %613 = icmp eq i64 %612, 3
  br i1 %613, label %614, label %buchar_variant_destroy.exit.i

614:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit899
  %615 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8, !tbaa !51
  %616 = inttoptr i64 %615 to ptr
  %617 = icmp eq i64 %615, 0
  br i1 %617, label %buchar_variant_destroy.exit.i, label %do_release.i.i.i900

do_release.i.i.i900:                              ; preds = %614
  %hdr.i.i.i901 = getelementptr i8, ptr %616, i64 -16
  %rc.i.i.i902 = load i64, ptr %hdr.i.i.i901, align 4
  %rc1.i.i.i903 = add i64 %rc.i.i.i902, -1
  store i64 %rc1.i.i.i903, ptr %hdr.i.i.i901, align 4
  %618 = icmp eq i64 %rc1.i.i.i903, 0
  br i1 %618, label %do_free.i.i.i904, label %buchar_variant_destroy.exit.i

do_free.i.i.i904:                                 ; preds = %do_release.i.i.i900
  %tidp.i.i.i905 = getelementptr i8, ptr %616, i64 -8
  %tid.i.i.i906 = load i32, ptr %tidp.i.i.i905, align 4
  %619 = add i32 %tid.i.i.i906, -1
  %620 = icmp ult i32 %619, 63
  br i1 %620, label %lookup_desc.i.i.i908, label %skip_dtor.i.i.i907

lookup_desc.i.i.i908:                             ; preds = %do_free.i.i.i904
  %idx.i.i.i909 = zext nneg i32 %tid.i.i.i906 to i64
  %slot.i.i.i910 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i909
  %desc.i.i.i911 = load ptr, ptr %slot.i.i.i910, align 8
  %621 = icmp eq ptr %desc.i.i.i911, null
  br i1 %621, label %skip_dtor.i.i.i907, label %read_dtor.i.i.i912

read_dtor.i.i.i912:                               ; preds = %lookup_desc.i.i.i908
  %dtorp.i.i.i913 = getelementptr inbounds nuw i8, ptr %desc.i.i.i911, i64 16
  %dtor.i.i.i914 = load ptr, ptr %dtorp.i.i.i913, align 8
  %622 = icmp eq ptr %dtor.i.i.i914, null
  br i1 %622, label %skip_dtor.i.i.i907, label %call_dtor.i.i.i915

call_dtor.i.i.i915:                               ; preds = %read_dtor.i.i.i912
  tail call void %dtor.i.i.i914(ptr nonnull %616) #31
  br label %skip_dtor.i.i.i907

skip_dtor.i.i.i907:                               ; preds = %call_dtor.i.i.i915, %read_dtor.i.i.i912, %lookup_desc.i.i.i908, %do_free.i.i.i904
  tail call void @bucle_pool_free(ptr %hdr.i.i.i901)
  br label %buchar_variant_destroy.exit.i

buchar_variant_destroy.exit.i:                    ; preds = %skip_dtor.i.i.i907, %do_release.i.i.i900, %614, %__arc_elem_witness_tagged_union_int_float_complex_string.exit899
  %623 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8, !tbaa !49
  %624 = icmp eq i64 %623, 3
  br i1 %624, label %625, label %buchar_variant_destroy.exit17.i

625:                                              ; preds = %buchar_variant_destroy.exit.i
  %626 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16, !tbaa !51
  %627 = inttoptr i64 %626 to ptr
  %628 = icmp eq i64 %626, 0
  br i1 %628, label %buchar_variant_destroy.exit17.i, label %do_release.i.i1.i

do_release.i.i1.i:                                ; preds = %625
  %hdr.i.i2.i = getelementptr i8, ptr %627, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %rc1.i.i4.i = add i64 %rc.i.i3.i, -1
  store i64 %rc1.i.i4.i, ptr %hdr.i.i2.i, align 4
  %629 = icmp eq i64 %rc1.i.i4.i, 0
  br i1 %629, label %do_free.i.i5.i, label %buchar_variant_destroy.exit17.i

do_free.i.i5.i:                                   ; preds = %do_release.i.i1.i
  %tidp.i.i6.i = getelementptr i8, ptr %627, i64 -8
  %tid.i.i7.i = load i32, ptr %tidp.i.i6.i, align 4
  %630 = add i32 %tid.i.i7.i, -1
  %631 = icmp ult i32 %630, 63
  br i1 %631, label %lookup_desc.i.i9.i, label %skip_dtor.i.i8.i

lookup_desc.i.i9.i:                               ; preds = %do_free.i.i5.i
  %idx.i.i10.i = zext nneg i32 %tid.i.i7.i to i64
  %slot.i.i11.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i10.i
  %desc.i.i12.i = load ptr, ptr %slot.i.i11.i, align 8
  %632 = icmp eq ptr %desc.i.i12.i, null
  br i1 %632, label %skip_dtor.i.i8.i, label %read_dtor.i.i13.i

read_dtor.i.i13.i:                                ; preds = %lookup_desc.i.i9.i
  %dtorp.i.i14.i = getelementptr inbounds nuw i8, ptr %desc.i.i12.i, i64 16
  %dtor.i.i15.i = load ptr, ptr %dtorp.i.i14.i, align 8
  %633 = icmp eq ptr %dtor.i.i15.i, null
  br i1 %633, label %skip_dtor.i.i8.i, label %call_dtor.i.i16.i

call_dtor.i.i16.i:                                ; preds = %read_dtor.i.i13.i
  tail call void %dtor.i.i15.i(ptr nonnull %627) #31
  br label %skip_dtor.i.i8.i

skip_dtor.i.i8.i:                                 ; preds = %call_dtor.i.i16.i, %read_dtor.i.i13.i, %lookup_desc.i.i9.i, %do_free.i.i5.i
  tail call void @bucle_pool_free(ptr %hdr.i.i2.i)
  br label %buchar_variant_destroy.exit17.i

buchar_variant_destroy.exit17.i:                  ; preds = %skip_dtor.i.i8.i, %do_release.i.i1.i, %625, %buchar_variant_destroy.exit.i
  %634 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16, !tbaa !49
  %635 = icmp eq i64 %634, 3
  br i1 %635, label %636, label %buchar_variant_destroy.exit34.i

636:                                              ; preds = %buchar_variant_destroy.exit17.i
  %637 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8, !tbaa !51
  %638 = inttoptr i64 %637 to ptr
  %639 = icmp eq i64 %637, 0
  br i1 %639, label %buchar_variant_destroy.exit34.i, label %do_release.i.i18.i

do_release.i.i18.i:                               ; preds = %636
  %hdr.i.i19.i = getelementptr i8, ptr %638, i64 -16
  %rc.i.i20.i = load i64, ptr %hdr.i.i19.i, align 4
  %rc1.i.i21.i = add i64 %rc.i.i20.i, -1
  store i64 %rc1.i.i21.i, ptr %hdr.i.i19.i, align 4
  %640 = icmp eq i64 %rc1.i.i21.i, 0
  br i1 %640, label %do_free.i.i22.i, label %buchar_variant_destroy.exit34.i

do_free.i.i22.i:                                  ; preds = %do_release.i.i18.i
  %tidp.i.i23.i = getelementptr i8, ptr %638, i64 -8
  %tid.i.i24.i = load i32, ptr %tidp.i.i23.i, align 4
  %641 = add i32 %tid.i.i24.i, -1
  %642 = icmp ult i32 %641, 63
  br i1 %642, label %lookup_desc.i.i26.i, label %skip_dtor.i.i25.i

lookup_desc.i.i26.i:                              ; preds = %do_free.i.i22.i
  %idx.i.i27.i = zext nneg i32 %tid.i.i24.i to i64
  %slot.i.i28.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i27.i
  %desc.i.i29.i = load ptr, ptr %slot.i.i28.i, align 8
  %643 = icmp eq ptr %desc.i.i29.i, null
  br i1 %643, label %skip_dtor.i.i25.i, label %read_dtor.i.i30.i

read_dtor.i.i30.i:                                ; preds = %lookup_desc.i.i26.i
  %dtorp.i.i31.i = getelementptr inbounds nuw i8, ptr %desc.i.i29.i, i64 16
  %dtor.i.i32.i = load ptr, ptr %dtorp.i.i31.i, align 8
  %644 = icmp eq ptr %dtor.i.i32.i, null
  br i1 %644, label %skip_dtor.i.i25.i, label %call_dtor.i.i33.i

call_dtor.i.i33.i:                                ; preds = %read_dtor.i.i30.i
  tail call void %dtor.i.i32.i(ptr nonnull %638) #31
  br label %skip_dtor.i.i25.i

skip_dtor.i.i25.i:                                ; preds = %call_dtor.i.i33.i, %read_dtor.i.i30.i, %lookup_desc.i.i26.i, %do_free.i.i22.i
  tail call void @bucle_pool_free(ptr %hdr.i.i19.i)
  br label %buchar_variant_destroy.exit34.i

buchar_variant_destroy.exit34.i:                  ; preds = %skip_dtor.i.i25.i, %do_release.i.i18.i, %636, %buchar_variant_destroy.exit17.i
  %645 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8, !tbaa !49
  %646 = icmp eq i64 %645, 3
  br i1 %646, label %647, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

647:                                              ; preds = %buchar_variant_destroy.exit34.i
  %648 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16, !tbaa !51
  %649 = inttoptr i64 %648 to ptr
  %650 = icmp eq i64 %648, 0
  br i1 %650, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, label %do_release.i.i35.i

do_release.i.i35.i:                               ; preds = %647
  %hdr.i.i36.i = getelementptr i8, ptr %649, i64 -16
  %rc.i.i37.i = load i64, ptr %hdr.i.i36.i, align 4
  %rc1.i.i38.i = add i64 %rc.i.i37.i, -1
  store i64 %rc1.i.i38.i, ptr %hdr.i.i36.i, align 4
  %651 = icmp eq i64 %rc1.i.i38.i, 0
  br i1 %651, label %do_free.i.i39.i, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

do_free.i.i39.i:                                  ; preds = %do_release.i.i35.i
  %tidp.i.i40.i = getelementptr i8, ptr %649, i64 -8
  %tid.i.i41.i = load i32, ptr %tidp.i.i40.i, align 4
  %652 = add i32 %tid.i.i41.i, -1
  %653 = icmp ult i32 %652, 63
  br i1 %653, label %lookup_desc.i.i43.i, label %skip_dtor.i.i42.i

lookup_desc.i.i43.i:                              ; preds = %do_free.i.i39.i
  %idx.i.i44.i = zext nneg i32 %tid.i.i41.i to i64
  %slot.i.i45.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i44.i
  %desc.i.i46.i = load ptr, ptr %slot.i.i45.i, align 8
  %654 = icmp eq ptr %desc.i.i46.i, null
  br i1 %654, label %skip_dtor.i.i42.i, label %read_dtor.i.i47.i

read_dtor.i.i47.i:                                ; preds = %lookup_desc.i.i43.i
  %dtorp.i.i48.i = getelementptr inbounds nuw i8, ptr %desc.i.i46.i, i64 16
  %dtor.i.i49.i = load ptr, ptr %dtorp.i.i48.i, align 8
  %655 = icmp eq ptr %dtor.i.i49.i, null
  br i1 %655, label %skip_dtor.i.i42.i, label %call_dtor.i.i50.i

call_dtor.i.i50.i:                                ; preds = %read_dtor.i.i47.i
  tail call void %dtor.i.i49.i(ptr nonnull %649) #31
  br label %skip_dtor.i.i42.i

skip_dtor.i.i42.i:                                ; preds = %call_dtor.i.i50.i, %read_dtor.i.i47.i, %lookup_desc.i.i43.i, %do_free.i.i39.i
  tail call void @bucle_pool_free(ptr %hdr.i.i36.i)
  br label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit: ; preds = %buchar_variant_destroy.exit34.i, %647, %do_release.i.i35.i, %skip_dtor.i.i42.i
  %656 = load ptr, ptr @__bucle.src.5.items, align 8
  %657 = icmp eq ptr %656, null
  br i1 %657, label %bucle_arc_release.exit932, label %do_release.i916

do_release.i916:                                  ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit
  %hdr.i917 = getelementptr i8, ptr %656, i64 -16
  %rc.i918 = load i64, ptr %hdr.i917, align 4
  %rc1.i919 = add i64 %rc.i918, -1
  store i64 %rc1.i919, ptr %hdr.i917, align 4
  %658 = icmp eq i64 %rc1.i919, 0
  br i1 %658, label %do_free.i920, label %bucle_arc_release.exit932

do_free.i920:                                     ; preds = %do_release.i916
  %tidp.i921 = getelementptr i8, ptr %656, i64 -8
  %tid.i922 = load i32, ptr %tidp.i921, align 4
  %659 = add i32 %tid.i922, -1
  %660 = icmp ult i32 %659, 63
  br i1 %660, label %lookup_desc.i924, label %skip_dtor.i923

lookup_desc.i924:                                 ; preds = %do_free.i920
  %idx.i925 = zext nneg i32 %tid.i922 to i64
  %slot.i926 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i925
  %desc.i927 = load ptr, ptr %slot.i926, align 8
  %661 = icmp eq ptr %desc.i927, null
  br i1 %661, label %skip_dtor.i923, label %read_dtor.i928

read_dtor.i928:                                   ; preds = %lookup_desc.i924
  %dtorp.i929 = getelementptr inbounds nuw i8, ptr %desc.i927, i64 16
  %dtor.i930 = load ptr, ptr %dtorp.i929, align 8
  %662 = icmp eq ptr %dtor.i930, null
  br i1 %662, label %skip_dtor.i923, label %call_dtor.i931

call_dtor.i931:                                   ; preds = %read_dtor.i928
  tail call void %dtor.i930(ptr nonnull %656)
  br label %skip_dtor.i923

skip_dtor.i923:                                   ; preds = %call_dtor.i931, %read_dtor.i928, %lookup_desc.i924, %do_free.i920
  tail call void @bucle_pool_free(ptr %hdr.i917)
  br label %bucle_arc_release.exit932

bucle_arc_release.exit932:                        ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, %do_release.i916, %skip_dtor.i923
  %663 = load i64, ptr @__bucle.src.6.target, align 16, !tbaa !49
  %664 = icmp eq i64 %663, 3
  br i1 %664, label %665, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949

665:                                              ; preds = %bucle_arc_release.exit932
  %666 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8, !tbaa !51
  %667 = inttoptr i64 %666 to ptr
  %668 = icmp eq i64 %666, 0
  br i1 %668, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949, label %do_release.i.i.i933

do_release.i.i.i933:                              ; preds = %665
  %hdr.i.i4.i934 = getelementptr i8, ptr %667, i64 -16
  %rc.i.i5.i935 = load i64, ptr %hdr.i.i4.i934, align 4
  %rc1.i.i.i936 = add i64 %rc.i.i5.i935, -1
  store i64 %rc1.i.i.i936, ptr %hdr.i.i4.i934, align 4
  %669 = icmp eq i64 %rc1.i.i.i936, 0
  br i1 %669, label %do_free.i.i.i937, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949

do_free.i.i.i937:                                 ; preds = %do_release.i.i.i933
  %tidp.i.i.i938 = getelementptr i8, ptr %667, i64 -8
  %tid.i.i.i939 = load i32, ptr %tidp.i.i.i938, align 4
  %670 = add i32 %tid.i.i.i939, -1
  %671 = icmp ult i32 %670, 63
  br i1 %671, label %lookup_desc.i.i.i941, label %skip_dtor.i.i.i940

lookup_desc.i.i.i941:                             ; preds = %do_free.i.i.i937
  %idx.i.i.i942 = zext nneg i32 %tid.i.i.i939 to i64
  %slot.i.i.i943 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i942
  %desc.i.i.i944 = load ptr, ptr %slot.i.i.i943, align 8
  %672 = icmp eq ptr %desc.i.i.i944, null
  br i1 %672, label %skip_dtor.i.i.i940, label %read_dtor.i.i.i945

read_dtor.i.i.i945:                               ; preds = %lookup_desc.i.i.i941
  %dtorp.i.i.i946 = getelementptr inbounds nuw i8, ptr %desc.i.i.i944, i64 16
  %dtor.i.i.i947 = load ptr, ptr %dtorp.i.i.i946, align 8
  %673 = icmp eq ptr %dtor.i.i.i947, null
  br i1 %673, label %skip_dtor.i.i.i940, label %call_dtor.i.i.i948

call_dtor.i.i.i948:                               ; preds = %read_dtor.i.i.i945
  tail call void %dtor.i.i.i947(ptr nonnull %667) #31
  br label %skip_dtor.i.i.i940

skip_dtor.i.i.i940:                               ; preds = %call_dtor.i.i.i948, %read_dtor.i.i.i945, %lookup_desc.i.i.i941, %do_free.i.i.i937
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i934)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949

__arc_elem_witness_tagged_union_int_float_complex_string.exit949: ; preds = %bucle_arc_release.exit932, %665, %do_release.i.i.i933, %skip_dtor.i.i.i940
  ret i64 0

variant.match.otherwise.20:                       ; preds = %bucle_arc_release.exit543
  %674 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.441, i64 8)
  %675 = getelementptr inbounds nuw i8, ptr %674, i64 16
  %676 = load ptr, ptr %675, align 8, !tbaa !44
  %677 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %676) #31
  %putchar.i950 = tail call i32 @putchar(i32 10)
  %hdr.i952 = getelementptr i8, ptr %674, i64 -16
  %rc.i953 = load i64, ptr %hdr.i952, align 8
  %rc1.i954 = add i64 %rc.i953, -1
  store i64 %rc1.i954, ptr %hdr.i952, align 8
  %678 = icmp eq i64 %rc1.i954, 0
  br i1 %678, label %do_free.i955, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565

do_free.i955:                                     ; preds = %variant.match.otherwise.20
  %tidp.i956 = getelementptr i8, ptr %674, i64 -8
  %tid.i957 = load i32, ptr %tidp.i956, align 4
  %679 = add i32 %tid.i957, -1
  %680 = icmp ult i32 %679, 63
  br i1 %680, label %lookup_desc.i959, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split

lookup_desc.i959:                                 ; preds = %do_free.i955
  %idx.i960 = zext nneg i32 %tid.i957 to i64
  %slot.i961 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i960
  %desc.i962 = load ptr, ptr %slot.i961, align 8
  %681 = icmp eq ptr %desc.i962, null
  br i1 %681, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %read_dtor.i963

read_dtor.i963:                                   ; preds = %lookup_desc.i959
  %dtorp.i964 = getelementptr inbounds nuw i8, ptr %desc.i962, i64 16
  %dtor.i965 = load ptr, ptr %dtorp.i964, align 8
  %682 = icmp eq ptr %dtor.i965, null
  br i1 %682, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %call_dtor.i966

call_dtor.i966:                                   ; preds = %read_dtor.i963
  tail call void %dtor.i965(ptr nonnull %674)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split

variant.match.body.22:                            ; preds = %bucle_arc_release.exit543
  %683 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  %684 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.437, i64 10)
  %685 = getelementptr inbounds nuw i8, ptr %684, i64 16
  %686 = load ptr, ptr %685, align 8, !tbaa !44
  %687 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %686) #31
  %putchar.i968 = tail call i32 @putchar(i32 32)
  %688 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %683) #31
  %putchar.i969 = tail call i32 @putchar(i32 10)
  %hdr.i971 = getelementptr i8, ptr %684, i64 -16
  %rc.i972 = load i64, ptr %hdr.i971, align 8
  %rc1.i973 = add i64 %rc.i972, -1
  store i64 %rc1.i973, ptr %hdr.i971, align 8
  %689 = icmp eq i64 %rc1.i973, 0
  br i1 %689, label %do_free.i974, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565

do_free.i974:                                     ; preds = %variant.match.body.22
  %tidp.i975 = getelementptr i8, ptr %684, i64 -8
  %tid.i976 = load i32, ptr %tidp.i975, align 4
  %690 = add i32 %tid.i976, -1
  %691 = icmp ult i32 %690, 63
  br i1 %691, label %lookup_desc.i978, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split

lookup_desc.i978:                                 ; preds = %do_free.i974
  %idx.i979 = zext nneg i32 %tid.i976 to i64
  %slot.i980 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i979
  %desc.i981 = load ptr, ptr %slot.i980, align 8
  %692 = icmp eq ptr %desc.i981, null
  br i1 %692, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %read_dtor.i982

read_dtor.i982:                                   ; preds = %lookup_desc.i978
  %dtorp.i983 = getelementptr inbounds nuw i8, ptr %desc.i981, i64 16
  %dtor.i984 = load ptr, ptr %dtorp.i983, align 8
  %693 = icmp eq ptr %dtor.i984, null
  br i1 %693, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %call_dtor.i985

call_dtor.i985:                                   ; preds = %read_dtor.i982
  tail call void %dtor.i984(ptr nonnull %684)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.8.describe(ptr readonly captures(none) %0) unnamed_addr #0 {
entry:
  %.sroa.0.0.copyload = load i64, ptr %0, align 1
  %.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  %.sroa.4.0.copyload = load i64, ptr %.sroa.4.0..sroa_idx, align 1
  switch i64 %.sroa.0.0.copyload, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13 [
    i64 3, label %1
    i64 0, label %variant.match.body.2
    i64 1, label %variant.match.body.4
    i64 2, label %variant.match.body.6
  ]

1:                                                ; preds = %entry
  %2 = icmp eq i64 %.sroa.4.0.copyload, 0
  br i1 %2, label %bucle_arc_retain.exit, label %do_retain.i.i1.i

do_retain.i.i1.i:                                 ; preds = %1
  %3 = inttoptr i64 %.sroa.4.0.copyload to ptr
  %hdr.i.i2.i = getelementptr i8, ptr %3, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %4 = add i64 %rc.i.i3.i, 2
  store i64 %4, ptr %hdr.i.i2.i, align 4
  br label %bucle_arc_retain.exit

variant.match.merge.0:                            ; preds = %do_release.i, %skip_dtor.i78
  %5 = inttoptr i64 %.sroa.4.0.copyload to ptr
  br i1 %2, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %variant.match.merge.0
  %hdr.i.i4.i = getelementptr i8, ptr %5, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %6 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %6, label %do_free.i.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %5, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %7 = add i32 %tid.i.i.i, -1
  %8 = icmp ult i32 %7, 63
  br i1 %8, label %lookup_desc.i.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %9 = icmp eq ptr %desc.i.i.i, null
  br i1 %9, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %10 = icmp eq ptr %dtor.i.i.i, null
  br i1 %10, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %5) #31
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split: ; preds = %do_free.i.i.i, %lookup_desc.i.i.i, %read_dtor.i.i.i, %call_dtor.i.i.i, %do_free.i39, %lookup_desc.i43, %read_dtor.i47, %call_dtor.i50, %do_free.i20, %lookup_desc.i24, %read_dtor.i28, %call_dtor.i31, %do_free.i, %lookup_desc.i, %read_dtor.i, %call_dtor.i
  %hdr.i36.sink = phi ptr [ %hdr.i17, %do_free.i20 ], [ %hdr.i, %do_free.i ], [ %hdr.i36, %do_free.i39 ], [ %hdr.i, %call_dtor.i ], [ %hdr.i, %read_dtor.i ], [ %hdr.i, %lookup_desc.i ], [ %hdr.i17, %call_dtor.i31 ], [ %hdr.i17, %read_dtor.i28 ], [ %hdr.i17, %lookup_desc.i24 ], [ %hdr.i36, %call_dtor.i50 ], [ %hdr.i36, %read_dtor.i47 ], [ %hdr.i36, %lookup_desc.i43 ], [ %hdr.i.i4.i, %call_dtor.i.i.i ], [ %hdr.i.i4.i, %read_dtor.i.i.i ], [ %hdr.i.i4.i, %lookup_desc.i.i.i ], [ %hdr.i.i4.i, %do_free.i.i.i ]
  tail call void @bucle_pool_free(ptr %hdr.i36.sink)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

__arc_elem_witness_tagged_union_int_float_complex_string.exit13: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, %entry, %variant.match.body.6, %variant.match.body.4, %variant.match.body.2, %variant.match.merge.0, %do_release.i.i.i
  ret void

variant.match.body.2:                             ; preds = %entry
  %11 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.3.74, i64 3)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !44
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %13) #31
  %putchar.i = tail call i32 @putchar(i32 32)
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %.sroa.4.0.copyload) #31
  %putchar.i14 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %11, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %16 = icmp eq i64 %rc1.i, 0
  br i1 %16, label %do_free.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i:                                        ; preds = %variant.match.body.2
  %tidp.i = getelementptr i8, ptr %11, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %17 = add i32 %tid.i, -1
  %18 = icmp ult i32 %17, 63
  br i1 %18, label %lookup_desc.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %20 = icmp eq ptr %dtor.i, null
  br i1 %20, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %11)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

variant.match.body.4:                             ; preds = %entry
  %21 = bitcast i64 %.sroa.4.0.copyload to double
  %22 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.4.75, i64 5)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !44
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %24) #31
  %putchar.i15 = tail call i32 @putchar(i32 32)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %21) #31
  %putchar.i16 = tail call i32 @putchar(i32 10)
  %hdr.i17 = getelementptr i8, ptr %22, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 8
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i17, align 8
  %27 = icmp eq i64 %rc1.i19, 0
  br i1 %27, label %do_free.i20, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i20:                                      ; preds = %variant.match.body.4
  %tidp.i21 = getelementptr i8, ptr %22, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %28 = add i32 %tid.i22, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i24, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %30 = icmp eq ptr %desc.i27, null
  br i1 %30, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %31 = icmp eq ptr %dtor.i30, null
  br i1 %31, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %22)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

variant.match.body.6:                             ; preds = %entry
  %.sroa.10.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 16
  %.sroa.10.0.copyload = load double, ptr %.sroa.10.0..sroa_idx, align 1
  %32 = bitcast i64 %.sroa.4.0.copyload to double
  %33 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.5.76, i64 7)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !44
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %35) #31
  %putchar.i33 = tail call i32 @putchar(i32 32)
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %32) #31
  %38 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.10.0.copyload) #31
  %putchar.i34 = tail call i32 @putchar(i32 105)
  %putchar.i35 = tail call i32 @putchar(i32 10)
  %hdr.i36 = getelementptr i8, ptr %33, i64 -16
  %rc.i37 = load i64, ptr %hdr.i36, align 8
  %rc1.i38 = add i64 %rc.i37, -1
  store i64 %rc1.i38, ptr %hdr.i36, align 8
  %39 = icmp eq i64 %rc1.i38, 0
  br i1 %39, label %do_free.i39, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i39:                                      ; preds = %variant.match.body.6
  %tidp.i40 = getelementptr i8, ptr %33, i64 -8
  %tid.i41 = load i32, ptr %tidp.i40, align 4
  %40 = add i32 %tid.i41, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i43, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i43:                                  ; preds = %do_free.i39
  %idx.i44 = zext nneg i32 %tid.i41 to i64
  %slot.i45 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44
  %desc.i46 = load ptr, ptr %slot.i45, align 8
  %42 = icmp eq ptr %desc.i46, null
  br i1 %42, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i47

read_dtor.i47:                                    ; preds = %lookup_desc.i43
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i46, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %43 = icmp eq ptr %dtor.i49, null
  br i1 %43, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %read_dtor.i47
  tail call void %dtor.i49(ptr nonnull %33)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

bucle_arc_retain.exit:                            ; preds = %1, %do_retain.i.i1.i
  %44 = phi ptr [ %3, %do_retain.i.i1.i ], [ null, %1 ]
  %45 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.6.77, i64 6)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !44
  %48 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %47) #31
  %putchar.i54 = tail call i32 @putchar(i32 32)
  %49 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !44
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %50) #31
  %putchar.i55 = tail call i32 @putchar(i32 10)
  %hdr.i56 = getelementptr i8, ptr %45, i64 -16
  %rc.i57 = load i64, ptr %hdr.i56, align 8
  %rc1.i58 = add i64 %rc.i57, -1
  store i64 %rc1.i58, ptr %hdr.i56, align 8
  %52 = icmp eq i64 %rc1.i58, 0
  br i1 %52, label %do_free.i59, label %do_release.i

do_free.i59:                                      ; preds = %bucle_arc_retain.exit
  %tidp.i60 = getelementptr i8, ptr %45, i64 -8
  %tid.i61 = load i32, ptr %tidp.i60, align 4
  %53 = add i32 %tid.i61, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i63, label %skip_dtor.i62

lookup_desc.i63:                                  ; preds = %do_free.i59
  %idx.i64 = zext nneg i32 %tid.i61 to i64
  %slot.i65 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i64
  %desc.i66 = load ptr, ptr %slot.i65, align 8
  %55 = icmp eq ptr %desc.i66, null
  br i1 %55, label %skip_dtor.i62, label %read_dtor.i67

read_dtor.i67:                                    ; preds = %lookup_desc.i63
  %dtorp.i68 = getelementptr inbounds nuw i8, ptr %desc.i66, i64 16
  %dtor.i69 = load ptr, ptr %dtorp.i68, align 8
  %56 = icmp eq ptr %dtor.i69, null
  br i1 %56, label %skip_dtor.i62, label %call_dtor.i70

call_dtor.i70:                                    ; preds = %read_dtor.i67
  tail call void %dtor.i69(ptr nonnull %45)
  br label %skip_dtor.i62

skip_dtor.i62:                                    ; preds = %call_dtor.i70, %read_dtor.i67, %lookup_desc.i63, %do_free.i59
  tail call void @bucle_pool_free(ptr %hdr.i56)
  br label %do_release.i

do_release.i:                                     ; preds = %skip_dtor.i62, %bucle_arc_retain.exit
  %hdr.i72 = getelementptr i8, ptr %44, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 4
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 4
  %57 = icmp eq i64 %rc1.i74, 0
  br i1 %57, label %do_free.i75, label %variant.match.merge.0

do_free.i75:                                      ; preds = %do_release.i
  %tidp.i76 = getelementptr i8, ptr %44, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %58 = add i32 %tid.i77, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %60 = icmp eq ptr %desc.i82, null
  br i1 %60, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %61 = icmp eq ptr %dtor.i85, null
  br i1 %61, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  tail call void %dtor.i85(ptr nonnull %44)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  tail call void @bucle_pool_free(ptr %hdr.i72)
  br label %variant.match.merge.0
}

; Function Attrs: nounwind uwtable
define internal void @__arc_elem_witness_tagged_union_int_float_complex_string(i64 %0, ptr readonly captures(none) %1) #1 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !49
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
  %6 = load i64, ptr %5, align 8, !tbaa !51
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
  %12 = load i64, ptr %11, align 8, !tbaa !51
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
  %18 = load i64, ptr %17, align 8, !tbaa !51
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
  tail call void %dtor.i.i(ptr nonnull %19) #31
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i4)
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
  tail call void @bucle_pool_free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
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

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #7 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %0) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #7 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #7 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %2) #31
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #7 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #8

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #9

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #7 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #31
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #10 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !44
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #12 {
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
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #13 {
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
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !31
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
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4, !tbaa !31
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.77, i64 noundef %1) #31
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
  br i1 %23, label %bucle_arc_alloc_sized.exit.thread.i, label %buchar_string_alloc.exit

bucle_arc_alloc_sized.exit.thread.i:              ; preds = %bucle_arc_alloc_sized.exit.i, %alloc.i.i, %lookup.i.i, %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.77) #31
  unreachable

buchar_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !67
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !44
  store i8 0, ptr %26, align 8, !tbaa !58
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !58
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !52
  ret ptr %payload.i.i
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !52
  %4 = load i64, ptr %1, align 8, !tbaa !52
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %.loopexit

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !44
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  br label %11

11:                                               ; preds = %16, %6
  %12 = phi i64 [ 0, %6 ], [ %13, %16 ]
  %13 = add i64 %12, 8
  %.not.not.not = icmp sgt i64 %13, %3
  br i1 %.not.not.not, label %14, label %16

14:                                               ; preds = %11
  %15 = icmp slt i64 %12, %3
  br i1 %15, label %.preheader, label %.loopexit

16:                                               ; preds = %11
  %17 = getelementptr inbounds i8, ptr %8, i64 %12
  %18 = load i64, ptr %17, align 1
  %19 = getelementptr inbounds i8, ptr %10, i64 %12
  %20 = load i64, ptr %19, align 1
  %21 = icmp eq i64 %18, %20
  br i1 %21, label %11, label %.loopexit, !llvm.loop !53

22:                                               ; preds = %.preheader
  %23 = add i64 %25, 1
  %24 = icmp eq i64 %23, %3
  br i1 %24, label %.loopexit, label %.preheader, !llvm.loop !59

.preheader:                                       ; preds = %14, %22
  %25 = phi i64 [ %23, %22 ], [ %12, %14 ]
  %26 = getelementptr inbounds i8, ptr %8, i64 %25
  %27 = load i8, ptr %26, align 1, !tbaa !58
  %28 = getelementptr inbounds i8, ptr %10, i64 %25
  %29 = load i8, ptr %28, align 1, !tbaa !58
  %30 = icmp eq i8 %27, %29
  br i1 %30, label %22, label %.loopexit

.loopexit:                                        ; preds = %16, %.preheader, %22, %14, %2
  %31 = phi i64 [ 0, %2 ], [ 1, %14 ], [ 1, %22 ], [ 0, %.preheader ], [ 0, %16 ]
  ret i64 %31
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !44
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %3) #31
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_copyin(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_retain(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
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
define dso_local void @buchar_variant_destroy(ptr noundef readonly captures(none) %0) local_unnamed_addr #19 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_release.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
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
  tail call void %dtor.i(ptr nonnull %7) #31
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %4, %1
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !49
  %4 = load i64, ptr %1, align 8, !tbaa !49
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %buchar_string_eq.exit

6:                                                ; preds = %2
  switch i64 %3, label %buchar_string_eq.exit [
    i64 0, label %7
    i64 1, label %13
    i64 2, label %19
    i64 3, label %31
  ]

7:                                                ; preds = %6
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !51
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !51
  %12 = icmp eq i64 %9, %11
  br label %buchar_string_eq.exit

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %15 = load double, ptr %14, align 1
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load double, ptr %16, align 1
  %18 = fcmp oeq double %15, %17
  br label %buchar_string_eq.exit

19:                                               ; preds = %6
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %21 = load double, ptr %20, align 1
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %23 = load double, ptr %22, align 1
  %24 = fcmp oeq double %21, %23
  br i1 %24, label %25, label %buchar_string_eq.exit

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %27 = load double, ptr %26, align 1
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %29 = load double, ptr %28, align 1
  %30 = fcmp oeq double %27, %29
  br label %buchar_string_eq.exit

31:                                               ; preds = %6
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = load i64, ptr %32, align 8, !tbaa !51
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !51
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !52
  %39 = load i64, ptr %37, align 8, !tbaa !52
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !44
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !44
  br label %46

46:                                               ; preds = %51, %41
  %47 = phi i64 [ 0, %41 ], [ %48, %51 ]
  %48 = add i64 %47, 8
  %.not.not.i.not.not.not.not = icmp sgt i64 %48, %38
  br i1 %.not.not.i.not.not.not.not, label %49, label %51

49:                                               ; preds = %46
  %50 = icmp slt i64 %47, %38
  br i1 %50, label %.preheader.i, label %buchar_string_eq.exit

51:                                               ; preds = %46
  %52 = getelementptr inbounds i8, ptr %43, i64 %47
  %53 = load i64, ptr %52, align 1
  %54 = getelementptr inbounds i8, ptr %45, i64 %47
  %55 = load i64, ptr %54, align 1
  %56 = icmp eq i64 %53, %55
  br i1 %56, label %46, label %buchar_string_eq.exit, !llvm.loop !53

.preheader.i:                                     ; preds = %49, %.preheader.i
  %57 = phi i64 [ %63, %.preheader.i ], [ %47, %49 ]
  %58 = getelementptr inbounds i8, ptr %43, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !58
  %60 = getelementptr inbounds i8, ptr %45, i64 %57
  %61 = load i8, ptr %60, align 1, !tbaa !58
  %62 = icmp eq i8 %59, %61
  %63 = add i64 %57, 1
  %64 = icmp ne i64 %63, %38
  %or.cond.not = and i1 %64, %62
  br i1 %or.cond.not, label %.preheader.i, label %buchar_string_eq.exit, !llvm.loop !59

buchar_string_eq.exit:                            ; preds = %51, %.preheader.i, %49, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ false, %31 ], [ true, %49 ], [ %62, %.preheader.i ], [ false, %51 ]
  %65 = zext i1 %.shrunk to i64
  ret i64 %65
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_variant_typename(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp ult i64 %2, 4
  br i1 %3, label %4, label %7

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %2
  %6 = load ptr, ptr %5, align 8
  br label %7

7:                                                ; preds = %1, %4
  %8 = phi ptr [ %6, %4 ], [ @.str.7.78, %1 ]
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %8)
  %10 = tail call ptr @buchar_string_from_literal(ptr noundef nonnull %8, i64 noundef %9) #31
  ret ptr %10
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_variant_print_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  switch i64 %2, label %25 [
    i64 0, label %3
    i64 1, label %7
    i64 2, label %11
    i64 3, label %18
  ]

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !51
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %5) #31
  br label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load double, ptr %8, align 1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %9) #31
  br label %26

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load double, ptr %12, align 1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load double, ptr %14, align 1
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %13) #31
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %15) #31
  %putchar.i = tail call i32 @putchar(i32 105)
  br label %26

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !51
  %21 = inttoptr i64 %20 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !44
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %23) #31
  br label %26

25:                                               ; preds = %1
  tail call void @buchar_variant_type_error(i64 noundef %2, i64 noundef -1)
  unreachable

26:                                               ; preds = %18, %11, %7, %3
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_variant_type_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.71) #31
  %4 = icmp ult i64 %0, 4
  br i1 %4, label %5, label %variant_type_name.exit

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %0
  %7 = load ptr, ptr %6, align 8
  br label %variant_type_name.exit

variant_type_name.exit:                           ; preds = %2, %5
  %8 = phi ptr [ %7, %5 ], [ @.str.7.78, %2 ]
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %8) #31
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.1.72) #31
  %11 = icmp ult i64 %1, 4
  br i1 %11, label %12, label %variant_type_name.exit1

12:                                               ; preds = %variant_type_name.exit
  %13 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %1
  %14 = load ptr, ptr %13, align 8
  br label %variant_type_name.exit1

variant_type_name.exit1:                          ; preds = %variant_type_name.exit, %12
  %15 = phi ptr [ %14, %12 ], [ @.str.7.78, %variant_type_name.exit ]
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %15) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.192)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #19 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !60
  %4 = load ptr, ptr %0, align 8, !tbaa !65
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !63
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !66
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #31
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !65
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @bucle_pool_free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #21

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #12 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !31
  %3 = icmp eq i32 %2, 0
  %count.i2.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i2.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i2.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i2.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i2.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !31
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i2 = phi i32 [ %count.i2.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i2.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i2
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i3 = sext i32 %9 to i64
  %slot.i4 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i3
  %desc.i = load ptr, ptr %slot.i4, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
  %14 = icmp eq ptr %hdr.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %17 = icmp eq ptr %payload.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %18

bucle_arc_alloc.exit.thread:                      ; preds = %8, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.101) #31
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !66
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !60
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #13 {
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
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #22 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !63
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #23 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !64
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !68

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !65
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !66
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #31
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #31
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %11, i64 noundef %24) #34
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.117) #31
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !65
  store i64 %7, ptr %3, align 8, !tbaa !64
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.8.102) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.3.97) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.191)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !63
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !65
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !66
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #19 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !63
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !64
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %5) #32
  br label %10

10:                                               ; preds = %2, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !65
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !66
  %14 = mul i64 %13, %4
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %1, i64 %13, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = load ptr, ptr %16, align 8, !tbaa !60
  %.not.i = icmp eq ptr %17, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %10
  tail call void %17(i64 0, ptr %15) #31
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %10, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !63
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_remove_variant(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #19 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !63
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !66
  %7 = load ptr, ptr %0, align 8, !tbaa !65
  %8 = icmp sgt i64 %4, 0
  br i1 %8, label %.preheader, label %.loopexit

.preheader:                                       ; preds = %2
  %9 = load i64, ptr %1, align 8, !tbaa !49
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %12

12:                                               ; preds = %.preheader, %buchar_variant_eq.exit.thread
  %13 = phi i64 [ %79, %buchar_variant_eq.exit.thread ], [ 0, %.preheader ]
  %14 = mul i64 %13, %6
  %15 = getelementptr inbounds i8, ptr %7, i64 %14
  %16 = load i64, ptr %15, align 8, !tbaa !49
  %17 = icmp eq i64 %16, %9
  br i1 %17, label %18, label %buchar_variant_eq.exit.thread

18:                                               ; preds = %12
  switch i64 %9, label %buchar_variant_eq.exit.thread [
    i64 0, label %19
    i64 1, label %24
    i64 2, label %29
    i64 3, label %39
  ]

19:                                               ; preds = %18
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !51
  %22 = load i64, ptr %10, align 8, !tbaa !51
  %23 = icmp eq i64 %21, %22
  br label %buchar_variant_eq.exit

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %26 = load double, ptr %25, align 1
  %27 = load double, ptr %10, align 1
  %28 = fcmp oeq double %26, %27
  br label %buchar_variant_eq.exit

29:                                               ; preds = %18
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %31 = load double, ptr %30, align 1
  %32 = load double, ptr %10, align 1
  %33 = fcmp oeq double %31, %32
  br i1 %33, label %34, label %buchar_variant_eq.exit.thread

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %36 = load double, ptr %35, align 1
  %37 = load double, ptr %11, align 1
  %38 = fcmp oeq double %36, %37
  br label %buchar_variant_eq.exit

39:                                               ; preds = %18
  %40 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !51
  %42 = inttoptr i64 %41 to ptr
  %43 = load i64, ptr %10, align 8, !tbaa !51
  %44 = inttoptr i64 %43 to ptr
  %45 = load i64, ptr %42, align 8, !tbaa !52
  %46 = load i64, ptr %44, align 8, !tbaa !52
  %47 = icmp eq i64 %45, %46
  br i1 %47, label %48, label %buchar_variant_eq.exit.thread

48:                                               ; preds = %39
  %49 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !44
  %51 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !44
  br label %53

53:                                               ; preds = %58, %48
  %54 = phi i64 [ 0, %48 ], [ %55, %58 ]
  %55 = add i64 %54, 8
  %.not.not.i.not.not.not.i.not.not.not.not = icmp sgt i64 %55, %45
  br i1 %.not.not.i.not.not.not.i.not.not.not.not, label %56, label %58

56:                                               ; preds = %53
  %57 = icmp slt i64 %54, %45
  br i1 %57, label %.preheader.i.i, label %buchar_variant_eq.exit.thread3

58:                                               ; preds = %53
  %59 = getelementptr inbounds i8, ptr %50, i64 %54
  %60 = load i64, ptr %59, align 1
  %61 = getelementptr inbounds i8, ptr %52, i64 %54
  %62 = load i64, ptr %61, align 1
  %63 = icmp eq i64 %60, %62
  br i1 %63, label %53, label %buchar_variant_eq.exit.thread, !llvm.loop !53

64:                                               ; preds = %.preheader.i.i
  %65 = add i64 %66, 1
  %.not.not.not = icmp eq i64 %65, %45
  br i1 %.not.not.not, label %buchar_variant_eq.exit.thread3, label %.preheader.i.i, !llvm.loop !59

.preheader.i.i:                                   ; preds = %56, %64
  %66 = phi i64 [ %65, %64 ], [ %54, %56 ]
  %67 = getelementptr inbounds i8, ptr %50, i64 %66
  %68 = load i8, ptr %67, align 1, !tbaa !58
  %69 = getelementptr inbounds i8, ptr %52, i64 %66
  %70 = load i8, ptr %69, align 1, !tbaa !58
  %71 = icmp eq i8 %68, %70
  br i1 %71, label %64, label %buchar_variant_eq.exit.thread

buchar_variant_eq.exit:                           ; preds = %19, %24, %34
  %.shrunk.i = phi i1 [ %28, %24 ], [ %38, %34 ], [ %23, %19 ]
  br i1 %.shrunk.i, label %buchar_variant_eq.exit.thread3, label %buchar_variant_eq.exit.thread

buchar_variant_eq.exit.thread3:                   ; preds = %56, %buchar_variant_eq.exit, %64
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %73 = load ptr, ptr %72, align 8, !tbaa !60
  %.not.i = icmp eq ptr %73, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %buchar_variant_eq.exit.thread3
  tail call void %73(i64 2, ptr nonnull %15) #31
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %buchar_variant_eq.exit.thread3, %do.i
  %74 = getelementptr inbounds i8, ptr %15, i64 %6
  %75 = xor i64 %13, -1
  %76 = add nsw i64 %4, %75
  %77 = mul i64 %76, %6
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %15, ptr nonnull align 1 %74, i64 %77, i1 false)
  %78 = add nsw i64 %4, -1
  store i64 %78, ptr %3, align 8, !tbaa !63
  br label %.loopexit

buchar_variant_eq.exit.thread:                    ; preds = %58, %.preheader.i.i, %39, %29, %12, %18, %buchar_variant_eq.exit
  %79 = add nuw nsw i64 %13, 1
  %80 = icmp eq i64 %79, %4
  br i1 %80, label %.loopexit, label %12, !llvm.loop !69

.loopexit:                                        ; preds = %buchar_variant_eq.exit.thread, %2, %buchar_arc_elem_release.exit
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_witness(ptr noundef writeonly captures(none) initializes((32, 40)) %0, ptr noundef %1) local_unnamed_addr #24 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %1, ptr %3, align 8, !tbaa !60
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = sub i64 %0, %1
  %5 = icmp ult i64 %4, %2
  br i1 %5, label %7, label %6

6:                                                ; preds = %3
  tail call fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2)
  unreachable

7:                                                ; preds = %3
  ret i64 %4
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #20 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.6.157) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %0) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.7.158) #31
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %1) #31
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.8.159) #31
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %9) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.191)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #20 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.166) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.192)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #20 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.2.179) #31
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %0) #31
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.3.169) #31
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %1) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.193)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #25 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !70
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !72
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !75
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !76
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !70
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !77
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !78
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !78
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !79
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !70
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !77
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !70
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !78
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !70
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !31
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #35
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !75
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !80
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !79
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !72
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !76
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !81
  store ptr %58, ptr %9, align 8, !tbaa !70
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !80
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !72
  store ptr %27, ptr %9, align 8, !tbaa !70
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !76
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !82
  store ptr %75, ptr %74, align 8, !tbaa !72
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !76
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !81
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !81
  store ptr %82, ptr %83, align 8, !tbaa !84
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #35
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !84
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !86
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #26 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !86
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !87

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.177) #36
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !84
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !72
  store ptr %15, ptr %9, align 8, !tbaa !82
  store ptr %9, ptr %14, align 8, !tbaa !72
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !81
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !81
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !79
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !70
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !72
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !76
  store i32 0, ptr %16, align 8, !tbaa !81
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !80
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !77
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !78
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !78
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !70
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !77
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !80
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !70
  store ptr %53, ptr %10, align 8, !tbaa !78
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !70
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !31
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !70
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !77
  store ptr %58, ptr %10, align 8, !tbaa !78
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !77
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !70
  store i32 1, ptr %31, align 8, !tbaa !80
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #27 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.2.179) #31
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %0) #31
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.194)
  tail call void @exit(i32 noundef 1) #33
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #28 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #37
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !86
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #29 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !86
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !87

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.178) #36
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !84
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #34
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !79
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #30

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #30

attributes #0 = { uwtable }
attributes #1 = { nounwind uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #6 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { nofree nounwind }
attributes #31 = { nounwind }
attributes #32 = { cold }
attributes #33 = { cold noreturn nounwind }
attributes #34 = { allocsize(1) }
attributes #35 = { allocsize(0) }
attributes #36 = { cold noreturn }
attributes #37 = { allocsize(0,1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26, !28}
!llvm.ident = !{!30}
!llvm.errno.tbaa = !{!31, !35}
!llvm.module.flags = !{!39, !40, !41, !42, !43}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C11, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!26 = distinct !DICompileUnit(language: DW_LANG_C11, file: !27, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!27 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!28 = distinct !DICompileUnit(language: DW_LANG_C11, file: !29, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!29 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!30 = !{!"clang version 22.1.8"}
!31 = !{!32, !32, i64 0}
!32 = !{!"int", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C/C++ TBAA"}
!35 = !{!36, !36, i64 0}
!36 = !{!"int", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{i32 2, !"Debug Info Version", i32 3}
!40 = !{i32 1, !"wchar_size", i32 2}
!41 = !{i32 8, !"PIC Level", i32 2}
!42 = !{i32 7, !"uwtable", i32 2}
!43 = !{i32 1, !"MaxTLSAlign", i32 65536}
!44 = !{!45, !47, i64 16}
!45 = !{!"BucleString", !46, i64 0, !46, i64 8, !47, i64 16}
!46 = !{!"long long", !33, i64 0}
!47 = !{!"p1 omnipotent char", !48, i64 0}
!48 = !{!"any pointer", !33, i64 0}
!49 = !{!50, !46, i64 0}
!50 = !{!"BucharVariant", !46, i64 0, !33, i64 8}
!51 = !{!46, !46, i64 0}
!52 = !{!45, !46, i64 0}
!53 = distinct !{!53, !54, !55, !56, !57}
!54 = !{!"llvm.loop.mustprogress"}
!55 = !{!"llvm.loop.vectorize.width", i32 1}
!56 = !{!"llvm.loop.interleave.count", i32 1}
!57 = !{!"llvm.loop.unroll.runtime.disable"}
!58 = !{!33, !33, i64 0}
!59 = distinct !{!59, !54, !55, !56, !57}
!60 = !{!61, !48, i64 32}
!61 = !{!"BucharList", !48, i64 0, !62, i64 8, !62, i64 16, !62, i64 24, !48, i64 32}
!62 = !{!"_BitInt(64)", !33, i64 0}
!63 = !{!61, !62, i64 8}
!64 = !{!61, !62, i64 16}
!65 = !{!61, !48, i64 0}
!66 = !{!61, !62, i64 24}
!67 = !{!45, !46, i64 8}
!68 = distinct !{!68, !54, !55, !56, !57}
!69 = distinct !{!69, !54, !55, !56, !57}
!70 = !{!71, !71, i64 0}
!71 = !{!"p1 _ZTS8PoolPage", !48, i64 0}
!72 = !{!73, !74, i64 16}
!73 = !{!"PoolPage", !71, i64 0, !71, i64 8, !74, i64 16, !47, i64 24, !47, i64 32, !32, i64 40, !32, i64 44, !32, i64 48}
!74 = !{!"p1 _ZTS8PoolFree", !48, i64 0}
!75 = !{!73, !47, i64 32}
!76 = !{!73, !47, i64 24}
!77 = !{!73, !71, i64 8}
!78 = !{!73, !71, i64 0}
!79 = !{!73, !32, i64 44}
!80 = !{!73, !32, i64 48}
!81 = !{!73, !32, i64 40}
!82 = !{!83, !74, i64 0}
!83 = !{!"PoolFree", !74, i64 0}
!84 = !{!85, !71, i64 0}
!85 = !{!"PoolHeader", !71, i64 0, !46, i64 8}
!86 = !{!85, !46, i64 8}
!87 = !{!"branch_weights", !"expected", i32 2000, i32 1}
