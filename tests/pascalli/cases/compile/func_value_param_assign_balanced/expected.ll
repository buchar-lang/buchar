; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.1.g = local_unnamed_addr global ptr null
@__bucle.src.1.p = local_unnamed_addr global ptr null
@.str.lit.5 = private unnamed_addr constant [3 x i8] c"hi\00", align 1
@.str.lit.13 = private unnamed_addr constant [3 x i8] c"yo\00", align 1
@.str.lit.19 = private unnamed_addr constant [5 x i8] c"ping\00", align 1
@.str.lit.22 = private unnamed_addr constant [5 x i8] c"pong\00", align 1
@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.9 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.14 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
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
  store ptr @__bucle.src.8.greeting, ptr @__bucle.src.1.g, align 8
  %6 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.5, i64 2)
  %hdr.i.i = getelementptr i8, ptr %6, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %7 = icmp eq i64 %rc.i.i, 0
  br i1 %7, label %do_free.i.i, label %__bucle.src.8.greeting.exit

do_free.i.i:                                      ; preds = %pascal_strings_init.exit
  %tidp.i.i = getelementptr i8, ptr %6, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %8 = add i32 %tid.i.i, -1
  %9 = icmp ult i32 %8, 63
  br i1 %9, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i1 = zext nneg i32 %tid.i.i to i64
  %slot.i.i2 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i1
  %desc.i.i = load ptr, ptr %slot.i.i2, align 8
  %10 = icmp eq ptr %desc.i.i, null
  br i1 %10, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %11 = icmp eq ptr %dtor.i.i, null
  br i1 %11, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %6)
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @free(ptr %hdr.i.i)
  br label %__bucle.src.8.greeting.exit

__bucle.src.8.greeting.exit:                      ; preds = %pascal_strings_init.exit, %skip_dtor.i.i
  %12 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !14
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %13) #15
  %putchar.i = tail call i32 @putchar(i32 10)
  %rc.i = load i64, ptr %hdr.i.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i.i, align 8
  %15 = icmp eq i64 %rc1.i, 0
  br i1 %15, label %do_free.i, label %do_release.i

do_free.i:                                        ; preds = %__bucle.src.8.greeting.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %16 = add i32 %tid.i, -1
  %17 = icmp ult i32 %16, 63
  br i1 %17, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %18 = icmp eq ptr %desc.i, null
  br i1 %18, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %19 = icmp eq ptr %dtor.i, null
  br i1 %19, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i.i)
  br label %do_release.i

do_release.i:                                     ; preds = %skip_dtor.i, %__bucle.src.8.greeting.exit
  store ptr @__bucle.src.5.other, ptr @__bucle.src.1.g, align 8
  %20 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.13, i64 2)
  %hdr.i.i69 = getelementptr i8, ptr %20, i64 -16
  %rc.i.i70 = load i64, ptr %hdr.i.i69, align 4
  %21 = icmp eq i64 %rc.i.i70, 0
  br i1 %21, label %do_free.i.i72, label %__bucle.src.5.other.exit

do_free.i.i72:                                    ; preds = %do_release.i
  %tidp.i.i73 = getelementptr i8, ptr %20, i64 -8
  %tid.i.i74 = load i32, ptr %tidp.i.i73, align 4
  %22 = add i32 %tid.i.i74, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i.i76, label %skip_dtor.i.i75

lookup_desc.i.i76:                                ; preds = %do_free.i.i72
  %idx.i.i77 = zext nneg i32 %tid.i.i74 to i64
  %slot.i.i78 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i77
  %desc.i.i79 = load ptr, ptr %slot.i.i78, align 8
  %24 = icmp eq ptr %desc.i.i79, null
  br i1 %24, label %skip_dtor.i.i75, label %read_dtor.i.i80

read_dtor.i.i80:                                  ; preds = %lookup_desc.i.i76
  %dtorp.i.i81 = getelementptr inbounds nuw i8, ptr %desc.i.i79, i64 16
  %dtor.i.i82 = load ptr, ptr %dtorp.i.i81, align 8
  %25 = icmp eq ptr %dtor.i.i82, null
  br i1 %25, label %skip_dtor.i.i75, label %call_dtor.i.i83

call_dtor.i.i83:                                  ; preds = %read_dtor.i.i80
  tail call void %dtor.i.i82(ptr nonnull %20)
  br label %skip_dtor.i.i75

