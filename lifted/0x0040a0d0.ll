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

define ptr @sub_40a0d0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM2 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 2, i32 0, i32 0, i32 0, i32 0
  %ST0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 7, i32 0, i32 0, i32 1, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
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
  %12 = call noundef ptr @__remill_write_memory_32(ptr noundef %5, i32 noundef %11, i32 noundef %4) #4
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
  %23 = sub i32 %21, 8
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 8
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %26 = zext i1 %25 to i8
  %27 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %26, ptr %27, align 1
  %28 = trunc i32 %23 to i8
  %29 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %28)
  %30 = and i8 %29, 1
  %31 = xor i8 %30, 1
  %32 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %31, ptr %32, align 1
  %33 = xor i32 %23, %21
  %34 = xor i32 %33, 8
  %35 = trunc i32 %34 to i8
  %36 = lshr i8 %35, 4
  %37 = and i8 %36, 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %37, ptr %38, align 1
  %39 = icmp eq i32 %21, 8
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 8, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 8, i32 noundef %23) #4
  %53 = zext i1 %52 to i8
  %54 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %53, ptr %54, align 1
  store ptr %22, ptr %MEMORY, align 4
  br label %55

55:                                               ; preds = %18
  %56 = load i32, ptr %NEXT_PC, align 4
  store i32 %56, ptr %PC, align 4
  %57 = add i32 %56, 1
  store i32 %57, ptr %NEXT_PC, align 4
  %58 = load i32, ptr %ESI, align 4
  %59 = load ptr, ptr %MEMORY, align 4
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %61 = load i32, ptr %60, align 8
  %62 = add i32 %61, -4
  %63 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %64 = load i32, ptr %63, align 8
  %65 = add i32 %62, %64
  %66 = call noundef ptr @__remill_write_memory_32(ptr noundef %59, i32 noundef %65, i32 noundef %58) #4
  store i32 %62, ptr %60, align 8
  store ptr %66, ptr %MEMORY, align 4
  br label %67

67:                                               ; preds = %55
  %68 = load i32, ptr %NEXT_PC, align 4
  store i32 %68, ptr %PC, align 4
  %69 = add i32 %68, 1
  store i32 %69, ptr %NEXT_PC, align 4
  %70 = load i32, ptr %EDI, align 4
  %71 = load ptr, ptr %MEMORY, align 4
  %72 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %73 = load i32, ptr %72, align 8
  %74 = add i32 %73, -4
  %75 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %76 = load i32, ptr %75, align 8
  %77 = add i32 %74, %76
  %78 = call noundef ptr @__remill_write_memory_32(ptr noundef %71, i32 noundef %77, i32 noundef %70) #4
  store i32 %74, ptr %72, align 8
  store ptr %78, ptr %MEMORY, align 4
  br label %79

79:                                               ; preds = %67
  %80 = load i32, ptr %NEXT_PC, align 4
  store i32 %80, ptr %PC, align 4
  %81 = add i32 %80, 2
  store i32 %81, ptr %NEXT_PC, align 4
  %82 = load i32, ptr %ECX, align 4
  %83 = load ptr, ptr %MEMORY, align 4
  store i32 %82, ptr %EDI, align 4
  store ptr %83, ptr %MEMORY, align 4
  br label %84

84:                                               ; preds = %79
  %85 = load i32, ptr %NEXT_PC, align 4
  store i32 %85, ptr %PC, align 4
  %86 = add i32 %85, 5
  store i32 %86, ptr %NEXT_PC, align 4
  %87 = load i32, ptr %EBP, align 4
  %88 = load i32, ptr %SSBASE, align 4
  %89 = sub i32 %87, 4
  %90 = add i32 %89, %88
  %91 = load ptr, ptr %MEMORY, align 4
  %92 = load float, ptr %XMM1, align 1
  %93 = call noundef ptr @__remill_write_memory_f32(ptr noundef %91, i32 noundef %90, float noundef %92) #4
  store ptr %93, ptr %MEMORY, align 4
  br label %94

94:                                               ; preds = %84
  %95 = load i32, ptr %NEXT_PC, align 4
  store i32 %95, ptr %PC, align 4
  %96 = add i32 %95, 3
  store i32 %96, ptr %NEXT_PC, align 4
  %97 = load i32, ptr %ESP, align 4
  %98 = load ptr, ptr %MEMORY, align 4
  %99 = sub i32 %97, 8
  store i32 %99, ptr %ESP, align 4
  %100 = icmp ult i32 %97, 8
  %101 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %100, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %102 = zext i1 %101 to i8
  %103 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %102, ptr %103, align 1
  %104 = trunc i32 %99 to i8
  %105 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %104)
  %106 = and i8 %105, 1
  %107 = xor i8 %106, 1
  %108 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %107, ptr %108, align 1
  %109 = xor i32 %99, %97
  %110 = xor i32 %109, 8
  %111 = trunc i32 %110 to i8
  %112 = lshr i8 %111, 4
  %113 = and i8 %112, 1
  %114 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %113, ptr %114, align 1
  %115 = icmp eq i32 %97, 8
  %116 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %115, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %117 = zext i1 %116 to i8
  %118 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %117, ptr %118, align 1
  %119 = icmp slt i32 %99, 0
  %120 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %119, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %121 = zext i1 %120 to i8
  %122 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %121, ptr %122, align 1
  %123 = xor i32 8, %97
  %124 = lshr i32 %123, 31
  %125 = lshr i32 %109, 31
  %126 = add nuw nsw i32 %125, %124
  %127 = icmp eq i32 %126, 2
  %128 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %127, i32 noundef %97, i32 noundef 8, i32 noundef %99) #4
  %129 = zext i1 %128 to i8
  %130 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %129, ptr %130, align 1
  store ptr %98, ptr %MEMORY, align 4
  br label %131

131:                                              ; preds = %94
  %132 = load i32, ptr %NEXT_PC, align 4
  store i32 %132, ptr %PC, align 4
  %133 = add i32 %132, 3
  store i32 %133, ptr %NEXT_PC, align 4
  %134 = load i32, ptr %EDI, align 4
  %135 = load i32, ptr %DSBASE, align 4
  %136 = add i32 %134, 4
  %137 = add i32 %136, %135
  %138 = load ptr, ptr %MEMORY, align 4
  %139 = call noundef i32 @__remill_read_memory_32(ptr noundef %138, i32 noundef %137) #4
  store i32 %139, ptr %EAX, align 4
  store ptr %138, ptr %MEMORY, align 4
  br label %140

140:                                              ; preds = %131
  %141 = load i32, ptr %NEXT_PC, align 4
  store i32 %141, ptr %PC, align 4
  %142 = add i32 %141, 8
  store i32 %142, ptr %NEXT_PC, align 4
  %143 = load i32, ptr %ESP, align 4
  %144 = load i32, ptr %SSBASE, align 4
  %145 = add i32 %143, 4
  %146 = add i32 %145, %144
  %147 = load ptr, ptr %MEMORY, align 4
  %148 = call noundef ptr @__remill_write_memory_32(ptr noundef %147, i32 noundef %146, i32 noundef 0) #4
  store ptr %148, ptr %MEMORY, align 4
  br label %149

149:                                              ; preds = %140
  %150 = load i32, ptr %NEXT_PC, align 4
  store i32 %150, ptr %PC, align 4
  %151 = add i32 %150, 5
  store i32 %151, ptr %NEXT_PC, align 4
  %152 = load i32, ptr %EAX, align 4
  %153 = load i32, ptr %DSBASE, align 4
  %154 = add i32 %152, 48
  %155 = add i32 %154, %153
  %156 = load ptr, ptr %MEMORY, align 4
  %157 = call i32 @__remill_read_memory_32(ptr noundef %156, i32 noundef %155) #4
  store i32 %157, ptr %XMM0, align 1
  %158 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store i32 0, ptr %158, align 1
  %159 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i32 0, ptr %159, align 1
  %160 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store i32 0, ptr %160, align 1
  store ptr %156, ptr %MEMORY, align 4
  br label %161

161:                                              ; preds = %149
  %162 = load i32, ptr %NEXT_PC, align 4
  store i32 %162, ptr %PC, align 4
  %163 = add i32 %162, 3
  store i32 %163, ptr %NEXT_PC, align 4
  %164 = load ptr, ptr %MEMORY, align 4
  %165 = load i32, ptr %XMM0, align 1
  %166 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %167 = load i32, ptr %166, align 1
  %168 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %169 = load i32, ptr %168, align 1
  %170 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %171 = load i32, ptr %170, align 1
  %172 = sitofp i32 %165 to float
  %173 = sitofp i32 %167 to float
  %174 = sitofp i32 %169 to float
  %175 = sitofp i32 %171 to float
  store float %172, ptr %XMM0, align 1
  %176 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %173, ptr %176, align 1
  %177 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %174, ptr %177, align 1
  %178 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %175, ptr %178, align 1
  store ptr %164, ptr %MEMORY, align 4
  br label %179

179:                                              ; preds = %161
  %180 = load i32, ptr %NEXT_PC, align 4
  store i32 %180, ptr %PC, align 4
  %181 = add i32 %180, 5
  store i32 %181, ptr %NEXT_PC, align 4
  %182 = load i32, ptr %ESP, align 4
  %183 = load i32, ptr %SSBASE, align 4
  %184 = add i32 %182, %183
  %185 = load ptr, ptr %MEMORY, align 4
  %186 = load float, ptr %XMM0, align 1
  %187 = call noundef ptr @__remill_write_memory_f32(ptr noundef %185, i32 noundef %184, float noundef %186) #4
  store ptr %187, ptr %MEMORY, align 4
  br label %188

188:                                              ; preds = %179
  %189 = load i32, ptr %NEXT_PC, align 4
  store i32 %189, ptr %PC, align 4
  %190 = add i32 %189, 6
  store i32 %190, ptr %NEXT_PC, align 4
  %191 = load i32, ptr %DSBASE, align 4
  %192 = add i32 11778232, %191
  %193 = load i32, ptr %NEXT_PC, align 4
  %194 = load ptr, ptr %MEMORY, align 4
  %195 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %196 = load i32, ptr %195, align 8
  %197 = add i32 %196, -4
  %198 = call noundef i32 @__remill_read_memory_32(ptr noundef %194, i32 noundef %192) #4
  %199 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %200 = load i32, ptr %199, align 8
  %201 = add i32 %200, %197
  %202 = call noundef ptr @__remill_write_memory_32(ptr noundef %194, i32 noundef %201, i32 noundef %193) #4
  store i32 %197, ptr %195, align 8
  %203 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %198, ptr %203, align 8
  store i32 %198, ptr %NEXT_PC, align 4
  store i32 %193, ptr %RETURN_PC, align 4
  store ptr %202, ptr %MEMORY, align 4
  %204 = load ptr, ptr %MEMORY, align 4
  %205 = load i32, ptr %PC, align 4
  %206 = call ptr @__remill_function_call(ptr %state, i32 %205, ptr %204)
  br label %207

207:                                              ; preds = %188
  %208 = load i32, ptr %RETURN_PC, align 4
  store i32 %208, ptr %NEXT_PC, align 4
  br label %209

