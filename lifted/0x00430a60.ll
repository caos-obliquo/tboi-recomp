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

define ptr @sub_430a60(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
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
  %23 = sub i32 %21, 12
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 12
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 12, i32 noundef %23) #3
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
  %34 = xor i32 %33, 12
  %35 = trunc i32 %34 to i8
  %36 = lshr i8 %35, 4
  %37 = and i8 %36, 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %37, ptr %38, align 1
  %39 = icmp eq i32 %21, 12
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 12, i32 noundef %23) #3
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 12, i32 noundef %23) #3
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 12, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 12, i32 noundef %23) #3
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
  %58 = load i32, ptr %EBX, align 4
  %59 = load ptr, ptr %MEMORY, align 4
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %61 = load i32, ptr %60, align 8
  %62 = add i32 %61, -4
  %63 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %64 = load i32, ptr %63, align 8
  %65 = add i32 %62, %64
  %66 = call noundef ptr @__remill_write_memory_32(ptr noundef %59, i32 noundef %65, i32 noundef %58) #3
  store i32 %62, ptr %60, align 8
  store ptr %66, ptr %MEMORY, align 4
  br label %67

67:                                               ; preds = %55
  %68 = load i32, ptr %NEXT_PC, align 4
  store i32 %68, ptr %PC, align 4
  %69 = add i32 %68, 3
  store i32 %69, ptr %NEXT_PC, align 4
  %70 = load i32, ptr %EBP, align 4
  %71 = load i32, ptr %SSBASE, align 4
  %72 = add i32 %70, 8
  %73 = add i32 %72, %71
  %74 = load ptr, ptr %MEMORY, align 4
  %75 = call noundef i32 @__remill_read_memory_32(ptr noundef %74, i32 noundef %73) #3
  store i32 %75, ptr %EBX, align 4
  store ptr %74, ptr %MEMORY, align 4
  br label %76

76:                                               ; preds = %67
  %77 = load i32, ptr %NEXT_PC, align 4
  store i32 %77, ptr %PC, align 4
  %78 = add i32 %77, 1
  store i32 %78, ptr %NEXT_PC, align 4
  %79 = load i32, ptr %ESI, align 4
  %80 = load ptr, ptr %MEMORY, align 4
  %81 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %82 = load i32, ptr %81, align 8
  %83 = add i32 %82, -4
  %84 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %85 = load i32, ptr %84, align 8
  %86 = add i32 %83, %85
  %87 = call noundef ptr @__remill_write_memory_32(ptr noundef %80, i32 noundef %86, i32 noundef %79) #3
  store i32 %83, ptr %81, align 8
  store ptr %87, ptr %MEMORY, align 4
  br label %88

88:                                               ; preds = %76
  %89 = load i32, ptr %NEXT_PC, align 4
  store i32 %89, ptr %PC, align 4
  %90 = add i32 %89, 2
  store i32 %90, ptr %NEXT_PC, align 4
  %91 = load i32, ptr %ECX, align 4
  %92 = load ptr, ptr %MEMORY, align 4
  store i32 %91, ptr %ESI, align 4
  store ptr %92, ptr %MEMORY, align 4
  br label %93

93:                                               ; preds = %88
  %94 = load i32, ptr %NEXT_PC, align 4
  store i32 %94, ptr %PC, align 4
  %95 = add i32 %94, 1
  store i32 %95, ptr %NEXT_PC, align 4
  %96 = load i32, ptr %EDI, align 4
  %97 = load ptr, ptr %MEMORY, align 4
  %98 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %99 = load i32, ptr %98, align 8
  %100 = add i32 %99, -4
  %101 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %102 = load i32, ptr %101, align 8
  %103 = add i32 %100, %102
  %104 = call noundef ptr @__remill_write_memory_32(ptr noundef %97, i32 noundef %103, i32 noundef %96) #3
  store i32 %100, ptr %98, align 8
  store ptr %104, ptr %MEMORY, align 4
  br label %105

105:                                              ; preds = %93
  %106 = load i32, ptr %NEXT_PC, align 4
  store i32 %106, ptr %PC, align 4
  %107 = add i32 %106, 2
  store i32 %107, ptr %NEXT_PC, align 4
  %108 = load i32, ptr %ESI, align 4
  %109 = load i32, ptr %DSBASE, align 4
  %110 = add i32 %108, %109
  %111 = load ptr, ptr %MEMORY, align 4
  %112 = call noundef i32 @__remill_read_memory_32(ptr noundef %111, i32 noundef %110) #3
  store i32 %112, ptr %EDX, align 4
  store ptr %111, ptr %MEMORY, align 4
  br label %113

113:                                              ; preds = %105
  %114 = load i32, ptr %NEXT_PC, align 4
  store i32 %114, ptr %PC, align 4
  %115 = add i32 %114, 2
  store i32 %115, ptr %NEXT_PC, align 4
  %116 = load i32, ptr %EBX, align 4
  %117 = load i32, ptr %EDX, align 4
  %118 = load ptr, ptr %MEMORY, align 4
  %119 = sub i32 %116, %117
  store i32 %119, ptr %EBX, align 4
  %120 = icmp ult i32 %116, %117
  %121 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %120, i32 noundef %116, i32 noundef %117, i32 noundef %119) #3
  %122 = zext i1 %121 to i8
  %123 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %122, ptr %123, align 1
  %124 = trunc i32 %119 to i8
  %125 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %124)
  %126 = and i8 %125, 1
  %127 = xor i8 %126, 1
  %128 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %127, ptr %128, align 1
  %129 = xor i32 %119, %116
  %130 = xor i32 %129, %117
  %131 = trunc i32 %130 to i8
  %132 = lshr i8 %131, 4
  %133 = and i8 %132, 1
  %134 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %133, ptr %134, align 1
  %135 = icmp eq i32 %116, %117
  %136 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %135, i32 noundef %116, i32 noundef %117, i32 noundef %119) #3
  %137 = zext i1 %136 to i8
  %138 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %137, ptr %138, align 1
  %139 = icmp slt i32 %119, 0
  %140 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %139, i32 noundef %116, i32 noundef %117, i32 noundef %119) #3
  %141 = zext i1 %140 to i8
  %142 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %141, ptr %142, align 1
  %143 = xor i32 %117, %116
  %144 = lshr i32 %143, 31
  %145 = lshr i32 %129, 31
  %146 = add nuw nsw i32 %145, %144
  %147 = icmp eq i32 %146, 2
  %148 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %147, i32 noundef %116, i32 noundef %117, i32 noundef %119) #3
  %149 = zext i1 %148 to i8
  %150 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %149, ptr %150, align 1
  store ptr %118, ptr %MEMORY, align 4
  br label %151

151:                                              ; preds = %113
  %152 = load i32, ptr %NEXT_PC, align 4
  store i32 %152, ptr %PC, align 4
  %153 = add i32 %152, 3
  store i32 %153, ptr %NEXT_PC, align 4
  %154 = load i32, ptr %ESI, align 4
  %155 = load i32, ptr %DSBASE, align 4
  %156 = add i32 %154, 4
  %157 = add i32 %156, %155
  %158 = load ptr, ptr %MEMORY, align 4
  %159 = call noundef i32 @__remill_read_memory_32(ptr noundef %158, i32 noundef %157) #3
  store i32 %159, ptr %EAX, align 4
  store ptr %158, ptr %MEMORY, align 4
  br label %160

160:                                              ; preds = %151
  %161 = load i32, ptr %NEXT_PC, align 4
  store i32 %161, ptr %PC, align 4
  %162 = add i32 %161, 2
  store i32 %162, ptr %NEXT_PC, align 4
  %163 = load i32, ptr %EAX, align 4
  %164 = load i32, ptr %EDX, align 4
  %165 = load ptr, ptr %MEMORY, align 4
  %166 = sub i32 %163, %164
  store i32 %166, ptr %EAX, align 4
  %167 = icmp ult i32 %163, %164
  %168 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %167, i32 noundef %163, i32 noundef %164, i32 noundef %166) #3
  %169 = zext i1 %168 to i8
  %170 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %169, ptr %170, align 1
  %171 = trunc i32 %166 to i8
  %172 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %171)
  %173 = and i8 %172, 1
  %174 = xor i8 %173, 1
  %175 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %174, ptr %175, align 1
  %176 = xor i32 %166, %163
  %177 = xor i32 %176, %164
  %178 = trunc i32 %177 to i8
  %179 = lshr i8 %178, 4
  %180 = and i8 %179, 1
  %181 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %180, ptr %181, align 1
  %182 = icmp eq i32 %163, %164
  %183 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %182, i32 noundef %163, i32 noundef %164, i32 noundef %166) #3
  %184 = zext i1 %183 to i8
  %185 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %184, ptr %185, align 1
  %186 = icmp slt i32 %166, 0
  %187 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %186, i32 noundef %163, i32 noundef %164, i32 noundef %166) #3
  %188 = zext i1 %187 to i8
  %189 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %188, ptr %189, align 1
  %190 = xor i32 %164, %163
  %191 = lshr i32 %190, 31
  %192 = lshr i32 %176, 31
  %193 = add nuw nsw i32 %192, %191
  %194 = icmp eq i32 %193, 2
  %195 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %194, i32 noundef %163, i32 noundef %164, i32 noundef %166) #3
  %196 = zext i1 %195 to i8
  %197 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %196, ptr %197, align 1
  store ptr %165, ptr %MEMORY, align 4
  br label %198

198:                                              ; preds = %160
  %199 = load i32, ptr %NEXT_PC, align 4
  store i32 %199, ptr %PC, align 4
  %200 = add i32 %199, 3
  store i32 %200, ptr %NEXT_PC, align 4
  %201 = load i32, ptr %EBX, align 4
  %202 = load ptr, ptr %MEMORY, align 4
  %203 = ashr i32 %201, 1
  %204 = call zeroext i8 @__remill_undefined_8() #4
  %205 = icmp ne i8 %204, 0
  %206 = zext i1 %205 to i8
  %207 = ashr i32 %203, 1
  store i32 %207, ptr %EBX, align 4
  %208 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %209 = trunc i32 %203 to i8
  %210 = and i8 %209, 1
  store i8 %210, ptr %208, align 1
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %212 = trunc i32 %207 to i8
  %213 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %212)
  %214 = and i8 %213, 1
  %215 = xor i8 %214, 1
  store i8 %215, ptr %211, align 1
  %216 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %217 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %217, ptr %216, align 1
  %218 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %219 = icmp eq i32 %207, 0
  %220 = zext i1 %219 to i8
  store i8 %220, ptr %218, align 1
  %221 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %222 = lshr i32 %207, 31
  %223 = trunc nuw nsw i32 %222 to i8
  store i8 %223, ptr %221, align 1
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %206, ptr %224, align 1
  store ptr %202, ptr %MEMORY, align 4
  br label %225