skip_dtor.i.i75:                                  ; preds = %call_dtor.i.i83, %read_dtor.i.i80, %lookup_desc.i.i76, %do_free.i.i72
  tail call void @free(ptr %hdr.i.i69)
  br label %__bucle.src.5.other.exit

__bucle.src.5.other.exit:                         ; preds = %do_release.i, %skip_dtor.i.i75
  %26 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %27 = load ptr, ptr %26, align 8, !tbaa !14
  %28 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %27) #15
  %putchar.i3 = tail call i32 @putchar(i32 10)
  %rc.i5 = load i64, ptr %hdr.i.i69, align 8
  %rc1.i6 = add i64 %rc.i5, -1
  store i64 %rc1.i6, ptr %hdr.i.i69, align 8
  %29 = icmp eq i64 %rc1.i6, 0
  br i1 %29, label %do_free.i7, label %bucle_arc_release.exit19

do_free.i7:                                       ; preds = %__bucle.src.5.other.exit
  %tidp.i8 = getelementptr i8, ptr %20, i64 -8
  %tid.i9 = load i32, ptr %tidp.i8, align 4
  %30 = add i32 %tid.i9, -1
  %31 = icmp ult i32 %30, 63
  br i1 %31, label %lookup_desc.i11, label %skip_dtor.i10

lookup_desc.i11:                                  ; preds = %do_free.i7
  %idx.i12 = zext nneg i32 %tid.i9 to i64
  %slot.i13 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i12
  %desc.i14 = load ptr, ptr %slot.i13, align 8
  %32 = icmp eq ptr %desc.i14, null
  br i1 %32, label %skip_dtor.i10, label %read_dtor.i15

read_dtor.i15:                                    ; preds = %lookup_desc.i11
  %dtorp.i16 = getelementptr inbounds nuw i8, ptr %desc.i14, i64 16
  %dtor.i17 = load ptr, ptr %dtorp.i16, align 8
  %33 = icmp eq ptr %dtor.i17, null
  br i1 %33, label %skip_dtor.i10, label %call_dtor.i18

call_dtor.i18:                                    ; preds = %read_dtor.i15
  tail call void %dtor.i17(ptr nonnull %20)
  br label %skip_dtor.i10

skip_dtor.i10:                                    ; preds = %call_dtor.i18, %read_dtor.i15, %lookup_desc.i11, %do_free.i7
  tail call void @free(ptr %hdr.i.i69)
  br label %bucle_arc_release.exit19

bucle_arc_release.exit19:                         ; preds = %__bucle.src.5.other.exit, %skip_dtor.i10
  store ptr @__bucle.src.8.greeting, ptr @__bucle.src.1.g, align 8
  %34 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.5, i64 2)
  %hdr.i.i.i = getelementptr i8, ptr %34, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %35 = icmp eq i64 %rc.i.i.i, 0
  br i1 %35, label %do_free.i.i.i, label %__bucle.src.8.greeting.exit.i

do_free.i.i.i:                                    ; preds = %bucle_arc_release.exit19
  %tidp.i.i.i = getelementptr i8, ptr %34, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %36 = add i32 %tid.i.i.i, -1
  %37 = icmp ult i32 %36, 63
  br i1 %37, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %38 = icmp eq ptr %desc.i.i.i, null
  br i1 %38, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %39 = icmp eq ptr %dtor.i.i.i, null
  br i1 %39, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %34)
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @free(ptr %hdr.i.i.i)
  br label %__bucle.src.8.greeting.exit.i

__bucle.src.8.greeting.exit.i:                    ; preds = %skip_dtor.i.i.i, %bucle_arc_release.exit19
  %40 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %41 = load ptr, ptr %40, align 8, !tbaa !14
  %42 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %41) #15
  %putchar.i.i = tail call i32 @putchar(i32 10)
  %rc.i.i20 = load i64, ptr %hdr.i.i.i, align 8
  %rc1.i.i = add i64 %rc.i.i20, -1
  store i64 %rc1.i.i, ptr %hdr.i.i.i, align 8
  %43 = icmp eq i64 %rc1.i.i, 0
  br i1 %43, label %do_free.i.i21, label %bucle_arc_release.exit.i

