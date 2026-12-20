; ModuleID = 'lifted_code'
source_filename = "lifted_code"
target datalayout = "e-m:x-p:32:32-i64:64-f80:32-n8:16:32-a:0:32-S32"
target triple = "i386-unknown-windows-msvc-coff"

%struct.State = type { %struct.X86State }
%struct.X86State = type { %struct.ArchState, [32 x %union.VectorReg], %struct.ArithFlags, %union.anon, %struct.Segments, %struct.AddressSpace, %struct.GPR, %struct.X87Stack, %struct.MMX, %struct.FPUStatusFlags, [8 x i8], %union.FPU, %struct.SegmentCaches, %struct.K_REG }
%struct.ArchState = type { i32, i32, %union.anon }
%union.VectorReg = type { %union.vec512_t }
%union.vec512_t = type { %struct.uint128v4_t }
%struct.uint128v4_t = type { [4 x i128] }
%struct.ArithFlags = type { i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8 }
%union.anon = type { i64 }
%struct.Segments = type { i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector, i16, %union.SegmentSelector }
%union.SegmentSelector = type { i16 }
%struct.AddressSpace = type { i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg }
%struct.Reg = type { %union.anon.1, i32 }
%union.anon.1 = type { i32 }
%struct.GPR = type { i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg, i64, %struct.Reg }
%struct.X87Stack = type { [8 x %struct.anon.3] }
%struct.anon.3 = type { [6 x i8], %struct.float80_t }
%struct.float80_t = type { [10 x i8] }
%struct.MMX = type { [8 x %struct.anon.4] }
%struct.anon.4 = type { i64, %union.vec64_t }
%union.vec64_t = type { %struct.uint64v1_t }
%struct.uint64v1_t = type { [1 x i64] }
%struct.FPUStatusFlags = type { i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, [2 x i8] }
%union.FPU = type { %struct.anon.11 }
%struct.anon.11 = type { %struct.FpuFXSAVE, [96 x i8] }
%struct.FpuFXSAVE = type { %union.SegmentSelector, %union.SegmentSelector, %union.FPUAbridgedTagWord, i8, i16, i32, %union.SegmentSelector, i16, i32, %union.SegmentSelector, i16, %union.anon.1, %union.anon.1, [8 x %struct.FPUStackElem], [16 x %union.vec128_t] }
%union.FPUAbridgedTagWord = type { i8 }
%struct.FPUStackElem = type { %union.anon.9, [6 x i8] }
%union.anon.9 = type { %struct.float80_t }
%union.vec128_t = type { %struct.uint128v1_t }
%struct.uint128v1_t = type { [1 x i128] }
%struct.SegmentCaches = type { %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow, %struct.SegmentShadow }
%struct.SegmentShadow = type { %union.anon, i32, i32 }
%struct.K_REG = type { [8 x %struct.anon.16] }
%struct.anon.16 = type { i64, i64 }

define ptr @sub_6dfcb0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %XMM5 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 5, i32 0, i32 0, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %XMM2 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 2, i32 0, i32 0, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %ESP = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 13, i32 0, i32 0
  %EBP = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 15, i32 0, i32 0
  %BRANCH_TAKEN = alloca i8, align 1
  %RETURN_PC = alloca i32, align 4
  %MONITOR = alloca i32, align 4
  store i32 0, ptr %MONITOR, align 4
  %STATE = alloca ptr, align 4
  store ptr %state, ptr %STATE, align 4
  %MEMORY = alloca ptr, align 4
  store ptr %memory, ptr %MEMORY, align 4
  %NEXT_PC = alloca i32, align 4
  store i32 %program_counter, ptr %NEXT_PC, align 4
  %PC = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 33, i32 0, i32 0
  store i32 %program_counter, ptr %NEXT_PC, align 4
  br label %1

1:                                                ; preds = %0
  %2 = load i32, ptr %NEXT_PC, align 4
  store i32 %2, ptr %PC, align 4
  %3 = add i32 %2, 1
  store i32 %3, ptr %NEXT_PC, align 4
  %4 = load i32, ptr %EBP, align 4
  %5 = load ptr, ptr %MEMORY, align 4
  %6 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %7 = load i32, ptr %6, align 8
  %8 = add i32 %7, -4
  %9 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %10 = load i32, ptr %9, align 8
  %11 = add i32 %8, %10
  %12 = call noundef ptr @__remill_write_memory_32(ptr noundef %5, i32 noundef %11, i32 noundef %4) #3
  store i32 %8, ptr %6, align 8
  store ptr %12, ptr %MEMORY, align 4
  br label %13

13:                                               ; preds = %1
  %14 = load i32, ptr %NEXT_PC, align 4
  store i32 %14, ptr %PC, align 4
  %15 = add i32 %14, 2
  store i32 %15, ptr %NEXT_PC, align 4
  %16 = load i32, ptr %ESP, align 4
  %17 = load ptr, ptr %MEMORY, align 4
  store i32 %16, ptr %EBP, align 4
  store ptr %17, ptr %MEMORY, align 4
  br label %18

18:                                               ; preds = %13
  %19 = load i32, ptr %NEXT_PC, align 4
  store i32 %19, ptr %PC, align 4
  %20 = add i32 %19, 3
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %ESP, align 4
  %22 = load ptr, ptr %MEMORY, align 4
  %23 = and i32 -8, %21
  store i32 %23, ptr %ESP, align 4
  %24 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %24, align 1
  %25 = trunc i32 %23 to i8
  %26 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %25)
  %27 = and i8 %26, 1
  %28 = xor i8 %27, 1
  %29 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %28, ptr %29, align 1
  %30 = icmp eq i32 %23, 0
  %31 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %30, i32 noundef %21, i32 noundef -8, i32 noundef %23) #3
  %32 = zext i1 %31 to i8
  %33 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %32, ptr %33, align 1
  %34 = icmp slt i32 %23, 0
  %35 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %34, i32 noundef %21, i32 noundef -8, i32 noundef %23) #3
  %36 = zext i1 %35 to i8
  %37 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %36, ptr %37, align 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %38, align 1
  %39 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %39, align 1
  store ptr %22, ptr %MEMORY, align 4
  br label %40

40:                                               ; preds = %18
  %41 = load i32, ptr %NEXT_PC, align 4
  store i32 %41, ptr %PC, align 4
  %42 = add i32 %41, 3
  store i32 %42, ptr %NEXT_PC, align 4
  %43 = load i32, ptr %ESP, align 4
  %44 = load ptr, ptr %MEMORY, align 4
  %45 = sub i32 %43, 40
  store i32 %45, ptr %ESP, align 4
  %46 = icmp ult i32 %43, 40
  %47 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %46, i32 noundef %43, i32 noundef 40, i32 noundef %45) #3
  %48 = zext i1 %47 to i8
  %49 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %48, ptr %49, align 1
  %50 = trunc i32 %45 to i8
  %51 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %50)
  %52 = and i8 %51, 1
  %53 = xor i8 %52, 1
  %54 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %53, ptr %54, align 1
  %55 = xor i32 %45, %43
  %56 = xor i32 %55, 40
  %57 = trunc i32 %56 to i8
  %58 = lshr i8 %57, 4
  %59 = and i8 %58, 1
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %59, ptr %60, align 1
  %61 = icmp eq i32 %43, 40
  %62 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %61, i32 noundef %43, i32 noundef 40, i32 noundef %45) #3
  %63 = zext i1 %62 to i8
  %64 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %63, ptr %64, align 1
  %65 = icmp slt i32 %45, 0
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %65, i32 noundef %43, i32 noundef 40, i32 noundef %45) #3
  %67 = zext i1 %66 to i8
  %68 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %67, ptr %68, align 1
  %69 = xor i32 40, %43
  %70 = lshr i32 %69, 31
  %71 = lshr i32 %55, 31
  %72 = add nuw nsw i32 %71, %70
  %73 = icmp eq i32 %72, 2
  %74 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %73, i32 noundef %43, i32 noundef 40, i32 noundef %45) #3
  %75 = zext i1 %74 to i8
  %76 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %75, ptr %76, align 1
  store ptr %44, ptr %MEMORY, align 4
  br label %77

77:                                               ; preds = %40
  %78 = load i32, ptr %NEXT_PC, align 4
  store i32 %78, ptr %PC, align 4
  %79 = add i32 %78, 1
  store i32 %79, ptr %NEXT_PC, align 4
  %80 = load i32, ptr %ESI, align 4
  %81 = load ptr, ptr %MEMORY, align 4
  %82 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %83 = load i32, ptr %82, align 8
  %84 = add i32 %83, -4
  %85 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %86 = load i32, ptr %85, align 8
  %87 = add i32 %84, %86
  %88 = call noundef ptr @__remill_write_memory_32(ptr noundef %81, i32 noundef %87, i32 noundef %80) #3
  store i32 %84, ptr %82, align 8
  store ptr %88, ptr %MEMORY, align 4
  br label %89

89:                                               ; preds = %77
  %90 = load i32, ptr %NEXT_PC, align 4
  store i32 %90, ptr %PC, align 4
  %91 = add i32 %90, 2
  store i32 %91, ptr %NEXT_PC, align 4
  %92 = load i32, ptr %ECX, align 4
  %93 = load ptr, ptr %MEMORY, align 4
  store i32 %92, ptr %ESI, align 4
  store ptr %93, ptr %MEMORY, align 4
  br label %94

94:                                               ; preds = %89
  %95 = load i32, ptr %NEXT_PC, align 4
  store i32 %95, ptr %PC, align 4
  %96 = add i32 %95, 6
  store i32 %96, ptr %NEXT_PC, align 4
  %97 = load i32, ptr %ESP, align 4
  %98 = load i32, ptr %SSBASE, align 4
  %99 = add i32 %97, 20
  %100 = add i32 %99, %98
  %101 = load ptr, ptr %MEMORY, align 4
  %102 = load float, ptr %XMM2, align 1
  %103 = call noundef ptr @__remill_write_memory_f32(ptr noundef %101, i32 noundef %100, float noundef %102) #3
  store ptr %103, ptr %MEMORY, align 4
  br label %104

104:                                              ; preds = %94
  %105 = load i32, ptr %NEXT_PC, align 4
  store i32 %105, ptr %PC, align 4
  %106 = add i32 %105, 1
  store i32 %106, ptr %NEXT_PC, align 4
  %107 = load i32, ptr %EDI, align 4
  %108 = load ptr, ptr %MEMORY, align 4
  %109 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %110 = load i32, ptr %109, align 8
  %111 = add i32 %110, -4
  %112 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %113 = load i32, ptr %112, align 8
  %114 = add i32 %111, %113
  %115 = call noundef ptr @__remill_write_memory_32(ptr noundef %108, i32 noundef %114, i32 noundef %107) #3
  store i32 %111, ptr %109, align 8
  store ptr %115, ptr %MEMORY, align 4
  br label %116

116:                                              ; preds = %104
  %117 = load i32, ptr %NEXT_PC, align 4
  store i32 %117, ptr %PC, align 4
  %118 = add i32 %117, 6
  store i32 %118, ptr %NEXT_PC, align 4
  %119 = load i32, ptr %ESI, align 4
  %120 = load i32, ptr %DSBASE, align 4
  %121 = add i32 %119, 3868
  %122 = add i32 %121, %120
  %123 = load ptr, ptr %MEMORY, align 4
  %124 = call noundef i32 @__remill_read_memory_32(ptr noundef %123, i32 noundef %122) #3
  store i32 %124, ptr %EAX, align 4
  store ptr %123, ptr %MEMORY, align 4
  br label %125

125:                                              ; preds = %116
  %126 = load i32, ptr %NEXT_PC, align 4
  store i32 %126, ptr %PC, align 4
  %127 = add i32 %126, 3
  store i32 %127, ptr %NEXT_PC, align 4
  %128 = load i32, ptr %EAX, align 4
  %129 = load ptr, ptr %MEMORY, align 4
  %130 = sub i32 %128, -1
  %131 = icmp ult i32 %128, -1
  %132 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %131, i32 noundef %128, i32 noundef -1, i32 noundef %130) #3
  %133 = zext i1 %132 to i8
  %134 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %133, ptr %134, align 1
  %135 = trunc i32 %130 to i8
  %136 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %135)
  %137 = and i8 %136, 1
  %138 = xor i8 %137, 1
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %138, ptr %139, align 1
  %140 = xor i32 %130, %128
  %141 = xor i32 %140, -1
  %142 = trunc i32 %141 to i8
  %143 = lshr i8 %142, 4
  %144 = and i8 %143, 1
  %145 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %144, ptr %145, align 1
  %146 = icmp eq i32 %128, -1
  %147 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %146, i32 noundef %128, i32 noundef -1, i32 noundef %130) #3
  %148 = zext i1 %147 to i8
  %149 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %148, ptr %149, align 1
  %150 = icmp slt i32 %130, 0
  %151 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %150, i32 noundef %128, i32 noundef -1, i32 noundef %130) #3
  %152 = zext i1 %151 to i8
  %153 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %152, ptr %153, align 1
  %154 = xor i32 -1, %128
  %155 = lshr i32 %154, 31
  %156 = lshr i32 %140, 31
  %157 = add nuw nsw i32 %156, %155
  %158 = icmp eq i32 %157, 2
  %159 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %158, i32 noundef %128, i32 noundef -1, i32 noundef %130) #3
  %160 = zext i1 %159 to i8
  %161 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %160, ptr %161, align 1
  store ptr %129, ptr %MEMORY, align 4
  br label %162

162:                                              ; preds = %125
  %163 = load i32, ptr %NEXT_PC, align 4
  store i32 %163, ptr %PC, align 4
  %164 = add i32 %163, 6
  store i32 %164, ptr %NEXT_PC, align 4
  %165 = load i32, ptr %NEXT_PC, align 4
  %166 = add i32 %165, 652
  %167 = load i32, ptr %NEXT_PC, align 4
  %168 = load ptr, ptr %MEMORY, align 4
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %170 = load i8, ptr %169, align 1
  %171 = icmp ne i8 %170, 0
  %172 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %171) #4
  %173 = zext i1 %172 to i8
  store i8 %173, ptr %BRANCH_TAKEN, align 1
  %174 = select i1 %172, i32 %166, i32 %167
  store i32 %174, ptr %NEXT_PC, align 4
  store ptr %168, ptr %MEMORY, align 4
  %175 = load i8, ptr %BRANCH_TAKEN, align 1
  %176 = icmp eq i8 %175, 1
  br i1 %176, label %177, label %186

177:                                              ; preds = %2219, %162
  %178 = load i32, ptr %NEXT_PC, align 4
  store i32 %178, ptr %PC, align 4
  %179 = add i32 %178, 3
  store i32 %179, ptr %NEXT_PC, align 4
  %180 = load i32, ptr %EBP, align 4
  %181 = load i32, ptr %SSBASE, align 4
  %182 = add i32 %180, 8
  %183 = add i32 %182, %181
  %184 = load ptr, ptr %MEMORY, align 4
  %185 = call noundef i32 @__remill_read_memory_32(ptr noundef %184, i32 noundef %183) #3
  store i32 %185, ptr %EAX, align 4
  store ptr %184, ptr %MEMORY, align 4
  br label %2825

186:                                              ; preds = %162
  %187 = load i32, ptr %NEXT_PC, align 4
  store i32 %187, ptr %PC, align 4
  %188 = add i32 %187, 7
  store i32 %188, ptr %NEXT_PC, align 4
  %189 = load i32, ptr %ESI, align 4
  %190 = load i32, ptr %DSBASE, align 4
  %191 = add i32 %189, 3884
  %192 = add i32 %191, %190
  %193 = load ptr, ptr %MEMORY, align 4
  %194 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %193, i32 noundef %192) #3
  %195 = zext i8 %194 to i32
  %196 = zext i8 %194 to i32
  %197 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %195, i32 noundef 0, i32 noundef %196) #3
  %198 = zext i1 %197 to i8
  %199 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %198, ptr %199, align 1
  %200 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %194)
  %201 = and i8 %200, 1
  %202 = xor i8 %201, 1
  %203 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %202, ptr %203, align 1
  %204 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %204, align 1
  %205 = icmp eq i8 %194, 0
  %206 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %205, i32 noundef %195, i32 noundef 0, i32 noundef %196) #3
  %207 = zext i1 %206 to i8
  %208 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %207, ptr %208, align 1
  %209 = icmp slt i8 %194, 0
  %210 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %209, i32 noundef %195, i32 noundef 0, i32 noundef %196) #3
  %211 = zext i1 %210 to i8
  %212 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %211, ptr %212, align 1
  %213 = lshr i8 %194, 7
  %214 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %195, i32 noundef 0, i32 noundef %196) #3
  %215 = zext i1 %214 to i8
  %216 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %215, ptr %216, align 1
  store ptr %193, ptr %MEMORY, align 4
  br label %217

217:                                              ; preds = %186
  %218 = load i32, ptr %NEXT_PC, align 4
  store i32 %218, ptr %PC, align 4
  %219 = add i32 %218, 1
  store i32 %219, ptr %NEXT_PC, align 4
  %220 = load i32, ptr %ECX, align 4
  %221 = load ptr, ptr %MEMORY, align 4
  %222 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %223 = load i32, ptr %222, align 8
  %224 = add i32 %223, -4
  %225 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %226 = load i32, ptr %225, align 8
  %227 = add i32 %224, %226
  %228 = call noundef ptr @__remill_write_memory_32(ptr noundef %221, i32 noundef %227, i32 noundef %220) #3
  store i32 %224, ptr %222, align 8
  store ptr %228, ptr %MEMORY, align 4
  br label %229

229:                                              ; preds = %217
  %230 = load i32, ptr %NEXT_PC, align 4
  store i32 %230, ptr %PC, align 4
  %231 = add i32 %230, 1
  store i32 %231, ptr %NEXT_PC, align 4
  %232 = load i32, ptr %ESI, align 4
  %233 = load ptr, ptr %MEMORY, align 4
  %234 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %235 = load i32, ptr %234, align 8
  %236 = add i32 %235, -4
  %237 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %238 = load i32, ptr %237, align 8
  %239 = add i32 %236, %238
  %240 = call noundef ptr @__remill_write_memory_32(ptr noundef %233, i32 noundef %239, i32 noundef %232) #3
  store i32 %236, ptr %234, align 8
  store ptr %240, ptr %MEMORY, align 4
  br label %241

241:                                              ; preds = %229
  %242 = load i32, ptr %NEXT_PC, align 4
  store i32 %242, ptr %PC, align 4
  %243 = add i32 %242, 1
  store i32 %243, ptr %NEXT_PC, align 4
  %244 = load i32, ptr %EAX, align 4
  %245 = load ptr, ptr %MEMORY, align 4
  %246 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %247 = load i32, ptr %246, align 8
  %248 = add i32 %247, -4
  %249 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %250 = load i32, ptr %249, align 8
  %251 = add i32 %248, %250
  %252 = call noundef ptr @__remill_write_memory_32(ptr noundef %245, i32 noundef %251, i32 noundef %244) #3
  store i32 %248, ptr %246, align 8
  store ptr %252, ptr %MEMORY, align 4
  br label %253

253:                                              ; preds = %241
  %254 = load i32, ptr %NEXT_PC, align 4
  store i32 %254, ptr %PC, align 4
  %255 = add i32 %254, 2
  store i32 %255, ptr %NEXT_PC, align 4
  %256 = load i32, ptr %NEXT_PC, align 4
  %257 = add i32 %256, 107
  %258 = load i32, ptr %NEXT_PC, align 4
  %259 = load ptr, ptr %MEMORY, align 4
  %260 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %261 = load i8, ptr %260, align 1
  %262 = icmp ne i8 %261, 0
  %263 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %262) #4
  %264 = zext i1 %263 to i8
  store i8 %264, ptr %BRANCH_TAKEN, align 1
  %265 = select i1 %263, i32 %257, i32 %258
  store i32 %265, ptr %NEXT_PC, align 4
  store ptr %259, ptr %MEMORY, align 4
  %266 = load i8, ptr %BRANCH_TAKEN, align 1
  %267 = icmp eq i8 %266, 1
  br i1 %267, label %268, label %279

268:                                              ; preds = %253
  %269 = load i32, ptr %NEXT_PC, align 4
  store i32 %269, ptr %PC, align 4
  %270 = add i32 %269, 2
  store i32 %270, ptr %NEXT_PC, align 4
  %271 = load ptr, ptr %MEMORY, align 4
  %272 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %273 = load i32, ptr %272, align 8
  %274 = add i32 %273, -4
  %275 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %276 = load i32, ptr %275, align 8
  %277 = add i32 %274, %276
  %278 = call noundef ptr @__remill_write_memory_32(ptr noundef %271, i32 noundef %277, i32 noundef 0) #3
  store i32 %274, ptr %272, align 8
  store ptr %278, ptr %MEMORY, align 4
  br label %709

279:                                              ; preds = %253
  %280 = load i32, ptr %NEXT_PC, align 4
  store i32 %280, ptr %PC, align 4
  %281 = add i32 %280, 2
  store i32 %281, ptr %NEXT_PC, align 4
  %282 = load ptr, ptr %MEMORY, align 4
  %283 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %284 = load i32, ptr %283, align 8
  %285 = add i32 %284, -4
  %286 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %287 = load i32, ptr %286, align 8
  %288 = add i32 %285, %287
  %289 = call noundef ptr @__remill_write_memory_32(ptr noundef %282, i32 noundef %288, i32 noundef 4) #3
  store i32 %285, ptr %283, align 8
  store ptr %289, ptr %MEMORY, align 4
  br label %290

290:                                              ; preds = %279
  %291 = load i32, ptr %NEXT_PC, align 4
  store i32 %291, ptr %PC, align 4
  %292 = add i32 %291, 5
  store i32 %292, ptr %NEXT_PC, align 4
  %293 = load i32, ptr %NEXT_PC, align 4
  %294 = add i32 %293, 2671403
  %295 = load i32, ptr %NEXT_PC, align 4
  %296 = load ptr, ptr %MEMORY, align 4
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %298 = load i32, ptr %297, align 8
  %299 = add i32 %298, -4
  %300 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %301 = load i32, ptr %300, align 8
  %302 = add i32 %299, %301
  %303 = call noundef ptr @__remill_write_memory_32(ptr noundef %296, i32 noundef %302, i32 noundef %295) #3
  store i32 %299, ptr %297, align 8
  %304 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %294, ptr %304, align 8
  store i32 %294, ptr %NEXT_PC, align 4
  store i32 %295, ptr %RETURN_PC, align 4
  store ptr %303, ptr %MEMORY, align 4
  %305 = load ptr, ptr %MEMORY, align 4
  %306 = load i32, ptr %PC, align 4
  %307 = call ptr @sub_96c010(ptr %state, i32 %306, ptr %305)
  %308 = load i32, ptr %RETURN_PC, align 4
  store i32 %308, ptr %NEXT_PC, align 4
  br label %309

309:                                              ; preds = %290
  %310 = load i32, ptr %NEXT_PC, align 4
  store i32 %310, ptr %PC, align 4
  %311 = add i32 %310, 1
  store i32 %311, ptr %NEXT_PC, align 4
  %312 = load i32, ptr %ECX, align 4
  %313 = load ptr, ptr %MEMORY, align 4
  %314 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %315 = load i32, ptr %314, align 8
  %316 = add i32 %315, -4
  %317 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %318 = load i32, ptr %317, align 8
  %319 = add i32 %316, %318
  %320 = call noundef ptr @__remill_write_memory_32(ptr noundef %313, i32 noundef %319, i32 noundef %312) #3
  store i32 %316, ptr %314, align 8
  store ptr %320, ptr %MEMORY, align 4
  br label %321

321:                                              ; preds = %309
  %322 = load i32, ptr %NEXT_PC, align 4
  store i32 %322, ptr %PC, align 4
  %323 = add i32 %322, 3
  store i32 %323, ptr %NEXT_PC, align 4
  %324 = load ptr, ptr %MEMORY, align 4
  %325 = load i32, ptr %XMM1, align 1
  %326 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %327 = load i32, ptr %326, align 1
  %328 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %329 = load i32, ptr %328, align 1
  %330 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %331 = load i32, ptr %330, align 1
  %332 = load i32, ptr %XMM1, align 1
  %333 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %334 = load i32, ptr %333, align 1
  %335 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %336 = load i32, ptr %335, align 1
  %337 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %338 = load i32, ptr %337, align 1
  %339 = xor i32 %332, %325
  %340 = xor i32 %334, %327
  %341 = xor i32 %336, %329
  %342 = xor i32 %338, %331
  store i32 %339, ptr %XMM1, align 1
  %343 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store i32 %340, ptr %343, align 1
  %344 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store i32 %341, ptr %344, align 1
  %345 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store i32 %342, ptr %345, align 1
  store ptr %324, ptr %MEMORY, align 4
  br label %346

