; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.6.narrow = local_unnamed_addr global i8 0
@__bucle.src.5.fixed = local_unnamed_addr global { i32, [9 x i8] } zeroinitializer
@__bucle.src.4.name = local_unnamed_addr global ptr null
@__bucle.src.4.held = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.4.kept = global { i64, [2 x i64] } zeroinitializer
@.str.lit.31 = private unnamed_addr constant [4 x i8] c"lit\00", align 1
@.str.lit.77 = private unnamed_addr constant [4 x i8] c"dyn\00", align 1
@.str.lit.150 = private unnamed_addr constant [6 x i8] c"three\00", align 1
@.str.lit.171 = private unnamed_addr constant [6 x i8] c"owned\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.6.75, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.69 = private unnamed_addr constant [31 x i8] c"runtime error: variant holds '\00", align 1
@.str.1.70 = private unnamed_addr constant [14 x i8] c"', expected '\00", align 1
@.str.3.72 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.4.73 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.5.74 = private unnamed_addr constant [8 x i8] c"complex\00", align 1
@.str.6.75 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.7.76 = private unnamed_addr constant [10 x i8] c"<invalid>\00", align 1
@switch.table.variant_type_name = private unnamed_addr constant [4 x ptr] [ptr @.str.3.72, ptr @.str.4.73, ptr @.str.5.74, ptr @.str.6.75], align 8
@.str.88 = private unnamed_addr constant [14 x i8] c"string.concat\00", align 1
@.str.3.91 = private unnamed_addr constant [55 x i8] c"runtime error: fixed-string capacity exceeded (length=\00", align 1
@.str.4.92 = private unnamed_addr constant [12 x i8] c", capacity=\00", align 1
@.str.106 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.109 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.112 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.1.118 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.119 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.142 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.143 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.144 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.146 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str.155 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.156 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.157 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.158 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
do_release.i.i.i19:
  %0 = alloca { i64, [2 x i64] }, align 8
  %1 = alloca { i64, [2 x i64] }, align 8
  %2 = alloca { i64, [2 x i64] }, align 8
  %3 = alloca { i64, [2 x i64] }, align 8
  %4 = alloca { i64, [2 x i64] }, align 8
  store ptr null, ptr @__bucle.src.4.name, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.held, i8 0, i64 24, i1 false)
  %5 = alloca { i64, [2 x i64] }, align 8
  %6 = alloca { i64, [2 x i64] }, align 8
  %7 = alloca { i64, [2 x i64] }, align 8
  %8 = alloca { i64, [2 x i64] }, align 8
  %9 = alloca { i64, [2 x i64] }, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.kept, i8 0, i64 24, i1 false)
  %10 = alloca { i64, [2 x i64] }, align 8
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false)
  store i64 7, ptr %11, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %2)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %13, align 8
  store i64 1, ptr %3, align 8
  store double 2.500000e+00, ptr %12, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %3)
  %14 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %16, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.31, i64 3, i1 false)
  %17 = load ptr, ptr %15, align 8, !tbaa !42
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 3
  store i8 0, ptr %18, align 1, !tbaa !47
  store i64 3, ptr %14, align 8, !tbaa !48
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %20, align 8
  store i64 3, ptr %4, align 8
  %hdr.i = getelementptr i8, ptr %14, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %21 = add i64 %rc.i, 1
  store i64 %21, ptr %hdr.i, align 8
  store ptr %14, ptr %19, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %4)
  %rc.i.i5.i21 = load i64, ptr %hdr.i, align 8
  %rc1.i.i.i22 = add i64 %rc.i.i5.i21, -1
  store i64 %rc1.i.i.i22, ptr %hdr.i, align 8
  %22 = icmp eq i64 %rc1.i.i.i22, 0
  br i1 %22, label %do_free.i.i.i23, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit35

do_free.i.i.i23:                                  ; preds = %do_release.i.i.i19
  %tidp.i.i.i24 = getelementptr i8, ptr %14, i64 -8
  %tid.i.i.i25 = load i32, ptr %tidp.i.i.i24, align 4
  %23 = add i32 %tid.i.i.i25, -1
  %24 = icmp ult i32 %23, 63
  br i1 %24, label %lookup_desc.i.i.i27, label %skip_dtor.i.i.i26

lookup_desc.i.i.i27:                              ; preds = %do_free.i.i.i23
  %idx.i.i.i28 = zext nneg i32 %tid.i.i.i25 to i64
  %slot.i.i.i29 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i28
  %desc.i.i.i30 = load ptr, ptr %slot.i.i.i29, align 8
  %25 = icmp eq ptr %desc.i.i.i30, null
  br i1 %25, label %skip_dtor.i.i.i26, label %read_dtor.i.i.i31

read_dtor.i.i.i31:                                ; preds = %lookup_desc.i.i.i27
  %dtorp.i.i.i32 = getelementptr inbounds nuw i8, ptr %desc.i.i.i30, i64 16
  %dtor.i.i.i33 = load ptr, ptr %dtorp.i.i.i32, align 8
  %26 = icmp eq ptr %dtor.i.i.i33, null
  br i1 %26, label %skip_dtor.i.i.i26, label %call_dtor.i.i.i34

call_dtor.i.i.i34:                                ; preds = %read_dtor.i.i.i31
  tail call void %dtor.i.i.i33(ptr nonnull %14) #29
  br label %skip_dtor.i.i.i26

skip_dtor.i.i.i26:                                ; preds = %call_dtor.i.i.i34, %read_dtor.i.i.i31, %lookup_desc.i.i.i27, %do_free.i.i.i23
  tail call void @bucle_pool_free(ptr %hdr.i)
  %rc.i37.pre = load i64, ptr %hdr.i, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit35

__arc_elem_witness_tagged_union_int_float_complex_string.exit35: ; preds = %do_release.i.i.i19, %skip_dtor.i.i.i26
  %rc.i37 = phi i64 [ %rc1.i.i.i22, %do_release.i.i.i19 ], [ %rc.i37.pre, %skip_dtor.i.i.i26 ]
  %rc1.i = add i64 %rc.i37, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %27 = icmp eq i64 %rc1.i, 0
  br i1 %27, label %do_free.i, label %do_release.i.i.i72

do_free.i:                                        ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit35
  %tidp.i = getelementptr i8, ptr %14, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %28 = add i32 %tid.i, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %30 = icmp eq ptr %desc.i, null
  br i1 %30, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %31 = icmp eq ptr %dtor.i, null
  br i1 %31, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %14)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %do_release.i.i.i72

do_release.i.i.i72:                               ; preds = %skip_dtor.i, %__arc_elem_witness_tagged_union_int_float_complex_string.exit35
  store i8 5, ptr @__bucle.src.6.narrow, align 1
  store i32 7891302, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), align 4
  store i32 3, ptr @__bucle.src.5.fixed, align 8, !tbaa !29
  %32 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 3)
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 16
  %34 = load ptr, ptr %33, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %34, ptr noundef nonnull align 1 dereferenceable(3) @.str.lit.77, i64 3, i1 false)
  %35 = load ptr, ptr %33, align 8, !tbaa !42
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 3
  store i8 0, ptr %36, align 1, !tbaa !47
  store i64 3, ptr %32, align 8, !tbaa !48
  store ptr %32, ptr @__bucle.src.4.name, align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.held, i64 16), align 16
  store i64 1, ptr @__bucle.src.4.held, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.held, i64 8), align 8
  %37 = load i8, ptr @__bucle.src.6.narrow, align 1
  %38 = sext i8 %37 to i64
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  store i64 %38, ptr %39, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %5)
  %40 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 2, ptr %6, align 8
  store <2 x double> <double 1.000000e+00, double -2.000000e+00>, ptr %40, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %6)
  %41 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %42 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store i64 0, ptr %42, align 8
  store i64 3, ptr %7, align 8
  %43 = load i32, ptr @__bucle.src.5.fixed, align 8, !tbaa !29
  %44 = zext i32 %43 to i64
  %45 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %44)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %47, ptr nonnull readonly align 4 getelementptr inbounds nuw (i8, ptr @__bucle.src.5.fixed, i64 4), i64 %44, i1 false)
  %48 = load ptr, ptr %46, align 8, !tbaa !42
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 %44
  store i8 0, ptr %49, align 1, !tbaa !47
  store i64 %44, ptr %45, align 8, !tbaa !48
  store ptr %45, ptr %41, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %7)
  %hdr.i.i4.i73 = getelementptr i8, ptr %45, i64 -16
  %rc.i.i5.i74 = load i64, ptr %hdr.i.i4.i73, align 8
  %rc1.i.i.i75 = add i64 %rc.i.i5.i74, -1
  store i64 %rc1.i.i.i75, ptr %hdr.i.i4.i73, align 8
  %50 = icmp eq i64 %rc1.i.i.i75, 0
  br i1 %50, label %do_free.i.i.i76, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit88