225:                                              ; preds = %198
  %226 = load i32, ptr %NEXT_PC, align 4
  store i32 %226, ptr %PC, align 4
  %227 = add i32 %226, 3
  store i32 %227, ptr %NEXT_PC, align 4
  %228 = load i32, ptr %EAX, align 4
  %229 = load ptr, ptr %MEMORY, align 4
  %230 = ashr i32 %228, 1
  %231 = call zeroext i8 @__remill_undefined_8() #4
  %232 = icmp ne i8 %231, 0
  %233 = zext i1 %232 to i8
  %234 = ashr i32 %230, 1
  store i32 %234, ptr %EAX, align 4
  %235 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %236 = trunc i32 %230 to i8
  %237 = and i8 %236, 1
  store i8 %237, ptr %235, align 1
  %238 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %239 = trunc i32 %234 to i8
  %240 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %239)
  %241 = and i8 %240, 1
  %242 = xor i8 %241, 1
  store i8 %242, ptr %238, align 1
  %243 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %244 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %244, ptr %243, align 1
  %245 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %246 = icmp eq i32 %234, 0
  %247 = zext i1 %246 to i8
  store i8 %247, ptr %245, align 1
  %248 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %249 = lshr i32 %234, 31
  %250 = trunc nuw nsw i32 %249 to i8
  store i8 %250, ptr %248, align 1
  %251 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %233, ptr %251, align 1
  store ptr %229, ptr %MEMORY, align 4
  br label %252

252:                                              ; preds = %225
  %253 = load i32, ptr %NEXT_PC, align 4
  store i32 %253, ptr %PC, align 4
  %254 = add i32 %253, 5
  store i32 %254, ptr %NEXT_PC, align 4
  %255 = load i32, ptr %EAX, align 4
  %256 = load ptr, ptr %MEMORY, align 4
  %257 = sub i32 %255, 1073741823
  %258 = icmp ult i32 %255, 1073741823
  %259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %258, i32 noundef %255, i32 noundef 1073741823, i32 noundef %257) #3
  %260 = zext i1 %259 to i8
  %261 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %260, ptr %261, align 1
  %262 = trunc i32 %257 to i8
  %263 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %262)
  %264 = and i8 %263, 1
  %265 = xor i8 %264, 1
  %266 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %265, ptr %266, align 1
  %267 = xor i32 %257, %255
  %268 = xor i32 %267, 1073741823
  %269 = trunc i32 %268 to i8
  %270 = lshr i8 %269, 4
  %271 = and i8 %270, 1
  %272 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %271, ptr %272, align 1
  %273 = icmp eq i32 %255, 1073741823
  %274 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %273, i32 noundef %255, i32 noundef 1073741823, i32 noundef %257) #3
  %275 = zext i1 %274 to i8
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %275, ptr %276, align 1
  %277 = icmp slt i32 %257, 0
  %278 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %277, i32 noundef %255, i32 noundef 1073741823, i32 noundef %257) #3
  %279 = zext i1 %278 to i8
  %280 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %279, ptr %280, align 1
  %281 = xor i32 1073741823, %255
  %282 = lshr i32 %281, 31
  %283 = lshr i32 %267, 31
  %284 = add nuw nsw i32 %283, %282
  %285 = icmp eq i32 %284, 2
  %286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %285, i32 noundef %255, i32 noundef 1073741823, i32 noundef %257) #3
  %287 = zext i1 %286 to i8
  %288 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %287, ptr %288, align 1
  store ptr %256, ptr %MEMORY, align 4
  br label %289

289:                                              ; preds = %252
  %290 = load i32, ptr %NEXT_PC, align 4
  store i32 %290, ptr %PC, align 4
  %291 = add i32 %290, 6
  store i32 %291, ptr %NEXT_PC, align 4
  %292 = load i32, ptr %NEXT_PC, align 4
  %293 = add i32 %292, 171
  %294 = load i32, ptr %NEXT_PC, align 4
  %295 = load ptr, ptr %MEMORY, align 4
  %296 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %297 = load i8, ptr %296, align 1
  %298 = icmp ne i8 %297, 0
  %299 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %298) #4
  %300 = zext i1 %299 to i8
  store i8 %300, ptr %BRANCH_TAKEN, align 1
  %301 = select i1 %299, i32 %293, i32 %294
  store i32 %301, ptr %NEXT_PC, align 4
  store ptr %295, ptr %MEMORY, align 4
  %302 = load i8, ptr %BRANCH_TAKEN, align 1
  %303 = icmp eq i8 %302, 1
  br i1 %303, label %304, label %323

304:                                              ; preds = %289
  %305 = load i32, ptr %NEXT_PC, align 4
  store i32 %305, ptr %PC, align 4
  %306 = add i32 %305, 5
  store i32 %306, ptr %NEXT_PC, align 4
  %307 = load i32, ptr %NEXT_PC, align 4
  %308 = sub i32 %307, 105640
  %309 = load i32, ptr %NEXT_PC, align 4
  %310 = load ptr, ptr %MEMORY, align 4
  %311 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %312 = load i32, ptr %311, align 8
  %313 = add i32 %312, -4
  %314 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %315 = load i32, ptr %314, align 8
  %316 = add i32 %313, %315
  %317 = call noundef ptr @__remill_write_memory_32(ptr noundef %310, i32 noundef %316, i32 noundef %309) #3
  store i32 %313, ptr %311, align 8
  %318 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %308, ptr %318, align 8
  store i32 %308, ptr %NEXT_PC, align 4
  store i32 %309, ptr %RETURN_PC, align 4
  store ptr %317, ptr %MEMORY, align 4
  %319 = load ptr, ptr %MEMORY, align 4
  %320 = load i32, ptr %PC, align 4
  %321 = call ptr @sub_416e90(ptr %state, i32 %320, ptr %319)
  %322 = load i32, ptr %RETURN_PC, align 4
  store i32 %322, ptr %NEXT_PC, align 4
  br label %965

323:                                              ; preds = %289
  %324 = load i32, ptr %NEXT_PC, align 4
  store i32 %324, ptr %PC, align 4
  %325 = add i32 %324, 3
  store i32 %325, ptr %NEXT_PC, align 4
  %326 = load i32, ptr %ESI, align 4
  %327 = load i32, ptr %DSBASE, align 4
  %328 = add i32 %326, 8
  %329 = add i32 %328, %327
  %330 = load ptr, ptr %MEMORY, align 4
  %331 = call noundef i32 @__remill_read_memory_32(ptr noundef %330, i32 noundef %329) #3
  store i32 %331, ptr %ECX, align 4
  store ptr %330, ptr %MEMORY, align 4
  br label %332

332:                                              ; preds = %323
  %333 = load i32, ptr %NEXT_PC, align 4
  store i32 %333, ptr %PC, align 4
  %334 = add i32 %333, 3
  store i32 %334, ptr %NEXT_PC, align 4
  %335 = load i32, ptr %EAX, align 4
  %336 = add i32 %335, 1
  %337 = load ptr, ptr %MEMORY, align 4
  store i32 %336, ptr %EDI, align 4
  store ptr %337, ptr %MEMORY, align 4
  br label %338

338:                                              ; preds = %332
  %339 = load i32, ptr %NEXT_PC, align 4
  store i32 %339, ptr %PC, align 4
  %340 = add i32 %339, 2
  store i32 %340, ptr %NEXT_PC, align 4
  %341 = load i32, ptr %ECX, align 4
  %342 = load i32, ptr %EDX, align 4
  %343 = load ptr, ptr %MEMORY, align 4
  %344 = sub i32 %341, %342
  store i32 %344, ptr %ECX, align 4
  %345 = icmp ult i32 %341, %342
  %346 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %345, i32 noundef %341, i32 noundef %342, i32 noundef %344) #3
  %347 = zext i1 %346 to i8
  %348 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %347, ptr %348, align 1
  %349 = trunc i32 %344 to i8
  %350 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %349)
  %351 = and i8 %350, 1
  %352 = xor i8 %351, 1
  %353 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %352, ptr %353, align 1
  %354 = xor i32 %344, %341
  %355 = xor i32 %354, %342
  %356 = trunc i32 %355 to i8
  %357 = lshr i8 %356, 4
  %358 = and i8 %357, 1
  %359 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %358, ptr %359, align 1
  %360 = icmp eq i32 %341, %342
  %361 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %360, i32 noundef %341, i32 noundef %342, i32 noundef %344) #3
  %362 = zext i1 %361 to i8
  %363 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %362, ptr %363, align 1
  %364 = icmp slt i32 %344, 0
  %365 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %364, i32 noundef %341, i32 noundef %342, i32 noundef %344) #3
  %366 = zext i1 %365 to i8
  %367 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %366, ptr %367, align 1
  %368 = xor i32 %342, %341
  %369 = lshr i32 %368, 31
  %370 = lshr i32 %354, 31
  %371 = add nuw nsw i32 %370, %369
  %372 = icmp eq i32 %371, 2
  %373 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %372, i32 noundef %341, i32 noundef %342, i32 noundef %344) #3
  %374 = zext i1 %373 to i8
  %375 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %374, ptr %375, align 1
  store ptr %343, ptr %MEMORY, align 4
  br label %376

376:                                              ; preds = %338
  %377 = load i32, ptr %NEXT_PC, align 4
  store i32 %377, ptr %PC, align 4
  %378 = add i32 %377, 3
  store i32 %378, ptr %NEXT_PC, align 4
  %379 = load i32, ptr %EBP, align 4
  %380 = load i32, ptr %SSBASE, align 4
  %381 = sub i32 %379, 8
  %382 = add i32 %381, %380
  %383 = load i32, ptr %EDI, align 4
  %384 = load ptr, ptr %MEMORY, align 4
  %385 = call noundef ptr @__remill_write_memory_32(ptr noundef %384, i32 noundef %382, i32 noundef %383) #3
  store ptr %385, ptr %MEMORY, align 4
  br label %386

386:                                              ; preds = %376
  %387 = load i32, ptr %NEXT_PC, align 4
  store i32 %387, ptr %PC, align 4
  %388 = add i32 %387, 3
  store i32 %388, ptr %NEXT_PC, align 4
  %389 = load i32, ptr %ECX, align 4
  %390 = load ptr, ptr %MEMORY, align 4
  %391 = ashr i32 %389, 1
  %392 = call zeroext i8 @__remill_undefined_8() #4
  %393 = icmp ne i8 %392, 0
  %394 = zext i1 %393 to i8
  %395 = ashr i32 %391, 1
  store i32 %395, ptr %ECX, align 4
  %396 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %397 = trunc i32 %391 to i8
  %398 = and i8 %397, 1
  store i8 %398, ptr %396, align 1
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %400 = trunc i32 %395 to i8
  %401 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %400)
  %402 = and i8 %401, 1
  %403 = xor i8 %402, 1
  store i8 %403, ptr %399, align 1
  %404 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %405 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %405, ptr %404, align 1
  %406 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %407 = icmp eq i32 %395, 0
  %408 = zext i1 %407 to i8
  store i8 %408, ptr %406, align 1
  %409 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %410 = lshr i32 %395, 31
  %411 = trunc nuw nsw i32 %410 to i8
  store i8 %411, ptr %409, align 1
  %412 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %394, ptr %412, align 1
  store ptr %390, ptr %MEMORY, align 4
  br label %413