346:                                              ; preds = %321
  %347 = load i32, ptr %NEXT_PC, align 4
  store i32 %347, ptr %PC, align 4
  %348 = add i32 %347, 1
  store i32 %348, ptr %NEXT_PC, align 4
  %349 = load i32, ptr %ESI, align 4
  %350 = load ptr, ptr %MEMORY, align 4
  %351 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %352 = load i32, ptr %351, align 8
  %353 = add i32 %352, -4
  %354 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %355 = load i32, ptr %354, align 8
  %356 = add i32 %353, %355
  %357 = call noundef ptr @__remill_write_memory_32(ptr noundef %350, i32 noundef %356, i32 noundef %349) #3
  store i32 %353, ptr %351, align 8
  store ptr %357, ptr %MEMORY, align 4
  br label %358

358:                                              ; preds = %346
  %359 = load i32, ptr %NEXT_PC, align 4
  store i32 %359, ptr %PC, align 4
  %360 = add i32 %359, 6
  store i32 %360, ptr %NEXT_PC, align 4
  %361 = load i32, ptr %ESI, align 4
  %362 = load i32, ptr %DSBASE, align 4
  %363 = add i32 %361, 3868
  %364 = add i32 %363, %362
  %365 = load ptr, ptr %MEMORY, align 4
  %366 = call noundef i32 @__remill_read_memory_32(ptr noundef %365, i32 noundef %364) #3
  %367 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %368 = load i32, ptr %367, align 8
  %369 = add i32 %368, -4
  %370 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %371 = load i32, ptr %370, align 8
  %372 = add i32 %369, %371
  %373 = call noundef ptr @__remill_write_memory_32(ptr noundef %365, i32 noundef %372, i32 noundef %366) #3
  store i32 %369, ptr %367, align 8
  store ptr %373, ptr %MEMORY, align 4
  br label %374

374:                                              ; preds = %358
  %375 = load i32, ptr %NEXT_PC, align 4
  store i32 %375, ptr %PC, align 4
  %376 = add i32 %375, 4
  store i32 %376, ptr %NEXT_PC, align 4
  %377 = load ptr, ptr %MEMORY, align 4
  %378 = load float, ptr %XMM1, align 1
  %379 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %380 = load float, ptr %379, align 1
  %381 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %382 = load float, ptr %381, align 1
  %383 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %384 = load float, ptr %383, align 1
  %385 = load float, ptr %XMM0, align 1
  %386 = fsub float %378, %385
  store float %386, ptr %XMM1, align 1
  %387 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %380, ptr %387, align 1
  %388 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %382, ptr %388, align 1
  %389 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %384, ptr %389, align 1
  store ptr %377, ptr %MEMORY, align 4
  br label %390

390:                                              ; preds = %374
  %391 = load i32, ptr %NEXT_PC, align 4
  store i32 %391, ptr %PC, align 4
  %392 = add i32 %391, 2
  store i32 %392, ptr %NEXT_PC, align 4
  %393 = load ptr, ptr %MEMORY, align 4
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %395 = load i32, ptr %394, align 8
  %396 = add i32 %395, -4
  %397 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %398 = load i32, ptr %397, align 8
  %399 = add i32 %396, %398
  %400 = call noundef ptr @__remill_write_memory_32(ptr noundef %393, i32 noundef %399, i32 noundef 5) #3
  store i32 %396, ptr %394, align 8
  store ptr %400, ptr %MEMORY, align 4
  br label %401

401:                                              ; preds = %390
  %402 = load i32, ptr %NEXT_PC, align 4
  store i32 %402, ptr %PC, align 4
  %403 = add i32 %402, 6
  store i32 %403, ptr %NEXT_PC, align 4
  %404 = load i32, ptr %ESP, align 4
  %405 = load i32, ptr %SSBASE, align 4
  %406 = add i32 %404, 28
  %407 = add i32 %406, %405
  %408 = load ptr, ptr %MEMORY, align 4
  %409 = load float, ptr %XMM1, align 1
  %410 = call noundef ptr @__remill_write_memory_f32(ptr noundef %408, i32 noundef %407, float noundef %409) #3
  store ptr %410, ptr %MEMORY, align 4
  br label %411

411:                                              ; preds = %401
  %412 = load i32, ptr %NEXT_PC, align 4
  store i32 %412, ptr %PC, align 4
  %413 = add i32 %412, 5
  store i32 %413, ptr %NEXT_PC, align 4
  %414 = load i32, ptr %NEXT_PC, align 4
  %415 = add i32 %414, 2671375
  %416 = load i32, ptr %NEXT_PC, align 4
  %417 = load ptr, ptr %MEMORY, align 4
  %418 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %419 = load i32, ptr %418, align 8
  %420 = add i32 %419, -4
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %422 = load i32, ptr %421, align 8
  %423 = add i32 %420, %422
  %424 = call noundef ptr @__remill_write_memory_32(ptr noundef %417, i32 noundef %423, i32 noundef %416) #3
  store i32 %420, ptr %418, align 8
  %425 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %415, ptr %425, align 8
  store i32 %415, ptr %NEXT_PC, align 4
  store i32 %416, ptr %RETURN_PC, align 4
  store ptr %424, ptr %MEMORY, align 4
  %426 = load ptr, ptr %MEMORY, align 4
  %427 = load i32, ptr %PC, align 4
  %428 = call ptr @sub_96c010(ptr %state, i32 %427, ptr %426)
  %429 = load i32, ptr %RETURN_PC, align 4
  store i32 %429, ptr %NEXT_PC, align 4
  br label %430

430:                                              ; preds = %411
  %431 = load i32, ptr %NEXT_PC, align 4
  store i32 %431, ptr %PC, align 4
  %432 = add i32 %431, 6
  store i32 %432, ptr %NEXT_PC, align 4
  %433 = load i32, ptr %ESP, align 4
  %434 = load i32, ptr %SSBASE, align 4
  %435 = add i32 %433, 12
  %436 = add i32 %435, %434
  %437 = load ptr, ptr %MEMORY, align 4
  %438 = load float, ptr %XMM0, align 1
  %439 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %440 = load float, ptr %439, align 1
  %441 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %442 = load float, ptr %441, align 1
  %443 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %444 = load float, ptr %443, align 1
  %445 = call float @__remill_read_memory_f32(ptr noundef %437, i32 noundef %436) #3
  %446 = fadd float %438, %445
  store float %446, ptr %XMM0, align 1
  %447 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %440, ptr %447, align 1
  %448 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %442, ptr %448, align 1
  %449 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %444, ptr %449, align 1
  store ptr %437, ptr %MEMORY, align 4
  br label %450

450:                                              ; preds = %430
  %451 = load i32, ptr %NEXT_PC, align 4
  store i32 %451, ptr %PC, align 4
  %452 = add i32 %451, 1
  store i32 %452, ptr %NEXT_PC, align 4
  %453 = load i32, ptr %ECX, align 4
  %454 = load ptr, ptr %MEMORY, align 4
  %455 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %456 = load i32, ptr %455, align 8
  %457 = add i32 %456, -4
  %458 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %459 = load i32, ptr %458, align 8
  %460 = add i32 %457, %459
  %461 = call noundef ptr @__remill_write_memory_32(ptr noundef %454, i32 noundef %460, i32 noundef %453) #3
  store i32 %457, ptr %455, align 8
  store ptr %461, ptr %MEMORY, align 4
  br label %462

462:                                              ; preds = %450
  %463 = load i32, ptr %NEXT_PC, align 4
  store i32 %463, ptr %PC, align 4
  %464 = add i32 %463, 1
  store i32 %464, ptr %NEXT_PC, align 4
  %465 = load i32, ptr %ESI, align 4
  %466 = load ptr, ptr %MEMORY, align 4
  %467 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %468 = load i32, ptr %467, align 8
  %469 = add i32 %468, -4
  %470 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %471 = load i32, ptr %470, align 8
  %472 = add i32 %469, %471
  %473 = call noundef ptr @__remill_write_memory_32(ptr noundef %466, i32 noundef %472, i32 noundef %465) #3
  store i32 %469, ptr %467, align 8
  store ptr %473, ptr %MEMORY, align 4
  br label %474

474:                                              ; preds = %462
  %475 = load i32, ptr %NEXT_PC, align 4
  store i32 %475, ptr %PC, align 4
  %476 = add i32 %475, 6
  store i32 %476, ptr %NEXT_PC, align 4
  %477 = load i32, ptr %ESI, align 4
  %478 = load i32, ptr %DSBASE, align 4
  %479 = add i32 %477, 3868
  %480 = add i32 %479, %478
  %481 = load ptr, ptr %MEMORY, align 4
  %482 = call noundef i32 @__remill_read_memory_32(ptr noundef %481, i32 noundef %480) #3
  %483 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %484 = load i32, ptr %483, align 8
  %485 = add i32 %484, -4
  %486 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %487 = load i32, ptr %486, align 8
  %488 = add i32 %485, %487
  %489 = call noundef ptr @__remill_write_memory_32(ptr noundef %481, i32 noundef %488, i32 noundef %482) #3
  store i32 %485, ptr %483, align 8
  store ptr %489, ptr %MEMORY, align 4
  br label %490

490:                                              ; preds = %474
  %491 = load i32, ptr %NEXT_PC, align 4
  store i32 %491, ptr %PC, align 4
  %492 = add i32 %491, 2
  store i32 %492, ptr %NEXT_PC, align 4
  %493 = load ptr, ptr %MEMORY, align 4
  %494 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %495 = load i32, ptr %494, align 8
  %496 = add i32 %495, -4
  %497 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %498 = load i32, ptr %497, align 8
  %499 = add i32 %496, %498
  %500 = call noundef ptr @__remill_write_memory_32(ptr noundef %493, i32 noundef %499, i32 noundef 6) #3
  store i32 %496, ptr %494, align 8
  store ptr %500, ptr %MEMORY, align 4
  br label %501

501:                                              ; preds = %490
  %502 = load i32, ptr %NEXT_PC, align 4
  store i32 %502, ptr %PC, align 4
  %503 = add i32 %502, 6
  store i32 %503, ptr %NEXT_PC, align 4
  %504 = load i32, ptr %ESP, align 4
  %505 = load i32, ptr %SSBASE, align 4
  %506 = add i32 %504, 24
  %507 = add i32 %506, %505
  %508 = load ptr, ptr %MEMORY, align 4
  %509 = load float, ptr %XMM0, align 1
  %510 = call noundef ptr @__remill_write_memory_f32(ptr noundef %508, i32 noundef %507, float noundef %509) #3
  store ptr %510, ptr %MEMORY, align 4
  br label %511

511:                                              ; preds = %501
  %512 = load i32, ptr %NEXT_PC, align 4
  store i32 %512, ptr %PC, align 4
  %513 = add i32 %512, 6
  store i32 %513, ptr %NEXT_PC, align 4
  %514 = load i32, ptr %ESP, align 4
  %515 = load i32, ptr %SSBASE, align 4
  %516 = add i32 %514, 44
  %517 = add i32 %516, %515
  %518 = load ptr, ptr %MEMORY, align 4
  %519 = load float, ptr %XMM0, align 1
  %520 = call noundef ptr @__remill_write_memory_f32(ptr noundef %518, i32 noundef %517, float noundef %519) #3
  store ptr %520, ptr %MEMORY, align 4
  br label %521

521:                                              ; preds = %511
  %522 = load i32, ptr %NEXT_PC, align 4
  store i32 %522, ptr %PC, align 4
  %523 = add i32 %522, 5
  store i32 %523, ptr %NEXT_PC, align 4
  %524 = load i32, ptr %NEXT_PC, align 4
  %525 = add i32 %524, 2671342
  %526 = load i32, ptr %NEXT_PC, align 4
  %527 = load ptr, ptr %MEMORY, align 4
  %528 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %529 = load i32, ptr %528, align 8
  %530 = add i32 %529, -4
  %531 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %532 = load i32, ptr %531, align 8
  %533 = add i32 %530, %532
  %534 = call noundef ptr @__remill_write_memory_32(ptr noundef %527, i32 noundef %533, i32 noundef %526) #3
  store i32 %530, ptr %528, align 8
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %525, ptr %535, align 8
  store i32 %525, ptr %NEXT_PC, align 4
  store i32 %526, ptr %RETURN_PC, align 4
  store ptr %534, ptr %MEMORY, align 4
  %536 = load ptr, ptr %MEMORY, align 4
  %537 = load i32, ptr %PC, align 4
  %538 = call ptr @sub_96c010(ptr %state, i32 %537, ptr %536)
  %539 = load i32, ptr %RETURN_PC, align 4
  store i32 %539, ptr %NEXT_PC, align 4
  br label %540

540:                                              ; preds = %521
  %541 = load i32, ptr %NEXT_PC, align 4
  store i32 %541, ptr %PC, align 4
  %542 = add i32 %541, 1
  store i32 %542, ptr %NEXT_PC, align 4
  %543 = load i32, ptr %ECX, align 4
  %544 = load ptr, ptr %MEMORY, align 4
  %545 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %546 = load i32, ptr %545, align 8
  %547 = add i32 %546, -4
  %548 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %549 = load i32, ptr %548, align 8
  %550 = add i32 %547, %549
  %551 = call noundef ptr @__remill_write_memory_32(ptr noundef %544, i32 noundef %550, i32 noundef %543) #3
  store i32 %547, ptr %545, align 8
  store ptr %551, ptr %MEMORY, align 4
  br label %552

552:                                              ; preds = %540
  %553 = load i32, ptr %NEXT_PC, align 4
  store i32 %553, ptr %PC, align 4
  %554 = add i32 %553, 3
  store i32 %554, ptr %NEXT_PC, align 4
  %555 = load ptr, ptr %MEMORY, align 4
  %556 = load i32, ptr %XMM1, align 1
  %557 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %558 = load i32, ptr %557, align 1
  %559 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %560 = load i32, ptr %559, align 1
  %561 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %562 = load i32, ptr %561, align 1
  %563 = load i32, ptr %XMM1, align 1
  %564 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %565 = load i32, ptr %564, align 1
  %566 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %567 = load i32, ptr %566, align 1
  %568 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %569 = load i32, ptr %568, align 1
  %570 = xor i32 %563, %556
  %571 = xor i32 %565, %558
  %572 = xor i32 %567, %560
  %573 = xor i32 %569, %562
  store i32 %570, ptr %XMM1, align 1
  %574 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store i32 %571, ptr %574, align 1
  %575 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store i32 %572, ptr %575, align 1
  %576 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store i32 %573, ptr %576, align 1
  store ptr %555, ptr %MEMORY, align 4
  br label %577

577:                                              ; preds = %552
  %578 = load i32, ptr %NEXT_PC, align 4
  store i32 %578, ptr %PC, align 4
  %579 = add i32 %578, 1
  store i32 %579, ptr %NEXT_PC, align 4
  %580 = load i32, ptr %ESI, align 4
  %581 = load ptr, ptr %MEMORY, align 4
  %582 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %583 = load i32, ptr %582, align 8
  %584 = add i32 %583, -4
  %585 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %586 = load i32, ptr %585, align 8
  %587 = add i32 %584, %586
  %588 = call noundef ptr @__remill_write_memory_32(ptr noundef %581, i32 noundef %587, i32 noundef %580) #3
  store i32 %584, ptr %582, align 8
  store ptr %588, ptr %MEMORY, align 4
  br label %589

589:                                              ; preds = %577
  %590 = load i32, ptr %NEXT_PC, align 4
  store i32 %590, ptr %PC, align 4
  %591 = add i32 %590, 6
  store i32 %591, ptr %NEXT_PC, align 4
  %592 = load i32, ptr %ESI, align 4
  %593 = load i32, ptr %DSBASE, align 4
  %594 = add i32 %592, 3868
  %595 = add i32 %594, %593
  %596 = load ptr, ptr %MEMORY, align 4
  %597 = call noundef i32 @__remill_read_memory_32(ptr noundef %596, i32 noundef %595) #3
  %598 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %599 = load i32, ptr %598, align 8
  %600 = add i32 %599, -4
  %601 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %602 = load i32, ptr %601, align 8
  %603 = add i32 %600, %602
  %604 = call noundef ptr @__remill_write_memory_32(ptr noundef %596, i32 noundef %603, i32 noundef %597) #3
  store i32 %600, ptr %598, align 8
  store ptr %604, ptr %MEMORY, align 4
  br label %605

605:                                              ; preds = %589
  %606 = load i32, ptr %NEXT_PC, align 4
  store i32 %606, ptr %PC, align 4
  %607 = add i32 %606, 4
  store i32 %607, ptr %NEXT_PC, align 4
  %608 = load ptr, ptr %MEMORY, align 4
  %609 = load float, ptr %XMM1, align 1
  %610 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %611 = load float, ptr %610, align 1
  %612 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %613 = load float, ptr %612, align 1
  %614 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %615 = load float, ptr %614, align 1
  %616 = load float, ptr %XMM0, align 1
  %617 = fsub float %609, %616
  store float %617, ptr %XMM1, align 1
  %618 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %611, ptr %618, align 1
  %619 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %613, ptr %619, align 1
  %620 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %615, ptr %620, align 1
  store ptr %608, ptr %MEMORY, align 4
  br label %621

621:                                              ; preds = %605
  %622 = load i32, ptr %NEXT_PC, align 4
  store i32 %622, ptr %PC, align 4
  %623 = add i32 %622, 2
  store i32 %623, ptr %NEXT_PC, align 4
  %624 = load ptr, ptr %MEMORY, align 4
  %625 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %626 = load i32, ptr %625, align 8
  %627 = add i32 %626, -4
  %628 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %629 = load i32, ptr %628, align 8
  %630 = add i32 %627, %629
  %631 = call noundef ptr @__remill_write_memory_32(ptr noundef %624, i32 noundef %630, i32 noundef 7) #3
  store i32 %627, ptr %625, align 8
  store ptr %631, ptr %MEMORY, align 4
  br label %632

632:                                              ; preds = %621
  %633 = load i32, ptr %NEXT_PC, align 4
  store i32 %633, ptr %PC, align 4
  %634 = add i32 %633, 6
  store i32 %634, ptr %NEXT_PC, align 4
  %635 = load i32, ptr %ESP, align 4
  %636 = load i32, ptr %SSBASE, align 4
  %637 = add i32 %635, 28
  %638 = add i32 %637, %636
  %639 = load ptr, ptr %MEMORY, align 4
  %640 = load float, ptr %XMM1, align 1
  %641 = call noundef ptr @__remill_write_memory_f32(ptr noundef %639, i32 noundef %638, float noundef %640) #3
  store ptr %641, ptr %MEMORY, align 4
  br label %642

642:                                              ; preds = %632
  %643 = load i32, ptr %NEXT_PC, align 4
  store i32 %643, ptr %PC, align 4
  %644 = add i32 %643, 5
  store i32 %644, ptr %NEXT_PC, align 4
  %645 = load i32, ptr %NEXT_PC, align 4
  %646 = add i32 %645, 2671314
  %647 = load i32, ptr %NEXT_PC, align 4
  %648 = load ptr, ptr %MEMORY, align 4
  %649 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %650 = load i32, ptr %649, align 8
  %651 = add i32 %650, -4
  %652 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %653 = load i32, ptr %652, align 8
  %654 = add i32 %651, %653
  %655 = call noundef ptr @__remill_write_memory_32(ptr noundef %648, i32 noundef %654, i32 noundef %647) #3
  store i32 %651, ptr %649, align 8
  %656 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %646, ptr %656, align 8
  store i32 %646, ptr %NEXT_PC, align 4
  store i32 %647, ptr %RETURN_PC, align 4
  store ptr %655, ptr %MEMORY, align 4
  %657 = load ptr, ptr %MEMORY, align 4
  %658 = load i32, ptr %PC, align 4
  %659 = call ptr @sub_96c010(ptr %state, i32 %658, ptr %657)
  %660 = load i32, ptr %RETURN_PC, align 4
  store i32 %660, ptr %NEXT_PC, align 4
  br label %661

661:                                              ; preds = %642
  %662 = load i32, ptr %NEXT_PC, align 4
  store i32 %662, ptr %PC, align 4
  %663 = add i32 %662, 3
  store i32 %663, ptr %NEXT_PC, align 4
  %664 = load ptr, ptr %MEMORY, align 4
  %665 = load float, ptr %XMM0, align 1
  %666 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %667 = load float, ptr %666, align 1
  %668 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %669 = load float, ptr %668, align 1
  %670 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %671 = load float, ptr %670, align 1
  store float %665, ptr %XMM1, align 1
  %672 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %667, ptr %672, align 1
  %673 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %669, ptr %673, align 1
  %674 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %671, ptr %674, align 1
  store ptr %664, ptr %MEMORY, align 4
  br label %675

675:                                              ; preds = %661
  %676 = load i32, ptr %NEXT_PC, align 4
  store i32 %676, ptr %PC, align 4
  %677 = add i32 %676, 6
  store i32 %677, ptr %NEXT_PC, align 4
  %678 = load i32, ptr %ESP, align 4
  %679 = load i32, ptr %SSBASE, align 4
  %680 = add i32 %678, 12
  %681 = add i32 %680, %679
  %682 = load ptr, ptr %MEMORY, align 4
  %683 = load float, ptr %XMM1, align 1
  %684 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %685 = load float, ptr %684, align 1
  %686 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %687 = load float, ptr %686, align 1
  %688 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %689 = load float, ptr %688, align 1
  %690 = call float @__remill_read_memory_f32(ptr noundef %682, i32 noundef %681) #3
  %691 = fadd float %683, %690
  store float %691, ptr %XMM1, align 1
  %692 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %685, ptr %692, align 1
  %693 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %687, ptr %693, align 1
  %694 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %689, ptr %694, align 1
  store ptr %682, ptr %MEMORY, align 4
  br label %695

695:                                              ; preds = %675
  %696 = load i32, ptr %NEXT_PC, align 4
  store i32 %696, ptr %PC, align 4
  %697 = add i32 %696, 2
  store i32 %697, ptr %NEXT_PC, align 4
  %698 = load i32, ptr %NEXT_PC, align 4
  %699 = add i32 %698, 105
  %700 = load ptr, ptr %MEMORY, align 4
  %701 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %699, ptr %701, align 8
  store i32 %699, ptr %NEXT_PC, align 4
  store ptr %700, ptr %MEMORY, align 4
  br label %702

702:                                              ; preds = %1094, %695
  %703 = load i32, ptr %NEXT_PC, align 4
  store i32 %703, ptr %PC, align 4
  %704 = add i32 %703, 6
  store i32 %704, ptr %NEXT_PC, align 4
  %705 = load i32, ptr %DSBASE, align 4
  %706 = add i32 13215224, %705
  %707 = load ptr, ptr %MEMORY, align 4
  %708 = call noundef i32 @__remill_read_memory_32(ptr noundef %707, i32 noundef %706) #3
  store i32 %708, ptr %EDI, align 4
  store ptr %707, ptr %MEMORY, align 4
  br label %1114

709:                                              ; preds = %268
  %710 = load i32, ptr %NEXT_PC, align 4
  store i32 %710, ptr %PC, align 4
  %711 = add i32 %710, 5
  store i32 %711, ptr %NEXT_PC, align 4
  %712 = load i32, ptr %NEXT_PC, align 4
  %713 = add i32 %712, 2671296
  %714 = load i32, ptr %NEXT_PC, align 4
  %715 = load ptr, ptr %MEMORY, align 4
  %716 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %717 = load i32, ptr %716, align 8
  %718 = add i32 %717, -4
  %719 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %720 = load i32, ptr %719, align 8
  %721 = add i32 %718, %720
  %722 = call noundef ptr @__remill_write_memory_32(ptr noundef %715, i32 noundef %721, i32 noundef %714) #3
  store i32 %718, ptr %716, align 8
  %723 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %713, ptr %723, align 8
  store i32 %713, ptr %NEXT_PC, align 4
  store i32 %714, ptr %RETURN_PC, align 4
  store ptr %722, ptr %MEMORY, align 4
  %724 = load ptr, ptr %MEMORY, align 4
  %725 = load i32, ptr %PC, align 4
  %726 = call ptr @sub_96c010(ptr %state, i32 %725, ptr %724)
  %727 = load i32, ptr %RETURN_PC, align 4
  store i32 %727, ptr %NEXT_PC, align 4
  br label %728