do_free.i.i.i76:                                  ; preds = %do_release.i.i.i72
  %tidp.i.i.i77 = getelementptr i8, ptr %45, i64 -8
  %tid.i.i.i78 = load i32, ptr %tidp.i.i.i77, align 4
  %51 = add i32 %tid.i.i.i78, -1
  %52 = icmp ult i32 %51, 63
  br i1 %52, label %lookup_desc.i.i.i80, label %skip_dtor.i.i.i79

lookup_desc.i.i.i80:                              ; preds = %do_free.i.i.i76
  %idx.i.i.i81 = zext nneg i32 %tid.i.i.i78 to i64
  %slot.i.i.i82 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i81
  %desc.i.i.i83 = load ptr, ptr %slot.i.i.i82, align 8
  %53 = icmp eq ptr %desc.i.i.i83, null
  br i1 %53, label %skip_dtor.i.i.i79, label %read_dtor.i.i.i84

read_dtor.i.i.i84:                                ; preds = %lookup_desc.i.i.i80
  %dtorp.i.i.i85 = getelementptr inbounds nuw i8, ptr %desc.i.i.i83, i64 16
  %dtor.i.i.i86 = load ptr, ptr %dtorp.i.i.i85, align 8
  %54 = icmp eq ptr %dtor.i.i.i86, null
  br i1 %54, label %skip_dtor.i.i.i79, label %call_dtor.i.i.i87

call_dtor.i.i.i87:                                ; preds = %read_dtor.i.i.i84
  tail call void %dtor.i.i.i86(ptr nonnull %45) #29
  br label %skip_dtor.i.i.i79

skip_dtor.i.i.i79:                                ; preds = %call_dtor.i.i.i87, %read_dtor.i.i.i84, %lookup_desc.i.i.i80, %do_free.i.i.i76
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i73)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit88

__arc_elem_witness_tagged_union_int_float_complex_string.exit88: ; preds = %do_release.i.i.i72, %skip_dtor.i.i.i79
  %55 = load ptr, ptr @__bucle.src.4.name, align 8
  %56 = getelementptr inbounds nuw i8, ptr %8, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %56, i8 0, i64 16, i1 false)
  store i64 3, ptr %8, align 8
  %57 = icmp eq ptr %55, null
  br i1 %57, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit107.critedge, label %do_retain.i

do_retain.i:                                      ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit88
  %hdr.i89 = getelementptr i8, ptr %55, i64 -16
  %rc.i90 = load i64, ptr %hdr.i89, align 4
  %58 = add i64 %rc.i90, 1
  store i64 %58, ptr %hdr.i89, align 4
  store ptr %55, ptr %56, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %8)
  %rc.i.i5.i93 = load i64, ptr %hdr.i89, align 4
  %rc1.i.i.i94 = add i64 %rc.i.i5.i93, -1
  store i64 %rc1.i.i.i94, ptr %hdr.i89, align 4
  %59 = icmp eq i64 %rc1.i.i.i94, 0
  br i1 %59, label %do_free.i.i.i95, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit107

do_free.i.i.i95:                                  ; preds = %do_retain.i
  %tidp.i.i.i96 = getelementptr i8, ptr %55, i64 -8
  %tid.i.i.i97 = load i32, ptr %tidp.i.i.i96, align 4
  %60 = add i32 %tid.i.i.i97, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i.i.i99, label %skip_dtor.i.i.i98

lookup_desc.i.i.i99:                              ; preds = %do_free.i.i.i95
  %idx.i.i.i100 = zext nneg i32 %tid.i.i.i97 to i64
  %slot.i.i.i101 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i100
  %desc.i.i.i102 = load ptr, ptr %slot.i.i.i101, align 8
  %62 = icmp eq ptr %desc.i.i.i102, null
  br i1 %62, label %skip_dtor.i.i.i98, label %read_dtor.i.i.i103

read_dtor.i.i.i103:                               ; preds = %lookup_desc.i.i.i99
  %dtorp.i.i.i104 = getelementptr inbounds nuw i8, ptr %desc.i.i.i102, i64 16
  %dtor.i.i.i105 = load ptr, ptr %dtorp.i.i.i104, align 8
  %63 = icmp eq ptr %dtor.i.i.i105, null
  br i1 %63, label %skip_dtor.i.i.i98, label %call_dtor.i.i.i106

call_dtor.i.i.i106:                               ; preds = %read_dtor.i.i.i103
  tail call void %dtor.i.i.i105(ptr nonnull %55) #29
  br label %skip_dtor.i.i.i98

skip_dtor.i.i.i98:                                ; preds = %call_dtor.i.i.i106, %read_dtor.i.i.i103, %lookup_desc.i.i.i99, %do_free.i.i.i95
  tail call void @bucle_pool_free(ptr %hdr.i89)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit107

__arc_elem_witness_tagged_union_int_float_complex_string.exit107.critedge: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit88
  call fastcc void @__bucle.src.8.describe(ptr nonnull %8)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit107

__arc_elem_witness_tagged_union_int_float_complex_string.exit107: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit107.critedge, %do_retain.i, %skip_dtor.i.i.i98
  %64 = load ptr, ptr @__bucle.src.4.name, align 8
  %65 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 1)
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 16
  %67 = load ptr, ptr %66, align 8, !tbaa !42
  store i8 33, ptr %67, align 1
  %68 = load ptr, ptr %66, align 8, !tbaa !42
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 1
  store i8 0, ptr %69, align 1, !tbaa !47
  store i64 1, ptr %65, align 8, !tbaa !48
  %70 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %71 = load ptr, ptr %70, align 8, !tbaa !42
  %72 = load i64, ptr %64, align 8, !tbaa !48
  %73 = load ptr, ptr %66, align 8, !tbaa !42
  %74 = add i64 %72, 1
  %75 = add i64 %72, 2
  %76 = icmp slt i64 %75, 0
  br i1 %76, label %77, label %78

77:                                               ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit107
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.88, i64 noundef %75) #29
  unreachable

78:                                               ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit107
  %79 = tail call i64 @llvm.umax.i64(i64 %75, i64 1)
  %80 = tail call ptr @bucle_pool_malloc(i64 noundef %79) #30
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %do_release.i.i.i111

82:                                               ; preds = %78
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.88) #29
  unreachable