do_free.i.i21:                                    ; preds = %__bucle.src.8.greeting.exit.i
  %tidp.i.i22 = getelementptr i8, ptr %34, i64 -8
  %tid.i.i23 = load i32, ptr %tidp.i.i22, align 4
  %44 = add i32 %tid.i.i23, -1
  %45 = icmp ult i32 %44, 63
  br i1 %45, label %lookup_desc.i.i25, label %skip_dtor.i.i24

lookup_desc.i.i25:                                ; preds = %do_free.i.i21
  %idx.i.i26 = zext nneg i32 %tid.i.i23 to i64
  %slot.i.i27 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i26
  %desc.i.i28 = load ptr, ptr %slot.i.i27, align 8
  %46 = icmp eq ptr %desc.i.i28, null
  br i1 %46, label %skip_dtor.i.i24, label %read_dtor.i.i29

read_dtor.i.i29:                                  ; preds = %lookup_desc.i.i25
  %dtorp.i.i30 = getelementptr inbounds nuw i8, ptr %desc.i.i28, i64 16
  %dtor.i.i31 = load ptr, ptr %dtorp.i.i30, align 8
  %47 = icmp eq ptr %dtor.i.i31, null
  br i1 %47, label %skip_dtor.i.i24, label %call_dtor.i.i32

call_dtor.i.i32:                                  ; preds = %read_dtor.i.i29
  tail call void %dtor.i.i31(ptr nonnull %34)
  br label %skip_dtor.i.i24

skip_dtor.i.i24:                                  ; preds = %call_dtor.i.i32, %read_dtor.i.i29, %lookup_desc.i.i25, %do_free.i.i21
  tail call void @free(ptr %hdr.i.i.i)
  br label %bucle_arc_release.exit.i

bucle_arc_release.exit.i:                         ; preds = %skip_dtor.i.i24, %__bucle.src.8.greeting.exit.i
  %48 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.13, i64 2)
  %hdr.i.i2.i = getelementptr i8, ptr %48, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %49 = icmp eq i64 %rc.i.i3.i, 0
  br i1 %49, label %do_free.i.i4.i, label %__bucle.src.5.other.exit.i

do_free.i.i4.i:                                   ; preds = %bucle_arc_release.exit.i
  %tidp.i.i5.i = getelementptr i8, ptr %48, i64 -8
  %tid.i.i6.i = load i32, ptr %tidp.i.i5.i, align 4
  %50 = add i32 %tid.i.i6.i, -1
  %51 = icmp ult i32 %50, 63
  br i1 %51, label %lookup_desc.i.i8.i, label %skip_dtor.i.i7.i

lookup_desc.i.i8.i:                               ; preds = %do_free.i.i4.i
  %idx.i.i9.i = zext nneg i32 %tid.i.i6.i to i64
  %slot.i.i10.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i9.i
  %desc.i.i11.i = load ptr, ptr %slot.i.i10.i, align 8
  %52 = icmp eq ptr %desc.i.i11.i, null
  br i1 %52, label %skip_dtor.i.i7.i, label %read_dtor.i.i12.i

read_dtor.i.i12.i:                                ; preds = %lookup_desc.i.i8.i
  %dtorp.i.i13.i = getelementptr inbounds nuw i8, ptr %desc.i.i11.i, i64 16
  %dtor.i.i14.i = load ptr, ptr %dtorp.i.i13.i, align 8
  %53 = icmp eq ptr %dtor.i.i14.i, null
  br i1 %53, label %skip_dtor.i.i7.i, label %call_dtor.i.i15.i

call_dtor.i.i15.i:                                ; preds = %read_dtor.i.i12.i
  tail call void %dtor.i.i14.i(ptr nonnull %48)
  br label %skip_dtor.i.i7.i

skip_dtor.i.i7.i:                                 ; preds = %call_dtor.i.i15.i, %read_dtor.i.i12.i, %lookup_desc.i.i8.i, %do_free.i.i4.i
  tail call void @free(ptr %hdr.i.i2.i)
  br label %__bucle.src.5.other.exit.i

__bucle.src.5.other.exit.i:                       ; preds = %skip_dtor.i.i7.i, %bucle_arc_release.exit.i
  %54 = getelementptr inbounds nuw i8, ptr %48, i64 16
  %55 = load ptr, ptr %54, align 8, !tbaa !14
  %56 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %55) #15
  %putchar.i16.i = tail call i32 @putchar(i32 10)
  %rc.i18.i = load i64, ptr %hdr.i.i2.i, align 8
  %rc1.i19.i = add i64 %rc.i18.i, -1
  store i64 %rc1.i19.i, ptr %hdr.i.i2.i, align 8
  %57 = icmp eq i64 %rc1.i19.i, 0
  br i1 %57, label %do_free.i20.i, label %__bucle.src.5.local.exit

