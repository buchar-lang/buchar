; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.a = local_unnamed_addr global ptr null
@__bucle.src.1.b = global ptr null
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.40, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.40 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@.str.2.42 = private unnamed_addr constant [16 x i8] c"dynarray index \00", align 1
@.str.3.43 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@.str.80 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.82 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.83 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.86 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.91, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.91 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.12.103 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@.str.1.123 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.124 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@str = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.128 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.129 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.1.a, align 8
  %0 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.1.b, align 8
  %1 = alloca i64, align 8
  store i64 3, ptr %0, align 8
  %2 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %0)
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store double 1.000000e+00, ptr %3, align 8
  %5 = load ptr, ptr %2, align 8, !tbaa !22
  %6 = load i64, ptr %4, align 8, !tbaa !24
  %7 = getelementptr inbounds i8, ptr %5, i64 %6
  store double 2.000000e+00, ptr %7, align 8
  %8 = load ptr, ptr %2, align 8, !tbaa !22
  %9 = load i64, ptr %4, align 8, !tbaa !24
  %10 = shl i64 %9, 1
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store double 3.000000e+00, ptr %11, align 8
  store ptr %2, ptr @__bucle.src.1.a, align 8
  store i64 3, ptr %1, align 8
  %12 = call noundef nonnull align 8 dereferenceable(48) ptr @buchar_dynarray_new_shaped(i64 1, i64 8, ptr nonnull %1)
  store ptr %12, ptr @__bucle.src.1.b, align 8
  %13 = load ptr, ptr @__bucle.src.1.a, align 8
  tail call void @__bucle.src.10.with_float(ptr %13, ptr nonnull @__bucle.src.1.b)
  %14 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 40
  %16 = load i64, ptr %15, align 8, !tbaa !24
  %17 = icmp sgt i64 %16, 0
  br i1 %17, label %buchar_dynarray_addr1.exit, label %18

18:                                               ; preds = %entry
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %16)
  unreachable

buchar_dynarray_addr1.exit:                       ; preds = %entry
  %19 = load ptr, ptr %14, align 8, !tbaa !22
  %20 = load double, ptr %19, align 8, !tbaa !29
  %.not = icmp eq i64 %16, 1
  br i1 %.not, label %21, label %buchar_dynarray_addr1.exit1

21:                                               ; preds = %buchar_dynarray_addr1.exit
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit1:                      ; preds = %buchar_dynarray_addr1.exit
  %22 = icmp samesign ugt i64 %16, 2
  br i1 %22, label %buchar_dynarray_addr1.exit2, label %23

23:                                               ; preds = %buchar_dynarray_addr1.exit1
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit2:                      ; preds = %buchar_dynarray_addr1.exit1
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 24
  %25 = load i64, ptr %24, align 8, !tbaa !24
  %26 = getelementptr inbounds i8, ptr %19, i64 %25
  %27 = load double, ptr %26, align 8, !tbaa !29
  %28 = shl i64 %25, 1
  %29 = getelementptr inbounds i8, ptr %19, i64 %28
  %30 = load double, ptr %29, align 8, !tbaa !29
  %31 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %20) #24
  %putchar.i = tail call i32 @putchar(i32 32)
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %27) #24
  %putchar.i3 = tail call i32 @putchar(i32 32)
  %33 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %30) #24
  %putchar.i4 = tail call i32 @putchar(i32 10)
  %34 = load ptr, ptr @__bucle.src.1.a, align 8
  tail call void @__bucle.src.10.with_alias(ptr %34, ptr nonnull @__bucle.src.1.b)
  %35 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 40
  %37 = load i64, ptr %36, align 8, !tbaa !24
  %38 = icmp sgt i64 %37, 0
  br i1 %38, label %buchar_dynarray_addr1.exit5, label %39

39:                                               ; preds = %buchar_dynarray_addr1.exit2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %37)
  unreachable

buchar_dynarray_addr1.exit5:                      ; preds = %buchar_dynarray_addr1.exit2
  %40 = load ptr, ptr %35, align 8, !tbaa !22
  %41 = load double, ptr %40, align 8, !tbaa !29
  %.not46 = icmp eq i64 %37, 1
  br i1 %.not46, label %42, label %buchar_dynarray_addr1.exit6

42:                                               ; preds = %buchar_dynarray_addr1.exit5
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit6:                      ; preds = %buchar_dynarray_addr1.exit5
  %43 = icmp samesign ugt i64 %37, 2
  br i1 %43, label %buchar_dynarray_addr1.exit7, label %44

44:                                               ; preds = %buchar_dynarray_addr1.exit6
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit7:                      ; preds = %buchar_dynarray_addr1.exit6
  %45 = getelementptr inbounds nuw i8, ptr %35, i64 24
  %46 = load i64, ptr %45, align 8, !tbaa !24
  %47 = getelementptr inbounds i8, ptr %40, i64 %46
  %48 = load double, ptr %47, align 8, !tbaa !29
  %49 = shl i64 %46, 1
  %50 = getelementptr inbounds i8, ptr %40, i64 %49
  %51 = load double, ptr %50, align 8, !tbaa !29
  %52 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %41) #24
  %putchar.i8 = tail call i32 @putchar(i32 32)
  %53 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %48) #24
  %putchar.i9 = tail call i32 @putchar(i32 32)
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %51) #24
  %putchar.i10 = tail call i32 @putchar(i32 10)
  %55 = load ptr, ptr @__bucle.src.1.a, align 8
  tail call void @__bucle.src.9.with_enum(ptr %55, ptr nonnull @__bucle.src.1.b)
  %56 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 40
  %58 = load i64, ptr %57, align 8, !tbaa !24
  %59 = icmp sgt i64 %58, 0
  br i1 %59, label %buchar_dynarray_addr1.exit11, label %60

60:                                               ; preds = %buchar_dynarray_addr1.exit7
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %58)
  unreachable

buchar_dynarray_addr1.exit11:                     ; preds = %buchar_dynarray_addr1.exit7
  %61 = load ptr, ptr %56, align 8, !tbaa !22
  %62 = load double, ptr %61, align 8, !tbaa !29
  %.not47 = icmp eq i64 %58, 1
  br i1 %.not47, label %63, label %buchar_dynarray_addr1.exit12

63:                                               ; preds = %buchar_dynarray_addr1.exit11
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit12:                     ; preds = %buchar_dynarray_addr1.exit11
  %64 = icmp samesign ugt i64 %58, 2
  br i1 %64, label %buchar_dynarray_addr1.exit13, label %65

65:                                               ; preds = %buchar_dynarray_addr1.exit12
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit13:                     ; preds = %buchar_dynarray_addr1.exit12
  %66 = getelementptr inbounds nuw i8, ptr %56, i64 24
  %67 = load i64, ptr %66, align 8, !tbaa !24
  %68 = getelementptr inbounds i8, ptr %61, i64 %67
  %69 = load double, ptr %68, align 8, !tbaa !29
  %70 = shl i64 %67, 1
  %71 = getelementptr inbounds i8, ptr %61, i64 %70
  %72 = load double, ptr %71, align 8, !tbaa !29
  %73 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %62) #24
  %putchar.i14 = tail call i32 @putchar(i32 32)
  %74 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %69) #24
  %putchar.i15 = tail call i32 @putchar(i32 32)
  %75 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %72) #24
  %putchar.i16 = tail call i32 @putchar(i32 10)
  %76 = load ptr, ptr @__bucle.src.1.a, align 8
  tail call void @__bucle.src.11.with_record(ptr %76, ptr nonnull @__bucle.src.1.b, ptr nonnull poison)
  %77 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 40
  %79 = load i64, ptr %78, align 8, !tbaa !24
  %80 = icmp sgt i64 %79, 0
  br i1 %80, label %buchar_dynarray_addr1.exit17, label %81

81:                                               ; preds = %buchar_dynarray_addr1.exit13
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %79)
  unreachable

buchar_dynarray_addr1.exit17:                     ; preds = %buchar_dynarray_addr1.exit13
  %82 = load ptr, ptr %77, align 8, !tbaa !22
  %83 = load double, ptr %82, align 8, !tbaa !29
  %.not48 = icmp eq i64 %79, 1
  br i1 %.not48, label %84, label %buchar_dynarray_addr1.exit18

84:                                               ; preds = %buchar_dynarray_addr1.exit17
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit18:                     ; preds = %buchar_dynarray_addr1.exit17
  %85 = icmp samesign ugt i64 %79, 2
  br i1 %85, label %buchar_dynarray_addr1.exit19, label %86

86:                                               ; preds = %buchar_dynarray_addr1.exit18
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit19:                     ; preds = %buchar_dynarray_addr1.exit18
  %87 = getelementptr inbounds nuw i8, ptr %77, i64 24
  %88 = load i64, ptr %87, align 8, !tbaa !24
  %89 = getelementptr inbounds i8, ptr %82, i64 %88
  %90 = load double, ptr %89, align 8, !tbaa !29
  %91 = shl i64 %88, 1
  %92 = getelementptr inbounds i8, ptr %82, i64 %91
  %93 = load double, ptr %92, align 8, !tbaa !29
  %94 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %83) #24
  %putchar.i20 = tail call i32 @putchar(i32 32)
  %95 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %90) #24
  %putchar.i21 = tail call i32 @putchar(i32 32)
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %93) #24
  %putchar.i22 = tail call i32 @putchar(i32 10)
  %97 = load ptr, ptr @__bucle.src.1.a, align 8
  tail call void @__bucle.src.13.with_quantity(ptr %97, ptr nonnull @__bucle.src.1.b)
  %98 = load ptr, ptr @__bucle.src.1.b, align 8, !tbaa !22, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 40
  %100 = load i64, ptr %99, align 8, !tbaa !24
  %101 = icmp sgt i64 %100, 0
  br i1 %101, label %buchar_dynarray_addr1.exit23, label %102

102:                                              ; preds = %buchar_dynarray_addr1.exit19
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 0, i64 noundef %100)
  unreachable

buchar_dynarray_addr1.exit23:                     ; preds = %buchar_dynarray_addr1.exit19
  %103 = load ptr, ptr %98, align 8, !tbaa !22
  %104 = load double, ptr %103, align 8, !tbaa !29
  %.not49 = icmp eq i64 %100, 1
  br i1 %.not49, label %105, label %buchar_dynarray_addr1.exit24

105:                                              ; preds = %buchar_dynarray_addr1.exit23
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_dynarray_addr1.exit24:                     ; preds = %buchar_dynarray_addr1.exit23
  %106 = icmp samesign ugt i64 %100, 2
  br i1 %106, label %buchar_dynarray_addr1.exit25, label %107