do_release.i.i.i111:                              ; preds = %78
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %80, ptr readonly align 1 %71, i64 %72, i1 false)
  %83 = getelementptr inbounds i8, ptr %80, i64 %72
  %84 = load i8, ptr %73, align 1
  store i8 %84, ptr %83, align 1
  %85 = getelementptr inbounds i8, ptr %80, i64 %74
  store i8 0, ptr %85, align 1, !tbaa !47
  %86 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %74)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %88 = load ptr, ptr %87, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %88, ptr nonnull readonly align 1 %80, i64 %74, i1 false)
  %89 = load ptr, ptr %87, align 8, !tbaa !42
  %90 = getelementptr inbounds i8, ptr %89, i64 %74
  store i8 0, ptr %90, align 1, !tbaa !47
  store i64 %74, ptr %86, align 8, !tbaa !48
  tail call void @bucle_pool_free(ptr noundef nonnull %80)
  %91 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %92 = getelementptr inbounds nuw i8, ptr %9, i64 16
  store i64 0, ptr %92, align 8
  store i64 3, ptr %9, align 8
  %hdr.i109 = getelementptr i8, ptr %86, i64 -16
  %rc.i110 = load i64, ptr %hdr.i109, align 8
  %93 = add i64 %rc.i110, 1
  store i64 %93, ptr %hdr.i109, align 8
  store ptr %86, ptr %91, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %9)
  %rc.i.i5.i113 = load i64, ptr %hdr.i109, align 8
  %rc1.i.i.i114 = add i64 %rc.i.i5.i113, -1
  store i64 %rc1.i.i.i114, ptr %hdr.i109, align 8
  %94 = icmp eq i64 %rc1.i.i.i114, 0
  br i1 %94, label %do_free.i.i.i115, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit127

do_free.i.i.i115:                                 ; preds = %do_release.i.i.i111
  %tidp.i.i.i116 = getelementptr i8, ptr %86, i64 -8
  %tid.i.i.i117 = load i32, ptr %tidp.i.i.i116, align 4
  %95 = add i32 %tid.i.i.i117, -1
  %96 = icmp ult i32 %95, 63
  br i1 %96, label %lookup_desc.i.i.i119, label %skip_dtor.i.i.i118

lookup_desc.i.i.i119:                             ; preds = %do_free.i.i.i115
  %idx.i.i.i120 = zext nneg i32 %tid.i.i.i117 to i64
  %slot.i.i.i121 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i120
  %desc.i.i.i122 = load ptr, ptr %slot.i.i.i121, align 8
  %97 = icmp eq ptr %desc.i.i.i122, null
  br i1 %97, label %skip_dtor.i.i.i118, label %read_dtor.i.i.i123

read_dtor.i.i.i123:                               ; preds = %lookup_desc.i.i.i119
  %dtorp.i.i.i124 = getelementptr inbounds nuw i8, ptr %desc.i.i.i122, i64 16
  %dtor.i.i.i125 = load ptr, ptr %dtorp.i.i.i124, align 8
  %98 = icmp eq ptr %dtor.i.i.i125, null
  br i1 %98, label %skip_dtor.i.i.i118, label %call_dtor.i.i.i126

call_dtor.i.i.i126:                               ; preds = %read_dtor.i.i.i123
  tail call void %dtor.i.i.i125(ptr nonnull %86) #29
  br label %skip_dtor.i.i.i118

skip_dtor.i.i.i118:                               ; preds = %call_dtor.i.i.i126, %read_dtor.i.i.i123, %lookup_desc.i.i.i119, %do_free.i.i.i115
  tail call void @bucle_pool_free(ptr %hdr.i109)
  %rc.i129.pre = load i64, ptr %hdr.i109, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit127

__arc_elem_witness_tagged_union_int_float_complex_string.exit127: ; preds = %do_release.i.i.i111, %skip_dtor.i.i.i118
  %rc.i129 = phi i64 [ %rc1.i.i.i114, %do_release.i.i.i111 ], [ %rc.i129.pre, %skip_dtor.i.i.i118 ]
  %rc1.i130 = add i64 %rc.i129, -1
  store i64 %rc1.i130, ptr %hdr.i109, align 4
  %99 = icmp eq i64 %rc1.i130, 0
  br i1 %99, label %do_free.i131, label %bucle_arc_release.exit143

do_free.i131:                                     ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit127
  %tidp.i132 = getelementptr i8, ptr %86, i64 -8
  %tid.i133 = load i32, ptr %tidp.i132, align 4
  %100 = add i32 %tid.i133, -1
  %101 = icmp ult i32 %100, 63
  br i1 %101, label %lookup_desc.i135, label %skip_dtor.i134

lookup_desc.i135:                                 ; preds = %do_free.i131
  %idx.i136 = zext nneg i32 %tid.i133 to i64
  %slot.i137 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i136
  %desc.i138 = load ptr, ptr %slot.i137, align 8
  %102 = icmp eq ptr %desc.i138, null
  br i1 %102, label %skip_dtor.i134, label %read_dtor.i139

read_dtor.i139:                                   ; preds = %lookup_desc.i135
  %dtorp.i140 = getelementptr inbounds nuw i8, ptr %desc.i138, i64 16
  %dtor.i141 = load ptr, ptr %dtorp.i140, align 8
  %103 = icmp eq ptr %dtor.i141, null
  br i1 %103, label %skip_dtor.i134, label %call_dtor.i142

call_dtor.i142:                                   ; preds = %read_dtor.i139
  tail call void %dtor.i141(ptr nonnull %86)
  br label %skip_dtor.i134

skip_dtor.i134:                                   ; preds = %call_dtor.i142, %read_dtor.i139, %lookup_desc.i135, %do_free.i131
  tail call void @bucle_pool_free(ptr %hdr.i109)
  br label %bucle_arc_release.exit143

bucle_arc_release.exit143:                        ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit127, %skip_dtor.i134
  %hdr.i144 = getelementptr i8, ptr %65, i64 -16
  %rc.i145 = load i64, ptr %hdr.i144, align 4
  %rc1.i146 = add i64 %rc.i145, -1
  store i64 %rc1.i146, ptr %hdr.i144, align 4
  %104 = icmp eq i64 %rc1.i146, 0
  br i1 %104, label %do_free.i147, label %do_release.i.i.i17.i

do_free.i147:                                     ; preds = %bucle_arc_release.exit143
  %tidp.i148 = getelementptr i8, ptr %65, i64 -8
  %tid.i149 = load i32, ptr %tidp.i148, align 4
  %105 = add i32 %tid.i149, -1
  %106 = icmp ult i32 %105, 63
  br i1 %106, label %lookup_desc.i151, label %skip_dtor.i150

lookup_desc.i151:                                 ; preds = %do_free.i147
  %idx.i152 = zext nneg i32 %tid.i149 to i64
  %slot.i153 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i152
  %desc.i154 = load ptr, ptr %slot.i153, align 8
  %107 = icmp eq ptr %desc.i154, null
  br i1 %107, label %skip_dtor.i150, label %read_dtor.i155

read_dtor.i155:                                   ; preds = %lookup_desc.i151
  %dtorp.i156 = getelementptr inbounds nuw i8, ptr %desc.i154, i64 16
  %dtor.i157 = load ptr, ptr %dtorp.i156, align 8
  %108 = icmp eq ptr %dtor.i157, null
  br i1 %108, label %skip_dtor.i150, label %call_dtor.i158

call_dtor.i158:                                   ; preds = %read_dtor.i155
  tail call void %dtor.i157(ptr nonnull %65)
  br label %skip_dtor.i150

skip_dtor.i150:                                   ; preds = %call_dtor.i158, %read_dtor.i155, %lookup_desc.i151, %do_free.i147
  tail call void @bucle_pool_free(ptr %hdr.i144)
  br label %do_release.i.i.i17.i