728:                                              ; preds = %709
  %729 = load i32, ptr %NEXT_PC, align 4
  store i32 %729, ptr %PC, align 4
  %730 = add i32 %729, 1
  store i32 %730, ptr %NEXT_PC, align 4
  %731 = load i32, ptr %ECX, align 4
  %732 = load ptr, ptr %MEMORY, align 4
  %733 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %734 = load i32, ptr %733, align 8
  %735 = add i32 %734, -4
  %736 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %737 = load i32, ptr %736, align 8
  %738 = add i32 %735, %737
  %739 = call noundef ptr @__remill_write_memory_32(ptr noundef %732, i32 noundef %738, i32 noundef %731) #3
  store i32 %735, ptr %733, align 8
  store ptr %739, ptr %MEMORY, align 4
  br label %740

740:                                              ; preds = %728
  %741 = load i32, ptr %NEXT_PC, align 4
  store i32 %741, ptr %PC, align 4
  %742 = add i32 %741, 3
  store i32 %742, ptr %NEXT_PC, align 4
  %743 = load ptr, ptr %MEMORY, align 4
  %744 = load i32, ptr %XMM1, align 1
  %745 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %746 = load i32, ptr %745, align 1
  %747 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %748 = load i32, ptr %747, align 1
  %749 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %750 = load i32, ptr %749, align 1
  %751 = load i32, ptr %XMM1, align 1
  %752 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %753 = load i32, ptr %752, align 1
  %754 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %755 = load i32, ptr %754, align 1
  %756 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %757 = load i32, ptr %756, align 1
  %758 = xor i32 %751, %744
  %759 = xor i32 %753, %746
  %760 = xor i32 %755, %748
  %761 = xor i32 %757, %750
  store i32 %758, ptr %XMM1, align 1
  %762 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store i32 %759, ptr %762, align 1
  %763 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store i32 %760, ptr %763, align 1
  %764 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store i32 %761, ptr %764, align 1
  store ptr %743, ptr %MEMORY, align 4
  br label %765

765:                                              ; preds = %740
  %766 = load i32, ptr %NEXT_PC, align 4
  store i32 %766, ptr %PC, align 4
  %767 = add i32 %766, 1
  store i32 %767, ptr %NEXT_PC, align 4
  %768 = load i32, ptr %ESI, align 4
  %769 = load ptr, ptr %MEMORY, align 4
  %770 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %771 = load i32, ptr %770, align 8
  %772 = add i32 %771, -4
  %773 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %774 = load i32, ptr %773, align 8
  %775 = add i32 %772, %774
  %776 = call noundef ptr @__remill_write_memory_32(ptr noundef %769, i32 noundef %775, i32 noundef %768) #3
  store i32 %772, ptr %770, align 8
  store ptr %776, ptr %MEMORY, align 4
  br label %777

777:                                              ; preds = %765
  %778 = load i32, ptr %NEXT_PC, align 4
  store i32 %778, ptr %PC, align 4
  %779 = add i32 %778, 6
  store i32 %779, ptr %NEXT_PC, align 4
  %780 = load i32, ptr %ESI, align 4
  %781 = load i32, ptr %DSBASE, align 4
  %782 = add i32 %780, 3868
  %783 = add i32 %782, %781
  %784 = load ptr, ptr %MEMORY, align 4
  %785 = call noundef i32 @__remill_read_memory_32(ptr noundef %784, i32 noundef %783) #3
  %786 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %787 = load i32, ptr %786, align 8
  %788 = add i32 %787, -4
  %789 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %790 = load i32, ptr %789, align 8
  %791 = add i32 %788, %790
  %792 = call noundef ptr @__remill_write_memory_32(ptr noundef %784, i32 noundef %791, i32 noundef %785) #3
  store i32 %788, ptr %786, align 8
  store ptr %792, ptr %MEMORY, align 4
  br label %793

793:                                              ; preds = %777
  %794 = load i32, ptr %NEXT_PC, align 4
  store i32 %794, ptr %PC, align 4
  %795 = add i32 %794, 4
  store i32 %795, ptr %NEXT_PC, align 4
  %796 = load ptr, ptr %MEMORY, align 4
  %797 = load float, ptr %XMM1, align 1
  %798 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %799 = load float, ptr %798, align 1
  %800 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %801 = load float, ptr %800, align 1
  %802 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %803 = load float, ptr %802, align 1
  %804 = load float, ptr %XMM0, align 1
  %805 = fsub float %797, %804
  store float %805, ptr %XMM1, align 1
  %806 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %799, ptr %806, align 1
  %807 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %801, ptr %807, align 1
  %808 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %803, ptr %808, align 1
  store ptr %796, ptr %MEMORY, align 4
  br label %809

809:                                              ; preds = %793
  %810 = load i32, ptr %NEXT_PC, align 4
  store i32 %810, ptr %PC, align 4
  %811 = add i32 %810, 2
  store i32 %811, ptr %NEXT_PC, align 4
  %812 = load ptr, ptr %MEMORY, align 4
  %813 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %814 = load i32, ptr %813, align 8
  %815 = add i32 %814, -4
  %816 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %817 = load i32, ptr %816, align 8
  %818 = add i32 %815, %817
  %819 = call noundef ptr @__remill_write_memory_32(ptr noundef %812, i32 noundef %818, i32 noundef 1) #3
  store i32 %815, ptr %813, align 8
  store ptr %819, ptr %MEMORY, align 4
  br label %820

820:                                              ; preds = %809
  %821 = load i32, ptr %NEXT_PC, align 4
  store i32 %821, ptr %PC, align 4
  %822 = add i32 %821, 6
  store i32 %822, ptr %NEXT_PC, align 4
  %823 = load i32, ptr %ESP, align 4
  %824 = load i32, ptr %SSBASE, align 4
  %825 = add i32 %823, 28
  %826 = add i32 %825, %824
  %827 = load ptr, ptr %MEMORY, align 4
  %828 = load float, ptr %XMM1, align 1
  %829 = call noundef ptr @__remill_write_memory_f32(ptr noundef %827, i32 noundef %826, float noundef %828) #3
  store ptr %829, ptr %MEMORY, align 4
  br label %830

830:                                              ; preds = %820
  %831 = load i32, ptr %NEXT_PC, align 4
  store i32 %831, ptr %PC, align 4
  %832 = add i32 %831, 5
  store i32 %832, ptr %NEXT_PC, align 4
  %833 = load i32, ptr %NEXT_PC, align 4
  %834 = add i32 %833, 2671268
  %835 = load i32, ptr %NEXT_PC, align 4
  %836 = load ptr, ptr %MEMORY, align 4
  %837 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %838 = load i32, ptr %837, align 8
  %839 = add i32 %838, -4
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %841 = load i32, ptr %840, align 8
  %842 = add i32 %839, %841
  %843 = call noundef ptr @__remill_write_memory_32(ptr noundef %836, i32 noundef %842, i32 noundef %835) #3
  store i32 %839, ptr %837, align 8
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %834, ptr %844, align 8
  store i32 %834, ptr %NEXT_PC, align 4
  store i32 %835, ptr %RETURN_PC, align 4
  store ptr %843, ptr %MEMORY, align 4
  %845 = load ptr, ptr %MEMORY, align 4
  %846 = load i32, ptr %PC, align 4
  %847 = call ptr @sub_96c010(ptr %state, i32 %846, ptr %845)
  %848 = load i32, ptr %RETURN_PC, align 4
  store i32 %848, ptr %NEXT_PC, align 4
  br label %849

849:                                              ; preds = %830
  %850 = load i32, ptr %NEXT_PC, align 4
  store i32 %850, ptr %PC, align 4
  %851 = add i32 %850, 6
  store i32 %851, ptr %NEXT_PC, align 4
  %852 = load i32, ptr %ESP, align 4
  %853 = load i32, ptr %SSBASE, align 4
  %854 = add i32 %852, 12
  %855 = add i32 %854, %853
  %856 = load ptr, ptr %MEMORY, align 4
  %857 = load float, ptr %XMM0, align 1
  %858 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %859 = load float, ptr %858, align 1
  %860 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %861 = load float, ptr %860, align 1
  %862 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %863 = load float, ptr %862, align 1
  %864 = call float @__remill_read_memory_f32(ptr noundef %856, i32 noundef %855) #3
  %865 = fadd float %857, %864
  store float %865, ptr %XMM0, align 1
  %866 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %859, ptr %866, align 1
  %867 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %861, ptr %867, align 1
  %868 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %863, ptr %868, align 1
  store ptr %856, ptr %MEMORY, align 4
  br label %869

869:                                              ; preds = %849
  %870 = load i32, ptr %NEXT_PC, align 4
  store i32 %870, ptr %PC, align 4
  %871 = add i32 %870, 1
  store i32 %871, ptr %NEXT_PC, align 4
  %872 = load i32, ptr %ECX, align 4
  %873 = load ptr, ptr %MEMORY, align 4
  %874 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %875 = load i32, ptr %874, align 8
  %876 = add i32 %875, -4
  %877 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %878 = load i32, ptr %877, align 8
  %879 = add i32 %876, %878
  %880 = call noundef ptr @__remill_write_memory_32(ptr noundef %873, i32 noundef %879, i32 noundef %872) #3
  store i32 %876, ptr %874, align 8
  store ptr %880, ptr %MEMORY, align 4
  br label %881

881:                                              ; preds = %869
  %882 = load i32, ptr %NEXT_PC, align 4
  store i32 %882, ptr %PC, align 4
  %883 = add i32 %882, 1
  store i32 %883, ptr %NEXT_PC, align 4
  %884 = load i32, ptr %ESI, align 4
  %885 = load ptr, ptr %MEMORY, align 4
  %886 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %887 = load i32, ptr %886, align 8
  %888 = add i32 %887, -4
  %889 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %890 = load i32, ptr %889, align 8
  %891 = add i32 %888, %890
  %892 = call noundef ptr @__remill_write_memory_32(ptr noundef %885, i32 noundef %891, i32 noundef %884) #3
  store i32 %888, ptr %886, align 8
  store ptr %892, ptr %MEMORY, align 4
  br label %893

893:                                              ; preds = %881
  %894 = load i32, ptr %NEXT_PC, align 4
  store i32 %894, ptr %PC, align 4
  %895 = add i32 %894, 6
  store i32 %895, ptr %NEXT_PC, align 4
  %896 = load i32, ptr %ESI, align 4
  %897 = load i32, ptr %DSBASE, align 4
  %898 = add i32 %896, 3868
  %899 = add i32 %898, %897
  %900 = load ptr, ptr %MEMORY, align 4
  %901 = call noundef i32 @__remill_read_memory_32(ptr noundef %900, i32 noundef %899) #3
  %902 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %903 = load i32, ptr %902, align 8
  %904 = add i32 %903, -4
  %905 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %906 = load i32, ptr %905, align 8
  %907 = add i32 %904, %906
  %908 = call noundef ptr @__remill_write_memory_32(ptr noundef %900, i32 noundef %907, i32 noundef %901) #3
  store i32 %904, ptr %902, align 8
  store ptr %908, ptr %MEMORY, align 4
  br label %909

909:                                              ; preds = %893
  %910 = load i32, ptr %NEXT_PC, align 4
  store i32 %910, ptr %PC, align 4
  %911 = add i32 %910, 2
  store i32 %911, ptr %NEXT_PC, align 4
  %912 = load ptr, ptr %MEMORY, align 4
  %913 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %914 = load i32, ptr %913, align 8
  %915 = add i32 %914, -4
  %916 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %917 = load i32, ptr %916, align 8
  %918 = add i32 %915, %917
  %919 = call noundef ptr @__remill_write_memory_32(ptr noundef %912, i32 noundef %918, i32 noundef 2) #3
  store i32 %915, ptr %913, align 8
  store ptr %919, ptr %MEMORY, align 4
  br label %920

920:                                              ; preds = %909
  %921 = load i32, ptr %NEXT_PC, align 4
  store i32 %921, ptr %PC, align 4
  %922 = add i32 %921, 6
  store i32 %922, ptr %NEXT_PC, align 4
  %923 = load i32, ptr %ESP, align 4
  %924 = load i32, ptr %SSBASE, align 4
  %925 = add i32 %923, 24
  %926 = add i32 %925, %924
  %927 = load ptr, ptr %MEMORY, align 4
  %928 = load float, ptr %XMM0, align 1
  %929 = call noundef ptr @__remill_write_memory_f32(ptr noundef %927, i32 noundef %926, float noundef %928) #3
  store ptr %929, ptr %MEMORY, align 4
  br label %930

930:                                              ; preds = %920
  %931 = load i32, ptr %NEXT_PC, align 4
  store i32 %931, ptr %PC, align 4
  %932 = add i32 %931, 6
  store i32 %932, ptr %NEXT_PC, align 4
  %933 = load i32, ptr %ESP, align 4
  %934 = load i32, ptr %SSBASE, align 4
  %935 = add i32 %933, 44
  %936 = add i32 %935, %934
  %937 = load ptr, ptr %MEMORY, align 4
  %938 = load float, ptr %XMM0, align 1
  %939 = call noundef ptr @__remill_write_memory_f32(ptr noundef %937, i32 noundef %936, float noundef %938) #3
  store ptr %939, ptr %MEMORY, align 4
  br label %940

940:                                              ; preds = %930
  %941 = load i32, ptr %NEXT_PC, align 4
  store i32 %941, ptr %PC, align 4
  %942 = add i32 %941, 5
  store i32 %942, ptr %NEXT_PC, align 4
  %943 = load i32, ptr %NEXT_PC, align 4
  %944 = add i32 %943, 2671235
  %945 = load i32, ptr %NEXT_PC, align 4
  %946 = load ptr, ptr %MEMORY, align 4
  %947 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %948 = load i32, ptr %947, align 8
  %949 = add i32 %948, -4
  %950 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %951 = load i32, ptr %950, align 8
  %952 = add i32 %949, %951
  %953 = call noundef ptr @__remill_write_memory_32(ptr noundef %946, i32 noundef %952, i32 noundef %945) #3
  store i32 %949, ptr %947, align 8
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %944, ptr %954, align 8
  store i32 %944, ptr %NEXT_PC, align 4
  store i32 %945, ptr %RETURN_PC, align 4
  store ptr %953, ptr %MEMORY, align 4
  %955 = load ptr, ptr %MEMORY, align 4
  %956 = load i32, ptr %PC, align 4
  %957 = call ptr @sub_96c010(ptr %state, i32 %956, ptr %955)
  %958 = load i32, ptr %RETURN_PC, align 4
  store i32 %958, ptr %NEXT_PC, align 4
  br label %959

959:                                              ; preds = %940
  %960 = load i32, ptr %NEXT_PC, align 4
  store i32 %960, ptr %PC, align 4
  %961 = add i32 %960, 1
  store i32 %961, ptr %NEXT_PC, align 4
  %962 = load i32, ptr %ECX, align 4
  %963 = load ptr, ptr %MEMORY, align 4
  %964 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %965 = load i32, ptr %964, align 8
  %966 = add i32 %965, -4
  %967 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %968 = load i32, ptr %967, align 8
  %969 = add i32 %966, %968
  %970 = call noundef ptr @__remill_write_memory_32(ptr noundef %963, i32 noundef %969, i32 noundef %962) #3
  store i32 %966, ptr %964, align 8
  store ptr %970, ptr %MEMORY, align 4
  br label %971

971:                                              ; preds = %959
  %972 = load i32, ptr %NEXT_PC, align 4
  store i32 %972, ptr %PC, align 4
  %973 = add i32 %972, 3
  store i32 %973, ptr %NEXT_PC, align 4
  %974 = load ptr, ptr %MEMORY, align 4
  %975 = load i32, ptr %XMM1, align 1
  %976 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %977 = load i32, ptr %976, align 1
  %978 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %979 = load i32, ptr %978, align 1
  %980 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %981 = load i32, ptr %980, align 1
  %982 = load i32, ptr %XMM1, align 1
  %983 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %984 = load i32, ptr %983, align 1
  %985 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %986 = load i32, ptr %985, align 1
  %987 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %988 = load i32, ptr %987, align 1
  %989 = xor i32 %982, %975
  %990 = xor i32 %984, %977
  %991 = xor i32 %986, %979
  %992 = xor i32 %988, %981
  store i32 %989, ptr %XMM1, align 1
  %993 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store i32 %990, ptr %993, align 1
  %994 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store i32 %991, ptr %994, align 1
  %995 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store i32 %992, ptr %995, align 1
  store ptr %974, ptr %MEMORY, align 4
  br label %996

996:                                              ; preds = %971
  %997 = load i32, ptr %NEXT_PC, align 4
  store i32 %997, ptr %PC, align 4
  %998 = add i32 %997, 1
  store i32 %998, ptr %NEXT_PC, align 4
  %999 = load i32, ptr %ESI, align 4
  %1000 = load ptr, ptr %MEMORY, align 4
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1002 = load i32, ptr %1001, align 8
  %1003 = add i32 %1002, -4
  %1004 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1005 = load i32, ptr %1004, align 8
  %1006 = add i32 %1003, %1005
  %1007 = call noundef ptr @__remill_write_memory_32(ptr noundef %1000, i32 noundef %1006, i32 noundef %999) #3
  store i32 %1003, ptr %1001, align 8
  store ptr %1007, ptr %MEMORY, align 4
  br label %1008

1008:                                             ; preds = %996
  %1009 = load i32, ptr %NEXT_PC, align 4
  store i32 %1009, ptr %PC, align 4
  %1010 = add i32 %1009, 6
  store i32 %1010, ptr %NEXT_PC, align 4
  %1011 = load i32, ptr %ESI, align 4
  %1012 = load i32, ptr %DSBASE, align 4
  %1013 = add i32 %1011, 3868
  %1014 = add i32 %1013, %1012
  %1015 = load ptr, ptr %MEMORY, align 4
  %1016 = call noundef i32 @__remill_read_memory_32(ptr noundef %1015, i32 noundef %1014) #3
  %1017 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1018 = load i32, ptr %1017, align 8
  %1019 = add i32 %1018, -4
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1021 = load i32, ptr %1020, align 8
  %1022 = add i32 %1019, %1021
  %1023 = call noundef ptr @__remill_write_memory_32(ptr noundef %1015, i32 noundef %1022, i32 noundef %1016) #3
  store i32 %1019, ptr %1017, align 8
  store ptr %1023, ptr %MEMORY, align 4
  br label %1024

1024:                                             ; preds = %1008
  %1025 = load i32, ptr %NEXT_PC, align 4
  store i32 %1025, ptr %PC, align 4
  %1026 = add i32 %1025, 4
  store i32 %1026, ptr %NEXT_PC, align 4
  %1027 = load ptr, ptr %MEMORY, align 4
  %1028 = load float, ptr %XMM1, align 1
  %1029 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1030 = load float, ptr %1029, align 1
  %1031 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1032 = load float, ptr %1031, align 1
  %1033 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1034 = load float, ptr %1033, align 1
  %1035 = load float, ptr %XMM0, align 1
  %1036 = fsub float %1028, %1035
  store float %1036, ptr %XMM1, align 1
  %1037 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1030, ptr %1037, align 1
  %1038 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1032, ptr %1038, align 1
  %1039 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1034, ptr %1039, align 1
  store ptr %1027, ptr %MEMORY, align 4
  br label %1040

1040:                                             ; preds = %1024
  %1041 = load i32, ptr %NEXT_PC, align 4
  store i32 %1041, ptr %PC, align 4
  %1042 = add i32 %1041, 2
  store i32 %1042, ptr %NEXT_PC, align 4
  %1043 = load ptr, ptr %MEMORY, align 4
  %1044 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1045 = load i32, ptr %1044, align 8
  %1046 = add i32 %1045, -4
  %1047 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1048 = load i32, ptr %1047, align 8
  %1049 = add i32 %1046, %1048
  %1050 = call noundef ptr @__remill_write_memory_32(ptr noundef %1043, i32 noundef %1049, i32 noundef 3) #3
  store i32 %1046, ptr %1044, align 8
  store ptr %1050, ptr %MEMORY, align 4
  br label %1051

1051:                                             ; preds = %1040
  %1052 = load i32, ptr %NEXT_PC, align 4
  store i32 %1052, ptr %PC, align 4
  %1053 = add i32 %1052, 6
  store i32 %1053, ptr %NEXT_PC, align 4
  %1054 = load i32, ptr %ESP, align 4
  %1055 = load i32, ptr %SSBASE, align 4
  %1056 = add i32 %1054, 28
  %1057 = add i32 %1056, %1055
  %1058 = load ptr, ptr %MEMORY, align 4
  %1059 = load float, ptr %XMM1, align 1
  %1060 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1058, i32 noundef %1057, float noundef %1059) #3
  store ptr %1060, ptr %MEMORY, align 4
  br label %1061

1061:                                             ; preds = %1051
  %1062 = load i32, ptr %NEXT_PC, align 4
  store i32 %1062, ptr %PC, align 4
  %1063 = add i32 %1062, 5
  store i32 %1063, ptr %NEXT_PC, align 4
  %1064 = load i32, ptr %NEXT_PC, align 4
  %1065 = add i32 %1064, 2671207
  %1066 = load i32, ptr %NEXT_PC, align 4
  %1067 = load ptr, ptr %MEMORY, align 4
  %1068 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1069 = load i32, ptr %1068, align 8
  %1070 = add i32 %1069, -4
  %1071 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1072 = load i32, ptr %1071, align 8
  %1073 = add i32 %1070, %1072
  %1074 = call noundef ptr @__remill_write_memory_32(ptr noundef %1067, i32 noundef %1073, i32 noundef %1066) #3
  store i32 %1070, ptr %1068, align 8
  %1075 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1065, ptr %1075, align 8
  store i32 %1065, ptr %NEXT_PC, align 4
  store i32 %1066, ptr %RETURN_PC, align 4
  store ptr %1074, ptr %MEMORY, align 4
  %1076 = load ptr, ptr %MEMORY, align 4
  %1077 = load i32, ptr %PC, align 4
  %1078 = call ptr @sub_96c010(ptr %state, i32 %1077, ptr %1076)
  %1079 = load i32, ptr %RETURN_PC, align 4
  store i32 %1079, ptr %NEXT_PC, align 4
  br label %1080

1080:                                             ; preds = %1061
  %1081 = load i32, ptr %NEXT_PC, align 4
  store i32 %1081, ptr %PC, align 4
  %1082 = add i32 %1081, 3
  store i32 %1082, ptr %NEXT_PC, align 4
  %1083 = load ptr, ptr %MEMORY, align 4
  %1084 = load float, ptr %XMM0, align 1
  %1085 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %1086 = load float, ptr %1085, align 1
  %1087 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %1088 = load float, ptr %1087, align 1
  %1089 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %1090 = load float, ptr %1089, align 1
  store float %1084, ptr %XMM1, align 1
  %1091 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1086, ptr %1091, align 1
  %1092 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1088, ptr %1092, align 1
  %1093 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1090, ptr %1093, align 1
  store ptr %1083, ptr %MEMORY, align 4
  br label %1094

1094:                                             ; preds = %1080
  %1095 = load i32, ptr %NEXT_PC, align 4
  store i32 %1095, ptr %PC, align 4
  %1096 = add i32 %1095, 6
  store i32 %1096, ptr %NEXT_PC, align 4
  %1097 = load i32, ptr %ESP, align 4
  %1098 = load i32, ptr %SSBASE, align 4
  %1099 = add i32 %1097, 12
  %1100 = add i32 %1099, %1098
  %1101 = load ptr, ptr %MEMORY, align 4
  %1102 = load float, ptr %XMM1, align 1
  %1103 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1104 = load float, ptr %1103, align 1
  %1105 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1106 = load float, ptr %1105, align 1
  %1107 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1108 = load float, ptr %1107, align 1
  %1109 = call float @__remill_read_memory_f32(ptr noundef %1101, i32 noundef %1100) #3
  %1110 = fadd float %1102, %1109
  store float %1110, ptr %XMM1, align 1
  %1111 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1104, ptr %1111, align 1
  %1112 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1106, ptr %1112, align 1
  %1113 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1108, ptr %1113, align 1
  store ptr %1101, ptr %MEMORY, align 4
  br label %702

