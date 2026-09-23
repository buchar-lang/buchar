; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@kPascalStringTypeId = internal unnamed_addr global i32 0, align 4
@kPascalStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalEmptyStringData = internal global [1 x i8] zeroinitializer, align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.9 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.14 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.1.15 = private unnamed_addr constant [9 x i8] c"argument\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.20 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i32 @main() local_unnamed_addr {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %2 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %pascal_strings_init.exit

4:                                                ; preds = %entry
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %5 = icmp ugt i32 %count.i.i, 63
  br i1 %5, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %4
  %6 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %4
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kPascalStringDesc, ptr %slot.i.i, align 8
  %7 = add nuw nsw i32 %count.i.i, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
  br label %pascal_strings_init.exit

pascal_strings_init.exit:                         ; preds = %entry, %bucle_arc_register_type.exit.i
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #18
  %8 = tail call ptr @GetCommandLineW() #18
  %9 = call fastcc i64 @scan_command_line(ptr noundef %8, i64 noundef -1, ptr noundef null, ptr noundef %1)
  %10 = add i64 %9, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #18
  %11 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %10)
  %putchar.i = tail call i32 @putchar(i32 10)
  %12 = tail call ptr @bucle_args_get(i64 1)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !16
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %14) #18
  %putchar.i8 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %12, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %16 = icmp eq i64 %rc1.i, 0
  br i1 %16, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %pascal_strings_init.exit
  %tidp.i = getelementptr i8, ptr %12, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %17 = add i32 %tid.i, -1
  %18 = icmp ult i32 %17, 63
  br i1 %18, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %20 = icmp eq ptr %dtor.i, null
  br i1 %20, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %12)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %pascal_strings_init.exit, %skip_dtor.i
  %21 = tail call ptr @bucle_args_get(i64 2)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !16
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %23) #18
  %putchar.i9 = tail call i32 @putchar(i32 10)
  %hdr.i10 = getelementptr i8, ptr %21, i64 -16
  %rc.i11 = load i64, ptr %hdr.i10, align 8
  %rc1.i12 = add i64 %rc.i11, -1
  store i64 %rc1.i12, ptr %hdr.i10, align 8
  %25 = icmp eq i64 %rc1.i12, 0
  br i1 %25, label %do_free.i13, label %bucle_arc_release.exit25

do_free.i13:                                      ; preds = %bucle_arc_release.exit
  %tidp.i14 = getelementptr i8, ptr %21, i64 -8
  %tid.i15 = load i32, ptr %tidp.i14, align 4
  %26 = add i32 %tid.i15, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i17, label %skip_dtor.i16

lookup_desc.i17:                                  ; preds = %do_free.i13
  %idx.i18 = zext nneg i32 %tid.i15 to i64
  %slot.i19 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i18
  %desc.i20 = load ptr, ptr %slot.i19, align 8
  %28 = icmp eq ptr %desc.i20, null
  br i1 %28, label %skip_dtor.i16, label %read_dtor.i21

read_dtor.i21:                                    ; preds = %lookup_desc.i17
  %dtorp.i22 = getelementptr inbounds nuw i8, ptr %desc.i20, i64 16
  %dtor.i23 = load ptr, ptr %dtorp.i22, align 8
  %29 = icmp eq ptr %dtor.i23, null
  br i1 %29, label %skip_dtor.i16, label %call_dtor.i24

call_dtor.i24:                                    ; preds = %read_dtor.i21
  tail call void %dtor.i23(ptr nonnull %21)
  br label %skip_dtor.i16

skip_dtor.i16:                                    ; preds = %call_dtor.i24, %read_dtor.i21, %lookup_desc.i17, %do_free.i13
  tail call void @free(ptr %hdr.i10)
  br label %bucle_arc_release.exit25

bucle_arc_release.exit25:                         ; preds = %bucle_arc_release.exit, %skip_dtor.i16
  %30 = tail call ptr @bucle_args_get(i64 3)
  %31 = load i64, ptr %30, align 8, !tbaa !21
  %32 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %31)
  %putchar.i26 = tail call i32 @putchar(i32 10)
  %hdr.i27 = getelementptr i8, ptr %30, i64 -16
  %rc.i28 = load i64, ptr %hdr.i27, align 8
  %rc1.i29 = add i64 %rc.i28, -1
  store i64 %rc1.i29, ptr %hdr.i27, align 8
  %33 = icmp eq i64 %rc1.i29, 0
  br i1 %33, label %do_free.i30, label %bucle_arc_release.exit42

do_free.i30:                                      ; preds = %bucle_arc_release.exit25
  %tidp.i31 = getelementptr i8, ptr %30, i64 -8
  %tid.i32 = load i32, ptr %tidp.i31, align 4
  %34 = add i32 %tid.i32, -1
  %35 = icmp ult i32 %34, 63
  br i1 %35, label %lookup_desc.i34, label %skip_dtor.i33

lookup_desc.i34:                                  ; preds = %do_free.i30
  %idx.i35 = zext nneg i32 %tid.i32 to i64
  %slot.i36 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i35
  %desc.i37 = load ptr, ptr %slot.i36, align 8
  %36 = icmp eq ptr %desc.i37, null
  br i1 %36, label %skip_dtor.i33, label %read_dtor.i38