413:                                              ; preds = %386
  %414 = load i32, ptr %NEXT_PC, align 4
  store i32 %414, ptr %PC, align 4
  %415 = add i32 %414, 5
  store i32 %415, ptr %NEXT_PC, align 4
  %416 = load ptr, ptr %MEMORY, align 4
  store i32 1073741823, ptr %EAX, align 4
  store ptr %416, ptr %MEMORY, align 4
  br label %417

417:                                              ; preds = %413
  %418 = load i32, ptr %NEXT_PC, align 4
  store i32 %418, ptr %PC, align 4
  %419 = add i32 %418, 2
  store i32 %419, ptr %NEXT_PC, align 4
  %420 = load i32, ptr %ECX, align 4
  %421 = load ptr, ptr %MEMORY, align 4
  store i32 %420, ptr %EDX, align 4
  store ptr %421, ptr %MEMORY, align 4
  br label %422

422:                                              ; preds = %417
  %423 = load i32, ptr %NEXT_PC, align 4
  store i32 %423, ptr %PC, align 4
  %424 = add i32 %423, 2
  store i32 %424, ptr %NEXT_PC, align 4
  %425 = load i32, ptr %EDX, align 4
  %426 = load ptr, ptr %MEMORY, align 4
  %427 = icmp slt i32 %425, 0
  %428 = lshr i32 %425, 1
  store i32 %428, ptr %EDX, align 4
  %429 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %430 = trunc i32 %425 to i8
  %431 = and i8 %430, 1
  store i8 %431, ptr %429, align 1
  %432 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %433 = trunc i32 %428 to i8
  %434 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %433)
  %435 = and i8 %434, 1
  %436 = xor i8 %435, 1
  store i8 %436, ptr %432, align 1
  %437 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %438 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %438, ptr %437, align 1
  %439 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %440 = icmp eq i32 %428, 0
  %441 = zext i1 %440 to i8
  store i8 %441, ptr %439, align 1
  %442 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %442, align 1
  %443 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %444 = zext i1 %427 to i8
  store i8 %444, ptr %443, align 1
  store ptr %426, ptr %MEMORY, align 4
  br label %445

445:                                              ; preds = %422
  %446 = load i32, ptr %NEXT_PC, align 4
  store i32 %446, ptr %PC, align 4
  %447 = add i32 %446, 2
  store i32 %447, ptr %NEXT_PC, align 4
  %448 = load i32, ptr %EAX, align 4
  %449 = load i32, ptr %EDX, align 4
  %450 = load ptr, ptr %MEMORY, align 4
  %451 = sub i32 %448, %449
  store i32 %451, ptr %EAX, align 4
  %452 = icmp ult i32 %448, %449
  %453 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %452, i32 noundef %448, i32 noundef %449, i32 noundef %451) #3
  %454 = zext i1 %453 to i8
  %455 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %454, ptr %455, align 1
  %456 = trunc i32 %451 to i8
  %457 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %456)
  %458 = and i8 %457, 1
  %459 = xor i8 %458, 1
  %460 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %459, ptr %460, align 1
  %461 = xor i32 %451, %448
  %462 = xor i32 %461, %449
  %463 = trunc i32 %462 to i8
  %464 = lshr i8 %463, 4
  %465 = and i8 %464, 1
  %466 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %465, ptr %466, align 1
  %467 = icmp eq i32 %448, %449
  %468 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %467, i32 noundef %448, i32 noundef %449, i32 noundef %451) #3
  %469 = zext i1 %468 to i8
  %470 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %469, ptr %470, align 1
  %471 = icmp slt i32 %451, 0
  %472 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %471, i32 noundef %448, i32 noundef %449, i32 noundef %451) #3
  %473 = zext i1 %472 to i8
  %474 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %473, ptr %474, align 1
  %475 = xor i32 %449, %448
  %476 = lshr i32 %475, 31
  %477 = lshr i32 %461, 31
  %478 = add nuw nsw i32 %477, %476
  %479 = icmp eq i32 %478, 2
  %480 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %479, i32 noundef %448, i32 noundef %449, i32 noundef %451) #3
  %481 = zext i1 %480 to i8
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %481, ptr %482, align 1
  store ptr %450, ptr %MEMORY, align 4
  br label %483

483:                                              ; preds = %445
  %484 = load i32, ptr %NEXT_PC, align 4
  store i32 %484, ptr %PC, align 4
  %485 = add i32 %484, 2
  store i32 %485, ptr %NEXT_PC, align 4
  %486 = load i32, ptr %ECX, align 4
  %487 = load i32, ptr %EAX, align 4
  %488 = load ptr, ptr %MEMORY, align 4
  %489 = sub i32 %486, %487
  %490 = icmp ult i32 %486, %487
  %491 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %490, i32 noundef %486, i32 noundef %487, i32 noundef %489) #3
  %492 = zext i1 %491 to i8
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %492, ptr %493, align 1
  %494 = trunc i32 %489 to i8
  %495 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %494)
  %496 = and i8 %495, 1
  %497 = xor i8 %496, 1
  %498 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %497, ptr %498, align 1
  %499 = xor i32 %489, %486
  %500 = xor i32 %499, %487
  %501 = trunc i32 %500 to i8
  %502 = lshr i8 %501, 4
  %503 = and i8 %502, 1
  %504 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %503, ptr %504, align 1
  %505 = icmp eq i32 %486, %487
  %506 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %505, i32 noundef %486, i32 noundef %487, i32 noundef %489) #3
  %507 = zext i1 %506 to i8
  %508 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %507, ptr %508, align 1
  %509 = icmp slt i32 %489, 0
  %510 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %509, i32 noundef %486, i32 noundef %487, i32 noundef %489) #3
  %511 = zext i1 %510 to i8
  %512 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %511, ptr %512, align 1
  %513 = xor i32 %487, %486
  %514 = lshr i32 %513, 31
  %515 = lshr i32 %499, 31
  %516 = add nuw nsw i32 %515, %514
  %517 = icmp eq i32 %516, 2
  %518 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %517, i32 noundef %486, i32 noundef %487, i32 noundef %489) #3
  %519 = zext i1 %518 to i8
  %520 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %519, ptr %520, align 1
  store ptr %488, ptr %MEMORY, align 4
  br label %521

521:                                              ; preds = %483
  %522 = load i32, ptr %NEXT_PC, align 4
  store i32 %522, ptr %PC, align 4
  %523 = add i32 %522, 2
  store i32 %523, ptr %NEXT_PC, align 4
  %524 = load i32, ptr %NEXT_PC, align 4
  %525 = add i32 %524, 60
  %526 = load i32, ptr %NEXT_PC, align 4
  %527 = load ptr, ptr %MEMORY, align 4
  %528 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %529 = load i8, ptr %528, align 1
  %530 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %531 = load i8, ptr %530, align 1
  %532 = or i8 %531, %529
  %533 = icmp ne i8 %532, 0
  %534 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %533) #4
  %535 = zext i1 %534 to i8
  store i8 %535, ptr %BRANCH_TAKEN, align 1
  %536 = select i1 %534, i32 %525, i32 %526
  store i32 %536, ptr %NEXT_PC, align 4
  store ptr %527, ptr %MEMORY, align 4
  %537 = load i8, ptr %BRANCH_TAKEN, align 1
  %538 = icmp eq i8 %537, 1
  br i1 %538, label %539, label %547

539:                                              ; preds = %521
  %540 = load i32, ptr %NEXT_PC, align 4
  store i32 %540, ptr %PC, align 4
  %541 = add i32 %540, 3
  store i32 %541, ptr %NEXT_PC, align 4
  %542 = load i32, ptr %EDX, align 4
  %543 = load i32, ptr %ECX, align 4
  %544 = mul i32 %543, 1
  %545 = add i32 %542, %544
  %546 = load ptr, ptr %MEMORY, align 4
  store i32 %545, ptr %EAX, align 4
  store ptr %546, ptr %MEMORY, align 4
  br label %861

547:                                              ; preds = %521
  %548 = load i32, ptr %NEXT_PC, align 4
  store i32 %548, ptr %PC, align 4
  %549 = add i32 %548, 5
  store i32 %549, ptr %NEXT_PC, align 4
  %550 = load ptr, ptr %MEMORY, align 4
  store i32 1073741823, ptr %EDI, align 4
  store ptr %550, ptr %MEMORY, align 4
  br label %551

551:                                              ; preds = %984, %547
  %552 = load i32, ptr %NEXT_PC, align 4
  store i32 %552, ptr %PC, align 4
  %553 = add i32 %552, 7
  store i32 %553, ptr %NEXT_PC, align 4
  %554 = load i32, ptr %EDI, align 4
  %555 = mul i32 %554, 4
  %556 = add i32 0, %555
  %557 = load ptr, ptr %MEMORY, align 4
  store i32 %556, ptr %ECX, align 4
  store ptr %557, ptr %MEMORY, align 4
  br label %558

558:                                              ; preds = %551
  %559 = load i32, ptr %NEXT_PC, align 4
  store i32 %559, ptr %PC, align 4
  %560 = add i32 %559, 5
  store i32 %560, ptr %NEXT_PC, align 4
  %561 = load i32, ptr %NEXT_PC, align 4
  %562 = sub i32 %561, 141622
  %563 = load i32, ptr %NEXT_PC, align 4
  %564 = load ptr, ptr %MEMORY, align 4
  %565 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %566 = load i32, ptr %565, align 8
  %567 = add i32 %566, -4
  %568 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %569 = load i32, ptr %568, align 8
  %570 = add i32 %567, %569
  %571 = call noundef ptr @__remill_write_memory_32(ptr noundef %564, i32 noundef %570, i32 noundef %563) #3
  store i32 %567, ptr %565, align 8
  %572 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %562, ptr %572, align 8
  store i32 %562, ptr %NEXT_PC, align 4
  store i32 %563, ptr %RETURN_PC, align 4
  store ptr %571, ptr %MEMORY, align 4
  %573 = load ptr, ptr %MEMORY, align 4
  %574 = load i32, ptr %PC, align 4
  %575 = call ptr @sub_40e180(ptr %state, i32 %574, ptr %573)
  %576 = load i32, ptr %RETURN_PC, align 4
  store i32 %576, ptr %NEXT_PC, align 4
  br label %577