209:                                              ; preds = %207
  %210 = load i32, ptr %NEXT_PC, align 4
  store i32 %210, ptr %PC, align 4
  %211 = add i32 %210, 3
  store i32 %211, ptr %NEXT_PC, align 4
  %212 = load i32, ptr %EBP, align 4
  %213 = load i32, ptr %SSBASE, align 4
  %214 = sub i32 %212, 8
  %215 = add i32 %214, %213
  %216 = load i32, ptr %PC, align 4
  %217 = load ptr, ptr %MEMORY, align 4
  %218 = getelementptr inbounds nuw i8, ptr %state, i32 2784
  store i32 %215, ptr %218, align 16
  %219 = getelementptr inbounds nuw i8, ptr %state, i32 2106
  %220 = load i16, ptr %219, align 2
  %221 = getelementptr inbounds nuw i8, ptr %state, i32 2788
  store i16 %220, ptr %221, align 4
  %222 = getelementptr inbounds nuw i8, ptr %state, i32 2774
  store i16 349, ptr %222, align 2
  %223 = getelementptr inbounds nuw i8, ptr %state, i32 2776
  store i32 %216, ptr %223, align 8
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2110
  %225 = load i16, ptr %224, align 2
  %226 = getelementptr inbounds nuw i8, ptr %state, i32 2780
  store i16 %225, ptr %226, align 4
  %227 = load x86_fp80, ptr %ST0, align 1
  %228 = fcmp ueq x86_fp80 %227, 0xK00000000000000000000
  br i1 %228, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %229

229:                                              ; preds = %209
  %230 = call x86_fp80 @llvm.fabs.f80(x86_fp80 %227) #5
  %231 = fcmp oeq x86_fp80 %230, 0xK7FFF8000000000000000
  br i1 %231, label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit, label %232

232:                                              ; preds = %229
  %233 = fcmp olt x86_fp80 %230, 0xK00018000000000000000
  %234 = zext i1 %233 to i8
  br label %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit

_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit: ; preds = %232, %229, %209
  %235 = phi i8 [ 0, %209 ], [ %234, %232 ], [ 0, %229 ]
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2753
  store i8 %235, ptr %236, align 1
  call void @__remill_fpu_exception_clear(i32 noundef 127) #4
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #6
  %237 = fptrunc x86_fp80 %227 to float
  call void asm sideeffect "", "~{memory},~{dirflag},~{fpsr},~{flags}"() #6
  %238 = call i32 @__remill_fpu_exception_test(i32 noundef 127) #4
  %239 = getelementptr inbounds nuw i8, ptr %state, i32 2755
  %240 = load i8, ptr %239, align 1
  %241 = trunc i32 %238 to i8
  %242 = and i8 %241, 1
  %243 = or i8 %242, %240
  store i8 %243, ptr %239, align 1
  %244 = load i8, ptr %236, align 1
  %245 = lshr i8 %241, 1
  %246 = and i8 %245, 1
  %247 = or i8 %246, %244
  store i8 %247, ptr %236, align 1
  %248 = getelementptr inbounds nuw i8, ptr %state, i32 2751
  %249 = load i8, ptr %248, align 1
  %250 = lshr i8 %241, 2
  %251 = and i8 %250, 1
  %252 = or i8 %249, %251
  store i8 %252, ptr %248, align 1
  %253 = getelementptr inbounds nuw i8, ptr %state, i32 2749
  %254 = load i8, ptr %253, align 1
  %255 = lshr i8 %241, 3
  %256 = and i8 %255, 1
  %257 = or i8 %254, %256
  store i8 %257, ptr %253, align 1
  %258 = getelementptr inbounds nuw i8, ptr %state, i32 2747
  %259 = load i8, ptr %258, align 1
  %260 = lshr i8 %241, 4
  %261 = and i8 %260, 1
  %262 = or i8 %259, %261
  store i8 %262, ptr %258, align 1
  %263 = getelementptr inbounds nuw i8, ptr %state, i32 2745
  %264 = load i8, ptr %263, align 1
  %265 = lshr i8 %241, 5
  %266 = and i8 %265, 1
  %267 = or i8 %264, %266
  store i8 %267, ptr %263, align 1
  %268 = getelementptr inbounds nuw i8, ptr %state, i32 2757
  %269 = load i8, ptr %268, align 1
  %270 = lshr i8 %241, 6
  %271 = and i8 %270, 1
  %272 = or i8 %269, %271
  store i8 %272, ptr %268, align 1
  %273 = call noundef ptr @__remill_write_memory_f32(ptr noundef %217, i32 noundef %215, float noundef %237) #4
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2486
  %275 = load x86_fp80, ptr %274, align 2
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2502
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %274, ptr noundef nonnull align 2 dereferenceable(10) %276, i32 10, i1 false)
  %277 = getelementptr inbounds nuw i8, ptr %state, i32 2518
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %276, ptr noundef nonnull align 2 dereferenceable(10) %277, i32 10, i1 false)
  %278 = getelementptr inbounds nuw i8, ptr %state, i32 2534
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %277, ptr noundef nonnull align 2 dereferenceable(10) %278, i32 10, i1 false)
  %279 = getelementptr inbounds nuw i8, ptr %state, i32 2550
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %278, ptr noundef nonnull align 2 dereferenceable(10) %279, i32 10, i1 false)
  %280 = getelementptr inbounds nuw i8, ptr %state, i32 2566
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %279, ptr noundef nonnull align 2 dereferenceable(10) %280, i32 10, i1 false)
  %281 = getelementptr inbounds nuw i8, ptr %state, i32 2582
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %280, ptr noundef nonnull align 2 dereferenceable(10) %281, i32 10, i1 false)
  %282 = getelementptr inbounds nuw i8, ptr %state, i32 2598
  call void @llvm.memcpy.p0.p0.i32(ptr noundef nonnull align 2 dereferenceable(10) %281, ptr noundef nonnull align 2 dereferenceable(10) %282, i32 10, i1 false)
  store x86_fp80 %275, ptr %282, align 2
  %283 = getelementptr inbounds nuw i8, ptr %state, i32 2770
  %284 = load i16, ptr %283, align 2
  %285 = add i16 %284, 2048
  %286 = and i16 %285, 14336
  %287 = and i16 %284, -14337
  %288 = or disjoint i16 %286, %287
  store i16 %288, ptr %283, align 2
  store ptr %273, ptr %MEMORY, align 4
  br label %289

289:                                              ; preds = %_ZN12_GLOBAL__N_17FSTPmemI3MnWIfEEEP6MemoryS4_R5StateT_3RnWI9float80_tE2InIjESB_ItE.exit
  %290 = load i32, ptr %NEXT_PC, align 4
  store i32 %290, ptr %PC, align 4
  %291 = add i32 %290, 5
  store i32 %291, ptr %NEXT_PC, align 4
  %292 = load i32, ptr %EBP, align 4
  %293 = load i32, ptr %SSBASE, align 4
  %294 = sub i32 %292, 8
  %295 = add i32 %294, %293
  %296 = load ptr, ptr %MEMORY, align 4
  %297 = call float @__remill_read_memory_f32(ptr noundef %296, i32 noundef %295) #4
  store float %297, ptr %XMM0, align 1
  %298 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %298, align 1
  %299 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %299, align 1
  %300 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %300, align 1
  store ptr %296, ptr %MEMORY, align 4
  br label %301

301:                                              ; preds = %289
  %302 = load i32, ptr %NEXT_PC, align 4
  store i32 %302, ptr %PC, align 4
  %303 = add i32 %302, 3
  store i32 %303, ptr %NEXT_PC, align 4
  %304 = load i32, ptr %ESP, align 4
  %305 = load ptr, ptr %MEMORY, align 4
  %306 = add i32 8, %304
  store i32 %306, ptr %ESP, align 4
  %307 = icmp ult i32 %306, %304
  %308 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %307, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %309 = zext i1 %308 to i8
  %310 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %309, ptr %310, align 1
  %311 = trunc i32 %306 to i8
  %312 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %311)
  %313 = and i8 %312, 1
  %314 = xor i8 %313, 1
  %315 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %314, ptr %315, align 1
  %316 = xor i32 %306, %304
  %317 = xor i32 %316, 8
  %318 = trunc i32 %317 to i8
  %319 = lshr i8 %318, 4
  %320 = and i8 %319, 1
  %321 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %320, ptr %321, align 1
  %322 = icmp eq i32 %306, 0
  %323 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %322, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %324 = zext i1 %323 to i8
  %325 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %324, ptr %325, align 1
  %326 = icmp slt i32 %306, 0
  %327 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %326, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %328 = zext i1 %327 to i8
  %329 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %328, ptr %329, align 1
  %330 = lshr i32 %316, 31
  %331 = xor i32 %306, 8
  %332 = lshr i32 %331, 31
  %333 = add nuw nsw i32 %330, %332
  %334 = icmp eq i32 %333, 2
  %335 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %334, i32 noundef %304, i32 noundef 8, i32 noundef %306) #4
  %336 = zext i1 %335 to i8
  %337 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %336, ptr %337, align 1
  store ptr %305, ptr %MEMORY, align 4
  br label %338

338:                                              ; preds = %301
  %339 = load i32, ptr %NEXT_PC, align 4
  store i32 %339, ptr %PC, align 4
  %340 = add i32 %339, 5
  store i32 %340, ptr %NEXT_PC, align 4
  %341 = load i32, ptr %EBP, align 4
  %342 = load i32, ptr %SSBASE, align 4
  %343 = sub i32 %341, 4
  %344 = add i32 %343, %342
  %345 = load ptr, ptr %MEMORY, align 4
  %346 = load float, ptr %XMM0, align 1
  %347 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %348 = load float, ptr %347, align 1
  %349 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %350 = load float, ptr %349, align 1
  %351 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %352 = load float, ptr %351, align 1
  %353 = call float @__remill_read_memory_f32(ptr noundef %345, i32 noundef %344) #4
  %354 = fcmp uno float %346, %353
  br i1 %354, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit, label %355

355:                                              ; preds = %338
  %356 = fcmp oeq float %346, 0.000000e+00
  %357 = fcmp oeq float %353, 0.000000e+00
  %358 = and i1 %356, %357
  br i1 %358, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit, label %359

359:                                              ; preds = %355
  %360 = fcmp ult float %346, %353
  br i1 %360, label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit, label %361

361:                                              ; preds = %359
  br label %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit: ; preds = %361, %359, %355, %338
  %362 = phi float [ %346, %359 ], [ %353, %338 ], [ %353, %361 ], [ %353, %355 ]
  store float %362, ptr %XMM0, align 1
  %363 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %348, ptr %363, align 1
  %364 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %350, ptr %364, align 1
  %365 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %352, ptr %365, align 1
  store ptr %345, ptr %MEMORY, align 4
  br label %366