read_dtor.i38:                                    ; preds = %lookup_desc.i34
  %dtorp.i39 = getelementptr inbounds nuw i8, ptr %desc.i37, i64 16
  %dtor.i40 = load ptr, ptr %dtorp.i39, align 8
  %37 = icmp eq ptr %dtor.i40, null
  br i1 %37, label %skip_dtor.i33, label %call_dtor.i41

call_dtor.i41:                                    ; preds = %read_dtor.i38
  tail call void %dtor.i40(ptr nonnull %30)
  br label %skip_dtor.i33

skip_dtor.i33:                                    ; preds = %call_dtor.i41, %read_dtor.i38, %lookup_desc.i34, %do_free.i30
  tail call void @free(ptr %hdr.i27)
  br label %bucle_arc_release.exit42

bucle_arc_release.exit42:                         ; preds = %bucle_arc_release.exit25, %skip_dtor.i33
  %38 = tail call ptr @bucle_args_get(i64 4)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 16
  %40 = load ptr, ptr %39, align 8, !tbaa !16
  %41 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %40) #18
  %putchar.i43 = tail call i32 @putchar(i32 10)
  %hdr.i44 = getelementptr i8, ptr %38, i64 -16
  %rc.i45 = load i64, ptr %hdr.i44, align 8
  %rc1.i46 = add i64 %rc.i45, -1
  store i64 %rc1.i46, ptr %hdr.i44, align 8
  %42 = icmp eq i64 %rc1.i46, 0
  br i1 %42, label %do_free.i47, label %bucle_arc_release.exit59

do_free.i47:                                      ; preds = %bucle_arc_release.exit42
  %tidp.i48 = getelementptr i8, ptr %38, i64 -8
  %tid.i49 = load i32, ptr %tidp.i48, align 4
  %43 = add i32 %tid.i49, -1
  %44 = icmp ult i32 %43, 63
  br i1 %44, label %lookup_desc.i51, label %skip_dtor.i50

lookup_desc.i51:                                  ; preds = %do_free.i47
  %idx.i52 = zext nneg i32 %tid.i49 to i64
  %slot.i53 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i52
  %desc.i54 = load ptr, ptr %slot.i53, align 8
  %45 = icmp eq ptr %desc.i54, null
  br i1 %45, label %skip_dtor.i50, label %read_dtor.i55

read_dtor.i55:                                    ; preds = %lookup_desc.i51
  %dtorp.i56 = getelementptr inbounds nuw i8, ptr %desc.i54, i64 16
  %dtor.i57 = load ptr, ptr %dtorp.i56, align 8
  %46 = icmp eq ptr %dtor.i57, null
  br i1 %46, label %skip_dtor.i50, label %call_dtor.i58

call_dtor.i58:                                    ; preds = %read_dtor.i55
  tail call void %dtor.i57(ptr nonnull %38)
  br label %skip_dtor.i50

skip_dtor.i50:                                    ; preds = %call_dtor.i58, %read_dtor.i55, %lookup_desc.i51, %do_free.i47
  tail call void @free(ptr %hdr.i44)
  br label %bucle_arc_release.exit59

bucle_arc_release.exit59:                         ; preds = %bucle_arc_release.exit42, %skip_dtor.i50
  %47 = tail call ptr @bucle_args_get(i64 5)
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %49 = load ptr, ptr %48, align 8, !tbaa !16
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %49) #18
  %putchar.i60 = tail call i32 @putchar(i32 10)
  %hdr.i61 = getelementptr i8, ptr %47, i64 -16
  %rc.i62 = load i64, ptr %hdr.i61, align 8
  %rc1.i63 = add i64 %rc.i62, -1
  store i64 %rc1.i63, ptr %hdr.i61, align 8
  %51 = icmp eq i64 %rc1.i63, 0
  br i1 %51, label %do_free.i64, label %bucle_arc_release.exit76

do_free.i64:                                      ; preds = %bucle_arc_release.exit59
  %tidp.i65 = getelementptr i8, ptr %47, i64 -8
  %tid.i66 = load i32, ptr %tidp.i65, align 4
  %52 = add i32 %tid.i66, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i68, label %skip_dtor.i67

lookup_desc.i68:                                  ; preds = %do_free.i64
  %idx.i69 = zext nneg i32 %tid.i66 to i64
  %slot.i70 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i69
  %desc.i71 = load ptr, ptr %slot.i70, align 8
  %54 = icmp eq ptr %desc.i71, null
  br i1 %54, label %skip_dtor.i67, label %read_dtor.i72

read_dtor.i72:                                    ; preds = %lookup_desc.i68
  %dtorp.i73 = getelementptr inbounds nuw i8, ptr %desc.i71, i64 16
  %dtor.i74 = load ptr, ptr %dtorp.i73, align 8
  %55 = icmp eq ptr %dtor.i74, null
  br i1 %55, label %skip_dtor.i67, label %call_dtor.i75

call_dtor.i75:                                    ; preds = %read_dtor.i72
  tail call void %dtor.i74(ptr nonnull %47)
  br label %skip_dtor.i67

skip_dtor.i67:                                    ; preds = %call_dtor.i75, %read_dtor.i72, %lookup_desc.i68, %do_free.i64
  tail call void @free(ptr %hdr.i61)
  br label %bucle_arc_release.exit76