do_free.i20.i:                                    ; preds = %__bucle.src.5.other.exit.i
  %tidp.i21.i = getelementptr i8, ptr %48, i64 -8
  %tid.i22.i = load i32, ptr %tidp.i21.i, align 4
  %58 = add i32 %tid.i22.i, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i24.i, label %skip_dtor.i23.i

lookup_desc.i24.i:                                ; preds = %do_free.i20.i
  %idx.i25.i = zext nneg i32 %tid.i22.i to i64
  %slot.i26.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25.i
  %desc.i27.i = load ptr, ptr %slot.i26.i, align 8
  %60 = icmp eq ptr %desc.i27.i, null
  br i1 %60, label %skip_dtor.i23.i, label %read_dtor.i28.i

read_dtor.i28.i:                                  ; preds = %lookup_desc.i24.i
  %dtorp.i29.i = getelementptr inbounds nuw i8, ptr %desc.i27.i, i64 16
  %dtor.i30.i = load ptr, ptr %dtorp.i29.i, align 8
  %61 = icmp eq ptr %dtor.i30.i, null
  br i1 %61, label %skip_dtor.i23.i, label %call_dtor.i31.i

call_dtor.i31.i:                                  ; preds = %read_dtor.i28.i
  tail call void %dtor.i30.i(ptr nonnull %48)
  br label %skip_dtor.i23.i

skip_dtor.i23.i:                                  ; preds = %call_dtor.i31.i, %read_dtor.i28.i, %lookup_desc.i24.i, %do_free.i20.i
  tail call void @free(ptr %hdr.i.i2.i)
  br label %__bucle.src.5.local.exit

__bucle.src.5.local.exit:                         ; preds = %__bucle.src.5.other.exit.i, %skip_dtor.i23.i
  %62 = load ptr, ptr @__bucle.src.1.g, align 8
  %63 = tail call ptr %62()
  %64 = icmp eq ptr %63, null
  br i1 %64, label %bucle_arc_release.exit51.critedge, label %write_cstr.exit33

write_cstr.exit33:                                ; preds = %__bucle.src.5.local.exit
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !14
  %67 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %66) #15
  %putchar.i34 = tail call i32 @putchar(i32 10)
  %hdr.i36 = getelementptr i8, ptr %63, i64 -16
  %rc.i37 = load i64, ptr %hdr.i36, align 8
  %rc1.i38 = add i64 %rc.i37, -1
  store i64 %rc1.i38, ptr %hdr.i36, align 8
  %68 = icmp eq i64 %rc1.i38, 0
  br i1 %68, label %do_free.i39, label %bucle_arc_release.exit51

do_free.i39:                                      ; preds = %write_cstr.exit33
  %tidp.i40 = getelementptr i8, ptr %63, i64 -8
  %tid.i41 = load i32, ptr %tidp.i40, align 4
  %69 = add i32 %tid.i41, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i43, label %skip_dtor.i42

lookup_desc.i43:                                  ; preds = %do_free.i39
  %idx.i44 = zext nneg i32 %tid.i41 to i64
  %slot.i45 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44
  %desc.i46 = load ptr, ptr %slot.i45, align 8
  %71 = icmp eq ptr %desc.i46, null
  br i1 %71, label %skip_dtor.i42, label %read_dtor.i47

read_dtor.i47:                                    ; preds = %lookup_desc.i43
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i46, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %72 = icmp eq ptr %dtor.i49, null
  br i1 %72, label %skip_dtor.i42, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %read_dtor.i47
  tail call void %dtor.i49(ptr nonnull %63)
  br label %skip_dtor.i42

skip_dtor.i42:                                    ; preds = %call_dtor.i50, %read_dtor.i47, %lookup_desc.i43, %do_free.i39
  tail call void @free(ptr %hdr.i36)
  br label %bucle_arc_release.exit51

bucle_arc_release.exit51.critedge:                ; preds = %__bucle.src.5.local.exit
  %73 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @kPascalEmptyStringData) #15
  %putchar.i34.c = tail call i32 @putchar(i32 10)
  br label %bucle_arc_release.exit51