do_release.i.i.i17.i:                             ; preds = %skip_dtor.i150, %bucle_arc_release.exit143
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.4.held)
  %109 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 5)
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %111 = load ptr, ptr %110, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %111, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.150, i64 5, i1 false)
  %112 = load ptr, ptr %110, align 8, !tbaa !42
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 5
  store i8 0, ptr %113, align 1, !tbaa !47
  store i64 5, ptr %109, align 8, !tbaa !48
  %hdr.i161 = getelementptr i8, ptr %109, i64 -16
  %rc.i162 = load i64, ptr %hdr.i161, align 8
  %114 = ptrtoint ptr %109 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %0)
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  store i64 0, ptr %0, align 8
  %.sroa.3407.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 1, ptr %.sroa.3407.0..sroa_idx, align 8
  %.sroa.6408.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 0, ptr %.sroa.6408.0..sroa_idx, align 8
  store i64 3, ptr %1, align 8
  %.sroa.3404.0..sroa_idx = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i64 %114, ptr %.sroa.3404.0..sroa_idx, align 8
  %.sroa.6.0..sroa_idx = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 0, ptr %.sroa.6.0..sroa_idx, align 8
  %115 = add i64 %rc.i162, 2
  store i64 %115, ptr %hdr.i161, align 8
  call void @buchar_variant_print_noeol(ptr nonnull %0)
  %putchar.i.i = tail call i32 @putchar(i32 32)
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef 2) #29
  %putchar.i14.i = tail call i32 @putchar(i32 32)
  call void @buchar_variant_print_noeol(ptr nonnull %1)
  %putchar.i15.i = tail call i32 @putchar(i32 10)
  %rc.i.i5.i19.i = load i64, ptr %hdr.i161, align 8
  %rc1.i.i.i20.i = add i64 %rc.i.i5.i19.i, -1
  store i64 %rc1.i.i.i20.i, ptr %hdr.i161, align 8
  %117 = icmp eq i64 %rc1.i.i.i20.i, 0
  br i1 %117, label %do_free.i.i.i21.i, label %do_release.i.i.i163

do_free.i.i.i21.i:                                ; preds = %do_release.i.i.i17.i
  %tidp.i.i.i22.i = getelementptr i8, ptr %109, i64 -8
  %tid.i.i.i23.i = load i32, ptr %tidp.i.i.i22.i, align 4
  %118 = add i32 %tid.i.i.i23.i, -1
  %119 = icmp ult i32 %118, 63
  br i1 %119, label %lookup_desc.i.i.i25.i, label %skip_dtor.i.i.i24.i

lookup_desc.i.i.i25.i:                            ; preds = %do_free.i.i.i21.i
  %idx.i.i.i26.i = zext nneg i32 %tid.i.i.i23.i to i64
  %slot.i.i.i27.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i26.i
  %desc.i.i.i28.i = load ptr, ptr %slot.i.i.i27.i, align 8
  %120 = icmp eq ptr %desc.i.i.i28.i, null
  br i1 %120, label %skip_dtor.i.i.i24.i, label %read_dtor.i.i.i29.i

read_dtor.i.i.i29.i:                              ; preds = %lookup_desc.i.i.i25.i
  %dtorp.i.i.i30.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i28.i, i64 16
  %dtor.i.i.i31.i = load ptr, ptr %dtorp.i.i.i30.i, align 8
  %121 = icmp eq ptr %dtor.i.i.i31.i, null
  br i1 %121, label %skip_dtor.i.i.i24.i, label %call_dtor.i.i.i32.i

call_dtor.i.i.i32.i:                              ; preds = %read_dtor.i.i.i29.i
  tail call void %dtor.i.i.i31.i(ptr nonnull %109) #29
  br label %skip_dtor.i.i.i24.i

skip_dtor.i.i.i24.i:                              ; preds = %call_dtor.i.i.i32.i, %read_dtor.i.i.i29.i, %lookup_desc.i.i.i25.i, %do_free.i.i.i21.i
  tail call void @bucle_pool_free(ptr %hdr.i161)
  %rc.i.i5.i165.pre = load i64, ptr %hdr.i161, align 4
  br label %do_release.i.i.i163

do_release.i.i.i163:                              ; preds = %do_release.i.i.i17.i, %skip_dtor.i.i.i24.i
  %rc.i.i5.i165 = phi i64 [ %rc1.i.i.i20.i, %do_release.i.i.i17.i ], [ %rc.i.i5.i165.pre, %skip_dtor.i.i.i24.i ]
  call void @llvm.lifetime.end.p0(ptr nonnull %0)
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  %rc1.i.i.i166 = add i64 %rc.i.i5.i165, -1
  store i64 %rc1.i.i.i166, ptr %hdr.i161, align 4
  %122 = icmp eq i64 %rc1.i.i.i166, 0
  br i1 %122, label %do_free.i.i.i167, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit196

do_free.i.i.i167:                                 ; preds = %do_release.i.i.i163
  %tidp.i.i.i168 = getelementptr i8, ptr %109, i64 -8
  %tid.i.i.i169 = load i32, ptr %tidp.i.i.i168, align 4
  %123 = add i32 %tid.i.i.i169, -1
  %124 = icmp ult i32 %123, 63
  br i1 %124, label %lookup_desc.i.i.i171, label %skip_dtor.i.i.i170

lookup_desc.i.i.i171:                             ; preds = %do_free.i.i.i167
  %idx.i.i.i172 = zext nneg i32 %tid.i.i.i169 to i64
  %slot.i.i.i173 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i172
  %desc.i.i.i174 = load ptr, ptr %slot.i.i.i173, align 8
  %125 = icmp eq ptr %desc.i.i.i174, null
  br i1 %125, label %skip_dtor.i.i.i170, label %read_dtor.i.i.i175

read_dtor.i.i.i175:                               ; preds = %lookup_desc.i.i.i171
  %dtorp.i.i.i176 = getelementptr inbounds nuw i8, ptr %desc.i.i.i174, i64 16
  %dtor.i.i.i177 = load ptr, ptr %dtorp.i.i.i176, align 8
  %126 = icmp eq ptr %dtor.i.i.i177, null
  br i1 %126, label %skip_dtor.i.i.i170, label %call_dtor.i.i.i178

call_dtor.i.i.i178:                               ; preds = %read_dtor.i.i.i175
  tail call void %dtor.i.i.i177(ptr nonnull %109) #29
  br label %skip_dtor.i.i.i170

skip_dtor.i.i.i170:                               ; preds = %call_dtor.i.i.i178, %read_dtor.i.i.i175, %lookup_desc.i.i.i171, %do_free.i.i.i167
  tail call void @bucle_pool_free(ptr %hdr.i161)
  %rc.i198.pre = load i64, ptr %hdr.i161, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit196

__arc_elem_witness_tagged_union_int_float_complex_string.exit196: ; preds = %skip_dtor.i.i.i170, %do_release.i.i.i163
  %rc.i198 = phi i64 [ %rc.i198.pre, %skip_dtor.i.i.i170 ], [ %rc1.i.i.i166, %do_release.i.i.i163 ]
  %rc1.i199 = add i64 %rc.i198, -1
  store i64 %rc1.i199, ptr %hdr.i161, align 4
  %127 = icmp eq i64 %rc1.i199, 0
  br i1 %127, label %do_free.i200, label %do_release.i.i.i.i216

do_free.i200:                                     ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit196
  %tidp.i201 = getelementptr i8, ptr %109, i64 -8
  %tid.i202 = load i32, ptr %tidp.i201, align 4
  %128 = add i32 %tid.i202, -1
  %129 = icmp ult i32 %128, 63
  br i1 %129, label %lookup_desc.i204, label %skip_dtor.i203

lookup_desc.i204:                                 ; preds = %do_free.i200
  %idx.i205 = zext nneg i32 %tid.i202 to i64
  %slot.i206 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i205
  %desc.i207 = load ptr, ptr %slot.i206, align 8
  %130 = icmp eq ptr %desc.i207, null
  br i1 %130, label %skip_dtor.i203, label %read_dtor.i208

read_dtor.i208:                                   ; preds = %lookup_desc.i204
  %dtorp.i209 = getelementptr inbounds nuw i8, ptr %desc.i207, i64 16
  %dtor.i210 = load ptr, ptr %dtorp.i209, align 8
  %131 = icmp eq ptr %dtor.i210, null
  br i1 %131, label %skip_dtor.i203, label %call_dtor.i211

call_dtor.i211:                                   ; preds = %read_dtor.i208
  tail call void %dtor.i210(ptr nonnull %109)
  br label %skip_dtor.i203