bucle_arc_release.exit76:                         ; preds = %bucle_arc_release.exit59, %skip_dtor.i67
  %56 = tail call ptr @bucle_args_get(i64 6)
  %57 = load i64, ptr %56, align 8, !tbaa !21
  %58 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %57)
  %putchar.i77 = tail call i32 @putchar(i32 10)
  %hdr.i78 = getelementptr i8, ptr %56, i64 -16
  %rc.i79 = load i64, ptr %hdr.i78, align 8
  %rc1.i80 = add i64 %rc.i79, -1
  store i64 %rc1.i80, ptr %hdr.i78, align 8
  %59 = icmp eq i64 %rc1.i80, 0
  br i1 %59, label %do_free.i81, label %bucle_arc_release.exit93

do_free.i81:                                      ; preds = %bucle_arc_release.exit76
  %tidp.i82 = getelementptr i8, ptr %56, i64 -8
  %tid.i83 = load i32, ptr %tidp.i82, align 4
  %60 = add i32 %tid.i83, -1
  %61 = icmp ult i32 %60, 63
  br i1 %61, label %lookup_desc.i85, label %skip_dtor.i84

lookup_desc.i85:                                  ; preds = %do_free.i81
  %idx.i86 = zext nneg i32 %tid.i83 to i64
  %slot.i87 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i86
  %desc.i88 = load ptr, ptr %slot.i87, align 8
  %62 = icmp eq ptr %desc.i88, null
  br i1 %62, label %skip_dtor.i84, label %read_dtor.i89

read_dtor.i89:                                    ; preds = %lookup_desc.i85
  %dtorp.i90 = getelementptr inbounds nuw i8, ptr %desc.i88, i64 16
  %dtor.i91 = load ptr, ptr %dtorp.i90, align 8
  %63 = icmp eq ptr %dtor.i91, null
  br i1 %63, label %skip_dtor.i84, label %call_dtor.i92

call_dtor.i92:                                    ; preds = %read_dtor.i89
  tail call void %dtor.i91(ptr nonnull %56)
  br label %skip_dtor.i84

skip_dtor.i84:                                    ; preds = %call_dtor.i92, %read_dtor.i89, %lookup_desc.i85, %do_free.i81
  tail call void @free(ptr %hdr.i78)
  br label %bucle_arc_release.exit93

bucle_arc_release.exit93:                         ; preds = %bucle_arc_release.exit76, %skip_dtor.i84
  %64 = tail call ptr @bucle_args_get(i64 7)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 16
  %66 = load ptr, ptr %65, align 8, !tbaa !16
  %67 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %66) #18
  %putchar.i94 = tail call i32 @putchar(i32 10)
  %hdr.i95 = getelementptr i8, ptr %64, i64 -16
  %rc.i96 = load i64, ptr %hdr.i95, align 8
  %rc1.i97 = add i64 %rc.i96, -1
  store i64 %rc1.i97, ptr %hdr.i95, align 8
  %68 = icmp eq i64 %rc1.i97, 0
  br i1 %68, label %do_free.i98, label %bucle_arc_release.exit110

do_free.i98:                                      ; preds = %bucle_arc_release.exit93
  %tidp.i99 = getelementptr i8, ptr %64, i64 -8
  %tid.i100 = load i32, ptr %tidp.i99, align 4
  %69 = add i32 %tid.i100, -1
  %70 = icmp ult i32 %69, 63
  br i1 %70, label %lookup_desc.i102, label %skip_dtor.i101

lookup_desc.i102:                                 ; preds = %do_free.i98
  %idx.i103 = zext nneg i32 %tid.i100 to i64
  %slot.i104 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i103
  %desc.i105 = load ptr, ptr %slot.i104, align 8
  %71 = icmp eq ptr %desc.i105, null
  br i1 %71, label %skip_dtor.i101, label %read_dtor.i106

read_dtor.i106:                                   ; preds = %lookup_desc.i102
  %dtorp.i107 = getelementptr inbounds nuw i8, ptr %desc.i105, i64 16
  %dtor.i108 = load ptr, ptr %dtorp.i107, align 8
  %72 = icmp eq ptr %dtor.i108, null
  br i1 %72, label %skip_dtor.i101, label %call_dtor.i109

call_dtor.i109:                                   ; preds = %read_dtor.i106
  tail call void %dtor.i108(ptr nonnull %64)
  br label %skip_dtor.i101

skip_dtor.i101:                                   ; preds = %call_dtor.i109, %read_dtor.i106, %lookup_desc.i102, %do_free.i98
  tail call void @free(ptr %hdr.i95)
  br label %bucle_arc_release.exit110

bucle_arc_release.exit110:                        ; preds = %bucle_arc_release.exit93, %skip_dtor.i101
  %73 = tail call ptr @bucle_args_get(i64 0)
  %74 = load i64, ptr %73, align 8, !tbaa !21
  %75 = icmp sgt i64 %74, 0
  %76 = select i1 %75, ptr @.str.true, ptr @.str.false
  %77 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %76)
  %putchar.i111 = tail call i32 @putchar(i32 10)
  %hdr.i112 = getelementptr i8, ptr %73, i64 -16
  %rc.i113 = load i64, ptr %hdr.i112, align 8
  %rc1.i114 = add i64 %rc.i113, -1
  store i64 %rc1.i114, ptr %hdr.i112, align 8
  %78 = icmp eq i64 %rc1.i114, 0
  br i1 %78, label %do_free.i115, label %bucle_arc_release.exit127