366:                                              ; preds = %_ZN12_GLOBAL__N_15MINSSI3VnWI8vec128_tE2VnIS2_E3MVnI7vec32_tEEEP6MemorySA_R5StateT_T0_T1_.exit
  %367 = load i32, ptr %NEXT_PC, align 4
  store i32 %367, ptr %PC, align 4
  %368 = add i32 %367, 2
  store i32 %368, ptr %NEXT_PC, align 4
  %369 = load i32, ptr %EDI, align 4
  %370 = load ptr, ptr %MEMORY, align 4
  store i32 %369, ptr %ECX, align 4
  store ptr %370, ptr %MEMORY, align 4
  br label %371

371:                                              ; preds = %366
  %372 = load i32, ptr %NEXT_PC, align 4
  store i32 %372, ptr %PC, align 4
  %373 = add i32 %372, 7
  store i32 %373, ptr %NEXT_PC, align 4
  %374 = load i32, ptr %EDI, align 4
  %375 = load i32, ptr %DSBASE, align 4
  %376 = add i32 %374, 24
  %377 = add i32 %376, %375
  %378 = load ptr, ptr %MEMORY, align 4
  %379 = call noundef ptr @__remill_write_memory_32(ptr noundef %378, i32 noundef %377, i32 noundef 0) #4
  store ptr %379, ptr %MEMORY, align 4
  br label %380

380:                                              ; preds = %371
  %381 = load i32, ptr %NEXT_PC, align 4
  store i32 %381, ptr %PC, align 4
  %382 = add i32 %381, 5
  store i32 %382, ptr %NEXT_PC, align 4
  %383 = load i32, ptr %EDI, align 4
  %384 = load i32, ptr %DSBASE, align 4
  %385 = add i32 %383, 16
  %386 = add i32 %385, %384
  %387 = load ptr, ptr %MEMORY, align 4
  %388 = load float, ptr %XMM0, align 1
  %389 = call noundef ptr @__remill_write_memory_f32(ptr noundef %387, i32 noundef %386, float noundef %388) #4
  store ptr %389, ptr %MEMORY, align 4
  br label %390

390:                                              ; preds = %380
  %391 = load i32, ptr %NEXT_PC, align 4
  store i32 %391, ptr %PC, align 4
  %392 = add i32 %391, 5
  store i32 %392, ptr %NEXT_PC, align 4
  %393 = load i32, ptr %NEXT_PC, align 4
  %394 = sub i32 %393, 451
  %395 = load i32, ptr %NEXT_PC, align 4
  %396 = load ptr, ptr %MEMORY, align 4
  %397 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %398 = load i32, ptr %397, align 8
  %399 = add i32 %398, -4
  %400 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %401 = load i32, ptr %400, align 8
  %402 = add i32 %399, %401
  %403 = call noundef ptr @__remill_write_memory_32(ptr noundef %396, i32 noundef %402, i32 noundef %395) #4
  store i32 %399, ptr %397, align 8
  %404 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %394, ptr %404, align 8
  store i32 %394, ptr %NEXT_PC, align 4
  store i32 %395, ptr %RETURN_PC, align 4
  store ptr %403, ptr %MEMORY, align 4
  %405 = load ptr, ptr %MEMORY, align 4
  %406 = load i32, ptr %PC, align 4
  %407 = call ptr @sub_409f60(ptr %state, i32 %406, ptr %405)
  %408 = load i32, ptr %RETURN_PC, align 4
  store i32 %408, ptr %NEXT_PC, align 4
  br label %409

409:                                              ; preds = %390
  %410 = load i32, ptr %NEXT_PC, align 4
  store i32 %410, ptr %PC, align 4
  %411 = add i32 %410, 3
  store i32 %411, ptr %NEXT_PC, align 4
  %412 = load i32, ptr %EDI, align 4
  %413 = load i32, ptr %DSBASE, align 4
  %414 = add i32 %412, 4
  %415 = add i32 %414, %413
  %416 = load ptr, ptr %MEMORY, align 4
  %417 = call noundef i32 @__remill_read_memory_32(ptr noundef %416, i32 noundef %415) #4
  store i32 %417, ptr %EAX, align 4
  store ptr %416, ptr %MEMORY, align 4
  br label %418

418:                                              ; preds = %409
  %419 = load i32, ptr %NEXT_PC, align 4
  store i32 %419, ptr %PC, align 4
  %420 = add i32 %419, 2
  store i32 %420, ptr %NEXT_PC, align 4
  %421 = load i32, ptr %ESI, align 4
  %422 = load i32, ptr %ESI, align 4
  %423 = load ptr, ptr %MEMORY, align 4
  %424 = xor i32 %422, %421
  store i32 %424, ptr %ESI, align 4
  %425 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %425, align 1
  %426 = trunc i32 %424 to i8
  %427 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %426)
  %428 = and i8 %427, 1
  %429 = xor i8 %428, 1
  %430 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %429, ptr %430, align 1
  %431 = icmp eq i32 %421, %422
  %432 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %431, i32 noundef %421, i32 noundef %422, i32 noundef %424) #4
  %433 = zext i1 %432 to i8
  %434 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %433, ptr %434, align 1
  %435 = icmp slt i32 %424, 0
  %436 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %435, i32 noundef %421, i32 noundef %422, i32 noundef %424) #4
  %437 = zext i1 %436 to i8
  %438 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %437, ptr %438, align 1
  %439 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %439, align 1
  %440 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %440, align 1
  %441 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %441, ptr %440, align 1
  store ptr %423, ptr %MEMORY, align 4
  br label %442

442:                                              ; preds = %418
  %443 = load i32, ptr %NEXT_PC, align 4
  store i32 %443, ptr %PC, align 4
  %444 = add i32 %443, 3
  store i32 %444, ptr %NEXT_PC, align 4
  %445 = load i32, ptr %EAX, align 4
  %446 = load i32, ptr %DSBASE, align 4
  %447 = add i32 %445, 28
  %448 = add i32 %447, %446
  %449 = load i32, ptr %ESI, align 4
  %450 = load ptr, ptr %MEMORY, align 4
  %451 = call noundef i32 @__remill_read_memory_32(ptr noundef %450, i32 noundef %448) #4
  %452 = sub i32 %451, %449
  %453 = icmp ult i32 %451, %449
  %454 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %453, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %455 = zext i1 %454 to i8
  %456 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %455, ptr %456, align 1
  %457 = trunc i32 %452 to i8
  %458 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %457)
  %459 = and i8 %458, 1
  %460 = xor i8 %459, 1
  %461 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %460, ptr %461, align 1
  %462 = xor i32 %452, %451
  %463 = xor i32 %462, %449
  %464 = trunc i32 %463 to i8
  %465 = lshr i8 %464, 4
  %466 = and i8 %465, 1
  %467 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %466, ptr %467, align 1
  %468 = icmp eq i32 %451, %449
  %469 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %468, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %470 = zext i1 %469 to i8
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %470, ptr %471, align 1
  %472 = icmp slt i32 %452, 0
  %473 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %472, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %474 = zext i1 %473 to i8
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %474, ptr %475, align 1
  %476 = xor i32 %451, %449
  %477 = lshr i32 %476, 31
  %478 = lshr i32 %462, 31
  %479 = add nuw nsw i32 %478, %477
  %480 = icmp eq i32 %479, 2
  %481 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %480, i32 noundef %451, i32 noundef %449, i32 noundef %452) #4
  %482 = zext i1 %481 to i8
  %483 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %482, ptr %483, align 1
  store ptr %450, ptr %MEMORY, align 4
  br label %484

484:                                              ; preds = %442
  %485 = load i32, ptr %NEXT_PC, align 4
  store i32 %485, ptr %PC, align 4
  %486 = add i32 %485, 2
  store i32 %486, ptr %NEXT_PC, align 4
  %487 = load i32, ptr %NEXT_PC, align 4
  %488 = add i32 %487, 63
  %489 = load i32, ptr %NEXT_PC, align 4
  %490 = load ptr, ptr %MEMORY, align 4
  %491 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %492 = load i8, ptr %491, align 1
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %494 = load i8, ptr %493, align 1
  %495 = or i8 %494, %492
  %496 = icmp ne i8 %495, 0
  %497 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %496) #7
  %498 = zext i1 %497 to i8
  store i8 %498, ptr %BRANCH_TAKEN, align 1
  %499 = select i1 %497, i32 %488, i32 %489
  store i32 %499, ptr %NEXT_PC, align 4
  store ptr %490, ptr %MEMORY, align 4
  %500 = load i8, ptr %BRANCH_TAKEN, align 1
  %501 = icmp eq i8 %500, 1
  br i1 %501, label %502, label %526

502:                                              ; preds = %898, %484
  %503 = load i32, ptr %NEXT_PC, align 4
  store i32 %503, ptr %PC, align 4
  %504 = add i32 %503, 2
  store i32 %504, ptr %NEXT_PC, align 4
  %505 = load i32, ptr %ESI, align 4
  %506 = load i32, ptr %ESI, align 4
  %507 = load ptr, ptr %MEMORY, align 4
  %508 = xor i32 %506, %505
  store i32 %508, ptr %ESI, align 4
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %509, align 1
  %510 = trunc i32 %508 to i8
  %511 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %510)
  %512 = and i8 %511, 1
  %513 = xor i8 %512, 1
  %514 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %513, ptr %514, align 1
  %515 = icmp eq i32 %505, %506
  %516 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %515, i32 noundef %505, i32 noundef %506, i32 noundef %508) #4
  %517 = zext i1 %516 to i8
  %518 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %517, ptr %518, align 1
  %519 = icmp slt i32 %508, 0
  %520 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %519, i32 noundef %505, i32 noundef %506, i32 noundef %508) #4
  %521 = zext i1 %520 to i8
  %522 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %521, ptr %522, align 1
  %523 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %523, align 1
  %524 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %524, align 1
  %525 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %525, ptr %524, align 1
  store ptr %507, ptr %MEMORY, align 4
  br label %913

526:                                              ; preds = %484
  %527 = load i32, ptr %NEXT_PC, align 4
  store i32 %527, ptr %PC, align 4
  %528 = add i32 %527, 3
  store i32 %528, ptr %NEXT_PC, align 4
  %529 = load i32, ptr %EAX, align 4
  %530 = load i32, ptr %DSBASE, align 4
  %531 = add i32 %529, %530
  %532 = load ptr, ptr %MEMORY, align 4
  store ptr %532, ptr %MEMORY, align 4
  br label %533

533:                                              ; preds = %898, %526
  %534 = load i32, ptr %NEXT_PC, align 4
  store i32 %534, ptr %PC, align 4
  %535 = add i32 %534, 2
  store i32 %535, ptr %NEXT_PC, align 4
  %536 = load i32, ptr %EAX, align 4
  %537 = load i32, ptr %EAX, align 4
  %538 = load ptr, ptr %MEMORY, align 4
  %539 = and i32 %537, %536
  %540 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %540, align 1
  %541 = trunc i32 %539 to i8
  %542 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %541)
  %543 = and i8 %542, 1
  %544 = xor i8 %543, 1
  %545 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %544, ptr %545, align 1
  %546 = icmp eq i32 %539, 0
  %547 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %546, i32 noundef %536, i32 noundef %537, i32 noundef %539) #4
  %548 = zext i1 %547 to i8
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %548, ptr %549, align 1
  %550 = icmp slt i32 %539, 0
  %551 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %550, i32 noundef %536, i32 noundef %537, i32 noundef %539) #4
  %552 = zext i1 %551 to i8
  %553 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %552, ptr %553, align 1
  %554 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %554, align 1
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %555, align 1
  %556 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %556, ptr %555, align 1
  store ptr %538, ptr %MEMORY, align 4
  br label %557