1114:                                             ; preds = %702
  %1115 = load i32, ptr %NEXT_PC, align 4
  store i32 %1115, ptr %PC, align 4
  %1116 = add i32 %1115, 4
  store i32 %1116, ptr %NEXT_PC, align 4
  %1117 = load i32, ptr %ESP, align 4
  %1118 = add i32 %1117, 16
  %1119 = load ptr, ptr %MEMORY, align 4
  store i32 %1118, ptr %EAX, align 4
  store ptr %1119, ptr %MEMORY, align 4
  br label %1120

1120:                                             ; preds = %1114
  %1121 = load i32, ptr %NEXT_PC, align 4
  store i32 %1121, ptr %PC, align 4
  %1122 = add i32 %1121, 1
  store i32 %1122, ptr %NEXT_PC, align 4
  %1123 = load i32, ptr %EAX, align 4
  %1124 = load ptr, ptr %MEMORY, align 4
  %1125 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1126 = load i32, ptr %1125, align 8
  %1127 = add i32 %1126, -4
  %1128 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1129 = load i32, ptr %1128, align 8
  %1130 = add i32 %1127, %1129
  %1131 = call noundef ptr @__remill_write_memory_32(ptr noundef %1124, i32 noundef %1130, i32 noundef %1123) #3
  store i32 %1127, ptr %1125, align 8
  store ptr %1131, ptr %MEMORY, align 4
  br label %1132

1132:                                             ; preds = %1120
  %1133 = load i32, ptr %NEXT_PC, align 4
  store i32 %1133, ptr %PC, align 4
  %1134 = add i32 %1133, 4
  store i32 %1134, ptr %NEXT_PC, align 4
  %1135 = load i32, ptr %ESP, align 4
  %1136 = add i32 %1135, 40
  %1137 = load ptr, ptr %MEMORY, align 4
  store i32 %1136, ptr %EAX, align 4
  store ptr %1137, ptr %MEMORY, align 4
  br label %1138

1138:                                             ; preds = %1132
  %1139 = load i32, ptr %NEXT_PC, align 4
  store i32 %1139, ptr %PC, align 4
  %1140 = add i32 %1139, 6
  store i32 %1140, ptr %NEXT_PC, align 4
  %1141 = load i32, ptr %ESP, align 4
  %1142 = load i32, ptr %SSBASE, align 4
  %1143 = add i32 %1141, 36
  %1144 = add i32 %1143, %1142
  %1145 = load ptr, ptr %MEMORY, align 4
  %1146 = load float, ptr %XMM1, align 1
  %1147 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1145, i32 noundef %1144, float noundef %1146) #3
  store ptr %1147, ptr %MEMORY, align 4
  br label %1148

1148:                                             ; preds = %1138
  %1149 = load i32, ptr %NEXT_PC, align 4
  store i32 %1149, ptr %PC, align 4
  %1150 = add i32 %1149, 1
  store i32 %1150, ptr %NEXT_PC, align 4
  %1151 = load i32, ptr %EAX, align 4
  %1152 = load ptr, ptr %MEMORY, align 4
  %1153 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1154 = load i32, ptr %1153, align 8
  %1155 = add i32 %1154, -4
  %1156 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1157 = load i32, ptr %1156, align 8
  %1158 = add i32 %1155, %1157
  %1159 = call noundef ptr @__remill_write_memory_32(ptr noundef %1152, i32 noundef %1158, i32 noundef %1151) #3
  store i32 %1155, ptr %1153, align 8
  store ptr %1159, ptr %MEMORY, align 4
  br label %1160

1160:                                             ; preds = %1148
  %1161 = load i32, ptr %NEXT_PC, align 4
  store i32 %1161, ptr %PC, align 4
  %1162 = add i32 %1161, 6
  store i32 %1162, ptr %NEXT_PC, align 4
  %1163 = load i32, ptr %EDI, align 4
  %1164 = add i32 %1163, 113624
  %1165 = load ptr, ptr %MEMORY, align 4
  store i32 %1164, ptr %ECX, align 4
  store ptr %1165, ptr %MEMORY, align 4
  br label %1166

1166:                                             ; preds = %1160
  %1167 = load i32, ptr %NEXT_PC, align 4
  store i32 %1167, ptr %PC, align 4
  %1168 = add i32 %1167, 6
  store i32 %1168, ptr %NEXT_PC, align 4
  %1169 = load i32, ptr %ESP, align 4
  %1170 = load i32, ptr %SSBASE, align 4
  %1171 = add i32 %1169, 20
  %1172 = add i32 %1171, %1170
  %1173 = load ptr, ptr %MEMORY, align 4
  %1174 = load float, ptr %XMM1, align 1
  %1175 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1173, i32 noundef %1172, float noundef %1174) #3
  store ptr %1175, ptr %MEMORY, align 4
  br label %1176

1176:                                             ; preds = %1166
  %1177 = load i32, ptr %NEXT_PC, align 4
  store i32 %1177, ptr %PC, align 4
  %1178 = add i32 %1177, 8
  store i32 %1178, ptr %NEXT_PC, align 4
  %1179 = load i32, ptr %ESP, align 4
  %1180 = load i32, ptr %SSBASE, align 4
  %1181 = add i32 %1179, 24
  %1182 = add i32 %1181, %1180
  %1183 = load ptr, ptr %MEMORY, align 4
  %1184 = call noundef ptr @__remill_write_memory_32(ptr noundef %1183, i32 noundef %1182, i32 noundef 12) #3
  store ptr %1184, ptr %MEMORY, align 4
  br label %1185

1185:                                             ; preds = %1176
  %1186 = load i32, ptr %NEXT_PC, align 4
  store i32 %1186, ptr %PC, align 4
  %1187 = add i32 %1186, 5
  store i32 %1187, ptr %NEXT_PC, align 4
  %1188 = load i32, ptr %NEXT_PC, align 4
  %1189 = sub i32 %1188, 2839153
  %1190 = load i32, ptr %NEXT_PC, align 4
  %1191 = load ptr, ptr %MEMORY, align 4
  %1192 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1193 = load i32, ptr %1192, align 8
  %1194 = add i32 %1193, -4
  %1195 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1196 = load i32, ptr %1195, align 8
  %1197 = add i32 %1194, %1196
  %1198 = call noundef ptr @__remill_write_memory_32(ptr noundef %1191, i32 noundef %1197, i32 noundef %1190) #3
  store i32 %1194, ptr %1192, align 8
  %1199 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1189, ptr %1199, align 8
  store i32 %1189, ptr %NEXT_PC, align 4
  store i32 %1190, ptr %RETURN_PC, align 4
  store ptr %1198, ptr %MEMORY, align 4
  %1200 = load ptr, ptr %MEMORY, align 4
  %1201 = load i32, ptr %PC, align 4
  %1202 = call ptr @sub_42ab70(ptr %state, i32 %1201, ptr %1200)
  %1203 = load i32, ptr %RETURN_PC, align 4
  store i32 %1203, ptr %NEXT_PC, align 4
  br label %1204

1204:                                             ; preds = %1185
  %1205 = load i32, ptr %NEXT_PC, align 4
  store i32 %1205, ptr %PC, align 4
  %1206 = add i32 %1205, 4
  store i32 %1206, ptr %NEXT_PC, align 4
  %1207 = load i32, ptr %ESP, align 4
  %1208 = load i32, ptr %SSBASE, align 4
  %1209 = add i32 %1207, 44
  %1210 = add i32 %1209, %1208
  %1211 = load ptr, ptr %MEMORY, align 4
  %1212 = call noundef i32 @__remill_read_memory_32(ptr noundef %1211, i32 noundef %1210) #3
  store i32 %1212, ptr %EAX, align 4
  store ptr %1211, ptr %MEMORY, align 4
  br label %1213

1213:                                             ; preds = %1204
  %1214 = load i32, ptr %NEXT_PC, align 4
  store i32 %1214, ptr %PC, align 4
  %1215 = add i32 %1214, 8
  store i32 %1215, ptr %NEXT_PC, align 4
  %1216 = load i32, ptr %DSBASE, align 4
  %1217 = add i32 12386132, %1216
  %1218 = load ptr, ptr %MEMORY, align 4
  %1219 = call float @__remill_read_memory_f32(ptr noundef %1218, i32 noundef %1217) #3
  store float %1219, ptr %XMM0, align 1
  %1220 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %1220, align 1
  %1221 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %1221, align 1
  %1222 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %1222, align 1
  store ptr %1218, ptr %MEMORY, align 4
  br label %1223

1223:                                             ; preds = %1213
  %1224 = load i32, ptr %NEXT_PC, align 4
  store i32 %1224, ptr %PC, align 4
  %1225 = add i32 %1224, 4
  store i32 %1225, ptr %NEXT_PC, align 4
  %1226 = load i32, ptr %EAX, align 4
  %1227 = load i32, ptr %DSBASE, align 4
  %1228 = add i32 %1226, 13
  %1229 = add i32 %1228, %1227
  %1230 = load ptr, ptr %MEMORY, align 4
  %1231 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1230, i32 noundef %1229) #3
  %1232 = zext i8 %1231 to i32
  %1233 = zext i8 %1231 to i32
  %1234 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1232, i32 noundef 0, i32 noundef %1233) #3
  %1235 = zext i1 %1234 to i8
  %1236 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1235, ptr %1236, align 1
  %1237 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1231)
  %1238 = and i8 %1237, 1
  %1239 = xor i8 %1238, 1
  %1240 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1239, ptr %1240, align 1
  %1241 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1241, align 1
  %1242 = icmp eq i8 %1231, 0
  %1243 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1242, i32 noundef %1232, i32 noundef 0, i32 noundef %1233) #3
  %1244 = zext i1 %1243 to i8
  %1245 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1244, ptr %1245, align 1
  %1246 = icmp slt i8 %1231, 0
  %1247 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1246, i32 noundef %1232, i32 noundef 0, i32 noundef %1233) #3
  %1248 = zext i1 %1247 to i8
  %1249 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1248, ptr %1249, align 1
  %1250 = lshr i8 %1231, 7
  %1251 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1232, i32 noundef 0, i32 noundef %1233) #3
  %1252 = zext i1 %1251 to i8
  %1253 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1252, ptr %1253, align 1
  store ptr %1230, ptr %MEMORY, align 4
  br label %1254

1254:                                             ; preds = %1223
  %1255 = load i32, ptr %NEXT_PC, align 4
  store i32 %1255, ptr %PC, align 4
  %1256 = add i32 %1255, 2
  store i32 %1256, ptr %NEXT_PC, align 4
  %1257 = load i32, ptr %NEXT_PC, align 4
  %1258 = add i32 %1257, 56
  %1259 = load i32, ptr %NEXT_PC, align 4
  %1260 = load ptr, ptr %MEMORY, align 4
  %1261 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1262 = load i8, ptr %1261, align 1
  %1263 = icmp eq i8 %1262, 0
  %1264 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1263) #4
  %1265 = zext i1 %1264 to i8
  store i8 %1265, ptr %BRANCH_TAKEN, align 1
  %1266 = select i1 %1264, i32 %1258, i32 %1259
  store i32 %1266, ptr %NEXT_PC, align 4
  store ptr %1260, ptr %MEMORY, align 4
  %1267 = load i8, ptr %BRANCH_TAKEN, align 1
  %1268 = icmp eq i8 %1267, 1
  br i1 %1268, label %1269, label %1278

1269:                                             ; preds = %1319, %1254
  %1270 = load i32, ptr %NEXT_PC, align 4
  store i32 %1270, ptr %PC, align 4
  %1271 = add i32 %1270, 6
  store i32 %1271, ptr %NEXT_PC, align 4
  %1272 = load i32, ptr %EDI, align 4
  %1273 = load i32, ptr %DSBASE, align 4
  %1274 = add i32 %1272, 113624
  %1275 = add i32 %1274, %1273
  %1276 = load ptr, ptr %MEMORY, align 4
  %1277 = call noundef i32 @__remill_read_memory_32(ptr noundef %1276, i32 noundef %1275) #3
  store i32 %1277, ptr %ESI, align 4
  store ptr %1276, ptr %MEMORY, align 4
  br label %1501

1278:                                             ; preds = %1254
  %1279 = load i32, ptr %NEXT_PC, align 4
  store i32 %1279, ptr %PC, align 4
  %1280 = add i32 %1279, 4
  store i32 %1280, ptr %NEXT_PC, align 4
  %1281 = load i32, ptr %EAX, align 4
  %1282 = load i32, ptr %DSBASE, align 4
  %1283 = add i32 %1281, 16
  %1284 = add i32 %1283, %1282
  %1285 = load ptr, ptr %MEMORY, align 4
  %1286 = call noundef i32 @__remill_read_memory_32(ptr noundef %1285, i32 noundef %1284) #3
  %1287 = sub i32 %1286, 12
  %1288 = icmp ult i32 %1286, 12
  %1289 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1288, i32 noundef %1286, i32 noundef 12, i32 noundef %1287) #3
  %1290 = zext i1 %1289 to i8
  %1291 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1290, ptr %1291, align 1
  %1292 = trunc i32 %1287 to i8
  %1293 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1292)
  %1294 = and i8 %1293, 1
  %1295 = xor i8 %1294, 1
  %1296 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1295, ptr %1296, align 1
  %1297 = xor i32 %1287, %1286
  %1298 = xor i32 %1297, 12
  %1299 = trunc i32 %1298 to i8
  %1300 = lshr i8 %1299, 4
  %1301 = and i8 %1300, 1
  %1302 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1301, ptr %1302, align 1
  %1303 = icmp eq i32 %1286, 12
  %1304 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1303, i32 noundef %1286, i32 noundef 12, i32 noundef %1287) #3
  %1305 = zext i1 %1304 to i8
  %1306 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1305, ptr %1306, align 1
  %1307 = icmp slt i32 %1287, 0
  %1308 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1307, i32 noundef %1286, i32 noundef 12, i32 noundef %1287) #3
  %1309 = zext i1 %1308 to i8
  %1310 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1309, ptr %1310, align 1
  %1311 = xor i32 %1286, 12
  %1312 = lshr i32 %1311, 31
  %1313 = lshr i32 %1297, 31
  %1314 = add nuw nsw i32 %1313, %1312
  %1315 = icmp eq i32 %1314, 2
  %1316 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1315, i32 noundef %1286, i32 noundef 12, i32 noundef %1287) #3
  %1317 = zext i1 %1316 to i8
  %1318 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1317, ptr %1318, align 1
  store ptr %1285, ptr %MEMORY, align 4
  br label %1319

1319:                                             ; preds = %1278
  %1320 = load i32, ptr %NEXT_PC, align 4
  store i32 %1320, ptr %PC, align 4
  %1321 = add i32 %1320, 2
  store i32 %1321, ptr %NEXT_PC, align 4
  %1322 = load i32, ptr %NEXT_PC, align 4
  %1323 = add i32 %1322, 50
  %1324 = load i32, ptr %NEXT_PC, align 4
  %1325 = load ptr, ptr %MEMORY, align 4
  %1326 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1327 = load i8, ptr %1326, align 1
  %1328 = icmp eq i8 %1327, 0
  %1329 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1330 = load i8, ptr %1329, align 1
  %1331 = icmp ne i8 %1330, 0
  %1332 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1333 = load i8, ptr %1332, align 1
  %1334 = icmp eq i8 %1333, 0
  %1335 = xor i1 %1331, %1334
  %1336 = and i1 %1328, %1335
  %1337 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %1336) #4
  %1338 = zext i1 %1337 to i8
  store i8 %1338, ptr %BRANCH_TAKEN, align 1
  %1339 = select i1 %1337, i32 %1323, i32 %1324
  store i32 %1339, ptr %NEXT_PC, align 4
  store ptr %1325, ptr %MEMORY, align 4
  %1340 = load i8, ptr %BRANCH_TAKEN, align 1
  %1341 = icmp eq i8 %1340, 1
  br i1 %1341, label %1269, label %1342

1342:                                             ; preds = %1319
  %1343 = load i32, ptr %NEXT_PC, align 4
  store i32 %1343, ptr %PC, align 4
  %1344 = add i32 %1343, 6
  store i32 %1344, ptr %NEXT_PC, align 4
  %1345 = load i32, ptr %EDI, align 4
  %1346 = load i32, ptr %DSBASE, align 4
  %1347 = add i32 %1345, 113624
  %1348 = add i32 %1347, %1346
  %1349 = load ptr, ptr %MEMORY, align 4
  %1350 = call noundef i32 @__remill_read_memory_32(ptr noundef %1349, i32 noundef %1348) #3
  store i32 %1350, ptr %ESI, align 4
  store ptr %1349, ptr %MEMORY, align 4
  br label %1351

1351:                                             ; preds = %1342
  %1352 = load i32, ptr %NEXT_PC, align 4
  store i32 %1352, ptr %PC, align 4
  %1353 = add i32 %1352, 6
  store i32 %1353, ptr %NEXT_PC, align 4
  %1354 = load i32, ptr %ESP, align 4
  %1355 = load i32, ptr %SSBASE, align 4
  %1356 = add i32 %1354, 8
  %1357 = add i32 %1356, %1355
  %1358 = load ptr, ptr %MEMORY, align 4
  %1359 = call float @__remill_read_memory_f32(ptr noundef %1358, i32 noundef %1357) #3
  store float %1359, ptr %XMM5, align 1
  %1360 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float 0.000000e+00, ptr %1360, align 1
  %1361 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float 0.000000e+00, ptr %1361, align 1
  %1362 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float 0.000000e+00, ptr %1362, align 1
  store ptr %1358, ptr %MEMORY, align 4
  br label %1363

1363:                                             ; preds = %1351
  %1364 = load i32, ptr %NEXT_PC, align 4
  store i32 %1364, ptr %PC, align 4
  %1365 = add i32 %1364, 2
  store i32 %1365, ptr %NEXT_PC, align 4
  %1366 = load i32, ptr %EAX, align 4
  %1367 = load i32, ptr %ESI, align 4
  %1368 = load ptr, ptr %MEMORY, align 4
  %1369 = sub i32 %1366, %1367
  %1370 = icmp ult i32 %1366, %1367
  %1371 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1370, i32 noundef %1366, i32 noundef %1367, i32 noundef %1369) #3
  %1372 = zext i1 %1371 to i8
  %1373 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1372, ptr %1373, align 1
  %1374 = trunc i32 %1369 to i8
  %1375 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1374)
  %1376 = and i8 %1375, 1
  %1377 = xor i8 %1376, 1
  %1378 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1377, ptr %1378, align 1
  %1379 = xor i32 %1369, %1366
  %1380 = xor i32 %1379, %1367
  %1381 = trunc i32 %1380 to i8
  %1382 = lshr i8 %1381, 4
  %1383 = and i8 %1382, 1
  %1384 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1383, ptr %1384, align 1
  %1385 = icmp eq i32 %1366, %1367
  %1386 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1385, i32 noundef %1366, i32 noundef %1367, i32 noundef %1369) #3
  %1387 = zext i1 %1386 to i8
  %1388 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1387, ptr %1388, align 1
  %1389 = icmp slt i32 %1369, 0
  %1390 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1389, i32 noundef %1366, i32 noundef %1367, i32 noundef %1369) #3
  %1391 = zext i1 %1390 to i8
  %1392 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1391, ptr %1392, align 1
  %1393 = xor i32 %1367, %1366
  %1394 = lshr i32 %1393, 31
  %1395 = lshr i32 %1379, 31
  %1396 = add nuw nsw i32 %1395, %1394
  %1397 = icmp eq i32 %1396, 2
  %1398 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1397, i32 noundef %1366, i32 noundef %1367, i32 noundef %1369) #3
  %1399 = zext i1 %1398 to i8
  %1400 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1399, ptr %1400, align 1
  store ptr %1368, ptr %MEMORY, align 4
  br label %1401

1401:                                             ; preds = %1363
  %1402 = load i32, ptr %NEXT_PC, align 4
  store i32 %1402, ptr %PC, align 4
  %1403 = add i32 %1402, 2
  store i32 %1403, ptr %NEXT_PC, align 4
  %1404 = load i32, ptr %NEXT_PC, align 4
  %1405 = add i32 %1404, 46
  %1406 = load i32, ptr %NEXT_PC, align 4
  %1407 = load ptr, ptr %MEMORY, align 4
  %1408 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1409 = load i8, ptr %1408, align 1
  %1410 = icmp ne i8 %1409, 0
  %1411 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1410) #4
  %1412 = zext i1 %1411 to i8
  store i8 %1412, ptr %BRANCH_TAKEN, align 1
  %1413 = select i1 %1411, i32 %1405, i32 %1406
  store i32 %1413, ptr %NEXT_PC, align 4
  store ptr %1407, ptr %MEMORY, align 4
  %1414 = load i8, ptr %BRANCH_TAKEN, align 1
  %1415 = icmp eq i8 %1414, 1
  br i1 %1415, label %1416, label %1422

1416:                                             ; preds = %1501, %1494, %1401
  %1417 = load i32, ptr %NEXT_PC, align 4
  store i32 %1417, ptr %PC, align 4
  %1418 = add i32 %1417, 4
  store i32 %1418, ptr %NEXT_PC, align 4
  %1419 = load i32, ptr %ESP, align 4
  %1420 = add i32 %1419, 16
  %1421 = load ptr, ptr %MEMORY, align 4
  store i32 %1420, ptr %EAX, align 4
  store ptr %1421, ptr %MEMORY, align 4
  br label %1513

1422:                                             ; preds = %1401
  %1423 = load i32, ptr %NEXT_PC, align 4
  store i32 %1423, ptr %PC, align 4
  %1424 = add i32 %1423, 4
  store i32 %1424, ptr %NEXT_PC, align 4
  %1425 = load ptr, ptr %MEMORY, align 4
  %1426 = load float, ptr %XMM5, align 1
  %1427 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %1428 = load float, ptr %1427, align 1
  %1429 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %1430 = load float, ptr %1429, align 1
  %1431 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %1432 = load float, ptr %1431, align 1
  %1433 = load float, ptr %XMM0, align 1
  %1434 = fmul float %1426, %1433
  store float %1434, ptr %XMM5, align 1
  %1435 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float %1428, ptr %1435, align 1
  %1436 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float %1430, ptr %1436, align 1
  %1437 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float %1432, ptr %1437, align 1
  store ptr %1425, ptr %MEMORY, align 4
  br label %1438

1438:                                             ; preds = %1422
  %1439 = load i32, ptr %NEXT_PC, align 4
  store i32 %1439, ptr %PC, align 4
  %1440 = add i32 %1439, 4
  store i32 %1440, ptr %NEXT_PC, align 4
  %1441 = load ptr, ptr %MEMORY, align 4
  %1442 = load float, ptr %XMM1, align 1
  %1443 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1444 = load float, ptr %1443, align 1
  %1445 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1446 = load float, ptr %1445, align 1
  %1447 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1448 = load float, ptr %1447, align 1
  %1449 = load float, ptr %XMM0, align 1
  %1450 = fmul float %1442, %1449
  store float %1450, ptr %XMM1, align 1
  %1451 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1444, ptr %1451, align 1
  %1452 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1446, ptr %1452, align 1
  %1453 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1448, ptr %1453, align 1
  store ptr %1441, ptr %MEMORY, align 4
  br label %1454

1454:                                             ; preds = %1438
  %1455 = load i32, ptr %NEXT_PC, align 4
  store i32 %1455, ptr %PC, align 4
  %1456 = add i32 %1455, 6
  store i32 %1456, ptr %NEXT_PC, align 4
  %1457 = load i32, ptr %ESP, align 4
  %1458 = load i32, ptr %SSBASE, align 4
  %1459 = add i32 %1457, 8
  %1460 = add i32 %1459, %1458
  %1461 = load ptr, ptr %MEMORY, align 4
  %1462 = load float, ptr %XMM5, align 1
  %1463 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1461, i32 noundef %1460, float noundef %1462) #3
  store ptr %1463, ptr %MEMORY, align 4
  br label %1464

1464:                                             ; preds = %1454
  %1465 = load i32, ptr %NEXT_PC, align 4
  store i32 %1465, ptr %PC, align 4
  %1466 = add i32 %1465, 6
  store i32 %1466, ptr %NEXT_PC, align 4
  %1467 = load i32, ptr %ESP, align 4
  %1468 = load i32, ptr %SSBASE, align 4
  %1469 = add i32 %1467, 28
  %1470 = add i32 %1469, %1468
  %1471 = load ptr, ptr %MEMORY, align 4
  %1472 = load float, ptr %XMM5, align 1
  %1473 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1471, i32 noundef %1470, float noundef %1472) #3
  store ptr %1473, ptr %MEMORY, align 4
  br label %1474