577:                                              ; preds = %558
  %578 = load i32, ptr %NEXT_PC, align 4
  store i32 %578, ptr %PC, align 4
  %579 = add i32 %578, 3
  store i32 %579, ptr %NEXT_PC, align 4
  %580 = load i32, ptr %EBP, align 4
  %581 = load i32, ptr %SSBASE, align 4
  %582 = add i32 %580, 12
  %583 = add i32 %582, %581
  %584 = load ptr, ptr %MEMORY, align 4
  %585 = call noundef i32 @__remill_read_memory_32(ptr noundef %584, i32 noundef %583) #3
  store i32 %585, ptr %ECX, align 4
  store ptr %584, ptr %MEMORY, align 4
  br label %586

586:                                              ; preds = %577
  %587 = load i32, ptr %NEXT_PC, align 4
  store i32 %587, ptr %PC, align 4
  %588 = add i32 %587, 3
  store i32 %588, ptr %NEXT_PC, align 4
  %589 = load i32, ptr %EBP, align 4
  %590 = load i32, ptr %SSBASE, align 4
  %591 = sub i32 %589, 12
  %592 = add i32 %591, %590
  %593 = load i32, ptr %EAX, align 4
  %594 = load ptr, ptr %MEMORY, align 4
  %595 = call noundef ptr @__remill_write_memory_32(ptr noundef %594, i32 noundef %592, i32 noundef %593) #3
  store ptr %595, ptr %MEMORY, align 4
  br label %596

596:                                              ; preds = %586
  %597 = load i32, ptr %NEXT_PC, align 4
  store i32 %597, ptr %PC, align 4
  %598 = add i32 %597, 3
  store i32 %598, ptr %NEXT_PC, align 4
  %599 = load i32, ptr %EAX, align 4
  %600 = load i32, ptr %EBX, align 4
  %601 = mul i32 %600, 4
  %602 = add i32 %599, %601
  %603 = load ptr, ptr %MEMORY, align 4
  store i32 %602, ptr %EDX, align 4
  store ptr %603, ptr %MEMORY, align 4
  br label %604

604:                                              ; preds = %596
  %605 = load i32, ptr %NEXT_PC, align 4
  store i32 %605, ptr %PC, align 4
  %606 = add i32 %605, 3
  store i32 %606, ptr %NEXT_PC, align 4
  %607 = load i32, ptr %EBP, align 4
  %608 = load i32, ptr %SSBASE, align 4
  %609 = add i32 %607, 8
  %610 = add i32 %609, %608
  %611 = load ptr, ptr %MEMORY, align 4
  %612 = call noundef i32 @__remill_read_memory_32(ptr noundef %611, i32 noundef %610) #3
  store i32 %612, ptr %EBX, align 4
  store ptr %611, ptr %MEMORY, align 4
  br label %613

613:                                              ; preds = %604
  %614 = load i32, ptr %NEXT_PC, align 4
  store i32 %614, ptr %PC, align 4
  %615 = add i32 %614, 2
  store i32 %615, ptr %NEXT_PC, align 4
  %616 = load i32, ptr %ECX, align 4
  %617 = load i32, ptr %DSBASE, align 4
  %618 = add i32 %616, %617
  %619 = load ptr, ptr %MEMORY, align 4
  %620 = call noundef i32 @__remill_read_memory_32(ptr noundef %619, i32 noundef %618) #3
  store i32 %620, ptr %ECX, align 4
  store ptr %619, ptr %MEMORY, align 4
  br label %621

621:                                              ; preds = %613
  %622 = load i32, ptr %NEXT_PC, align 4
  store i32 %622, ptr %PC, align 4
  %623 = add i32 %622, 2
  store i32 %623, ptr %NEXT_PC, align 4
  %624 = load i32, ptr %EDX, align 4
  %625 = load i32, ptr %DSBASE, align 4
  %626 = add i32 %624, %625
  %627 = load i32, ptr %ECX, align 4
  %628 = load ptr, ptr %MEMORY, align 4
  %629 = call noundef ptr @__remill_write_memory_32(ptr noundef %628, i32 noundef %626, i32 noundef %627) #3
  store ptr %629, ptr %MEMORY, align 4
  br label %630

630:                                              ; preds = %621
  %631 = load i32, ptr %NEXT_PC, align 4
  store i32 %631, ptr %PC, align 4
  %632 = add i32 %631, 3
  store i32 %632, ptr %NEXT_PC, align 4
  %633 = load i32, ptr %ESI, align 4
  %634 = load i32, ptr %DSBASE, align 4
  %635 = add i32 %633, 4
  %636 = add i32 %635, %634
  %637 = load ptr, ptr %MEMORY, align 4
  %638 = call noundef i32 @__remill_read_memory_32(ptr noundef %637, i32 noundef %636) #3
  store i32 %638, ptr %ECX, align 4
  store ptr %637, ptr %MEMORY, align 4
  br label %639

639:                                              ; preds = %630
  %640 = load i32, ptr %NEXT_PC, align 4
  store i32 %640, ptr %PC, align 4
  %641 = add i32 %640, 3
  store i32 %641, ptr %NEXT_PC, align 4
  %642 = load i32, ptr %EBP, align 4
  %643 = load i32, ptr %SSBASE, align 4
  %644 = sub i32 %642, 4
  %645 = add i32 %644, %643
  %646 = load i32, ptr %EDX, align 4
  %647 = load ptr, ptr %MEMORY, align 4
  %648 = call noundef ptr @__remill_write_memory_32(ptr noundef %647, i32 noundef %645, i32 noundef %646) #3
  store ptr %648, ptr %MEMORY, align 4
  br label %649

649:                                              ; preds = %639
  %650 = load i32, ptr %NEXT_PC, align 4
  store i32 %650, ptr %PC, align 4
  %651 = add i32 %650, 2
  store i32 %651, ptr %NEXT_PC, align 4
  %652 = load i32, ptr %ESI, align 4
  %653 = load i32, ptr %DSBASE, align 4
  %654 = add i32 %652, %653
  %655 = load ptr, ptr %MEMORY, align 4
  %656 = call noundef i32 @__remill_read_memory_32(ptr noundef %655, i32 noundef %654) #3
  store i32 %656, ptr %EDX, align 4
  store ptr %655, ptr %MEMORY, align 4
  br label %657

657:                                              ; preds = %649
  %658 = load i32, ptr %NEXT_PC, align 4
  store i32 %658, ptr %PC, align 4
  %659 = add i32 %658, 2
  store i32 %659, ptr %NEXT_PC, align 4
  %660 = load i32, ptr %EBX, align 4
  %661 = load i32, ptr %ECX, align 4
  %662 = load ptr, ptr %MEMORY, align 4
  %663 = sub i32 %660, %661
  %664 = icmp ult i32 %660, %661
  %665 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %664, i32 noundef %660, i32 noundef %661, i32 noundef %663) #3
  %666 = zext i1 %665 to i8
  %667 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %666, ptr %667, align 1
  %668 = trunc i32 %663 to i8
  %669 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %668)
  %670 = and i8 %669, 1
  %671 = xor i8 %670, 1
  %672 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %671, ptr %672, align 1
  %673 = xor i32 %663, %660
  %674 = xor i32 %673, %661
  %675 = trunc i32 %674 to i8
  %676 = lshr i8 %675, 4
  %677 = and i8 %676, 1
  %678 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %677, ptr %678, align 1
  %679 = icmp eq i32 %660, %661
  %680 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %679, i32 noundef %660, i32 noundef %661, i32 noundef %663) #3
  %681 = zext i1 %680 to i8
  %682 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %681, ptr %682, align 1
  %683 = icmp slt i32 %663, 0
  %684 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %683, i32 noundef %660, i32 noundef %661, i32 noundef %663) #3
  %685 = zext i1 %684 to i8
  %686 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %685, ptr %686, align 1
  %687 = xor i32 %661, %660
  %688 = lshr i32 %687, 31
  %689 = lshr i32 %673, 31
  %690 = add nuw nsw i32 %689, %688
  %691 = icmp eq i32 %690, 2
  %692 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %691, i32 noundef %660, i32 noundef %661, i32 noundef %663) #3
  %693 = zext i1 %692 to i8
  %694 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %693, ptr %694, align 1
  store ptr %662, ptr %MEMORY, align 4
  br label %695

695:                                              ; preds = %657
  %696 = load i32, ptr %NEXT_PC, align 4
  store i32 %696, ptr %PC, align 4
  %697 = add i32 %696, 2
  store i32 %697, ptr %NEXT_PC, align 4
  %698 = load i32, ptr %NEXT_PC, align 4
  %699 = add i32 %698, 33
  %700 = load i32, ptr %NEXT_PC, align 4
  %701 = load ptr, ptr %MEMORY, align 4
  %702 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %703 = load i8, ptr %702, align 1
  %704 = icmp eq i8 %703, 0
  %705 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %704) #4
  %706 = zext i1 %705 to i8
  store i8 %706, ptr %BRANCH_TAKEN, align 1
  %707 = select i1 %705, i32 %699, i32 %700
  store i32 %707, ptr %NEXT_PC, align 4
  store ptr %701, ptr %MEMORY, align 4
  %708 = load i8, ptr %BRANCH_TAKEN, align 1
  %709 = icmp eq i8 %708, 1
  br i1 %709, label %710, label %715

710:                                              ; preds = %695
  %711 = load i32, ptr %NEXT_PC, align 4
  store i32 %711, ptr %PC, align 4
  %712 = add i32 %711, 2
  store i32 %712, ptr %NEXT_PC, align 4
  %713 = load i32, ptr %EBX, align 4
  %714 = load ptr, ptr %MEMORY, align 4
  store i32 %713, ptr %EAX, align 4
  store ptr %714, ptr %MEMORY, align 4
  br label %991

715:                                              ; preds = %695
  %716 = load i32, ptr %NEXT_PC, align 4
  store i32 %716, ptr %PC, align 4
  %717 = add i32 %716, 2
  store i32 %717, ptr %NEXT_PC, align 4
  %718 = load i32, ptr %ECX, align 4
  %719 = load i32, ptr %EDX, align 4
  %720 = load ptr, ptr %MEMORY, align 4
  %721 = sub i32 %718, %719
  store i32 %721, ptr %ECX, align 4
  %722 = icmp ult i32 %718, %719
  %723 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %722, i32 noundef %718, i32 noundef %719, i32 noundef %721) #3
  %724 = zext i1 %723 to i8
  %725 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %724, ptr %725, align 1
  %726 = trunc i32 %721 to i8
  %727 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %726)
  %728 = and i8 %727, 1
  %729 = xor i8 %728, 1
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %729, ptr %730, align 1
  %731 = xor i32 %721, %718
  %732 = xor i32 %731, %719
  %733 = trunc i32 %732 to i8
  %734 = lshr i8 %733, 4
  %735 = and i8 %734, 1
  %736 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %735, ptr %736, align 1
  %737 = icmp eq i32 %718, %719
  %738 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %737, i32 noundef %718, i32 noundef %719, i32 noundef %721) #3
  %739 = zext i1 %738 to i8
  %740 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %739, ptr %740, align 1
  %741 = icmp slt i32 %721, 0
  %742 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %741, i32 noundef %718, i32 noundef %719, i32 noundef %721) #3
  %743 = zext i1 %742 to i8
  %744 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %743, ptr %744, align 1
  %745 = xor i32 %719, %718
  %746 = lshr i32 %745, 31
  %747 = lshr i32 %731, 31
  %748 = add nuw nsw i32 %747, %746
  %749 = icmp eq i32 %748, 2
  %750 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %749, i32 noundef %718, i32 noundef %719, i32 noundef %721) #3
  %751 = zext i1 %750 to i8
  %752 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %751, ptr %752, align 1
  store ptr %720, ptr %MEMORY, align 4
  br label %753