skip_dtor.i203:                                   ; preds = %call_dtor.i211, %read_dtor.i208, %lookup_desc.i204, %do_free.i200
  tail call void @bucle_pool_free(ptr %hdr.i161)
  br label %do_release.i.i.i.i216

do_release.i.i.i.i216:                            ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit196, %skip_dtor.i203
  %132 = tail call fastcc ptr @buchar_string_alloc(i64 noundef 5)
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 16
  %134 = load ptr, ptr %133, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %134, ptr noundef nonnull align 1 dereferenceable(5) @.str.lit.171, i64 5, i1 false)
  %135 = load ptr, ptr %133, align 8, !tbaa !42
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 5
  store i8 0, ptr %136, align 1, !tbaa !47
  store i64 5, ptr %132, align 8, !tbaa !48
  %hdr.i214 = getelementptr i8, ptr %132, i64 -16
  %rc.i215 = load i64, ptr %hdr.i214, align 8
  %137 = ptrtoint ptr %132 to i64
  %138 = alloca { i64, [2 x i64] }, align 8
  %139 = add i64 %rc.i215, 2
  store i64 %139, ptr %hdr.i214, align 8
  store i64 3, ptr %138, align 8
  %.sroa.4.0..sroa_idx510.i = getelementptr inbounds nuw i8, ptr %138, i64 8
  store i64 %137, ptr %.sroa.4.0..sroa_idx510.i, align 8
  %.sroa.6.0..sroa_idx811.i = getelementptr inbounds nuw i8, ptr %138, i64 16
  store i64 0, ptr %.sroa.6.0..sroa_idx811.i, align 8
  %140 = icmp eq i64 %139, 0
  br i1 %140, label %do_free.i.i.i.i219, label %do_release.i.i.i231

do_free.i.i.i.i219:                               ; preds = %do_release.i.i.i.i216
  %tidp.i.i.i.i220 = getelementptr i8, ptr %132, i64 -8
  %tid.i.i.i.i221 = load i32, ptr %tidp.i.i.i.i220, align 4
  %141 = add i32 %tid.i.i.i.i221, -1
  %142 = icmp ult i32 %141, 63
  br i1 %142, label %lookup_desc.i.i.i.i223, label %skip_dtor.i.i.i.i222

lookup_desc.i.i.i.i223:                           ; preds = %do_free.i.i.i.i219
  %idx.i.i.i.i224 = zext nneg i32 %tid.i.i.i.i221 to i64
  %slot.i.i.i.i225 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i.i224
  %desc.i.i.i.i226 = load ptr, ptr %slot.i.i.i.i225, align 8
  %143 = icmp eq ptr %desc.i.i.i.i226, null
  br i1 %143, label %skip_dtor.i.i.i.i222, label %read_dtor.i.i.i.i227

read_dtor.i.i.i.i227:                             ; preds = %lookup_desc.i.i.i.i223
  %dtorp.i.i.i.i228 = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i226, i64 16
  %dtor.i.i.i.i229 = load ptr, ptr %dtorp.i.i.i.i228, align 8
  %144 = icmp eq ptr %dtor.i.i.i.i229, null
  br i1 %144, label %skip_dtor.i.i.i.i222, label %call_dtor.i.i.i.i230

call_dtor.i.i.i.i230:                             ; preds = %read_dtor.i.i.i.i227
  tail call void %dtor.i.i.i.i229(ptr nonnull %132) #29
  br label %skip_dtor.i.i.i.i222

skip_dtor.i.i.i.i222:                             ; preds = %call_dtor.i.i.i.i230, %read_dtor.i.i.i.i227, %lookup_desc.i.i.i.i223, %do_free.i.i.i.i219
  tail call void @bucle_pool_free(ptr %hdr.i214)
  br label %do_release.i.i.i231

do_release.i.i.i231:                              ; preds = %do_release.i.i.i.i216, %skip_dtor.i.i.i.i222
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.kept, ptr noundef nonnull align 8 dereferenceable(24) %138, i64 24, i1 false)
  %rc.i.i5.i233 = load i64, ptr %hdr.i214, align 4
  %rc1.i.i.i234 = add i64 %rc.i.i5.i233, -1
  store i64 %rc1.i.i.i234, ptr %hdr.i214, align 4
  %145 = icmp eq i64 %rc1.i.i.i234, 0
  br i1 %145, label %do_free.i.i.i235, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit247

do_free.i.i.i235:                                 ; preds = %do_release.i.i.i231
  %tidp.i.i.i236 = getelementptr i8, ptr %132, i64 -8
  %tid.i.i.i237 = load i32, ptr %tidp.i.i.i236, align 4
  %146 = add i32 %tid.i.i.i237, -1
  %147 = icmp ult i32 %146, 63
  br i1 %147, label %lookup_desc.i.i.i239, label %skip_dtor.i.i.i238

lookup_desc.i.i.i239:                             ; preds = %do_free.i.i.i235
  %idx.i.i.i240 = zext nneg i32 %tid.i.i.i237 to i64
  %slot.i.i.i241 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i240
  %desc.i.i.i242 = load ptr, ptr %slot.i.i.i241, align 8
  %148 = icmp eq ptr %desc.i.i.i242, null
  br i1 %148, label %skip_dtor.i.i.i238, label %read_dtor.i.i.i243

read_dtor.i.i.i243:                               ; preds = %lookup_desc.i.i.i239
  %dtorp.i.i.i244 = getelementptr inbounds nuw i8, ptr %desc.i.i.i242, i64 16
  %dtor.i.i.i245 = load ptr, ptr %dtorp.i.i.i244, align 8
  %149 = icmp eq ptr %dtor.i.i.i245, null
  br i1 %149, label %skip_dtor.i.i.i238, label %call_dtor.i.i.i246

call_dtor.i.i.i246:                               ; preds = %read_dtor.i.i.i243
  tail call void %dtor.i.i.i245(ptr nonnull %132) #29
  br label %skip_dtor.i.i.i238

skip_dtor.i.i.i238:                               ; preds = %call_dtor.i.i.i246, %read_dtor.i.i.i243, %lookup_desc.i.i.i239, %do_free.i.i.i235
  tail call void @bucle_pool_free(ptr %hdr.i214)
  %rc.i249.pre = load i64, ptr %hdr.i214, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit247

__arc_elem_witness_tagged_union_int_float_complex_string.exit247: ; preds = %do_release.i.i.i231, %skip_dtor.i.i.i238
  %rc.i249 = phi i64 [ %rc1.i.i.i234, %do_release.i.i.i231 ], [ %rc.i249.pre, %skip_dtor.i.i.i238 ]
  %rc1.i250 = add i64 %rc.i249, -1
  store i64 %rc1.i250, ptr %hdr.i214, align 4
  %150 = icmp eq i64 %rc1.i250, 0
  br i1 %150, label %do_free.i251, label %__bucle.src.4.keep.exit293

do_free.i251:                                     ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit247
  %tidp.i252 = getelementptr i8, ptr %132, i64 -8
  %tid.i253 = load i32, ptr %tidp.i252, align 4
  %151 = add i32 %tid.i253, -1
  %152 = icmp ult i32 %151, 63
  br i1 %152, label %lookup_desc.i255, label %skip_dtor.i254

lookup_desc.i255:                                 ; preds = %do_free.i251
  %idx.i256 = zext nneg i32 %tid.i253 to i64
  %slot.i257 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i256
  %desc.i258 = load ptr, ptr %slot.i257, align 8
  %153 = icmp eq ptr %desc.i258, null
  br i1 %153, label %skip_dtor.i254, label %read_dtor.i259

read_dtor.i259:                                   ; preds = %lookup_desc.i255
  %dtorp.i260 = getelementptr inbounds nuw i8, ptr %desc.i258, i64 16
  %dtor.i261 = load ptr, ptr %dtorp.i260, align 8
  %154 = icmp eq ptr %dtor.i261, null
  br i1 %154, label %skip_dtor.i254, label %call_dtor.i262