107:                                              ; preds = %buchar_dynarray_addr1.exit24
  tail call fastcc void @buchar_dynarray_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_dynarray_addr1.exit25:                     ; preds = %buchar_dynarray_addr1.exit24
  %108 = getelementptr inbounds nuw i8, ptr %98, i64 24
  %109 = load i64, ptr %108, align 8, !tbaa !24
  %110 = getelementptr inbounds i8, ptr %103, i64 %109
  %111 = load double, ptr %110, align 8, !tbaa !29
  %112 = shl i64 %109, 1
  %113 = getelementptr inbounds i8, ptr %103, i64 %112
  %114 = load double, ptr %113, align 8, !tbaa !29
  %115 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %104) #24
  %putchar.i26 = tail call i32 @putchar(i32 32)
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %111) #24
  %putchar.i27 = tail call i32 @putchar(i32 32)
  %117 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %114) #24
  %putchar.i28 = tail call i32 @putchar(i32 10)
  %118 = load ptr, ptr @__bucle.src.1.a, align 8
  %119 = icmp eq ptr %118, null
  br i1 %119, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_dynarray_addr1.exit25
  %hdr.i = getelementptr i8, ptr %118, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %120 = icmp eq i64 %rc1.i, 0
  br i1 %120, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %118, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %121 = add i32 %tid.i, -1
  %122 = icmp ult i32 %121, 63
  br i1 %122, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %123 = icmp eq ptr %desc.i, null
  br i1 %123, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %124 = icmp eq ptr %dtor.i, null
  br i1 %124, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %118)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_dynarray_addr1.exit25, %do_release.i, %skip_dtor.i
  %125 = load ptr, ptr @__bucle.src.1.b, align 8
  %126 = icmp eq ptr %125, null
  br i1 %126, label %bucle_arc_release.exit45, label %do_release.i29

do_release.i29:                                   ; preds = %bucle_arc_release.exit
  %hdr.i30 = getelementptr i8, ptr %125, i64 -16
  %rc.i31 = load i64, ptr %hdr.i30, align 4
  %rc1.i32 = add i64 %rc.i31, -1
  store i64 %rc1.i32, ptr %hdr.i30, align 4
  %127 = icmp eq i64 %rc1.i32, 0
  br i1 %127, label %do_free.i33, label %bucle_arc_release.exit45

do_free.i33:                                      ; preds = %do_release.i29
  %tidp.i34 = getelementptr i8, ptr %125, i64 -8
  %tid.i35 = load i32, ptr %tidp.i34, align 4
  %128 = add i32 %tid.i35, -1
  %129 = icmp ult i32 %128, 63
  br i1 %129, label %lookup_desc.i37, label %skip_dtor.i36

lookup_desc.i37:                                  ; preds = %do_free.i33
  %idx.i38 = zext nneg i32 %tid.i35 to i64
  %slot.i39 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i38
  %desc.i40 = load ptr, ptr %slot.i39, align 8
  %130 = icmp eq ptr %desc.i40, null
  br i1 %130, label %skip_dtor.i36, label %read_dtor.i41

read_dtor.i41:                                    ; preds = %lookup_desc.i37
  %dtorp.i42 = getelementptr inbounds nuw i8, ptr %desc.i40, i64 16
  %dtor.i43 = load ptr, ptr %dtorp.i42, align 8
  %131 = icmp eq ptr %dtor.i43, null
  br i1 %131, label %skip_dtor.i36, label %call_dtor.i44

call_dtor.i44:                                    ; preds = %read_dtor.i41
  tail call void %dtor.i43(ptr nonnull %125)
  br label %skip_dtor.i36

skip_dtor.i36:                                    ; preds = %call_dtor.i44, %read_dtor.i41, %lookup_desc.i37, %do_free.i33
  tail call void @free(ptr %hdr.i30)
  br label %bucle_arc_release.exit45

bucle_arc_release.exit45:                         ; preds = %bucle_arc_release.exit, %do_release.i29, %skip_dtor.i36
  ret i64 0
}

; Function Attrs: uwtable
define void @__bucle.src.10.with_float(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr readonly captures(none) %1) local_unnamed_addr #0 {
entry:
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 8
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = ptrtoint ptr %3 to i64
  %5 = load ptr, ptr %1, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %6 = load ptr, ptr %5, align 8, !tbaa !22
  %7 = ptrtoint ptr %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %9 = load i64, ptr %8, align 8, !tbaa !24
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !24
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %for.body1.preheader, label %for.exit3

for.body1.preheader:                              ; preds = %entry
  %smin = tail call i64 @llvm.smin.i64(i64 %9, i64 0)
  %13 = sub i64 %9, %smin
  %smax = tail call i64 @llvm.smax.i64(i64 %smin, i64 -1)
  %14 = add nsw i64 %smax, 1
  %15 = mul nuw nsw i64 %14, %13
  %exit.mainloop.at = tail call i64 @llvm.umin.i64(i64 %11, i64 %15)
  %.not = icmp eq i64 %15, 0
  br i1 %.not, label %for.body1.postloop.preheader, label %iter.check

iter.check:                                       ; preds = %for.body1.preheader
  %min.iters.check = icmp ult i64 %exit.mainloop.at, 4
  %16 = sub i64 %7, %4
  %diff.check = icmp ult i64 %16, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body1.preheader40, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check29 = icmp ult i64 %exit.mainloop.at, 16
  br i1 %min.iters.check29, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %exit.mainloop.at, 12
  %n.vec = and i64 %exit.mainloop.at, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %17 = shl i64 %index, 3
  %18 = getelementptr inbounds i8, ptr %3, i64 %17
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %wide.load = load <4 x double>, ptr %18, align 8, !tbaa !29
  %wide.load30 = load <4 x double>, ptr %19, align 8, !tbaa !29
  %wide.load31 = load <4 x double>, ptr %20, align 8, !tbaa !29
  %wide.load32 = load <4 x double>, ptr %21, align 8, !tbaa !29
  %22 = fmul <4 x double> %wide.load, splat (double 2.000000e+00)
  %23 = fmul <4 x double> %wide.load30, splat (double 2.000000e+00)
  %24 = fmul <4 x double> %wide.load31, splat (double 2.000000e+00)
  %25 = fmul <4 x double> %wide.load32, splat (double 2.000000e+00)
  %26 = fadd <4 x double> %wide.load, %22
  %27 = fadd <4 x double> %wide.load30, %23
  %28 = fadd <4 x double> %wide.load31, %24
  %29 = fadd <4 x double> %wide.load32, %25
  %30 = getelementptr inbounds i8, ptr %6, i64 %17
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 64
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 96
  store <4 x double> %26, ptr %30, align 8, !tbaa !29
  store <4 x double> %27, ptr %31, align 8, !tbaa !29
  store <4 x double> %28, ptr %32, align 8, !tbaa !29
  store <4 x double> %29, ptr %33, align 8, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %34 = icmp eq i64 %index.next, %n.vec
  br i1 %34, label %middle.block, label %vector.body, !llvm.loop !31

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %exit.mainloop.at, %n.vec
  br i1 %cmp.n, label %main.exit.selector, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body1.preheader40, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec34 = and i64 %exit.mainloop.at, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index35 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next37, %vec.epilog.vector.body ]
  %35 = shl i64 %index35, 3
  %36 = getelementptr inbounds i8, ptr %3, i64 %35
  %wide.load36 = load <4 x double>, ptr %36, align 8, !tbaa !29
  %37 = fmul <4 x double> %wide.load36, splat (double 2.000000e+00)
  %38 = fadd <4 x double> %wide.load36, %37
  %39 = getelementptr inbounds i8, ptr %6, i64 %35
  store <4 x double> %38, ptr %39, align 8, !tbaa !29
  %index.next37 = add nuw i64 %index35, 4
  %40 = icmp eq i64 %index.next37, %n.vec34
  br i1 %40, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !35

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n38 = icmp eq i64 %exit.mainloop.at, %n.vec34
  br i1 %cmp.n38, label %main.exit.selector, label %for.body1.preheader40

for.body1.preheader40:                            ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.013.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec34, %vec.epilog.middle.block ]
  %xtraiter = and i64 %exit.mainloop.at, 3
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body1.prol.loopexit, label %for.body1.prol

for.body1.prol:                                   ; preds = %for.body1.preheader40, %for.body1.prol
  %.013.prol = phi i64 [ %47, %for.body1.prol ], [ %.013.ph, %for.body1.preheader40 ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body1.prol ], [ 0, %for.body1.preheader40 ]
  %41 = shl i64 %.013.prol, 3
  %42 = getelementptr inbounds i8, ptr %3, i64 %41
  %43 = load double, ptr %42, align 8, !tbaa !29
  %44 = fmul double %43, 2.000000e+00
  %45 = fadd double %43, %44
  %46 = getelementptr inbounds i8, ptr %6, i64 %41
  store double %45, ptr %46, align 8, !tbaa !29
  %47 = add nuw nsw i64 %.013.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body1.prol.loopexit, label %for.body1.prol, !llvm.loop !36

for.body1.prol.loopexit:                          ; preds = %for.body1.prol, %for.body1.preheader40
  %.013.unr = phi i64 [ %.013.ph, %for.body1.preheader40 ], [ %47, %for.body1.prol ]
  %48 = sub nsw i64 %.013.ph, %exit.mainloop.at
  %49 = icmp ugt i64 %48, -4
  br i1 %49, label %main.exit.selector, label %for.body1

for.body1:                                        ; preds = %for.body1.prol.loopexit, %for.body1
  %.013 = phi i64 [ %77, %for.body1 ], [ %.013.unr, %for.body1.prol.loopexit ]
  %50 = shl i64 %.013, 3
  %51 = getelementptr inbounds i8, ptr %3, i64 %50
  %52 = load double, ptr %51, align 8, !tbaa !29
  %53 = fmul double %52, 2.000000e+00
  %54 = fadd double %52, %53
  %55 = getelementptr inbounds i8, ptr %6, i64 %50
  store double %54, ptr %55, align 8, !tbaa !29
  %56 = shl i64 %.013, 3
  %57 = add i64 %56, 8
  %58 = getelementptr inbounds i8, ptr %3, i64 %57
  %59 = load double, ptr %58, align 8, !tbaa !29
  %60 = fmul double %59, 2.000000e+00
  %61 = fadd double %59, %60
  %62 = getelementptr inbounds i8, ptr %6, i64 %57
  store double %61, ptr %62, align 8, !tbaa !29
  %63 = shl i64 %.013, 3
  %64 = add i64 %63, 16
  %65 = getelementptr inbounds i8, ptr %3, i64 %64
  %66 = load double, ptr %65, align 8, !tbaa !29
  %67 = fmul double %66, 2.000000e+00
  %68 = fadd double %66, %67
  %69 = getelementptr inbounds i8, ptr %6, i64 %64
  store double %68, ptr %69, align 8, !tbaa !29
  %70 = shl i64 %.013, 3
  %71 = add i64 %70, 24
  %72 = getelementptr inbounds i8, ptr %3, i64 %71
  %73 = load double, ptr %72, align 8, !tbaa !29
  %74 = fmul double %73, 2.000000e+00
  %75 = fadd double %73, %74
  %76 = getelementptr inbounds i8, ptr %6, i64 %71
  store double %75, ptr %76, align 8, !tbaa !29
  %77 = add nuw nsw i64 %.013, 4
  %exitcond.not.3 = icmp eq i64 %77, %exit.mainloop.at
  br i1 %exitcond.not.3, label %main.exit.selector, label %for.body1, !llvm.loop !38