753:                                              ; preds = %715
  %754 = load i32, ptr %NEXT_PC, align 4
  store i32 %754, ptr %PC, align 4
  %755 = add i32 %754, 1
  store i32 %755, ptr %NEXT_PC, align 4
  %756 = load i32, ptr %ECX, align 4
  %757 = load ptr, ptr %MEMORY, align 4
  %758 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %759 = load i32, ptr %758, align 8
  %760 = add i32 %759, -4
  %761 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %762 = load i32, ptr %761, align 8
  %763 = add i32 %760, %762
  %764 = call noundef ptr @__remill_write_memory_32(ptr noundef %757, i32 noundef %763, i32 noundef %756) #3
  store i32 %760, ptr %758, align 8
  store ptr %764, ptr %MEMORY, align 4
  br label %765

765:                                              ; preds = %753
  %766 = load i32, ptr %NEXT_PC, align 4
  store i32 %766, ptr %PC, align 4
  %767 = add i32 %766, 1
  store i32 %767, ptr %NEXT_PC, align 4
  %768 = load i32, ptr %EDX, align 4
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
  %779 = add i32 %778, 1
  store i32 %779, ptr %NEXT_PC, align 4
  %780 = load i32, ptr %EAX, align 4
  %781 = load ptr, ptr %MEMORY, align 4
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %783 = load i32, ptr %782, align 8
  %784 = add i32 %783, -4
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %786 = load i32, ptr %785, align 8
  %787 = add i32 %784, %786
  %788 = call noundef ptr @__remill_write_memory_32(ptr noundef %781, i32 noundef %787, i32 noundef %780) #3
  store i32 %784, ptr %782, align 8
  store ptr %788, ptr %MEMORY, align 4
  br label %789

789:                                              ; preds = %777
  %790 = load i32, ptr %NEXT_PC, align 4
  store i32 %790, ptr %PC, align 4
  %791 = add i32 %790, 5
  store i32 %791, ptr %NEXT_PC, align 4
  %792 = load i32, ptr %NEXT_PC, align 4
  %793 = add i32 %792, 7212353
  %794 = load i32, ptr %NEXT_PC, align 4
  %795 = load ptr, ptr %MEMORY, align 4
  %796 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %797 = load i32, ptr %796, align 8
  %798 = add i32 %797, -4
  %799 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %800 = load i32, ptr %799, align 8
  %801 = add i32 %798, %800
  %802 = call noundef ptr @__remill_write_memory_32(ptr noundef %795, i32 noundef %801, i32 noundef %794) #3
  store i32 %798, ptr %796, align 8
  %803 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %793, ptr %803, align 8
  store i32 %793, ptr %NEXT_PC, align 4
  store i32 %794, ptr %RETURN_PC, align 4
  store ptr %802, ptr %MEMORY, align 4
  %804 = load ptr, ptr %MEMORY, align 4
  %805 = load i32, ptr %PC, align 4
  %806 = call ptr @sub_b1181d(ptr %state, i32 %805, ptr %804)
  %807 = load i32, ptr %RETURN_PC, align 4
  store i32 %807, ptr %NEXT_PC, align 4
  br label %808

808:                                              ; preds = %789
  %809 = load i32, ptr %NEXT_PC, align 4
  store i32 %809, ptr %PC, align 4
  %810 = add i32 %809, 3
  store i32 %810, ptr %NEXT_PC, align 4
  %811 = load i32, ptr %EBP, align 4
  %812 = load i32, ptr %SSBASE, align 4
  %813 = sub i32 %811, 4
  %814 = add i32 %813, %812
  %815 = load ptr, ptr %MEMORY, align 4
  %816 = call noundef i32 @__remill_read_memory_32(ptr noundef %815, i32 noundef %814) #3
  store i32 %816, ptr %EBX, align 4
  store ptr %815, ptr %MEMORY, align 4
  br label %817

817:                                              ; preds = %808
  %818 = load i32, ptr %NEXT_PC, align 4
  store i32 %818, ptr %PC, align 4
  %819 = add i32 %818, 2
  store i32 %819, ptr %NEXT_PC, align 4
  %820 = load i32, ptr %NEXT_PC, align 4
  %821 = add i32 %820, 54
  %822 = load ptr, ptr %MEMORY, align 4
  %823 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %821, ptr %823, align 8
  store i32 %821, ptr %NEXT_PC, align 4
  store ptr %822, ptr %MEMORY, align 4
  br label %824

824:                                              ; preds = %1223, %817
  %825 = load i32, ptr %NEXT_PC, align 4
  store i32 %825, ptr %PC, align 4
  %826 = add i32 %825, 3
  store i32 %826, ptr %NEXT_PC, align 4
  %827 = load i32, ptr %ESP, align 4
  %828 = load ptr, ptr %MEMORY, align 4
  %829 = add i32 12, %827
  store i32 %829, ptr %ESP, align 4
  %830 = icmp ult i32 %829, %827
  %831 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %830, i32 noundef %827, i32 noundef 12, i32 noundef %829) #3
  %832 = zext i1 %831 to i8
  %833 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %832, ptr %833, align 1
  %834 = trunc i32 %829 to i8
  %835 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %834)
  %836 = and i8 %835, 1
  %837 = xor i8 %836, 1
  %838 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %837, ptr %838, align 1
  %839 = xor i32 %829, %827
  %840 = xor i32 %839, 12
  %841 = trunc i32 %840 to i8
  %842 = lshr i8 %841, 4
  %843 = and i8 %842, 1
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %843, ptr %844, align 1
  %845 = icmp eq i32 %829, 0
  %846 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %845, i32 noundef %827, i32 noundef 12, i32 noundef %829) #3
  %847 = zext i1 %846 to i8
  %848 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %847, ptr %848, align 1
  %849 = icmp slt i32 %829, 0
  %850 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %849, i32 noundef %827, i32 noundef 12, i32 noundef %829) #3
  %851 = zext i1 %850 to i8
  %852 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %851, ptr %852, align 1
  %853 = lshr i32 %839, 31
  %854 = xor i32 %829, 12
  %855 = lshr i32 %854, 31
  %856 = add nuw nsw i32 %853, %855
  %857 = icmp eq i32 %856, 2
  %858 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %857, i32 noundef %827, i32 noundef 12, i32 noundef %829) #3
  %859 = zext i1 %858 to i8
  %860 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %859, ptr %860, align 1
  store ptr %828, ptr %MEMORY, align 4
  br label %1242

861:                                              ; preds = %539
  %862 = load i32, ptr %NEXT_PC, align 4
  store i32 %862, ptr %PC, align 4
  %863 = add i32 %862, 2
  store i32 %863, ptr %NEXT_PC, align 4
  %864 = load i32, ptr %EAX, align 4
  %865 = load i32, ptr %EDI, align 4
  %866 = load ptr, ptr %MEMORY, align 4
  %867 = sub i32 %864, %865
  %868 = icmp ult i32 %864, %865
  %869 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %868, i32 noundef %864, i32 noundef %865, i32 noundef %867) #3
  %870 = zext i1 %869 to i8
  %871 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %870, ptr %871, align 1
  %872 = trunc i32 %867 to i8
  %873 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %872)
  %874 = and i8 %873, 1
  %875 = xor i8 %874, 1
  %876 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %875, ptr %876, align 1
  %877 = xor i32 %867, %864
  %878 = xor i32 %877, %865
  %879 = trunc i32 %878 to i8
  %880 = lshr i8 %879, 4
  %881 = and i8 %880, 1
  %882 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %881, ptr %882, align 1
  %883 = icmp eq i32 %864, %865
  %884 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %883, i32 noundef %864, i32 noundef %865, i32 noundef %867) #3
  %885 = zext i1 %884 to i8
  %886 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %885, ptr %886, align 1
  %887 = icmp slt i32 %867, 0
  %888 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %887, i32 noundef %864, i32 noundef %865, i32 noundef %867) #3
  %889 = zext i1 %888 to i8
  %890 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %889, ptr %890, align 1
  %891 = xor i32 %865, %864
  %892 = lshr i32 %891, 31
  %893 = lshr i32 %877, 31
  %894 = add nuw nsw i32 %893, %892
  %895 = icmp eq i32 %894, 2
  %896 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %895, i32 noundef %864, i32 noundef %865, i32 noundef %867) #3
  %897 = zext i1 %896 to i8
  %898 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %897, ptr %898, align 1
  store ptr %866, ptr %MEMORY, align 4
  br label %899

899:                                              ; preds = %861
  %900 = load i32, ptr %NEXT_PC, align 4
  store i32 %900, ptr %PC, align 4
  %901 = add i32 %900, 3
  store i32 %901, ptr %NEXT_PC, align 4
  %902 = load i32, ptr %EAX, align 4
  %903 = load ptr, ptr %MEMORY, align 4
  %904 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %905 = load i8, ptr %904, align 1
  %906 = icmp eq i8 %905, 0
  %907 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %906) #4
  %908 = load i32, ptr %EDI, align 4
  %909 = select i1 %907, i32 %902, i32 %908
  store i32 %909, ptr %EDI, align 4
  store ptr %903, ptr %MEMORY, align 4
  br label %910