call_dtor.i262:                                   ; preds = %read_dtor.i259
  tail call void %dtor.i261(ptr nonnull %132)
  br label %skip_dtor.i254

skip_dtor.i254:                                   ; preds = %call_dtor.i262, %read_dtor.i259, %lookup_desc.i255, %do_free.i251
  tail call void @bucle_pool_free(ptr %hdr.i214)
  br label %__bucle.src.4.keep.exit293

__bucle.src.4.keep.exit293:                       ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit247, %skip_dtor.i254
  %155 = alloca { i64, [2 x i64] }, align 8
  %.sroa.4.0..sroa_idx5.i270 = getelementptr inbounds nuw i8, ptr %155, i64 8
  store i64 0, ptr %155, align 8
  store i64 9, ptr %.sroa.4.0..sroa_idx5.i270, align 8
  %.sroa.6.0..sroa_idx8.i271 = getelementptr inbounds nuw i8, ptr %155, i64 16
  store i64 0, ptr %.sroa.6.0..sroa_idx8.i271, align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.kept)
  %putchar.i = tail call i32 @putchar(i32 32)
  call void @buchar_variant_print_noeol(ptr nonnull %155)
  %putchar.i294 = tail call i32 @putchar(i32 10)
  %156 = getelementptr inbounds nuw i8, ptr %10, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, i8 0, i64 24, i1 false)
  store i64 42, ptr %156, align 8
  call fastcc void @__bucle.src.8.describe(ptr nonnull %10)
  %157 = load ptr, ptr @__bucle.src.4.name, align 8
  %158 = icmp eq ptr %157, null
  br i1 %158, label %bucle_arc_release.exit361, label %do_release.i

do_release.i:                                     ; preds = %__bucle.src.4.keep.exit293
  %hdr.i346 = getelementptr i8, ptr %157, i64 -16
  %rc.i347 = load i64, ptr %hdr.i346, align 4
  %rc1.i348 = add i64 %rc.i347, -1
  store i64 %rc1.i348, ptr %hdr.i346, align 4
  %159 = icmp eq i64 %rc1.i348, 0
  br i1 %159, label %do_free.i349, label %bucle_arc_release.exit361

do_free.i349:                                     ; preds = %do_release.i
  %tidp.i350 = getelementptr i8, ptr %157, i64 -8
  %tid.i351 = load i32, ptr %tidp.i350, align 4
  %160 = add i32 %tid.i351, -1
  %161 = icmp ult i32 %160, 63
  br i1 %161, label %lookup_desc.i353, label %skip_dtor.i352

lookup_desc.i353:                                 ; preds = %do_free.i349
  %idx.i354 = zext nneg i32 %tid.i351 to i64
  %slot.i355 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i354
  %desc.i356 = load ptr, ptr %slot.i355, align 8
  %162 = icmp eq ptr %desc.i356, null
  br i1 %162, label %skip_dtor.i352, label %read_dtor.i357

read_dtor.i357:                                   ; preds = %lookup_desc.i353
  %dtorp.i358 = getelementptr inbounds nuw i8, ptr %desc.i356, i64 16
  %dtor.i359 = load ptr, ptr %dtorp.i358, align 8
  %163 = icmp eq ptr %dtor.i359, null
  br i1 %163, label %skip_dtor.i352, label %call_dtor.i360

call_dtor.i360:                                   ; preds = %read_dtor.i357
  tail call void %dtor.i359(ptr nonnull %157)
  br label %skip_dtor.i352

skip_dtor.i352:                                   ; preds = %call_dtor.i360, %read_dtor.i357, %lookup_desc.i353, %do_free.i349
  tail call void @bucle_pool_free(ptr %hdr.i346)
  br label %bucle_arc_release.exit361

bucle_arc_release.exit361:                        ; preds = %__bucle.src.4.keep.exit293, %do_release.i, %skip_dtor.i352
  %164 = load i64, ptr @__bucle.src.4.held, align 16, !tbaa !49
  %165 = icmp eq i64 %164, 3
  br i1 %165, label %166, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit378

166:                                              ; preds = %bucle_arc_release.exit361
  %167 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.held, i64 8), align 8, !tbaa !51
  %168 = inttoptr i64 %167 to ptr
  %169 = icmp eq i64 %167, 0
  br i1 %169, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit378, label %do_release.i.i.i362

do_release.i.i.i362:                              ; preds = %166
  %hdr.i.i4.i363 = getelementptr i8, ptr %168, i64 -16
  %rc.i.i5.i364 = load i64, ptr %hdr.i.i4.i363, align 4
  %rc1.i.i.i365 = add i64 %rc.i.i5.i364, -1
  store i64 %rc1.i.i.i365, ptr %hdr.i.i4.i363, align 4
  %170 = icmp eq i64 %rc1.i.i.i365, 0
  br i1 %170, label %do_free.i.i.i366, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit378

do_free.i.i.i366:                                 ; preds = %do_release.i.i.i362
  %tidp.i.i.i367 = getelementptr i8, ptr %168, i64 -8
  %tid.i.i.i368 = load i32, ptr %tidp.i.i.i367, align 4
  %171 = add i32 %tid.i.i.i368, -1
  %172 = icmp ult i32 %171, 63
  br i1 %172, label %lookup_desc.i.i.i370, label %skip_dtor.i.i.i369

lookup_desc.i.i.i370:                             ; preds = %do_free.i.i.i366
  %idx.i.i.i371 = zext nneg i32 %tid.i.i.i368 to i64
  %slot.i.i.i372 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i371
  %desc.i.i.i373 = load ptr, ptr %slot.i.i.i372, align 8
  %173 = icmp eq ptr %desc.i.i.i373, null
  br i1 %173, label %skip_dtor.i.i.i369, label %read_dtor.i.i.i374

read_dtor.i.i.i374:                               ; preds = %lookup_desc.i.i.i370
  %dtorp.i.i.i375 = getelementptr inbounds nuw i8, ptr %desc.i.i.i373, i64 16
  %dtor.i.i.i376 = load ptr, ptr %dtorp.i.i.i375, align 8
  %174 = icmp eq ptr %dtor.i.i.i376, null
  br i1 %174, label %skip_dtor.i.i.i369, label %call_dtor.i.i.i377

call_dtor.i.i.i377:                               ; preds = %read_dtor.i.i.i374
  tail call void %dtor.i.i.i376(ptr nonnull %168) #29
  br label %skip_dtor.i.i.i369

skip_dtor.i.i.i369:                               ; preds = %call_dtor.i.i.i377, %read_dtor.i.i.i374, %lookup_desc.i.i.i370, %do_free.i.i.i366
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i363)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit378

__arc_elem_witness_tagged_union_int_float_complex_string.exit378: ; preds = %bucle_arc_release.exit361, %166, %do_release.i.i.i362, %skip_dtor.i.i.i369
  %175 = load i64, ptr @__bucle.src.4.kept, align 16, !tbaa !49
  %176 = icmp eq i64 %175, 3
  br i1 %176, label %177, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit395

177:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit378
  %178 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.kept, i64 8), align 8, !tbaa !51
  %179 = inttoptr i64 %178 to ptr
  %180 = icmp eq i64 %178, 0
  br i1 %180, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit395, label %do_release.i.i.i379

do_release.i.i.i379:                              ; preds = %177
  %hdr.i.i4.i380 = getelementptr i8, ptr %179, i64 -16
  %rc.i.i5.i381 = load i64, ptr %hdr.i.i4.i380, align 4
  %rc1.i.i.i382 = add i64 %rc.i.i5.i381, -1
  store i64 %rc1.i.i.i382, ptr %hdr.i.i4.i380, align 4
  %181 = icmp eq i64 %rc1.i.i.i382, 0
  br i1 %181, label %do_free.i.i.i383, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit395