do_free.i115:                                     ; preds = %bucle_arc_release.exit110
  %tidp.i116 = getelementptr i8, ptr %73, i64 -8
  %tid.i117 = load i32, ptr %tidp.i116, align 4
  %79 = add i32 %tid.i117, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i119, label %skip_dtor.i118

lookup_desc.i119:                                 ; preds = %do_free.i115
  %idx.i120 = zext nneg i32 %tid.i117 to i64
  %slot.i121 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i120
  %desc.i122 = load ptr, ptr %slot.i121, align 8
  %81 = icmp eq ptr %desc.i122, null
  br i1 %81, label %skip_dtor.i118, label %read_dtor.i123

read_dtor.i123:                                   ; preds = %lookup_desc.i119
  %dtorp.i124 = getelementptr inbounds nuw i8, ptr %desc.i122, i64 16
  %dtor.i125 = load ptr, ptr %dtorp.i124, align 8
  %82 = icmp eq ptr %dtor.i125, null
  br i1 %82, label %skip_dtor.i118, label %call_dtor.i126

call_dtor.i126:                                   ; preds = %read_dtor.i123
  tail call void %dtor.i125(ptr nonnull %73)
  br label %skip_dtor.i118

skip_dtor.i118:                                   ; preds = %call_dtor.i126, %read_dtor.i123, %lookup_desc.i119, %do_free.i115
  tail call void @free(ptr %hdr.i112)
  br label %bucle_arc_release.exit127

bucle_arc_release.exit127:                        ; preds = %bucle_arc_release.exit110, %skip_dtor.i118
  %83 = tail call ptr @bucle_args_get(i64 8)
  %84 = load i64, ptr %83, align 8, !tbaa !21
  %85 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %84)
  %putchar.i128 = tail call i32 @putchar(i32 10)
  %hdr.i129 = getelementptr i8, ptr %83, i64 -16
  %rc.i130 = load i64, ptr %hdr.i129, align 8
  %rc1.i131 = add i64 %rc.i130, -1
  store i64 %rc1.i131, ptr %hdr.i129, align 8
  %86 = icmp eq i64 %rc1.i131, 0
  br i1 %86, label %do_free.i132, label %bucle_arc_release.exit144

do_free.i132:                                     ; preds = %bucle_arc_release.exit127
  %tidp.i133 = getelementptr i8, ptr %83, i64 -8
  %tid.i134 = load i32, ptr %tidp.i133, align 4
  %87 = add i32 %tid.i134, -1
  %88 = icmp ult i32 %87, 63
  br i1 %88, label %lookup_desc.i136, label %skip_dtor.i135

lookup_desc.i136:                                 ; preds = %do_free.i132
  %idx.i137 = zext nneg i32 %tid.i134 to i64
  %slot.i138 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i137
  %desc.i139 = load ptr, ptr %slot.i138, align 8
  %89 = icmp eq ptr %desc.i139, null
  br i1 %89, label %skip_dtor.i135, label %read_dtor.i140

read_dtor.i140:                                   ; preds = %lookup_desc.i136
  %dtorp.i141 = getelementptr inbounds nuw i8, ptr %desc.i139, i64 16
  %dtor.i142 = load ptr, ptr %dtorp.i141, align 8
  %90 = icmp eq ptr %dtor.i142, null
  br i1 %90, label %skip_dtor.i135, label %call_dtor.i143

call_dtor.i143:                                   ; preds = %read_dtor.i140
  tail call void %dtor.i142(ptr nonnull %83)
  br label %skip_dtor.i135

skip_dtor.i135:                                   ; preds = %call_dtor.i143, %read_dtor.i140, %lookup_desc.i136, %do_free.i132
  tail call void @free(ptr %hdr.i129)
  br label %bucle_arc_release.exit144

bucle_arc_release.exit144:                        ; preds = %bucle_arc_release.exit127, %skip_dtor.i135
  %91 = tail call ptr @bucle_args_get(i64 1)
  %hdr.i145 = getelementptr i8, ptr %91, i64 -16
  %rc.i146 = load i64, ptr %hdr.i145, align 4
  %92 = icmp eq i64 %rc.i146, 0
  br i1 %92, label %do_free.i150, label %bucle_arc_release.exit162

do_free.i150:                                     ; preds = %bucle_arc_release.exit144
  %tidp.i151 = getelementptr i8, ptr %91, i64 -8
  %tid.i152 = load i32, ptr %tidp.i151, align 4
  %93 = add i32 %tid.i152, -1
  %94 = icmp ult i32 %93, 63
  br i1 %94, label %lookup_desc.i154, label %skip_dtor.i153

lookup_desc.i154:                                 ; preds = %do_free.i150
  %idx.i155 = zext nneg i32 %tid.i152 to i64
  %slot.i156 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i155
  %desc.i157 = load ptr, ptr %slot.i156, align 8
  %95 = icmp eq ptr %desc.i157, null
  br i1 %95, label %skip_dtor.i153, label %read_dtor.i158

read_dtor.i158:                                   ; preds = %lookup_desc.i154
  %dtorp.i159 = getelementptr inbounds nuw i8, ptr %desc.i157, i64 16
  %dtor.i160 = load ptr, ptr %dtorp.i159, align 8
  %96 = icmp eq ptr %dtor.i160, null
  br i1 %96, label %skip_dtor.i153, label %call_dtor.i161

call_dtor.i161:                                   ; preds = %read_dtor.i158
  tail call void %dtor.i160(ptr nonnull %91)
  br label %skip_dtor.i153