1474:                                             ; preds = %1464
  %1475 = load i32, ptr %NEXT_PC, align 4
  store i32 %1475, ptr %PC, align 4
  %1476 = add i32 %1475, 6
  store i32 %1476, ptr %NEXT_PC, align 4
  %1477 = load i32, ptr %ESP, align 4
  %1478 = load i32, ptr %SSBASE, align 4
  %1479 = add i32 %1477, 12
  %1480 = add i32 %1479, %1478
  %1481 = load ptr, ptr %MEMORY, align 4
  %1482 = load float, ptr %XMM1, align 1
  %1483 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1481, i32 noundef %1480, float noundef %1482) #3
  store ptr %1483, ptr %MEMORY, align 4
  br label %1484

1484:                                             ; preds = %1474
  %1485 = load i32, ptr %NEXT_PC, align 4
  store i32 %1485, ptr %PC, align 4
  %1486 = add i32 %1485, 6
  store i32 %1486, ptr %NEXT_PC, align 4
  %1487 = load i32, ptr %ESP, align 4
  %1488 = load i32, ptr %SSBASE, align 4
  %1489 = add i32 %1487, 32
  %1490 = add i32 %1489, %1488
  %1491 = load ptr, ptr %MEMORY, align 4
  %1492 = load float, ptr %XMM1, align 1
  %1493 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1491, i32 noundef %1490, float noundef %1492) #3
  store ptr %1493, ptr %MEMORY, align 4
  br label %1494

1494:                                             ; preds = %1484
  %1495 = load i32, ptr %NEXT_PC, align 4
  store i32 %1495, ptr %PC, align 4
  %1496 = add i32 %1495, 2
  store i32 %1496, ptr %NEXT_PC, align 4
  %1497 = load i32, ptr %NEXT_PC, align 4
  %1498 = add i32 %1497, 12
  %1499 = load ptr, ptr %MEMORY, align 4
  %1500 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1498, ptr %1500, align 8
  store i32 %1498, ptr %NEXT_PC, align 4
  store ptr %1499, ptr %MEMORY, align 4
  br label %1416

1501:                                             ; preds = %1269
  %1502 = load i32, ptr %NEXT_PC, align 4
  store i32 %1502, ptr %PC, align 4
  %1503 = add i32 %1502, 6
  store i32 %1503, ptr %NEXT_PC, align 4
  %1504 = load i32, ptr %ESP, align 4
  %1505 = load i32, ptr %SSBASE, align 4
  %1506 = add i32 %1504, 8
  %1507 = add i32 %1506, %1505
  %1508 = load ptr, ptr %MEMORY, align 4
  %1509 = call float @__remill_read_memory_f32(ptr noundef %1508, i32 noundef %1507) #3
  store float %1509, ptr %XMM5, align 1
  %1510 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float 0.000000e+00, ptr %1510, align 1
  %1511 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float 0.000000e+00, ptr %1511, align 1
  %1512 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float 0.000000e+00, ptr %1512, align 1
  store ptr %1508, ptr %MEMORY, align 4
  br label %1416

1513:                                             ; preds = %1416
  %1514 = load i32, ptr %NEXT_PC, align 4
  store i32 %1514, ptr %PC, align 4
  %1515 = add i32 %1514, 8
  store i32 %1515, ptr %NEXT_PC, align 4
  %1516 = load i32, ptr %ESP, align 4
  %1517 = load i32, ptr %SSBASE, align 4
  %1518 = add i32 %1516, 16
  %1519 = add i32 %1518, %1517
  %1520 = load ptr, ptr %MEMORY, align 4
  %1521 = call noundef ptr @__remill_write_memory_32(ptr noundef %1520, i32 noundef %1519, i32 noundef 76) #3
  store ptr %1521, ptr %MEMORY, align 4
  br label %1522

1522:                                             ; preds = %1513
  %1523 = load i32, ptr %NEXT_PC, align 4
  store i32 %1523, ptr %PC, align 4
  %1524 = add i32 %1523, 1
  store i32 %1524, ptr %NEXT_PC, align 4
  %1525 = load i32, ptr %EAX, align 4
  %1526 = load ptr, ptr %MEMORY, align 4
  %1527 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1528 = load i32, ptr %1527, align 8
  %1529 = add i32 %1528, -4
  %1530 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1531 = load i32, ptr %1530, align 8
  %1532 = add i32 %1529, %1531
  %1533 = call noundef ptr @__remill_write_memory_32(ptr noundef %1526, i32 noundef %1532, i32 noundef %1525) #3
  store i32 %1529, ptr %1527, align 8
  store ptr %1533, ptr %MEMORY, align 4
  br label %1534

1534:                                             ; preds = %1522
  %1535 = load i32, ptr %NEXT_PC, align 4
  store i32 %1535, ptr %PC, align 4
  %1536 = add i32 %1535, 4
  store i32 %1536, ptr %NEXT_PC, align 4
  %1537 = load i32, ptr %ESP, align 4
  %1538 = add i32 %1537, 40
  %1539 = load ptr, ptr %MEMORY, align 4
  store i32 %1538, ptr %EAX, align 4
  store ptr %1539, ptr %MEMORY, align 4
  br label %1540

1540:                                             ; preds = %1534
  %1541 = load i32, ptr %NEXT_PC, align 4
  store i32 %1541, ptr %PC, align 4
  %1542 = add i32 %1541, 1
  store i32 %1542, ptr %NEXT_PC, align 4
  %1543 = load i32, ptr %EAX, align 4
  %1544 = load ptr, ptr %MEMORY, align 4
  %1545 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1546 = load i32, ptr %1545, align 8
  %1547 = add i32 %1546, -4
  %1548 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1549 = load i32, ptr %1548, align 8
  %1550 = add i32 %1547, %1549
  %1551 = call noundef ptr @__remill_write_memory_32(ptr noundef %1544, i32 noundef %1550, i32 noundef %1543) #3
  store i32 %1547, ptr %1545, align 8
  store ptr %1551, ptr %MEMORY, align 4
  br label %1552

1552:                                             ; preds = %1540
  %1553 = load i32, ptr %NEXT_PC, align 4
  store i32 %1553, ptr %PC, align 4
  %1554 = add i32 %1553, 6
  store i32 %1554, ptr %NEXT_PC, align 4
  %1555 = load i32, ptr %EDI, align 4
  %1556 = add i32 %1555, 113624
  %1557 = load ptr, ptr %MEMORY, align 4
  store i32 %1556, ptr %ECX, align 4
  store ptr %1557, ptr %MEMORY, align 4
  br label %1558

1558:                                             ; preds = %1552
  %1559 = load i32, ptr %NEXT_PC, align 4
  store i32 %1559, ptr %PC, align 4
  %1560 = add i32 %1559, 5
  store i32 %1560, ptr %NEXT_PC, align 4
  %1561 = load i32, ptr %NEXT_PC, align 4
  %1562 = sub i32 %1561, 2839268
  %1563 = load i32, ptr %NEXT_PC, align 4
  %1564 = load ptr, ptr %MEMORY, align 4
  %1565 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1566 = load i32, ptr %1565, align 8
  %1567 = add i32 %1566, -4
  %1568 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1569 = load i32, ptr %1568, align 8
  %1570 = add i32 %1567, %1569
  %1571 = call noundef ptr @__remill_write_memory_32(ptr noundef %1564, i32 noundef %1570, i32 noundef %1563) #3
  store i32 %1567, ptr %1565, align 8
  %1572 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1562, ptr %1572, align 8
  store i32 %1562, ptr %NEXT_PC, align 4
  store i32 %1563, ptr %RETURN_PC, align 4
  store ptr %1571, ptr %MEMORY, align 4
  %1573 = load ptr, ptr %MEMORY, align 4
  %1574 = load i32, ptr %PC, align 4
  %1575 = call ptr @sub_42ab70(ptr %state, i32 %1574, ptr %1573)
  %1576 = load i32, ptr %RETURN_PC, align 4
  store i32 %1576, ptr %NEXT_PC, align 4
  br label %1577

1577:                                             ; preds = %1558
  %1578 = load i32, ptr %NEXT_PC, align 4
  store i32 %1578, ptr %PC, align 4
  %1579 = add i32 %1578, 4
  store i32 %1579, ptr %NEXT_PC, align 4
  %1580 = load i32, ptr %ESP, align 4
  %1581 = load i32, ptr %SSBASE, align 4
  %1582 = add i32 %1580, 44
  %1583 = add i32 %1582, %1581
  %1584 = load ptr, ptr %MEMORY, align 4
  %1585 = call noundef i32 @__remill_read_memory_32(ptr noundef %1584, i32 noundef %1583) #3
  store i32 %1585, ptr %EAX, align 4
  store ptr %1584, ptr %MEMORY, align 4
  br label %1586

1586:                                             ; preds = %1577
  %1587 = load i32, ptr %NEXT_PC, align 4
  store i32 %1587, ptr %PC, align 4
  %1588 = add i32 %1587, 4
  store i32 %1588, ptr %NEXT_PC, align 4
  %1589 = load i32, ptr %EAX, align 4
  %1590 = load i32, ptr %DSBASE, align 4
  %1591 = add i32 %1589, 13
  %1592 = add i32 %1591, %1590
  %1593 = load ptr, ptr %MEMORY, align 4
  %1594 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1593, i32 noundef %1592) #3
  %1595 = zext i8 %1594 to i32
  %1596 = zext i8 %1594 to i32
  %1597 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1595, i32 noundef 0, i32 noundef %1596) #3
  %1598 = zext i1 %1597 to i8
  %1599 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1598, ptr %1599, align 1
  %1600 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1594)
  %1601 = and i8 %1600, 1
  %1602 = xor i8 %1601, 1
  %1603 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1602, ptr %1603, align 1
  %1604 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1604, align 1
  %1605 = icmp eq i8 %1594, 0
  %1606 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1605, i32 noundef %1595, i32 noundef 0, i32 noundef %1596) #3
  %1607 = zext i1 %1606 to i8
  %1608 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1607, ptr %1608, align 1
  %1609 = icmp slt i8 %1594, 0
  %1610 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1609, i32 noundef %1595, i32 noundef 0, i32 noundef %1596) #3
  %1611 = zext i1 %1610 to i8
  %1612 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1611, ptr %1612, align 1
  %1613 = lshr i8 %1594, 7
  %1614 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1595, i32 noundef 0, i32 noundef %1596) #3
  %1615 = zext i1 %1614 to i8
  %1616 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1615, ptr %1616, align 1
  store ptr %1593, ptr %MEMORY, align 4
  br label %1617

1617:                                             ; preds = %1586
  %1618 = load i32, ptr %NEXT_PC, align 4
  store i32 %1618, ptr %PC, align 4
  %1619 = add i32 %1618, 2
  store i32 %1619, ptr %NEXT_PC, align 4
  %1620 = load i32, ptr %NEXT_PC, align 4
  %1621 = add i32 %1620, 72
  %1622 = load i32, ptr %NEXT_PC, align 4
  %1623 = load ptr, ptr %MEMORY, align 4
  %1624 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1625 = load i8, ptr %1624, align 1
  %1626 = icmp eq i8 %1625, 0
  %1627 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1626) #4
  %1628 = zext i1 %1627 to i8
  store i8 %1628, ptr %BRANCH_TAKEN, align 1
  %1629 = select i1 %1627, i32 %1621, i32 %1622
  store i32 %1629, ptr %NEXT_PC, align 4
  store ptr %1623, ptr %MEMORY, align 4
  %1630 = load i8, ptr %BRANCH_TAKEN, align 1
  %1631 = icmp eq i8 %1630, 1
  br i1 %1631, label %1632, label %1646

1632:                                             ; preds = %1969, %1748, %1687, %1617
  %1633 = load i32, ptr %NEXT_PC, align 4
  store i32 %1633, ptr %PC, align 4
  %1634 = add i32 %1633, 3
  store i32 %1634, ptr %NEXT_PC, align 4
  %1635 = load ptr, ptr %MEMORY, align 4
  %1636 = load float, ptr %XMM1, align 1
  %1637 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1638 = load float, ptr %1637, align 1
  %1639 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1640 = load float, ptr %1639, align 1
  %1641 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1642 = load float, ptr %1641, align 1
  store float %1636, ptr %XMM0, align 1
  %1643 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1638, ptr %1643, align 1
  %1644 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1640, ptr %1644, align 1
  %1645 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1642, ptr %1645, align 1
  store ptr %1635, ptr %MEMORY, align 4
  br label %1979

1646:                                             ; preds = %1617
  %1647 = load i32, ptr %NEXT_PC, align 4
  store i32 %1647, ptr %PC, align 4
  %1648 = add i32 %1647, 4
  store i32 %1648, ptr %NEXT_PC, align 4
  %1649 = load i32, ptr %EAX, align 4
  %1650 = load i32, ptr %DSBASE, align 4
  %1651 = add i32 %1649, 16
  %1652 = add i32 %1651, %1650
  %1653 = load ptr, ptr %MEMORY, align 4
  %1654 = call noundef i32 @__remill_read_memory_32(ptr noundef %1653, i32 noundef %1652) #3
  %1655 = sub i32 %1654, 76
  %1656 = icmp ult i32 %1654, 76
  %1657 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1656, i32 noundef %1654, i32 noundef 76, i32 noundef %1655) #3
  %1658 = zext i1 %1657 to i8
  %1659 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1658, ptr %1659, align 1
  %1660 = trunc i32 %1655 to i8
  %1661 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1660)
  %1662 = and i8 %1661, 1
  %1663 = xor i8 %1662, 1
  %1664 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1663, ptr %1664, align 1
  %1665 = xor i32 %1655, %1654
  %1666 = xor i32 %1665, 76
  %1667 = trunc i32 %1666 to i8
  %1668 = lshr i8 %1667, 4
  %1669 = and i8 %1668, 1
  %1670 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1669, ptr %1670, align 1
  %1671 = icmp eq i32 %1654, 76
  %1672 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1671, i32 noundef %1654, i32 noundef 76, i32 noundef %1655) #3
  %1673 = zext i1 %1672 to i8
  %1674 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1673, ptr %1674, align 1
  %1675 = icmp slt i32 %1655, 0
  %1676 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1675, i32 noundef %1654, i32 noundef 76, i32 noundef %1655) #3
  %1677 = zext i1 %1676 to i8
  %1678 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1677, ptr %1678, align 1
  %1679 = xor i32 %1654, 76
  %1680 = lshr i32 %1679, 31
  %1681 = lshr i32 %1665, 31
  %1682 = add nuw nsw i32 %1681, %1680
  %1683 = icmp eq i32 %1682, 2
  %1684 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1683, i32 noundef %1654, i32 noundef 76, i32 noundef %1655) #3
  %1685 = zext i1 %1684 to i8
  %1686 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1685, ptr %1686, align 1
  store ptr %1653, ptr %MEMORY, align 4
  br label %1687

1687:                                             ; preds = %1646
  %1688 = load i32, ptr %NEXT_PC, align 4
  store i32 %1688, ptr %PC, align 4
  %1689 = add i32 %1688, 2
  store i32 %1689, ptr %NEXT_PC, align 4
  %1690 = load i32, ptr %NEXT_PC, align 4
  %1691 = add i32 %1690, 66
  %1692 = load i32, ptr %NEXT_PC, align 4
  %1693 = load ptr, ptr %MEMORY, align 4
  %1694 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1695 = load i8, ptr %1694, align 1
  %1696 = icmp eq i8 %1695, 0
  %1697 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1698 = load i8, ptr %1697, align 1
  %1699 = icmp ne i8 %1698, 0
  %1700 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1701 = load i8, ptr %1700, align 1
  %1702 = icmp eq i8 %1701, 0
  %1703 = xor i1 %1699, %1702
  %1704 = and i1 %1696, %1703
  %1705 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %1704) #4
  %1706 = zext i1 %1705 to i8
  store i8 %1706, ptr %BRANCH_TAKEN, align 1
  %1707 = select i1 %1705, i32 %1691, i32 %1692
  store i32 %1707, ptr %NEXT_PC, align 4
  store ptr %1693, ptr %MEMORY, align 4
  %1708 = load i8, ptr %BRANCH_TAKEN, align 1
  %1709 = icmp eq i8 %1708, 1
  br i1 %1709, label %1632, label %1710

1710:                                             ; preds = %1687
  %1711 = load i32, ptr %NEXT_PC, align 4
  store i32 %1711, ptr %PC, align 4
  %1712 = add i32 %1711, 2
  store i32 %1712, ptr %NEXT_PC, align 4
  %1713 = load i32, ptr %EAX, align 4
  %1714 = load i32, ptr %ESI, align 4
  %1715 = load ptr, ptr %MEMORY, align 4
  %1716 = sub i32 %1713, %1714
  %1717 = icmp ult i32 %1713, %1714
  %1718 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1717, i32 noundef %1713, i32 noundef %1714, i32 noundef %1716) #3
  %1719 = zext i1 %1718 to i8
  %1720 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1719, ptr %1720, align 1
  %1721 = trunc i32 %1716 to i8
  %1722 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1721)
  %1723 = and i8 %1722, 1
  %1724 = xor i8 %1723, 1
  %1725 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1724, ptr %1725, align 1
  %1726 = xor i32 %1716, %1713
  %1727 = xor i32 %1726, %1714
  %1728 = trunc i32 %1727 to i8
  %1729 = lshr i8 %1728, 4
  %1730 = and i8 %1729, 1
  %1731 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1730, ptr %1731, align 1
  %1732 = icmp eq i32 %1713, %1714
  %1733 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1732, i32 noundef %1713, i32 noundef %1714, i32 noundef %1716) #3
  %1734 = zext i1 %1733 to i8
  %1735 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1734, ptr %1735, align 1
  %1736 = icmp slt i32 %1716, 0
  %1737 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1736, i32 noundef %1713, i32 noundef %1714, i32 noundef %1716) #3
  %1738 = zext i1 %1737 to i8
  %1739 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1738, ptr %1739, align 1
  %1740 = xor i32 %1714, %1713
  %1741 = lshr i32 %1740, 31
  %1742 = lshr i32 %1726, 31
  %1743 = add nuw nsw i32 %1742, %1741
  %1744 = icmp eq i32 %1743, 2
  %1745 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1744, i32 noundef %1713, i32 noundef %1714, i32 noundef %1716) #3
  %1746 = zext i1 %1745 to i8
  %1747 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1746, ptr %1747, align 1
  store ptr %1715, ptr %MEMORY, align 4
  br label %1748

1748:                                             ; preds = %1710
  %1749 = load i32, ptr %NEXT_PC, align 4
  store i32 %1749, ptr %PC, align 4
  %1750 = add i32 %1749, 2
  store i32 %1750, ptr %NEXT_PC, align 4
  %1751 = load i32, ptr %NEXT_PC, align 4
  %1752 = add i32 %1751, 62
  %1753 = load i32, ptr %NEXT_PC, align 4
  %1754 = load ptr, ptr %MEMORY, align 4
  %1755 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1756 = load i8, ptr %1755, align 1
  %1757 = icmp ne i8 %1756, 0
  %1758 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1757) #4
  %1759 = zext i1 %1758 to i8
  store i8 %1759, ptr %BRANCH_TAKEN, align 1
  %1760 = select i1 %1758, i32 %1752, i32 %1753
  store i32 %1760, ptr %NEXT_PC, align 4
  store ptr %1754, ptr %MEMORY, align 4
  %1761 = load i8, ptr %BRANCH_TAKEN, align 1
  %1762 = icmp eq i8 %1761, 1
  br i1 %1762, label %1632, label %1763

1763:                                             ; preds = %1748
  %1764 = load i32, ptr %NEXT_PC, align 4
  store i32 %1764, ptr %PC, align 4
  %1765 = add i32 %1764, 4
  store i32 %1765, ptr %NEXT_PC, align 4
  %1766 = load i32, ptr %ESP, align 4
  %1767 = add i32 %1766, 28
  %1768 = load ptr, ptr %MEMORY, align 4
  store i32 %1767, ptr %EDX, align 4
  store ptr %1768, ptr %MEMORY, align 4
  br label %1769

1769:                                             ; preds = %1763
  %1770 = load i32, ptr %NEXT_PC, align 4
  store i32 %1770, ptr %PC, align 4
  %1771 = add i32 %1770, 4
  store i32 %1771, ptr %NEXT_PC, align 4
  %1772 = load i32, ptr %ESP, align 4
  %1773 = add i32 %1772, 16
  %1774 = load ptr, ptr %MEMORY, align 4
  store i32 %1773, ptr %ECX, align 4
  store ptr %1774, ptr %MEMORY, align 4
  br label %1775

1775:                                             ; preds = %1769
  %1776 = load i32, ptr %NEXT_PC, align 4
  store i32 %1776, ptr %PC, align 4
  %1777 = add i32 %1776, 5
  store i32 %1777, ptr %NEXT_PC, align 4
  %1778 = load i32, ptr %NEXT_PC, align 4
  %1779 = sub i32 %1778, 368229
  %1780 = load i32, ptr %NEXT_PC, align 4
  %1781 = load ptr, ptr %MEMORY, align 4
  %1782 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1783 = load i32, ptr %1782, align 8
  %1784 = add i32 %1783, -4
  %1785 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1786 = load i32, ptr %1785, align 8
  %1787 = add i32 %1784, %1786
  %1788 = call noundef ptr @__remill_write_memory_32(ptr noundef %1781, i32 noundef %1787, i32 noundef %1780) #3
  store i32 %1784, ptr %1782, align 8
  %1789 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1779, ptr %1789, align 8
  store i32 %1779, ptr %NEXT_PC, align 4
  store i32 %1780, ptr %RETURN_PC, align 4
  store ptr %1788, ptr %MEMORY, align 4
  %1790 = load ptr, ptr %MEMORY, align 4
  %1791 = load i32, ptr %PC, align 4
  %1792 = call ptr @sub_686010(ptr %state, i32 %1791, ptr %1790)
  %1793 = load i32, ptr %RETURN_PC, align 4
  store i32 %1793, ptr %NEXT_PC, align 4
  br label %1794

1794:                                             ; preds = %1775
  %1795 = load i32, ptr %NEXT_PC, align 4
  store i32 %1795, ptr %PC, align 4
  %1796 = add i32 %1795, 4
  store i32 %1796, ptr %NEXT_PC, align 4
  %1797 = load ptr, ptr %MEMORY, align 4
  %1798 = load float, ptr %XMM1, align 1
  %1799 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1800 = load float, ptr %1799, align 1
  %1801 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1802 = load float, ptr %1801, align 1
  %1803 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1804 = load float, ptr %1803, align 1
  %1805 = load float, ptr %XMM1, align 1
  %1806 = fmul float %1798, %1805
  store float %1806, ptr %XMM1, align 1
  %1807 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1800, ptr %1807, align 1
  %1808 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1802, ptr %1808, align 1
  %1809 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1804, ptr %1809, align 1
  store ptr %1797, ptr %MEMORY, align 4
  br label %1810

1810:                                             ; preds = %1794
  %1811 = load i32, ptr %NEXT_PC, align 4
  store i32 %1811, ptr %PC, align 4
  %1812 = add i32 %1811, 2
  store i32 %1812, ptr %NEXT_PC, align 4
  %1813 = load i32, ptr %EAX, align 4
  %1814 = load ptr, ptr %MEMORY, align 4
  store i32 %1813, ptr %ESI, align 4
  store ptr %1814, ptr %MEMORY, align 4
  br label %1815

1815:                                             ; preds = %1810
  %1816 = load i32, ptr %NEXT_PC, align 4
  store i32 %1816, ptr %PC, align 4
  %1817 = add i32 %1816, 4
  store i32 %1817, ptr %NEXT_PC, align 4
  %1818 = load ptr, ptr %MEMORY, align 4
  %1819 = load float, ptr %XMM5, align 1
  %1820 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %1821 = load float, ptr %1820, align 1
  %1822 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %1823 = load float, ptr %1822, align 1
  %1824 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %1825 = load float, ptr %1824, align 1
  %1826 = load float, ptr %XMM5, align 1
  %1827 = fmul float %1819, %1826
  store float %1827, ptr %XMM5, align 1
  %1828 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float %1821, ptr %1828, align 1
  %1829 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float %1823, ptr %1829, align 1
  %1830 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float %1825, ptr %1830, align 1
  store ptr %1818, ptr %MEMORY, align 4
  br label %1831