.loopexit:                                        ; preds = %for.body1.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.013.postloop, i64 noundef %9)
  unreachable

main.exit.selector:                               ; preds = %for.body1.prol.loopexit, %for.body1, %vec.epilog.middle.block, %middle.block
  %78 = icmp ult i64 %15, %11
  br i1 %78, label %for.body1.postloop.preheader, label %for.exit3

for.body1.postloop.preheader:                     ; preds = %for.body1.preheader, %main.exit.selector
  %.013.postloop.ph = phi i64 [ %exit.mainloop.at, %main.exit.selector ], [ 0, %for.body1.preheader ]
  br label %for.body1.postloop

for.exit3:                                        ; preds = %buchar_dynarray_at1.exit.postloop, %main.exit.selector, %entry
  %rc.i15 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i15, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %79 = icmp eq i64 %rc1.i, 0
  br i1 %79, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit3
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %80 = add i32 %tid.i, -1
  %81 = icmp ult i32 %80, 63
  br i1 %81, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %82 = icmp eq ptr %desc.i, null
  br i1 %82, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %83 = icmp eq ptr %dtor.i, null
  br i1 %83, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit3, %skip_dtor.i
  ret void

for.body1.postloop:                               ; preds = %for.body1.postloop.preheader, %buchar_dynarray_at1.exit.postloop
  %.013.postloop = phi i64 [ %91, %buchar_dynarray_at1.exit.postloop ], [ %.013.postloop.ph, %for.body1.postloop.preheader ]
  %84 = icmp slt i64 %.013.postloop, %9
  br i1 %84, label %buchar_dynarray_at1.exit.postloop, label %.loopexit

buchar_dynarray_at1.exit.postloop:                ; preds = %for.body1.postloop
  %85 = shl i64 %.013.postloop, 3
  %86 = getelementptr inbounds i8, ptr %3, i64 %85
  %87 = load double, ptr %86, align 8, !tbaa !29
  %88 = fmul double %87, 2.000000e+00
  %89 = fadd double %87, %88
  %90 = getelementptr inbounds i8, ptr %6, i64 %85
  store double %89, ptr %90, align 8, !tbaa !29
  %91 = add nuw nsw i64 %.013.postloop, 1
  %92 = icmp samesign ult i64 %91, %11
  br i1 %92, label %for.body1.postloop, label %for.exit3, !llvm.loop !39, !loop_constrainer.loop.clone !26
}

; Function Attrs: uwtable
define void @__bucle.src.10.with_alias(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr readonly captures(none) %1) local_unnamed_addr #0 {
entry:
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 8
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = ptrtoint ptr %3 to i64
  %5 = load ptr, ptr %1, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %6 = load ptr, ptr %5, align 8, !tbaa !22
  %7 = ptrtoint ptr %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %9 = load i64, ptr %8, align 8, !tbaa !24
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !24
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %for.body5.preheader, label %for.exit7

for.body5.preheader:                              ; preds = %entry
  %smin = tail call i64 @llvm.smin.i64(i64 %9, i64 0)
  %13 = sub i64 %9, %smin
  %smax = tail call i64 @llvm.smax.i64(i64 %smin, i64 -1)
  %14 = add nsw i64 %smax, 1
  %15 = mul nuw nsw i64 %14, %13
  %exit.mainloop.at = tail call i64 @llvm.umin.i64(i64 %11, i64 %15)
  %.not = icmp eq i64 %15, 0
  br i1 %.not, label %for.body5.postloop.preheader, label %iter.check

iter.check:                                       ; preds = %for.body5.preheader
  %min.iters.check = icmp ult i64 %exit.mainloop.at, 4
  %16 = sub i64 %7, %4
  %diff.check = icmp ult i64 %16, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body5.preheader40, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check29 = icmp ult i64 %exit.mainloop.at, 16
  br i1 %min.iters.check29, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %exit.mainloop.at, 12
  %n.vec = and i64 %exit.mainloop.at, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %17 = shl i64 %index, 3
  %18 = getelementptr inbounds i8, ptr %3, i64 %17
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %wide.load = load <4 x double>, ptr %18, align 8, !tbaa !29
  %wide.load30 = load <4 x double>, ptr %19, align 8, !tbaa !29
  %wide.load31 = load <4 x double>, ptr %20, align 8, !tbaa !29
  %wide.load32 = load <4 x double>, ptr %21, align 8, !tbaa !29
  %22 = fmul <4 x double> %wide.load, splat (double 2.000000e+00)
  %23 = fmul <4 x double> %wide.load30, splat (double 2.000000e+00)
  %24 = fmul <4 x double> %wide.load31, splat (double 2.000000e+00)
  %25 = fmul <4 x double> %wide.load32, splat (double 2.000000e+00)
  %26 = fadd <4 x double> %wide.load, %22
  %27 = fadd <4 x double> %wide.load30, %23
  %28 = fadd <4 x double> %wide.load31, %24
  %29 = fadd <4 x double> %wide.load32, %25
  %30 = getelementptr inbounds i8, ptr %6, i64 %17
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 64
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 96
  store <4 x double> %26, ptr %30, align 8, !tbaa !29
  store <4 x double> %27, ptr %31, align 8, !tbaa !29
  store <4 x double> %28, ptr %32, align 8, !tbaa !29
  store <4 x double> %29, ptr %33, align 8, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %34 = icmp eq i64 %index.next, %n.vec
  br i1 %34, label %middle.block, label %vector.body, !llvm.loop !43

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %exit.mainloop.at, %n.vec
  br i1 %cmp.n, label %main.exit.selector, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body5.preheader40, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec34 = and i64 %exit.mainloop.at, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index35 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next37, %vec.epilog.vector.body ]
  %35 = shl i64 %index35, 3
  %36 = getelementptr inbounds i8, ptr %3, i64 %35
  %wide.load36 = load <4 x double>, ptr %36, align 8, !tbaa !29
  %37 = fmul <4 x double> %wide.load36, splat (double 2.000000e+00)
  %38 = fadd <4 x double> %wide.load36, %37
  %39 = getelementptr inbounds i8, ptr %6, i64 %35
  store <4 x double> %38, ptr %39, align 8, !tbaa !29
  %index.next37 = add nuw i64 %index35, 4
  %40 = icmp eq i64 %index.next37, %n.vec34
  br i1 %40, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !44

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n38 = icmp eq i64 %exit.mainloop.at, %n.vec34
  br i1 %cmp.n38, label %main.exit.selector, label %for.body5.preheader40

for.body5.preheader40:                            ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.013.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec34, %vec.epilog.middle.block ]
  %xtraiter = and i64 %exit.mainloop.at, 3
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body5.prol.loopexit, label %for.body5.prol

for.body5.prol:                                   ; preds = %for.body5.preheader40, %for.body5.prol
  %.013.prol = phi i64 [ %47, %for.body5.prol ], [ %.013.ph, %for.body5.preheader40 ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body5.prol ], [ 0, %for.body5.preheader40 ]
  %41 = shl i64 %.013.prol, 3
  %42 = getelementptr inbounds i8, ptr %3, i64 %41
  %43 = load double, ptr %42, align 8, !tbaa !29
  %44 = fmul double %43, 2.000000e+00
  %45 = fadd double %43, %44
  %46 = getelementptr inbounds i8, ptr %6, i64 %41
  store double %45, ptr %46, align 8, !tbaa !29
  %47 = add nuw nsw i64 %.013.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body5.prol.loopexit, label %for.body5.prol, !llvm.loop !45

for.body5.prol.loopexit:                          ; preds = %for.body5.prol, %for.body5.preheader40
  %.013.unr = phi i64 [ %.013.ph, %for.body5.preheader40 ], [ %47, %for.body5.prol ]
  %48 = sub nsw i64 %.013.ph, %exit.mainloop.at
  %49 = icmp ugt i64 %48, -4
  br i1 %49, label %main.exit.selector, label %for.body5

for.body5:                                        ; preds = %for.body5.prol.loopexit, %for.body5
  %.013 = phi i64 [ %77, %for.body5 ], [ %.013.unr, %for.body5.prol.loopexit ]
  %50 = shl i64 %.013, 3
  %51 = getelementptr inbounds i8, ptr %3, i64 %50
  %52 = load double, ptr %51, align 8, !tbaa !29
  %53 = fmul double %52, 2.000000e+00
  %54 = fadd double %52, %53
  %55 = getelementptr inbounds i8, ptr %6, i64 %50
  store double %54, ptr %55, align 8, !tbaa !29
  %56 = shl i64 %.013, 3
  %57 = add i64 %56, 8
  %58 = getelementptr inbounds i8, ptr %3, i64 %57
  %59 = load double, ptr %58, align 8, !tbaa !29
  %60 = fmul double %59, 2.000000e+00
  %61 = fadd double %59, %60
  %62 = getelementptr inbounds i8, ptr %6, i64 %57
  store double %61, ptr %62, align 8, !tbaa !29
  %63 = shl i64 %.013, 3
  %64 = add i64 %63, 16
  %65 = getelementptr inbounds i8, ptr %3, i64 %64
  %66 = load double, ptr %65, align 8, !tbaa !29
  %67 = fmul double %66, 2.000000e+00
  %68 = fadd double %66, %67
  %69 = getelementptr inbounds i8, ptr %6, i64 %64
  store double %68, ptr %69, align 8, !tbaa !29
  %70 = shl i64 %.013, 3
  %71 = add i64 %70, 24
  %72 = getelementptr inbounds i8, ptr %3, i64 %71
  %73 = load double, ptr %72, align 8, !tbaa !29
  %74 = fmul double %73, 2.000000e+00
  %75 = fadd double %73, %74
  %76 = getelementptr inbounds i8, ptr %6, i64 %71
  store double %75, ptr %76, align 8, !tbaa !29
  %77 = add nuw nsw i64 %.013, 4
  %exitcond.not.3 = icmp eq i64 %77, %exit.mainloop.at
  br i1 %exitcond.not.3, label %main.exit.selector, label %for.body5, !llvm.loop !46

.loopexit:                                        ; preds = %for.body5.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.013.postloop, i64 noundef %9)
  unreachable

main.exit.selector:                               ; preds = %for.body5.prol.loopexit, %for.body5, %vec.epilog.middle.block, %middle.block
  %78 = icmp ult i64 %15, %11
  br i1 %78, label %for.body5.postloop.preheader, label %for.exit7

for.body5.postloop.preheader:                     ; preds = %for.body5.preheader, %main.exit.selector
  %.013.postloop.ph = phi i64 [ %exit.mainloop.at, %main.exit.selector ], [ 0, %for.body5.preheader ]
  br label %for.body5.postloop

for.exit7:                                        ; preds = %buchar_dynarray_at1.exit.postloop, %main.exit.selector, %entry
  %rc.i15 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i15, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %79 = icmp eq i64 %rc1.i, 0
  br i1 %79, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit7
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %80 = add i32 %tid.i, -1
  %81 = icmp ult i32 %80, 63
  br i1 %81, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %82 = icmp eq ptr %desc.i, null
  br i1 %82, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %83 = icmp eq ptr %dtor.i, null
  br i1 %83, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit7, %skip_dtor.i
  ret void