skip_dtor.i153:                                   ; preds = %call_dtor.i161, %read_dtor.i158, %lookup_desc.i154, %do_free.i150
  tail call void @free(ptr %hdr.i145)
  br label %bucle_arc_release.exit162

bucle_arc_release.exit162:                        ; preds = %bucle_arc_release.exit144, %skip_dtor.i153
  %97 = getelementptr inbounds nuw i8, ptr %91, i64 16
  %98 = load ptr, ptr %97, align 8, !tbaa !16
  %99 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %98) #18
  %putchar.i163 = tail call i32 @putchar(i32 10)
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #18
  %100 = tail call ptr @GetCommandLineW() #18
  %101 = call fastcc i64 @scan_command_line(ptr noundef %100, i64 noundef -1, ptr noundef null, ptr noundef %0)
  %102 = add i64 %101, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #18
  %.not197 = icmp slt i64 %102, 1
  br i1 %.not197, label %for.exit3, label %for.body1

for.body1:                                        ; preds = %bucle_arc_release.exit162, %bucle_arc_release.exit179
  %.0199 = phi i64 [ %105, %bucle_arc_release.exit179 ], [ 0, %bucle_arc_release.exit162 ]
  %.07198 = phi i64 [ %111, %bucle_arc_release.exit179 ], [ 1, %bucle_arc_release.exit162 ]
  %103 = tail call ptr @bucle_args_get(i64 %.07198)
  %104 = load i64, ptr %103, align 8, !tbaa !21
  %105 = add i64 %104, %.0199
  %hdr.i164 = getelementptr i8, ptr %103, i64 -16
  %rc.i165 = load i64, ptr %hdr.i164, align 8
  %rc1.i166 = add i64 %rc.i165, -1
  store i64 %rc1.i166, ptr %hdr.i164, align 8
  %106 = icmp eq i64 %rc1.i166, 0
  br i1 %106, label %do_free.i167, label %bucle_arc_release.exit179

do_free.i167:                                     ; preds = %for.body1
  %tidp.i168 = getelementptr i8, ptr %103, i64 -8
  %tid.i169 = load i32, ptr %tidp.i168, align 4
  %107 = add i32 %tid.i169, -1
  %108 = icmp ult i32 %107, 63
  br i1 %108, label %lookup_desc.i171, label %skip_dtor.i170

lookup_desc.i171:                                 ; preds = %do_free.i167
  %idx.i172 = zext nneg i32 %tid.i169 to i64
  %slot.i173 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i172
  %desc.i174 = load ptr, ptr %slot.i173, align 8
  %109 = icmp eq ptr %desc.i174, null
  br i1 %109, label %skip_dtor.i170, label %read_dtor.i175

read_dtor.i175:                                   ; preds = %lookup_desc.i171
  %dtorp.i176 = getelementptr inbounds nuw i8, ptr %desc.i174, i64 16
  %dtor.i177 = load ptr, ptr %dtorp.i176, align 8
  %110 = icmp eq ptr %dtor.i177, null
  br i1 %110, label %skip_dtor.i170, label %call_dtor.i178

call_dtor.i178:                                   ; preds = %read_dtor.i175
  tail call void %dtor.i177(ptr nonnull %103)
  br label %skip_dtor.i170

skip_dtor.i170:                                   ; preds = %call_dtor.i178, %read_dtor.i175, %lookup_desc.i171, %do_free.i167
  tail call void @free(ptr %hdr.i164)
  br label %bucle_arc_release.exit179

bucle_arc_release.exit179:                        ; preds = %for.body1, %skip_dtor.i170
  %111 = add i64 %.07198, 1
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #18
  %112 = tail call ptr @GetCommandLineW() #18
  %113 = call fastcc i64 @scan_command_line(ptr noundef %112, i64 noundef -1, ptr noundef null, ptr noundef %0)
  %114 = add i64 %113, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #18
  %.not = icmp sgt i64 %111, %114
  br i1 %.not, label %for.exit3, label %for.body1

for.exit3:                                        ; preds = %bucle_arc_release.exit179, %bucle_arc_release.exit162
  %.0.lcssa = phi i64 [ 0, %bucle_arc_release.exit162 ], [ %105, %bucle_arc_release.exit179 ]
  %115 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %.0.lcssa)
  %putchar.i180 = tail call i32 @putchar(i32 10)
  %rc.i182 = load i64, ptr %hdr.i145, align 4
  %rc1.i183 = add i64 %rc.i182, -1
  store i64 %rc1.i183, ptr %hdr.i145, align 4
  %116 = icmp eq i64 %rc1.i183, 0
  br i1 %116, label %do_free.i184, label %bucle_arc_release.exit196

do_free.i184:                                     ; preds = %for.exit3
  %tidp.i185 = getelementptr i8, ptr %91, i64 -8
  %tid.i186 = load i32, ptr %tidp.i185, align 4
  %117 = add i32 %tid.i186, -1
  %118 = icmp ult i32 %117, 63
  br i1 %118, label %lookup_desc.i188, label %skip_dtor.i187

lookup_desc.i188:                                 ; preds = %do_free.i184
  %idx.i189 = zext nneg i32 %tid.i186 to i64
  %slot.i190 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i189
  %desc.i191 = load ptr, ptr %slot.i190, align 8
  %119 = icmp eq ptr %desc.i191, null
  br i1 %119, label %skip_dtor.i187, label %read_dtor.i192