1831:                                             ; preds = %1815
  %1832 = load i32, ptr %NEXT_PC, align 4
  store i32 %1832, ptr %PC, align 4
  %1833 = add i32 %1832, 4
  store i32 %1833, ptr %NEXT_PC, align 4
  %1834 = load ptr, ptr %MEMORY, align 4
  %1835 = load float, ptr %XMM1, align 1
  %1836 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1837 = load float, ptr %1836, align 1
  %1838 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1839 = load float, ptr %1838, align 1
  %1840 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1841 = load float, ptr %1840, align 1
  %1842 = load float, ptr %XMM5, align 1
  %1843 = fadd float %1835, %1842
  store float %1843, ptr %XMM1, align 1
  %1844 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1837, ptr %1844, align 1
  %1845 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1839, ptr %1845, align 1
  %1846 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1841, ptr %1846, align 1
  store ptr %1834, ptr %MEMORY, align 4
  br label %1847

1847:                                             ; preds = %1831
  %1848 = load i32, ptr %NEXT_PC, align 4
  store i32 %1848, ptr %PC, align 4
  %1849 = add i32 %1848, 3
  store i32 %1849, ptr %NEXT_PC, align 4
  %1850 = load ptr, ptr %MEMORY, align 4
  %1851 = load float, ptr %XMM1, align 1
  %1852 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1853 = load float, ptr %1852, align 1
  %1854 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1855 = load float, ptr %1854, align 1
  %1856 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1857 = load float, ptr %1856, align 1
  store float %1851, ptr %XMM0, align 1
  %1858 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1853, ptr %1858, align 1
  %1859 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1855, ptr %1859, align 1
  %1860 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1857, ptr %1860, align 1
  store ptr %1850, ptr %MEMORY, align 4
  br label %1861

1861:                                             ; preds = %1847
  %1862 = load i32, ptr %NEXT_PC, align 4
  store i32 %1862, ptr %PC, align 4
  %1863 = add i32 %1862, 5
  store i32 %1863, ptr %NEXT_PC, align 4
  %1864 = load i32, ptr %NEXT_PC, align 4
  %1865 = sub i32 %1864, 2777595
  %1866 = load i32, ptr %NEXT_PC, align 4
  %1867 = load ptr, ptr %MEMORY, align 4
  %1868 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1869 = load i32, ptr %1868, align 8
  %1870 = add i32 %1869, -4
  %1871 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1872 = load i32, ptr %1871, align 8
  %1873 = add i32 %1870, %1872
  %1874 = call noundef ptr @__remill_write_memory_32(ptr noundef %1867, i32 noundef %1873, i32 noundef %1866) #3
  store i32 %1870, ptr %1868, align 8
  %1875 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1865, ptr %1875, align 8
  store i32 %1865, ptr %NEXT_PC, align 4
  store i32 %1866, ptr %RETURN_PC, align 4
  store ptr %1874, ptr %MEMORY, align 4
  %1876 = load ptr, ptr %MEMORY, align 4
  %1877 = load i32, ptr %PC, align 4
  %1878 = call ptr @sub_439c90(ptr %state, i32 %1877, ptr %1876)
  %1879 = load i32, ptr %RETURN_PC, align 4
  store i32 %1879, ptr %NEXT_PC, align 4
  br label %1880

1880:                                             ; preds = %1861
  %1881 = load i32, ptr %NEXT_PC, align 4
  store i32 %1881, ptr %PC, align 4
  %1882 = add i32 %1881, 3
  store i32 %1882, ptr %NEXT_PC, align 4
  %1883 = load ptr, ptr %MEMORY, align 4
  %1884 = load float, ptr %XMM0, align 1
  %1885 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %1886 = load float, ptr %1885, align 1
  %1887 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %1888 = load float, ptr %1887, align 1
  %1889 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %1890 = load float, ptr %1889, align 1
  store float %1884, ptr %XMM1, align 1
  %1891 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1886, ptr %1891, align 1
  %1892 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1888, ptr %1892, align 1
  %1893 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1890, ptr %1893, align 1
  store ptr %1883, ptr %MEMORY, align 4
  br label %1894

1894:                                             ; preds = %1880
  %1895 = load i32, ptr %NEXT_PC, align 4
  store i32 %1895, ptr %PC, align 4
  %1896 = add i32 %1895, 3
  store i32 %1896, ptr %NEXT_PC, align 4
  %1897 = load ptr, ptr %MEMORY, align 4
  %1898 = load float, ptr %XMM1, align 1
  %1899 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1900 = load float, ptr %1899, align 1
  %1901 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1902 = load float, ptr %1901, align 1
  %1903 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1904 = load float, ptr %1903, align 1
  store float %1898, ptr %XMM5, align 1
  %1905 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float %1900, ptr %1905, align 1
  %1906 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float %1902, ptr %1906, align 1
  %1907 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float %1904, ptr %1907, align 1
  store ptr %1897, ptr %MEMORY, align 4
  br label %1908

1908:                                             ; preds = %1894
  %1909 = load i32, ptr %NEXT_PC, align 4
  store i32 %1909, ptr %PC, align 4
  %1910 = add i32 %1909, 5
  store i32 %1910, ptr %NEXT_PC, align 4
  %1911 = load i32, ptr %ESI, align 4
  %1912 = load i32, ptr %DSBASE, align 4
  %1913 = add i32 %1911, 4
  %1914 = add i32 %1913, %1912
  %1915 = load ptr, ptr %MEMORY, align 4
  %1916 = load float, ptr %XMM1, align 1
  %1917 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %1918 = load float, ptr %1917, align 1
  %1919 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %1920 = load float, ptr %1919, align 1
  %1921 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %1922 = load float, ptr %1921, align 1
  %1923 = call float @__remill_read_memory_f32(ptr noundef %1915, i32 noundef %1914) #3
  %1924 = add i32 %1914, 4
  %1925 = call float @__remill_read_memory_f32(ptr noundef %1915, i32 noundef %1924) #3
  %1926 = add i32 %1914, 8
  %1927 = call float @__remill_read_memory_f32(ptr noundef %1915, i32 noundef %1926) #3
  %1928 = add i32 %1914, 12
  %1929 = call float @__remill_read_memory_f32(ptr noundef %1915, i32 noundef %1928) #3
  %1930 = fmul float %1916, %1923
  store float %1930, ptr %XMM1, align 1
  %1931 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %1918, ptr %1931, align 1
  %1932 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %1920, ptr %1932, align 1
  %1933 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %1922, ptr %1933, align 1
  store ptr %1915, ptr %MEMORY, align 4
  br label %1934

1934:                                             ; preds = %1908
  %1935 = load i32, ptr %NEXT_PC, align 4
  store i32 %1935, ptr %PC, align 4
  %1936 = add i32 %1935, 4
  store i32 %1936, ptr %NEXT_PC, align 4
  %1937 = load i32, ptr %ESI, align 4
  %1938 = load i32, ptr %DSBASE, align 4
  %1939 = add i32 %1937, %1938
  %1940 = load ptr, ptr %MEMORY, align 4
  %1941 = load float, ptr %XMM5, align 1
  %1942 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %1943 = load float, ptr %1942, align 1
  %1944 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %1945 = load float, ptr %1944, align 1
  %1946 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %1947 = load float, ptr %1946, align 1
  %1948 = call float @__remill_read_memory_f32(ptr noundef %1940, i32 noundef %1939) #3
  %1949 = add i32 %1939, 4
  %1950 = call float @__remill_read_memory_f32(ptr noundef %1940, i32 noundef %1949) #3
  %1951 = add i32 %1939, 8
  %1952 = call float @__remill_read_memory_f32(ptr noundef %1940, i32 noundef %1951) #3
  %1953 = add i32 %1939, 12
  %1954 = call float @__remill_read_memory_f32(ptr noundef %1940, i32 noundef %1953) #3
  %1955 = fmul float %1941, %1948
  store float %1955, ptr %XMM5, align 1
  %1956 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  store float %1943, ptr %1956, align 1
  %1957 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  store float %1945, ptr %1957, align 1
  %1958 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  store float %1947, ptr %1958, align 1
  store ptr %1940, ptr %MEMORY, align 4
  br label %1959

1959:                                             ; preds = %1934
  %1960 = load i32, ptr %NEXT_PC, align 4
  store i32 %1960, ptr %PC, align 4
  %1961 = add i32 %1960, 6
  store i32 %1961, ptr %NEXT_PC, align 4
  %1962 = load i32, ptr %ESP, align 4
  %1963 = load i32, ptr %SSBASE, align 4
  %1964 = add i32 %1962, 12
  %1965 = add i32 %1964, %1963
  %1966 = load ptr, ptr %MEMORY, align 4
  %1967 = load float, ptr %XMM1, align 1
  %1968 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1966, i32 noundef %1965, float noundef %1967) #3
  store ptr %1968, ptr %MEMORY, align 4
  br label %1969

1969:                                             ; preds = %1959
  %1970 = load i32, ptr %NEXT_PC, align 4
  store i32 %1970, ptr %PC, align 4
  %1971 = add i32 %1970, 6
  store i32 %1971, ptr %NEXT_PC, align 4
  %1972 = load i32, ptr %ESP, align 4
  %1973 = load i32, ptr %SSBASE, align 4
  %1974 = add i32 %1972, 8
  %1975 = add i32 %1974, %1973
  %1976 = load ptr, ptr %MEMORY, align 4
  %1977 = load float, ptr %XMM5, align 1
  %1978 = call noundef ptr @__remill_write_memory_f32(ptr noundef %1976, i32 noundef %1975, float noundef %1977) #3
  store ptr %1978, ptr %MEMORY, align 4
  br label %1632

1979:                                             ; preds = %1632
  %1980 = load i32, ptr %NEXT_PC, align 4
  store i32 %1980, ptr %PC, align 4
  %1981 = add i32 %1980, 4
  store i32 %1981, ptr %NEXT_PC, align 4
  %1982 = load ptr, ptr %MEMORY, align 4
  %1983 = load float, ptr %XMM0, align 1
  %1984 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %1985 = load float, ptr %1984, align 1
  %1986 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %1987 = load float, ptr %1986, align 1
  %1988 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %1989 = load float, ptr %1988, align 1
  %1990 = load float, ptr %XMM1, align 1
  %1991 = fmul float %1983, %1990
  store float %1991, ptr %XMM0, align 1
  %1992 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %1985, ptr %1992, align 1
  %1993 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %1987, ptr %1993, align 1
  %1994 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %1989, ptr %1994, align 1
  store ptr %1982, ptr %MEMORY, align 4
  br label %1995

1995:                                             ; preds = %1979
  %1996 = load i32, ptr %NEXT_PC, align 4
  store i32 %1996, ptr %PC, align 4
  %1997 = add i32 %1996, 3
  store i32 %1997, ptr %NEXT_PC, align 4
  %1998 = load ptr, ptr %MEMORY, align 4
  %1999 = load float, ptr %XMM5, align 1
  %2000 = getelementptr inbounds nuw i8, ptr %XMM5, i32 4
  %2001 = load float, ptr %2000, align 1
  %2002 = getelementptr inbounds nuw i8, ptr %XMM5, i32 8
  %2003 = load float, ptr %2002, align 1
  %2004 = getelementptr inbounds nuw i8, ptr %XMM5, i32 12
  %2005 = load float, ptr %2004, align 1
  store float %1999, ptr %XMM1, align 1
  %2006 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2001, ptr %2006, align 1
  %2007 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2003, ptr %2007, align 1
  %2008 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2005, ptr %2008, align 1
  store ptr %1998, ptr %MEMORY, align 4
  br label %2009

2009:                                             ; preds = %1995
  %2010 = load i32, ptr %NEXT_PC, align 4
  store i32 %2010, ptr %PC, align 4
  %2011 = add i32 %2010, 4
  store i32 %2011, ptr %NEXT_PC, align 4
  %2012 = load ptr, ptr %MEMORY, align 4
  %2013 = load float, ptr %XMM1, align 1
  %2014 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2015 = load float, ptr %2014, align 1
  %2016 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2017 = load float, ptr %2016, align 1
  %2018 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2019 = load float, ptr %2018, align 1
  %2020 = load float, ptr %XMM5, align 1
  %2021 = fmul float %2013, %2020
  store float %2021, ptr %XMM1, align 1
  %2022 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2015, ptr %2022, align 1
  %2023 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2017, ptr %2023, align 1
  %2024 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2019, ptr %2024, align 1
  store ptr %2012, ptr %MEMORY, align 4
  br label %2025

2025:                                             ; preds = %2009
  %2026 = load i32, ptr %NEXT_PC, align 4
  store i32 %2026, ptr %PC, align 4
  %2027 = add i32 %2026, 4
  store i32 %2027, ptr %NEXT_PC, align 4
  %2028 = load ptr, ptr %MEMORY, align 4
  %2029 = load float, ptr %XMM0, align 1
  %2030 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2031 = load float, ptr %2030, align 1
  %2032 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2033 = load float, ptr %2032, align 1
  %2034 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2035 = load float, ptr %2034, align 1
  %2036 = load float, ptr %XMM1, align 1
  %2037 = fadd float %2029, %2036
  store float %2037, ptr %XMM0, align 1
  %2038 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2031, ptr %2038, align 1
  %2039 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2033, ptr %2039, align 1
  %2040 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2035, ptr %2040, align 1
  store ptr %2028, ptr %MEMORY, align 4
  br label %2041

2041:                                             ; preds = %2025
  %2042 = load i32, ptr %NEXT_PC, align 4
  store i32 %2042, ptr %PC, align 4
  %2043 = add i32 %2042, 5
  store i32 %2043, ptr %NEXT_PC, align 4
  %2044 = load i32, ptr %NEXT_PC, align 4
  %2045 = sub i32 %2044, 2777645
  %2046 = load i32, ptr %NEXT_PC, align 4
  %2047 = load ptr, ptr %MEMORY, align 4
  %2048 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2049 = load i32, ptr %2048, align 8
  %2050 = add i32 %2049, -4
  %2051 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2052 = load i32, ptr %2051, align 8
  %2053 = add i32 %2050, %2052
  %2054 = call noundef ptr @__remill_write_memory_32(ptr noundef %2047, i32 noundef %2053, i32 noundef %2046) #3
  store i32 %2050, ptr %2048, align 8
  %2055 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2045, ptr %2055, align 8
  store i32 %2045, ptr %NEXT_PC, align 4
  store i32 %2046, ptr %RETURN_PC, align 4
  store ptr %2054, ptr %MEMORY, align 4
  %2056 = load ptr, ptr %MEMORY, align 4
  %2057 = load i32, ptr %PC, align 4
  %2058 = call ptr @sub_439c90(ptr %state, i32 %2057, ptr %2056)
  %2059 = load i32, ptr %RETURN_PC, align 4
  store i32 %2059, ptr %NEXT_PC, align 4
  br label %2060

2060:                                             ; preds = %2041
  %2061 = load i32, ptr %NEXT_PC, align 4
  store i32 %2061, ptr %PC, align 4
  %2062 = add i32 %2061, 3
  store i32 %2062, ptr %NEXT_PC, align 4
  %2063 = load ptr, ptr %MEMORY, align 4
  %2064 = load float, ptr %XMM0, align 1
  %2065 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2066 = load float, ptr %2065, align 1
  %2067 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2068 = load float, ptr %2067, align 1
  %2069 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2070 = load float, ptr %2069, align 1
  store float %2064, ptr %XMM1, align 1
  %2071 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2066, ptr %2071, align 1
  %2072 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2068, ptr %2072, align 1
  %2073 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2070, ptr %2073, align 1
  store ptr %2063, ptr %MEMORY, align 4
  br label %2074

2074:                                             ; preds = %2060
  %2075 = load i32, ptr %NEXT_PC, align 4
  store i32 %2075, ptr %PC, align 4
  %2076 = add i32 %2075, 6
  store i32 %2076, ptr %NEXT_PC, align 4
  %2077 = load i32, ptr %ESP, align 4
  %2078 = load i32, ptr %SSBASE, align 4
  %2079 = add i32 %2077, 24
  %2080 = add i32 %2079, %2078
  %2081 = load ptr, ptr %MEMORY, align 4
  %2082 = call float @__remill_read_memory_f32(ptr noundef %2081, i32 noundef %2080) #3
  store float %2082, ptr %XMM0, align 1
  %2083 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2083, align 1
  %2084 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2084, align 1
  %2085 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2085, align 1
  store ptr %2081, ptr %MEMORY, align 4
  br label %2086

2086:                                             ; preds = %2074
  %2087 = load i32, ptr %NEXT_PC, align 4
  store i32 %2087, ptr %PC, align 4
  %2088 = add i32 %2087, 7
  store i32 %2088, ptr %NEXT_PC, align 4
  %2089 = load i32, ptr %DSBASE, align 4
  %2090 = add i32 12382668, %2089
  %2091 = load ptr, ptr %MEMORY, align 4
  %2092 = load float, ptr %XMM0, align 1
  %2093 = call float @__remill_read_memory_f32(ptr noundef %2091, i32 noundef %2090) #3
  %2094 = fcmp uno float %2092, %2093
  br i1 %2094, label %2095, label %2107

2095:                                             ; preds = %2086
  %2096 = fadd float %2092, %2093
  %2097 = bitcast float %2096 to i32
  %2098 = and i32 %2097, 2143289344
  %2099 = icmp eq i32 %2098, 2139095040
  %2100 = and i32 %2097, 4194303
  %2101 = icmp ne i32 %2100, 0
  %2102 = and i1 %2099, %2101
  br i1 %2102, label %2103, label %2113

2103:                                             ; preds = %2095
  %2104 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2105 = load i32, ptr %2104, align 8
  %2106 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2105, ptr noundef %2091) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit

2107:                                             ; preds = %2086
  %2108 = fcmp ogt float %2092, %2093
  br i1 %2108, label %2113, label %2109

2109:                                             ; preds = %2107
  %2110 = fcmp olt float %2092, %2093
  br i1 %2110, label %2113, label %2111

2111:                                             ; preds = %2109
  %2112 = fcmp oeq float %2092, %2093
  br i1 %2112, label %2113, label %2120

2113:                                             ; preds = %2111, %2109, %2107, %2095
  %2114 = phi i8 [ 1, %2095 ], [ 0, %2107 ], [ 0, %2109 ], [ 1, %2111 ]
  %2115 = phi i8 [ 1, %2095 ], [ 0, %2107 ], [ 0, %2109 ], [ 0, %2111 ]
  %2116 = phi i8 [ 1, %2095 ], [ 0, %2107 ], [ 1, %2109 ], [ 0, %2111 ]
  %2117 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2114, ptr %2117, align 1
  %2118 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2115, ptr %2118, align 1
  %2119 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2116, ptr %2119, align 1
  br label %2120

2120:                                             ; preds = %2113, %2111
  %2121 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2121, align 1
  %2122 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2122, align 1
  %2123 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2123, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit: ; preds = %2120, %2103
  %2124 = phi ptr [ %2106, %2103 ], [ %2091, %2120 ]
  store ptr %2124, ptr %MEMORY, align 4
  br label %2125

2125:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit
  %2126 = load i32, ptr %NEXT_PC, align 4
  store i32 %2126, ptr %PC, align 4
  %2127 = add i32 %2126, 2
  store i32 %2127, ptr %NEXT_PC, align 4
  %2128 = load i32, ptr %NEXT_PC, align 4
  %2129 = add i32 %2128, 9
  %2130 = load i32, ptr %NEXT_PC, align 4
  %2131 = load ptr, ptr %MEMORY, align 4
  %2132 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2133 = load i8, ptr %2132, align 1
  %2134 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2135 = load i8, ptr %2134, align 1
  %2136 = or i8 %2135, %2133
  %2137 = icmp ne i8 %2136, 0
  %2138 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2137) #4
  %2139 = zext i1 %2138 to i8
  store i8 %2139, ptr %BRANCH_TAKEN, align 1
  %2140 = select i1 %2138, i32 %2129, i32 %2130
  store i32 %2140, ptr %NEXT_PC, align 4
  store ptr %2131, ptr %MEMORY, align 4
  %2141 = load i8, ptr %BRANCH_TAKEN, align 1
  %2142 = icmp eq i8 %2141, 1
  br i1 %2142, label %2143, label %2182

2143:                                             ; preds = %2219, %2125
  %2144 = load i32, ptr %NEXT_PC, align 4
  store i32 %2144, ptr %PC, align 4
  %2145 = add i32 %2144, 7
  store i32 %2145, ptr %NEXT_PC, align 4
  %2146 = load i32, ptr %DSBASE, align 4
  %2147 = add i32 12383812, %2146
  %2148 = load ptr, ptr %MEMORY, align 4
  %2149 = load float, ptr %XMM1, align 1
  %2150 = call float @__remill_read_memory_f32(ptr noundef %2148, i32 noundef %2147) #3
  %2151 = fcmp uno float %2149, %2150
  br i1 %2151, label %2152, label %2164

2152:                                             ; preds = %2143
  %2153 = fadd float %2149, %2150
  %2154 = bitcast float %2153 to i32
  %2155 = and i32 %2154, 2143289344
  %2156 = icmp eq i32 %2155, 2139095040
  %2157 = and i32 %2154, 4194303
  %2158 = icmp ne i32 %2157, 0
  %2159 = and i1 %2156, %2158
  br i1 %2159, label %2160, label %2170

2160:                                             ; preds = %2152
  %2161 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2162 = load i32, ptr %2161, align 8
  %2163 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2162, ptr noundef %2148) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit1

2164:                                             ; preds = %2143
  %2165 = fcmp ogt float %2149, %2150
  br i1 %2165, label %2170, label %2166

2166:                                             ; preds = %2164
  %2167 = fcmp olt float %2149, %2150
  br i1 %2167, label %2170, label %2168

2168:                                             ; preds = %2166
  %2169 = fcmp oeq float %2149, %2150
  br i1 %2169, label %2170, label %2177

2170:                                             ; preds = %2168, %2166, %2164, %2152
  %2171 = phi i8 [ 1, %2152 ], [ 0, %2164 ], [ 0, %2166 ], [ 1, %2168 ]
  %2172 = phi i8 [ 1, %2152 ], [ 0, %2164 ], [ 0, %2166 ], [ 0, %2168 ]
  %2173 = phi i8 [ 1, %2152 ], [ 0, %2164 ], [ 1, %2166 ], [ 0, %2168 ]
  %2174 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2171, ptr %2174, align 1
  %2175 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2172, ptr %2175, align 1
  %2176 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2173, ptr %2176, align 1
  br label %2177

2177:                                             ; preds = %2170, %2168
  %2178 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2178, align 1
  %2179 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2179, align 1
  %2180 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2180, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit1

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit1: ; preds = %2177, %2160
  %2181 = phi ptr [ %2163, %2160 ], [ %2148, %2177 ]
  store ptr %2181, ptr %MEMORY, align 4
  br label %2237

2182:                                             ; preds = %2125
  %2183 = load i32, ptr %NEXT_PC, align 4
  store i32 %2183, ptr %PC, align 4
  %2184 = add i32 %2183, 3
  store i32 %2184, ptr %NEXT_PC, align 4
  %2185 = load ptr, ptr %MEMORY, align 4
  %2186 = load float, ptr %XMM0, align 1
  %2187 = load float, ptr %XMM1, align 1
  %2188 = fcmp uno float %2186, %2187
  br i1 %2188, label %2189, label %2201

2189:                                             ; preds = %2182
  %2190 = fadd float %2186, %2187
  %2191 = bitcast float %2190 to i32
  %2192 = and i32 %2191, 2143289344
  %2193 = icmp eq i32 %2192, 2139095040
  %2194 = and i32 %2191, 4194303
  %2195 = icmp ne i32 %2194, 0
  %2196 = and i1 %2193, %2195
  br i1 %2196, label %2197, label %2207

2197:                                             ; preds = %2189
  %2198 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %2199 = load i32, ptr %2198, align 8
  %2200 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2199, ptr noundef %2185) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

2201:                                             ; preds = %2182
  %2202 = fcmp ogt float %2186, %2187
  br i1 %2202, label %2207, label %2203

2203:                                             ; preds = %2201
  %2204 = fcmp olt float %2186, %2187
  br i1 %2204, label %2207, label %2205

2205:                                             ; preds = %2203
  %2206 = fcmp oeq float %2186, %2187
  br i1 %2206, label %2207, label %2214