for.body5.postloop:                               ; preds = %for.body5.postloop.preheader, %buchar_dynarray_at1.exit.postloop
  %.013.postloop = phi i64 [ %91, %buchar_dynarray_at1.exit.postloop ], [ %.013.postloop.ph, %for.body5.postloop.preheader ]
  %84 = icmp slt i64 %.013.postloop, %9
  br i1 %84, label %buchar_dynarray_at1.exit.postloop, label %.loopexit

buchar_dynarray_at1.exit.postloop:                ; preds = %for.body5.postloop
  %85 = shl i64 %.013.postloop, 3
  %86 = getelementptr inbounds i8, ptr %3, i64 %85
  %87 = load double, ptr %86, align 8, !tbaa !29
  %88 = fmul double %87, 2.000000e+00
  %89 = fadd double %87, %88
  %90 = getelementptr inbounds i8, ptr %6, i64 %85
  store double %89, ptr %90, align 8, !tbaa !29
  %91 = add nuw nsw i64 %.013.postloop, 1
  %92 = icmp samesign ult i64 %91, %11
  br i1 %92, label %for.body5.postloop, label %for.exit7, !llvm.loop !47, !loop_constrainer.loop.clone !26
}

; Function Attrs: uwtable
define void @__bucle.src.9.with_enum(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr readonly captures(none) %1) local_unnamed_addr #0 {
entry:
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 8
  %3 = load ptr, ptr %1, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %4 = load ptr, ptr %3, align 8, !tbaa !22
  %5 = ptrtoint ptr %4 to i64
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %7 = load i64, ptr %6, align 8, !tbaa !24
  %8 = load ptr, ptr %0, align 8, !tbaa !22
  %9 = ptrtoint ptr %8 to i64
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !24
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %for.body9.preheader, label %for.exit11

for.body9.preheader:                              ; preds = %entry
  %smin = tail call i64 @llvm.smin.i64(i64 %7, i64 0)
  %13 = sub i64 %7, %smin
  %smax = tail call i64 @llvm.smax.i64(i64 %smin, i64 -1)
  %14 = add nsw i64 %smax, 1
  %15 = mul nuw nsw i64 %14, %13
  %exit.mainloop.at = tail call i64 @llvm.umin.i64(i64 %11, i64 %15)
  %.not = icmp eq i64 %15, 0
  br i1 %.not, label %for.body9.postloop.preheader, label %iter.check

iter.check:                                       ; preds = %for.body9.preheader
  %min.iters.check = icmp ult i64 %exit.mainloop.at, 4
  %16 = sub i64 %5, %9
  %diff.check = icmp ult i64 %16, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body9.preheader37, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check26 = icmp ult i64 %exit.mainloop.at, 16
  br i1 %min.iters.check26, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %exit.mainloop.at, 12
  %n.vec = and i64 %exit.mainloop.at, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %17 = shl i64 %index, 3
  %18 = getelementptr inbounds i8, ptr %8, i64 %17
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %wide.load = load <4 x double>, ptr %18, align 8, !tbaa !29
  %wide.load27 = load <4 x double>, ptr %19, align 8, !tbaa !29
  %wide.load28 = load <4 x double>, ptr %20, align 8, !tbaa !29
  %wide.load29 = load <4 x double>, ptr %21, align 8, !tbaa !29
  %22 = fmul <4 x double> %wide.load, splat (double 3.000000e+00)
  %23 = fmul <4 x double> %wide.load27, splat (double 3.000000e+00)
  %24 = fmul <4 x double> %wide.load28, splat (double 3.000000e+00)
  %25 = fmul <4 x double> %wide.load29, splat (double 3.000000e+00)
  %26 = getelementptr inbounds i8, ptr %4, i64 %17
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 96
  store <4 x double> %22, ptr %26, align 8, !tbaa !29
  store <4 x double> %23, ptr %27, align 8, !tbaa !29
  store <4 x double> %24, ptr %28, align 8, !tbaa !29
  store <4 x double> %25, ptr %29, align 8, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %30 = icmp eq i64 %index.next, %n.vec
  br i1 %30, label %middle.block, label %vector.body, !llvm.loop !48

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %exit.mainloop.at, %n.vec
  br i1 %cmp.n, label %main.exit.selector, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body9.preheader37, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec31 = and i64 %exit.mainloop.at, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index32 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next34, %vec.epilog.vector.body ]
  %31 = shl i64 %index32, 3
  %32 = getelementptr inbounds i8, ptr %8, i64 %31
  %wide.load33 = load <4 x double>, ptr %32, align 8, !tbaa !29
  %33 = fmul <4 x double> %wide.load33, splat (double 3.000000e+00)
  %34 = getelementptr inbounds i8, ptr %4, i64 %31
  store <4 x double> %33, ptr %34, align 8, !tbaa !29
  %index.next34 = add nuw i64 %index32, 4
  %35 = icmp eq i64 %index.next34, %n.vec31
  br i1 %35, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !49

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n35 = icmp eq i64 %exit.mainloop.at, %n.vec31
  br i1 %cmp.n35, label %main.exit.selector, label %for.body9.preheader37

for.body9.preheader37:                            ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.010.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec31, %vec.epilog.middle.block ]
  %36 = sub nsw i64 %exit.mainloop.at, %.010.ph
  %xtraiter = and i64 %36, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body9.prol.loopexit, label %for.body9.prol

for.body9.prol:                                   ; preds = %for.body9.preheader37, %for.body9.prol
  %.010.prol = phi i64 [ %42, %for.body9.prol ], [ %.010.ph, %for.body9.preheader37 ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body9.prol ], [ 0, %for.body9.preheader37 ]
  %37 = shl i64 %.010.prol, 3
  %38 = getelementptr inbounds i8, ptr %8, i64 %37
  %39 = load double, ptr %38, align 8, !tbaa !29
  %40 = fmul double %39, 3.000000e+00
  %41 = getelementptr inbounds i8, ptr %4, i64 %37
  store double %40, ptr %41, align 8, !tbaa !29
  %42 = add nuw nsw i64 %.010.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body9.prol.loopexit, label %for.body9.prol, !llvm.loop !50

for.body9.prol.loopexit:                          ; preds = %for.body9.prol, %for.body9.preheader37
  %.010.unr = phi i64 [ %.010.ph, %for.body9.preheader37 ], [ %42, %for.body9.prol ]
  %43 = sub nsw i64 %.010.ph, %exit.mainloop.at
  %44 = icmp ugt i64 %43, -8
  br i1 %44, label %main.exit.selector, label %for.body9

for.body9:                                        ; preds = %for.body9.prol.loopexit, %for.body9
  %.010 = phi i64 [ %92, %for.body9 ], [ %.010.unr, %for.body9.prol.loopexit ]
  %45 = shl i64 %.010, 3
  %46 = getelementptr inbounds i8, ptr %8, i64 %45
  %47 = load double, ptr %46, align 8, !tbaa !29
  %48 = fmul double %47, 3.000000e+00
  %49 = getelementptr inbounds i8, ptr %4, i64 %45
  store double %48, ptr %49, align 8, !tbaa !29
  %50 = shl i64 %.010, 3
  %51 = add i64 %50, 8
  %52 = getelementptr inbounds i8, ptr %8, i64 %51
  %53 = load double, ptr %52, align 8, !tbaa !29
  %54 = fmul double %53, 3.000000e+00
  %55 = getelementptr inbounds i8, ptr %4, i64 %51
  store double %54, ptr %55, align 8, !tbaa !29
  %56 = shl i64 %.010, 3
  %57 = add i64 %56, 16
  %58 = getelementptr inbounds i8, ptr %8, i64 %57
  %59 = load double, ptr %58, align 8, !tbaa !29
  %60 = fmul double %59, 3.000000e+00
  %61 = getelementptr inbounds i8, ptr %4, i64 %57
  store double %60, ptr %61, align 8, !tbaa !29
  %62 = shl i64 %.010, 3
  %63 = add i64 %62, 24
  %64 = getelementptr inbounds i8, ptr %8, i64 %63
  %65 = load double, ptr %64, align 8, !tbaa !29
  %66 = fmul double %65, 3.000000e+00
  %67 = getelementptr inbounds i8, ptr %4, i64 %63
  store double %66, ptr %67, align 8, !tbaa !29
  %68 = shl i64 %.010, 3
  %69 = add i64 %68, 32
  %70 = getelementptr inbounds i8, ptr %8, i64 %69
  %71 = load double, ptr %70, align 8, !tbaa !29
  %72 = fmul double %71, 3.000000e+00
  %73 = getelementptr inbounds i8, ptr %4, i64 %69
  store double %72, ptr %73, align 8, !tbaa !29
  %74 = shl i64 %.010, 3
  %75 = add i64 %74, 40
  %76 = getelementptr inbounds i8, ptr %8, i64 %75
  %77 = load double, ptr %76, align 8, !tbaa !29
  %78 = fmul double %77, 3.000000e+00
  %79 = getelementptr inbounds i8, ptr %4, i64 %75
  store double %78, ptr %79, align 8, !tbaa !29
  %80 = shl i64 %.010, 3
  %81 = add i64 %80, 48
  %82 = getelementptr inbounds i8, ptr %8, i64 %81
  %83 = load double, ptr %82, align 8, !tbaa !29
  %84 = fmul double %83, 3.000000e+00
  %85 = getelementptr inbounds i8, ptr %4, i64 %81
  store double %84, ptr %85, align 8, !tbaa !29
  %86 = shl i64 %.010, 3
  %87 = add i64 %86, 56
  %88 = getelementptr inbounds i8, ptr %8, i64 %87
  %89 = load double, ptr %88, align 8, !tbaa !29
  %90 = fmul double %89, 3.000000e+00
  %91 = getelementptr inbounds i8, ptr %4, i64 %87
  store double %90, ptr %91, align 8, !tbaa !29
  %92 = add nuw nsw i64 %.010, 8
  %exitcond.not.7 = icmp eq i64 %92, %exit.mainloop.at
  br i1 %exitcond.not.7, label %main.exit.selector, label %for.body9, !llvm.loop !51

.loopexit:                                        ; preds = %for.body9.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.010.postloop, i64 noundef %7)
  unreachable

main.exit.selector:                               ; preds = %for.body9.prol.loopexit, %for.body9, %vec.epilog.middle.block, %middle.block
  %93 = icmp ult i64 %15, %11
  br i1 %93, label %for.body9.postloop.preheader, label %for.exit11

for.body9.postloop.preheader:                     ; preds = %for.body9.preheader, %main.exit.selector
  %.010.postloop.ph = phi i64 [ %exit.mainloop.at, %main.exit.selector ], [ 0, %for.body9.preheader ]
  br label %for.body9.postloop