read_dtor.i192:                                   ; preds = %lookup_desc.i188
  %dtorp.i193 = getelementptr inbounds nuw i8, ptr %desc.i191, i64 16
  %dtor.i194 = load ptr, ptr %dtorp.i193, align 8
  %120 = icmp eq ptr %dtor.i194, null
  br i1 %120, label %skip_dtor.i187, label %call_dtor.i195

call_dtor.i195:                                   ; preds = %read_dtor.i192
  tail call void %dtor.i194(ptr nonnull %91)
  br label %skip_dtor.i187

skip_dtor.i187:                                   ; preds = %call_dtor.i195, %read_dtor.i192, %lookup_desc.i188, %do_free.i184
  tail call void @free(ptr %hdr.i145)
  br label %bucle_arc_release.exit196

bucle_arc_release.exit196:                        ; preds = %for.exit3, %skip_dtor.i187
  ret i32 0
}

; Function Attrs: nofree nounwind
define void @write_i64(i64 %0) local_unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.i64, i64 %0)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define void @write_bool(i1 %0) local_unnamed_addr #0 {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @.fmt.bool, ptr nonnull %1)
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

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #1 {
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
define internal void @pascal_string_arc_destructor(ptr noundef readonly captures(none) %0) #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !16
  tail call void @free(ptr noundef %3)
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

; Function Attrs: nofree nounwind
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @pascal_string_length(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = load i64, ptr %0, align 8, !tbaa !21
  br label %5

5:                                                ; preds = %1, %3
  %6 = phi i64 [ %4, %3 ], [ 0, %1 ]
  ret i64 %6
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = load i32, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  store i32 %count.i4.pre.i, ptr @kPascalStringTypeId, align 4, !tbaa !7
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #18
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !22
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str, i64 noundef %21) #18
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #19
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %pascal_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str) #18
  unreachable

pascal_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !16
  store i8 0, ptr %26, align 1, !tbaa !23
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr readonly align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !23
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !21
  ret ptr %payload.i.i
}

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
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %7) #18
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #5

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #12 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.7) #18
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #13

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.2.9) #18
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef %0) #18
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.bool, ptr noundef nonnull @.str.3) #18
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.fmt.i64, i64 noundef %1) #18
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.20)
  tail call void @exit(i32 noundef 1) #20
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local i64 @bucle_args_count() local_unnamed_addr #14 {
  %1 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #18
  %2 = tail call ptr @GetCommandLineW() #18
  %3 = call fastcc i64 @scan_command_line(ptr noundef %2, i64 noundef -1, ptr noundef null, ptr noundef %1)
  %4 = add i64 %3, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #18
  ret i64 %4
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #15

declare dso_local ptr @GetCommandLineW() local_unnamed_addr #16

; Function Attrs: nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc i64 @scan_command_line(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef nonnull writeonly captures(none) initializes((0, 8)) %3) unnamed_addr #17 {
  store i64 0, ptr %3, align 8, !tbaa !24
  %5 = icmp eq i64 %1, 0
  %6 = icmp eq ptr %2, null
  br label %7

7:                                                ; preds = %24, %4
  %8 = phi i64 [ 0, %4 ], [ %25, %24 ]
  %9 = phi i32 [ 0, %4 ], [ %26, %24 ]
  %10 = phi ptr [ %0, %4 ], [ %27, %24 ]
  %11 = load i16, ptr %10, align 2, !tbaa !25
  switch i16 %11, label %15 [
    i16 0, label %.preheader58
    i16 34, label %12
  ]

12:                                               ; preds = %7
  %13 = icmp eq i32 %9, 0
  %14 = zext i1 %13 to i32
  br label %24

15:                                               ; preds = %7
  %16 = icmp eq i32 %9, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  switch i16 %11, label %18 [
    i16 32, label %.preheader58
    i16 9, label %.preheader58
  ]

.preheader58:                                     ; preds = %7, %17, %17
  br label %28

18:                                               ; preds = %17, %15
  br i1 %5, label %19, label %24

19:                                               ; preds = %18
  br i1 %6, label %22, label %20

20:                                               ; preds = %19
  %21 = getelementptr inbounds i16, ptr %2, i64 %8
  store i16 %11, ptr %21, align 2, !tbaa !25
  br label %22

22:                                               ; preds = %19, %20
  %23 = add i64 %8, 1
  store i64 %23, ptr %3, align 8, !tbaa !24
  br label %24

24:                                               ; preds = %18, %22, %12
  %25 = phi i64 [ %8, %12 ], [ %23, %22 ], [ %8, %18 ]
  %26 = phi i32 [ %14, %12 ], [ %9, %22 ], [ %9, %18 ]
  %27 = getelementptr inbounds nuw i8, ptr %10, i64 2
  br label %7

.loopexit57:                                      ; preds = %110, %110, %.loopexit
  %.ph = phi i32 [ %69, %.loopexit ], [ 0, %110 ], [ 0, %110 ]
  br label %28

28:                                               ; preds = %.preheader58, %.loopexit57
  %29 = phi i16 [ %106, %.loopexit57 ], [ %11, %.preheader58 ]
  %30 = phi i64 [ %105, %.loopexit57 ], [ %8, %.preheader58 ]
  %31 = phi i32 [ %.ph, %.loopexit57 ], [ 0, %.preheader58 ]
  %32 = phi i64 [ %40, %.loopexit57 ], [ 0, %.preheader58 ]
  %33 = phi ptr [ %70, %.loopexit57 ], [ %10, %.preheader58 ]
  br label %34