2207:                                             ; preds = %2205, %2203, %2201, %2189
  %2208 = phi i8 [ 1, %2189 ], [ 0, %2201 ], [ 0, %2203 ], [ 1, %2205 ]
  %2209 = phi i8 [ 1, %2189 ], [ 0, %2201 ], [ 0, %2203 ], [ 0, %2205 ]
  %2210 = phi i8 [ 1, %2189 ], [ 0, %2201 ], [ 1, %2203 ], [ 0, %2205 ]
  %2211 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2208, ptr %2211, align 1
  %2212 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2209, ptr %2212, align 1
  %2213 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2210, ptr %2213, align 1
  br label %2214

2214:                                             ; preds = %2207, %2205
  %2215 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2215, align 1
  %2216 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2216, align 1
  %2217 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2217, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit: ; preds = %2214, %2197
  %2218 = phi ptr [ %2200, %2197 ], [ %2185, %2214 ]
  store ptr %2218, ptr %MEMORY, align 4
  br label %2219

2219:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit
  %2220 = load i32, ptr %NEXT_PC, align 4
  store i32 %2220, ptr %PC, align 4
  %2221 = add i32 %2220, 6
  store i32 %2221, ptr %NEXT_PC, align 4
  %2222 = load i32, ptr %NEXT_PC, align 4
  %2223 = add i32 %2222, 134
  %2224 = load i32, ptr %NEXT_PC, align 4
  %2225 = load ptr, ptr %MEMORY, align 4
  %2226 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2227 = load i8, ptr %2226, align 1
  %2228 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2229 = load i8, ptr %2228, align 1
  %2230 = or i8 %2229, %2227
  %2231 = icmp eq i8 %2230, 0
  %2232 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %2231) #4
  %2233 = zext i1 %2232 to i8
  store i8 %2233, ptr %BRANCH_TAKEN, align 1
  %2234 = select i1 %2232, i32 %2223, i32 %2224
  store i32 %2234, ptr %NEXT_PC, align 4
  store ptr %2225, ptr %MEMORY, align 4
  %2235 = load i8, ptr %BRANCH_TAKEN, align 1
  %2236 = icmp eq i8 %2235, 1
  br i1 %2236, label %177, label %2143

2237:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tE3MVnI7vec32_tEEEP6MemoryS8_R5StateT_T0_.exit1
  %2238 = load i32, ptr %NEXT_PC, align 4
  store i32 %2238, ptr %PC, align 4
  %2239 = add i32 %2238, 2
  store i32 %2239, ptr %NEXT_PC, align 4
  %2240 = load i32, ptr %NEXT_PC, align 4
  %2241 = add i32 %2240, 32
  %2242 = load i32, ptr %NEXT_PC, align 4
  %2243 = load ptr, ptr %MEMORY, align 4
  %2244 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2245 = load i8, ptr %2244, align 1
  %2246 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2247 = load i8, ptr %2246, align 1
  %2248 = or i8 %2247, %2245
  %2249 = icmp ne i8 %2248, 0
  %2250 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2249) #4
  %2251 = zext i1 %2250 to i8
  store i8 %2251, ptr %BRANCH_TAKEN, align 1
  %2252 = select i1 %2250, i32 %2241, i32 %2242
  store i32 %2252, ptr %NEXT_PC, align 4
  store ptr %2243, ptr %MEMORY, align 4
  %2253 = load i8, ptr %BRANCH_TAKEN, align 1
  %2254 = icmp eq i8 %2253, 1
  br i1 %2254, label %2255, label %2296

2255:                                             ; preds = %2362, %2237
  %2256 = load i32, ptr %NEXT_PC, align 4
  store i32 %2256, ptr %PC, align 4
  %2257 = add i32 %2256, 7
  store i32 %2257, ptr %NEXT_PC, align 4
  %2258 = load i32, ptr %EDI, align 4
  %2259 = load i32, ptr %DSBASE, align 4
  %2260 = add i32 %2258, 99084
  %2261 = add i32 %2260, %2259
  %2262 = load ptr, ptr %MEMORY, align 4
  %2263 = call noundef i32 @__remill_read_memory_32(ptr noundef %2262, i32 noundef %2261) #3
  %2264 = sub i32 %2263, 1
  %2265 = icmp ult i32 %2263, 1
  %2266 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2265, i32 noundef %2263, i32 noundef 1, i32 noundef %2264) #3
  %2267 = zext i1 %2266 to i8
  %2268 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2267, ptr %2268, align 1
  %2269 = trunc i32 %2264 to i8
  %2270 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2269)
  %2271 = and i8 %2270, 1
  %2272 = xor i8 %2271, 1
  %2273 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2272, ptr %2273, align 1
  %2274 = xor i32 %2264, %2263
  %2275 = xor i32 %2274, 1
  %2276 = trunc i32 %2275 to i8
  %2277 = lshr i8 %2276, 4
  %2278 = and i8 %2277, 1
  %2279 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2278, ptr %2279, align 1
  %2280 = icmp eq i32 %2263, 1
  %2281 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2280, i32 noundef %2263, i32 noundef 1, i32 noundef %2264) #3
  %2282 = zext i1 %2281 to i8
  %2283 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2282, ptr %2283, align 1
  %2284 = icmp slt i32 %2264, 0
  %2285 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2284, i32 noundef %2263, i32 noundef 1, i32 noundef %2264) #3
  %2286 = zext i1 %2285 to i8
  %2287 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2286, ptr %2287, align 1
  %2288 = xor i32 %2263, 1
  %2289 = lshr i32 %2288, 31
  %2290 = lshr i32 %2274, 31
  %2291 = add nuw nsw i32 %2290, %2289
  %2292 = icmp eq i32 %2291, 2
  %2293 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2292, i32 noundef %2263, i32 noundef 1, i32 noundef %2264) #3
  %2294 = zext i1 %2293 to i8
  %2295 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2294, ptr %2295, align 1
  store ptr %2262, ptr %MEMORY, align 4
  br label %2372

2296:                                             ; preds = %2237
  %2297 = load i32, ptr %NEXT_PC, align 4
  store i32 %2297, ptr %PC, align 4
  %2298 = add i32 %2297, 6
  store i32 %2298, ptr %NEXT_PC, align 4
  %2299 = load i32, ptr %ESP, align 4
  %2300 = load i32, ptr %SSBASE, align 4
  %2301 = add i32 %2299, 8
  %2302 = add i32 %2301, %2300
  %2303 = load ptr, ptr %MEMORY, align 4
  %2304 = call float @__remill_read_memory_f32(ptr noundef %2303, i32 noundef %2302) #3
  store float %2304, ptr %XMM0, align 1
  %2305 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2305, align 1
  %2306 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2306, align 1
  %2307 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2307, align 1
  store ptr %2303, ptr %MEMORY, align 4
  br label %2308

2308:                                             ; preds = %2296
  %2309 = load i32, ptr %NEXT_PC, align 4
  store i32 %2309, ptr %PC, align 4
  %2310 = add i32 %2309, 4
  store i32 %2310, ptr %NEXT_PC, align 4
  %2311 = load ptr, ptr %MEMORY, align 4
  %2312 = load float, ptr %XMM0, align 1
  %2313 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2314 = load float, ptr %2313, align 1
  %2315 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2316 = load float, ptr %2315, align 1
  %2317 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2318 = load float, ptr %2317, align 1
  %2319 = load float, ptr %XMM1, align 1
  %2320 = fdiv float %2312, %2319
  store float %2320, ptr %XMM0, align 1
  %2321 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2314, ptr %2321, align 1
  %2322 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2316, ptr %2322, align 1
  %2323 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2318, ptr %2323, align 1
  store ptr %2311, ptr %MEMORY, align 4
  br label %2324

2324:                                             ; preds = %2308
  %2325 = load i32, ptr %NEXT_PC, align 4
  store i32 %2325, ptr %PC, align 4
  %2326 = add i32 %2325, 6
  store i32 %2326, ptr %NEXT_PC, align 4
  %2327 = load i32, ptr %ESP, align 4
  %2328 = load i32, ptr %SSBASE, align 4
  %2329 = add i32 %2327, 8
  %2330 = add i32 %2329, %2328
  %2331 = load ptr, ptr %MEMORY, align 4
  %2332 = load float, ptr %XMM0, align 1
  %2333 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2331, i32 noundef %2330, float noundef %2332) #3
  store ptr %2333, ptr %MEMORY, align 4
  br label %2334

2334:                                             ; preds = %2324
  %2335 = load i32, ptr %NEXT_PC, align 4
  store i32 %2335, ptr %PC, align 4
  %2336 = add i32 %2335, 6
  store i32 %2336, ptr %NEXT_PC, align 4
  %2337 = load i32, ptr %ESP, align 4
  %2338 = load i32, ptr %SSBASE, align 4
  %2339 = add i32 %2337, 12
  %2340 = add i32 %2339, %2338
  %2341 = load ptr, ptr %MEMORY, align 4
  %2342 = call float @__remill_read_memory_f32(ptr noundef %2341, i32 noundef %2340) #3
  store float %2342, ptr %XMM0, align 1
  %2343 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2343, align 1
  %2344 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2344, align 1
  %2345 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2345, align 1
  store ptr %2341, ptr %MEMORY, align 4
  br label %2346

2346:                                             ; preds = %2334
  %2347 = load i32, ptr %NEXT_PC, align 4
  store i32 %2347, ptr %PC, align 4
  %2348 = add i32 %2347, 4
  store i32 %2348, ptr %NEXT_PC, align 4
  %2349 = load ptr, ptr %MEMORY, align 4
  %2350 = load float, ptr %XMM0, align 1
  %2351 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2352 = load float, ptr %2351, align 1
  %2353 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2354 = load float, ptr %2353, align 1
  %2355 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2356 = load float, ptr %2355, align 1
  %2357 = load float, ptr %XMM1, align 1
  %2358 = fdiv float %2350, %2357
  store float %2358, ptr %XMM0, align 1
  %2359 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2352, ptr %2359, align 1
  %2360 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2354, ptr %2360, align 1
  %2361 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2356, ptr %2361, align 1
  store ptr %2349, ptr %MEMORY, align 4
  br label %2362

2362:                                             ; preds = %2346
  %2363 = load i32, ptr %NEXT_PC, align 4
  store i32 %2363, ptr %PC, align 4
  %2364 = add i32 %2363, 6
  store i32 %2364, ptr %NEXT_PC, align 4
  %2365 = load i32, ptr %ESP, align 4
  %2366 = load i32, ptr %SSBASE, align 4
  %2367 = add i32 %2365, 12
  %2368 = add i32 %2367, %2366
  %2369 = load ptr, ptr %MEMORY, align 4
  %2370 = load float, ptr %XMM0, align 1
  %2371 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2369, i32 noundef %2368, float noundef %2370) #3
  store ptr %2371, ptr %MEMORY, align 4
  br label %2255

2372:                                             ; preds = %2255
  %2373 = load i32, ptr %NEXT_PC, align 4
  store i32 %2373, ptr %PC, align 4
  %2374 = add i32 %2373, 2
  store i32 %2374, ptr %NEXT_PC, align 4
  %2375 = load i32, ptr %EDI, align 4
  %2376 = load i32, ptr %DSBASE, align 4
  %2377 = add i32 %2375, %2376
  %2378 = load ptr, ptr %MEMORY, align 4
  %2379 = call noundef i32 @__remill_read_memory_32(ptr noundef %2378, i32 noundef %2377) #3
  store i32 %2379, ptr %EAX, align 4
  store ptr %2378, ptr %MEMORY, align 4
  br label %2380

2380:                                             ; preds = %2372
  %2381 = load i32, ptr %NEXT_PC, align 4
  store i32 %2381, ptr %PC, align 4
  %2382 = add i32 %2381, 2
  store i32 %2382, ptr %NEXT_PC, align 4
  %2383 = load i32, ptr %NEXT_PC, align 4
  %2384 = add i32 %2383, 50
  %2385 = load i32, ptr %NEXT_PC, align 4
  %2386 = load ptr, ptr %MEMORY, align 4
  %2387 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2388 = load i8, ptr %2387, align 1
  %2389 = icmp eq i8 %2388, 0
  %2390 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2389) #4
  %2391 = zext i1 %2390 to i8
  store i8 %2391, ptr %BRANCH_TAKEN, align 1
  %2392 = select i1 %2390, i32 %2384, i32 %2385
  store i32 %2392, ptr %NEXT_PC, align 4
  store ptr %2386, ptr %MEMORY, align 4
  %2393 = load i8, ptr %BRANCH_TAKEN, align 1
  %2394 = icmp eq i8 %2393, 1
  br i1 %2394, label %2395, label %2407

2395:                                             ; preds = %2684, %2621, %2542, %2380
  %2396 = load i32, ptr %NEXT_PC, align 4
  store i32 %2396, ptr %PC, align 4
  %2397 = add i32 %2396, 6
  store i32 %2397, ptr %NEXT_PC, align 4
  %2398 = load i32, ptr %ESP, align 4
  %2399 = load i32, ptr %SSBASE, align 4
  %2400 = add i32 %2398, 8
  %2401 = add i32 %2400, %2399
  %2402 = load ptr, ptr %MEMORY, align 4
  %2403 = call float @__remill_read_memory_f32(ptr noundef %2402, i32 noundef %2401) #3
  store float %2403, ptr %XMM0, align 1
  %2404 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2404, align 1
  %2405 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2405, align 1
  %2406 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2406, align 1
  store ptr %2402, ptr %MEMORY, align 4
  br label %2730

2407:                                             ; preds = %2380
  %2408 = load i32, ptr %NEXT_PC, align 4
  store i32 %2408, ptr %PC, align 4
  %2409 = add i32 %2408, 3
  store i32 %2409, ptr %NEXT_PC, align 4
  %2410 = load i32, ptr %EDI, align 4
  %2411 = load i32, ptr %DSBASE, align 4
  %2412 = add i32 %2410, 4
  %2413 = add i32 %2412, %2411
  %2414 = load ptr, ptr %MEMORY, align 4
  %2415 = call noundef i32 @__remill_read_memory_32(ptr noundef %2414, i32 noundef %2413) #3
  store i32 %2415, ptr %ECX, align 4
  store ptr %2414, ptr %MEMORY, align 4
  br label %2416

2416:                                             ; preds = %2407
  %2417 = load i32, ptr %NEXT_PC, align 4
  store i32 %2417, ptr %PC, align 4
  %2418 = add i32 %2417, 3
  store i32 %2418, ptr %NEXT_PC, align 4
  %2419 = load i32, ptr %ECX, align 4
  %2420 = load ptr, ptr %MEMORY, align 4
  %2421 = sub i32 %2419, 4
  %2422 = icmp ult i32 %2419, 4
  %2423 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2422, i32 noundef %2419, i32 noundef 4, i32 noundef %2421) #3
  %2424 = zext i1 %2423 to i8
  %2425 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2424, ptr %2425, align 1
  %2426 = trunc i32 %2421 to i8
  %2427 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2426)
  %2428 = and i8 %2427, 1
  %2429 = xor i8 %2428, 1
  %2430 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2429, ptr %2430, align 1
  %2431 = xor i32 %2421, %2419
  %2432 = xor i32 %2431, 4
  %2433 = trunc i32 %2432 to i8
  %2434 = lshr i8 %2433, 4
  %2435 = and i8 %2434, 1
  %2436 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2435, ptr %2436, align 1
  %2437 = icmp eq i32 %2419, 4
  %2438 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2437, i32 noundef %2419, i32 noundef 4, i32 noundef %2421) #3
  %2439 = zext i1 %2438 to i8
  %2440 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2439, ptr %2440, align 1
  %2441 = icmp slt i32 %2421, 0
  %2442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2441, i32 noundef %2419, i32 noundef 4, i32 noundef %2421) #3
  %2443 = zext i1 %2442 to i8
  %2444 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2443, ptr %2444, align 1
  %2445 = xor i32 4, %2419
  %2446 = lshr i32 %2445, 31
  %2447 = lshr i32 %2431, 31
  %2448 = add nuw nsw i32 %2447, %2446
  %2449 = icmp eq i32 %2448, 2
  %2450 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2449, i32 noundef %2419, i32 noundef 4, i32 noundef %2421) #3
  %2451 = zext i1 %2450 to i8
  %2452 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2451, ptr %2452, align 1
  store ptr %2420, ptr %MEMORY, align 4
  br label %2453

2453:                                             ; preds = %2416
  %2454 = load i32, ptr %NEXT_PC, align 4
  store i32 %2454, ptr %PC, align 4
  %2455 = add i32 %2454, 2
  store i32 %2455, ptr %NEXT_PC, align 4
  %2456 = load i32, ptr %NEXT_PC, align 4
  %2457 = add i32 %2456, 5
  %2458 = load i32, ptr %NEXT_PC, align 4
  %2459 = load ptr, ptr %MEMORY, align 4
  %2460 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2461 = load i8, ptr %2460, align 1
  %2462 = icmp ne i8 %2461, 0
  %2463 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2462) #4
  %2464 = zext i1 %2463 to i8
  store i8 %2464, ptr %BRANCH_TAKEN, align 1
  %2465 = select i1 %2463, i32 %2457, i32 %2458
  store i32 %2465, ptr %NEXT_PC, align 4
  store ptr %2459, ptr %MEMORY, align 4
  %2466 = load i8, ptr %BRANCH_TAKEN, align 1
  %2467 = icmp eq i8 %2466, 1
  br i1 %2467, label %2468, label %2505

2468:                                             ; preds = %2542, %2453
  %2469 = load i32, ptr %NEXT_PC, align 4
  store i32 %2469, ptr %PC, align 4
  %2470 = add i32 %2469, 3
  store i32 %2470, ptr %NEXT_PC, align 4
  %2471 = load i32, ptr %EAX, align 4
  %2472 = load ptr, ptr %MEMORY, align 4
  %2473 = sub i32 %2471, 2
  %2474 = icmp ult i32 %2471, 2
  %2475 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2474, i32 noundef %2471, i32 noundef 2, i32 noundef %2473) #3
  %2476 = zext i1 %2475 to i8
  %2477 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2476, ptr %2477, align 1
  %2478 = trunc i32 %2473 to i8
  %2479 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2478)
  %2480 = and i8 %2479, 1
  %2481 = xor i8 %2480, 1
  %2482 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2481, ptr %2482, align 1
  %2483 = xor i32 %2473, %2471
  %2484 = xor i32 %2483, 2
  %2485 = trunc i32 %2484 to i8
  %2486 = lshr i8 %2485, 4
  %2487 = and i8 %2486, 1
  %2488 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2487, ptr %2488, align 1
  %2489 = icmp eq i32 %2471, 2
  %2490 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2489, i32 noundef %2471, i32 noundef 2, i32 noundef %2473) #3
  %2491 = zext i1 %2490 to i8
  %2492 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2491, ptr %2492, align 1
  %2493 = icmp slt i32 %2473, 0
  %2494 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2493, i32 noundef %2471, i32 noundef 2, i32 noundef %2473) #3
  %2495 = zext i1 %2494 to i8
  %2496 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2495, ptr %2496, align 1
  %2497 = xor i32 2, %2471
  %2498 = lshr i32 %2497, 31
  %2499 = lshr i32 %2483, 31
  %2500 = add nuw nsw i32 %2499, %2498
  %2501 = icmp eq i32 %2500, 2
  %2502 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2501, i32 noundef %2471, i32 noundef 2, i32 noundef %2473) #3
  %2503 = zext i1 %2502 to i8
  %2504 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2503, ptr %2504, align 1
  store ptr %2472, ptr %MEMORY, align 4
  br label %2557

2505:                                             ; preds = %2453
  %2506 = load i32, ptr %NEXT_PC, align 4
  store i32 %2506, ptr %PC, align 4
  %2507 = add i32 %2506, 3
  store i32 %2507, ptr %NEXT_PC, align 4
  %2508 = load i32, ptr %ECX, align 4
  %2509 = load ptr, ptr %MEMORY, align 4
  %2510 = sub i32 %2508, 5
  %2511 = icmp ult i32 %2508, 5
  %2512 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2511, i32 noundef %2508, i32 noundef 5, i32 noundef %2510) #3
  %2513 = zext i1 %2512 to i8
  %2514 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2513, ptr %2514, align 1
  %2515 = trunc i32 %2510 to i8
  %2516 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2515)
  %2517 = and i8 %2516, 1
  %2518 = xor i8 %2517, 1
  %2519 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2518, ptr %2519, align 1
  %2520 = xor i32 %2510, %2508
  %2521 = xor i32 %2520, 5
  %2522 = trunc i32 %2521 to i8
  %2523 = lshr i8 %2522, 4
  %2524 = and i8 %2523, 1
  %2525 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2524, ptr %2525, align 1
  %2526 = icmp eq i32 %2508, 5
  %2527 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2526, i32 noundef %2508, i32 noundef 5, i32 noundef %2510) #3
  %2528 = zext i1 %2527 to i8
  %2529 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2528, ptr %2529, align 1
  %2530 = icmp slt i32 %2510, 0
  %2531 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2530, i32 noundef %2508, i32 noundef 5, i32 noundef %2510) #3
  %2532 = zext i1 %2531 to i8
  %2533 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2532, ptr %2533, align 1
  %2534 = xor i32 5, %2508
  %2535 = lshr i32 %2534, 31
  %2536 = lshr i32 %2520, 31
  %2537 = add nuw nsw i32 %2536, %2535
  %2538 = icmp eq i32 %2537, 2
  %2539 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2538, i32 noundef %2508, i32 noundef 5, i32 noundef %2510) #3
  %2540 = zext i1 %2539 to i8
  %2541 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2540, ptr %2541, align 1
  store ptr %2509, ptr %MEMORY, align 4
  br label %2542

2542:                                             ; preds = %2505
  %2543 = load i32, ptr %NEXT_PC, align 4
  store i32 %2543, ptr %PC, align 4
  %2544 = add i32 %2543, 2
  store i32 %2544, ptr %NEXT_PC, align 4
  %2545 = load i32, ptr %NEXT_PC, align 4
  %2546 = add i32 %2545, 37
  %2547 = load i32, ptr %NEXT_PC, align 4
  %2548 = load ptr, ptr %MEMORY, align 4
  %2549 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2550 = load i8, ptr %2549, align 1
  %2551 = icmp eq i8 %2550, 0
  %2552 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2551) #4
  %2553 = zext i1 %2552 to i8
  store i8 %2553, ptr %BRANCH_TAKEN, align 1
  %2554 = select i1 %2552, i32 %2546, i32 %2547
  store i32 %2554, ptr %NEXT_PC, align 4
  store ptr %2548, ptr %MEMORY, align 4
  %2555 = load i8, ptr %BRANCH_TAKEN, align 1
  %2556 = icmp eq i8 %2555, 1
  br i1 %2556, label %2395, label %2468

2557:                                             ; preds = %2468
  %2558 = load i32, ptr %NEXT_PC, align 4
  store i32 %2558, ptr %PC, align 4
  %2559 = add i32 %2558, 2
  store i32 %2559, ptr %NEXT_PC, align 4
  %2560 = load i32, ptr %NEXT_PC, align 4
  %2561 = add i32 %2560, 16
  %2562 = load i32, ptr %NEXT_PC, align 4
  %2563 = load ptr, ptr %MEMORY, align 4
  %2564 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2565 = load i8, ptr %2564, align 1
  %2566 = icmp ne i8 %2565, 0
  %2567 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2566) #4
  %2568 = zext i1 %2567 to i8
  store i8 %2568, ptr %BRANCH_TAKEN, align 1
  %2569 = select i1 %2567, i32 %2561, i32 %2562
  store i32 %2569, ptr %NEXT_PC, align 4
  store ptr %2563, ptr %MEMORY, align 4
  %2570 = load i8, ptr %BRANCH_TAKEN, align 1
  %2571 = icmp eq i8 %2570, 1
  br i1 %2571, label %2572, label %2584

2572:                                             ; preds = %2684, %2557
  %2573 = load i32, ptr %NEXT_PC, align 4
  store i32 %2573, ptr %PC, align 4
  %2574 = add i32 %2573, 6
  store i32 %2574, ptr %NEXT_PC, align 4
  %2575 = load i32, ptr %ESP, align 4
  %2576 = load i32, ptr %SSBASE, align 4
  %2577 = add i32 %2575, 8
  %2578 = add i32 %2577, %2576
  %2579 = load ptr, ptr %MEMORY, align 4
  %2580 = call float @__remill_read_memory_f32(ptr noundef %2579, i32 noundef %2578) #3
  store float %2580, ptr %XMM0, align 1
  %2581 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2581, align 1
  %2582 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2582, align 1
  %2583 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2583, align 1
  store ptr %2579, ptr %MEMORY, align 4
  br label %2699