for.exit11:                                       ; preds = %buchar_dynarray_at1.exit.postloop, %main.exit.selector, %entry
  %rc.i12 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i12, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %94 = icmp eq i64 %rc1.i, 0
  br i1 %94, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit11
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %95 = add i32 %tid.i, -1
  %96 = icmp ult i32 %95, 63
  br i1 %96, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %97 = icmp eq ptr %desc.i, null
  br i1 %97, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %98 = icmp eq ptr %dtor.i, null
  br i1 %98, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit11, %skip_dtor.i
  ret void

for.body9.postloop:                               ; preds = %for.body9.postloop.preheader, %buchar_dynarray_at1.exit.postloop
  %.010.postloop = phi i64 [ %105, %buchar_dynarray_at1.exit.postloop ], [ %.010.postloop.ph, %for.body9.postloop.preheader ]
  %99 = icmp slt i64 %.010.postloop, %7
  br i1 %99, label %buchar_dynarray_at1.exit.postloop, label %.loopexit

buchar_dynarray_at1.exit.postloop:                ; preds = %for.body9.postloop
  %100 = shl i64 %.010.postloop, 3
  %101 = getelementptr inbounds i8, ptr %8, i64 %100
  %102 = load double, ptr %101, align 8, !tbaa !29
  %103 = fmul double %102, 3.000000e+00
  %104 = getelementptr inbounds i8, ptr %4, i64 %100
  store double %103, ptr %104, align 8, !tbaa !29
  %105 = add nuw nsw i64 %.010.postloop, 1
  %106 = icmp samesign ult i64 %105, %11
  br i1 %106, label %for.body9.postloop, label %for.exit11, !llvm.loop !52, !loop_constrainer.loop.clone !26
}

; Function Attrs: uwtable
define void @__bucle.src.11.with_record(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr readonly captures(none) %1, ptr readnone captures(none) %2) local_unnamed_addr #0 {
entry:
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %3 = add i64 %rc.i, 1
  store i64 %3, ptr %hdr.i, align 8
  %4 = load ptr, ptr %1, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %5 = load ptr, ptr %4, align 8, !tbaa !22
  %6 = ptrtoint ptr %5 to i64
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %8 = load i64, ptr %7, align 8, !tbaa !24
  %9 = load ptr, ptr %0, align 8, !tbaa !22
  %10 = ptrtoint ptr %9 to i64
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %12 = load i64, ptr %11, align 8, !tbaa !24
  %13 = icmp sgt i64 %12, 0
  br i1 %13, label %for.body13.preheader, label %for.exit15

for.body13.preheader:                             ; preds = %entry
  %smin = tail call i64 @llvm.smin.i64(i64 %8, i64 0)
  %14 = sub i64 %8, %smin
  %smax = tail call i64 @llvm.smax.i64(i64 %smin, i64 -1)
  %15 = add nsw i64 %smax, 1
  %16 = mul nuw nsw i64 %15, %14
  %exit.mainloop.at = tail call i64 @llvm.umin.i64(i64 %12, i64 %16)
  %.not = icmp eq i64 %16, 0
  br i1 %.not, label %for.body13.postloop.preheader, label %iter.check

iter.check:                                       ; preds = %for.body13.preheader
  %min.iters.check = icmp ult i64 %exit.mainloop.at, 4
  %17 = sub i64 %6, %10
  %diff.check = icmp ult i64 %17, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body13.preheader41, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check30 = icmp ult i64 %exit.mainloop.at, 16
  br i1 %min.iters.check30, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %exit.mainloop.at, 12
  %n.vec = and i64 %exit.mainloop.at, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %18 = shl i64 %index, 3
  %19 = getelementptr inbounds i8, ptr %9, i64 %18
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 32
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 64
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 96
  %wide.load = load <4 x double>, ptr %19, align 8, !tbaa !29
  %wide.load31 = load <4 x double>, ptr %20, align 8, !tbaa !29
  %wide.load32 = load <4 x double>, ptr %21, align 8, !tbaa !29
  %wide.load33 = load <4 x double>, ptr %22, align 8, !tbaa !29
  %23 = fmul <4 x double> %wide.load, splat (double 4.000000e+00)
  %24 = fmul <4 x double> %wide.load31, splat (double 4.000000e+00)
  %25 = fmul <4 x double> %wide.load32, splat (double 4.000000e+00)
  %26 = fmul <4 x double> %wide.load33, splat (double 4.000000e+00)
  %27 = getelementptr inbounds i8, ptr %5, i64 %18
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 32
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 64
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 96
  store <4 x double> %23, ptr %27, align 8, !tbaa !29
  store <4 x double> %24, ptr %28, align 8, !tbaa !29
  store <4 x double> %25, ptr %29, align 8, !tbaa !29
  store <4 x double> %26, ptr %30, align 8, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %31 = icmp eq i64 %index.next, %n.vec
  br i1 %31, label %middle.block, label %vector.body, !llvm.loop !53

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %exit.mainloop.at, %n.vec
  br i1 %cmp.n, label %main.exit.selector, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body13.preheader41, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec35 = and i64 %exit.mainloop.at, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index36 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next38, %vec.epilog.vector.body ]
  %32 = shl i64 %index36, 3
  %33 = getelementptr inbounds i8, ptr %9, i64 %32
  %wide.load37 = load <4 x double>, ptr %33, align 8, !tbaa !29
  %34 = fmul <4 x double> %wide.load37, splat (double 4.000000e+00)
  %35 = getelementptr inbounds i8, ptr %5, i64 %32
  store <4 x double> %34, ptr %35, align 8, !tbaa !29
  %index.next38 = add nuw i64 %index36, 4
  %36 = icmp eq i64 %index.next38, %n.vec35
  br i1 %36, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !54

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n39 = icmp eq i64 %exit.mainloop.at, %n.vec35
  br i1 %cmp.n39, label %main.exit.selector, label %for.body13.preheader41

for.body13.preheader41:                           ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.014.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec35, %vec.epilog.middle.block ]
  %37 = sub nsw i64 %exit.mainloop.at, %.014.ph
  %xtraiter = and i64 %37, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body13.prol.loopexit, label %for.body13.prol

for.body13.prol:                                  ; preds = %for.body13.preheader41, %for.body13.prol
  %.014.prol = phi i64 [ %43, %for.body13.prol ], [ %.014.ph, %for.body13.preheader41 ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body13.prol ], [ 0, %for.body13.preheader41 ]
  %38 = shl i64 %.014.prol, 3
  %39 = getelementptr inbounds i8, ptr %9, i64 %38
  %40 = load double, ptr %39, align 8, !tbaa !29
  %41 = fmul double %40, 4.000000e+00
  %42 = getelementptr inbounds i8, ptr %5, i64 %38
  store double %41, ptr %42, align 8, !tbaa !29
  %43 = add nuw nsw i64 %.014.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body13.prol.loopexit, label %for.body13.prol, !llvm.loop !55

for.body13.prol.loopexit:                         ; preds = %for.body13.prol, %for.body13.preheader41
  %.014.unr = phi i64 [ %.014.ph, %for.body13.preheader41 ], [ %43, %for.body13.prol ]
  %44 = sub nsw i64 %.014.ph, %exit.mainloop.at
  %45 = icmp ugt i64 %44, -8
  br i1 %45, label %main.exit.selector, label %for.body13

for.body13:                                       ; preds = %for.body13.prol.loopexit, %for.body13
  %.014 = phi i64 [ %93, %for.body13 ], [ %.014.unr, %for.body13.prol.loopexit ]
  %46 = shl i64 %.014, 3
  %47 = getelementptr inbounds i8, ptr %9, i64 %46
  %48 = load double, ptr %47, align 8, !tbaa !29
  %49 = fmul double %48, 4.000000e+00
  %50 = getelementptr inbounds i8, ptr %5, i64 %46
  store double %49, ptr %50, align 8, !tbaa !29
  %51 = shl i64 %.014, 3
  %52 = add i64 %51, 8
  %53 = getelementptr inbounds i8, ptr %9, i64 %52
  %54 = load double, ptr %53, align 8, !tbaa !29
  %55 = fmul double %54, 4.000000e+00
  %56 = getelementptr inbounds i8, ptr %5, i64 %52
  store double %55, ptr %56, align 8, !tbaa !29
  %57 = shl i64 %.014, 3
  %58 = add i64 %57, 16
  %59 = getelementptr inbounds i8, ptr %9, i64 %58
  %60 = load double, ptr %59, align 8, !tbaa !29
  %61 = fmul double %60, 4.000000e+00
  %62 = getelementptr inbounds i8, ptr %5, i64 %58
  store double %61, ptr %62, align 8, !tbaa !29
  %63 = shl i64 %.014, 3
  %64 = add i64 %63, 24
  %65 = getelementptr inbounds i8, ptr %9, i64 %64
  %66 = load double, ptr %65, align 8, !tbaa !29
  %67 = fmul double %66, 4.000000e+00
  %68 = getelementptr inbounds i8, ptr %5, i64 %64
  store double %67, ptr %68, align 8, !tbaa !29
  %69 = shl i64 %.014, 3
  %70 = add i64 %69, 32
  %71 = getelementptr inbounds i8, ptr %9, i64 %70
  %72 = load double, ptr %71, align 8, !tbaa !29
  %73 = fmul double %72, 4.000000e+00
  %74 = getelementptr inbounds i8, ptr %5, i64 %70
  store double %73, ptr %74, align 8, !tbaa !29
  %75 = shl i64 %.014, 3
  %76 = add i64 %75, 40
  %77 = getelementptr inbounds i8, ptr %9, i64 %76
  %78 = load double, ptr %77, align 8, !tbaa !29
  %79 = fmul double %78, 4.000000e+00
  %80 = getelementptr inbounds i8, ptr %5, i64 %76
  store double %79, ptr %80, align 8, !tbaa !29
  %81 = shl i64 %.014, 3
  %82 = add i64 %81, 48
  %83 = getelementptr inbounds i8, ptr %9, i64 %82
  %84 = load double, ptr %83, align 8, !tbaa !29
  %85 = fmul double %84, 4.000000e+00
  %86 = getelementptr inbounds i8, ptr %5, i64 %82
  store double %85, ptr %86, align 8, !tbaa !29
  %87 = shl i64 %.014, 3
  %88 = add i64 %87, 56
  %89 = getelementptr inbounds i8, ptr %9, i64 %88
  %90 = load double, ptr %89, align 8, !tbaa !29
  %91 = fmul double %90, 4.000000e+00
  %92 = getelementptr inbounds i8, ptr %5, i64 %88
  store double %91, ptr %92, align 8, !tbaa !29
  %93 = add nuw nsw i64 %.014, 8
  %exitcond.not.7 = icmp eq i64 %93, %exit.mainloop.at
  br i1 %exitcond.not.7, label %main.exit.selector, label %for.body13, !llvm.loop !56

.loopexit:                                        ; preds = %for.body13.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.014.postloop, i64 noundef %8)
  unreachable

main.exit.selector:                               ; preds = %for.body13.prol.loopexit, %for.body13, %vec.epilog.middle.block, %middle.block
  %94 = icmp ult i64 %16, %12
  br i1 %94, label %for.body13.postloop.preheader, label %for.exit15