34:                                               ; preds = %37, %28
  %35 = phi i16 [ %29, %28 ], [ %.pre, %37 ]
  %36 = phi ptr [ %33, %28 ], [ %38, %37 ]
  switch i16 %35, label %39 [
    i16 32, label %37
    i16 9, label %37
    i16 0, label %120
  ]

37:                                               ; preds = %34, %34
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 2
  %.pre = load i16, ptr %38, align 2, !tbaa !25
  br label %34, !llvm.loop !27

39:                                               ; preds = %34
  %40 = add i64 %32, 1
  %41 = icmp eq i64 %40, %1
  br label %42

42:                                               ; preds = %117, %39
  %43 = phi i64 [ %30, %39 ], [ %118, %117 ]
  %44 = phi i32 [ %31, %39 ], [ %69, %117 ]
  %45 = phi ptr [ %36, %39 ], [ %119, %117 ]
  br label %46

46:                                               ; preds = %50, %42
  %47 = phi ptr [ %45, %42 ], [ %51, %50 ]
  %48 = phi i64 [ 0, %42 ], [ %52, %50 ]
  %49 = load i16, ptr %47, align 2, !tbaa !25
  switch i16 %49, label %.loopexit4 [
    i16 92, label %50
    i16 34, label %53
  ]

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %52 = add i64 %48, 1
  br label %46, !llvm.loop !29

53:                                               ; preds = %46
  %54 = and i64 %48, 1
  %55 = icmp eq i64 %54, 0
  br i1 %55, label %56, label %64

56:                                               ; preds = %53
  %57 = icmp eq i32 %44, 0
  br i1 %57, label %62, label %58

58:                                               ; preds = %56
  %59 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %60 = load i16, ptr %59, align 2, !tbaa !25
  %61 = icmp eq i16 %60, 34
  br i1 %61, label %64, label %62

62:                                               ; preds = %58, %56
  %63 = zext i1 %57 to i32
  br label %64

64:                                               ; preds = %58, %62, %53
  %65 = phi i32 [ %44, %53 ], [ %63, %62 ], [ 1, %58 ]
  %66 = phi ptr [ %47, %53 ], [ %47, %62 ], [ %59, %58 ]
  %67 = phi i1 [ %41, %53 ], [ false, %62 ], [ %41, %58 ]
  %68 = sdiv i64 %48, 2
  br label %.loopexit4

.loopexit4:                                       ; preds = %46, %64
  %69 = phi i32 [ %65, %64 ], [ %44, %46 ]
  %70 = phi ptr [ %66, %64 ], [ %47, %46 ]
  %71 = phi i1 [ %67, %64 ], [ %41, %46 ]
  %72 = phi i64 [ %68, %64 ], [ %48, %46 ]
  %73 = icmp sgt i64 %72, 0
  br i1 %73, label %74, label %.loopexit

74:                                               ; preds = %.loopexit4
  %75 = and i64 %72, 1
  %76 = icmp eq i64 %75, 0
  br i1 %76, label %86, label %77

77:                                               ; preds = %74
  br i1 %41, label %78, label %83

78:                                               ; preds = %77
  br i1 %6, label %81, label %79

79:                                               ; preds = %78
  %80 = getelementptr inbounds i16, ptr %2, i64 %43
  store i16 92, ptr %80, align 2, !tbaa !25
  br label %81

81:                                               ; preds = %79, %78
  %82 = add i64 %43, 1
  store i64 %82, ptr %3, align 8, !tbaa !24
  br label %83

83:                                               ; preds = %81, %77
  %84 = phi i64 [ %43, %77 ], [ %82, %81 ]
  %85 = add nsw i64 %72, -1
  br label %86

86:                                               ; preds = %83, %74
  %87 = phi i64 [ %43, %74 ], [ %84, %83 ]
  %88 = phi i64 [ %72, %74 ], [ %85, %83 ]
  %89 = phi i64 [ poison, %74 ], [ %84, %83 ]
  %90 = icmp eq i64 %72, 1
  br i1 %90, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %86, %101
  %91 = phi i64 [ %102, %101 ], [ %87, %86 ]
  %92 = phi i64 [ %103, %101 ], [ %88, %86 ]
  br i1 %41, label %93, label %101

93:                                               ; preds = %.preheader
  br i1 %6, label %.thread3, label %95

.thread3:                                         ; preds = %93
  %94 = add i64 %91, 1
  br label %99

95:                                               ; preds = %93
  %96 = getelementptr inbounds i16, ptr %2, i64 %91
  store i16 92, ptr %96, align 2, !tbaa !25
  %97 = add i64 %91, 1
  %98 = getelementptr inbounds i16, ptr %2, i64 %97
  store i16 92, ptr %98, align 2, !tbaa !25
  br label %99

99:                                               ; preds = %.thread3, %95
  %.sink = phi i64 [ %94, %.thread3 ], [ %97, %95 ]
  %100 = add i64 %.sink, 1
  store i64 %100, ptr %3, align 8, !tbaa !24
  br label %101