557:                                              ; preds = %533
  %558 = load i32, ptr %NEXT_PC, align 4
  store i32 %558, ptr %PC, align 4
  %559 = add i32 %558, 2
  store i32 %559, ptr %NEXT_PC, align 4
  %560 = load i32, ptr %NEXT_PC, align 4
  %561 = add i32 %560, 9
  %562 = load i32, ptr %NEXT_PC, align 4
  %563 = load ptr, ptr %MEMORY, align 4
  %564 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %565 = load i8, ptr %564, align 1
  %566 = icmp ne i8 %565, 0
  %567 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %566) #7
  %568 = zext i1 %567 to i8
  store i8 %568, ptr %BRANCH_TAKEN, align 1
  %569 = select i1 %567, i32 %561, i32 %562
  store i32 %569, ptr %NEXT_PC, align 4
  store ptr %563, ptr %MEMORY, align 4
  %570 = load i8, ptr %BRANCH_TAKEN, align 1
  %571 = icmp eq i8 %570, 1
  br i1 %571, label %572, label %583

572:                                              ; preds = %662, %607, %557
  %573 = load i32, ptr %NEXT_PC, align 4
  store i32 %573, ptr %PC, align 4
  %574 = add i32 %573, 5
  store i32 %574, ptr %NEXT_PC, align 4
  %575 = load ptr, ptr %MEMORY, align 4
  %576 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %577 = load i32, ptr %576, align 8
  %578 = add i32 %577, -4
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %580 = load i32, ptr %579, align 8
  %581 = add i32 %578, %580
  %582 = call noundef ptr @__remill_write_memory_32(ptr noundef %575, i32 noundef %581, i32 noundef 11785564) #4
  store i32 %578, ptr %576, align 8
  store ptr %582, ptr %MEMORY, align 4
  br label %690

583:                                              ; preds = %557
  %584 = load i32, ptr %NEXT_PC, align 4
  store i32 %584, ptr %PC, align 4
  %585 = add i32 %584, 2
  store i32 %585, ptr %NEXT_PC, align 4
  %586 = load i32, ptr %ESI, align 4
  %587 = load i32, ptr %ESI, align 4
  %588 = load ptr, ptr %MEMORY, align 4
  %589 = and i32 %587, %586
  %590 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %590, align 1
  %591 = trunc i32 %589 to i8
  %592 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %591)
  %593 = and i8 %592, 1
  %594 = xor i8 %593, 1
  %595 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %594, ptr %595, align 1
  %596 = icmp eq i32 %589, 0
  %597 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %596, i32 noundef %586, i32 noundef %587, i32 noundef %589) #4
  %598 = zext i1 %597 to i8
  %599 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %598, ptr %599, align 1
  %600 = icmp slt i32 %589, 0
  %601 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %600, i32 noundef %586, i32 noundef %587, i32 noundef %589) #4
  %602 = zext i1 %601 to i8
  %603 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %602, ptr %603, align 1
  %604 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %604, align 1
  %605 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %605, align 1
  %606 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %606, ptr %605, align 1
  store ptr %588, ptr %MEMORY, align 4
  br label %607

607:                                              ; preds = %583
  %608 = load i32, ptr %NEXT_PC, align 4
  store i32 %608, ptr %PC, align 4
  %609 = add i32 %608, 2
  store i32 %609, ptr %NEXT_PC, align 4
  %610 = load i32, ptr %NEXT_PC, align 4
  %611 = add i32 %610, 5
  %612 = load i32, ptr %NEXT_PC, align 4
  %613 = load ptr, ptr %MEMORY, align 4
  %614 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %615 = load i8, ptr %614, align 1
  store i8 %615, ptr %BRANCH_TAKEN, align 1
  %616 = icmp eq i8 %615, 0
  %617 = select i1 %616, i32 %612, i32 %611
  store i32 %617, ptr %NEXT_PC, align 4
  store ptr %613, ptr %MEMORY, align 4
  %618 = load i8, ptr %BRANCH_TAKEN, align 1
  %619 = icmp eq i8 %618, 1
  br i1 %619, label %572, label %620

620:                                              ; preds = %607
  %621 = load i32, ptr %NEXT_PC, align 4
  store i32 %621, ptr %PC, align 4
  %622 = add i32 %621, 3
  store i32 %622, ptr %NEXT_PC, align 4
  %623 = load i32, ptr %ESI, align 4
  %624 = load i32, ptr %EAX, align 4
  %625 = load i32, ptr %DSBASE, align 4
  %626 = add i32 %624, 28
  %627 = add i32 %626, %625
  %628 = load ptr, ptr %MEMORY, align 4
  %629 = call noundef i32 @__remill_read_memory_32(ptr noundef %628, i32 noundef %627) #4
  %630 = sub i32 %623, %629
  %631 = icmp ult i32 %623, %629
  %632 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %631, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %633 = zext i1 %632 to i8
  %634 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %633, ptr %634, align 1
  %635 = trunc i32 %630 to i8
  %636 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %635)
  %637 = and i8 %636, 1
  %638 = xor i8 %637, 1
  %639 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %638, ptr %639, align 1
  %640 = xor i32 %630, %623
  %641 = xor i32 %640, %629
  %642 = trunc i32 %641 to i8
  %643 = lshr i8 %642, 4
  %644 = and i8 %643, 1
  %645 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %644, ptr %645, align 1
  %646 = icmp eq i32 %623, %629
  %647 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %646, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %648 = zext i1 %647 to i8
  %649 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %648, ptr %649, align 1
  %650 = icmp slt i32 %630, 0
  %651 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %650, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %652 = zext i1 %651 to i8
  %653 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %652, ptr %653, align 1
  %654 = xor i32 %629, %623
  %655 = lshr i32 %654, 31
  %656 = lshr i32 %640, 31
  %657 = add nuw nsw i32 %656, %655
  %658 = icmp eq i32 %657, 2
  %659 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %658, i32 noundef %623, i32 noundef %629, i32 noundef %630) #4
  %660 = zext i1 %659 to i8
  %661 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %660, ptr %661, align 1
  store ptr %628, ptr %MEMORY, align 4
  br label %662

662:                                              ; preds = %620
  %663 = load i32, ptr %NEXT_PC, align 4
  store i32 %663, ptr %PC, align 4
  %664 = add i32 %663, 2
  store i32 %664, ptr %NEXT_PC, align 4
  %665 = load i32, ptr %NEXT_PC, align 4
  %666 = add i32 %665, 15
  %667 = load i32, ptr %NEXT_PC, align 4
  %668 = load ptr, ptr %MEMORY, align 4
  %669 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %670 = load i8, ptr %669, align 1
  %671 = icmp ne i8 %670, 0
  %672 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %673 = load i8, ptr %672, align 1
  %674 = icmp ne i8 %673, 0
  %675 = xor i1 %671, %674
  %676 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %675) #7
  %677 = zext i1 %676 to i8
  store i8 %677, ptr %BRANCH_TAKEN, align 1
  %678 = select i1 %676, i32 %666, i32 %667
  store i32 %678, ptr %NEXT_PC, align 4
  store ptr %668, ptr %MEMORY, align 4
  %679 = load i8, ptr %BRANCH_TAKEN, align 1
  %680 = icmp eq i8 %679, 1
  br i1 %680, label %681, label %572

681:                                              ; preds = %720, %662
  %682 = load i32, ptr %NEXT_PC, align 4
  store i32 %682, ptr %PC, align 4
  %683 = add i32 %682, 3
  store i32 %683, ptr %NEXT_PC, align 4
  %684 = load i32, ptr %EDI, align 4
  %685 = load i32, ptr %DSBASE, align 4
  %686 = add i32 %684, 8
  %687 = add i32 %686, %685
  %688 = load ptr, ptr %MEMORY, align 4
  %689 = call noundef i32 @__remill_read_memory_32(ptr noundef %688, i32 noundef %687) #4
  store i32 %689, ptr %EAX, align 4
  store ptr %688, ptr %MEMORY, align 4
  br label %757

690:                                              ; preds = %572
  %691 = load i32, ptr %NEXT_PC, align 4
  store i32 %691, ptr %PC, align 4
  %692 = add i32 %691, 2
  store i32 %692, ptr %NEXT_PC, align 4
  %693 = load ptr, ptr %MEMORY, align 4
  %694 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %695 = load i32, ptr %694, align 8
  %696 = add i32 %695, -4
  %697 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %698 = load i32, ptr %697, align 8
  %699 = add i32 %696, %698
  %700 = call noundef ptr @__remill_write_memory_32(ptr noundef %693, i32 noundef %699, i32 noundef 16) #4
  store i32 %696, ptr %694, align 8
  store ptr %700, ptr %MEMORY, align 4
  br label %701

701:                                              ; preds = %690
  %702 = load i32, ptr %NEXT_PC, align 4
  store i32 %702, ptr %PC, align 4
  %703 = add i32 %702, 5
  store i32 %703, ptr %NEXT_PC, align 4
  %704 = load i32, ptr %NEXT_PC, align 4
  %705 = add i32 %704, 6425303
  %706 = load i32, ptr %NEXT_PC, align 4
  %707 = load ptr, ptr %MEMORY, align 4
  %708 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %709 = load i32, ptr %708, align 8
  %710 = add i32 %709, -4
  %711 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %712 = load i32, ptr %711, align 8
  %713 = add i32 %710, %712
  %714 = call noundef ptr @__remill_write_memory_32(ptr noundef %707, i32 noundef %713, i32 noundef %706) #4
  store i32 %710, ptr %708, align 8
  %715 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %705, ptr %715, align 8
  store i32 %705, ptr %NEXT_PC, align 4
  store i32 %706, ptr %RETURN_PC, align 4
  store ptr %714, ptr %MEMORY, align 4
  %716 = load ptr, ptr %MEMORY, align 4
  %717 = load i32, ptr %PC, align 4
  %718 = call ptr @sub_a2ac20(ptr %state, i32 %717, ptr %716)
  %719 = load i32, ptr %RETURN_PC, align 4
  store i32 %719, ptr %NEXT_PC, align 4
  br label %720