2584:                                             ; preds = %2557
  %2585 = load i32, ptr %NEXT_PC, align 4
  store i32 %2585, ptr %PC, align 4
  %2586 = add i32 %2585, 3
  store i32 %2586, ptr %NEXT_PC, align 4
  %2587 = load i32, ptr %EAX, align 4
  %2588 = load ptr, ptr %MEMORY, align 4
  %2589 = sub i32 %2587, 1
  %2590 = icmp ult i32 %2587, 1
  %2591 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2590, i32 noundef %2587, i32 noundef 1, i32 noundef %2589) #3
  %2592 = zext i1 %2591 to i8
  %2593 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2592, ptr %2593, align 1
  %2594 = trunc i32 %2589 to i8
  %2595 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2594)
  %2596 = and i8 %2595, 1
  %2597 = xor i8 %2596, 1
  %2598 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2597, ptr %2598, align 1
  %2599 = xor i32 %2589, %2587
  %2600 = xor i32 %2599, 1
  %2601 = trunc i32 %2600 to i8
  %2602 = lshr i8 %2601, 4
  %2603 = and i8 %2602, 1
  %2604 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2603, ptr %2604, align 1
  %2605 = icmp eq i32 %2587, 1
  %2606 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2605, i32 noundef %2587, i32 noundef 1, i32 noundef %2589) #3
  %2607 = zext i1 %2606 to i8
  %2608 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2607, ptr %2608, align 1
  %2609 = icmp slt i32 %2589, 0
  %2610 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2609, i32 noundef %2587, i32 noundef 1, i32 noundef %2589) #3
  %2611 = zext i1 %2610 to i8
  %2612 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2611, ptr %2612, align 1
  %2613 = xor i32 1, %2587
  %2614 = lshr i32 %2613, 31
  %2615 = lshr i32 %2599, 31
  %2616 = add nuw nsw i32 %2615, %2614
  %2617 = icmp eq i32 %2616, 2
  %2618 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2617, i32 noundef %2587, i32 noundef 1, i32 noundef %2589) #3
  %2619 = zext i1 %2618 to i8
  %2620 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2619, ptr %2620, align 1
  store ptr %2588, ptr %MEMORY, align 4
  br label %2621

2621:                                             ; preds = %2584
  %2622 = load i32, ptr %NEXT_PC, align 4
  store i32 %2622, ptr %PC, align 4
  %2623 = add i32 %2622, 2
  store i32 %2623, ptr %NEXT_PC, align 4
  %2624 = load i32, ptr %NEXT_PC, align 4
  %2625 = add i32 %2624, 27
  %2626 = load i32, ptr %NEXT_PC, align 4
  %2627 = load ptr, ptr %MEMORY, align 4
  %2628 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2629 = load i8, ptr %2628, align 1
  %2630 = icmp eq i8 %2629, 0
  %2631 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2630) #4
  %2632 = zext i1 %2631 to i8
  store i8 %2632, ptr %BRANCH_TAKEN, align 1
  %2633 = select i1 %2631, i32 %2625, i32 %2626
  store i32 %2633, ptr %NEXT_PC, align 4
  store ptr %2627, ptr %MEMORY, align 4
  %2634 = load i8, ptr %BRANCH_TAKEN, align 1
  %2635 = icmp eq i8 %2634, 1
  br i1 %2635, label %2395, label %2636

2636:                                             ; preds = %2621
  %2637 = load i32, ptr %NEXT_PC, align 4
  store i32 %2637, ptr %PC, align 4
  %2638 = add i32 %2637, 2
  store i32 %2638, ptr %NEXT_PC, align 4
  %2639 = load i32, ptr %EDI, align 4
  %2640 = load ptr, ptr %MEMORY, align 4
  store i32 %2639, ptr %ECX, align 4
  store ptr %2640, ptr %MEMORY, align 4
  br label %2641

2641:                                             ; preds = %2636
  %2642 = load i32, ptr %NEXT_PC, align 4
  store i32 %2642, ptr %PC, align 4
  %2643 = add i32 %2642, 5
  store i32 %2643, ptr %NEXT_PC, align 4
  %2644 = load i32, ptr %NEXT_PC, align 4
  %2645 = add i32 %2644, 459846
  %2646 = load i32, ptr %NEXT_PC, align 4
  %2647 = load ptr, ptr %MEMORY, align 4
  %2648 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2649 = load i32, ptr %2648, align 8
  %2650 = add i32 %2649, -4
  %2651 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2652 = load i32, ptr %2651, align 8
  %2653 = add i32 %2650, %2652
  %2654 = call noundef ptr @__remill_write_memory_32(ptr noundef %2647, i32 noundef %2653, i32 noundef %2646) #3
  store i32 %2650, ptr %2648, align 8
  %2655 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2645, ptr %2655, align 8
  store i32 %2645, ptr %NEXT_PC, align 4
  store i32 %2646, ptr %RETURN_PC, align 4
  store ptr %2654, ptr %MEMORY, align 4
  %2656 = load ptr, ptr %MEMORY, align 4
  %2657 = load i32, ptr %PC, align 4
  %2658 = call ptr @sub_750370(ptr %state, i32 %2657, ptr %2656)
  %2659 = load i32, ptr %RETURN_PC, align 4
  store i32 %2659, ptr %NEXT_PC, align 4
  br label %2660

2660:                                             ; preds = %2641
  %2661 = load i32, ptr %NEXT_PC, align 4
  store i32 %2661, ptr %PC, align 4
  %2662 = add i32 %2661, 2
  store i32 %2662, ptr %NEXT_PC, align 4
  %2663 = load i8, ptr %AL, align 1
  %2664 = zext i8 %2663 to i32
  %2665 = load ptr, ptr %MEMORY, align 4
  %2666 = and i32 2, %2664
  %2667 = trunc i32 %2666 to i8
  %2668 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2668, align 1
  %2669 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2667)
  %2670 = and i8 %2669, 1
  %2671 = xor i8 %2670, 1
  %2672 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2671, ptr %2672, align 1
  %2673 = icmp eq i8 %2667, 0
  %2674 = and i32 %2664, 255
  %2675 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2673, i32 noundef %2674, i32 noundef 2, i32 noundef %2666) #3
  %2676 = zext i1 %2675 to i8
  %2677 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2676, ptr %2677, align 1
  %2678 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %2674, i32 noundef 2, i32 noundef %2666) #3
  %2679 = zext i1 %2678 to i8
  %2680 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2679, ptr %2680, align 1
  %2681 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2681, align 1
  %2682 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2682, align 1
  %2683 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2683, ptr %2682, align 1
  store ptr %2665, ptr %MEMORY, align 4
  br label %2684

2684:                                             ; preds = %2660
  %2685 = load i32, ptr %NEXT_PC, align 4
  store i32 %2685, ptr %PC, align 4
  %2686 = add i32 %2685, 2
  store i32 %2686, ptr %NEXT_PC, align 4
  %2687 = load i32, ptr %NEXT_PC, align 4
  %2688 = add i32 %2687, 16
  %2689 = load i32, ptr %NEXT_PC, align 4
  %2690 = load ptr, ptr %MEMORY, align 4
  %2691 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2692 = load i8, ptr %2691, align 1
  %2693 = icmp ne i8 %2692, 0
  %2694 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2693) #4
  %2695 = zext i1 %2694 to i8
  store i8 %2695, ptr %BRANCH_TAKEN, align 1
  %2696 = select i1 %2694, i32 %2688, i32 %2689
  store i32 %2696, ptr %NEXT_PC, align 4
  store ptr %2690, ptr %MEMORY, align 4
  %2697 = load i8, ptr %BRANCH_TAKEN, align 1
  %2698 = icmp eq i8 %2697, 1
  br i1 %2698, label %2395, label %2572

2699:                                             ; preds = %2572
  %2700 = load i32, ptr %NEXT_PC, align 4
  store i32 %2700, ptr %PC, align 4
  %2701 = add i32 %2700, 8
  store i32 %2701, ptr %NEXT_PC, align 4
  %2702 = load i32, ptr %DSBASE, align 4
  %2703 = add i32 12386132, %2702
  %2704 = load ptr, ptr %MEMORY, align 4
  %2705 = load float, ptr %XMM0, align 1
  %2706 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2707 = load float, ptr %2706, align 1
  %2708 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2709 = load float, ptr %2708, align 1
  %2710 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2711 = load float, ptr %2710, align 1
  %2712 = call float @__remill_read_memory_f32(ptr noundef %2704, i32 noundef %2703) #3
  %2713 = add i32 %2703, 4
  %2714 = call float @__remill_read_memory_f32(ptr noundef %2704, i32 noundef %2713) #3
  %2715 = add i32 %2703, 8
  %2716 = call float @__remill_read_memory_f32(ptr noundef %2704, i32 noundef %2715) #3
  %2717 = add i32 %2703, 12
  %2718 = call float @__remill_read_memory_f32(ptr noundef %2704, i32 noundef %2717) #3
  %2719 = fmul float %2705, %2712
  store float %2719, ptr %XMM0, align 1
  %2720 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2707, ptr %2720, align 1
  %2721 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2709, ptr %2721, align 1
  %2722 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2711, ptr %2722, align 1
  store ptr %2704, ptr %MEMORY, align 4
  br label %2723

2723:                                             ; preds = %2699
  %2724 = load i32, ptr %NEXT_PC, align 4
  store i32 %2724, ptr %PC, align 4
  %2725 = add i32 %2724, 2
  store i32 %2725, ptr %NEXT_PC, align 4
  %2726 = load i32, ptr %NEXT_PC, align 4
  %2727 = add i32 %2726, 6
  %2728 = load ptr, ptr %MEMORY, align 4
  %2729 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2727, ptr %2729, align 8
  store i32 %2727, ptr %NEXT_PC, align 4
  store ptr %2728, ptr %MEMORY, align 4
  br label %2730

2730:                                             ; preds = %2723, %2395
  %2731 = load i32, ptr %NEXT_PC, align 4
  store i32 %2731, ptr %PC, align 4
  %2732 = add i32 %2731, 3
  store i32 %2732, ptr %NEXT_PC, align 4
  %2733 = load i32, ptr %EBP, align 4
  %2734 = load i32, ptr %SSBASE, align 4
  %2735 = add i32 %2733, 8
  %2736 = add i32 %2735, %2734
  %2737 = load ptr, ptr %MEMORY, align 4
  %2738 = call noundef i32 @__remill_read_memory_32(ptr noundef %2737, i32 noundef %2736) #3
  store i32 %2738, ptr %EAX, align 4
  store ptr %2737, ptr %MEMORY, align 4
  br label %2739

2739:                                             ; preds = %2730
  %2740 = load i32, ptr %NEXT_PC, align 4
  store i32 %2740, ptr %PC, align 4
  %2741 = add i32 %2740, 4
  store i32 %2741, ptr %NEXT_PC, align 4
  %2742 = load i32, ptr %EAX, align 4
  %2743 = load i32, ptr %DSBASE, align 4
  %2744 = add i32 %2742, %2743
  %2745 = load ptr, ptr %MEMORY, align 4
  %2746 = load float, ptr %XMM0, align 1
  %2747 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2745, i32 noundef %2744, float noundef %2746) #3
  store ptr %2747, ptr %MEMORY, align 4
  br label %2748

2748:                                             ; preds = %2739
  %2749 = load i32, ptr %NEXT_PC, align 4
  store i32 %2749, ptr %PC, align 4
  %2750 = add i32 %2749, 6
  store i32 %2750, ptr %NEXT_PC, align 4
  %2751 = load i32, ptr %ESP, align 4
  %2752 = load i32, ptr %SSBASE, align 4
  %2753 = add i32 %2751, 12
  %2754 = add i32 %2753, %2752
  %2755 = load ptr, ptr %MEMORY, align 4
  %2756 = call float @__remill_read_memory_f32(ptr noundef %2755, i32 noundef %2754) #3
  store float %2756, ptr %XMM0, align 1
  %2757 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2757, align 1
  %2758 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2758, align 1
  %2759 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2759, align 1
  store ptr %2755, ptr %MEMORY, align 4
  br label %2760

2760:                                             ; preds = %2748
  %2761 = load i32, ptr %NEXT_PC, align 4
  store i32 %2761, ptr %PC, align 4
  %2762 = add i32 %2761, 5
  store i32 %2762, ptr %NEXT_PC, align 4
  %2763 = load i32, ptr %EAX, align 4
  %2764 = load i32, ptr %DSBASE, align 4
  %2765 = add i32 %2763, 4
  %2766 = add i32 %2765, %2764
  %2767 = load ptr, ptr %MEMORY, align 4
  %2768 = load float, ptr %XMM0, align 1
  %2769 = call noundef ptr @__remill_write_memory_f32(ptr noundef %2767, i32 noundef %2766, float noundef %2768) #3
  store ptr %2769, ptr %MEMORY, align 4
  br label %2770

2770:                                             ; preds = %2760
  %2771 = load i32, ptr %NEXT_PC, align 4
  store i32 %2771, ptr %PC, align 4
  %2772 = add i32 %2771, 1
  store i32 %2772, ptr %NEXT_PC, align 4
  %2773 = load ptr, ptr %MEMORY, align 4
  %2774 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2775 = load i32, ptr %2774, align 8
  %2776 = add i32 %2775, 4
  store i32 %2776, ptr %2774, align 8
  %2777 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2778 = load i32, ptr %2777, align 8
  %2779 = add i32 %2778, %2775
  %2780 = call noundef i32 @__remill_read_memory_32(ptr noundef %2773, i32 noundef %2779) #3
  store i32 %2780, ptr %EDI, align 4
  store ptr %2773, ptr %MEMORY, align 4
  br label %2781

2781:                                             ; preds = %2770
  %2782 = load i32, ptr %NEXT_PC, align 4
  store i32 %2782, ptr %PC, align 4
  %2783 = add i32 %2782, 1
  store i32 %2783, ptr %NEXT_PC, align 4
  %2784 = load ptr, ptr %MEMORY, align 4
  %2785 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2786 = load i32, ptr %2785, align 8
  %2787 = add i32 %2786, 4
  store i32 %2787, ptr %2785, align 8
  %2788 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2789 = load i32, ptr %2788, align 8
  %2790 = add i32 %2789, %2786
  %2791 = call noundef i32 @__remill_read_memory_32(ptr noundef %2784, i32 noundef %2790) #3
  store i32 %2791, ptr %ESI, align 4
  store ptr %2784, ptr %MEMORY, align 4
  br label %2792

2792:                                             ; preds = %2781
  %2793 = load i32, ptr %NEXT_PC, align 4
  store i32 %2793, ptr %PC, align 4
  %2794 = add i32 %2793, 2
  store i32 %2794, ptr %NEXT_PC, align 4
  %2795 = load i32, ptr %EBP, align 4
  %2796 = load ptr, ptr %MEMORY, align 4
  store i32 %2795, ptr %ESP, align 4
  store ptr %2796, ptr %MEMORY, align 4
  br label %2797

2797:                                             ; preds = %2792
  %2798 = load i32, ptr %NEXT_PC, align 4
  store i32 %2798, ptr %PC, align 4
  %2799 = add i32 %2798, 1
  store i32 %2799, ptr %NEXT_PC, align 4
  %2800 = load ptr, ptr %MEMORY, align 4
  %2801 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2802 = load i32, ptr %2801, align 8
  %2803 = add i32 %2802, 4
  store i32 %2803, ptr %2801, align 8
  %2804 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2805 = load i32, ptr %2804, align 8
  %2806 = add i32 %2805, %2802
  %2807 = call noundef i32 @__remill_read_memory_32(ptr noundef %2800, i32 noundef %2806) #3
  store i32 %2807, ptr %EBP, align 4
  store ptr %2800, ptr %MEMORY, align 4
  br label %2808

2808:                                             ; preds = %2797
  %2809 = load i32, ptr %NEXT_PC, align 4
  store i32 %2809, ptr %PC, align 4
  %2810 = add i32 %2809, 3
  store i32 %2810, ptr %NEXT_PC, align 4
  %2811 = load ptr, ptr %MEMORY, align 4
  %2812 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2813 = load i32, ptr %2812, align 8
  %2814 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2815 = load i32, ptr %2814, align 8
  %2816 = add i32 %2815, %2813
  %2817 = call noundef i32 @__remill_read_memory_32(ptr noundef %2811, i32 noundef %2816) #3
  %2818 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2817, ptr %2818, align 8
  store i32 %2817, ptr %NEXT_PC, align 4
  %2819 = load i32, ptr %2812, align 8
  %2820 = add i32 8, %2819
  store i32 %2820, ptr %2812, align 8
  store ptr %2811, ptr %MEMORY, align 4
  %2821 = load i32, ptr %NEXT_PC, align 4
  store i32 %2821, ptr %PC, align 4
  %2822 = load ptr, ptr %MEMORY, align 4
  %2823 = load i32, ptr %PC, align 4
  %2824 = tail call ptr @__remill_function_return(ptr %state, i32 %2823, ptr %2822)
  ret ptr %2824

2825:                                             ; preds = %177
  %2826 = load i32, ptr %NEXT_PC, align 4
  store i32 %2826, ptr %PC, align 4
  %2827 = add i32 %2826, 6
  store i32 %2827, ptr %NEXT_PC, align 4
  %2828 = load i32, ptr %DSBASE, align 4
  %2829 = add i32 13244152, %2828
  %2830 = load ptr, ptr %MEMORY, align 4
  %2831 = call noundef i32 @__remill_read_memory_32(ptr noundef %2830, i32 noundef %2829) #3
  store i32 %2831, ptr %ECX, align 4
  store ptr %2830, ptr %MEMORY, align 4
  br label %2832

2832:                                             ; preds = %2825
  %2833 = load i32, ptr %NEXT_PC, align 4
  store i32 %2833, ptr %PC, align 4
  %2834 = add i32 %2833, 6
  store i32 %2834, ptr %NEXT_PC, align 4
  %2835 = load i32, ptr %DSBASE, align 4
  %2836 = add i32 13244156, %2835
  %2837 = load ptr, ptr %MEMORY, align 4
  %2838 = call noundef i32 @__remill_read_memory_32(ptr noundef %2837, i32 noundef %2836) #3
  store i32 %2838, ptr %EDX, align 4
  store ptr %2837, ptr %MEMORY, align 4
  br label %2839

2839:                                             ; preds = %2832
  %2840 = load i32, ptr %NEXT_PC, align 4
  store i32 %2840, ptr %PC, align 4
  %2841 = add i32 %2840, 1
  store i32 %2841, ptr %NEXT_PC, align 4
  %2842 = load ptr, ptr %MEMORY, align 4
  %2843 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2844 = load i32, ptr %2843, align 8
  %2845 = add i32 %2844, 4
  store i32 %2845, ptr %2843, align 8
  %2846 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2847 = load i32, ptr %2846, align 8
  %2848 = add i32 %2847, %2844
  %2849 = call noundef i32 @__remill_read_memory_32(ptr noundef %2842, i32 noundef %2848) #3
  store i32 %2849, ptr %EDI, align 4
  store ptr %2842, ptr %MEMORY, align 4
  br label %2850

2850:                                             ; preds = %2839
  %2851 = load i32, ptr %NEXT_PC, align 4
  store i32 %2851, ptr %PC, align 4
  %2852 = add i32 %2851, 2
  store i32 %2852, ptr %NEXT_PC, align 4
  %2853 = load i32, ptr %EAX, align 4
  %2854 = load i32, ptr %DSBASE, align 4
  %2855 = add i32 %2853, %2854
  %2856 = load i32, ptr %ECX, align 4
  %2857 = load ptr, ptr %MEMORY, align 4
  %2858 = call noundef ptr @__remill_write_memory_32(ptr noundef %2857, i32 noundef %2855, i32 noundef %2856) #3
  store ptr %2858, ptr %MEMORY, align 4
  br label %2859

2859:                                             ; preds = %2850
  %2860 = load i32, ptr %NEXT_PC, align 4
  store i32 %2860, ptr %PC, align 4
  %2861 = add i32 %2860, 3
  store i32 %2861, ptr %NEXT_PC, align 4
  %2862 = load i32, ptr %EAX, align 4
  %2863 = load i32, ptr %DSBASE, align 4
  %2864 = add i32 %2862, 4
  %2865 = add i32 %2864, %2863
  %2866 = load i32, ptr %EDX, align 4
  %2867 = load ptr, ptr %MEMORY, align 4
  %2868 = call noundef ptr @__remill_write_memory_32(ptr noundef %2867, i32 noundef %2865, i32 noundef %2866) #3
  store ptr %2868, ptr %MEMORY, align 4
  br label %2869

2869:                                             ; preds = %2859
  %2870 = load i32, ptr %NEXT_PC, align 4
  store i32 %2870, ptr %PC, align 4
  %2871 = add i32 %2870, 1
  store i32 %2871, ptr %NEXT_PC, align 4
  %2872 = load ptr, ptr %MEMORY, align 4
  %2873 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2874 = load i32, ptr %2873, align 8
  %2875 = add i32 %2874, 4
  store i32 %2875, ptr %2873, align 8
  %2876 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2877 = load i32, ptr %2876, align 8
  %2878 = add i32 %2877, %2874
  %2879 = call noundef i32 @__remill_read_memory_32(ptr noundef %2872, i32 noundef %2878) #3
  store i32 %2879, ptr %ESI, align 4
  store ptr %2872, ptr %MEMORY, align 4
  br label %2880

2880:                                             ; preds = %2869
  %2881 = load i32, ptr %NEXT_PC, align 4
  store i32 %2881, ptr %PC, align 4
  %2882 = add i32 %2881, 2
  store i32 %2882, ptr %NEXT_PC, align 4
  %2883 = load i32, ptr %EBP, align 4
  %2884 = load ptr, ptr %MEMORY, align 4
  store i32 %2883, ptr %ESP, align 4
  store ptr %2884, ptr %MEMORY, align 4
  br label %2885

2885:                                             ; preds = %2880
  %2886 = load i32, ptr %NEXT_PC, align 4
  store i32 %2886, ptr %PC, align 4
  %2887 = add i32 %2886, 1
  store i32 %2887, ptr %NEXT_PC, align 4
  %2888 = load ptr, ptr %MEMORY, align 4
  %2889 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2890 = load i32, ptr %2889, align 8
  %2891 = add i32 %2890, 4
  store i32 %2891, ptr %2889, align 8
  %2892 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2893 = load i32, ptr %2892, align 8
  %2894 = add i32 %2893, %2890
  %2895 = call noundef i32 @__remill_read_memory_32(ptr noundef %2888, i32 noundef %2894) #3
  store i32 %2895, ptr %EBP, align 4
  store ptr %2888, ptr %MEMORY, align 4
  br label %2896

2896:                                             ; preds = %2885
  %2897 = load i32, ptr %NEXT_PC, align 4
  store i32 %2897, ptr %PC, align 4
  %2898 = add i32 %2897, 3
  store i32 %2898, ptr %NEXT_PC, align 4
  %2899 = load ptr, ptr %MEMORY, align 4
  %2900 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2901 = load i32, ptr %2900, align 8
  %2902 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2903 = load i32, ptr %2902, align 8
  %2904 = add i32 %2903, %2901
  %2905 = call noundef i32 @__remill_read_memory_32(ptr noundef %2899, i32 noundef %2904) #3
  %2906 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2905, ptr %2906, align 8
  store i32 %2905, ptr %NEXT_PC, align 4
  %2907 = load i32, ptr %2900, align 8
  %2908 = add i32 8, %2907
  store i32 %2908, ptr %2900, align 8
  store ptr %2899, ptr %MEMORY, align 4
  %2909 = load i32, ptr %NEXT_PC, align 4
  store i32 %2909, ptr %PC, align 4
  %2910 = load ptr, ptr %MEMORY, align 4
  %2911 = load i32, ptr %PC, align 4
  %2912 = tail call ptr @__remill_function_return(ptr %state, i32 %2911, ptr %2910)
  ret ptr %2912
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_zero(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_sign(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

declare ptr @sub_96c010(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

declare ptr @sub_42ab70(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_sgt(i1 noundef zeroext) #0

declare ptr @sub_686010(ptr noalias, i32, ptr noalias)

declare ptr @sub_439c90(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504), i32 noundef, ptr noundef) #0

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

declare ptr @sub_750370(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