101:                                              ; preds = %.preheader, %99
  %102 = phi i64 [ %100, %99 ], [ %91, %.preheader ]
  %103 = add nsw i64 %92, -2
  %104 = icmp sgt i64 %92, 2
  br i1 %104, label %.preheader, label %.loopexit, !llvm.loop !30

.loopexit:                                        ; preds = %101, %86, %.loopexit4
  %105 = phi i64 [ %43, %.loopexit4 ], [ %89, %86 ], [ %102, %101 ]
  %106 = load i16, ptr %70, align 2, !tbaa !25
  %107 = icmp eq i16 %106, 0
  br i1 %107, label %.loopexit57, label %108

108:                                              ; preds = %.loopexit
  %109 = icmp eq i32 %69, 0
  br i1 %109, label %110, label %111

110:                                              ; preds = %108
  switch i16 %106, label %111 [
    i16 32, label %.loopexit57
    i16 9, label %.loopexit57
  ]

111:                                              ; preds = %110, %108
  br i1 %71, label %112, label %117

112:                                              ; preds = %111
  br i1 %6, label %115, label %113

113:                                              ; preds = %112
  %114 = getelementptr inbounds i16, ptr %2, i64 %105
  store i16 %106, ptr %114, align 2, !tbaa !25
  br label %115

115:                                              ; preds = %112, %113
  %116 = add i64 %105, 1
  store i64 %116, ptr %3, align 8, !tbaa !24
  br label %117

117:                                              ; preds = %111, %115
  %118 = phi i64 [ %116, %115 ], [ %105, %111 ]
  %119 = getelementptr inbounds nuw i8, ptr %70, i64 2
  br label %42

120:                                              ; preds = %34
  %121 = add i64 %32, 1
  ret i64 %121
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #15

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_args_get(i64 noundef %0) local_unnamed_addr #14 {
  %2 = alloca i64, align 8
  %3 = tail call ptr @GetCommandLineW() #18
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #18
  %4 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef null, ptr noundef %2)
  %5 = icmp slt i64 %0, 0
  br i1 %5, label %11, label %6

6:                                                ; preds = %1
  %7 = icmp sge i64 %0, %4
  %8 = load i64, ptr %2, align 8
  %9 = icmp eq i64 %8, 0
  %10 = select i1 %7, i1 true, i1 %9
  br i1 %10, label %11, label %13

11:                                               ; preds = %6, %1
  %12 = tail call ptr @bucle_string_arc_from_bytes(ptr noundef nonnull @.str.14, i64 noundef 0) #18
  br label %43

13:                                               ; preds = %6
  %14 = icmp slt i64 %8, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %13
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.15, i64 noundef range(i64 1, 0) %8) #18
  unreachable

16:                                               ; preds = %13
  %17 = shl nuw i64 %8, 1
  %18 = tail call ptr @malloc(i64 noundef %17) #19
  %19 = icmp eq ptr %18, null
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.15) #18
  unreachable

21:                                               ; preds = %16
  %22 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef nonnull %18, ptr noundef %2)
  %23 = load i64, ptr %2, align 8, !tbaa !24
  %24 = trunc i64 %23 to i32
  %25 = icmp slt i32 %24, 1
  br i1 %25, label %31, label %26

26:                                               ; preds = %21
  %27 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %18, i32 noundef %24, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #18
  %28 = sext i32 %27 to i64
  %29 = icmp slt i32 %27, 0
  br i1 %29, label %30, label %31

30:                                               ; preds = %26
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.15, i64 noundef range(i64 -2147483648, 2147483648) %28) #18
  unreachable

31:                                               ; preds = %21, %26
  %32 = phi i64 [ %28, %26 ], [ 0, %21 ]
  %33 = phi i32 [ %27, %26 ], [ 0, %21 ]
  %34 = tail call i64 @llvm.umax.i64(i64 range(i64 -2147483648, 2147483648) %32, i64 1)
  %35 = tail call ptr @malloc(i64 noundef %34) #19
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %31
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.15) #18
  unreachable

38:                                               ; preds = %31
  br i1 %25, label %41, label %39

39:                                               ; preds = %38
  %40 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %18, i32 noundef %24, ptr noundef nonnull %35, i32 noundef %33, ptr noundef null, ptr noundef null) #18
  br label %41

41:                                               ; preds = %38, %39
  %42 = tail call ptr @bucle_string_arc_from_bytes(ptr noundef nonnull %35, i64 noundef %32) #18
  tail call void @free(ptr noundef nonnull %35)
  tail call void @free(ptr noundef nonnull %18)
  br label %43

43:                                               ; preds = %41, %11
  %44 = phi ptr [ %12, %11 ], [ %42, %41 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #18
  ret ptr %44
}

declare dso_local i32 @WideCharToMultiByte(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #16

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { nounwind }
attributes #19 = { allocsize(0) }
attributes #20 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!0, !2, !4}
!llvm.ident = !{!6}
!llvm.errno.tbaa = !{!7}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/pascalli/runtime/pascalli_string_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_args_rt.c", directory: "<build>")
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
!21 = !{!17, !18, i64 0}
!22 = !{!17, !18, i64 8}
!23 = !{!9, !9, i64 0}
!24 = !{!18, !18, i64 0}
!25 = !{!26, !26, i64 0}
!26 = !{!"short", !9, i64 0}
!27 = distinct !{!27, !28}
!28 = !{!"llvm.loop.mustprogress"}
!29 = distinct !{!29, !28}
!30 = distinct !{!30, !28}