do_free.i.i.i383:                                 ; preds = %do_release.i.i.i379
  %tidp.i.i.i384 = getelementptr i8, ptr %179, i64 -8
  %tid.i.i.i385 = load i32, ptr %tidp.i.i.i384, align 4
  %182 = add i32 %tid.i.i.i385, -1
  %183 = icmp ult i32 %182, 63
  br i1 %183, label %lookup_desc.i.i.i387, label %skip_dtor.i.i.i386

lookup_desc.i.i.i387:                             ; preds = %do_free.i.i.i383
  %idx.i.i.i388 = zext nneg i32 %tid.i.i.i385 to i64
  %slot.i.i.i389 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i388
  %desc.i.i.i390 = load ptr, ptr %slot.i.i.i389, align 8
  %184 = icmp eq ptr %desc.i.i.i390, null
  br i1 %184, label %skip_dtor.i.i.i386, label %read_dtor.i.i.i391

read_dtor.i.i.i391:                               ; preds = %lookup_desc.i.i.i387
  %dtorp.i.i.i392 = getelementptr inbounds nuw i8, ptr %desc.i.i.i390, i64 16
  %dtor.i.i.i393 = load ptr, ptr %dtorp.i.i.i392, align 8
  %185 = icmp eq ptr %dtor.i.i.i393, null
  br i1 %185, label %skip_dtor.i.i.i386, label %call_dtor.i.i.i394

call_dtor.i.i.i394:                               ; preds = %read_dtor.i.i.i391
  tail call void %dtor.i.i.i393(ptr nonnull %179) #29
  br label %skip_dtor.i.i.i386

skip_dtor.i.i.i386:                               ; preds = %call_dtor.i.i.i394, %read_dtor.i.i.i391, %lookup_desc.i.i.i387, %do_free.i.i.i383
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i380)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit395

__arc_elem_witness_tagged_union_int_float_complex_string.exit395: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit378, %177, %do_release.i.i.i379, %skip_dtor.i.i.i386
  ret i64 0
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.8.describe(ptr readonly captures(none) %0) unnamed_addr #0 {
entry:
  %1 = alloca { i64, [2 x i64] }, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 1 dereferenceable(24) %0, i64 24, i1 false)
  %2 = load i64, ptr %1, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

4:                                                ; preds = %entry
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit.thread, label %do_retain.i.i1.i

do_retain.i.i1.i:                                 ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i.i2.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %9 = add i64 %rc.i.i3.i, 1
  store i64 %9, ptr %hdr.i.i2.i, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit.thread

__arc_elem_witness_tagged_union_int_float_complex_string.exit: ; preds = %entry
  %10 = icmp ult i64 %2, 4
  br i1 %10, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit.thread, label %buchar_variant_typename.exit

__arc_elem_witness_tagged_union_int_float_complex_string.exit.thread: ; preds = %do_retain.i.i1.i, %4, %__arc_elem_witness_tagged_union_int_float_complex_string.exit
  %11 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %2
  %12 = load ptr, ptr %11, align 8
  br label %buchar_variant_typename.exit

buchar_variant_typename.exit:                     ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit, %__arc_elem_witness_tagged_union_int_float_complex_string.exit.thread
  %13 = phi ptr [ %12, %__arc_elem_witness_tagged_union_int_float_complex_string.exit.thread ], [ @.str.7.76, %__arc_elem_witness_tagged_union_int_float_complex_string.exit ]
  %14 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %13)
  %15 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %14)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %17 = load ptr, ptr %16, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %17, ptr nonnull readonly align 1 %13, i64 %14, i1 false)
  %18 = load ptr, ptr %16, align 8, !tbaa !42
  %19 = getelementptr inbounds i8, ptr %18, i64 %14
  store i8 0, ptr %19, align 1, !tbaa !47
  store i64 %14, ptr %15, align 8, !tbaa !48
  call void @buchar_variant_print_noeol(ptr nonnull %1)
  %putchar.i = tail call i32 @putchar(i32 32)
  %20 = load ptr, ptr %16, align 8, !tbaa !42
  %21 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef %20) #29
  %putchar.i10 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %15, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %22 = icmp eq i64 %rc1.i, 0
  br i1 %22, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %buchar_variant_typename.exit
  %tidp.i = getelementptr i8, ptr %15, i64 -8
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
  tail call void %dtor.i(ptr nonnull %15)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_variant_typename.exit, %skip_dtor.i
  br i1 %3, label %27, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit11

27:                                               ; preds = %bucle_arc_release.exit
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %29 = load i64, ptr %28, align 8, !tbaa !51
  %30 = inttoptr i64 %29 to ptr
  %31 = icmp eq i64 %29, 0
  br i1 %31, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit11, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %27
  %hdr.i.i4.i = getelementptr i8, ptr %30, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %32 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %32, label %do_free.i.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit11

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %30, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %33 = add i32 %tid.i.i.i, -1
  %34 = icmp ult i32 %33, 63
  br i1 %34, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %35 = icmp eq ptr %desc.i.i.i, null
  br i1 %35, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %36 = icmp eq ptr %dtor.i.i.i, null
  br i1 %36, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %30) #29
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit11

__arc_elem_witness_tagged_union_int_float_complex_string.exit11: ; preds = %bucle_arc_release.exit, %27, %do_release.i.i.i, %skip_dtor.i.i.i
  ret void
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #3 {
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %0) #29
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #6 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.118, double noundef %0) #29
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #6 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !42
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
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #9

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #10 {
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
define internal fastcc nonnull ptr @buchar_string_alloc(i64 noundef %0) unnamed_addr #10 {
  %2 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !29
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
  store ptr @kBucharStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i, ptr @kBucharStringTypeId, align 4, !tbaa !29
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %9 = phi i32 [ %2, %1 ], [ %count.i, %bucle_arc_register_type.exit ]
  %10 = icmp ugt i64 %0, 9223372036854775750
  br i1 %10, label %11, label %12

11:                                               ; preds = %8
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.75, i64 noundef %0) #29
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.75) #29
  unreachable

23:                                               ; preds = %bucle_arc_alloc_sized.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !48
  %24 = add nsw i64 %14, -41
  %25 = getelementptr i8, ptr %hdr.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !52
  %26 = getelementptr i8, ptr %hdr.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !42
  store i8 0, ptr %26, align 8, !tbaa !47
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #11 {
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
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !42
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !47
  store i64 %1, ptr %3, align 8, !tbaa !48
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef %3) #29
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @bucle_string_arc_data(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !42
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_string_arc_length(ptr noundef readonly captures(none) %0) local_unnamed_addr #16 {
  %2 = load i64, ptr %0, align 8, !tbaa !48
  ret i64 %2
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 {
  %3 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !42
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !47
  store i64 %1, ptr %3, align 8, !tbaa !48
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_copyin(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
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
define dso_local void @buchar_variant_retain(ptr noundef readonly captures(none) %0) local_unnamed_addr #17 {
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
define dso_local void @buchar_variant_destroy(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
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
  tail call void %dtor.i(ptr nonnull %7) #29
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %4, %1
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_variant_typename(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp ult i64 %2, 4
  br i1 %3, label %4, label %7

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %2
  %6 = load ptr, ptr %5, align 8
  br label %7

7:                                                ; preds = %1, %4
  %8 = phi ptr [ %6, %4 ], [ @.str.7.76, %1 ]
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %8)
  %10 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %9)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %12, ptr nonnull readonly align 1 %8, i64 %9, i1 false)
  %13 = load ptr, ptr %11, align 8, !tbaa !42
  %14 = getelementptr inbounds i8, ptr %13, i64 %9
  store i8 0, ptr %14, align 1, !tbaa !47
  store i64 %9, ptr %10, align 8, !tbaa !48
  ret ptr %10
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_variant_print_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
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
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %5) #29
  br label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load double, ptr %8, align 1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.118, double noundef %9) #29
  br label %26

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load double, ptr %12, align 1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load double, ptr %14, align 1
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.118, double noundef %13) #29
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.119, double noundef %15) #29
  %putchar.i = tail call i32 @putchar(i32 105)
  br label %26

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !51
  %21 = inttoptr i64 %20 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !42
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef %23) #29
  br label %26