720:                                              ; preds = %701
  %721 = load i32, ptr %NEXT_PC, align 4
  store i32 %721, ptr %PC, align 4
  %722 = add i32 %721, 3
  store i32 %722, ptr %NEXT_PC, align 4
  %723 = load i32, ptr %ESP, align 4
  %724 = load ptr, ptr %MEMORY, align 4
  %725 = add i32 8, %723
  store i32 %725, ptr %ESP, align 4
  %726 = icmp ult i32 %725, %723
  %727 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %726, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %728 = zext i1 %727 to i8
  %729 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %728, ptr %729, align 1
  %730 = trunc i32 %725 to i8
  %731 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %730)
  %732 = and i8 %731, 1
  %733 = xor i8 %732, 1
  %734 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %733, ptr %734, align 1
  %735 = xor i32 %725, %723
  %736 = xor i32 %735, 8
  %737 = trunc i32 %736 to i8
  %738 = lshr i8 %737, 4
  %739 = and i8 %738, 1
  %740 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %739, ptr %740, align 1
  %741 = icmp eq i32 %725, 0
  %742 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %741, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %743 = zext i1 %742 to i8
  %744 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %743, ptr %744, align 1
  %745 = icmp slt i32 %725, 0
  %746 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %745, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %747 = zext i1 %746 to i8
  %748 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %747, ptr %748, align 1
  %749 = lshr i32 %735, 31
  %750 = xor i32 %725, 8
  %751 = lshr i32 %750, 31
  %752 = add nuw nsw i32 %749, %751
  %753 = icmp eq i32 %752, 2
  %754 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %753, i32 noundef %723, i32 noundef 8, i32 noundef %725) #4
  %755 = zext i1 %754 to i8
  %756 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %755, ptr %756, align 1
  store ptr %724, ptr %MEMORY, align 4
  br label %681

757:                                              ; preds = %681
  %758 = load i32, ptr %NEXT_PC, align 4
  store i32 %758, ptr %PC, align 4
  %759 = add i32 %758, 2
  store i32 %759, ptr %NEXT_PC, align 4
  %760 = load i32, ptr %EDI, align 4
  %761 = load ptr, ptr %MEMORY, align 4
  store i32 %760, ptr %ECX, align 4
  store ptr %761, ptr %MEMORY, align 4
  br label %762

762:                                              ; preds = %757
  %763 = load i32, ptr %NEXT_PC, align 4
  store i32 %763, ptr %PC, align 4
  %764 = add i32 %763, 5
  store i32 %764, ptr %NEXT_PC, align 4
  %765 = load i32, ptr %EBP, align 4
  %766 = load i32, ptr %SSBASE, align 4
  %767 = sub i32 %765, 4
  %768 = add i32 %767, %766
  %769 = load ptr, ptr %MEMORY, align 4
  %770 = call float @__remill_read_memory_f32(ptr noundef %769, i32 noundef %768) #4
  store float %770, ptr %XMM2, align 1
  %771 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float 0.000000e+00, ptr %771, align 1
  %772 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float 0.000000e+00, ptr %772, align 1
  %773 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float 0.000000e+00, ptr %773, align 1
  store ptr %769, ptr %MEMORY, align 4
  br label %774

774:                                              ; preds = %762
  %775 = load i32, ptr %NEXT_PC, align 4
  store i32 %775, ptr %PC, align 4
  %776 = add i32 %775, 1
  store i32 %776, ptr %NEXT_PC, align 4
  %777 = load i32, ptr %ESI, align 4
  %778 = load ptr, ptr %MEMORY, align 4
  %779 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %780 = load i32, ptr %779, align 8
  %781 = add i32 %780, -4
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %783 = load i32, ptr %782, align 8
  %784 = add i32 %781, %783
  %785 = call noundef ptr @__remill_write_memory_32(ptr noundef %778, i32 noundef %784, i32 noundef %777) #4
  store i32 %781, ptr %779, align 8
  store ptr %785, ptr %MEMORY, align 4
  br label %786

786:                                              ; preds = %774
  %787 = load i32, ptr %NEXT_PC, align 4
  store i32 %787, ptr %PC, align 4
  %788 = add i32 %787, 7
  store i32 %788, ptr %NEXT_PC, align 4
  %789 = load i32, ptr %EAX, align 4
  %790 = load i32, ptr %ESI, align 4
  %791 = load i32, ptr %DSBASE, align 4
  %792 = mul i32 %790, 4
  %793 = add i32 %789, %792
  %794 = add i32 %793, %791
  %795 = load ptr, ptr %MEMORY, align 4
  %796 = call noundef ptr @__remill_write_memory_32(ptr noundef %795, i32 noundef %794, i32 noundef 0) #4
  store ptr %796, ptr %MEMORY, align 4
  br label %797

797:                                              ; preds = %786
  %798 = load i32, ptr %NEXT_PC, align 4
  store i32 %798, ptr %PC, align 4
  %799 = add i32 %798, 5
  store i32 %799, ptr %NEXT_PC, align 4
  %800 = load i32, ptr %NEXT_PC, align 4
  %801 = sub i32 %800, 771
  %802 = load i32, ptr %NEXT_PC, align 4
  %803 = load ptr, ptr %MEMORY, align 4
  %804 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %805 = load i32, ptr %804, align 8
  %806 = add i32 %805, -4
  %807 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %808 = load i32, ptr %807, align 8
  %809 = add i32 %806, %808
  %810 = call noundef ptr @__remill_write_memory_32(ptr noundef %803, i32 noundef %809, i32 noundef %802) #4
  store i32 %806, ptr %804, align 8
  %811 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %801, ptr %811, align 8
  store i32 %801, ptr %NEXT_PC, align 4
  store i32 %802, ptr %RETURN_PC, align 4
  store ptr %810, ptr %MEMORY, align 4
  %812 = load ptr, ptr %MEMORY, align 4
  %813 = load i32, ptr %PC, align 4
  %814 = call ptr @sub_409e60(ptr %state, i32 %813, ptr %812)
  %815 = load i32, ptr %RETURN_PC, align 4
  store i32 %815, ptr %NEXT_PC, align 4
  br label %816

816:                                              ; preds = %797
  %817 = load i32, ptr %NEXT_PC, align 4
  store i32 %817, ptr %PC, align 4
  %818 = add i32 %817, 3
  store i32 %818, ptr %NEXT_PC, align 4
  %819 = load i32, ptr %EDI, align 4
  %820 = load i32, ptr %DSBASE, align 4
  %821 = add i32 %819, 4
  %822 = add i32 %821, %820
  %823 = load ptr, ptr %MEMORY, align 4
  %824 = call noundef i32 @__remill_read_memory_32(ptr noundef %823, i32 noundef %822) #4
  store i32 %824, ptr %EAX, align 4
  store ptr %823, ptr %MEMORY, align 4
  br label %825

825:                                              ; preds = %816
  %826 = load i32, ptr %NEXT_PC, align 4
  store i32 %826, ptr %PC, align 4
  %827 = add i32 %826, 1
  store i32 %827, ptr %NEXT_PC, align 4
  %828 = load i32, ptr %ESI, align 4
  %829 = load ptr, ptr %MEMORY, align 4
  %830 = add i32 %828, 1
  store i32 %830, ptr %ESI, align 4
  %831 = trunc i32 %830 to i8
  %832 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %831)
  %833 = and i8 %832, 1
  %834 = xor i8 %833, 1
  %835 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %834, ptr %835, align 1
  %836 = xor i32 %830, %828
  %837 = trunc i32 %836 to i8
  %838 = lshr i8 %837, 4
  %839 = and i8 %838, 1
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %839, ptr %840, align 1
  %841 = icmp eq i32 %830, 0
  %842 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %841, i32 noundef %828, i32 noundef 1, i32 noundef %830) #4
  %843 = zext i1 %842 to i8
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %843, ptr %844, align 1
  %845 = icmp slt i32 %830, 0
  %846 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %845, i32 noundef %828, i32 noundef 1, i32 noundef %830) #4
  %847 = zext i1 %846 to i8
  %848 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %847, ptr %848, align 1
  %849 = lshr i32 %836, 31
  %850 = lshr i32 %830, 31
  %851 = add nuw nsw i32 %849, %850
  %852 = icmp eq i32 %851, 2
  %853 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %852, i32 noundef %828, i32 noundef 1, i32 noundef %830) #4
  %854 = zext i1 %853 to i8
  %855 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %854, ptr %855, align 1
  store ptr %829, ptr %MEMORY, align 4
  br label %856

856:                                              ; preds = %825
  %857 = load i32, ptr %NEXT_PC, align 4
  store i32 %857, ptr %PC, align 4
  %858 = add i32 %857, 3
  store i32 %858, ptr %NEXT_PC, align 4
  %859 = load i32, ptr %ESI, align 4
  %860 = load i32, ptr %EAX, align 4
  %861 = load i32, ptr %DSBASE, align 4
  %862 = add i32 %860, 28
  %863 = add i32 %862, %861
  %864 = load ptr, ptr %MEMORY, align 4
  %865 = call noundef i32 @__remill_read_memory_32(ptr noundef %864, i32 noundef %863) #4
  %866 = sub i32 %859, %865
  %867 = icmp ult i32 %859, %865
  %868 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %867, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %869 = zext i1 %868 to i8
  %870 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %869, ptr %870, align 1
  %871 = trunc i32 %866 to i8
  %872 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %871)
  %873 = and i8 %872, 1
  %874 = xor i8 %873, 1
  %875 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %874, ptr %875, align 1
  %876 = xor i32 %866, %859
  %877 = xor i32 %876, %865
  %878 = trunc i32 %877 to i8
  %879 = lshr i8 %878, 4
  %880 = and i8 %879, 1
  %881 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %880, ptr %881, align 1
  %882 = icmp eq i32 %859, %865
  %883 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %882, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %884 = zext i1 %883 to i8
  %885 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %884, ptr %885, align 1
  %886 = icmp slt i32 %866, 0
  %887 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %886, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %888 = zext i1 %887 to i8
  %889 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %888, ptr %889, align 1
  %890 = xor i32 %865, %859
  %891 = lshr i32 %890, 31
  %892 = lshr i32 %876, 31
  %893 = add nuw nsw i32 %892, %891
  %894 = icmp eq i32 %893, 2
  %895 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %894, i32 noundef %859, i32 noundef %865, i32 noundef %866) #4
  %896 = zext i1 %895 to i8
  %897 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %896, ptr %897, align 1
  store ptr %864, ptr %MEMORY, align 4
  br label %898

898:                                              ; preds = %856
  %899 = load i32, ptr %NEXT_PC, align 4
  store i32 %899, ptr %PC, align 4
  %900 = add i32 %899, 2
  store i32 %900, ptr %NEXT_PC, align 4
  %901 = load i32, ptr %NEXT_PC, align 4
  %902 = sub i32 %901, 60
  %903 = load i32, ptr %NEXT_PC, align 4
  %904 = load ptr, ptr %MEMORY, align 4
  %905 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %906 = load i8, ptr %905, align 1
  %907 = icmp ne i8 %906, 0
  %908 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %907) #7
  %909 = zext i1 %908 to i8
  store i8 %909, ptr %BRANCH_TAKEN, align 1
  %910 = select i1 %908, i32 %902, i32 %903
  store i32 %910, ptr %NEXT_PC, align 4
  store ptr %904, ptr %MEMORY, align 4
  %911 = load i8, ptr %BRANCH_TAKEN, align 1
  %912 = icmp eq i8 %911, 1
  br i1 %912, label %533, label %502