910:                                              ; preds = %899
  %911 = load i32, ptr %NEXT_PC, align 4
  store i32 %911, ptr %PC, align 4
  %912 = add i32 %911, 6
  store i32 %912, ptr %NEXT_PC, align 4
  %913 = load i32, ptr %EDI, align 4
  %914 = load ptr, ptr %MEMORY, align 4
  %915 = sub i32 %913, 1073741823
  %916 = icmp ult i32 %913, 1073741823
  %917 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %916, i32 noundef %913, i32 noundef 1073741823, i32 noundef %915) #3
  %918 = zext i1 %917 to i8
  %919 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %918, ptr %919, align 1
  %920 = trunc i32 %915 to i8
  %921 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %920)
  %922 = and i8 %921, 1
  %923 = xor i8 %922, 1
  %924 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %923, ptr %924, align 1
  %925 = xor i32 %915, %913
  %926 = xor i32 %925, 1073741823
  %927 = trunc i32 %926 to i8
  %928 = lshr i8 %927, 4
  %929 = and i8 %928, 1
  %930 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %929, ptr %930, align 1
  %931 = icmp eq i32 %913, 1073741823
  %932 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %931, i32 noundef %913, i32 noundef 1073741823, i32 noundef %915) #3
  %933 = zext i1 %932 to i8
  %934 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %933, ptr %934, align 1
  %935 = icmp slt i32 %915, 0
  %936 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %935, i32 noundef %913, i32 noundef 1073741823, i32 noundef %915) #3
  %937 = zext i1 %936 to i8
  %938 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %937, ptr %938, align 1
  %939 = xor i32 1073741823, %913
  %940 = lshr i32 %939, 31
  %941 = lshr i32 %925, 31
  %942 = add nuw nsw i32 %941, %940
  %943 = icmp eq i32 %942, 2
  %944 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %943, i32 noundef %913, i32 noundef 1073741823, i32 noundef %915) #3
  %945 = zext i1 %944 to i8
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %945, ptr %946, align 1
  store ptr %914, ptr %MEMORY, align 4
  br label %947

947:                                              ; preds = %910
  %948 = load i32, ptr %NEXT_PC, align 4
  store i32 %948, ptr %PC, align 4
  %949 = add i32 %948, 2
  store i32 %949, ptr %NEXT_PC, align 4
  %950 = load i32, ptr %NEXT_PC, align 4
  %951 = add i32 %950, 71
  %952 = load i32, ptr %NEXT_PC, align 4
  %953 = load ptr, ptr %MEMORY, align 4
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %955 = load i8, ptr %954, align 1
  %956 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %957 = load i8, ptr %956, align 1
  %958 = or i8 %957, %955
  %959 = icmp eq i8 %958, 0
  %960 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %959) #4
  %961 = zext i1 %960 to i8
  store i8 %961, ptr %BRANCH_TAKEN, align 1
  %962 = select i1 %960, i32 %951, i32 %952
  store i32 %962, ptr %NEXT_PC, align 4
  store ptr %953, ptr %MEMORY, align 4
  %963 = load i8, ptr %BRANCH_TAKEN, align 1
  %964 = icmp eq i8 %963, 1
  br i1 %964, label %965, label %984

965:                                              ; preds = %947, %304
  %966 = load i32, ptr %NEXT_PC, align 4
  store i32 %966, ptr %PC, align 4
  %967 = add i32 %966, 5
  store i32 %967, ptr %NEXT_PC, align 4
  %968 = load i32, ptr %NEXT_PC, align 4
  %969 = sub i32 %968, 141789
  %970 = load i32, ptr %NEXT_PC, align 4
  %971 = load ptr, ptr %MEMORY, align 4
  %972 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %973 = load i32, ptr %972, align 8
  %974 = add i32 %973, -4
  %975 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %976 = load i32, ptr %975, align 8
  %977 = add i32 %974, %976
  %978 = call noundef ptr @__remill_write_memory_32(ptr noundef %971, i32 noundef %977, i32 noundef %970) #3
  store i32 %974, ptr %972, align 8
  %979 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %969, ptr %979, align 8
  store i32 %969, ptr %NEXT_PC, align 4
  store i32 %970, ptr %RETURN_PC, align 4
  store ptr %978, ptr %MEMORY, align 4
  %980 = load ptr, ptr %MEMORY, align 4
  %981 = load i32, ptr %PC, align 4
  %982 = call ptr @sub_40e160(ptr %state, i32 %981, ptr %980)
  %983 = load i32, ptr %RETURN_PC, align 4
  store i32 %983, ptr %NEXT_PC, align 4
  br label %1381

984:                                              ; preds = %947
  %985 = load i32, ptr %NEXT_PC, align 4
  store i32 %985, ptr %PC, align 4
  %986 = add i32 %985, 2
  store i32 %986, ptr %NEXT_PC, align 4
  %987 = load i32, ptr %NEXT_PC, align 4
  %988 = sub i32 %987, 73
  %989 = load ptr, ptr %MEMORY, align 4
  %990 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %988, ptr %990, align 8
  store i32 %988, ptr %NEXT_PC, align 4
  store ptr %989, ptr %MEMORY, align 4
  br label %551

991:                                              ; preds = %710
  %992 = load i32, ptr %NEXT_PC, align 4
  store i32 %992, ptr %PC, align 4
  %993 = add i32 %992, 2
  store i32 %993, ptr %NEXT_PC, align 4
  %994 = load i32, ptr %EAX, align 4
  %995 = load i32, ptr %EDX, align 4
  %996 = load ptr, ptr %MEMORY, align 4
  %997 = sub i32 %994, %995
  store i32 %997, ptr %EAX, align 4
  %998 = icmp ult i32 %994, %995
  %999 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %998, i32 noundef %994, i32 noundef %995, i32 noundef %997) #3
  %1000 = zext i1 %999 to i8
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1000, ptr %1001, align 1
  %1002 = trunc i32 %997 to i8
  %1003 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1002)
  %1004 = and i8 %1003, 1
  %1005 = xor i8 %1004, 1
  %1006 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1005, ptr %1006, align 1
  %1007 = xor i32 %997, %994
  %1008 = xor i32 %1007, %995
  %1009 = trunc i32 %1008 to i8
  %1010 = lshr i8 %1009, 4
  %1011 = and i8 %1010, 1
  %1012 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1011, ptr %1012, align 1
  %1013 = icmp eq i32 %994, %995
  %1014 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1013, i32 noundef %994, i32 noundef %995, i32 noundef %997) #3
  %1015 = zext i1 %1014 to i8
  %1016 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1015, ptr %1016, align 1
  %1017 = icmp slt i32 %997, 0
  %1018 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1017, i32 noundef %994, i32 noundef %995, i32 noundef %997) #3
  %1019 = zext i1 %1018 to i8
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1019, ptr %1020, align 1
  %1021 = xor i32 %995, %994
  %1022 = lshr i32 %1021, 31
  %1023 = lshr i32 %1007, 31
  %1024 = add nuw nsw i32 %1023, %1022
  %1025 = icmp eq i32 %1024, 2
  %1026 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1025, i32 noundef %994, i32 noundef %995, i32 noundef %997) #3
  %1027 = zext i1 %1026 to i8
  %1028 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1027, ptr %1028, align 1
  store ptr %996, ptr %MEMORY, align 4
  br label %1029

1029:                                             ; preds = %991
  %1030 = load i32, ptr %NEXT_PC, align 4
  store i32 %1030, ptr %PC, align 4
  %1031 = add i32 %1030, 1
  store i32 %1031, ptr %NEXT_PC, align 4
  %1032 = load i32, ptr %EAX, align 4
  %1033 = load ptr, ptr %MEMORY, align 4
  %1034 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1035 = load i32, ptr %1034, align 8
  %1036 = add i32 %1035, -4
  %1037 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1038 = load i32, ptr %1037, align 8
  %1039 = add i32 %1036, %1038
  %1040 = call noundef ptr @__remill_write_memory_32(ptr noundef %1033, i32 noundef %1039, i32 noundef %1032) #3
  store i32 %1036, ptr %1034, align 8
  store ptr %1040, ptr %MEMORY, align 4
  br label %1041

1041:                                             ; preds = %1029
  %1042 = load i32, ptr %NEXT_PC, align 4
  store i32 %1042, ptr %PC, align 4
  %1043 = add i32 %1042, 1
  store i32 %1043, ptr %NEXT_PC, align 4
  %1044 = load i32, ptr %EDX, align 4
  %1045 = load ptr, ptr %MEMORY, align 4
  %1046 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1047 = load i32, ptr %1046, align 8
  %1048 = add i32 %1047, -4
  %1049 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1050 = load i32, ptr %1049, align 8
  %1051 = add i32 %1048, %1050
  %1052 = call noundef ptr @__remill_write_memory_32(ptr noundef %1045, i32 noundef %1051, i32 noundef %1044) #3
  store i32 %1048, ptr %1046, align 8
  store ptr %1052, ptr %MEMORY, align 4
  br label %1053

1053:                                             ; preds = %1041
  %1054 = load i32, ptr %NEXT_PC, align 4
  store i32 %1054, ptr %PC, align 4
  %1055 = add i32 %1054, 3
  store i32 %1055, ptr %NEXT_PC, align 4
  %1056 = load i32, ptr %EBP, align 4
  %1057 = load i32, ptr %SSBASE, align 4
  %1058 = sub i32 %1056, 12
  %1059 = add i32 %1058, %1057
  %1060 = load ptr, ptr %MEMORY, align 4
  %1061 = call noundef i32 @__remill_read_memory_32(ptr noundef %1060, i32 noundef %1059) #3
  %1062 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1063 = load i32, ptr %1062, align 8
  %1064 = add i32 %1063, -4
  %1065 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1066 = load i32, ptr %1065, align 8
  %1067 = add i32 %1064, %1066
  %1068 = call noundef ptr @__remill_write_memory_32(ptr noundef %1060, i32 noundef %1067, i32 noundef %1061) #3
  store i32 %1064, ptr %1062, align 8
  store ptr %1068, ptr %MEMORY, align 4
  br label %1069

1069:                                             ; preds = %1053
  %1070 = load i32, ptr %NEXT_PC, align 4
  store i32 %1070, ptr %PC, align 4
  %1071 = add i32 %1070, 5
  store i32 %1071, ptr %NEXT_PC, align 4
  %1072 = load i32, ptr %NEXT_PC, align 4
  %1073 = add i32 %1072, 7212316
  %1074 = load i32, ptr %NEXT_PC, align 4
  %1075 = load ptr, ptr %MEMORY, align 4
  %1076 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1077 = load i32, ptr %1076, align 8
  %1078 = add i32 %1077, -4
  %1079 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1080 = load i32, ptr %1079, align 8
  %1081 = add i32 %1078, %1080
  %1082 = call noundef ptr @__remill_write_memory_32(ptr noundef %1075, i32 noundef %1081, i32 noundef %1074) #3
  store i32 %1078, ptr %1076, align 8
  %1083 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1073, ptr %1083, align 8
  store i32 %1073, ptr %NEXT_PC, align 4
  store i32 %1074, ptr %RETURN_PC, align 4
  store ptr %1082, ptr %MEMORY, align 4
  %1084 = load ptr, ptr %MEMORY, align 4
  %1085 = load i32, ptr %PC, align 4
  %1086 = call ptr @sub_b1181d(ptr %state, i32 %1085, ptr %1084)
  %1087 = load i32, ptr %RETURN_PC, align 4
  store i32 %1087, ptr %NEXT_PC, align 4
  br label %1088

