; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%BucharDynArray = type { ptr, ptr, i64, i64, i64, ptr }
%BucleArcHeader = type { i64, i32, i32 }

@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.buchar.i64.noeol = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.buchar.fixed.capacity = private unnamed_addr constant [76 x i8] c"runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\0A\00", align 1
@kBucharDynArrayTypeId = internal global i32 0
@.str.buchar_dynarray_typename = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@kBucharDynArrayDesc = internal constant %BucleArcTypeDesc { ptr @.str.buchar_dynarray_typename, i64 48, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = internal global [64 x ptr] zeroinitializer
@bucle_arc_count = internal global i32 1

define i64 @main() {
entry:
  %0 = alloca ptr, align 8
  %1 = call ptr @buchar_dynarray_new(i64 1, i64 8)
  call void @buchar_dynarray_set_extent(ptr %1, i64 0, i64 4)
  call void @buchar_dynarray_commit(ptr %1)
  store ptr %1, ptr %0, align 8
  %2 = load ptr, ptr %0, align 8
  %3 = load ptr, ptr %0, align 8
  %4 = call i64 @buchar_dynarray_dimension(ptr %3, i64 0)
  call void @buchar_print_i64_noeol(i64 %4)
  call void @write_newline()
  ret i64 0
}

define internal ptr @buchar_dynarray_new(i64 %0, i64 %1) {
entry:
  call void @buchar_dynarray_init()
  %tid = load i32, ptr @kBucharDynArrayTypeId, align 4
  %arr = call ptr @bucle_arc_alloc(i32 %tid)
  %shape = call ptr @calloc(i64 %0, i64 8)
  %2 = getelementptr inbounds nuw %BucharDynArray, ptr %arr, i32 0, i32 0
  store ptr null, ptr %2, align 8
  %3 = getelementptr inbounds nuw %BucharDynArray, ptr %arr, i32 0, i32 1
  store ptr %shape, ptr %3, align 8
  %4 = getelementptr inbounds nuw %BucharDynArray, ptr %arr, i32 0, i32 2
  store i64 %0, ptr %4, align 4
  %5 = getelementptr inbounds nuw %BucharDynArray, ptr %arr, i32 0, i32 3
  store i64 0, ptr %5, align 4
  %6 = getelementptr inbounds nuw %BucharDynArray, ptr %arr, i32 0, i32 4
  store i64 %1, ptr %6, align 4
  %7 = getelementptr inbounds nuw %BucharDynArray, ptr %arr, i32 0, i32 5
  store ptr null, ptr %7, align 8
  ret ptr %arr
}

define void @buchar_dynarray_set_extent(ptr %0, i64 %1, i64 %2) {
entry:
  %3 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 1
  %shape = load ptr, ptr %3, align 8
  %extslot = getelementptr i64, ptr %shape, i64 %1
  store i64 %2, ptr %extslot, align 4
  ret void
}

define void @buchar_dynarray_commit(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 1
  %shape = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 2
  %rank = load i64, ptr %2, align 4
  %3 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 4
  %esz = load i64, ptr %3, align 4
  br label %prod.head

prod.head:                                        ; preds = %prod.body, %entry
  %d = phi i64 [ 0, %entry ], [ %d2, %prod.body ]
  %prod = phi i64 [ 1, %entry ], [ %prod2, %prod.body ]
  %4 = icmp slt i64 %d, %rank
  br i1 %4, label %prod.body, label %prod.done

prod.body:                                        ; preds = %prod.head
  %5 = getelementptr i64, ptr %shape, i64 %d
  %ext = load i64, ptr %5, align 4
  %prod2 = mul i64 %prod, %ext
  %d2 = add i64 %d, 1
  br label %prod.head

prod.done:                                        ; preds = %prod.head
  %6 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 0
  %olddata = load ptr, ptr %6, align 8
  call void @free(ptr %olddata)
  %data = call ptr @calloc(i64 %prod, i64 %esz)
  %7 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 0
  store ptr %data, ptr %7, align 8
  %8 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 3
  store i64 %prod, ptr %8, align 4
  ret void
}

define i64 @buchar_dynarray_dimension(ptr %0, i64 %1) {
entry:
  %2 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 1
  %shape = load ptr, ptr %2, align 8
  %dimslot = getelementptr i64, ptr %shape, i64 %1
  %3 = load i64, ptr %dimslot, align 4
  ret i64 %3
}

define void @buchar_print_i64_noeol(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.i64.noeol, i64 %0)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)

define internal void @buchar_fixed_string_capacity_error(i64 %0, i64 %1) {
entry:
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.fixed.capacity, i64 %0, i64 %1)
  call void @exit(i32 1)
  unreachable
}

declare void @exit(i32)

declare ptr @calloc(i64, i64)

define ptr @bucle_arc_alloc(i32 %0) {
entry:
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds [64 x ptr], ptr @bucle_arc_registry, i32 0, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %szp = getelementptr inbounds nuw %BucleArcTypeDesc, ptr %desc, i32 0, i32 1
  %psize = load i64, ptr %szp, align 4
  %total = add i64 16, %psize
  %hdr = call ptr @malloc(i64 %total)
  %1 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 0
  store i64 1, ptr %1, align 4
  %2 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 1
  store i32 %0, ptr %2, align 4
  %3 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 2
  store i32 0, ptr %3, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  ret ptr %payload
}

define void @buchar_dynarray_init() {
entry:
  %tid = load i32, ptr @kBucharDynArrayTypeId, align 4
  %0 = icmp ne i32 %tid, 0
  br i1 %0, label %exit, label %do_reg

do_reg:                                           ; preds = %entry
  %new_tid = call i32 @bucle_arc_register_type(ptr @kBucharDynArrayDesc)
  store i32 %new_tid, ptr @kBucharDynArrayTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

define i32 @bucle_arc_register_type(ptr %0) {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [64 x ptr], ptr @bucle_arc_registry, i32 0, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

define void @buchar_dynarray_arc_destructor(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 0
  %data = load ptr, ptr %1, align 8
  %2 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 1
  %shape = load ptr, ptr %2, align 8
  %3 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 5
  %edesc = load ptr, ptr %3, align 8
  %4 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 3
  %cap = load i64, ptr %4, align 4
  %5 = getelementptr inbounds nuw %BucharDynArray, ptr %0, i32 0, i32 4
  %esz = load i64, ptr %5, align 4
  call void @buchar_arc_elems_release_n(ptr %edesc, ptr %data, i64 %cap, i64 %esz)
  call void @free(ptr %data)
  call void @free(ptr %shape)
  ret void
}

declare void @free(ptr)

define internal void @buchar_arc_elems_release_n(ptr %0, ptr %1, i64 %2, i64 %3) {
entry:
  %4 = icmp ne ptr %0, null
  br i1 %4, label %head, label %ret

head:                                             ; preds = %body, %entry
  %j = phi i64 [ 0, %entry ], [ %7, %body ]
  %5 = icmp slt i64 %j, %2
  br i1 %5, label %body, label %ret

body:                                             ; preds = %head
  %6 = mul i64 %j, %3
  %slot = getelementptr i8, ptr %1, i64 %6
  call void %0(i64 2, ptr %slot)
  %7 = add i64 %j, 1
  br label %head

ret:                                              ; preds = %head, %entry
  ret void
}

declare ptr @malloc(i64)