913:                                              ; preds = %502
  %914 = load i32, ptr %NEXT_PC, align 4
  store i32 %914, ptr %PC, align 4
  %915 = add i32 %914, 3
  store i32 %915, ptr %NEXT_PC, align 4
  %916 = load i32, ptr %EAX, align 4
  %917 = load i32, ptr %DSBASE, align 4
  %918 = add i32 %916, 36
  %919 = add i32 %918, %917
  %920 = load i32, ptr %ESI, align 4
  %921 = load ptr, ptr %MEMORY, align 4
  %922 = call noundef i32 @__remill_read_memory_32(ptr noundef %921, i32 noundef %919) #4
  %923 = sub i32 %922, %920
  %924 = icmp ult i32 %922, %920
  %925 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %924, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %926 = zext i1 %925 to i8
  %927 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %926, ptr %927, align 1
  %928 = trunc i32 %923 to i8
  %929 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %928)
  %930 = and i8 %929, 1
  %931 = xor i8 %930, 1
  %932 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %931, ptr %932, align 1
  %933 = xor i32 %923, %922
  %934 = xor i32 %933, %920
  %935 = trunc i32 %934 to i8
  %936 = lshr i8 %935, 4
  %937 = and i8 %936, 1
  %938 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %937, ptr %938, align 1
  %939 = icmp eq i32 %922, %920
  %940 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %939, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %941 = zext i1 %940 to i8
  %942 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %941, ptr %942, align 1
  %943 = icmp slt i32 %923, 0
  %944 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %943, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %945 = zext i1 %944 to i8
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %945, ptr %946, align 1
  %947 = xor i32 %922, %920
  %948 = lshr i32 %947, 31
  %949 = lshr i32 %933, 31
  %950 = add nuw nsw i32 %949, %948
  %951 = icmp eq i32 %950, 2
  %952 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %951, i32 noundef %922, i32 noundef %920, i32 noundef %923) #4
  %953 = zext i1 %952 to i8
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %953, ptr %954, align 1
  store ptr %921, ptr %MEMORY, align 4
  br label %955

955:                                              ; preds = %913
  %956 = load i32, ptr %NEXT_PC, align 4
  store i32 %956, ptr %PC, align 4
  %957 = add i32 %956, 2
  store i32 %957, ptr %NEXT_PC, align 4
  %958 = load i32, ptr %NEXT_PC, align 4
  %959 = add i32 %958, 60
  %960 = load i32, ptr %NEXT_PC, align 4
  %961 = load ptr, ptr %MEMORY, align 4
  %962 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %963 = load i8, ptr %962, align 1
  %964 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %965 = load i8, ptr %964, align 1
  %966 = or i8 %965, %963
  %967 = icmp ne i8 %966, 0
  %968 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %967) #7
  %969 = zext i1 %968 to i8
  store i8 %969, ptr %BRANCH_TAKEN, align 1
  %970 = select i1 %968, i32 %959, i32 %960
  store i32 %970, ptr %NEXT_PC, align 4
  store ptr %961, ptr %MEMORY, align 4
  %971 = load i8, ptr %BRANCH_TAKEN, align 1
  %972 = icmp eq i8 %971, 1
  br i1 %972, label %973, label %984

973:                                              ; preds = %1349, %955
  %974 = load i32, ptr %NEXT_PC, align 4
  store i32 %974, ptr %PC, align 4
  %975 = add i32 %974, 1
  store i32 %975, ptr %NEXT_PC, align 4
  %976 = load ptr, ptr %MEMORY, align 4
  %977 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %978 = load i32, ptr %977, align 8
  %979 = add i32 %978, 4
  store i32 %979, ptr %977, align 8
  %980 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %981 = load i32, ptr %980, align 8
  %982 = add i32 %981, %978
  %983 = call noundef i32 @__remill_read_memory_32(ptr noundef %976, i32 noundef %982) #4
  store i32 %983, ptr %EDI, align 4
  store ptr %976, ptr %MEMORY, align 4
  br label %1364

984:                                              ; preds = %1349, %955
  %985 = load i32, ptr %NEXT_PC, align 4
  store i32 %985, ptr %PC, align 4
  %986 = add i32 %985, 2
  store i32 %986, ptr %NEXT_PC, align 4
  %987 = load i32, ptr %EAX, align 4
  %988 = load i32, ptr %EAX, align 4
  %989 = load ptr, ptr %MEMORY, align 4
  %990 = and i32 %988, %987
  %991 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %991, align 1
  %992 = trunc i32 %990 to i8
  %993 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %992)
  %994 = and i8 %993, 1
  %995 = xor i8 %994, 1
  %996 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %995, ptr %996, align 1
  %997 = icmp eq i32 %990, 0
  %998 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %997, i32 noundef %987, i32 noundef %988, i32 noundef %990) #4
  %999 = zext i1 %998 to i8
  %1000 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %999, ptr %1000, align 1
  %1001 = icmp slt i32 %990, 0
  %1002 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1001, i32 noundef %987, i32 noundef %988, i32 noundef %990) #4
  %1003 = zext i1 %1002 to i8
  %1004 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1003, ptr %1004, align 1
  %1005 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1005, align 1
  %1006 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1006, align 1
  %1007 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %1007, ptr %1006, align 1
  store ptr %989, ptr %MEMORY, align 4
  br label %1008

1008:                                             ; preds = %984
  %1009 = load i32, ptr %NEXT_PC, align 4
  store i32 %1009, ptr %PC, align 4
  %1010 = add i32 %1009, 2
  store i32 %1010, ptr %NEXT_PC, align 4
  %1011 = load i32, ptr %NEXT_PC, align 4
  %1012 = add i32 %1011, 9
  %1013 = load i32, ptr %NEXT_PC, align 4
  %1014 = load ptr, ptr %MEMORY, align 4
  %1015 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1016 = load i8, ptr %1015, align 1
  %1017 = icmp ne i8 %1016, 0
  %1018 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1017) #7
  %1019 = zext i1 %1018 to i8
  store i8 %1019, ptr %BRANCH_TAKEN, align 1
  %1020 = select i1 %1018, i32 %1012, i32 %1013
  store i32 %1020, ptr %NEXT_PC, align 4
  store ptr %1014, ptr %MEMORY, align 4
  %1021 = load i8, ptr %BRANCH_TAKEN, align 1
  %1022 = icmp eq i8 %1021, 1
  br i1 %1022, label %1023, label %1034

1023:                                             ; preds = %1113, %1058, %1008
  %1024 = load i32, ptr %NEXT_PC, align 4
  store i32 %1024, ptr %PC, align 4
  %1025 = add i32 %1024, 5
  store i32 %1025, ptr %NEXT_PC, align 4
  %1026 = load ptr, ptr %MEMORY, align 4
  %1027 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1028 = load i32, ptr %1027, align 8
  %1029 = add i32 %1028, -4
  %1030 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1031 = load i32, ptr %1030, align 8
  %1032 = add i32 %1029, %1031
  %1033 = call noundef ptr @__remill_write_memory_32(ptr noundef %1026, i32 noundef %1032, i32 noundef 11785564) #4
  store i32 %1029, ptr %1027, align 8
  store ptr %1033, ptr %MEMORY, align 4
  br label %1141

1034:                                             ; preds = %1008
  %1035 = load i32, ptr %NEXT_PC, align 4
  store i32 %1035, ptr %PC, align 4
  %1036 = add i32 %1035, 2
  store i32 %1036, ptr %NEXT_PC, align 4
  %1037 = load i32, ptr %ESI, align 4
  %1038 = load i32, ptr %ESI, align 4
  %1039 = load ptr, ptr %MEMORY, align 4
  %1040 = and i32 %1038, %1037
  %1041 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1041, align 1
  %1042 = trunc i32 %1040 to i8
  %1043 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1042)
  %1044 = and i8 %1043, 1
  %1045 = xor i8 %1044, 1
  %1046 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1045, ptr %1046, align 1
  %1047 = icmp eq i32 %1040, 0
  %1048 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1047, i32 noundef %1037, i32 noundef %1038, i32 noundef %1040) #4
  %1049 = zext i1 %1048 to i8
  %1050 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1049, ptr %1050, align 1
  %1051 = icmp slt i32 %1040, 0
  %1052 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1051, i32 noundef %1037, i32 noundef %1038, i32 noundef %1040) #4
  %1053 = zext i1 %1052 to i8
  %1054 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1053, ptr %1054, align 1
  %1055 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1055, align 1
  %1056 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1056, align 1
  %1057 = call zeroext i8 @__remill_undefined_8() #7
  store i8 %1057, ptr %1056, align 1
  store ptr %1039, ptr %MEMORY, align 4
  br label %1058

1058:                                             ; preds = %1034
  %1059 = load i32, ptr %NEXT_PC, align 4
  store i32 %1059, ptr %PC, align 4
  %1060 = add i32 %1059, 2
  store i32 %1060, ptr %NEXT_PC, align 4
  %1061 = load i32, ptr %NEXT_PC, align 4
  %1062 = add i32 %1061, 5
  %1063 = load i32, ptr %NEXT_PC, align 4
  %1064 = load ptr, ptr %MEMORY, align 4
  %1065 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1066 = load i8, ptr %1065, align 1
  store i8 %1066, ptr %BRANCH_TAKEN, align 1
  %1067 = icmp eq i8 %1066, 0
  %1068 = select i1 %1067, i32 %1063, i32 %1062
  store i32 %1068, ptr %NEXT_PC, align 4
  store ptr %1064, ptr %MEMORY, align 4
  %1069 = load i8, ptr %BRANCH_TAKEN, align 1
  %1070 = icmp eq i8 %1069, 1
  br i1 %1070, label %1023, label %1071

1071:                                             ; preds = %1058
  %1072 = load i32, ptr %NEXT_PC, align 4
  store i32 %1072, ptr %PC, align 4
  %1073 = add i32 %1072, 3
  store i32 %1073, ptr %NEXT_PC, align 4
  %1074 = load i32, ptr %ESI, align 4
  %1075 = load i32, ptr %EAX, align 4
  %1076 = load i32, ptr %DSBASE, align 4
  %1077 = add i32 %1075, 36
  %1078 = add i32 %1077, %1076
  %1079 = load ptr, ptr %MEMORY, align 4
  %1080 = call noundef i32 @__remill_read_memory_32(ptr noundef %1079, i32 noundef %1078) #4
  %1081 = sub i32 %1074, %1080
  %1082 = icmp ult i32 %1074, %1080
  %1083 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1082, i32 noundef %1074, i32 noundef %1080, i32 noundef %1081) #4
  %1084 = zext i1 %1083 to i8
  %1085 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1084, ptr %1085, align 1
  %1086 = trunc i32 %1081 to i8
  %1087 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1086)
  %1088 = and i8 %1087, 1
  %1089 = xor i8 %1088, 1
  %1090 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1089, ptr %1090, align 1
  %1091 = xor i32 %1081, %1074
  %1092 = xor i32 %1091, %1080
  %1093 = trunc i32 %1092 to i8
  %1094 = lshr i8 %1093, 4
  %1095 = and i8 %1094, 1
  %1096 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1095, ptr %1096, align 1
  %1097 = icmp eq i32 %1074, %1080
  %1098 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1097, i32 noundef %1074, i32 noundef %1080, i32 noundef %1081) #4
  %1099 = zext i1 %1098 to i8
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1099, ptr %1100, align 1
  %1101 = icmp slt i32 %1081, 0
  %1102 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1101, i32 noundef %1074, i32 noundef %1080, i32 noundef %1081) #4
  %1103 = zext i1 %1102 to i8
  %1104 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1103, ptr %1104, align 1
  %1105 = xor i32 %1080, %1074
  %1106 = lshr i32 %1105, 31
  %1107 = lshr i32 %1091, 31
  %1108 = add nuw nsw i32 %1107, %1106
  %1109 = icmp eq i32 %1108, 2
  %1110 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1109, i32 noundef %1074, i32 noundef %1080, i32 noundef %1081) #4
  %1111 = zext i1 %1110 to i8
  %1112 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1111, ptr %1112, align 1
  store ptr %1079, ptr %MEMORY, align 4
  br label %1113