1088:                                             ; preds = %1069
  %1089 = load i32, ptr %NEXT_PC, align 4
  store i32 %1089, ptr %PC, align 4
  %1090 = add i32 %1089, 3
  store i32 %1090, ptr %NEXT_PC, align 4
  %1091 = load i32, ptr %ESI, align 4
  %1092 = load i32, ptr %DSBASE, align 4
  %1093 = add i32 %1091, 4
  %1094 = add i32 %1093, %1092
  %1095 = load ptr, ptr %MEMORY, align 4
  %1096 = call noundef i32 @__remill_read_memory_32(ptr noundef %1095, i32 noundef %1094) #3
  store i32 %1096, ptr %EAX, align 4
  store ptr %1095, ptr %MEMORY, align 4
  br label %1097

1097:                                             ; preds = %1088
  %1098 = load i32, ptr %NEXT_PC, align 4
  store i32 %1098, ptr %PC, align 4
  %1099 = add i32 %1098, 3
  store i32 %1099, ptr %NEXT_PC, align 4
  %1100 = load i32, ptr %ESP, align 4
  %1101 = load ptr, ptr %MEMORY, align 4
  %1102 = add i32 12, %1100
  store i32 %1102, ptr %ESP, align 4
  %1103 = icmp ult i32 %1102, %1100
  %1104 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1103, i32 noundef %1100, i32 noundef 12, i32 noundef %1102) #3
  %1105 = zext i1 %1104 to i8
  %1106 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1105, ptr %1106, align 1
  %1107 = trunc i32 %1102 to i8
  %1108 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1107)
  %1109 = and i8 %1108, 1
  %1110 = xor i8 %1109, 1
  %1111 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1110, ptr %1111, align 1
  %1112 = xor i32 %1102, %1100
  %1113 = xor i32 %1112, 12
  %1114 = trunc i32 %1113 to i8
  %1115 = lshr i8 %1114, 4
  %1116 = and i8 %1115, 1
  %1117 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1116, ptr %1117, align 1
  %1118 = icmp eq i32 %1102, 0
  %1119 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1118, i32 noundef %1100, i32 noundef 12, i32 noundef %1102) #3
  %1120 = zext i1 %1119 to i8
  %1121 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1120, ptr %1121, align 1
  %1122 = icmp slt i32 %1102, 0
  %1123 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1122, i32 noundef %1100, i32 noundef 12, i32 noundef %1102) #3
  %1124 = zext i1 %1123 to i8
  %1125 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1124, ptr %1125, align 1
  %1126 = lshr i32 %1112, 31
  %1127 = xor i32 %1102, 12
  %1128 = lshr i32 %1127, 31
  %1129 = add nuw nsw i32 %1126, %1128
  %1130 = icmp eq i32 %1129, 2
  %1131 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1130, i32 noundef %1100, i32 noundef 12, i32 noundef %1102) #3
  %1132 = zext i1 %1131 to i8
  %1133 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1132, ptr %1133, align 1
  store ptr %1101, ptr %MEMORY, align 4
  br label %1134

1134:                                             ; preds = %1097
  %1135 = load i32, ptr %NEXT_PC, align 4
  store i32 %1135, ptr %PC, align 4
  %1136 = add i32 %1135, 2
  store i32 %1136, ptr %NEXT_PC, align 4
  %1137 = load i32, ptr %EAX, align 4
  %1138 = load i32, ptr %EBX, align 4
  %1139 = load ptr, ptr %MEMORY, align 4
  %1140 = sub i32 %1137, %1138
  store i32 %1140, ptr %EAX, align 4
  %1141 = icmp ult i32 %1137, %1138
  %1142 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1141, i32 noundef %1137, i32 noundef %1138, i32 noundef %1140) #3
  %1143 = zext i1 %1142 to i8
  %1144 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1143, ptr %1144, align 1
  %1145 = trunc i32 %1140 to i8
  %1146 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1145)
  %1147 = and i8 %1146, 1
  %1148 = xor i8 %1147, 1
  %1149 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1148, ptr %1149, align 1
  %1150 = xor i32 %1140, %1137
  %1151 = xor i32 %1150, %1138
  %1152 = trunc i32 %1151 to i8
  %1153 = lshr i8 %1152, 4
  %1154 = and i8 %1153, 1
  %1155 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1154, ptr %1155, align 1
  %1156 = icmp eq i32 %1137, %1138
  %1157 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1156, i32 noundef %1137, i32 noundef %1138, i32 noundef %1140) #3
  %1158 = zext i1 %1157 to i8
  %1159 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1158, ptr %1159, align 1
  %1160 = icmp slt i32 %1140, 0
  %1161 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1160, i32 noundef %1137, i32 noundef %1138, i32 noundef %1140) #3
  %1162 = zext i1 %1161 to i8
  %1163 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1162, ptr %1163, align 1
  %1164 = xor i32 %1138, %1137
  %1165 = lshr i32 %1164, 31
  %1166 = lshr i32 %1150, 31
  %1167 = add nuw nsw i32 %1166, %1165
  %1168 = icmp eq i32 %1167, 2
  %1169 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1168, i32 noundef %1137, i32 noundef %1138, i32 noundef %1140) #3
  %1170 = zext i1 %1169 to i8
  %1171 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1170, ptr %1171, align 1
  store ptr %1139, ptr %MEMORY, align 4
  br label %1172

1172:                                             ; preds = %1134
  %1173 = load i32, ptr %NEXT_PC, align 4
  store i32 %1173, ptr %PC, align 4
  %1174 = add i32 %1173, 1
  store i32 %1174, ptr %NEXT_PC, align 4
  %1175 = load i32, ptr %EAX, align 4
  %1176 = load ptr, ptr %MEMORY, align 4
  %1177 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1178 = load i32, ptr %1177, align 8
  %1179 = add i32 %1178, -4
  %1180 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1181 = load i32, ptr %1180, align 8
  %1182 = add i32 %1179, %1181
  %1183 = call noundef ptr @__remill_write_memory_32(ptr noundef %1176, i32 noundef %1182, i32 noundef %1175) #3
  store i32 %1179, ptr %1177, align 8
  store ptr %1183, ptr %MEMORY, align 4
  br label %1184

1184:                                             ; preds = %1172
  %1185 = load i32, ptr %NEXT_PC, align 4
  store i32 %1185, ptr %PC, align 4
  %1186 = add i32 %1185, 1
  store i32 %1186, ptr %NEXT_PC, align 4
  %1187 = load i32, ptr %EBX, align 4
  %1188 = load ptr, ptr %MEMORY, align 4
  %1189 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1190 = load i32, ptr %1189, align 8
  %1191 = add i32 %1190, -4
  %1192 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1193 = load i32, ptr %1192, align 8
  %1194 = add i32 %1191, %1193
  %1195 = call noundef ptr @__remill_write_memory_32(ptr noundef %1188, i32 noundef %1194, i32 noundef %1187) #3
  store i32 %1191, ptr %1189, align 8
  store ptr %1195, ptr %MEMORY, align 4
  br label %1196

1196:                                             ; preds = %1184
  %1197 = load i32, ptr %NEXT_PC, align 4
  store i32 %1197, ptr %PC, align 4
  %1198 = add i32 %1197, 3
  store i32 %1198, ptr %NEXT_PC, align 4
  %1199 = load i32, ptr %EBP, align 4
  %1200 = load i32, ptr %SSBASE, align 4
  %1201 = sub i32 %1199, 4
  %1202 = add i32 %1201, %1200
  %1203 = load ptr, ptr %MEMORY, align 4
  %1204 = call noundef i32 @__remill_read_memory_32(ptr noundef %1203, i32 noundef %1202) #3
  store i32 %1204, ptr %EBX, align 4
  store ptr %1203, ptr %MEMORY, align 4
  br label %1205

1205:                                             ; preds = %1196
  %1206 = load i32, ptr %NEXT_PC, align 4
  store i32 %1206, ptr %PC, align 4
  %1207 = add i32 %1206, 3
  store i32 %1207, ptr %NEXT_PC, align 4
  %1208 = load i32, ptr %EBX, align 4
  %1209 = add i32 %1208, 4
  %1210 = load ptr, ptr %MEMORY, align 4
  store i32 %1209, ptr %EAX, align 4
  store ptr %1210, ptr %MEMORY, align 4
  br label %1211

1211:                                             ; preds = %1205
  %1212 = load i32, ptr %NEXT_PC, align 4
  store i32 %1212, ptr %PC, align 4
  %1213 = add i32 %1212, 1
  store i32 %1213, ptr %NEXT_PC, align 4
  %1214 = load i32, ptr %EAX, align 4
  %1215 = load ptr, ptr %MEMORY, align 4
  %1216 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1217 = load i32, ptr %1216, align 8
  %1218 = add i32 %1217, -4
  %1219 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1220 = load i32, ptr %1219, align 8
  %1221 = add i32 %1218, %1220
  %1222 = call noundef ptr @__remill_write_memory_32(ptr noundef %1215, i32 noundef %1221, i32 noundef %1214) #3
  store i32 %1218, ptr %1216, align 8
  store ptr %1222, ptr %MEMORY, align 4
  br label %1223

1223:                                             ; preds = %1211
  %1224 = load i32, ptr %NEXT_PC, align 4
  store i32 %1224, ptr %PC, align 4
  %1225 = add i32 %1224, 5
  store i32 %1225, ptr %NEXT_PC, align 4
  %1226 = load i32, ptr %NEXT_PC, align 4
  %1227 = add i32 %1226, 7212294
  %1228 = load i32, ptr %NEXT_PC, align 4
  %1229 = load ptr, ptr %MEMORY, align 4
  %1230 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1231 = load i32, ptr %1230, align 8
  %1232 = add i32 %1231, -4
  %1233 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1234 = load i32, ptr %1233, align 8
  %1235 = add i32 %1232, %1234
  %1236 = call noundef ptr @__remill_write_memory_32(ptr noundef %1229, i32 noundef %1235, i32 noundef %1228) #3
  store i32 %1232, ptr %1230, align 8
  %1237 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1227, ptr %1237, align 8
  store i32 %1227, ptr %NEXT_PC, align 4
  store i32 %1228, ptr %RETURN_PC, align 4
  store ptr %1236, ptr %MEMORY, align 4
  %1238 = load ptr, ptr %MEMORY, align 4
  %1239 = load i32, ptr %PC, align 4
  %1240 = call ptr @sub_b1181d(ptr %state, i32 %1239, ptr %1238)
  %1241 = load i32, ptr %RETURN_PC, align 4
  store i32 %1241, ptr %NEXT_PC, align 4
  br label %824

1242:                                             ; preds = %824
  %1243 = load i32, ptr %NEXT_PC, align 4
  store i32 %1243, ptr %PC, align 4
  %1244 = add i32 %1243, 2
  store i32 %1244, ptr %NEXT_PC, align 4
  %1245 = load i32, ptr %ESI, align 4
  %1246 = load ptr, ptr %MEMORY, align 4
  store i32 %1245, ptr %ECX, align 4
  store ptr %1246, ptr %MEMORY, align 4
  br label %1247