for.body13.postloop.preheader:                    ; preds = %for.body13.preheader, %main.exit.selector
  %.014.postloop.ph = phi i64 [ %exit.mainloop.at, %main.exit.selector ], [ 0, %for.body13.preheader ]
  br label %for.body13.postloop

for.exit15:                                       ; preds = %buchar_dynarray_at1.exit.postloop, %main.exit.selector, %entry
  %rc.i16 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i16, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %95 = icmp eq i64 %rc1.i, 0
  br i1 %95, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit15
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %96 = add i32 %tid.i, -1
  %97 = icmp ult i32 %96, 63
  br i1 %97, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %98 = icmp eq ptr %desc.i, null
  br i1 %98, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %99 = icmp eq ptr %dtor.i, null
  br i1 %99, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit15, %skip_dtor.i
  ret void

for.body13.postloop:                              ; preds = %for.body13.postloop.preheader, %buchar_dynarray_at1.exit.postloop
  %.014.postloop = phi i64 [ %106, %buchar_dynarray_at1.exit.postloop ], [ %.014.postloop.ph, %for.body13.postloop.preheader ]
  %100 = icmp slt i64 %.014.postloop, %8
  br i1 %100, label %buchar_dynarray_at1.exit.postloop, label %.loopexit

buchar_dynarray_at1.exit.postloop:                ; preds = %for.body13.postloop
  %101 = shl i64 %.014.postloop, 3
  %102 = getelementptr inbounds i8, ptr %9, i64 %101
  %103 = load double, ptr %102, align 8, !tbaa !29
  %104 = fmul double %103, 4.000000e+00
  %105 = getelementptr inbounds i8, ptr %5, i64 %101
  store double %104, ptr %105, align 8, !tbaa !29
  %106 = add nuw nsw i64 %.014.postloop, 1
  %107 = icmp samesign ult i64 %106, %12
  br i1 %107, label %for.body13.postloop, label %for.exit15, !llvm.loop !57, !loop_constrainer.loop.clone !26
}

; Function Attrs: uwtable
define void @__bucle.src.13.with_quantity(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr readonly captures(none) %1) local_unnamed_addr #0 {
entry:
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %2 = add i64 %rc.i, 1
  store i64 %2, ptr %hdr.i, align 8
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = ptrtoint ptr %3 to i64
  %5 = load ptr, ptr %1, align 8, !nonnull !26, !dereferenceable !27, !align !28, !noundef !26
  %6 = load ptr, ptr %5, align 8, !tbaa !22
  %7 = ptrtoint ptr %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %9 = load i64, ptr %8, align 8, !tbaa !24
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !24
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %for.body17.preheader, label %for.exit19

for.body17.preheader:                             ; preds = %entry
  %smin = tail call i64 @llvm.smin.i64(i64 %9, i64 0)
  %13 = sub i64 %9, %smin
  %smax = tail call i64 @llvm.smax.i64(i64 %smin, i64 -1)
  %14 = add nsw i64 %smax, 1
  %15 = mul nuw nsw i64 %14, %13
  %exit.mainloop.at = tail call i64 @llvm.umin.i64(i64 %11, i64 %15)
  %.not = icmp eq i64 %15, 0
  br i1 %.not, label %for.body17.postloop.preheader, label %iter.check

iter.check:                                       ; preds = %for.body17.preheader
  %min.iters.check = icmp ult i64 %exit.mainloop.at, 4
  %16 = sub i64 %7, %4
  %diff.check = icmp ult i64 %16, 128
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %for.body17.preheader45, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check34 = icmp ult i64 %exit.mainloop.at, 16
  br i1 %min.iters.check34, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %exit.mainloop.at, 12
  %n.vec = and i64 %exit.mainloop.at, 9223372036854775792
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %17 = shl i64 %index, 3
  %18 = getelementptr inbounds i8, ptr %3, i64 %17
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %wide.load = load <4 x double>, ptr %18, align 8, !tbaa !29
  %wide.load35 = load <4 x double>, ptr %19, align 8, !tbaa !29
  %wide.load36 = load <4 x double>, ptr %20, align 8, !tbaa !29
  %wide.load37 = load <4 x double>, ptr %21, align 8, !tbaa !29
  %22 = fmul <4 x double> %wide.load, splat (double 5.000000e+00)
  %23 = fmul <4 x double> %wide.load35, splat (double 5.000000e+00)
  %24 = fmul <4 x double> %wide.load36, splat (double 5.000000e+00)
  %25 = fmul <4 x double> %wide.load37, splat (double 5.000000e+00)
  %26 = getelementptr inbounds i8, ptr %6, i64 %17
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 96
  store <4 x double> %22, ptr %26, align 8, !tbaa !29
  store <4 x double> %23, ptr %27, align 8, !tbaa !29
  store <4 x double> %24, ptr %28, align 8, !tbaa !29
  store <4 x double> %25, ptr %29, align 8, !tbaa !29
  %index.next = add nuw i64 %index, 16
  %30 = icmp eq i64 %index.next, %n.vec
  br i1 %30, label %middle.block, label %vector.body, !llvm.loop !58

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %exit.mainloop.at, %n.vec
  br i1 %cmp.n, label %main.exit.selector, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %for.body17.preheader45, label %vec.epilog.ph, !prof !34

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec39 = and i64 %exit.mainloop.at, 9223372036854775804
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index40 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next42, %vec.epilog.vector.body ]
  %31 = shl i64 %index40, 3
  %32 = getelementptr inbounds i8, ptr %3, i64 %31
  %wide.load41 = load <4 x double>, ptr %32, align 8, !tbaa !29
  %33 = fmul <4 x double> %wide.load41, splat (double 5.000000e+00)
  %34 = getelementptr inbounds i8, ptr %6, i64 %31
  store <4 x double> %33, ptr %34, align 8, !tbaa !29
  %index.next42 = add nuw i64 %index40, 4
  %35 = icmp eq i64 %index.next42, %n.vec39
  br i1 %35, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !59

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n43 = icmp eq i64 %exit.mainloop.at, %n.vec39
  br i1 %cmp.n43, label %main.exit.selector, label %for.body17.preheader45

for.body17.preheader45:                           ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %.018.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec39, %vec.epilog.middle.block ]
  %36 = sub nsw i64 %exit.mainloop.at, %.018.ph
  %xtraiter = and i64 %36, 7
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %for.body17.prol.loopexit, label %for.body17.prol

for.body17.prol:                                  ; preds = %for.body17.preheader45, %for.body17.prol
  %.018.prol = phi i64 [ %42, %for.body17.prol ], [ %.018.ph, %for.body17.preheader45 ]
  %prol.iter = phi i64 [ %prol.iter.next, %for.body17.prol ], [ 0, %for.body17.preheader45 ]
  %37 = shl i64 %.018.prol, 3
  %38 = getelementptr inbounds i8, ptr %3, i64 %37
  %39 = load double, ptr %38, align 8, !tbaa !29
  %40 = fmul double %39, 5.000000e+00
  %41 = getelementptr inbounds i8, ptr %6, i64 %37
  store double %40, ptr %41, align 8, !tbaa !29
  %42 = add nuw nsw i64 %.018.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %for.body17.prol.loopexit, label %for.body17.prol, !llvm.loop !60

for.body17.prol.loopexit:                         ; preds = %for.body17.prol, %for.body17.preheader45
  %.018.unr = phi i64 [ %.018.ph, %for.body17.preheader45 ], [ %42, %for.body17.prol ]
  %43 = sub nsw i64 %.018.ph, %exit.mainloop.at
  %44 = icmp ugt i64 %43, -8
  br i1 %44, label %main.exit.selector, label %for.body17

for.body17:                                       ; preds = %for.body17.prol.loopexit, %for.body17
  %.018 = phi i64 [ %92, %for.body17 ], [ %.018.unr, %for.body17.prol.loopexit ]
  %45 = shl i64 %.018, 3
  %46 = getelementptr inbounds i8, ptr %3, i64 %45
  %47 = load double, ptr %46, align 8, !tbaa !29
  %48 = fmul double %47, 5.000000e+00
  %49 = getelementptr inbounds i8, ptr %6, i64 %45
  store double %48, ptr %49, align 8, !tbaa !29
  %50 = shl i64 %.018, 3
  %51 = add i64 %50, 8
  %52 = getelementptr inbounds i8, ptr %3, i64 %51
  %53 = load double, ptr %52, align 8, !tbaa !29
  %54 = fmul double %53, 5.000000e+00
  %55 = getelementptr inbounds i8, ptr %6, i64 %51
  store double %54, ptr %55, align 8, !tbaa !29
  %56 = shl i64 %.018, 3
  %57 = add i64 %56, 16
  %58 = getelementptr inbounds i8, ptr %3, i64 %57
  %59 = load double, ptr %58, align 8, !tbaa !29
  %60 = fmul double %59, 5.000000e+00
  %61 = getelementptr inbounds i8, ptr %6, i64 %57
  store double %60, ptr %61, align 8, !tbaa !29
  %62 = shl i64 %.018, 3
  %63 = add i64 %62, 24
  %64 = getelementptr inbounds i8, ptr %3, i64 %63
  %65 = load double, ptr %64, align 8, !tbaa !29
  %66 = fmul double %65, 5.000000e+00
  %67 = getelementptr inbounds i8, ptr %6, i64 %63
  store double %66, ptr %67, align 8, !tbaa !29
  %68 = shl i64 %.018, 3
  %69 = add i64 %68, 32
  %70 = getelementptr inbounds i8, ptr %3, i64 %69
  %71 = load double, ptr %70, align 8, !tbaa !29
  %72 = fmul double %71, 5.000000e+00
  %73 = getelementptr inbounds i8, ptr %6, i64 %69
  store double %72, ptr %73, align 8, !tbaa !29
  %74 = shl i64 %.018, 3
  %75 = add i64 %74, 40
  %76 = getelementptr inbounds i8, ptr %3, i64 %75
  %77 = load double, ptr %76, align 8, !tbaa !29
  %78 = fmul double %77, 5.000000e+00
  %79 = getelementptr inbounds i8, ptr %6, i64 %75
  store double %78, ptr %79, align 8, !tbaa !29
  %80 = shl i64 %.018, 3
  %81 = add i64 %80, 48
  %82 = getelementptr inbounds i8, ptr %3, i64 %81
  %83 = load double, ptr %82, align 8, !tbaa !29
  %84 = fmul double %83, 5.000000e+00
  %85 = getelementptr inbounds i8, ptr %6, i64 %81
  store double %84, ptr %85, align 8, !tbaa !29
  %86 = shl i64 %.018, 3
  %87 = add i64 %86, 56
  %88 = getelementptr inbounds i8, ptr %3, i64 %87
  %89 = load double, ptr %88, align 8, !tbaa !29
  %90 = fmul double %89, 5.000000e+00
  %91 = getelementptr inbounds i8, ptr %6, i64 %87
  store double %90, ptr %91, align 8, !tbaa !29
  %92 = add nuw nsw i64 %.018, 8
  %exitcond.not.7 = icmp eq i64 %92, %exit.mainloop.at
  br i1 %exitcond.not.7, label %main.exit.selector, label %for.body17, !llvm.loop !61