1113:                                             ; preds = %1071
  %1114 = load i32, ptr %NEXT_PC, align 4
  store i32 %1114, ptr %PC, align 4
  %1115 = add i32 %1114, 2
  store i32 %1115, ptr %NEXT_PC, align 4
  %1116 = load i32, ptr %NEXT_PC, align 4
  %1117 = add i32 %1116, 15
  %1118 = load i32, ptr %NEXT_PC, align 4
  %1119 = load ptr, ptr %MEMORY, align 4
  %1120 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1121 = load i8, ptr %1120, align 1
  %1122 = icmp ne i8 %1121, 0
  %1123 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1124 = load i8, ptr %1123, align 1
  %1125 = icmp ne i8 %1124, 0
  %1126 = xor i1 %1122, %1125
  %1127 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %1126) #7
  %1128 = zext i1 %1127 to i8
  store i8 %1128, ptr %BRANCH_TAKEN, align 1
  %1129 = select i1 %1127, i32 %1117, i32 %1118
  store i32 %1129, ptr %NEXT_PC, align 4
  store ptr %1119, ptr %MEMORY, align 4
  %1130 = load i8, ptr %BRANCH_TAKEN, align 1
  %1131 = icmp eq i8 %1130, 1
  br i1 %1131, label %1132, label %1023

1132:                                             ; preds = %1171, %1113
  %1133 = load i32, ptr %NEXT_PC, align 4
  store i32 %1133, ptr %PC, align 4
  %1134 = add i32 %1133, 3
  store i32 %1134, ptr %NEXT_PC, align 4
  %1135 = load i32, ptr %EDI, align 4
  %1136 = load i32, ptr %DSBASE, align 4
  %1137 = add i32 %1135, 12
  %1138 = add i32 %1137, %1136
  %1139 = load ptr, ptr %MEMORY, align 4
  %1140 = call noundef i32 @__remill_read_memory_32(ptr noundef %1139, i32 noundef %1138) #4
  store i32 %1140, ptr %EAX, align 4
  store ptr %1139, ptr %MEMORY, align 4
  br label %1208

1141:                                             ; preds = %1023
  %1142 = load i32, ptr %NEXT_PC, align 4
  store i32 %1142, ptr %PC, align 4
  %1143 = add i32 %1142, 2
  store i32 %1143, ptr %NEXT_PC, align 4
  %1144 = load ptr, ptr %MEMORY, align 4
  %1145 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1146 = load i32, ptr %1145, align 8
  %1147 = add i32 %1146, -4
  %1148 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1149 = load i32, ptr %1148, align 8
  %1150 = add i32 %1147, %1149
  %1151 = call noundef ptr @__remill_write_memory_32(ptr noundef %1144, i32 noundef %1150, i32 noundef 16) #4
  store i32 %1147, ptr %1145, align 8
  store ptr %1151, ptr %MEMORY, align 4
  br label %1152

1152:                                             ; preds = %1141
  %1153 = load i32, ptr %NEXT_PC, align 4
  store i32 %1153, ptr %PC, align 4
  %1154 = add i32 %1153, 5
  store i32 %1154, ptr %NEXT_PC, align 4
  %1155 = load i32, ptr %NEXT_PC, align 4
  %1156 = add i32 %1155, 6425236
  %1157 = load i32, ptr %NEXT_PC, align 4
  %1158 = load ptr, ptr %MEMORY, align 4
  %1159 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1160 = load i32, ptr %1159, align 8
  %1161 = add i32 %1160, -4
  %1162 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1163 = load i32, ptr %1162, align 8
  %1164 = add i32 %1161, %1163
  %1165 = call noundef ptr @__remill_write_memory_32(ptr noundef %1158, i32 noundef %1164, i32 noundef %1157) #4
  store i32 %1161, ptr %1159, align 8
  %1166 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1156, ptr %1166, align 8
  store i32 %1156, ptr %NEXT_PC, align 4
  store i32 %1157, ptr %RETURN_PC, align 4
  store ptr %1165, ptr %MEMORY, align 4
  %1167 = load ptr, ptr %MEMORY, align 4
  %1168 = load i32, ptr %PC, align 4
  %1169 = call ptr @sub_a2ac20(ptr %state, i32 %1168, ptr %1167)
  %1170 = load i32, ptr %RETURN_PC, align 4
  store i32 %1170, ptr %NEXT_PC, align 4
  br label %1171

1171:                                             ; preds = %1152
  %1172 = load i32, ptr %NEXT_PC, align 4
  store i32 %1172, ptr %PC, align 4
  %1173 = add i32 %1172, 3
  store i32 %1173, ptr %NEXT_PC, align 4
  %1174 = load i32, ptr %ESP, align 4
  %1175 = load ptr, ptr %MEMORY, align 4
  %1176 = add i32 8, %1174
  store i32 %1176, ptr %ESP, align 4
  %1177 = icmp ult i32 %1176, %1174
  %1178 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1177, i32 noundef %1174, i32 noundef 8, i32 noundef %1176) #4
  %1179 = zext i1 %1178 to i8
  %1180 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1179, ptr %1180, align 1
  %1181 = trunc i32 %1176 to i8
  %1182 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1181)
  %1183 = and i8 %1182, 1
  %1184 = xor i8 %1183, 1
  %1185 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1184, ptr %1185, align 1
  %1186 = xor i32 %1176, %1174
  %1187 = xor i32 %1186, 8
  %1188 = trunc i32 %1187 to i8
  %1189 = lshr i8 %1188, 4
  %1190 = and i8 %1189, 1
  %1191 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1190, ptr %1191, align 1
  %1192 = icmp eq i32 %1176, 0
  %1193 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1192, i32 noundef %1174, i32 noundef 8, i32 noundef %1176) #4
  %1194 = zext i1 %1193 to i8
  %1195 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1194, ptr %1195, align 1
  %1196 = icmp slt i32 %1176, 0
  %1197 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1196, i32 noundef %1174, i32 noundef 8, i32 noundef %1176) #4
  %1198 = zext i1 %1197 to i8
  %1199 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1198, ptr %1199, align 1
  %1200 = lshr i32 %1186, 31
  %1201 = xor i32 %1176, 8
  %1202 = lshr i32 %1201, 31
  %1203 = add nuw nsw i32 %1200, %1202
  %1204 = icmp eq i32 %1203, 2
  %1205 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1204, i32 noundef %1174, i32 noundef 8, i32 noundef %1176) #4
  %1206 = zext i1 %1205 to i8
  %1207 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1206, ptr %1207, align 1
  store ptr %1175, ptr %MEMORY, align 4
  br label %1132

1208:                                             ; preds = %1132
  %1209 = load i32, ptr %NEXT_PC, align 4
  store i32 %1209, ptr %PC, align 4
  %1210 = add i32 %1209, 2
  store i32 %1210, ptr %NEXT_PC, align 4
  %1211 = load i32, ptr %EDI, align 4
  %1212 = load ptr, ptr %MEMORY, align 4
  store i32 %1211, ptr %ECX, align 4
  store ptr %1212, ptr %MEMORY, align 4
  br label %1213

1213:                                             ; preds = %1208
  %1214 = load i32, ptr %NEXT_PC, align 4
  store i32 %1214, ptr %PC, align 4
  %1215 = add i32 %1214, 5
  store i32 %1215, ptr %NEXT_PC, align 4
  %1216 = load i32, ptr %EBP, align 4
  %1217 = load i32, ptr %SSBASE, align 4
  %1218 = sub i32 %1216, 4
  %1219 = add i32 %1218, %1217
  %1220 = load ptr, ptr %MEMORY, align 4
  %1221 = call float @__remill_read_memory_f32(ptr noundef %1220, i32 noundef %1219) #4
  store float %1221, ptr %XMM2, align 1
  %1222 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float 0.000000e+00, ptr %1222, align 1
  %1223 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float 0.000000e+00, ptr %1223, align 1
  %1224 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float 0.000000e+00, ptr %1224, align 1
  store ptr %1220, ptr %MEMORY, align 4
  br label %1225

1225:                                             ; preds = %1213
  %1226 = load i32, ptr %NEXT_PC, align 4
  store i32 %1226, ptr %PC, align 4
  %1227 = add i32 %1226, 1
  store i32 %1227, ptr %NEXT_PC, align 4
  %1228 = load i32, ptr %ESI, align 4
  %1229 = load ptr, ptr %MEMORY, align 4
  %1230 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1231 = load i32, ptr %1230, align 8
  %1232 = add i32 %1231, -4
  %1233 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1234 = load i32, ptr %1233, align 8
  %1235 = add i32 %1232, %1234
  %1236 = call noundef ptr @__remill_write_memory_32(ptr noundef %1229, i32 noundef %1235, i32 noundef %1228) #4
  store i32 %1232, ptr %1230, align 8
  store ptr %1236, ptr %MEMORY, align 4
  br label %1237

1237:                                             ; preds = %1225
  %1238 = load i32, ptr %NEXT_PC, align 4
  store i32 %1238, ptr %PC, align 4
  %1239 = add i32 %1238, 7
  store i32 %1239, ptr %NEXT_PC, align 4
  %1240 = load i32, ptr %EAX, align 4
  %1241 = load i32, ptr %ESI, align 4
  %1242 = load i32, ptr %DSBASE, align 4
  %1243 = mul i32 %1241, 4
  %1244 = add i32 %1240, %1243
  %1245 = add i32 %1244, %1242
  %1246 = load ptr, ptr %MEMORY, align 4
  %1247 = call noundef ptr @__remill_write_memory_32(ptr noundef %1246, i32 noundef %1245, i32 noundef 0) #4
  store ptr %1247, ptr %MEMORY, align 4
  br label %1248