1247:                                             ; preds = %1242
  %1248 = load i32, ptr %NEXT_PC, align 4
  store i32 %1248, ptr %PC, align 4
  %1249 = add i32 %1248, 1
  store i32 %1249, ptr %NEXT_PC, align 4
  %1250 = load i32, ptr %EDI, align 4
  %1251 = load ptr, ptr %MEMORY, align 4
  %1252 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1253 = load i32, ptr %1252, align 8
  %1254 = add i32 %1253, -4
  %1255 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1256 = load i32, ptr %1255, align 8
  %1257 = add i32 %1254, %1256
  %1258 = call noundef ptr @__remill_write_memory_32(ptr noundef %1251, i32 noundef %1257, i32 noundef %1250) #3
  store i32 %1254, ptr %1252, align 8
  store ptr %1258, ptr %MEMORY, align 4
  br label %1259

1259:                                             ; preds = %1247
  %1260 = load i32, ptr %NEXT_PC, align 4
  store i32 %1260, ptr %PC, align 4
  %1261 = add i32 %1260, 3
  store i32 %1261, ptr %NEXT_PC, align 4
  %1262 = load i32, ptr %EBP, align 4
  %1263 = load i32, ptr %SSBASE, align 4
  %1264 = sub i32 %1262, 8
  %1265 = add i32 %1264, %1263
  %1266 = load ptr, ptr %MEMORY, align 4
  %1267 = call noundef i32 @__remill_read_memory_32(ptr noundef %1266, i32 noundef %1265) #3
  %1268 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1269 = load i32, ptr %1268, align 8
  %1270 = add i32 %1269, -4
  %1271 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1272 = load i32, ptr %1271, align 8
  %1273 = add i32 %1270, %1272
  %1274 = call noundef ptr @__remill_write_memory_32(ptr noundef %1266, i32 noundef %1273, i32 noundef %1267) #3
  store i32 %1270, ptr %1268, align 8
  store ptr %1274, ptr %MEMORY, align 4
  br label %1275

1275:                                             ; preds = %1259
  %1276 = load i32, ptr %NEXT_PC, align 4
  store i32 %1276, ptr %PC, align 4
  %1277 = add i32 %1276, 3
  store i32 %1277, ptr %NEXT_PC, align 4
  %1278 = load i32, ptr %EBP, align 4
  %1279 = load i32, ptr %SSBASE, align 4
  %1280 = sub i32 %1278, 12
  %1281 = add i32 %1280, %1279
  %1282 = load ptr, ptr %MEMORY, align 4
  %1283 = call noundef i32 @__remill_read_memory_32(ptr noundef %1282, i32 noundef %1281) #3
  %1284 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1285 = load i32, ptr %1284, align 8
  %1286 = add i32 %1285, -4
  %1287 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1288 = load i32, ptr %1287, align 8
  %1289 = add i32 %1286, %1288
  %1290 = call noundef ptr @__remill_write_memory_32(ptr noundef %1282, i32 noundef %1289, i32 noundef %1283) #3
  store i32 %1286, ptr %1284, align 8
  store ptr %1290, ptr %MEMORY, align 4
  br label %1291

1291:                                             ; preds = %1275
  %1292 = load i32, ptr %NEXT_PC, align 4
  store i32 %1292, ptr %PC, align 4
  %1293 = add i32 %1292, 5
  store i32 %1293, ptr %NEXT_PC, align 4
  %1294 = load i32, ptr %NEXT_PC, align 4
  %1295 = sub i32 %1294, 74984
  %1296 = load i32, ptr %NEXT_PC, align 4
  %1297 = load ptr, ptr %MEMORY, align 4
  %1298 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1299 = load i32, ptr %1298, align 8
  %1300 = add i32 %1299, -4
  %1301 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1302 = load i32, ptr %1301, align 8
  %1303 = add i32 %1300, %1302
  %1304 = call noundef ptr @__remill_write_memory_32(ptr noundef %1297, i32 noundef %1303, i32 noundef %1296) #3
  store i32 %1300, ptr %1298, align 8
  %1305 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1295, ptr %1305, align 8
  store i32 %1295, ptr %NEXT_PC, align 4
  store i32 %1296, ptr %RETURN_PC, align 4
  store ptr %1304, ptr %MEMORY, align 4
  %1306 = load ptr, ptr %MEMORY, align 4
  %1307 = load i32, ptr %PC, align 4
  %1308 = call ptr @sub_41e640(ptr %state, i32 %1307, ptr %1306)
  %1309 = load i32, ptr %RETURN_PC, align 4
  store i32 %1309, ptr %NEXT_PC, align 4
  br label %1310

1310:                                             ; preds = %1291
  %1311 = load i32, ptr %NEXT_PC, align 4
  store i32 %1311, ptr %PC, align 4
  %1312 = add i32 %1311, 1
  store i32 %1312, ptr %NEXT_PC, align 4
  %1313 = load ptr, ptr %MEMORY, align 4
  %1314 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1315 = load i32, ptr %1314, align 8
  %1316 = add i32 %1315, 4
  store i32 %1316, ptr %1314, align 8
  %1317 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1318 = load i32, ptr %1317, align 8
  %1319 = add i32 %1318, %1315
  %1320 = call noundef i32 @__remill_read_memory_32(ptr noundef %1313, i32 noundef %1319) #3
  store i32 %1320, ptr %EDI, align 4
  store ptr %1313, ptr %MEMORY, align 4
  br label %1321

1321:                                             ; preds = %1310
  %1322 = load i32, ptr %NEXT_PC, align 4
  store i32 %1322, ptr %PC, align 4
  %1323 = add i32 %1322, 1
  store i32 %1323, ptr %NEXT_PC, align 4
  %1324 = load ptr, ptr %MEMORY, align 4
  %1325 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1326 = load i32, ptr %1325, align 8
  %1327 = add i32 %1326, 4
  store i32 %1327, ptr %1325, align 8
  %1328 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1329 = load i32, ptr %1328, align 8
  %1330 = add i32 %1329, %1326
  %1331 = call noundef i32 @__remill_read_memory_32(ptr noundef %1324, i32 noundef %1330) #3
  store i32 %1331, ptr %ESI, align 4
  store ptr %1324, ptr %MEMORY, align 4
  br label %1332

1332:                                             ; preds = %1321
  %1333 = load i32, ptr %NEXT_PC, align 4
  store i32 %1333, ptr %PC, align 4
  %1334 = add i32 %1333, 2
  store i32 %1334, ptr %NEXT_PC, align 4
  %1335 = load i32, ptr %EBX, align 4
  %1336 = load ptr, ptr %MEMORY, align 4
  store i32 %1335, ptr %EAX, align 4
  store ptr %1336, ptr %MEMORY, align 4
  br label %1337

1337:                                             ; preds = %1332
  %1338 = load i32, ptr %NEXT_PC, align 4
  store i32 %1338, ptr %PC, align 4
  %1339 = add i32 %1338, 1
  store i32 %1339, ptr %NEXT_PC, align 4
  %1340 = load ptr, ptr %MEMORY, align 4
  %1341 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1342 = load i32, ptr %1341, align 8
  %1343 = add i32 %1342, 4
  store i32 %1343, ptr %1341, align 8
  %1344 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1345 = load i32, ptr %1344, align 8
  %1346 = add i32 %1345, %1342
  %1347 = call noundef i32 @__remill_read_memory_32(ptr noundef %1340, i32 noundef %1346) #3
  store i32 %1347, ptr %EBX, align 4
  store ptr %1340, ptr %MEMORY, align 4
  br label %1348

1348:                                             ; preds = %1337
  %1349 = load i32, ptr %NEXT_PC, align 4
  store i32 %1349, ptr %PC, align 4
  %1350 = add i32 %1349, 2
  store i32 %1350, ptr %NEXT_PC, align 4
  %1351 = load i32, ptr %EBP, align 4
  %1352 = load ptr, ptr %MEMORY, align 4
  store i32 %1351, ptr %ESP, align 4
  store ptr %1352, ptr %MEMORY, align 4
  br label %1353

1353:                                             ; preds = %1348
  %1354 = load i32, ptr %NEXT_PC, align 4
  store i32 %1354, ptr %PC, align 4
  %1355 = add i32 %1354, 1
  store i32 %1355, ptr %NEXT_PC, align 4
  %1356 = load ptr, ptr %MEMORY, align 4
  %1357 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1358 = load i32, ptr %1357, align 8
  %1359 = add i32 %1358, 4
  store i32 %1359, ptr %1357, align 8
  %1360 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1361 = load i32, ptr %1360, align 8
  %1362 = add i32 %1361, %1358
  %1363 = call noundef i32 @__remill_read_memory_32(ptr noundef %1356, i32 noundef %1362) #3
  store i32 %1363, ptr %EBP, align 4
  store ptr %1356, ptr %MEMORY, align 4
  br label %1364

1364:                                             ; preds = %1353
  %1365 = load i32, ptr %NEXT_PC, align 4
  store i32 %1365, ptr %PC, align 4
  %1366 = add i32 %1365, 3
  store i32 %1366, ptr %NEXT_PC, align 4
  %1367 = load ptr, ptr %MEMORY, align 4
  %1368 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1369 = load i32, ptr %1368, align 8
  %1370 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1371 = load i32, ptr %1370, align 8
  %1372 = add i32 %1371, %1369
  %1373 = call noundef i32 @__remill_read_memory_32(ptr noundef %1367, i32 noundef %1372) #3
  %1374 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1373, ptr %1374, align 8
  store i32 %1373, ptr %NEXT_PC, align 4
  %1375 = load i32, ptr %1368, align 8
  %1376 = add i32 12, %1375
  store i32 %1376, ptr %1368, align 8
  store ptr %1367, ptr %MEMORY, align 4
  %1377 = load i32, ptr %NEXT_PC, align 4
  store i32 %1377, ptr %PC, align 4
  %1378 = load ptr, ptr %MEMORY, align 4
  %1379 = load i32, ptr %PC, align 4
  %1380 = tail call ptr @__remill_function_return(ptr %state, i32 %1379, ptr %1378)
  ret ptr %1380

1381:                                             ; preds = %965
  %1382 = load i32, ptr %NEXT_PC, align 4
  store i32 %1382, ptr %PC, align 4
  %1383 = load ptr, ptr %MEMORY, align 4
  %1384 = load i32, ptr %PC, align 4
  %1385 = tail call ptr @__remill_missing_block(ptr %state, i32 %1384, ptr %1383)
  ret ptr %1385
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
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare ptr @sub_416e90(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

declare ptr @sub_40e180(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_b1181d(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

declare ptr @sub_40e160(ptr noalias, i32, ptr noalias)

declare ptr @sub_41e640(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_missing_block(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