.loopexit:                                        ; preds = %for.body17.postloop
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %.018.postloop, i64 noundef %9)
  unreachable

main.exit.selector:                               ; preds = %for.body17.prol.loopexit, %for.body17, %vec.epilog.middle.block, %middle.block
  %93 = icmp ult i64 %15, %11
  br i1 %93, label %for.body17.postloop.preheader, label %for.exit19

for.body17.postloop.preheader:                    ; preds = %for.body17.preheader, %main.exit.selector
  %.018.postloop.ph = phi i64 [ %exit.mainloop.at, %main.exit.selector ], [ 0, %for.body17.preheader ]
  br label %for.body17.postloop

for.exit19:                                       ; preds = %buchar_dynarray_at1.exit.postloop, %main.exit.selector, %entry
  %rc.i20 = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i20, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %94 = icmp eq i64 %rc1.i, 0
  br i1 %94, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %for.exit19
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 8
  %95 = add i32 %tid.i, -1
  %96 = icmp ult i32 %95, 63
  br i1 %96, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %97 = icmp eq ptr %desc.i, null
  br i1 %97, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %98 = icmp eq ptr %dtor.i, null
  br i1 %98, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %for.exit19, %skip_dtor.i
  ret void

for.body17.postloop:                              ; preds = %for.body17.postloop.preheader, %buchar_dynarray_at1.exit.postloop
  %.018.postloop = phi i64 [ %105, %buchar_dynarray_at1.exit.postloop ], [ %.018.postloop.ph, %for.body17.postloop.preheader ]
  %99 = icmp slt i64 %.018.postloop, %9
  br i1 %99, label %buchar_dynarray_at1.exit.postloop, label %.loopexit

buchar_dynarray_at1.exit.postloop:                ; preds = %for.body17.postloop
  %100 = shl i64 %.018.postloop, 3
  %101 = getelementptr inbounds i8, ptr %3, i64 %100
  %102 = load double, ptr %101, align 8, !tbaa !29
  %103 = fmul double %102, 5.000000e+00
  %104 = getelementptr inbounds i8, ptr %6, i64 %100
  store double %103, ptr %104, align 8, !tbaa !29
  %105 = add nuw nsw i64 %.018.postloop, 1
  %106 = icmp samesign ult i64 %105, %11
  br i1 %106, label %for.body17.postloop, label %for.exit19, !llvm.loop !62, !loop_constrainer.loop.clone !26
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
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
  tail call void @free(ptr %hdr)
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %0) #24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %0) #24
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #5 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = load ptr, ptr %0, align 8, !tbaa !22
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !24
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %10 = and i64 %6, 7
  %11 = icmp samesign ult i64 %6, 8
  br i1 %11, label %45, label %12

12:                                               ; preds = %8
  %13 = and i64 %6, 9223372036854775800
  br label %14

14:                                               ; preds = %14, %12
  %15 = phi i64 [ 0, %12 ], [ %41, %14 ]
  %16 = phi i64 [ 1, %12 ], [ %40, %14 ]
  %17 = getelementptr inbounds nuw i64, ptr %9, i64 %15
  %18 = load i64, ptr %17, align 8, !tbaa !24
  %19 = mul i64 %18, %16
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !24
  %22 = mul i64 %19, %21
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %24 = load i64, ptr %23, align 8, !tbaa !24
  %25 = mul i64 %22, %24
  %26 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %27 = load i64, ptr %26, align 8, !tbaa !24
  %28 = mul i64 %25, %27
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %30 = load i64, ptr %29, align 8, !tbaa !24
  %31 = mul i64 %28, %30
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 40
  %33 = load i64, ptr %32, align 8, !tbaa !24
  %34 = mul i64 %31, %33
  %35 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %36 = load i64, ptr %35, align 8, !tbaa !24
  %37 = mul i64 %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 56
  %39 = load i64, ptr %38, align 8, !tbaa !24
  %40 = mul i64 %37, %39
  %41 = add nuw nsw i64 %15, 8
  %42 = icmp eq i64 %41, %13
  br i1 %42, label %43, label %14, !llvm.loop !63

43:                                               ; preds = %14
  %44 = icmp eq i64 %10, 0
  br i1 %44, label %.loopexit, label %45

45:                                               ; preds = %43, %8
  %46 = phi i64 [ 0, %8 ], [ %13, %43 ]
  %47 = phi i64 [ 1, %8 ], [ %40, %43 ]
  %48 = icmp ne i64 %10, 0
  tail call void @llvm.assume(i1 %48)
  br label %49

49:                                               ; preds = %49, %45
  %50 = phi i64 [ %46, %45 ], [ %56, %49 ]
  %51 = phi i64 [ %47, %45 ], [ %55, %49 ]
  %52 = phi i64 [ 0, %45 ], [ %57, %49 ]
  %53 = getelementptr inbounds nuw i64, ptr %9, i64 %50
  %54 = load i64, ptr %53, align 8, !tbaa !24
  %55 = mul i64 %54, %51
  %56 = add nuw nsw i64 %50, 1
  %57 = add nuw nsw i64 %52, 1
  %58 = icmp eq i64 %57, %10
  br i1 %58, label %.loopexit, label %49, !llvm.loop !67

.loopexit:                                        ; preds = %49, %43, %1
  %59 = phi i64 [ 1, %1 ], [ %40, %43 ], [ %55, %49 ]
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %61 = load i64, ptr %60, align 8, !tbaa !24
  %.not.i = icmp ne ptr %3, null
  %62 = icmp sgt i64 %59, 0
  %or.cond.i = and i1 %.not.i, %62
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %.loopexit, %body.i
  %j1.i = phi i64 [ %64, %body.i ], [ 0, %.loopexit ]
  %63 = mul i64 %j1.i, %61
  %slot.i = getelementptr i8, ptr %4, i64 %63
  tail call void %3(i64 2, ptr %slot.i) #24
  %64 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %64, %59
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !22
  %.pre8 = load i64, ptr %5, align 8, !tbaa !24
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %.loopexit
  %65 = phi i64 [ %.pre8, %buchar_arc_elems_release_n.exit.loopexit ], [ %6, %.loopexit ]
  %66 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %.loopexit ]
  %67 = shl i64 %65, 3
  %68 = getelementptr i8, ptr %0, i64 %67
  %69 = getelementptr i8, ptr %68, i64 71
  %70 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %69, i64 -32)
  %71 = icmp eq ptr %66, %70
  br i1 %71, label %73, label %72

72:                                               ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %66)
  br label %73

73:                                               ; preds = %buchar_arc_elems_release_n.exit, %72
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @llvm.ptrmask.p0.i64(ptr, i64) #9

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #10

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #11 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #12 {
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
  %hdr = tail call ptr @calloc(i64 1, i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #11 {
  %4 = icmp sgt i64 %0, 0
  br i1 %4, label %.preheader15, label %.loopexit14

5:                                                ; preds = %20
  %6 = icmp eq i32 %15, 0
  br i1 %6, label %36, label %.loopexit14

.preheader:                                       ; preds = %32, %34
  %7 = phi i64 [ %35, %34 ], [ %33, %32 ]
  %8 = getelementptr inbounds nuw i64, ptr %2, i64 %7
  %9 = load i64, ptr %8, align 8, !tbaa !68
  %10 = icmp sgt i64 %9, -1
  br i1 %10, label %12, label %.loopexit12

.loopexit12:                                      ; preds = %.preheader15, %.preheader
  %11 = phi i64 [ %9, %.preheader ], [ %28, %.preheader15 ]
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %11) #24
  unreachable

12:                                               ; preds = %.preheader
  %13 = icmp eq i64 %9, 0
  br i1 %13, label %34, label %.loopexit13

.loopexit13:                                      ; preds = %12, %30
  %14 = phi i64 [ %25, %30 ], [ %7, %12 ]
  %15 = phi i32 [ %26, %30 ], [ 1, %12 ]
  %16 = phi i64 [ %28, %30 ], [ %9, %12 ]
  %17 = tail call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %24, i64 %16)
  %18 = extractvalue { i64, i1 } %17, 1
  br i1 %18, label %19, label %20

19:                                               ; preds = %.loopexit13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #24
  unreachable

20:                                               ; preds = %.loopexit13
  %21 = extractvalue { i64, i1 } %17, 0
  %22 = add nuw nsw i64 %14, 1
  %23 = icmp eq i64 %22, %0
  br i1 %23, label %5, label %.preheader15, !llvm.loop !70

.preheader15:                                     ; preds = %3, %20
  %24 = phi i64 [ %21, %20 ], [ 1, %3 ]
  %25 = phi i64 [ %22, %20 ], [ 0, %3 ]
  %26 = phi i32 [ %15, %20 ], [ 0, %3 ]
  %27 = getelementptr inbounds nuw i64, ptr %2, i64 %25
  %28 = load i64, ptr %27, align 8, !tbaa !68
  %29 = icmp sgt i64 %28, -1
  br i1 %29, label %30, label %.loopexit12

30:                                               ; preds = %.preheader15
  %31 = icmp eq i64 %28, 0
  br i1 %31, label %32, label %.loopexit13

32:                                               ; preds = %30
  %33 = add nuw nsw i64 %25, 1
  %.not33.not.not.not = icmp eq i64 %33, %0
  br i1 %.not33.not.not.not, label %.loopexit14, label %.preheader

34:                                               ; preds = %12
  %35 = add nuw nsw i64 %7, 1
  %.not.not.not.not = icmp eq i64 %35, %0
  br i1 %.not.not.not.not, label %.loopexit14, label %.preheader, !llvm.loop !71

36:                                               ; preds = %5
  %37 = icmp slt i64 %21, 0
  br i1 %37, label %38, label %.loopexit14

38:                                               ; preds = %36
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %21) #24
  unreachable

.loopexit14:                                      ; preds = %32, %34, %5, %3, %36
  %39 = phi i64 [ %21, %36 ], [ 0, %34 ], [ 0, %5 ], [ 1, %3 ], [ 0, %32 ]
  %40 = icmp eq i64 %1, 0
  br i1 %40, label %45, label %41

41:                                               ; preds = %.loopexit14
  %42 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %39)
  %43 = extractvalue { i64, i1 } %42, 1
  br i1 %43, label %44, label %45

44:                                               ; preds = %41
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #24
  unreachable

45:                                               ; preds = %.loopexit14, %41
  %46 = mul i64 %39, %1
  %47 = tail call i64 @llvm.umax.i64(i64 %46, i64 1)
  %48 = shl i64 %0, 3
  %49 = sub i64 9223372036854775736, %48
  %50 = icmp ugt i64 %47, %49
  br i1 %50, label %51, label %52

51:                                               ; preds = %45
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %39) #24
  unreachable

52:                                               ; preds = %45
  %53 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %55, label %59