1248:                                             ; preds = %1237
  %1249 = load i32, ptr %NEXT_PC, align 4
  store i32 %1249, ptr %PC, align 4
  %1250 = add i32 %1249, 5
  store i32 %1250, ptr %NEXT_PC, align 4
  %1251 = load i32, ptr %NEXT_PC, align 4
  %1252 = sub i32 %1251, 710
  %1253 = load i32, ptr %NEXT_PC, align 4
  %1254 = load ptr, ptr %MEMORY, align 4
  %1255 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1256 = load i32, ptr %1255, align 8
  %1257 = add i32 %1256, -4
  %1258 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1259 = load i32, ptr %1258, align 8
  %1260 = add i32 %1257, %1259
  %1261 = call noundef ptr @__remill_write_memory_32(ptr noundef %1254, i32 noundef %1260, i32 noundef %1253) #4
  store i32 %1257, ptr %1255, align 8
  %1262 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1252, ptr %1262, align 8
  store i32 %1252, ptr %NEXT_PC, align 4
  store i32 %1253, ptr %RETURN_PC, align 4
  store ptr %1261, ptr %MEMORY, align 4
  %1263 = load ptr, ptr %MEMORY, align 4
  %1264 = load i32, ptr %PC, align 4
  %1265 = call ptr @sub_409ee0(ptr %state, i32 %1264, ptr %1263)
  %1266 = load i32, ptr %RETURN_PC, align 4
  store i32 %1266, ptr %NEXT_PC, align 4
  br label %1267

1267:                                             ; preds = %1248
  %1268 = load i32, ptr %NEXT_PC, align 4
  store i32 %1268, ptr %PC, align 4
  %1269 = add i32 %1268, 3
  store i32 %1269, ptr %NEXT_PC, align 4
  %1270 = load i32, ptr %EDI, align 4
  %1271 = load i32, ptr %DSBASE, align 4
  %1272 = add i32 %1270, 4
  %1273 = add i32 %1272, %1271
  %1274 = load ptr, ptr %MEMORY, align 4
  %1275 = call noundef i32 @__remill_read_memory_32(ptr noundef %1274, i32 noundef %1273) #4
  store i32 %1275, ptr %EAX, align 4
  store ptr %1274, ptr %MEMORY, align 4
  br label %1276

1276:                                             ; preds = %1267
  %1277 = load i32, ptr %NEXT_PC, align 4
  store i32 %1277, ptr %PC, align 4
  %1278 = add i32 %1277, 1
  store i32 %1278, ptr %NEXT_PC, align 4
  %1279 = load i32, ptr %ESI, align 4
  %1280 = load ptr, ptr %MEMORY, align 4
  %1281 = add i32 %1279, 1
  store i32 %1281, ptr %ESI, align 4
  %1282 = trunc i32 %1281 to i8
  %1283 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1282)
  %1284 = and i8 %1283, 1
  %1285 = xor i8 %1284, 1
  %1286 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1285, ptr %1286, align 1
  %1287 = xor i32 %1281, %1279
  %1288 = trunc i32 %1287 to i8
  %1289 = lshr i8 %1288, 4
  %1290 = and i8 %1289, 1
  %1291 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1290, ptr %1291, align 1
  %1292 = icmp eq i32 %1281, 0
  %1293 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1292, i32 noundef %1279, i32 noundef 1, i32 noundef %1281) #4
  %1294 = zext i1 %1293 to i8
  %1295 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1294, ptr %1295, align 1
  %1296 = icmp slt i32 %1281, 0
  %1297 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1296, i32 noundef %1279, i32 noundef 1, i32 noundef %1281) #4
  %1298 = zext i1 %1297 to i8
  %1299 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1298, ptr %1299, align 1
  %1300 = lshr i32 %1287, 31
  %1301 = lshr i32 %1281, 31
  %1302 = add nuw nsw i32 %1300, %1301
  %1303 = icmp eq i32 %1302, 2
  %1304 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1303, i32 noundef %1279, i32 noundef 1, i32 noundef %1281) #4
  %1305 = zext i1 %1304 to i8
  %1306 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1305, ptr %1306, align 1
  store ptr %1280, ptr %MEMORY, align 4
  br label %1307

1307:                                             ; preds = %1276
  %1308 = load i32, ptr %NEXT_PC, align 4
  store i32 %1308, ptr %PC, align 4
  %1309 = add i32 %1308, 3
  store i32 %1309, ptr %NEXT_PC, align 4
  %1310 = load i32, ptr %ESI, align 4
  %1311 = load i32, ptr %EAX, align 4
  %1312 = load i32, ptr %DSBASE, align 4
  %1313 = add i32 %1311, 36
  %1314 = add i32 %1313, %1312
  %1315 = load ptr, ptr %MEMORY, align 4
  %1316 = call noundef i32 @__remill_read_memory_32(ptr noundef %1315, i32 noundef %1314) #4
  %1317 = sub i32 %1310, %1316
  %1318 = icmp ult i32 %1310, %1316
  %1319 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1318, i32 noundef %1310, i32 noundef %1316, i32 noundef %1317) #4
  %1320 = zext i1 %1319 to i8
  %1321 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1320, ptr %1321, align 1
  %1322 = trunc i32 %1317 to i8
  %1323 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1322)
  %1324 = and i8 %1323, 1
  %1325 = xor i8 %1324, 1
  %1326 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1325, ptr %1326, align 1
  %1327 = xor i32 %1317, %1310
  %1328 = xor i32 %1327, %1316
  %1329 = trunc i32 %1328 to i8
  %1330 = lshr i8 %1329, 4
  %1331 = and i8 %1330, 1
  %1332 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1331, ptr %1332, align 1
  %1333 = icmp eq i32 %1310, %1316
  %1334 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1333, i32 noundef %1310, i32 noundef %1316, i32 noundef %1317) #4
  %1335 = zext i1 %1334 to i8
  %1336 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1335, ptr %1336, align 1
  %1337 = icmp slt i32 %1317, 0
  %1338 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1337, i32 noundef %1310, i32 noundef %1316, i32 noundef %1317) #4
  %1339 = zext i1 %1338 to i8
  %1340 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1339, ptr %1340, align 1
  %1341 = xor i32 %1316, %1310
  %1342 = lshr i32 %1341, 31
  %1343 = lshr i32 %1327, 31
  %1344 = add nuw nsw i32 %1343, %1342
  %1345 = icmp eq i32 %1344, 2
  %1346 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1345, i32 noundef %1310, i32 noundef %1316, i32 noundef %1317) #4
  %1347 = zext i1 %1346 to i8
  %1348 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1347, ptr %1348, align 1
  store ptr %1315, ptr %MEMORY, align 4
  br label %1349

1349:                                             ; preds = %1307
  %1350 = load i32, ptr %NEXT_PC, align 4
  store i32 %1350, ptr %PC, align 4
  %1351 = add i32 %1350, 2
  store i32 %1351, ptr %NEXT_PC, align 4
  %1352 = load i32, ptr %NEXT_PC, align 4
  %1353 = sub i32 %1352, 60
  %1354 = load i32, ptr %NEXT_PC, align 4
  %1355 = load ptr, ptr %MEMORY, align 4
  %1356 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1357 = load i8, ptr %1356, align 1
  %1358 = icmp ne i8 %1357, 0
  %1359 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1358) #7
  %1360 = zext i1 %1359 to i8
  store i8 %1360, ptr %BRANCH_TAKEN, align 1
  %1361 = select i1 %1359, i32 %1353, i32 %1354
  store i32 %1361, ptr %NEXT_PC, align 4
  store ptr %1355, ptr %MEMORY, align 4
  %1362 = load i8, ptr %BRANCH_TAKEN, align 1
  %1363 = icmp eq i8 %1362, 1
  br i1 %1363, label %984, label %973

1364:                                             ; preds = %973
  %1365 = load i32, ptr %NEXT_PC, align 4
  store i32 %1365, ptr %PC, align 4
  %1366 = add i32 %1365, 1
  store i32 %1366, ptr %NEXT_PC, align 4
  %1367 = load ptr, ptr %MEMORY, align 4
  %1368 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1369 = load i32, ptr %1368, align 8
  %1370 = add i32 %1369, 4
  store i32 %1370, ptr %1368, align 8
  %1371 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1372 = load i32, ptr %1371, align 8
  %1373 = add i32 %1372, %1369
  %1374 = call noundef i32 @__remill_read_memory_32(ptr noundef %1367, i32 noundef %1373) #4
  store i32 %1374, ptr %ESI, align 4
  store ptr %1367, ptr %MEMORY, align 4
  br label %1375

1375:                                             ; preds = %1364
  %1376 = load i32, ptr %NEXT_PC, align 4
  store i32 %1376, ptr %PC, align 4
  %1377 = add i32 %1376, 2
  store i32 %1377, ptr %NEXT_PC, align 4
  %1378 = load i32, ptr %EBP, align 4
  %1379 = load ptr, ptr %MEMORY, align 4
  store i32 %1378, ptr %ESP, align 4
  store ptr %1379, ptr %MEMORY, align 4
  br label %1380

1380:                                             ; preds = %1375
  %1381 = load i32, ptr %NEXT_PC, align 4
  store i32 %1381, ptr %PC, align 4
  %1382 = add i32 %1381, 1
  store i32 %1382, ptr %NEXT_PC, align 4
  %1383 = load ptr, ptr %MEMORY, align 4
  %1384 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1385 = load i32, ptr %1384, align 8
  %1386 = add i32 %1385, 4
  store i32 %1386, ptr %1384, align 8
  %1387 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1388 = load i32, ptr %1387, align 8
  %1389 = add i32 %1388, %1385
  %1390 = call noundef i32 @__remill_read_memory_32(ptr noundef %1383, i32 noundef %1389) #4
  store i32 %1390, ptr %EBP, align 4
  store ptr %1383, ptr %MEMORY, align 4
  br label %1391

1391:                                             ; preds = %1380
  %1392 = load i32, ptr %NEXT_PC, align 4
  store i32 %1392, ptr %PC, align 4
  %1393 = add i32 %1392, 1
  store i32 %1393, ptr %NEXT_PC, align 4
  %1394 = load ptr, ptr %MEMORY, align 4
  %1395 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1396 = load i32, ptr %1395, align 8
  %1397 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1398 = load i32, ptr %1397, align 8
  %1399 = add i32 %1398, %1396
  %1400 = call noundef i32 @__remill_read_memory_32(ptr noundef %1394, i32 noundef %1399) #4
  %1401 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1400, ptr %1401, align 8
  store i32 %1400, ptr %NEXT_PC, align 4
  %1402 = load i32, ptr %1395, align 8
  %1403 = add i32 %1402, 4
  store i32 %1403, ptr %1395, align 8
  store ptr %1394, ptr %MEMORY, align 4
  %1404 = load i32, ptr %NEXT_PC, align 4
  store i32 %1404, ptr %PC, align 4
  %1405 = load ptr, ptr %MEMORY, align 4
  %1406 = load i32, ptr %PC, align 4
  %1407 = tail call ptr @__remill_function_return(ptr %state, i32 %1406, ptr %1405)
  ret ptr %1407
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_zero(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_sign(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare x86_fp80 @llvm.fabs.f80(x86_fp80) #1

declare dso_local void @__remill_fpu_exception_clear(i32 noundef) #2

declare dso_local i32 @__remill_fpu_exception_test(i32 noundef) #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i32(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i32, i1 immarg) #3

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

declare ptr @sub_409f60(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_slt(i1 noundef zeroext) #2

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

declare ptr @sub_409e60(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_409ee0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nobuiltin nounwind "no-builtins" }
attributes #5 = { memory(none) }
attributes #6 = { nounwind }
attributes #7 = { alwaysinline nobuiltin nounwind "no-builtins" }