25:                                               ; preds = %1
  tail call fastcc void @buchar_variant_type_error(i64 noundef %2)
  unreachable

26:                                               ; preds = %18, %11, %7, %3
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_variant_type_error(i64 noundef %0) unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.69) #29
  %3 = icmp ult i64 %0, 4
  br i1 %3, label %4, label %variant_type_name.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %0
  %6 = load ptr, ptr %5, align 8
  br label %variant_type_name.exit

variant_type_name.exit:                           ; preds = %1, %4
  %7 = phi ptr [ %6, %4 ], [ @.str.7.76, %1 ]
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull %7) #29
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.1.70) #29
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.7.76) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.156)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bucle_fixed_string_init_literal(ptr noundef writeonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #6 {
  %5 = icmp sgt i64 %3, %1
  br i1 %5, label %6, label %7

6:                                                ; preds = %4
  tail call fastcc void @bucle_fixed_string_capacity_error(i64 noundef %3, i64 noundef %1)
  unreachable

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %9 = add i64 %3, 1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %8, ptr align 1 %2, i64 %9, i1 false)
  %10 = trunc i64 %3 to i32
  store i32 %10, ptr %0, align 4, !tbaa !29
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @bucle_fixed_string_capacity_error(i64 noundef %0, i64 noundef %1) unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.3.91) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.4.92) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.155)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_fixed_string_to_arc(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %0, align 4, !tbaa !29
  %4 = zext i32 %3 to i64
  %5 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %4)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load ptr, ptr %6, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %7, ptr nonnull readonly align 1 %2, i64 %4, i1 false)
  %8 = load ptr, ptr %6, align 8, !tbaa !42
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 %4
  store i8 0, ptr %9, align 1, !tbaa !47
  store i64 %4, ptr %5, align 8, !tbaa !48
  ret ptr %5
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_view_concat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef readonly captures(none) %2, i64 noundef %3) local_unnamed_addr #20 {
  %5 = add i64 %3, %1
  %6 = add i64 %5, 1
  %7 = icmp slt i64 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.88, i64 noundef %6) #29
  unreachable

9:                                                ; preds = %4
  %10 = tail call i64 @llvm.umax.i64(i64 %6, i64 1)
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %10) #30
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %14

13:                                               ; preds = %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.88) #29
  unreachable

14:                                               ; preds = %9
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %11, ptr align 1 %0, i64 %1, i1 false)
  %15 = getelementptr inbounds i8, ptr %11, i64 %1
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %15, ptr align 1 %2, i64 %3, i1 false)
  %16 = getelementptr inbounds i8, ptr %11, i64 %5
  store i8 0, ptr %16, align 1, !tbaa !47
  %17 = tail call fastcc ptr @buchar_string_alloc(i64 noundef %5)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %19 = load ptr, ptr %18, align 8, !tbaa !42
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %19, ptr nonnull readonly align 1 %11, i64 %5, i1 false)
  %20 = load ptr, ptr %18, align 8, !tbaa !42
  %21 = getelementptr inbounds i8, ptr %20, i64 %5
  store i8 0, ptr %21, align 1, !tbaa !47
  store i64 %5, ptr %17, align 8, !tbaa !48
  tail call void @bucle_pool_free(ptr noundef nonnull %11)
  ret ptr %17
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.106) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.156)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.2.144) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.3.109) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.112, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.157)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #6 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.118, double noundef %0) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.119, double noundef %1) #29
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #21 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !53
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !55
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !58
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !59
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !53
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !60
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !61
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !61
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !62
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !53
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !60
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !53
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !61
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !53
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !29
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #30
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !58
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !63
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !62
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !55
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !59
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !64
  store ptr %58, ptr %9, align 8, !tbaa !53
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !63
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !55
  store ptr %27, ptr %9, align 8, !tbaa !53
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !59
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !65
  store ptr %75, ptr %74, align 8, !tbaa !55
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !59
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !64
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !64
  store ptr %82, ptr %83, align 8, !tbaa !67
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #30
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !67
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !69
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #22 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !69
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !70

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.142) #32
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !67
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !55
  store ptr %15, ptr %9, align 8, !tbaa !65
  store ptr %9, ptr %14, align 8, !tbaa !55
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !64
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !64
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !62
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !53
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !55
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !59
  store i32 0, ptr %16, align 8, !tbaa !64
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !63
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !60
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !61
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !61
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !53
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !60
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !63
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !29
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !53
  store ptr %53, ptr %10, align 8, !tbaa !61
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !53
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !29
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !53
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !60
  store ptr %58, ptr %10, align 8, !tbaa !61
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !60
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !53
  store i32 1, ptr %31, align 8, !tbaa !63
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef nonnull @.str.2.144) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.146, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.158)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #24 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #33
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !69
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #25

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !69
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !70

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.143) #32
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !67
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
  %28 = load i32, ptr %27, align 4, !tbaa !62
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
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #27

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #28

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #28

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { nofree nounwind }
attributes #28 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #29 = { nounwind }
attributes #30 = { allocsize(0) }
attributes #31 = { cold noreturn nounwind }
attributes #32 = { cold noreturn }
attributes #33 = { allocsize(0,1) }
attributes #34 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26}
!llvm.ident = !{!28}
!llvm.errno.tbaa = !{!29, !33}
!llvm.module.flags = !{!37, !38, !39, !40, !41}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_string_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!26 = distinct !DICompileUnit(language: DW_LANG_C11, file: !27, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!27 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!28 = !{!"clang version 22.1.8"}
!29 = !{!30, !30, i64 0}
!30 = !{!"int", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C/C++ TBAA"}
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !{i32 2, !"Debug Info Version", i32 3}
!38 = !{i32 1, !"wchar_size", i32 2}
!39 = !{i32 8, !"PIC Level", i32 2}
!40 = !{i32 7, !"uwtable", i32 2}
!41 = !{i32 1, !"MaxTLSAlign", i32 65536}
!42 = !{!43, !45, i64 16}
!43 = !{!"BucleString", !44, i64 0, !44, i64 8, !45, i64 16}
!44 = !{!"long long", !31, i64 0}
!45 = !{!"p1 omnipotent char", !46, i64 0}
!46 = !{!"any pointer", !31, i64 0}
!47 = !{!31, !31, i64 0}
!48 = !{!43, !44, i64 0}
!49 = !{!50, !44, i64 0}
!50 = !{!"BucharVariant", !44, i64 0, !31, i64 8}
!51 = !{!44, !44, i64 0}
!52 = !{!43, !44, i64 8}
!53 = !{!54, !54, i64 0}
!54 = !{!"p1 _ZTS8PoolPage", !46, i64 0}
!55 = !{!56, !57, i64 16}
!56 = !{!"PoolPage", !54, i64 0, !54, i64 8, !57, i64 16, !45, i64 24, !45, i64 32, !30, i64 40, !30, i64 44, !30, i64 48}
!57 = !{!"p1 _ZTS8PoolFree", !46, i64 0}
!58 = !{!56, !45, i64 32}
!59 = !{!56, !45, i64 24}
!60 = !{!56, !54, i64 8}
!61 = !{!56, !54, i64 0}
!62 = !{!56, !30, i64 44}
!63 = !{!56, !30, i64 48}
!64 = !{!56, !30, i64 40}
!65 = !{!66, !57, i64 0}
!66 = !{!"PoolFree", !57, i64 0}
!67 = !{!68, !54, i64 0}
!68 = !{!"PoolHeader", !54, i64 0, !44, i64 8}
!69 = !{!68, !44, i64 8}
!70 = !{!"branch_weights", !"expected", i32 2000, i32 1}