55:                                               ; preds = %52
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %56 = icmp ugt i32 %count.i.i, 63
  br i1 %56, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %55
  %57 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %57)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %55
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i.i, align 8
  %58 = add nuw nsw i32 %count.i.i, 1
  store i32 %58, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !13
  br label %59

59:                                               ; preds = %bucle_arc_register_type.exit.i, %52
  %60 = phi i32 [ %53, %52 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %61 = icmp sgt i64 %47, %49
  br i1 %61, label %62, label %63

62:                                               ; preds = %59
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef range(i64 1, 0) %47) #24
  unreachable

63:                                               ; preds = %59
  %64 = add i64 %48, 71
  %65 = add i64 %64, %47
  %66 = icmp slt i64 %65, 0
  br i1 %66, label %67, label %68

67:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.40, i64 noundef %65) #24
  unreachable

68:                                               ; preds = %63
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %69 = icmp eq i32 %60, 0
  %70 = icmp uge i32 %60, %count.i5.i
  %71 = or i1 %69, %70
  %72 = icmp samesign ugt i64 %65, 9223372036854775791
  %73 = or i1 %72, %71
  br i1 %73, label %bucle_arc_alloc_zeroed.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %68
  %idx.i6.i = sext i32 %60 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %74 = icmp eq ptr %desc.i.i, null
  br i1 %74, label %bucle_arc_alloc_zeroed.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %total.i.i = add nuw nsw i64 %65, 16
  %hdr.i.i = tail call ptr @calloc(i64 1, i64 %total.i.i)
  %75 = icmp eq ptr %hdr.i.i, null
  br i1 %75, label %bucle_arc_alloc_zeroed.exit.thread.i, label %bucle_arc_alloc_zeroed.exit.i

bucle_arc_alloc_zeroed.exit.i:                    ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %76 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %60, ptr %76, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %77 = icmp eq ptr %payload.i.i, null
  br i1 %77, label %bucle_arc_alloc_zeroed.exit.thread.i, label %dynarray_alloc.exit

bucle_arc_alloc_zeroed.exit.thread.i:             ; preds = %bucle_arc_alloc_zeroed.exit.i, %alloc.i.i, %lookup.i.i, %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.40) #24
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %78 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %78, align 8, !tbaa !24
  %79 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %79, align 8, !tbaa !24
  br i1 %4, label %80, label %.loopexit

80:                                               ; preds = %dynarray_alloc.exit
  %81 = getelementptr i8, ptr %hdr.i.i, i64 56
  %82 = icmp samesign ult i64 %0, 4
  br i1 %82, label %.loopexit.loopexit, label %83

83:                                               ; preds = %80
  %84 = and i64 %0, 9223372036854775804
  br label %85

85:                                               ; preds = %85, %83
  %86 = phi i64 [ 0, %83 ], [ %93, %85 ]
  %87 = getelementptr inbounds nuw i64, ptr %2, i64 %86
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 16
  %89 = load <2 x i64>, ptr %87, align 8, !tbaa !68
  %90 = load <2 x i64>, ptr %88, align 8, !tbaa !68
  %91 = getelementptr inbounds nuw i64, ptr %81, i64 %86
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 16
  store <2 x i64> %89, ptr %91, align 8, !tbaa !24
  store <2 x i64> %90, ptr %92, align 8, !tbaa !24
  %93 = add nuw nsw i64 %86, 4
  %94 = icmp eq i64 %93, %84
  br i1 %94, label %95, label %85, !llvm.loop !73

95:                                               ; preds = %85
  %96 = icmp eq i64 %0, %84
  br i1 %96, label %.loopexit, label %.loopexit.loopexit

.loopexit.loopexit:                               ; preds = %80, %95
  %97 = phi i64 [ 0, %80 ], [ %84, %95 ]
  %98 = shl i64 %97, 3
  %99 = getelementptr i8, ptr %hdr.i.i, i64 %98
  %scevgep = getelementptr i8, ptr %99, i64 56
  %scevgep81 = getelementptr nuw i8, ptr %2, i64 %98
  %100 = sub i64 %48, %98
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep81, i64 %100, i1 false), !tbaa !74
  %.pre = load i64, ptr %78, align 8, !tbaa !24
  %.pre82 = shl i64 %.pre, 3
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %95, %dynarray_alloc.exit
  %.pre-phi = phi i64 [ %.pre82, %.loopexit.loopexit ], [ %48, %95 ], [ %48, %dynarray_alloc.exit ]
  %101 = getelementptr i8, ptr %payload.i.i, i64 %.pre-phi
  %102 = getelementptr i8, ptr %101, i64 71
  %103 = tail call align 32 ptr @llvm.ptrmask.p0.i64(ptr readonly %102, i64 -32)
  store ptr %103, ptr %payload.i.i, align 8, !tbaa !22
  %104 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %39, ptr %104, align 8, !tbaa !24
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !24
  ret i64 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension_or(ptr noundef readonly captures(address_is_null) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #13 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %9, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %7 = getelementptr inbounds i64, ptr %6, i64 %1
  %8 = load i64, ptr %7, align 8, !tbaa !24
  br label %9

9:                                                ; preds = %3, %5
  %10 = phi i64 [ %8, %5 ], [ %2, %3 ]
  ret i64 %10
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_dynarray_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef nonnull @.str.2.42) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef nonnull @.str.3.43) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_addr1(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = icmp sgt i64 %1, -1
  %5 = load i64, ptr %3, align 8, !tbaa !24
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %4, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !22
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !24
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #13 {
  %3 = load ptr, ptr %0, align 8, !tbaa !22
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !24
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_data(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #13 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !tbaa !22
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi ptr [ %4, %3 ], [ null, %1 ]
  ret ptr %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_dynarray_at1(ptr noundef readnone captures(ret: address, provenance) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = icmp sgt i64 %1, -1
  %6 = icmp slt i64 %1, %2
  %7 = and i1 %5, %6
  br i1 %7, label %8, label %11

8:                                                ; preds = %4
  %9 = mul i64 %3, %1
  %10 = getelementptr inbounds i8, ptr %0, i64 %9
  ret ptr %10

11:                                               ; preds = %4
  tail call fastcc void @buchar_dynarray_oob(i64 noundef %1, i64 noundef %2)
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #17 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #19 {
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

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #16 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef nonnull @.str.80) #24
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef %0) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.128)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #16 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef nonnull @.str.2.82) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef %0) #24
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef nonnull @.str.3.83) #24
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.86, i64 noundef %1) #24
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.129)
  tail call void @exit(i32 noundef 1) #25
  unreachable
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !75
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #11 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !13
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.91) #24
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !78
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.91, i64 noundef %21) #24
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #26
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.91) #24
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !75
  store i8 0, ptr %26, align 1, !tbaa !74
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !74
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !79
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !79
  %4 = load i64, ptr %1, align 8, !tbaa !79
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !75
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !75
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !75
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.12.103, ptr noundef %3) #24
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = load i64, ptr %0, align 8, !tbaa !80
  %4 = load i64, ptr %1, align 8, !tbaa !80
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
  %9 = load i64, ptr %8, align 8, !tbaa !68
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !68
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
  %33 = load i64, ptr %32, align 8, !tbaa !68
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !68
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !79
  %39 = load i64, ptr %37, align 8, !tbaa !79
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !75
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !75
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.123, double noundef %0) #24
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.124, double noundef %1) #24
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #22

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #22

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #23

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #23

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #23

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree nounwind }
attributes #23 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #24 = { nounwind }
attributes #25 = { cold noreturn nounwind }
attributes #26 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}
!llvm.module.flags = !{!17, !18, !19, !20, !21}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!12 = !{!"clang version 22.1.8"}
!13 = !{!14, !14, i64 0}
!14 = !{!"int", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C/C++ TBAA"}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 2}
!19 = !{i32 8, !"PIC Level", i32 2}
!20 = !{i32 7, !"uwtable", i32 2}
!21 = !{i32 1, !"MaxTLSAlign", i32 65536}
!22 = !{!23, !23, i64 0}
!23 = !{!"any pointer", !15, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"_BitInt(64)", !15, i64 0}
!26 = !{}
!27 = !{i64 48}
!28 = !{i64 8}
!29 = !{!30, !30, i64 0}
!30 = !{!"double", !15, i64 0}
!31 = distinct !{!31, !32, !33}
!32 = !{!"llvm.loop.isvectorized", i32 1}
!33 = !{!"llvm.loop.unroll.runtime.disable"}
!34 = !{!"branch_weights", i32 4, i32 12}
!35 = distinct !{!35, !32, !33}
!36 = distinct !{!36, !37}
!37 = !{!"llvm.loop.unroll.disable"}
!38 = distinct !{!38, !32}
!39 = distinct !{!39, !37, !40, !41, !42}
!40 = !{!"llvm.loop.vectorize.enable", i1 false}
!41 = !{!"llvm.loop.licm_versioning.disable"}
!42 = !{!"llvm.loop.distribute.enable", i1 false}
!43 = distinct !{!43, !32, !33}
!44 = distinct !{!44, !32, !33}
!45 = distinct !{!45, !37}
!46 = distinct !{!46, !32}
!47 = distinct !{!47, !37, !40, !41, !42}
!48 = distinct !{!48, !32, !33}
!49 = distinct !{!49, !32, !33}
!50 = distinct !{!50, !37}
!51 = distinct !{!51, !32}
!52 = distinct !{!52, !37, !40, !41, !42}
!53 = distinct !{!53, !32, !33}
!54 = distinct !{!54, !32, !33}
!55 = distinct !{!55, !37}
!56 = distinct !{!56, !32}
!57 = distinct !{!57, !37, !40, !41, !42}
!58 = distinct !{!58, !32, !33}
!59 = distinct !{!59, !32, !33}
!60 = distinct !{!60, !37}
!61 = distinct !{!61, !32}
!62 = distinct !{!62, !37, !40, !41, !42}
!63 = distinct !{!63, !64, !65, !66, !33}
!64 = !{!"llvm.loop.mustprogress"}
!65 = !{!"llvm.loop.vectorize.width", i32 1}
!66 = !{!"llvm.loop.interleave.count", i32 1}
!67 = distinct !{!67, !37, !65, !66}
!68 = !{!69, !69, i64 0}
!69 = !{!"long long", !15, i64 0}
!70 = distinct !{!70, !64, !65, !66, !33}
!71 = distinct !{!71, !64, !72, !65, !66, !33}
!72 = !{!"llvm.loop.peeled.count", i32 1}
!73 = distinct !{!73, !64, !32, !33}
!74 = !{!15, !15, i64 0}
!75 = !{!76, !77, i64 16}
!76 = !{!"BucleString", !69, i64 0, !69, i64 8, !77, i64 16}
!77 = !{!"p1 omnipotent char", !23, i64 0}
!78 = !{!76, !69, i64 8}
!79 = !{!76, !69, i64 0}
!80 = !{!81, !69, i64 0}
!81 = !{!"BucharVariant", !69, i64 0, !15, i64 8}