bucle_arc_release.exit51:                         ; preds = %bucle_arc_release.exit51.critedge, %write_cstr.exit33, %skip_dtor.i42
  store ptr @__bucle.src.4.ping, ptr @__bucle.src.1.p, align 8
  %74 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.19, i64 4)
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %76 = load ptr, ptr %75, align 8, !tbaa !14
  %77 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %76) #15
  %putchar.i.i52 = tail call i32 @putchar(i32 10)
  %hdr.i.i53 = getelementptr i8, ptr %74, i64 -16
  %rc.i.i54 = load i64, ptr %hdr.i.i53, align 8
  %rc1.i.i55 = add i64 %rc.i.i54, -1
  store i64 %rc1.i.i55, ptr %hdr.i.i53, align 8
  %78 = icmp eq i64 %rc1.i.i55, 0
  br i1 %78, label %do_free.i.i57, label %__bucle.src.4.ping.exit

do_free.i.i57:                                    ; preds = %bucle_arc_release.exit51
  %tidp.i.i58 = getelementptr i8, ptr %74, i64 -8
  %tid.i.i59 = load i32, ptr %tidp.i.i58, align 4
  %79 = add i32 %tid.i.i59, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i.i61, label %skip_dtor.i.i60

lookup_desc.i.i61:                                ; preds = %do_free.i.i57
  %idx.i.i62 = zext nneg i32 %tid.i.i59 to i64
  %slot.i.i63 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i62
  %desc.i.i64 = load ptr, ptr %slot.i.i63, align 8
  %81 = icmp eq ptr %desc.i.i64, null
  br i1 %81, label %skip_dtor.i.i60, label %read_dtor.i.i65

read_dtor.i.i65:                                  ; preds = %lookup_desc.i.i61
  %dtorp.i.i66 = getelementptr inbounds nuw i8, ptr %desc.i.i64, i64 16
  %dtor.i.i67 = load ptr, ptr %dtorp.i.i66, align 8
  %82 = icmp eq ptr %dtor.i.i67, null
  br i1 %82, label %skip_dtor.i.i60, label %call_dtor.i.i68

call_dtor.i.i68:                                  ; preds = %read_dtor.i.i65
  tail call void %dtor.i.i67(ptr nonnull %74)
  br label %skip_dtor.i.i60

skip_dtor.i.i60:                                  ; preds = %call_dtor.i.i68, %read_dtor.i.i65, %lookup_desc.i.i61, %do_free.i.i57
  tail call void @free(ptr %hdr.i.i53)
  br label %__bucle.src.4.ping.exit

__bucle.src.4.ping.exit:                          ; preds = %bucle_arc_release.exit51, %skip_dtor.i.i60
  store ptr @__bucle.src.4.pong, ptr @__bucle.src.1.p, align 8
  %83 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.22, i64 4)
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %85 = load ptr, ptr %84, align 8, !tbaa !14
  %86 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %85) #15
  %putchar.i.i84 = tail call i32 @putchar(i32 10)
  %hdr.i.i85 = getelementptr i8, ptr %83, i64 -16
  %rc.i.i86 = load i64, ptr %hdr.i.i85, align 8
  %rc1.i.i87 = add i64 %rc.i.i86, -1
  store i64 %rc1.i.i87, ptr %hdr.i.i85, align 8
  %87 = icmp eq i64 %rc1.i.i87, 0
  br i1 %87, label %do_free.i.i89, label %__bucle.src.4.pong.exit

do_free.i.i89:                                    ; preds = %__bucle.src.4.ping.exit
  %tidp.i.i90 = getelementptr i8, ptr %83, i64 -8
  %tid.i.i91 = load i32, ptr %tidp.i.i90, align 4
  %88 = add i32 %tid.i.i91, -1
  %89 = icmp ult i32 %88, 63
  br i1 %89, label %lookup_desc.i.i93, label %skip_dtor.i.i92

lookup_desc.i.i93:                                ; preds = %do_free.i.i89
  %idx.i.i94 = zext nneg i32 %tid.i.i91 to i64
  %slot.i.i95 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i94
  %desc.i.i96 = load ptr, ptr %slot.i.i95, align 8
  %90 = icmp eq ptr %desc.i.i96, null
  br i1 %90, label %skip_dtor.i.i92, label %read_dtor.i.i97

read_dtor.i.i97:                                  ; preds = %lookup_desc.i.i93
  %dtorp.i.i98 = getelementptr inbounds nuw i8, ptr %desc.i.i96, i64 16
  %dtor.i.i99 = load ptr, ptr %dtorp.i.i98, align 8
  %91 = icmp eq ptr %dtor.i.i99, null
  br i1 %91, label %skip_dtor.i.i92, label %call_dtor.i.i100

call_dtor.i.i100:                                 ; preds = %read_dtor.i.i97
  tail call void %dtor.i.i99(ptr nonnull %83)
  br label %skip_dtor.i.i92

skip_dtor.i.i92:                                  ; preds = %call_dtor.i.i100, %read_dtor.i.i97, %lookup_desc.i.i93, %do_free.i.i89
  tail call void @free(ptr %hdr.i.i85)
  br label %__bucle.src.4.pong.exit

__bucle.src.4.pong.exit:                          ; preds = %__bucle.src.4.ping.exit, %skip_dtor.i.i92
  ret i32 0
}

; Function Attrs: uwtable
define internal noundef nonnull ptr @__bucle.src.8.greeting() #0 {
entry:
  %0 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.5, i64 2)
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %1 = icmp eq i64 %rc.i, 0
  br i1 %1, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %2 = add i32 %tid.i, -1
  %3 = icmp ult i32 %2, 63
  br i1 %3, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %4 = icmp eq ptr %desc.i, null
  br i1 %4, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %5 = icmp eq ptr %dtor.i, null
  br i1 %5, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  ret ptr %0
}

; Function Attrs: uwtable
define internal noundef nonnull ptr @__bucle.src.5.other() #0 {
entry:
  %0 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.13, i64 2)
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %1 = icmp eq i64 %rc.i, 0
  br i1 %1, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %2 = add i32 %tid.i, -1
  %3 = icmp ult i32 %2, 63
  br i1 %3, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %4 = icmp eq ptr %desc.i, null
  br i1 %4, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %5 = icmp eq ptr %dtor.i, null
  br i1 %5, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  ret ptr %0
}

; Function Attrs: uwtable
define internal void @__bucle.src.4.ping() #0 {
entry:
  %0 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.19, i64 4)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8, !tbaa !14
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %2) #15
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %4 = icmp eq i64 %rc1.i, 0
  br i1 %4, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %5 = add i32 %tid.i, -1
  %6 = icmp ult i32 %5, 63
  br i1 %6, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %7 = icmp eq ptr %desc.i, null
  br i1 %7, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %8 = icmp eq ptr %dtor.i, null
  br i1 %8, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  ret void
}

; Function Attrs: uwtable
define internal void @__bucle.src.4.pong() #0 {
entry:
  %0 = tail call ptr @pascal_string_from_literal(ptr nonnull @.str.lit.22, i64 4)
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %2 = load ptr, ptr %1, align 8, !tbaa !14
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %2) #15
  %putchar.i = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %0, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %4 = icmp eq i64 %rc1.i, 0
  br i1 %4, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %entry
  %tidp.i = getelementptr i8, ptr %0, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %5 = add i32 %tid.i, -1
  %6 = icmp ult i32 %5, 63
  br i1 %6, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %7 = icmp eq ptr %desc.i, null
  br i1 %7, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %8 = icmp eq ptr %dtor.i, null
  br i1 %8, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %0)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %entry, %skip_dtor.i
  ret void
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !14
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @pascal_strings_init() local_unnamed_addr #5 {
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

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #5 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #6 {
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
declare i64 @llvm.umax.i64(i64, i64) #7

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @pascal_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #5 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #15
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !19
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #15
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #16
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #15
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %7) #15
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #11

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #12 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.7) #15
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #15
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #17
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.2.9) #15
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef %0) #15
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, ptr noundef nonnull @.str.3) #15
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i64 noundef %1) #15
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.14)
  tail call void @exit(i32 noundef 1) #17
  unreachable
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #14

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #14

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #3 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nofree nounwind }
attributes #15 = { nounwind }
attributes #16 = { allocsize(0) }
attributes #17 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2}
!llvm.ident = !{!4}
!llvm.errno.tbaa = !{!5}
!llvm.module.flags = !{!9, !10, !11, !12, !13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/pascalli/runtime\\pascalli_string_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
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
