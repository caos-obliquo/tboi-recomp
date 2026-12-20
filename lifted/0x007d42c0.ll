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

define ptr @sub_7d42c0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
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
  %23 = sub i32 %21, 28
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 28
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 28, i32 noundef %23) #3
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
  %34 = xor i32 %33, 28
  %35 = trunc i32 %34 to i8
  %36 = lshr i8 %35, 4
  %37 = and i8 %36, 1
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %37, ptr %38, align 1
  %39 = icmp eq i32 %21, 28
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 28, i32 noundef %23) #3
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 28, i32 noundef %23) #3
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 28, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 28, i32 noundef %23) #3
  %53 = zext i1 %52 to i8
  %54 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %53, ptr %54, align 1
  store ptr %22, ptr %MEMORY, align 4
  br label %55

55:                                               ; preds = %18
  %56 = load i32, ptr %NEXT_PC, align 4
  store i32 %56, ptr %PC, align 4
  %57 = add i32 %56, 5
  store i32 %57, ptr %NEXT_PC, align 4
  %58 = load i32, ptr %DSBASE, align 4
  %59 = add i32 12719028, %58
  %60 = load ptr, ptr %MEMORY, align 4
  %61 = call noundef i32 @__remill_read_memory_32(ptr noundef %60, i32 noundef %59) #3
  store i32 %61, ptr %EAX, align 4
  store ptr %60, ptr %MEMORY, align 4
  br label %62

62:                                               ; preds = %55
  %63 = load i32, ptr %NEXT_PC, align 4
  store i32 %63, ptr %PC, align 4
  %64 = add i32 %63, 2
  store i32 %64, ptr %NEXT_PC, align 4
  %65 = load i32, ptr %EAX, align 4
  %66 = load i32, ptr %EBP, align 4
  %67 = load ptr, ptr %MEMORY, align 4
  %68 = xor i32 %66, %65
  store i32 %68, ptr %EAX, align 4
  %69 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %69, align 1
  %70 = trunc i32 %68 to i8
  %71 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %70)
  %72 = and i8 %71, 1
  %73 = xor i8 %72, 1
  %74 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %73, ptr %74, align 1
  %75 = icmp eq i32 %65, %66
  %76 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %75, i32 noundef %65, i32 noundef %66, i32 noundef %68) #3
  %77 = zext i1 %76 to i8
  %78 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %77, ptr %78, align 1
  %79 = icmp slt i32 %68, 0
  %80 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %79, i32 noundef %65, i32 noundef %66, i32 noundef %68) #3
  %81 = zext i1 %80 to i8
  %82 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %81, ptr %82, align 1
  %83 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %83, align 1
  %84 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %84, align 1
  %85 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %85, ptr %84, align 1
  store ptr %67, ptr %MEMORY, align 4
  br label %86

86:                                               ; preds = %62
  %87 = load i32, ptr %NEXT_PC, align 4
  store i32 %87, ptr %PC, align 4
  %88 = add i32 %87, 3
  store i32 %88, ptr %NEXT_PC, align 4
  %89 = load i32, ptr %EBP, align 4
  %90 = load i32, ptr %SSBASE, align 4
  %91 = sub i32 %89, 4
  %92 = add i32 %91, %90
  %93 = load i32, ptr %EAX, align 4
  %94 = load ptr, ptr %MEMORY, align 4
  %95 = call noundef ptr @__remill_write_memory_32(ptr noundef %94, i32 noundef %92, i32 noundef %93) #3
  store ptr %95, ptr %MEMORY, align 4
  br label %96

96:                                               ; preds = %86
  %97 = load i32, ptr %NEXT_PC, align 4
  store i32 %97, ptr %PC, align 4
  %98 = add i32 %97, 1
  store i32 %98, ptr %NEXT_PC, align 4
  %99 = load i32, ptr %EBX, align 4
  %100 = load ptr, ptr %MEMORY, align 4
  %101 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %102 = load i32, ptr %101, align 8
  %103 = add i32 %102, -4
  %104 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %105 = load i32, ptr %104, align 8
  %106 = add i32 %103, %105
  %107 = call noundef ptr @__remill_write_memory_32(ptr noundef %100, i32 noundef %106, i32 noundef %99) #3
  store i32 %103, ptr %101, align 8
  store ptr %107, ptr %MEMORY, align 4
  br label %108

108:                                              ; preds = %96
  %109 = load i32, ptr %NEXT_PC, align 4
  store i32 %109, ptr %PC, align 4
  %110 = add i32 %109, 3
  store i32 %110, ptr %NEXT_PC, align 4
  %111 = load i32, ptr %EBP, align 4
  %112 = load i32, ptr %SSBASE, align 4
  %113 = add i32 %111, 8
  %114 = add i32 %113, %112
  %115 = load ptr, ptr %MEMORY, align 4
  %116 = call noundef i32 @__remill_read_memory_32(ptr noundef %115, i32 noundef %114) #3
  store i32 %116, ptr %EBX, align 4
  store ptr %115, ptr %MEMORY, align 4
  br label %117

117:                                              ; preds = %108
  %118 = load i32, ptr %NEXT_PC, align 4
  store i32 %118, ptr %PC, align 4
  %119 = add i32 %118, 1
  store i32 %119, ptr %NEXT_PC, align 4
  %120 = load i32, ptr %ESI, align 4
  %121 = load ptr, ptr %MEMORY, align 4
  %122 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %123 = load i32, ptr %122, align 8
  %124 = add i32 %123, -4
  %125 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %126 = load i32, ptr %125, align 8
  %127 = add i32 %124, %126
  %128 = call noundef ptr @__remill_write_memory_32(ptr noundef %121, i32 noundef %127, i32 noundef %120) #3
  store i32 %124, ptr %122, align 8
  store ptr %128, ptr %MEMORY, align 4
  br label %129

129:                                              ; preds = %117
  %130 = load i32, ptr %NEXT_PC, align 4
  store i32 %130, ptr %PC, align 4
  %131 = add i32 %130, 1
  store i32 %131, ptr %NEXT_PC, align 4
  %132 = load i32, ptr %EDI, align 4
  %133 = load ptr, ptr %MEMORY, align 4
  %134 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %135 = load i32, ptr %134, align 8
  %136 = add i32 %135, -4
  %137 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %138 = load i32, ptr %137, align 8
  %139 = add i32 %136, %138
  %140 = call noundef ptr @__remill_write_memory_32(ptr noundef %133, i32 noundef %139, i32 noundef %132) #3
  store i32 %136, ptr %134, align 8
  store ptr %140, ptr %MEMORY, align 4
  br label %141

141:                                              ; preds = %129
  %142 = load i32, ptr %NEXT_PC, align 4
  store i32 %142, ptr %PC, align 4
  %143 = add i32 %142, 2
  store i32 %143, ptr %NEXT_PC, align 4
  %144 = load i32, ptr %ECX, align 4
  %145 = load ptr, ptr %MEMORY, align 4
  store i32 %144, ptr %EDI, align 4
  store ptr %145, ptr %MEMORY, align 4
  br label %146

146:                                              ; preds = %141
  %147 = load i32, ptr %NEXT_PC, align 4
  store i32 %147, ptr %PC, align 4
  %148 = add i32 %147, 3
  store i32 %148, ptr %NEXT_PC, align 4
  %149 = load i32, ptr %EBP, align 4
  %150 = load i32, ptr %SSBASE, align 4
  %151 = sub i32 %149, 28
  %152 = add i32 %151, %150
  %153 = load i32, ptr %ECX, align 4
  %154 = load ptr, ptr %MEMORY, align 4
  %155 = call noundef ptr @__remill_write_memory_32(ptr noundef %154, i32 noundef %152, i32 noundef %153) #3
  store ptr %155, ptr %MEMORY, align 4
  br label %156

156:                                              ; preds = %146
  %157 = load i32, ptr %NEXT_PC, align 4
  store i32 %157, ptr %PC, align 4
  %158 = add i32 %157, 4
  store i32 %158, ptr %NEXT_PC, align 4
  %159 = load i32, ptr %EDI, align 4
  %160 = load i32, ptr %DSBASE, align 4
  %161 = add i32 %159, 44
  %162 = add i32 %161, %160
  %163 = load ptr, ptr %MEMORY, align 4
  %164 = call noundef i32 @__remill_read_memory_32(ptr noundef %163, i32 noundef %162) #3
  %165 = sub i32 %164, 1
  %166 = icmp ult i32 %164, 1
  %167 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %166, i32 noundef %164, i32 noundef 1, i32 noundef %165) #3
  %168 = zext i1 %167 to i8
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %168, ptr %169, align 1
  %170 = trunc i32 %165 to i8
  %171 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %170)
  %172 = and i8 %171, 1
  %173 = xor i8 %172, 1
  %174 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %173, ptr %174, align 1
  %175 = xor i32 %165, %164
  %176 = xor i32 %175, 1
  %177 = trunc i32 %176 to i8
  %178 = lshr i8 %177, 4
  %179 = and i8 %178, 1
  %180 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %179, ptr %180, align 1
  %181 = icmp eq i32 %164, 1
  %182 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %181, i32 noundef %164, i32 noundef 1, i32 noundef %165) #3
  %183 = zext i1 %182 to i8
  %184 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %183, ptr %184, align 1
  %185 = icmp slt i32 %165, 0
  %186 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %185, i32 noundef %164, i32 noundef 1, i32 noundef %165) #3
  %187 = zext i1 %186 to i8
  %188 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %187, ptr %188, align 1
  %189 = xor i32 %164, 1
  %190 = lshr i32 %189, 31
  %191 = lshr i32 %175, 31
  %192 = add nuw nsw i32 %191, %190
  %193 = icmp eq i32 %192, 2
  %194 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %193, i32 noundef %164, i32 noundef 1, i32 noundef %165) #3
  %195 = zext i1 %194 to i8
  %196 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %195, ptr %196, align 1
  store ptr %163, ptr %MEMORY, align 4
  br label %197

197:                                              ; preds = %156
  %198 = load i32, ptr %NEXT_PC, align 4
  store i32 %198, ptr %PC, align 4
  %199 = add i32 %198, 2
  store i32 %199, ptr %NEXT_PC, align 4
  %200 = load i32, ptr %NEXT_PC, align 4
  %201 = add i32 %200, 50
  %202 = load i32, ptr %NEXT_PC, align 4
  %203 = load ptr, ptr %MEMORY, align 4
  %204 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %205 = load i8, ptr %204, align 1
  %206 = icmp eq i8 %205, 0
  %207 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %206) #4
  %208 = zext i1 %207 to i8
  store i8 %208, ptr %BRANCH_TAKEN, align 1
  %209 = select i1 %207, i32 %201, i32 %202
  store i32 %209, ptr %NEXT_PC, align 4
  store ptr %203, ptr %MEMORY, align 4
  %210 = load i8, ptr %BRANCH_TAKEN, align 1
  %211 = icmp eq i8 %210, 1
  br i1 %211, label %212, label %236

212:                                              ; preds = %437, %197
  %213 = load i32, ptr %NEXT_PC, align 4
  store i32 %213, ptr %PC, align 4
  %214 = add i32 %213, 2
  store i32 %214, ptr %NEXT_PC, align 4
  %215 = load i32, ptr %ESI, align 4
  %216 = load i32, ptr %ESI, align 4
  %217 = load ptr, ptr %MEMORY, align 4
  %218 = xor i32 %216, %215
  store i32 %218, ptr %ESI, align 4
  %219 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %219, align 1
  %220 = trunc i32 %218 to i8
  %221 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %220)
  %222 = and i8 %221, 1
  %223 = xor i8 %222, 1
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %223, ptr %224, align 1
  %225 = icmp eq i32 %215, %216
  %226 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %225, i32 noundef %215, i32 noundef %216, i32 noundef %218) #3
  %227 = zext i1 %226 to i8
  %228 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %227, ptr %228, align 1
  %229 = icmp slt i32 %218, 0
  %230 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %229, i32 noundef %215, i32 noundef %216, i32 noundef %218) #3
  %231 = zext i1 %230 to i8
  %232 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %231, ptr %232, align 1
  %233 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %233, align 1
  %234 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %234, align 1
  %235 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %235, ptr %234, align 1
  store ptr %217, ptr %MEMORY, align 4
  br label %543

236:                                              ; preds = %528, %197
  %237 = load i32, ptr %NEXT_PC, align 4
  store i32 %237, ptr %PC, align 4
  %238 = add i32 %237, 6
  store i32 %238, ptr %NEXT_PC, align 4
  %239 = load i32, ptr %EDI, align 4
  %240 = load i32, ptr %DSBASE, align 4
  %241 = add i32 %239, 956
  %242 = add i32 %241, %240
  %243 = load ptr, ptr %MEMORY, align 4
  %244 = call noundef i32 @__remill_read_memory_32(ptr noundef %243, i32 noundef %242) #3
  store i32 %244, ptr %EAX, align 4
  store ptr %243, ptr %MEMORY, align 4
  br label %245

245:                                              ; preds = %236
  %246 = load i32, ptr %NEXT_PC, align 4
  store i32 %246, ptr %PC, align 4
  %247 = add i32 %246, 2
  store i32 %247, ptr %NEXT_PC, align 4
  %248 = load i32, ptr %EAX, align 4
  %249 = load i32, ptr %EAX, align 4
  %250 = load ptr, ptr %MEMORY, align 4
  %251 = and i32 %249, %248
  %252 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %252, align 1
  %253 = trunc i32 %251 to i8
  %254 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %253)
  %255 = and i8 %254, 1
  %256 = xor i8 %255, 1
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %256, ptr %257, align 1
  %258 = icmp eq i32 %251, 0
  %259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %258, i32 noundef %248, i32 noundef %249, i32 noundef %251) #3
  %260 = zext i1 %259 to i8
  %261 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %260, ptr %261, align 1
  %262 = icmp slt i32 %251, 0
  %263 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %262, i32 noundef %248, i32 noundef %249, i32 noundef %251) #3
  %264 = zext i1 %263 to i8
  %265 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %264, ptr %265, align 1
  %266 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %266, align 1
  %267 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %267, align 1
  %268 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %268, ptr %267, align 1
  store ptr %250, ptr %MEMORY, align 4
  br label %269

269:                                              ; preds = %245
  %270 = load i32, ptr %NEXT_PC, align 4
  store i32 %270, ptr %PC, align 4
  %271 = add i32 %270, 2
  store i32 %271, ptr %NEXT_PC, align 4
  %272 = load i32, ptr %NEXT_PC, align 4
  %273 = add i32 %272, 6
  %274 = load i32, ptr %NEXT_PC, align 4
  %275 = load ptr, ptr %MEMORY, align 4
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %277 = load i8, ptr %276, align 1
  %278 = icmp ne i8 %277, 0
  %279 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %278) #4
  %280 = zext i1 %279 to i8
  store i8 %280, ptr %BRANCH_TAKEN, align 1
  %281 = select i1 %279, i32 %273, i32 %274
  store i32 %281, ptr %NEXT_PC, align 4
  store ptr %275, ptr %MEMORY, align 4
  %282 = load i8, ptr %BRANCH_TAKEN, align 1
  %283 = icmp eq i8 %282, 1
  br i1 %283, label %284, label %325

284:                                              ; preds = %366, %269
  %285 = load i32, ptr %NEXT_PC, align 4
  store i32 %285, ptr %PC, align 4
  %286 = add i32 %285, 4
  store i32 %286, ptr %NEXT_PC, align 4
  %287 = load i32, ptr %EDI, align 4
  %288 = load i32, ptr %DSBASE, align 4
  %289 = add i32 %287, 44
  %290 = add i32 %289, %288
  %291 = load ptr, ptr %MEMORY, align 4
  %292 = call noundef i32 @__remill_read_memory_32(ptr noundef %291, i32 noundef %290) #3
  %293 = sub i32 %292, 1
  %294 = icmp ult i32 %292, 1
  %295 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %294, i32 noundef %292, i32 noundef 1, i32 noundef %293) #3
  %296 = zext i1 %295 to i8
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %296, ptr %297, align 1
  %298 = trunc i32 %293 to i8
  %299 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %298)
  %300 = and i8 %299, 1
  %301 = xor i8 %300, 1
  %302 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %301, ptr %302, align 1
  %303 = xor i32 %293, %292
  %304 = xor i32 %303, 1
  %305 = trunc i32 %304 to i8
  %306 = lshr i8 %305, 4
  %307 = and i8 %306, 1
  %308 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %307, ptr %308, align 1
  %309 = icmp eq i32 %292, 1
  %310 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %309, i32 noundef %292, i32 noundef 1, i32 noundef %293) #3
  %311 = zext i1 %310 to i8
  %312 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %311, ptr %312, align 1
  %313 = icmp slt i32 %293, 0
  %314 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %313, i32 noundef %292, i32 noundef 1, i32 noundef %293) #3
  %315 = zext i1 %314 to i8
  %316 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %315, ptr %316, align 1
  %317 = xor i32 %292, 1
  %318 = lshr i32 %317, 31
  %319 = lshr i32 %303, 31
  %320 = add nuw nsw i32 %319, %318
  %321 = icmp eq i32 %320, 2
  %322 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %321, i32 noundef %292, i32 noundef 1, i32 noundef %293) #3
  %323 = zext i1 %322 to i8
  %324 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %323, ptr %324, align 1
  store ptr %291, ptr %MEMORY, align 4
  br label %422

325:                                              ; preds = %269
  %326 = load i32, ptr %NEXT_PC, align 4
  store i32 %326, ptr %PC, align 4
  %327 = add i32 %326, 4
  store i32 %327, ptr %NEXT_PC, align 4
  %328 = load i32, ptr %EAX, align 4
  %329 = load i32, ptr %DSBASE, align 4
  %330 = add i32 %328, 40
  %331 = add i32 %330, %329
  %332 = load ptr, ptr %MEMORY, align 4
  %333 = call noundef i32 @__remill_read_memory_32(ptr noundef %332, i32 noundef %331) #3
  %334 = sub i32 %333, 1
  %335 = icmp ult i32 %333, 1
  %336 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %335, i32 noundef %333, i32 noundef 1, i32 noundef %334) #3
  %337 = zext i1 %336 to i8
  %338 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %337, ptr %338, align 1
  %339 = trunc i32 %334 to i8
  %340 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %339)
  %341 = and i8 %340, 1
  %342 = xor i8 %341, 1
  %343 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %342, ptr %343, align 1
  %344 = xor i32 %334, %333
  %345 = xor i32 %344, 1
  %346 = trunc i32 %345 to i8
  %347 = lshr i8 %346, 4
  %348 = and i8 %347, 1
  %349 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %348, ptr %349, align 1
  %350 = icmp eq i32 %333, 1
  %351 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %350, i32 noundef %333, i32 noundef 1, i32 noundef %334) #3
  %352 = zext i1 %351 to i8
  %353 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %352, ptr %353, align 1
  %354 = icmp slt i32 %334, 0
  %355 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %354, i32 noundef %333, i32 noundef 1, i32 noundef %334) #3
  %356 = zext i1 %355 to i8
  %357 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %356, ptr %357, align 1
  %358 = xor i32 %333, 1
  %359 = lshr i32 %358, 31
  %360 = lshr i32 %344, 31
  %361 = add nuw nsw i32 %360, %359
  %362 = icmp eq i32 %361, 2
  %363 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %362, i32 noundef %333, i32 noundef 1, i32 noundef %334) #3
  %364 = zext i1 %363 to i8
  %365 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %364, ptr %365, align 1
  store ptr %332, ptr %MEMORY, align 4
  br label %366

366:                                              ; preds = %325
  %367 = load i32, ptr %NEXT_PC, align 4
  store i32 %367, ptr %PC, align 4
  %368 = add i32 %367, 2
  store i32 %368, ptr %NEXT_PC, align 4
  %369 = load i32, ptr %NEXT_PC, align 4
  %370 = add i32 %369, 23
  %371 = load i32, ptr %NEXT_PC, align 4
  %372 = load ptr, ptr %MEMORY, align 4
  %373 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %374 = load i8, ptr %373, align 1
  %375 = icmp ne i8 %374, 0
  %376 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %375) #4
  %377 = zext i1 %376 to i8
  store i8 %377, ptr %BRANCH_TAKEN, align 1
  %378 = select i1 %376, i32 %370, i32 %371
  store i32 %378, ptr %NEXT_PC, align 4
  store ptr %372, ptr %MEMORY, align 4
  %379 = load i8, ptr %BRANCH_TAKEN, align 1
  %380 = icmp eq i8 %379, 1
  br i1 %380, label %381, label %284

381:                                              ; preds = %508, %366
  %382 = load i32, ptr %NEXT_PC, align 4
  store i32 %382, ptr %PC, align 4
  %383 = add i32 %382, 4
  store i32 %383, ptr %NEXT_PC, align 4
  %384 = load i32, ptr %EAX, align 4
  %385 = load i32, ptr %DSBASE, align 4
  %386 = add i32 %384, 44
  %387 = add i32 %386, %385
  %388 = load ptr, ptr %MEMORY, align 4
  %389 = call noundef i32 @__remill_read_memory_32(ptr noundef %388, i32 noundef %387) #3
  %390 = sub i32 %389, 1
  %391 = icmp ult i32 %389, 1
  %392 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %391, i32 noundef %389, i32 noundef 1, i32 noundef %390) #3
  %393 = zext i1 %392 to i8
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %393, ptr %394, align 1
  %395 = trunc i32 %390 to i8
  %396 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %395)
  %397 = and i8 %396, 1
  %398 = xor i8 %397, 1
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %398, ptr %399, align 1
  %400 = xor i32 %390, %389
  %401 = xor i32 %400, 1
  %402 = trunc i32 %401 to i8
  %403 = lshr i8 %402, 4
  %404 = and i8 %403, 1
  %405 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %404, ptr %405, align 1
  %406 = icmp eq i32 %389, 1
  %407 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %406, i32 noundef %389, i32 noundef 1, i32 noundef %390) #3
  %408 = zext i1 %407 to i8
  %409 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %408, ptr %409, align 1
  %410 = icmp slt i32 %390, 0
  %411 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %410, i32 noundef %389, i32 noundef 1, i32 noundef %390) #3
  %412 = zext i1 %411 to i8
  %413 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %412, ptr %413, align 1
  %414 = xor i32 %389, 1
  %415 = lshr i32 %414, 31
  %416 = lshr i32 %400, 31
  %417 = add nuw nsw i32 %416, %415
  %418 = icmp eq i32 %417, 2
  %419 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %418, i32 noundef %389, i32 noundef 1, i32 noundef %390) #3
  %420 = zext i1 %419 to i8
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %420, ptr %421, align 1
  store ptr %388, ptr %MEMORY, align 4
  br label %523

422:                                              ; preds = %284
  %423 = load i32, ptr %NEXT_PC, align 4
  store i32 %423, ptr %PC, align 4
  %424 = add i32 %423, 2
  store i32 %424, ptr %NEXT_PC, align 4
  %425 = load i32, ptr %NEXT_PC, align 4
  %426 = add i32 %425, 25
  %427 = load i32, ptr %NEXT_PC, align 4
  %428 = load ptr, ptr %MEMORY, align 4
  %429 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %430 = load i8, ptr %429, align 1
  %431 = icmp eq i8 %430, 0
  %432 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %431) #4
  %433 = zext i1 %432 to i8
  store i8 %433, ptr %BRANCH_TAKEN, align 1
  %434 = select i1 %432, i32 %426, i32 %427
  store i32 %434, ptr %NEXT_PC, align 4
  store ptr %428, ptr %MEMORY, align 4
  %435 = load i8, ptr %BRANCH_TAKEN, align 1
  %436 = icmp eq i8 %435, 1
  br i1 %436, label %437, label %447

437:                                              ; preds = %528, %508, %422
  %438 = load i32, ptr %NEXT_PC, align 4
  store i32 %438, ptr %PC, align 4
  %439 = add i32 %438, 3
  store i32 %439, ptr %NEXT_PC, align 4
  %440 = load i32, ptr %EBP, align 4
  %441 = load i32, ptr %SSBASE, align 4
  %442 = sub i32 %440, 28
  %443 = add i32 %442, %441
  %444 = load i32, ptr %EDI, align 4
  %445 = load ptr, ptr %MEMORY, align 4
  %446 = call noundef ptr @__remill_write_memory_32(ptr noundef %445, i32 noundef %443, i32 noundef %444) #3
  store ptr %446, ptr %MEMORY, align 4
  br label %212

447:                                              ; preds = %422
  %448 = load i32, ptr %NEXT_PC, align 4
  store i32 %448, ptr %PC, align 4
  %449 = add i32 %448, 6
  store i32 %449, ptr %NEXT_PC, align 4
  %450 = load i32, ptr %DSBASE, align 4
  %451 = add i32 13215224, %450
  %452 = load ptr, ptr %MEMORY, align 4
  %453 = call noundef i32 @__remill_read_memory_32(ptr noundef %452, i32 noundef %451) #3
  store i32 %453, ptr %ECX, align 4
  store ptr %452, ptr %MEMORY, align 4
  br label %454

454:                                              ; preds = %447
  %455 = load i32, ptr %NEXT_PC, align 4
  store i32 %455, ptr %PC, align 4
  %456 = add i32 %455, 2
  store i32 %456, ptr %NEXT_PC, align 4
  %457 = load ptr, ptr %MEMORY, align 4
  %458 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %459 = load i32, ptr %458, align 8
  %460 = add i32 %459, -4
  %461 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %462 = load i32, ptr %461, align 8
  %463 = add i32 %460, %462
  %464 = call noundef ptr @__remill_write_memory_32(ptr noundef %457, i32 noundef %463, i32 noundef 0) #3
  store i32 %460, ptr %458, align 8
  store ptr %464, ptr %MEMORY, align 4
  br label %465

465:                                              ; preds = %454
  %466 = load i32, ptr %NEXT_PC, align 4
  store i32 %466, ptr %PC, align 4
  %467 = add i32 %466, 5
  store i32 %467, ptr %NEXT_PC, align 4
  %468 = load i32, ptr %NEXT_PC, align 4
  %469 = sub i32 %468, 3913108
  %470 = load i32, ptr %NEXT_PC, align 4
  %471 = load ptr, ptr %MEMORY, align 4
  %472 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %473 = load i32, ptr %472, align 8
  %474 = add i32 %473, -4
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %476 = load i32, ptr %475, align 8
  %477 = add i32 %474, %476
  %478 = call noundef ptr @__remill_write_memory_32(ptr noundef %471, i32 noundef %477, i32 noundef %470) #3
  store i32 %474, ptr %472, align 8
  %479 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %469, ptr %479, align 8
  store i32 %469, ptr %NEXT_PC, align 4
  store i32 %470, ptr %RETURN_PC, align 4
  store ptr %478, ptr %MEMORY, align 4
  %480 = load ptr, ptr %MEMORY, align 4
  %481 = load i32, ptr %PC, align 4
  %482 = call ptr @sub_418d70(ptr %state, i32 %481, ptr %480)
  %483 = load i32, ptr %RETURN_PC, align 4
  store i32 %483, ptr %NEXT_PC, align 4
  br label %484

484:                                              ; preds = %465
  %485 = load i32, ptr %NEXT_PC, align 4
  store i32 %485, ptr %PC, align 4
  %486 = add i32 %485, 2
  store i32 %486, ptr %NEXT_PC, align 4
  %487 = load i32, ptr %EAX, align 4
  %488 = load i32, ptr %EAX, align 4
  %489 = load ptr, ptr %MEMORY, align 4
  %490 = and i32 %488, %487
  %491 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %491, align 1
  %492 = trunc i32 %490 to i8
  %493 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %492)
  %494 = and i8 %493, 1
  %495 = xor i8 %494, 1
  %496 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %495, ptr %496, align 1
  %497 = icmp eq i32 %490, 0
  %498 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %497, i32 noundef %487, i32 noundef %488, i32 noundef %490) #3
  %499 = zext i1 %498 to i8
  %500 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %499, ptr %500, align 1
  %501 = icmp slt i32 %490, 0
  %502 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %501, i32 noundef %487, i32 noundef %488, i32 noundef %490) #3
  %503 = zext i1 %502 to i8
  %504 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %503, ptr %504, align 1
  %505 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %505, align 1
  %506 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %506, align 1
  %507 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %507, ptr %506, align 1
  store ptr %489, ptr %MEMORY, align 4
  br label %508

508:                                              ; preds = %484
  %509 = load i32, ptr %NEXT_PC, align 4
  store i32 %509, ptr %PC, align 4
  %510 = add i32 %509, 2
  store i32 %510, ptr %NEXT_PC, align 4
  %511 = load i32, ptr %NEXT_PC, align 4
  %512 = add i32 %511, 8
  %513 = load i32, ptr %NEXT_PC, align 4
  %514 = load ptr, ptr %MEMORY, align 4
  %515 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %516 = load i8, ptr %515, align 1
  %517 = icmp ne i8 %516, 0
  %518 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %517) #4
  %519 = zext i1 %518 to i8
  store i8 %519, ptr %BRANCH_TAKEN, align 1
  %520 = select i1 %518, i32 %512, i32 %513
  store i32 %520, ptr %NEXT_PC, align 4
  store ptr %514, ptr %MEMORY, align 4
  %521 = load i8, ptr %BRANCH_TAKEN, align 1
  %522 = icmp eq i8 %521, 1
  br i1 %522, label %437, label %381

523:                                              ; preds = %381
  %524 = load i32, ptr %NEXT_PC, align 4
  store i32 %524, ptr %PC, align 4
  %525 = add i32 %524, 2
  store i32 %525, ptr %NEXT_PC, align 4
  %526 = load i32, ptr %EAX, align 4
  %527 = load ptr, ptr %MEMORY, align 4
  store i32 %526, ptr %EDI, align 4
  store ptr %527, ptr %MEMORY, align 4
  br label %528

528:                                              ; preds = %523
  %529 = load i32, ptr %NEXT_PC, align 4
  store i32 %529, ptr %PC, align 4
  %530 = add i32 %529, 2
  store i32 %530, ptr %NEXT_PC, align 4
  %531 = load i32, ptr %NEXT_PC, align 4
  %532 = sub i32 %531, 47
  %533 = load i32, ptr %NEXT_PC, align 4
  %534 = load ptr, ptr %MEMORY, align 4
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %536 = load i8, ptr %535, align 1
  %537 = icmp ne i8 %536, 0
  %538 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %537) #4
  %539 = zext i1 %538 to i8
  store i8 %539, ptr %BRANCH_TAKEN, align 1
  %540 = select i1 %538, i32 %532, i32 %533
  store i32 %540, ptr %NEXT_PC, align 4
  store ptr %534, ptr %MEMORY, align 4
  %541 = load i8, ptr %BRANCH_TAKEN, align 1
  %542 = icmp eq i8 %541, 1
  br i1 %542, label %236, label %437

543:                                              ; preds = %212
  %544 = load i32, ptr %NEXT_PC, align 4
  store i32 %544, ptr %PC, align 4
  %545 = add i32 %544, 3
  store i32 %545, ptr %NEXT_PC, align 4
  %546 = load i32, ptr %EBX, align 4
  %547 = load ptr, ptr %MEMORY, align 4
  %548 = sub i32 %546, 86
  %549 = icmp ult i32 %546, 86
  %550 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %549, i32 noundef %546, i32 noundef 86, i32 noundef %548) #3
  %551 = zext i1 %550 to i8
  %552 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %551, ptr %552, align 1
  %553 = trunc i32 %548 to i8
  %554 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %553)
  %555 = and i8 %554, 1
  %556 = xor i8 %555, 1
  %557 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %556, ptr %557, align 1
  %558 = xor i32 %548, %546
  %559 = xor i32 %558, 86
  %560 = trunc i32 %559 to i8
  %561 = lshr i8 %560, 4
  %562 = and i8 %561, 1
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %562, ptr %563, align 1
  %564 = icmp eq i32 %546, 86
  %565 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %564, i32 noundef %546, i32 noundef 86, i32 noundef %548) #3
  %566 = zext i1 %565 to i8
  %567 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %566, ptr %567, align 1
  %568 = icmp slt i32 %548, 0
  %569 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %568, i32 noundef %546, i32 noundef 86, i32 noundef %548) #3
  %570 = zext i1 %569 to i8
  %571 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %570, ptr %571, align 1
  %572 = xor i32 86, %546
  %573 = lshr i32 %572, 31
  %574 = lshr i32 %558, 31
  %575 = add nuw nsw i32 %574, %573
  %576 = icmp eq i32 %575, 2
  %577 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %576, i32 noundef %546, i32 noundef 86, i32 noundef %548) #3
  %578 = zext i1 %577 to i8
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %578, ptr %579, align 1
  store ptr %547, ptr %MEMORY, align 4
  br label %580

580:                                              ; preds = %543
  %581 = load i32, ptr %NEXT_PC, align 4
  store i32 %581, ptr %PC, align 4
  %582 = add i32 %581, 2
  store i32 %582, ptr %NEXT_PC, align 4
  %583 = load i32, ptr %NEXT_PC, align 4
  %584 = add i32 %583, 15
  %585 = load i32, ptr %NEXT_PC, align 4
  %586 = load ptr, ptr %MEMORY, align 4
  %587 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %588 = load i8, ptr %587, align 1
  %589 = icmp eq i8 %588, 0
  %590 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %589) #4
  %591 = zext i1 %590 to i8
  store i8 %591, ptr %BRANCH_TAKEN, align 1
  %592 = select i1 %590, i32 %584, i32 %585
  store i32 %592, ptr %NEXT_PC, align 4
  store ptr %586, ptr %MEMORY, align 4
  %593 = load i8, ptr %BRANCH_TAKEN, align 1
  %594 = icmp eq i8 %593, 1
  br i1 %594, label %595, label %626

595:                                              ; preds = %671, %580
  %596 = load i32, ptr %NEXT_PC, align 4
  store i32 %596, ptr %PC, align 4
  %597 = add i32 %596, 7
  store i32 %597, ptr %NEXT_PC, align 4
  %598 = load i32, ptr %EDI, align 4
  %599 = load i32, ptr %DSBASE, align 4
  %600 = add i32 %598, 8236
  %601 = add i32 %600, %599
  %602 = load ptr, ptr %MEMORY, align 4
  %603 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %602, i32 noundef %601) #3
  %604 = zext i8 %603 to i32
  %605 = zext i8 %603 to i32
  %606 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %604, i32 noundef 0, i32 noundef %605) #3
  %607 = zext i1 %606 to i8
  %608 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %607, ptr %608, align 1
  %609 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %603)
  %610 = and i8 %609, 1
  %611 = xor i8 %610, 1
  %612 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %611, ptr %612, align 1
  %613 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %613, align 1
  %614 = icmp eq i8 %603, 0
  %615 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %614, i32 noundef %604, i32 noundef 0, i32 noundef %605) #3
  %616 = zext i1 %615 to i8
  %617 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %616, ptr %617, align 1
  %618 = icmp slt i8 %603, 0
  %619 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %618, i32 noundef %604, i32 noundef 0, i32 noundef %605) #3
  %620 = zext i1 %619 to i8
  %621 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %620, ptr %621, align 1
  %622 = lshr i8 %603, 7
  %623 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %604, i32 noundef 0, i32 noundef %605) #3
  %624 = zext i1 %623 to i8
  %625 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %624, ptr %625, align 1
  store ptr %602, ptr %MEMORY, align 4
  br label %682

626:                                              ; preds = %580
  %627 = load i32, ptr %NEXT_PC, align 4
  store i32 %627, ptr %PC, align 4
  %628 = add i32 %627, 7
  store i32 %628, ptr %NEXT_PC, align 4
  %629 = load i32, ptr %EDI, align 4
  %630 = load i32, ptr %DSBASE, align 4
  %631 = add i32 %629, 5060
  %632 = add i32 %631, %630
  %633 = load ptr, ptr %MEMORY, align 4
  %634 = call noundef i32 @__remill_read_memory_32(ptr noundef %633, i32 noundef %632) #3
  %635 = sub i32 %634, 4
  %636 = icmp ult i32 %634, 4
  %637 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %636, i32 noundef %634, i32 noundef 4, i32 noundef %635) #3
  %638 = zext i1 %637 to i8
  %639 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %638, ptr %639, align 1
  %640 = trunc i32 %635 to i8
  %641 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %640)
  %642 = and i8 %641, 1
  %643 = xor i8 %642, 1
  %644 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %643, ptr %644, align 1
  %645 = xor i32 %635, %634
  %646 = xor i32 %645, 4
  %647 = trunc i32 %646 to i8
  %648 = lshr i8 %647, 4
  %649 = and i8 %648, 1
  %650 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %649, ptr %650, align 1
  %651 = icmp eq i32 %634, 4
  %652 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %651, i32 noundef %634, i32 noundef 4, i32 noundef %635) #3
  %653 = zext i1 %652 to i8
  %654 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %653, ptr %654, align 1
  %655 = icmp slt i32 %635, 0
  %656 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %655, i32 noundef %634, i32 noundef 4, i32 noundef %635) #3
  %657 = zext i1 %656 to i8
  %658 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %657, ptr %658, align 1
  %659 = xor i32 %634, 4
  %660 = lshr i32 %659, 31
  %661 = lshr i32 %645, 31
  %662 = add nuw nsw i32 %661, %660
  %663 = icmp eq i32 %662, 2
  %664 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %663, i32 noundef %634, i32 noundef 4, i32 noundef %635) #3
  %665 = zext i1 %664 to i8
  %666 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %665, ptr %666, align 1
  store ptr %633, ptr %MEMORY, align 4
  br label %667

667:                                              ; preds = %626
  %668 = load i32, ptr %NEXT_PC, align 4
  store i32 %668, ptr %PC, align 4
  %669 = add i32 %668, 5
  store i32 %669, ptr %NEXT_PC, align 4
  %670 = load ptr, ptr %MEMORY, align 4
  store i32 1, ptr %EAX, align 4
  store ptr %670, ptr %MEMORY, align 4
  br label %671

671:                                              ; preds = %667
  %672 = load i32, ptr %NEXT_PC, align 4
  store i32 %672, ptr %PC, align 4
  %673 = add i32 %672, 3
  store i32 %673, ptr %NEXT_PC, align 4
  %674 = load i32, ptr %EAX, align 4
  %675 = load ptr, ptr %MEMORY, align 4
  %676 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %677 = load i8, ptr %676, align 1
  %678 = icmp ne i8 %677, 0
  %679 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %678) #4
  %680 = load i32, ptr %ESI, align 4
  %681 = select i1 %679, i32 %674, i32 %680
  store i32 %681, ptr %ESI, align 4
  store ptr %675, ptr %MEMORY, align 4
  br label %595

682:                                              ; preds = %595
  %683 = load i32, ptr %NEXT_PC, align 4
  store i32 %683, ptr %PC, align 4
  %684 = add i32 %683, 6
  store i32 %684, ptr %NEXT_PC, align 4
  %685 = load i32, ptr %NEXT_PC, align 4
  %686 = add i32 %685, 695
  %687 = load i32, ptr %NEXT_PC, align 4
  %688 = load ptr, ptr %MEMORY, align 4
  %689 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %690 = load i8, ptr %689, align 1
  %691 = icmp eq i8 %690, 0
  %692 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %691) #4
  %693 = zext i1 %692 to i8
  store i8 %693, ptr %BRANCH_TAKEN, align 1
  %694 = select i1 %692, i32 %686, i32 %687
  store i32 %694, ptr %NEXT_PC, align 4
  store ptr %688, ptr %MEMORY, align 4
  %695 = load i8, ptr %BRANCH_TAKEN, align 1
  %696 = icmp eq i8 %695, 1
  br i1 %696, label %697, label %706

697:                                              ; preds = %5086, %5071, %4973, %737, %682
  %698 = load i32, ptr %NEXT_PC, align 4
  store i32 %698, ptr %PC, align 4
  %699 = add i32 %698, 3
  store i32 %699, ptr %NEXT_PC, align 4
  %700 = load i32, ptr %EBP, align 4
  %701 = load i32, ptr %SSBASE, align 4
  %702 = sub i32 %700, 4
  %703 = add i32 %702, %701
  %704 = load ptr, ptr %MEMORY, align 4
  %705 = call noundef i32 @__remill_read_memory_32(ptr noundef %704, i32 noundef %703) #3
  store i32 %705, ptr %ECX, align 4
  store ptr %704, ptr %MEMORY, align 4
  br label %5117

706:                                              ; preds = %682
  %707 = load i32, ptr %NEXT_PC, align 4
  store i32 %707, ptr %PC, align 4
  %708 = add i32 %707, 7
  store i32 %708, ptr %NEXT_PC, align 4
  %709 = load i32, ptr %EDI, align 4
  %710 = load i32, ptr %DSBASE, align 4
  %711 = add i32 %709, 8361
  %712 = add i32 %711, %710
  %713 = load ptr, ptr %MEMORY, align 4
  %714 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %713, i32 noundef %712) #3
  %715 = zext i8 %714 to i32
  %716 = zext i8 %714 to i32
  %717 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %715, i32 noundef 0, i32 noundef %716) #3
  %718 = zext i1 %717 to i8
  %719 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %718, ptr %719, align 1
  %720 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %714)
  %721 = and i8 %720, 1
  %722 = xor i8 %721, 1
  %723 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %722, ptr %723, align 1
  %724 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %724, align 1
  %725 = icmp eq i8 %714, 0
  %726 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %725, i32 noundef %715, i32 noundef 0, i32 noundef %716) #3
  %727 = zext i1 %726 to i8
  %728 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %727, ptr %728, align 1
  %729 = icmp slt i8 %714, 0
  %730 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %729, i32 noundef %715, i32 noundef 0, i32 noundef %716) #3
  %731 = zext i1 %730 to i8
  %732 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %731, ptr %732, align 1
  %733 = lshr i8 %714, 7
  %734 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %715, i32 noundef 0, i32 noundef %716) #3
  %735 = zext i1 %734 to i8
  %736 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %735, ptr %736, align 1
  store ptr %713, ptr %MEMORY, align 4
  br label %737

737:                                              ; preds = %706
  %738 = load i32, ptr %NEXT_PC, align 4
  store i32 %738, ptr %PC, align 4
  %739 = add i32 %738, 6
  store i32 %739, ptr %NEXT_PC, align 4
  %740 = load i32, ptr %NEXT_PC, align 4
  %741 = add i32 %740, 682
  %742 = load i32, ptr %NEXT_PC, align 4
  %743 = load ptr, ptr %MEMORY, align 4
  %744 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %745 = load i8, ptr %744, align 1
  %746 = icmp eq i8 %745, 0
  %747 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %746) #4
  %748 = zext i1 %747 to i8
  store i8 %748, ptr %BRANCH_TAKEN, align 1
  %749 = select i1 %747, i32 %741, i32 %742
  store i32 %749, ptr %NEXT_PC, align 4
  store ptr %743, ptr %MEMORY, align 4
  %750 = load i8, ptr %BRANCH_TAKEN, align 1
  %751 = icmp eq i8 %750, 1
  br i1 %751, label %697, label %752

752:                                              ; preds = %737
  %753 = load i32, ptr %NEXT_PC, align 4
  store i32 %753, ptr %PC, align 4
  %754 = add i32 %753, 5
  store i32 %754, ptr %NEXT_PC, align 4
  %755 = load i32, ptr %DSBASE, align 4
  %756 = add i32 13215224, %755
  %757 = load ptr, ptr %MEMORY, align 4
  %758 = call noundef i32 @__remill_read_memory_32(ptr noundef %757, i32 noundef %756) #3
  store i32 %758, ptr %EAX, align 4
  store ptr %757, ptr %MEMORY, align 4
  br label %759

759:                                              ; preds = %752
  %760 = load i32, ptr %NEXT_PC, align 4
  store i32 %760, ptr %PC, align 4
  %761 = add i32 %760, 6
  store i32 %761, ptr %NEXT_PC, align 4
  %762 = load i32, ptr %EBX, align 4
  %763 = load ptr, ptr %MEMORY, align 4
  %764 = and i32 32767, %762
  store i32 %764, ptr %EBX, align 4
  %765 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %765, align 1
  %766 = trunc i32 %764 to i8
  %767 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %766)
  %768 = and i8 %767, 1
  %769 = xor i8 %768, 1
  %770 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %769, ptr %770, align 1
  %771 = icmp eq i32 %764, 0
  %772 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %771, i32 noundef %762, i32 noundef 32767, i32 noundef %764) #3
  %773 = zext i1 %772 to i8
  %774 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %773, ptr %774, align 1
  %775 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %762, i32 noundef 32767, i32 noundef %764) #3
  %776 = zext i1 %775 to i8
  %777 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %776, ptr %777, align 1
  %778 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %778, align 1
  %779 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %779, align 1
  store ptr %763, ptr %MEMORY, align 4
  br label %780

780:                                              ; preds = %759
  %781 = load i32, ptr %NEXT_PC, align 4
  store i32 %781, ptr %PC, align 4
  %782 = add i32 %781, 7
  store i32 %782, ptr %NEXT_PC, align 4
  %783 = load i32, ptr %EAX, align 4
  %784 = load i32, ptr %DSBASE, align 4
  %785 = add i32 %783, 158428
  %786 = add i32 %785, %784
  %787 = load ptr, ptr %MEMORY, align 4
  %788 = call noundef i32 @__remill_read_memory_32(ptr noundef %787, i32 noundef %786) #3
  %789 = sub i32 %788, 28
  %790 = icmp ult i32 %788, 28
  %791 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %790, i32 noundef %788, i32 noundef 28, i32 noundef %789) #3
  %792 = zext i1 %791 to i8
  %793 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %792, ptr %793, align 1
  %794 = trunc i32 %789 to i8
  %795 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %794)
  %796 = and i8 %795, 1
  %797 = xor i8 %796, 1
  %798 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %797, ptr %798, align 1
  %799 = xor i32 %789, %788
  %800 = xor i32 %799, 28
  %801 = trunc i32 %800 to i8
  %802 = lshr i8 %801, 4
  %803 = and i8 %802, 1
  %804 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %803, ptr %804, align 1
  %805 = icmp eq i32 %788, 28
  %806 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %805, i32 noundef %788, i32 noundef 28, i32 noundef %789) #3
  %807 = zext i1 %806 to i8
  %808 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %807, ptr %808, align 1
  %809 = icmp slt i32 %789, 0
  %810 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %809, i32 noundef %788, i32 noundef 28, i32 noundef %789) #3
  %811 = zext i1 %810 to i8
  %812 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %811, ptr %812, align 1
  %813 = xor i32 %788, 28
  %814 = lshr i32 %813, 31
  %815 = lshr i32 %799, 31
  %816 = add nuw nsw i32 %815, %814
  %817 = icmp eq i32 %816, 2
  %818 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %817, i32 noundef %788, i32 noundef 28, i32 noundef %789) #3
  %819 = zext i1 %818 to i8
  %820 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %819, ptr %820, align 1
  store ptr %787, ptr %MEMORY, align 4
  br label %821

821:                                              ; preds = %780
  %822 = load i32, ptr %NEXT_PC, align 4
  store i32 %822, ptr %PC, align 4
  %823 = add i32 %822, 2
  store i32 %823, ptr %NEXT_PC, align 4
  %824 = load i32, ptr %NEXT_PC, align 4
  %825 = add i32 %824, 28
  %826 = load i32, ptr %NEXT_PC, align 4
  %827 = load ptr, ptr %MEMORY, align 4
  %828 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %829 = load i8, ptr %828, align 1
  %830 = icmp eq i8 %829, 0
  %831 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %830) #4
  %832 = zext i1 %831 to i8
  store i8 %832, ptr %BRANCH_TAKEN, align 1
  %833 = select i1 %831, i32 %825, i32 %826
  store i32 %833, ptr %NEXT_PC, align 4
  store ptr %827, ptr %MEMORY, align 4
  %834 = load i8, ptr %BRANCH_TAKEN, align 1
  %835 = icmp eq i8 %834, 1
  br i1 %835, label %836, label %873

836:                                              ; preds = %1081, %961, %821
  %837 = load i32, ptr %NEXT_PC, align 4
  store i32 %837, ptr %PC, align 4
  %838 = add i32 %837, 3
  store i32 %838, ptr %NEXT_PC, align 4
  %839 = load i32, ptr %EBX, align 4
  %840 = load ptr, ptr %MEMORY, align 4
  %841 = sub i32 %839, 21
  %842 = icmp ult i32 %839, 21
  %843 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %842, i32 noundef %839, i32 noundef 21, i32 noundef %841) #3
  %844 = zext i1 %843 to i8
  %845 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %844, ptr %845, align 1
  %846 = trunc i32 %841 to i8
  %847 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %846)
  %848 = and i8 %847, 1
  %849 = xor i8 %848, 1
  %850 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %849, ptr %850, align 1
  %851 = xor i32 %841, %839
  %852 = xor i32 %851, 21
  %853 = trunc i32 %852 to i8
  %854 = lshr i8 %853, 4
  %855 = and i8 %854, 1
  %856 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %855, ptr %856, align 1
  %857 = icmp eq i32 %839, 21
  %858 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %857, i32 noundef %839, i32 noundef 21, i32 noundef %841) #3
  %859 = zext i1 %858 to i8
  %860 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %859, ptr %860, align 1
  %861 = icmp slt i32 %841, 0
  %862 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %861, i32 noundef %839, i32 noundef 21, i32 noundef %841) #3
  %863 = zext i1 %862 to i8
  %864 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %863, ptr %864, align 1
  %865 = xor i32 21, %839
  %866 = lshr i32 %865, 31
  %867 = lshr i32 %851, 31
  %868 = add nuw nsw i32 %867, %866
  %869 = icmp eq i32 %868, 2
  %870 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %869, i32 noundef %839, i32 noundef 21, i32 noundef %841) #3
  %871 = zext i1 %870 to i8
  %872 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %871, ptr %872, align 1
  store ptr %840, ptr %MEMORY, align 4
  br label %1088

873:                                              ; preds = %821
  %874 = load i32, ptr %NEXT_PC, align 4
  store i32 %874, ptr %PC, align 4
  %875 = add i32 %874, 2
  store i32 %875, ptr %NEXT_PC, align 4
  %876 = load i32, ptr %EAX, align 4
  %877 = load i32, ptr %EAX, align 4
  %878 = load ptr, ptr %MEMORY, align 4
  %879 = xor i32 %877, %876
  store i32 %879, ptr %EAX, align 4
  %880 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %880, align 1
  %881 = trunc i32 %879 to i8
  %882 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %881)
  %883 = and i8 %882, 1
  %884 = xor i8 %883, 1
  %885 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %884, ptr %885, align 1
  %886 = icmp eq i32 %876, %877
  %887 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %886, i32 noundef %876, i32 noundef %877, i32 noundef %879) #3
  %888 = zext i1 %887 to i8
  %889 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %888, ptr %889, align 1
  %890 = icmp slt i32 %879, 0
  %891 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %890, i32 noundef %876, i32 noundef %877, i32 noundef %879) #3
  %892 = zext i1 %891 to i8
  %893 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %892, ptr %893, align 1
  %894 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %894, align 1
  %895 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %895, align 1
  %896 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %896, ptr %895, align 1
  store ptr %878, ptr %MEMORY, align 4
  br label %897

897:                                              ; preds = %873
  %898 = load i32, ptr %NEXT_PC, align 4
  store i32 %898, ptr %PC, align 4
  %899 = add i32 %898, 7
  store i32 %899, ptr %NEXT_PC, align 4
  %900 = load i32, ptr %EAX, align 4
  %901 = load i32, ptr %DSBASE, align 4
  %902 = add i32 %900, %901
  %903 = load ptr, ptr %MEMORY, align 4
  store ptr %903, ptr %MEMORY, align 4
  br label %904

904:                                              ; preds = %1066, %897
  %905 = load i32, ptr %NEXT_PC, align 4
  store i32 %905, ptr %PC, align 4
  %906 = add i32 %905, 6
  store i32 %906, ptr %NEXT_PC, align 4
  %907 = load i32, ptr %EBX, align 4
  %908 = load i32, ptr %EAX, align 4
  %909 = load i32, ptr %DSBASE, align 4
  %910 = add i32 %908, 12123872
  %911 = add i32 %910, %909
  %912 = load ptr, ptr %MEMORY, align 4
  %913 = call noundef i32 @__remill_read_memory_32(ptr noundef %912, i32 noundef %911) #3
  %914 = sub i32 %907, %913
  %915 = icmp ult i32 %907, %913
  %916 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %915, i32 noundef %907, i32 noundef %913, i32 noundef %914) #3
  %917 = zext i1 %916 to i8
  %918 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %917, ptr %918, align 1
  %919 = trunc i32 %914 to i8
  %920 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %919)
  %921 = and i8 %920, 1
  %922 = xor i8 %921, 1
  %923 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %922, ptr %923, align 1
  %924 = xor i32 %914, %907
  %925 = xor i32 %924, %913
  %926 = trunc i32 %925 to i8
  %927 = lshr i8 %926, 4
  %928 = and i8 %927, 1
  %929 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %928, ptr %929, align 1
  %930 = icmp eq i32 %907, %913
  %931 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %930, i32 noundef %907, i32 noundef %913, i32 noundef %914) #3
  %932 = zext i1 %931 to i8
  %933 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %932, ptr %933, align 1
  %934 = icmp slt i32 %914, 0
  %935 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %934, i32 noundef %907, i32 noundef %913, i32 noundef %914) #3
  %936 = zext i1 %935 to i8
  %937 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %936, ptr %937, align 1
  %938 = xor i32 %913, %907
  %939 = lshr i32 %938, 31
  %940 = lshr i32 %924, 31
  %941 = add nuw nsw i32 %940, %939
  %942 = icmp eq i32 %941, 2
  %943 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %942, i32 noundef %907, i32 noundef %913, i32 noundef %914) #3
  %944 = zext i1 %943 to i8
  %945 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %944, ptr %945, align 1
  store ptr %912, ptr %MEMORY, align 4
  br label %946

946:                                              ; preds = %904
  %947 = load i32, ptr %NEXT_PC, align 4
  store i32 %947, ptr %PC, align 4
  %948 = add i32 %947, 2
  store i32 %948, ptr %NEXT_PC, align 4
  %949 = load i32, ptr %NEXT_PC, align 4
  %950 = add i32 %949, 10
  %951 = load i32, ptr %NEXT_PC, align 4
  %952 = load ptr, ptr %MEMORY, align 4
  %953 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %954 = load i8, ptr %953, align 1
  %955 = icmp ne i8 %954, 0
  %956 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %955) #4
  %957 = zext i1 %956 to i8
  store i8 %957, ptr %BRANCH_TAKEN, align 1
  %958 = select i1 %956, i32 %950, i32 %951
  store i32 %958, ptr %NEXT_PC, align 4
  store ptr %952, ptr %MEMORY, align 4
  %959 = load i8, ptr %BRANCH_TAKEN, align 1
  %960 = icmp eq i8 %959, 1
  br i1 %960, label %961, label %992

961:                                              ; preds = %946
  %962 = load i32, ptr %NEXT_PC, align 4
  store i32 %962, ptr %PC, align 4
  %963 = add i32 %962, 1
  store i32 %963, ptr %NEXT_PC, align 4
  %964 = load i32, ptr %ESI, align 4
  %965 = load ptr, ptr %MEMORY, align 4
  %966 = add i32 %964, 1
  store i32 %966, ptr %ESI, align 4
  %967 = trunc i32 %966 to i8
  %968 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %967)
  %969 = and i8 %968, 1
  %970 = xor i8 %969, 1
  %971 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %970, ptr %971, align 1
  %972 = xor i32 %966, %964
  %973 = trunc i32 %972 to i8
  %974 = lshr i8 %973, 4
  %975 = and i8 %974, 1
  %976 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %975, ptr %976, align 1
  %977 = icmp eq i32 %966, 0
  %978 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %977, i32 noundef %964, i32 noundef 1, i32 noundef %966) #3
  %979 = zext i1 %978 to i8
  %980 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %979, ptr %980, align 1
  %981 = icmp slt i32 %966, 0
  %982 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %981, i32 noundef %964, i32 noundef 1, i32 noundef %966) #3
  %983 = zext i1 %982 to i8
  %984 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %983, ptr %984, align 1
  %985 = lshr i32 %972, 31
  %986 = lshr i32 %966, 31
  %987 = add nuw nsw i32 %985, %986
  %988 = icmp eq i32 %987, 2
  %989 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %988, i32 noundef %964, i32 noundef 1, i32 noundef %966) #3
  %990 = zext i1 %989 to i8
  %991 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %990, ptr %991, align 1
  store ptr %965, ptr %MEMORY, align 4
  br label %836

992:                                              ; preds = %946
  %993 = load i32, ptr %NEXT_PC, align 4
  store i32 %993, ptr %PC, align 4
  %994 = add i32 %993, 3
  store i32 %994, ptr %NEXT_PC, align 4
  %995 = load i32, ptr %EAX, align 4
  %996 = load ptr, ptr %MEMORY, align 4
  %997 = add i32 4, %995
  store i32 %997, ptr %EAX, align 4
  %998 = icmp ult i32 %997, %995
  %999 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %998, i32 noundef %995, i32 noundef 4, i32 noundef %997) #3
  %1000 = zext i1 %999 to i8
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1000, ptr %1001, align 1
  %1002 = trunc i32 %997 to i8
  %1003 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1002)
  %1004 = and i8 %1003, 1
  %1005 = xor i8 %1004, 1
  %1006 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1005, ptr %1006, align 1
  %1007 = xor i32 %997, %995
  %1008 = xor i32 %1007, 4
  %1009 = trunc i32 %1008 to i8
  %1010 = lshr i8 %1009, 4
  %1011 = and i8 %1010, 1
  %1012 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1011, ptr %1012, align 1
  %1013 = icmp eq i32 %997, 0
  %1014 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1013, i32 noundef %995, i32 noundef 4, i32 noundef %997) #3
  %1015 = zext i1 %1014 to i8
  %1016 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1015, ptr %1016, align 1
  %1017 = icmp slt i32 %997, 0
  %1018 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1017, i32 noundef %995, i32 noundef 4, i32 noundef %997) #3
  %1019 = zext i1 %1018 to i8
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1019, ptr %1020, align 1
  %1021 = lshr i32 %1007, 31
  %1022 = xor i32 %997, 4
  %1023 = lshr i32 %1022, 31
  %1024 = add nuw nsw i32 %1021, %1023
  %1025 = icmp eq i32 %1024, 2
  %1026 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1025, i32 noundef %995, i32 noundef 4, i32 noundef %997) #3
  %1027 = zext i1 %1026 to i8
  %1028 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1027, ptr %1028, align 1
  store ptr %996, ptr %MEMORY, align 4
  br label %1029

1029:                                             ; preds = %992
  %1030 = load i32, ptr %NEXT_PC, align 4
  store i32 %1030, ptr %PC, align 4
  %1031 = add i32 %1030, 3
  store i32 %1031, ptr %NEXT_PC, align 4
  %1032 = load i32, ptr %EAX, align 4
  %1033 = load ptr, ptr %MEMORY, align 4
  %1034 = sub i32 %1032, 40
  %1035 = icmp ult i32 %1032, 40
  %1036 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1035, i32 noundef %1032, i32 noundef 40, i32 noundef %1034) #3
  %1037 = zext i1 %1036 to i8
  %1038 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1037, ptr %1038, align 1
  %1039 = trunc i32 %1034 to i8
  %1040 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1039)
  %1041 = and i8 %1040, 1
  %1042 = xor i8 %1041, 1
  %1043 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1042, ptr %1043, align 1
  %1044 = xor i32 %1034, %1032
  %1045 = xor i32 %1044, 40
  %1046 = trunc i32 %1045 to i8
  %1047 = lshr i8 %1046, 4
  %1048 = and i8 %1047, 1
  %1049 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1048, ptr %1049, align 1
  %1050 = icmp eq i32 %1032, 40
  %1051 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1050, i32 noundef %1032, i32 noundef 40, i32 noundef %1034) #3
  %1052 = zext i1 %1051 to i8
  %1053 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1052, ptr %1053, align 1
  %1054 = icmp slt i32 %1034, 0
  %1055 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1054, i32 noundef %1032, i32 noundef 40, i32 noundef %1034) #3
  %1056 = zext i1 %1055 to i8
  %1057 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1056, ptr %1057, align 1
  %1058 = xor i32 40, %1032
  %1059 = lshr i32 %1058, 31
  %1060 = lshr i32 %1044, 31
  %1061 = add nuw nsw i32 %1060, %1059
  %1062 = icmp eq i32 %1061, 2
  %1063 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1062, i32 noundef %1032, i32 noundef 40, i32 noundef %1034) #3
  %1064 = zext i1 %1063 to i8
  %1065 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1064, ptr %1065, align 1
  store ptr %1033, ptr %MEMORY, align 4
  br label %1066

1066:                                             ; preds = %1029
  %1067 = load i32, ptr %NEXT_PC, align 4
  store i32 %1067, ptr %PC, align 4
  %1068 = add i32 %1067, 2
  store i32 %1068, ptr %NEXT_PC, align 4
  %1069 = load i32, ptr %NEXT_PC, align 4
  %1070 = sub i32 %1069, 16
  %1071 = load i32, ptr %NEXT_PC, align 4
  %1072 = load ptr, ptr %MEMORY, align 4
  %1073 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1074 = load i8, ptr %1073, align 1
  %1075 = icmp ne i8 %1074, 0
  %1076 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1075) #4
  %1077 = zext i1 %1076 to i8
  store i8 %1077, ptr %BRANCH_TAKEN, align 1
  %1078 = select i1 %1076, i32 %1070, i32 %1071
  store i32 %1078, ptr %NEXT_PC, align 4
  store ptr %1072, ptr %MEMORY, align 4
  %1079 = load i8, ptr %BRANCH_TAKEN, align 1
  %1080 = icmp eq i8 %1079, 1
  br i1 %1080, label %904, label %1081

1081:                                             ; preds = %1066
  %1082 = load i32, ptr %NEXT_PC, align 4
  store i32 %1082, ptr %PC, align 4
  %1083 = add i32 %1082, 2
  store i32 %1083, ptr %NEXT_PC, align 4
  %1084 = load i32, ptr %NEXT_PC, align 4
  %1085 = add i32 %1084, 1
  %1086 = load ptr, ptr %MEMORY, align 4
  %1087 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1085, ptr %1087, align 8
  store i32 %1085, ptr %NEXT_PC, align 4
  store ptr %1086, ptr %MEMORY, align 4
  br label %836

1088:                                             ; preds = %836
  %1089 = load i32, ptr %NEXT_PC, align 4
  store i32 %1089, ptr %PC, align 4
  %1090 = add i32 %1089, 6
  store i32 %1090, ptr %NEXT_PC, align 4
  %1091 = load i32, ptr %NEXT_PC, align 4
  %1092 = add i32 %1091, 316
  %1093 = load i32, ptr %NEXT_PC, align 4
  %1094 = load ptr, ptr %MEMORY, align 4
  %1095 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1096 = load i8, ptr %1095, align 1
  %1097 = icmp ne i8 %1096, 0
  %1098 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1097) #4
  %1099 = zext i1 %1098 to i8
  store i8 %1099, ptr %BRANCH_TAKEN, align 1
  %1100 = select i1 %1098, i32 %1092, i32 %1093
  store i32 %1100, ptr %NEXT_PC, align 4
  store ptr %1094, ptr %MEMORY, align 4
  %1101 = load i8, ptr %BRANCH_TAKEN, align 1
  %1102 = icmp eq i8 %1101, 1
  br i1 %1102, label %1103, label %1114

1103:                                             ; preds = %3088, %3043, %3020, %2924, %2492, %1203, %1151, %1088
  %1104 = load i32, ptr %NEXT_PC, align 4
  store i32 %1104, ptr %PC, align 4
  %1105 = add i32 %1104, 2
  store i32 %1105, ptr %NEXT_PC, align 4
  %1106 = load ptr, ptr %MEMORY, align 4
  %1107 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1108 = load i32, ptr %1107, align 8
  %1109 = add i32 %1108, -4
  %1110 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1111 = load i32, ptr %1110, align 8
  %1112 = add i32 %1109, %1111
  %1113 = call noundef ptr @__remill_write_memory_32(ptr noundef %1106, i32 noundef %1112, i32 noundef 0) #3
  store i32 %1109, ptr %1107, align 8
  store ptr %1113, ptr %MEMORY, align 4
  br label %3119

1114:                                             ; preds = %1088
  %1115 = load i32, ptr %NEXT_PC, align 4
  store i32 %1115, ptr %PC, align 4
  %1116 = add i32 %1115, 3
  store i32 %1116, ptr %NEXT_PC, align 4
  %1117 = load i32, ptr %EBX, align 4
  %1118 = load ptr, ptr %MEMORY, align 4
  %1119 = sub i32 %1117, 64
  %1120 = icmp ult i32 %1117, 64
  %1121 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1120, i32 noundef %1117, i32 noundef 64, i32 noundef %1119) #3
  %1122 = zext i1 %1121 to i8
  %1123 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1122, ptr %1123, align 1
  %1124 = trunc i32 %1119 to i8
  %1125 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1124)
  %1126 = and i8 %1125, 1
  %1127 = xor i8 %1126, 1
  %1128 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1127, ptr %1128, align 1
  %1129 = xor i32 %1119, %1117
  %1130 = xor i32 %1129, 64
  %1131 = trunc i32 %1130 to i8
  %1132 = lshr i8 %1131, 4
  %1133 = and i8 %1132, 1
  %1134 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1133, ptr %1134, align 1
  %1135 = icmp eq i32 %1117, 64
  %1136 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1135, i32 noundef %1117, i32 noundef 64, i32 noundef %1119) #3
  %1137 = zext i1 %1136 to i8
  %1138 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1137, ptr %1138, align 1
  %1139 = icmp slt i32 %1119, 0
  %1140 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1139, i32 noundef %1117, i32 noundef 64, i32 noundef %1119) #3
  %1141 = zext i1 %1140 to i8
  %1142 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1141, ptr %1142, align 1
  %1143 = xor i32 64, %1117
  %1144 = lshr i32 %1143, 31
  %1145 = lshr i32 %1129, 31
  %1146 = add nuw nsw i32 %1145, %1144
  %1147 = icmp eq i32 %1146, 2
  %1148 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1147, i32 noundef %1117, i32 noundef 64, i32 noundef %1119) #3
  %1149 = zext i1 %1148 to i8
  %1150 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1149, ptr %1150, align 1
  store ptr %1118, ptr %MEMORY, align 4
  br label %1151

1151:                                             ; preds = %1114
  %1152 = load i32, ptr %NEXT_PC, align 4
  store i32 %1152, ptr %PC, align 4
  %1153 = add i32 %1152, 6
  store i32 %1153, ptr %NEXT_PC, align 4
  %1154 = load i32, ptr %NEXT_PC, align 4
  %1155 = add i32 %1154, 307
  %1156 = load i32, ptr %NEXT_PC, align 4
  %1157 = load ptr, ptr %MEMORY, align 4
  %1158 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1159 = load i8, ptr %1158, align 1
  %1160 = icmp ne i8 %1159, 0
  %1161 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1160) #4
  %1162 = zext i1 %1161 to i8
  store i8 %1162, ptr %BRANCH_TAKEN, align 1
  %1163 = select i1 %1161, i32 %1155, i32 %1156
  store i32 %1163, ptr %NEXT_PC, align 4
  store ptr %1157, ptr %MEMORY, align 4
  %1164 = load i8, ptr %BRANCH_TAKEN, align 1
  %1165 = icmp eq i8 %1164, 1
  br i1 %1165, label %1103, label %1166

1166:                                             ; preds = %1151
  %1167 = load i32, ptr %NEXT_PC, align 4
  store i32 %1167, ptr %PC, align 4
  %1168 = add i32 %1167, 3
  store i32 %1168, ptr %NEXT_PC, align 4
  %1169 = load i32, ptr %EBX, align 4
  %1170 = load ptr, ptr %MEMORY, align 4
  %1171 = sub i32 %1169, 75
  %1172 = icmp ult i32 %1169, 75
  %1173 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1172, i32 noundef %1169, i32 noundef 75, i32 noundef %1171) #3
  %1174 = zext i1 %1173 to i8
  %1175 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1174, ptr %1175, align 1
  %1176 = trunc i32 %1171 to i8
  %1177 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1176)
  %1178 = and i8 %1177, 1
  %1179 = xor i8 %1178, 1
  %1180 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1179, ptr %1180, align 1
  %1181 = xor i32 %1171, %1169
  %1182 = xor i32 %1181, 75
  %1183 = trunc i32 %1182 to i8
  %1184 = lshr i8 %1183, 4
  %1185 = and i8 %1184, 1
  %1186 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1185, ptr %1186, align 1
  %1187 = icmp eq i32 %1169, 75
  %1188 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1187, i32 noundef %1169, i32 noundef 75, i32 noundef %1171) #3
  %1189 = zext i1 %1188 to i8
  %1190 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1189, ptr %1190, align 1
  %1191 = icmp slt i32 %1171, 0
  %1192 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1191, i32 noundef %1169, i32 noundef 75, i32 noundef %1171) #3
  %1193 = zext i1 %1192 to i8
  %1194 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1193, ptr %1194, align 1
  %1195 = xor i32 75, %1169
  %1196 = lshr i32 %1195, 31
  %1197 = lshr i32 %1181, 31
  %1198 = add nuw nsw i32 %1197, %1196
  %1199 = icmp eq i32 %1198, 2
  %1200 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1199, i32 noundef %1169, i32 noundef 75, i32 noundef %1171) #3
  %1201 = zext i1 %1200 to i8
  %1202 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1201, ptr %1202, align 1
  store ptr %1170, ptr %MEMORY, align 4
  br label %1203

1203:                                             ; preds = %1166
  %1204 = load i32, ptr %NEXT_PC, align 4
  store i32 %1204, ptr %PC, align 4
  %1205 = add i32 %1204, 6
  store i32 %1205, ptr %NEXT_PC, align 4
  %1206 = load i32, ptr %NEXT_PC, align 4
  %1207 = add i32 %1206, 298
  %1208 = load i32, ptr %NEXT_PC, align 4
  %1209 = load ptr, ptr %MEMORY, align 4
  %1210 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1211 = load i8, ptr %1210, align 1
  %1212 = icmp ne i8 %1211, 0
  %1213 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1212) #4
  %1214 = zext i1 %1213 to i8
  store i8 %1214, ptr %BRANCH_TAKEN, align 1
  %1215 = select i1 %1213, i32 %1207, i32 %1208
  store i32 %1215, ptr %NEXT_PC, align 4
  store ptr %1209, ptr %MEMORY, align 4
  %1216 = load i8, ptr %BRANCH_TAKEN, align 1
  %1217 = icmp eq i8 %1216, 1
  br i1 %1217, label %1103, label %1218

1218:                                             ; preds = %1203
  %1219 = load i32, ptr %NEXT_PC, align 4
  store i32 %1219, ptr %PC, align 4
  %1220 = add i32 %1219, 2
  store i32 %1220, ptr %NEXT_PC, align 4
  %1221 = load ptr, ptr %MEMORY, align 4
  %1222 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1223 = load i32, ptr %1222, align 8
  %1224 = add i32 %1223, -4
  %1225 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1226 = load i32, ptr %1225, align 8
  %1227 = add i32 %1224, %1226
  %1228 = call noundef ptr @__remill_write_memory_32(ptr noundef %1221, i32 noundef %1227, i32 noundef 21) #3
  store i32 %1224, ptr %1222, align 8
  store ptr %1228, ptr %MEMORY, align 4
  br label %1229

1229:                                             ; preds = %1218
  %1230 = load i32, ptr %NEXT_PC, align 4
  store i32 %1230, ptr %PC, align 4
  %1231 = add i32 %1230, 2
  store i32 %1231, ptr %NEXT_PC, align 4
  %1232 = load i32, ptr %EDI, align 4
  %1233 = load ptr, ptr %MEMORY, align 4
  store i32 %1232, ptr %ECX, align 4
  store ptr %1233, ptr %MEMORY, align 4
  br label %1234

1234:                                             ; preds = %1229
  %1235 = load i32, ptr %NEXT_PC, align 4
  store i32 %1235, ptr %PC, align 4
  %1236 = add i32 %1235, 5
  store i32 %1236, ptr %NEXT_PC, align 4
  %1237 = load i32, ptr %NEXT_PC, align 4
  %1238 = add i32 %1237, 1086586282
  %1239 = load i32, ptr %NEXT_PC, align 4
  %1240 = load ptr, ptr %MEMORY, align 4
  %1241 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1242 = load i32, ptr %1241, align 8
  %1243 = add i32 %1242, -4
  %1244 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1245 = load i32, ptr %1244, align 8
  %1246 = add i32 %1243, %1245
  %1247 = call noundef ptr @__remill_write_memory_32(ptr noundef %1240, i32 noundef %1246, i32 noundef %1239) #3
  store i32 %1243, ptr %1241, align 8
  %1248 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1238, ptr %1248, align 8
  store i32 %1238, ptr %NEXT_PC, align 4
  store i32 %1239, ptr %RETURN_PC, align 4
  store ptr %1247, ptr %MEMORY, align 4
  %1249 = load ptr, ptr %MEMORY, align 4
  %1250 = load i32, ptr %PC, align 4
  %1251 = call ptr @sub_7d42c0(ptr %state, i32 %1250, ptr %1249)
  %1252 = load i32, ptr %RETURN_PC, align 4
  store i32 %1252, ptr %NEXT_PC, align 4
  br label %1253

1253:                                             ; preds = %1234
  %1254 = load i32, ptr %NEXT_PC, align 4
  store i32 %1254, ptr %PC, align 4
  %1255 = add i32 %1254, 2
  store i32 %1255, ptr %NEXT_PC, align 4
  %1256 = load i32, ptr %EAX, align 4
  %1257 = load i32, ptr %EAX, align 4
  %1258 = load ptr, ptr %MEMORY, align 4
  %1259 = and i32 %1257, %1256
  %1260 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1260, align 1
  %1261 = trunc i32 %1259 to i8
  %1262 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1261)
  %1263 = and i8 %1262, 1
  %1264 = xor i8 %1263, 1
  %1265 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1264, ptr %1265, align 1
  %1266 = icmp eq i32 %1259, 0
  %1267 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1266, i32 noundef %1256, i32 noundef %1257, i32 noundef %1259) #3
  %1268 = zext i1 %1267 to i8
  %1269 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1268, ptr %1269, align 1
  %1270 = icmp slt i32 %1259, 0
  %1271 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1270, i32 noundef %1256, i32 noundef %1257, i32 noundef %1259) #3
  %1272 = zext i1 %1271 to i8
  %1273 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1272, ptr %1273, align 1
  %1274 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1274, align 1
  %1275 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1275, align 1
  %1276 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1276, ptr %1275, align 1
  store ptr %1258, ptr %MEMORY, align 4
  br label %1277

1277:                                             ; preds = %1253
  %1278 = load i32, ptr %NEXT_PC, align 4
  store i32 %1278, ptr %PC, align 4
  %1279 = add i32 %1278, 2
  store i32 %1279, ptr %NEXT_PC, align 4
  %1280 = load i32, ptr %NEXT_PC, align 4
  %1281 = add i32 %1280, 66
  %1282 = load i32, ptr %NEXT_PC, align 4
  %1283 = load ptr, ptr %MEMORY, align 4
  %1284 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1285 = load i8, ptr %1284, align 1
  %1286 = icmp ne i8 %1285, 0
  %1287 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1288 = load i8, ptr %1287, align 1
  %1289 = icmp ne i8 %1288, 0
  %1290 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1291 = load i8, ptr %1290, align 1
  %1292 = icmp ne i8 %1291, 0
  %1293 = xor i1 %1289, %1292
  %1294 = or i1 %1286, %1293
  %1295 = call zeroext i1 @__remill_compare_sle(i1 noundef zeroext %1294) #4
  %1296 = zext i1 %1295 to i8
  store i8 %1296, ptr %BRANCH_TAKEN, align 1
  %1297 = select i1 %1295, i32 %1281, i32 %1282
  store i32 %1297, ptr %NEXT_PC, align 4
  store ptr %1283, ptr %MEMORY, align 4
  %1298 = load i8, ptr %BRANCH_TAKEN, align 1
  %1299 = icmp eq i8 %1298, 1
  br i1 %1299, label %1300, label %1311

1300:                                             ; preds = %1658, %1598, %1483, %1277
  %1301 = load i32, ptr %NEXT_PC, align 4
  store i32 %1301, ptr %PC, align 4
  %1302 = add i32 %1301, 2
  store i32 %1302, ptr %NEXT_PC, align 4
  %1303 = load ptr, ptr %MEMORY, align 4
  %1304 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1305 = load i32, ptr %1304, align 8
  %1306 = add i32 %1305, -4
  %1307 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1308 = load i32, ptr %1307, align 8
  %1309 = add i32 %1306, %1308
  %1310 = call noundef ptr @__remill_write_memory_32(ptr noundef %1303, i32 noundef %1309, i32 noundef 64) #3
  store i32 %1306, ptr %1304, align 8
  store ptr %1310, ptr %MEMORY, align 4
  br label %1818

1311:                                             ; preds = %1277
  %1312 = load i32, ptr %NEXT_PC, align 4
  store i32 %1312, ptr %PC, align 4
  %1313 = add i32 %1312, 6
  store i32 %1313, ptr %NEXT_PC, align 4
  %1314 = load i32, ptr %DSBASE, align 4
  %1315 = add i32 13215224, %1314
  %1316 = load ptr, ptr %MEMORY, align 4
  %1317 = call noundef i32 @__remill_read_memory_32(ptr noundef %1316, i32 noundef %1315) #3
  store i32 %1317, ptr %ECX, align 4
  store ptr %1316, ptr %MEMORY, align 4
  br label %1318

1318:                                             ; preds = %1311
  %1319 = load i32, ptr %NEXT_PC, align 4
  store i32 %1319, ptr %PC, align 4
  %1320 = add i32 %1319, 6
  store i32 %1320, ptr %NEXT_PC, align 4
  %1321 = load i32, ptr %ECX, align 4
  %1322 = load i32, ptr %DSBASE, align 4
  %1323 = add i32 %1321, 156936
  %1324 = add i32 %1323, %1322
  %1325 = load ptr, ptr %MEMORY, align 4
  %1326 = call noundef i32 @__remill_read_memory_32(ptr noundef %1325, i32 noundef %1324) #3
  store i32 %1326, ptr %ECX, align 4
  store ptr %1325, ptr %MEMORY, align 4
  br label %1327

1327:                                             ; preds = %1318
  %1328 = load i32, ptr %NEXT_PC, align 4
  store i32 %1328, ptr %PC, align 4
  %1329 = add i32 %1328, 6
  store i32 %1329, ptr %NEXT_PC, align 4
  %1330 = load i32, ptr %ECX, align 4
  %1331 = load ptr, ptr %MEMORY, align 4
  %1332 = and i32 -2147483645, %1330
  store i32 %1332, ptr %ECX, align 4
  %1333 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1333, align 1
  %1334 = trunc i32 %1332 to i8
  %1335 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1334)
  %1336 = and i8 %1335, 1
  %1337 = xor i8 %1336, 1
  %1338 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1337, ptr %1338, align 1
  %1339 = icmp eq i32 %1332, 0
  %1340 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1339, i32 noundef %1330, i32 noundef -2147483645, i32 noundef %1332) #3
  %1341 = zext i1 %1340 to i8
  %1342 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1341, ptr %1342, align 1
  %1343 = icmp slt i32 %1332, 0
  %1344 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1343, i32 noundef %1330, i32 noundef -2147483645, i32 noundef %1332) #3
  %1345 = zext i1 %1344 to i8
  %1346 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1345, ptr %1346, align 1
  %1347 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1347, align 1
  %1348 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1348, align 1
  store ptr %1331, ptr %MEMORY, align 4
  br label %1349

1349:                                             ; preds = %1327
  %1350 = load i32, ptr %NEXT_PC, align 4
  store i32 %1350, ptr %PC, align 4
  %1351 = add i32 %1350, 2
  store i32 %1351, ptr %NEXT_PC, align 4
  %1352 = load i32, ptr %NEXT_PC, align 4
  %1353 = add i32 %1352, 5
  %1354 = load i32, ptr %NEXT_PC, align 4
  %1355 = load ptr, ptr %MEMORY, align 4
  %1356 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1357 = load i8, ptr %1356, align 1
  %1358 = icmp eq i8 %1357, 0
  %1359 = zext i1 %1358 to i8
  store i8 %1359, ptr %BRANCH_TAKEN, align 1
  %1360 = select i1 %1358, i32 %1353, i32 %1354
  store i32 %1360, ptr %NEXT_PC, align 4
  store ptr %1355, ptr %MEMORY, align 4
  %1361 = load i8, ptr %BRANCH_TAKEN, align 1
  %1362 = icmp eq i8 %1361, 1
  br i1 %1362, label %1363, label %1400

1363:                                             ; preds = %1452, %1349
  %1364 = load i32, ptr %NEXT_PC, align 4
  store i32 %1364, ptr %PC, align 4
  %1365 = add i32 %1364, 3
  store i32 %1365, ptr %NEXT_PC, align 4
  %1366 = load i32, ptr %EBX, align 4
  %1367 = load ptr, ptr %MEMORY, align 4
  %1368 = sub i32 %1366, 48
  %1369 = icmp ult i32 %1366, 48
  %1370 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1369, i32 noundef %1366, i32 noundef 48, i32 noundef %1368) #3
  %1371 = zext i1 %1370 to i8
  %1372 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1371, ptr %1372, align 1
  %1373 = trunc i32 %1368 to i8
  %1374 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1373)
  %1375 = and i8 %1374, 1
  %1376 = xor i8 %1375, 1
  %1377 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1376, ptr %1377, align 1
  %1378 = xor i32 %1368, %1366
  %1379 = xor i32 %1378, 48
  %1380 = trunc i32 %1379 to i8
  %1381 = lshr i8 %1380, 4
  %1382 = and i8 %1381, 1
  %1383 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1382, ptr %1383, align 1
  %1384 = icmp eq i32 %1366, 48
  %1385 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1384, i32 noundef %1366, i32 noundef 48, i32 noundef %1368) #3
  %1386 = zext i1 %1385 to i8
  %1387 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1386, ptr %1387, align 1
  %1388 = icmp slt i32 %1368, 0
  %1389 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1388, i32 noundef %1366, i32 noundef 48, i32 noundef %1368) #3
  %1390 = zext i1 %1389 to i8
  %1391 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1390, ptr %1391, align 1
  %1392 = xor i32 48, %1366
  %1393 = lshr i32 %1392, 31
  %1394 = lshr i32 %1378, 31
  %1395 = add nuw nsw i32 %1394, %1393
  %1396 = icmp eq i32 %1395, 2
  %1397 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1396, i32 noundef %1366, i32 noundef 48, i32 noundef %1368) #3
  %1398 = zext i1 %1397 to i8
  %1399 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1398, ptr %1399, align 1
  store ptr %1367, ptr %MEMORY, align 4
  br label %1483

1400:                                             ; preds = %1349
  %1401 = load i32, ptr %NEXT_PC, align 4
  store i32 %1401, ptr %PC, align 4
  %1402 = add i32 %1401, 1
  store i32 %1402, ptr %NEXT_PC, align 4
  %1403 = load i32, ptr %ECX, align 4
  %1404 = load ptr, ptr %MEMORY, align 4
  %1405 = add i32 %1403, -1
  store i32 %1405, ptr %ECX, align 4
  %1406 = trunc i32 %1405 to i8
  %1407 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1406)
  %1408 = and i8 %1407, 1
  %1409 = xor i8 %1408, 1
  %1410 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1409, ptr %1410, align 1
  %1411 = xor i32 %1405, %1403
  %1412 = trunc i32 %1411 to i8
  %1413 = lshr i8 %1412, 4
  %1414 = and i8 %1413, 1
  %1415 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1414, ptr %1415, align 1
  %1416 = icmp eq i32 %1405, 0
  %1417 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1416, i32 noundef %1403, i32 noundef 1, i32 noundef %1405) #3
  %1418 = zext i1 %1417 to i8
  %1419 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1418, ptr %1419, align 1
  %1420 = icmp slt i32 %1405, 0
  %1421 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1420, i32 noundef %1403, i32 noundef 1, i32 noundef %1405) #3
  %1422 = zext i1 %1421 to i8
  %1423 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1422, ptr %1423, align 1
  %1424 = lshr i32 %1403, 31
  %1425 = lshr i32 %1411, 31
  %1426 = add nuw nsw i32 %1425, %1424
  %1427 = icmp eq i32 %1426, 2
  %1428 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1427, i32 noundef %1403, i32 noundef 1, i32 noundef %1405) #3
  %1429 = zext i1 %1428 to i8
  %1430 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1429, ptr %1430, align 1
  store ptr %1404, ptr %MEMORY, align 4
  br label %1431

1431:                                             ; preds = %1400
  %1432 = load i32, ptr %NEXT_PC, align 4
  store i32 %1432, ptr %PC, align 4
  %1433 = add i32 %1432, 3
  store i32 %1433, ptr %NEXT_PC, align 4
  %1434 = load i32, ptr %ECX, align 4
  %1435 = load ptr, ptr %MEMORY, align 4
  %1436 = or i32 -4, %1434
  store i32 %1436, ptr %ECX, align 4
  %1437 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1437, align 1
  %1438 = trunc i32 %1436 to i8
  %1439 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1438)
  %1440 = and i8 %1439, 1
  %1441 = xor i8 %1440, 1
  %1442 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1441, ptr %1442, align 1
  %1443 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %1434, i32 noundef -4, i32 noundef %1436) #3
  %1444 = zext i1 %1443 to i8
  %1445 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1444, ptr %1445, align 1
  %1446 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext true, i32 noundef %1434, i32 noundef -4, i32 noundef %1436) #3
  %1447 = zext i1 %1446 to i8
  %1448 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1447, ptr %1448, align 1
  %1449 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1449, align 1
  %1450 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1450, align 1
  %1451 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1451, ptr %1450, align 1
  store ptr %1435, ptr %MEMORY, align 4
  br label %1452

1452:                                             ; preds = %1431
  %1453 = load i32, ptr %NEXT_PC, align 4
  store i32 %1453, ptr %PC, align 4
  %1454 = add i32 %1453, 1
  store i32 %1454, ptr %NEXT_PC, align 4
  %1455 = load i32, ptr %ECX, align 4
  %1456 = load ptr, ptr %MEMORY, align 4
  %1457 = add i32 %1455, 1
  store i32 %1457, ptr %ECX, align 4
  %1458 = trunc i32 %1457 to i8
  %1459 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1458)
  %1460 = and i8 %1459, 1
  %1461 = xor i8 %1460, 1
  %1462 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1461, ptr %1462, align 1
  %1463 = xor i32 %1457, %1455
  %1464 = trunc i32 %1463 to i8
  %1465 = lshr i8 %1464, 4
  %1466 = and i8 %1465, 1
  %1467 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1466, ptr %1467, align 1
  %1468 = icmp eq i32 %1457, 0
  %1469 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1468, i32 noundef %1455, i32 noundef 1, i32 noundef %1457) #3
  %1470 = zext i1 %1469 to i8
  %1471 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1470, ptr %1471, align 1
  %1472 = icmp slt i32 %1457, 0
  %1473 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1472, i32 noundef %1455, i32 noundef 1, i32 noundef %1457) #3
  %1474 = zext i1 %1473 to i8
  %1475 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1474, ptr %1475, align 1
  %1476 = lshr i32 %1463, 31
  %1477 = lshr i32 %1457, 31
  %1478 = add nuw nsw i32 %1476, %1477
  %1479 = icmp eq i32 %1478, 2
  %1480 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1479, i32 noundef %1455, i32 noundef 1, i32 noundef %1457) #3
  %1481 = zext i1 %1480 to i8
  %1482 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1481, ptr %1482, align 1
  store ptr %1456, ptr %MEMORY, align 4
  br label %1363

1483:                                             ; preds = %1363
  %1484 = load i32, ptr %NEXT_PC, align 4
  store i32 %1484, ptr %PC, align 4
  %1485 = add i32 %1484, 2
  store i32 %1485, ptr %NEXT_PC, align 4
  %1486 = load i32, ptr %NEXT_PC, align 4
  %1487 = add i32 %1486, 36
  %1488 = load i32, ptr %NEXT_PC, align 4
  %1489 = load ptr, ptr %MEMORY, align 4
  %1490 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1491 = load i8, ptr %1490, align 1
  %1492 = icmp eq i8 %1491, 0
  %1493 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1492) #4
  %1494 = zext i1 %1493 to i8
  store i8 %1494, ptr %BRANCH_TAKEN, align 1
  %1495 = select i1 %1493, i32 %1487, i32 %1488
  store i32 %1495, ptr %NEXT_PC, align 4
  store ptr %1489, ptr %MEMORY, align 4
  %1496 = load i8, ptr %BRANCH_TAKEN, align 1
  %1497 = icmp eq i8 %1496, 1
  br i1 %1497, label %1300, label %1498

1498:                                             ; preds = %1483
  %1499 = load i32, ptr %NEXT_PC, align 4
  store i32 %1499, ptr %PC, align 4
  %1500 = add i32 %1499, 3
  store i32 %1500, ptr %NEXT_PC, align 4
  %1501 = load i32, ptr %ECX, align 4
  %1502 = load ptr, ptr %MEMORY, align 4
  %1503 = sub i32 %1501, 2
  %1504 = icmp ult i32 %1501, 2
  %1505 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1504, i32 noundef %1501, i32 noundef 2, i32 noundef %1503) #3
  %1506 = zext i1 %1505 to i8
  %1507 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1506, ptr %1507, align 1
  %1508 = trunc i32 %1503 to i8
  %1509 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1508)
  %1510 = and i8 %1509, 1
  %1511 = xor i8 %1510, 1
  %1512 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1511, ptr %1512, align 1
  %1513 = xor i32 %1503, %1501
  %1514 = xor i32 %1513, 2
  %1515 = trunc i32 %1514 to i8
  %1516 = lshr i8 %1515, 4
  %1517 = and i8 %1516, 1
  %1518 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1517, ptr %1518, align 1
  %1519 = icmp eq i32 %1501, 2
  %1520 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1519, i32 noundef %1501, i32 noundef 2, i32 noundef %1503) #3
  %1521 = zext i1 %1520 to i8
  %1522 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1521, ptr %1522, align 1
  %1523 = icmp slt i32 %1503, 0
  %1524 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1523, i32 noundef %1501, i32 noundef 2, i32 noundef %1503) #3
  %1525 = zext i1 %1524 to i8
  %1526 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1525, ptr %1526, align 1
  %1527 = xor i32 2, %1501
  %1528 = lshr i32 %1527, 31
  %1529 = lshr i32 %1513, 31
  %1530 = add nuw nsw i32 %1529, %1528
  %1531 = icmp eq i32 %1530, 2
  %1532 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1531, i32 noundef %1501, i32 noundef 2, i32 noundef %1503) #3
  %1533 = zext i1 %1532 to i8
  %1534 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1533, ptr %1534, align 1
  store ptr %1502, ptr %MEMORY, align 4
  br label %1535

1535:                                             ; preds = %1498
  %1536 = load i32, ptr %NEXT_PC, align 4
  store i32 %1536, ptr %PC, align 4
  %1537 = add i32 %1536, 2
  store i32 %1537, ptr %NEXT_PC, align 4
  %1538 = load i32, ptr %NEXT_PC, align 4
  %1539 = add i32 %1538, 10
  %1540 = load i32, ptr %NEXT_PC, align 4
  %1541 = load ptr, ptr %MEMORY, align 4
  %1542 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1543 = load i8, ptr %1542, align 1
  %1544 = icmp ne i8 %1543, 0
  %1545 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1544) #4
  %1546 = zext i1 %1545 to i8
  store i8 %1546, ptr %BRANCH_TAKEN, align 1
  %1547 = select i1 %1545, i32 %1539, i32 %1540
  store i32 %1547, ptr %NEXT_PC, align 4
  store ptr %1541, ptr %MEMORY, align 4
  %1548 = load i8, ptr %BRANCH_TAKEN, align 1
  %1549 = icmp eq i8 %1548, 1
  br i1 %1549, label %1550, label %1561

1550:                                             ; preds = %1658, %1535
  %1551 = load i32, ptr %NEXT_PC, align 4
  store i32 %1551, ptr %PC, align 4
  %1552 = add i32 %1551, 1
  store i32 %1552, ptr %NEXT_PC, align 4
  %1553 = load ptr, ptr %MEMORY, align 4
  %1554 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1555 = load i32, ptr %1554, align 8
  %1556 = add i32 %1555, 4
  store i32 %1556, ptr %1554, align 8
  %1557 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1558 = load i32, ptr %1557, align 8
  %1559 = add i32 %1558, %1555
  %1560 = call noundef i32 @__remill_read_memory_32(ptr noundef %1553, i32 noundef %1559) #3
  store i32 %1560, ptr %EDI, align 4
  store ptr %1553, ptr %MEMORY, align 4
  br label %1673

1561:                                             ; preds = %1535
  %1562 = load i32, ptr %NEXT_PC, align 4
  store i32 %1562, ptr %PC, align 4
  %1563 = add i32 %1562, 3
  store i32 %1563, ptr %NEXT_PC, align 4
  %1564 = load i32, ptr %EAX, align 4
  %1565 = load ptr, ptr %MEMORY, align 4
  %1566 = sub i32 %1564, 1
  %1567 = icmp ult i32 %1564, 1
  %1568 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1567, i32 noundef %1564, i32 noundef 1, i32 noundef %1566) #3
  %1569 = zext i1 %1568 to i8
  %1570 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1569, ptr %1570, align 1
  %1571 = trunc i32 %1566 to i8
  %1572 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1571)
  %1573 = and i8 %1572, 1
  %1574 = xor i8 %1573, 1
  %1575 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1574, ptr %1575, align 1
  %1576 = xor i32 %1566, %1564
  %1577 = xor i32 %1576, 1
  %1578 = trunc i32 %1577 to i8
  %1579 = lshr i8 %1578, 4
  %1580 = and i8 %1579, 1
  %1581 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1580, ptr %1581, align 1
  %1582 = icmp eq i32 %1564, 1
  %1583 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1582, i32 noundef %1564, i32 noundef 1, i32 noundef %1566) #3
  %1584 = zext i1 %1583 to i8
  %1585 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1584, ptr %1585, align 1
  %1586 = icmp slt i32 %1566, 0
  %1587 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1586, i32 noundef %1564, i32 noundef 1, i32 noundef %1566) #3
  %1588 = zext i1 %1587 to i8
  %1589 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1588, ptr %1589, align 1
  %1590 = xor i32 1, %1564
  %1591 = lshr i32 %1590, 31
  %1592 = lshr i32 %1576, 31
  %1593 = add nuw nsw i32 %1592, %1591
  %1594 = icmp eq i32 %1593, 2
  %1595 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1594, i32 noundef %1564, i32 noundef 1, i32 noundef %1566) #3
  %1596 = zext i1 %1595 to i8
  %1597 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1596, ptr %1597, align 1
  store ptr %1565, ptr %MEMORY, align 4
  br label %1598

1598:                                             ; preds = %1561
  %1599 = load i32, ptr %NEXT_PC, align 4
  store i32 %1599, ptr %PC, align 4
  %1600 = add i32 %1599, 2
  store i32 %1600, ptr %NEXT_PC, align 4
  %1601 = load i32, ptr %NEXT_PC, align 4
  %1602 = add i32 %1601, 26
  %1603 = load i32, ptr %NEXT_PC, align 4
  %1604 = load ptr, ptr %MEMORY, align 4
  %1605 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1606 = load i8, ptr %1605, align 1
  %1607 = icmp ne i8 %1606, 0
  %1608 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1609 = load i8, ptr %1608, align 1
  %1610 = icmp ne i8 %1609, 0
  %1611 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1612 = load i8, ptr %1611, align 1
  %1613 = icmp ne i8 %1612, 0
  %1614 = xor i1 %1610, %1613
  %1615 = or i1 %1607, %1614
  %1616 = call zeroext i1 @__remill_compare_sle(i1 noundef zeroext %1615) #4
  %1617 = zext i1 %1616 to i8
  store i8 %1617, ptr %BRANCH_TAKEN, align 1
  %1618 = select i1 %1616, i32 %1602, i32 %1603
  store i32 %1618, ptr %NEXT_PC, align 4
  store ptr %1604, ptr %MEMORY, align 4
  %1619 = load i8, ptr %BRANCH_TAKEN, align 1
  %1620 = icmp eq i8 %1619, 1
  br i1 %1620, label %1300, label %1621

1621:                                             ; preds = %1598
  %1622 = load i32, ptr %NEXT_PC, align 4
  store i32 %1622, ptr %PC, align 4
  %1623 = add i32 %1622, 3
  store i32 %1623, ptr %NEXT_PC, align 4
  %1624 = load i32, ptr %ECX, align 4
  %1625 = load ptr, ptr %MEMORY, align 4
  %1626 = sub i32 %1624, 3
  %1627 = icmp ult i32 %1624, 3
  %1628 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1627, i32 noundef %1624, i32 noundef 3, i32 noundef %1626) #3
  %1629 = zext i1 %1628 to i8
  %1630 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1629, ptr %1630, align 1
  %1631 = trunc i32 %1626 to i8
  %1632 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1631)
  %1633 = and i8 %1632, 1
  %1634 = xor i8 %1633, 1
  %1635 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1634, ptr %1635, align 1
  %1636 = xor i32 %1626, %1624
  %1637 = xor i32 %1636, 3
  %1638 = trunc i32 %1637 to i8
  %1639 = lshr i8 %1638, 4
  %1640 = and i8 %1639, 1
  %1641 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1640, ptr %1641, align 1
  %1642 = icmp eq i32 %1624, 3
  %1643 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1642, i32 noundef %1624, i32 noundef 3, i32 noundef %1626) #3
  %1644 = zext i1 %1643 to i8
  %1645 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1644, ptr %1645, align 1
  %1646 = icmp slt i32 %1626, 0
  %1647 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1646, i32 noundef %1624, i32 noundef 3, i32 noundef %1626) #3
  %1648 = zext i1 %1647 to i8
  %1649 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1648, ptr %1649, align 1
  %1650 = xor i32 3, %1624
  %1651 = lshr i32 %1650, 31
  %1652 = lshr i32 %1636, 31
  %1653 = add nuw nsw i32 %1652, %1651
  %1654 = icmp eq i32 %1653, 2
  %1655 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1654, i32 noundef %1624, i32 noundef 3, i32 noundef %1626) #3
  %1656 = zext i1 %1655 to i8
  %1657 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1656, ptr %1657, align 1
  store ptr %1625, ptr %MEMORY, align 4
  br label %1658

1658:                                             ; preds = %1621
  %1659 = load i32, ptr %NEXT_PC, align 4
  store i32 %1659, ptr %PC, align 4
  %1660 = add i32 %1659, 2
  store i32 %1660, ptr %NEXT_PC, align 4
  %1661 = load i32, ptr %NEXT_PC, align 4
  %1662 = add i32 %1661, 21
  %1663 = load i32, ptr %NEXT_PC, align 4
  %1664 = load ptr, ptr %MEMORY, align 4
  %1665 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1666 = load i8, ptr %1665, align 1
  %1667 = icmp eq i8 %1666, 0
  %1668 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1667) #4
  %1669 = zext i1 %1668 to i8
  store i8 %1669, ptr %BRANCH_TAKEN, align 1
  %1670 = select i1 %1668, i32 %1662, i32 %1663
  store i32 %1670, ptr %NEXT_PC, align 4
  store ptr %1664, ptr %MEMORY, align 4
  %1671 = load i8, ptr %BRANCH_TAKEN, align 1
  %1672 = icmp eq i8 %1671, 1
  br i1 %1672, label %1300, label %1550

1673:                                             ; preds = %1550
  %1674 = load i32, ptr %NEXT_PC, align 4
  store i32 %1674, ptr %PC, align 4
  %1675 = add i32 %1674, 2
  store i32 %1675, ptr %NEXT_PC, align 4
  %1676 = load i32, ptr %EAX, align 4
  %1677 = load i32, ptr %ESI, align 4
  %1678 = load ptr, ptr %MEMORY, align 4
  %1679 = add i32 %1677, %1676
  store i32 %1679, ptr %EAX, align 4
  %1680 = icmp ult i32 %1679, %1676
  %1681 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1680, i32 noundef %1676, i32 noundef %1677, i32 noundef %1679) #3
  %1682 = zext i1 %1681 to i8
  %1683 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1682, ptr %1683, align 1
  %1684 = trunc i32 %1679 to i8
  %1685 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1684)
  %1686 = and i8 %1685, 1
  %1687 = xor i8 %1686, 1
  %1688 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1687, ptr %1688, align 1
  %1689 = xor i32 %1679, %1676
  %1690 = xor i32 %1689, %1677
  %1691 = trunc i32 %1690 to i8
  %1692 = lshr i8 %1691, 4
  %1693 = and i8 %1692, 1
  %1694 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1693, ptr %1694, align 1
  %1695 = icmp eq i32 %1679, 0
  %1696 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1695, i32 noundef %1676, i32 noundef %1677, i32 noundef %1679) #3
  %1697 = zext i1 %1696 to i8
  %1698 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1697, ptr %1698, align 1
  %1699 = icmp slt i32 %1679, 0
  %1700 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1699, i32 noundef %1676, i32 noundef %1677, i32 noundef %1679) #3
  %1701 = zext i1 %1700 to i8
  %1702 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1701, ptr %1702, align 1
  %1703 = lshr i32 %1689, 31
  %1704 = xor i32 %1679, %1677
  %1705 = lshr i32 %1704, 31
  %1706 = add nuw nsw i32 %1703, %1705
  %1707 = icmp eq i32 %1706, 2
  %1708 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1707, i32 noundef %1676, i32 noundef %1677, i32 noundef %1679) #3
  %1709 = zext i1 %1708 to i8
  %1710 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1709, ptr %1710, align 1
  store ptr %1678, ptr %MEMORY, align 4
  br label %1711

1711:                                             ; preds = %1673
  %1712 = load i32, ptr %NEXT_PC, align 4
  store i32 %1712, ptr %PC, align 4
  %1713 = add i32 %1712, 1
  store i32 %1713, ptr %NEXT_PC, align 4
  %1714 = load ptr, ptr %MEMORY, align 4
  %1715 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1716 = load i32, ptr %1715, align 8
  %1717 = add i32 %1716, 4
  store i32 %1717, ptr %1715, align 8
  %1718 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1719 = load i32, ptr %1718, align 8
  %1720 = add i32 %1719, %1716
  %1721 = call noundef i32 @__remill_read_memory_32(ptr noundef %1714, i32 noundef %1720) #3
  store i32 %1721, ptr %ESI, align 4
  store ptr %1714, ptr %MEMORY, align 4
  br label %1722

1722:                                             ; preds = %1711
  %1723 = load i32, ptr %NEXT_PC, align 4
  store i32 %1723, ptr %PC, align 4
  %1724 = add i32 %1723, 1
  store i32 %1724, ptr %NEXT_PC, align 4
  %1725 = load ptr, ptr %MEMORY, align 4
  %1726 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1727 = load i32, ptr %1726, align 8
  %1728 = add i32 %1727, 4
  store i32 %1728, ptr %1726, align 8
  %1729 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1730 = load i32, ptr %1729, align 8
  %1731 = add i32 %1730, %1727
  %1732 = call noundef i32 @__remill_read_memory_32(ptr noundef %1725, i32 noundef %1731) #3
  store i32 %1732, ptr %EBX, align 4
  store ptr %1725, ptr %MEMORY, align 4
  br label %1733

1733:                                             ; preds = %1722
  %1734 = load i32, ptr %NEXT_PC, align 4
  store i32 %1734, ptr %PC, align 4
  %1735 = add i32 %1734, 3
  store i32 %1735, ptr %NEXT_PC, align 4
  %1736 = load i32, ptr %EBP, align 4
  %1737 = load i32, ptr %SSBASE, align 4
  %1738 = sub i32 %1736, 4
  %1739 = add i32 %1738, %1737
  %1740 = load ptr, ptr %MEMORY, align 4
  %1741 = call noundef i32 @__remill_read_memory_32(ptr noundef %1740, i32 noundef %1739) #3
  store i32 %1741, ptr %ECX, align 4
  store ptr %1740, ptr %MEMORY, align 4
  br label %1742

1742:                                             ; preds = %1733
  %1743 = load i32, ptr %NEXT_PC, align 4
  store i32 %1743, ptr %PC, align 4
  %1744 = add i32 %1743, 2
  store i32 %1744, ptr %NEXT_PC, align 4
  %1745 = load i32, ptr %ECX, align 4
  %1746 = load i32, ptr %EBP, align 4
  %1747 = load ptr, ptr %MEMORY, align 4
  %1748 = xor i32 %1746, %1745
  store i32 %1748, ptr %ECX, align 4
  %1749 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1749, align 1
  %1750 = trunc i32 %1748 to i8
  %1751 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1750)
  %1752 = and i8 %1751, 1
  %1753 = xor i8 %1752, 1
  %1754 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1753, ptr %1754, align 1
  %1755 = icmp eq i32 %1745, %1746
  %1756 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1755, i32 noundef %1745, i32 noundef %1746, i32 noundef %1748) #3
  %1757 = zext i1 %1756 to i8
  %1758 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1757, ptr %1758, align 1
  %1759 = icmp slt i32 %1748, 0
  %1760 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1759, i32 noundef %1745, i32 noundef %1746, i32 noundef %1748) #3
  %1761 = zext i1 %1760 to i8
  %1762 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1761, ptr %1762, align 1
  %1763 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1763, align 1
  %1764 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1764, align 1
  %1765 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1765, ptr %1764, align 1
  store ptr %1747, ptr %MEMORY, align 4
  br label %1766

1766:                                             ; preds = %1742
  %1767 = load i32, ptr %NEXT_PC, align 4
  store i32 %1767, ptr %PC, align 4
  %1768 = add i32 %1767, 5
  store i32 %1768, ptr %NEXT_PC, align 4
  %1769 = load i32, ptr %NEXT_PC, align 4
  %1770 = add i32 %1769, 3390503
  %1771 = load i32, ptr %NEXT_PC, align 4
  %1772 = load ptr, ptr %MEMORY, align 4
  %1773 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1774 = load i32, ptr %1773, align 8
  %1775 = add i32 %1774, -4
  %1776 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1777 = load i32, ptr %1776, align 8
  %1778 = add i32 %1775, %1777
  %1779 = call noundef ptr @__remill_write_memory_32(ptr noundef %1772, i32 noundef %1778, i32 noundef %1771) #3
  store i32 %1775, ptr %1773, align 8
  %1780 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1770, ptr %1780, align 8
  store i32 %1770, ptr %NEXT_PC, align 4
  store i32 %1771, ptr %RETURN_PC, align 4
  store ptr %1779, ptr %MEMORY, align 4
  %1781 = load ptr, ptr %MEMORY, align 4
  %1782 = load i32, ptr %PC, align 4
  %1783 = call ptr @sub_b0fffe(ptr %state, i32 %1782, ptr %1781)
  %1784 = load i32, ptr %RETURN_PC, align 4
  store i32 %1784, ptr %NEXT_PC, align 4
  br label %1785

1785:                                             ; preds = %1766
  %1786 = load i32, ptr %NEXT_PC, align 4
  store i32 %1786, ptr %PC, align 4
  %1787 = add i32 %1786, 2
  store i32 %1787, ptr %NEXT_PC, align 4
  %1788 = load i32, ptr %EBP, align 4
  %1789 = load ptr, ptr %MEMORY, align 4
  store i32 %1788, ptr %ESP, align 4
  store ptr %1789, ptr %MEMORY, align 4
  br label %1790

1790:                                             ; preds = %1785
  %1791 = load i32, ptr %NEXT_PC, align 4
  store i32 %1791, ptr %PC, align 4
  %1792 = add i32 %1791, 1
  store i32 %1792, ptr %NEXT_PC, align 4
  %1793 = load ptr, ptr %MEMORY, align 4
  %1794 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1795 = load i32, ptr %1794, align 8
  %1796 = add i32 %1795, 4
  store i32 %1796, ptr %1794, align 8
  %1797 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1798 = load i32, ptr %1797, align 8
  %1799 = add i32 %1798, %1795
  %1800 = call noundef i32 @__remill_read_memory_32(ptr noundef %1793, i32 noundef %1799) #3
  store i32 %1800, ptr %EBP, align 4
  store ptr %1793, ptr %MEMORY, align 4
  br label %1801

1801:                                             ; preds = %1790
  %1802 = load i32, ptr %NEXT_PC, align 4
  store i32 %1802, ptr %PC, align 4
  %1803 = add i32 %1802, 3
  store i32 %1803, ptr %NEXT_PC, align 4
  %1804 = load ptr, ptr %MEMORY, align 4
  %1805 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1806 = load i32, ptr %1805, align 8
  %1807 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1808 = load i32, ptr %1807, align 8
  %1809 = add i32 %1808, %1806
  %1810 = call noundef i32 @__remill_read_memory_32(ptr noundef %1804, i32 noundef %1809) #3
  %1811 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1810, ptr %1811, align 8
  store i32 %1810, ptr %NEXT_PC, align 4
  %1812 = load i32, ptr %1805, align 8
  %1813 = add i32 8, %1812
  store i32 %1813, ptr %1805, align 8
  store ptr %1804, ptr %MEMORY, align 4
  %1814 = load i32, ptr %NEXT_PC, align 4
  store i32 %1814, ptr %PC, align 4
  %1815 = load ptr, ptr %MEMORY, align 4
  %1816 = load i32, ptr %PC, align 4
  %1817 = tail call ptr @__remill_function_return(ptr %state, i32 %1816, ptr %1815)
  ret ptr %1817

1818:                                             ; preds = %1300
  %1819 = load i32, ptr %NEXT_PC, align 4
  store i32 %1819, ptr %PC, align 4
  %1820 = add i32 %1819, 2
  store i32 %1820, ptr %NEXT_PC, align 4
  %1821 = load i32, ptr %EDI, align 4
  %1822 = load ptr, ptr %MEMORY, align 4
  store i32 %1821, ptr %ECX, align 4
  store ptr %1822, ptr %MEMORY, align 4
  br label %1823

1823:                                             ; preds = %1818
  %1824 = load i32, ptr %NEXT_PC, align 4
  store i32 %1824, ptr %PC, align 4
  %1825 = add i32 %1824, 5
  store i32 %1825, ptr %NEXT_PC, align 4
  %1826 = load i32, ptr %NEXT_PC, align 4
  %1827 = add i32 %1826, 1086586203
  %1828 = load i32, ptr %NEXT_PC, align 4
  %1829 = load ptr, ptr %MEMORY, align 4
  %1830 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1831 = load i32, ptr %1830, align 8
  %1832 = add i32 %1831, -4
  %1833 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1834 = load i32, ptr %1833, align 8
  %1835 = add i32 %1832, %1834
  %1836 = call noundef ptr @__remill_write_memory_32(ptr noundef %1829, i32 noundef %1835, i32 noundef %1828) #3
  store i32 %1832, ptr %1830, align 8
  %1837 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1827, ptr %1837, align 8
  store i32 %1827, ptr %NEXT_PC, align 4
  store i32 %1828, ptr %RETURN_PC, align 4
  store ptr %1836, ptr %MEMORY, align 4
  %1838 = load ptr, ptr %MEMORY, align 4
  %1839 = load i32, ptr %PC, align 4
  %1840 = call ptr @sub_7d42c0(ptr %state, i32 %1839, ptr %1838)
  %1841 = load i32, ptr %RETURN_PC, align 4
  store i32 %1841, ptr %NEXT_PC, align 4
  br label %1842

1842:                                             ; preds = %1823
  %1843 = load i32, ptr %NEXT_PC, align 4
  store i32 %1843, ptr %PC, align 4
  %1844 = add i32 %1843, 3
  store i32 %1844, ptr %NEXT_PC, align 4
  %1845 = load i32, ptr %EBP, align 4
  %1846 = load i32, ptr %SSBASE, align 4
  %1847 = sub i32 %1845, 24
  %1848 = add i32 %1847, %1846
  %1849 = load i32, ptr %EAX, align 4
  %1850 = load ptr, ptr %MEMORY, align 4
  %1851 = call noundef ptr @__remill_write_memory_32(ptr noundef %1850, i32 noundef %1848, i32 noundef %1849) #3
  store ptr %1851, ptr %MEMORY, align 4
  br label %1852

1852:                                             ; preds = %1842
  %1853 = load i32, ptr %NEXT_PC, align 4
  store i32 %1853, ptr %PC, align 4
  %1854 = add i32 %1853, 2
  store i32 %1854, ptr %NEXT_PC, align 4
  %1855 = load i32, ptr %EAX, align 4
  %1856 = load i32, ptr %EAX, align 4
  %1857 = load ptr, ptr %MEMORY, align 4
  %1858 = and i32 %1856, %1855
  %1859 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1859, align 1
  %1860 = trunc i32 %1858 to i8
  %1861 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1860)
  %1862 = and i8 %1861, 1
  %1863 = xor i8 %1862, 1
  %1864 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1863, ptr %1864, align 1
  %1865 = icmp eq i32 %1858, 0
  %1866 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1865, i32 noundef %1855, i32 noundef %1856, i32 noundef %1858) #3
  %1867 = zext i1 %1866 to i8
  %1868 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1867, ptr %1868, align 1
  %1869 = icmp slt i32 %1858, 0
  %1870 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1869, i32 noundef %1855, i32 noundef %1856, i32 noundef %1858) #3
  %1871 = zext i1 %1870 to i8
  %1872 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1871, ptr %1872, align 1
  %1873 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1873, align 1
  %1874 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1874, align 1
  %1875 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1875, ptr %1874, align 1
  store ptr %1857, ptr %MEMORY, align 4
  br label %1876

1876:                                             ; preds = %1852
  %1877 = load i32, ptr %NEXT_PC, align 4
  store i32 %1877, ptr %PC, align 4
  %1878 = add i32 %1877, 2
  store i32 %1878, ptr %NEXT_PC, align 4
  %1879 = load i32, ptr %NEXT_PC, align 4
  %1880 = add i32 %1879, 52
  %1881 = load i32, ptr %NEXT_PC, align 4
  %1882 = load ptr, ptr %MEMORY, align 4
  %1883 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1884 = load i8, ptr %1883, align 1
  %1885 = icmp ne i8 %1884, 0
  %1886 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1887 = load i8, ptr %1886, align 1
  %1888 = icmp ne i8 %1887, 0
  %1889 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1890 = load i8, ptr %1889, align 1
  %1891 = icmp ne i8 %1890, 0
  %1892 = xor i1 %1888, %1891
  %1893 = or i1 %1885, %1892
  %1894 = call zeroext i1 @__remill_compare_sle(i1 noundef zeroext %1893) #4
  %1895 = zext i1 %1894 to i8
  store i8 %1895, ptr %BRANCH_TAKEN, align 1
  %1896 = select i1 %1894, i32 %1880, i32 %1881
  store i32 %1896, ptr %NEXT_PC, align 4
  store ptr %1882, ptr %MEMORY, align 4
  %1897 = load i8, ptr %BRANCH_TAKEN, align 1
  %1898 = icmp eq i8 %1897, 1
  br i1 %1898, label %1899, label %1910

1899:                                             ; preds = %2221, %2206, %1876
  %1900 = load i32, ptr %NEXT_PC, align 4
  store i32 %1900, ptr %PC, align 4
  %1901 = add i32 %1900, 2
  store i32 %1901, ptr %NEXT_PC, align 4
  %1902 = load ptr, ptr %MEMORY, align 4
  %1903 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1904 = load i32, ptr %1903, align 8
  %1905 = add i32 %1904, -4
  %1906 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1907 = load i32, ptr %1906, align 8
  %1908 = add i32 %1905, %1907
  %1909 = call noundef ptr @__remill_write_memory_32(ptr noundef %1902, i32 noundef %1908, i32 noundef 75) #3
  store i32 %1905, ptr %1903, align 8
  store ptr %1909, ptr %MEMORY, align 4
  br label %2263

1910:                                             ; preds = %1876
  %1911 = load i32, ptr %NEXT_PC, align 4
  store i32 %1911, ptr %PC, align 4
  %1912 = add i32 %1911, 6
  store i32 %1912, ptr %NEXT_PC, align 4
  %1913 = load i32, ptr %DSBASE, align 4
  %1914 = add i32 13215224, %1913
  %1915 = load ptr, ptr %MEMORY, align 4
  %1916 = call noundef i32 @__remill_read_memory_32(ptr noundef %1915, i32 noundef %1914) #3
  store i32 %1916, ptr %ECX, align 4
  store ptr %1915, ptr %MEMORY, align 4
  br label %1917

1917:                                             ; preds = %1910
  %1918 = load i32, ptr %NEXT_PC, align 4
  store i32 %1918, ptr %PC, align 4
  %1919 = add i32 %1918, 5
  store i32 %1919, ptr %NEXT_PC, align 4
  %1920 = load ptr, ptr %MEMORY, align 4
  store i32 -1240768329, ptr %EAX, align 4
  store ptr %1920, ptr %MEMORY, align 4
  br label %1921

1921:                                             ; preds = %1917
  %1922 = load i32, ptr %NEXT_PC, align 4
  store i32 %1922, ptr %PC, align 4
  %1923 = add i32 %1922, 6
  store i32 %1923, ptr %NEXT_PC, align 4
  %1924 = load i32, ptr %ECX, align 4
  %1925 = load i32, ptr %DSBASE, align 4
  %1926 = add i32 %1924, 156936
  %1927 = add i32 %1926, %1925
  %1928 = load ptr, ptr %MEMORY, align 4
  %1929 = call noundef i32 @__remill_read_memory_32(ptr noundef %1928, i32 noundef %1927) #3
  store i32 %1929, ptr %ECX, align 4
  store ptr %1928, ptr %MEMORY, align 4
  br label %1930

1930:                                             ; preds = %1921
  %1931 = load i32, ptr %NEXT_PC, align 4
  store i32 %1931, ptr %PC, align 4
  %1932 = add i32 %1931, 2
  store i32 %1932, ptr %NEXT_PC, align 4
  %1933 = load i32, ptr %ECX, align 4
  %1934 = load ptr, ptr %MEMORY, align 4
  %1935 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %1936 = load i32, ptr %1935, align 8
  %1937 = sext i32 %1936 to i64
  %1938 = sext i32 %1933 to i64
  %1939 = mul nsw i64 %1937, %1938
  %1940 = trunc i64 %1939 to i32
  store i32 %1940, ptr %1935, align 8
  %1941 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %1942 = lshr i64 %1939, 32
  %1943 = trunc nuw i64 %1942 to i32
  store i32 %1943, ptr %1941, align 8
  %1944 = add nsw i64 %1939, -2147483648
  %1945 = icmp ult i64 %1944, -4294967296
  %1946 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1945, i32 noundef %1936, i32 noundef %1933, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %1939) #3
  %1947 = zext i1 %1946 to i8
  %1948 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1947, ptr %1948, align 1
  %1949 = call zeroext i8 @__remill_undefined_8() #3
  %1950 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1949, ptr %1950, align 1
  %1951 = call zeroext i8 @__remill_undefined_8() #3
  %1952 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1951, ptr %1952, align 1
  %1953 = call zeroext i8 @__remill_undefined_8() #3
  %1954 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1953, ptr %1954, align 1
  %1955 = call zeroext i8 @__remill_undefined_8() #3
  %1956 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1955, ptr %1956, align 1
  %1957 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1947, ptr %1957, align 1
  store ptr %1934, ptr %MEMORY, align 4
  br label %1958

1958:                                             ; preds = %1930
  %1959 = load i32, ptr %NEXT_PC, align 4
  store i32 %1959, ptr %PC, align 4
  %1960 = add i32 %1959, 2
  store i32 %1960, ptr %NEXT_PC, align 4
  %1961 = load i32, ptr %EDX, align 4
  %1962 = load i32, ptr %ECX, align 4
  %1963 = load ptr, ptr %MEMORY, align 4
  %1964 = add i32 %1962, %1961
  store i32 %1964, ptr %EDX, align 4
  %1965 = icmp ult i32 %1964, %1961
  %1966 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1965, i32 noundef %1961, i32 noundef %1962, i32 noundef %1964) #3
  %1967 = zext i1 %1966 to i8
  %1968 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1967, ptr %1968, align 1
  %1969 = trunc i32 %1964 to i8
  %1970 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1969)
  %1971 = and i8 %1970, 1
  %1972 = xor i8 %1971, 1
  %1973 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1972, ptr %1973, align 1
  %1974 = xor i32 %1964, %1961
  %1975 = xor i32 %1974, %1962
  %1976 = trunc i32 %1975 to i8
  %1977 = lshr i8 %1976, 4
  %1978 = and i8 %1977, 1
  %1979 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1978, ptr %1979, align 1
  %1980 = icmp eq i32 %1964, 0
  %1981 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1980, i32 noundef %1961, i32 noundef %1962, i32 noundef %1964) #3
  %1982 = zext i1 %1981 to i8
  %1983 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1982, ptr %1983, align 1
  %1984 = icmp slt i32 %1964, 0
  %1985 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1984, i32 noundef %1961, i32 noundef %1962, i32 noundef %1964) #3
  %1986 = zext i1 %1985 to i8
  %1987 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1986, ptr %1987, align 1
  %1988 = lshr i32 %1974, 31
  %1989 = xor i32 %1964, %1962
  %1990 = lshr i32 %1989, 31
  %1991 = add nuw nsw i32 %1988, %1990
  %1992 = icmp eq i32 %1991, 2
  %1993 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1992, i32 noundef %1961, i32 noundef %1962, i32 noundef %1964) #3
  %1994 = zext i1 %1993 to i8
  %1995 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1994, ptr %1995, align 1
  store ptr %1963, ptr %MEMORY, align 4
  br label %1996

1996:                                             ; preds = %1958
  %1997 = load i32, ptr %NEXT_PC, align 4
  store i32 %1997, ptr %PC, align 4
  %1998 = add i32 %1997, 5
  store i32 %1998, ptr %NEXT_PC, align 4
  %1999 = load ptr, ptr %MEMORY, align 4
  store i32 10, ptr %ECX, align 4
  store ptr %1999, ptr %MEMORY, align 4
  br label %2000

2000:                                             ; preds = %1996
  %2001 = load i32, ptr %NEXT_PC, align 4
  store i32 %2001, ptr %PC, align 4
  %2002 = add i32 %2001, 3
  store i32 %2002, ptr %NEXT_PC, align 4
  %2003 = load i32, ptr %EDX, align 4
  %2004 = load ptr, ptr %MEMORY, align 4
  %2005 = ashr i32 %2003, 5
  %2006 = call zeroext i8 @__remill_undefined_8() #4
  %2007 = icmp ne i8 %2006, 0
  %2008 = zext i1 %2007 to i8
  %2009 = ashr i32 %2005, 1
  store i32 %2009, ptr %EDX, align 4
  %2010 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2011 = trunc i32 %2005 to i8
  %2012 = and i8 %2011, 1
  store i8 %2012, ptr %2010, align 1
  %2013 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %2014 = trunc i32 %2009 to i8
  %2015 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2014)
  %2016 = and i8 %2015, 1
  %2017 = xor i8 %2016, 1
  store i8 %2017, ptr %2013, align 1
  %2018 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %2019 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2019, ptr %2018, align 1
  %2020 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2021 = icmp eq i32 %2009, 0
  %2022 = zext i1 %2021 to i8
  store i8 %2022, ptr %2020, align 1
  %2023 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %2024 = lshr i32 %2009, 31
  %2025 = trunc nuw nsw i32 %2024 to i8
  store i8 %2025, ptr %2023, align 1
  %2026 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2008, ptr %2026, align 1
  store ptr %2004, ptr %MEMORY, align 4
  br label %2027

2027:                                             ; preds = %2000
  %2028 = load i32, ptr %NEXT_PC, align 4
  store i32 %2028, ptr %PC, align 4
  %2029 = add i32 %2028, 2
  store i32 %2029, ptr %NEXT_PC, align 4
  %2030 = load i32, ptr %EDX, align 4
  %2031 = load ptr, ptr %MEMORY, align 4
  store i32 %2030, ptr %EAX, align 4
  store ptr %2031, ptr %MEMORY, align 4
  br label %2032

2032:                                             ; preds = %2027
  %2033 = load i32, ptr %NEXT_PC, align 4
  store i32 %2033, ptr %PC, align 4
  %2034 = add i32 %2033, 3
  store i32 %2034, ptr %NEXT_PC, align 4
  %2035 = load i32, ptr %EAX, align 4
  %2036 = load ptr, ptr %MEMORY, align 4
  %2037 = lshr i32 %2035, 30
  %2038 = call zeroext i8 @__remill_undefined_8() #4
  %2039 = icmp ne i8 %2038, 0
  %2040 = lshr i32 %2037, 1
  store i32 %2040, ptr %EAX, align 4
  %2041 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2042 = trunc i32 %2037 to i8
  %2043 = and i8 %2042, 1
  store i8 %2043, ptr %2041, align 1
  %2044 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %2045 = trunc i32 %2040 to i8
  %2046 = and i8 %2045, 1
  %2047 = xor i8 %2046, 1
  store i8 %2047, ptr %2044, align 1
  %2048 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %2049 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2049, ptr %2048, align 1
  %2050 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2051 = icmp eq i32 %2040, 0
  %2052 = zext i1 %2051 to i8
  store i8 %2052, ptr %2050, align 1
  %2053 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %2053, align 1
  %2054 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %2055 = zext i1 %2039 to i8
  store i8 %2055, ptr %2054, align 1
  store ptr %2036, ptr %MEMORY, align 4
  br label %2056

2056:                                             ; preds = %2032
  %2057 = load i32, ptr %NEXT_PC, align 4
  store i32 %2057, ptr %PC, align 4
  %2058 = add i32 %2057, 2
  store i32 %2058, ptr %NEXT_PC, align 4
  %2059 = load i32, ptr %EAX, align 4
  %2060 = load i32, ptr %EDX, align 4
  %2061 = load ptr, ptr %MEMORY, align 4
  %2062 = add i32 %2060, %2059
  store i32 %2062, ptr %EAX, align 4
  %2063 = icmp ult i32 %2062, %2059
  %2064 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2063, i32 noundef %2059, i32 noundef %2060, i32 noundef %2062) #3
  %2065 = zext i1 %2064 to i8
  %2066 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2065, ptr %2066, align 1
  %2067 = trunc i32 %2062 to i8
  %2068 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2067)
  %2069 = and i8 %2068, 1
  %2070 = xor i8 %2069, 1
  %2071 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2070, ptr %2071, align 1
  %2072 = xor i32 %2062, %2059
  %2073 = xor i32 %2072, %2060
  %2074 = trunc i32 %2073 to i8
  %2075 = lshr i8 %2074, 4
  %2076 = and i8 %2075, 1
  %2077 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2076, ptr %2077, align 1
  %2078 = icmp eq i32 %2062, 0
  %2079 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2078, i32 noundef %2059, i32 noundef %2060, i32 noundef %2062) #3
  %2080 = zext i1 %2079 to i8
  %2081 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2080, ptr %2081, align 1
  %2082 = icmp slt i32 %2062, 0
  %2083 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2082, i32 noundef %2059, i32 noundef %2060, i32 noundef %2062) #3
  %2084 = zext i1 %2083 to i8
  %2085 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2084, ptr %2085, align 1
  %2086 = lshr i32 %2072, 31
  %2087 = xor i32 %2062, %2060
  %2088 = lshr i32 %2087, 31
  %2089 = add nuw nsw i32 %2086, %2088
  %2090 = icmp eq i32 %2089, 2
  %2091 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2090, i32 noundef %2059, i32 noundef %2060, i32 noundef %2062) #3
  %2092 = zext i1 %2091 to i8
  %2093 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2092, ptr %2093, align 1
  store ptr %2061, ptr %MEMORY, align 4
  br label %2094

2094:                                             ; preds = %2056
  %2095 = load i32, ptr %NEXT_PC, align 4
  store i32 %2095, ptr %PC, align 4
  %2096 = add i32 %2095, 2
  store i32 %2096, ptr %NEXT_PC, align 4
  %2097 = load i32, ptr %EDX, align 4
  %2098 = load i32, ptr %EDX, align 4
  %2099 = load ptr, ptr %MEMORY, align 4
  %2100 = xor i32 %2098, %2097
  store i32 %2100, ptr %EDX, align 4
  %2101 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2101, align 1
  %2102 = trunc i32 %2100 to i8
  %2103 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2102)
  %2104 = and i8 %2103, 1
  %2105 = xor i8 %2104, 1
  %2106 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2105, ptr %2106, align 1
  %2107 = icmp eq i32 %2097, %2098
  %2108 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2107, i32 noundef %2097, i32 noundef %2098, i32 noundef %2100) #3
  %2109 = zext i1 %2108 to i8
  %2110 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2109, ptr %2110, align 1
  %2111 = icmp slt i32 %2100, 0
  %2112 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2111, i32 noundef %2097, i32 noundef %2098, i32 noundef %2100) #3
  %2113 = zext i1 %2112 to i8
  %2114 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2113, ptr %2114, align 1
  %2115 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2115, align 1
  %2116 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2116, align 1
  %2117 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2117, ptr %2116, align 1
  store ptr %2099, ptr %MEMORY, align 4
  br label %2118

2118:                                             ; preds = %2094
  %2119 = load i32, ptr %NEXT_PC, align 4
  store i32 %2119, ptr %PC, align 4
  %2120 = add i32 %2119, 2
  store i32 %2120, ptr %NEXT_PC, align 4
  %2121 = load i32, ptr %ECX, align 4
  %2122 = load i32, ptr %NEXT_PC, align 4
  %2123 = load ptr, ptr %MEMORY, align 4
  %2124 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %2125 = load i32, ptr %2124, align 8
  %2126 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %2127 = load i32, ptr %2126, align 8
  %2128 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2122, ptr %2128, align 8
  %2129 = icmp eq i32 %2121, 0
  br i1 %2129, label %2130, label %2132

2130:                                             ; preds = %2118
  %2131 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2122, ptr noundef %2123) #4
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

2132:                                             ; preds = %2118
  %2133 = zext i32 %2121 to i64
  %2134 = zext i32 %2127 to i64
  %2135 = shl nuw i64 %2134, 32
  %2136 = zext i32 %2125 to i64
  %2137 = or disjoint i64 %2135, %2136
  %2138 = freeze i64 %2137
  %2139 = freeze i64 %2133
  %2140 = udiv i64 %2138, %2139
  %2141 = icmp ult i64 %2140, 4294967296
  br i1 %2141, label %2144, label %2142

2142:                                             ; preds = %2132
  %2143 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %2122, ptr noundef %2123) #4
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

2144:                                             ; preds = %2132
  %2145 = trunc nuw i64 %2140 to i32
  %2146 = mul i64 %2140, %2139
  %2147 = sub i64 %2138, %2146
  %2148 = trunc nuw i64 %2147 to i32
  store i32 %2145, ptr %2124, align 8
  store i32 %2148, ptr %2126, align 8
  %2149 = call zeroext i8 @__remill_undefined_8() #4
  %2150 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2149, ptr %2150, align 1
  %2151 = call zeroext i8 @__remill_undefined_8() #4
  %2152 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2151, ptr %2152, align 1
  %2153 = call zeroext i8 @__remill_undefined_8() #4
  %2154 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2153, ptr %2154, align 1
  %2155 = call zeroext i8 @__remill_undefined_8() #4
  %2156 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2155, ptr %2156, align 1
  %2157 = call zeroext i8 @__remill_undefined_8() #4
  %2158 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2157, ptr %2158, align 1
  %2159 = call zeroext i8 @__remill_undefined_8() #4
  %2160 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2159, ptr %2160, align 1
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit: ; preds = %2144, %2142, %2130
  %2161 = phi ptr [ %2131, %2130 ], [ %2143, %2142 ], [ %2123, %2144 ]
  store ptr %2161, ptr %MEMORY, align 4
  br label %2162

2162:                                             ; preds = %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit
  %2163 = load i32, ptr %NEXT_PC, align 4
  store i32 %2163, ptr %PC, align 4
  %2164 = add i32 %2163, 7
  store i32 %2164, ptr %NEXT_PC, align 4
  %2165 = load i32, ptr %EBX, align 4
  %2166 = load i32, ptr %EDX, align 4
  %2167 = load i32, ptr %DSBASE, align 4
  %2168 = mul i32 %2166, 4
  %2169 = add i32 0, %2168
  %2170 = add i32 %2169, 12123872
  %2171 = add i32 %2170, %2167
  %2172 = load ptr, ptr %MEMORY, align 4
  %2173 = call noundef i32 @__remill_read_memory_32(ptr noundef %2172, i32 noundef %2171) #3
  %2174 = sub i32 %2165, %2173
  %2175 = icmp ult i32 %2165, %2173
  %2176 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2175, i32 noundef %2165, i32 noundef %2173, i32 noundef %2174) #3
  %2177 = zext i1 %2176 to i8
  %2178 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2177, ptr %2178, align 1
  %2179 = trunc i32 %2174 to i8
  %2180 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2179)
  %2181 = and i8 %2180, 1
  %2182 = xor i8 %2181, 1
  %2183 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2182, ptr %2183, align 1
  %2184 = xor i32 %2174, %2165
  %2185 = xor i32 %2184, %2173
  %2186 = trunc i32 %2185 to i8
  %2187 = lshr i8 %2186, 4
  %2188 = and i8 %2187, 1
  %2189 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2188, ptr %2189, align 1
  %2190 = icmp eq i32 %2165, %2173
  %2191 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2190, i32 noundef %2165, i32 noundef %2173, i32 noundef %2174) #3
  %2192 = zext i1 %2191 to i8
  %2193 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2192, ptr %2193, align 1
  %2194 = icmp slt i32 %2174, 0
  %2195 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2194, i32 noundef %2165, i32 noundef %2173, i32 noundef %2174) #3
  %2196 = zext i1 %2195 to i8
  %2197 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2196, ptr %2197, align 1
  %2198 = xor i32 %2173, %2165
  %2199 = lshr i32 %2198, 31
  %2200 = lshr i32 %2184, 31
  %2201 = add nuw nsw i32 %2200, %2199
  %2202 = icmp eq i32 %2201, 2
  %2203 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2202, i32 noundef %2165, i32 noundef %2173, i32 noundef %2174) #3
  %2204 = zext i1 %2203 to i8
  %2205 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2204, ptr %2205, align 1
  store ptr %2172, ptr %MEMORY, align 4
  br label %2206

2206:                                             ; preds = %2162
  %2207 = load i32, ptr %NEXT_PC, align 4
  store i32 %2207, ptr %PC, align 4
  %2208 = add i32 %2207, 2
  store i32 %2208, ptr %NEXT_PC, align 4
  %2209 = load i32, ptr %NEXT_PC, align 4
  %2210 = add i32 %2209, 3
  %2211 = load i32, ptr %NEXT_PC, align 4
  %2212 = load ptr, ptr %MEMORY, align 4
  %2213 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2214 = load i8, ptr %2213, align 1
  %2215 = icmp eq i8 %2214, 0
  %2216 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2215) #4
  %2217 = zext i1 %2216 to i8
  store i8 %2217, ptr %BRANCH_TAKEN, align 1
  %2218 = select i1 %2216, i32 %2210, i32 %2211
  store i32 %2218, ptr %NEXT_PC, align 4
  store ptr %2212, ptr %MEMORY, align 4
  %2219 = load i8, ptr %BRANCH_TAKEN, align 1
  %2220 = icmp eq i8 %2219, 1
  br i1 %2220, label %1899, label %2221

2221:                                             ; preds = %2206
  %2222 = load i32, ptr %NEXT_PC, align 4
  store i32 %2222, ptr %PC, align 4
  %2223 = add i32 %2222, 3
  store i32 %2223, ptr %NEXT_PC, align 4
  %2224 = load i32, ptr %ESI, align 4
  %2225 = load i32, ptr %EBP, align 4
  %2226 = load i32, ptr %SSBASE, align 4
  %2227 = sub i32 %2225, 24
  %2228 = add i32 %2227, %2226
  %2229 = load ptr, ptr %MEMORY, align 4
  %2230 = call noundef i32 @__remill_read_memory_32(ptr noundef %2229, i32 noundef %2228) #3
  %2231 = add i32 %2230, %2224
  store i32 %2231, ptr %ESI, align 4
  %2232 = icmp ult i32 %2231, %2224
  %2233 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2232, i32 noundef %2224, i32 noundef %2230, i32 noundef %2231) #3
  %2234 = zext i1 %2233 to i8
  %2235 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2234, ptr %2235, align 1
  %2236 = trunc i32 %2231 to i8
  %2237 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2236)
  %2238 = and i8 %2237, 1
  %2239 = xor i8 %2238, 1
  %2240 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2239, ptr %2240, align 1
  %2241 = xor i32 %2231, %2224
  %2242 = xor i32 %2241, %2230
  %2243 = trunc i32 %2242 to i8
  %2244 = lshr i8 %2243, 4
  %2245 = and i8 %2244, 1
  %2246 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2245, ptr %2246, align 1
  %2247 = icmp eq i32 %2231, 0
  %2248 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2247, i32 noundef %2224, i32 noundef %2230, i32 noundef %2231) #3
  %2249 = zext i1 %2248 to i8
  %2250 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2249, ptr %2250, align 1
  %2251 = icmp slt i32 %2231, 0
  %2252 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2251, i32 noundef %2224, i32 noundef %2230, i32 noundef %2231) #3
  %2253 = zext i1 %2252 to i8
  %2254 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2253, ptr %2254, align 1
  %2255 = lshr i32 %2241, 31
  %2256 = xor i32 %2231, %2230
  %2257 = lshr i32 %2256, 31
  %2258 = add nuw nsw i32 %2255, %2257
  %2259 = icmp eq i32 %2258, 2
  %2260 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2259, i32 noundef %2224, i32 noundef %2230, i32 noundef %2231) #3
  %2261 = zext i1 %2260 to i8
  %2262 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2261, ptr %2262, align 1
  store ptr %2229, ptr %MEMORY, align 4
  br label %1899

2263:                                             ; preds = %1899
  %2264 = load i32, ptr %NEXT_PC, align 4
  store i32 %2264, ptr %PC, align 4
  %2265 = add i32 %2264, 2
  store i32 %2265, ptr %NEXT_PC, align 4
  %2266 = load i32, ptr %EDI, align 4
  %2267 = load ptr, ptr %MEMORY, align 4
  store i32 %2266, ptr %ECX, align 4
  store ptr %2267, ptr %MEMORY, align 4
  br label %2268

2268:                                             ; preds = %2263
  %2269 = load i32, ptr %NEXT_PC, align 4
  store i32 %2269, ptr %PC, align 4
  %2270 = add i32 %2269, 5
  store i32 %2270, ptr %NEXT_PC, align 4
  %2271 = load i32, ptr %NEXT_PC, align 4
  %2272 = add i32 %2271, 1086586135
  %2273 = load i32, ptr %NEXT_PC, align 4
  %2274 = load ptr, ptr %MEMORY, align 4
  %2275 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2276 = load i32, ptr %2275, align 8
  %2277 = add i32 %2276, -4
  %2278 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2279 = load i32, ptr %2278, align 8
  %2280 = add i32 %2277, %2279
  %2281 = call noundef ptr @__remill_write_memory_32(ptr noundef %2274, i32 noundef %2280, i32 noundef %2273) #3
  store i32 %2277, ptr %2275, align 8
  %2282 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2272, ptr %2282, align 8
  store i32 %2272, ptr %NEXT_PC, align 4
  store i32 %2273, ptr %RETURN_PC, align 4
  store ptr %2281, ptr %MEMORY, align 4
  %2283 = load ptr, ptr %MEMORY, align 4
  %2284 = load i32, ptr %PC, align 4
  %2285 = call ptr @sub_7d42c0(ptr %state, i32 %2284, ptr %2283)
  %2286 = load i32, ptr %RETURN_PC, align 4
  store i32 %2286, ptr %NEXT_PC, align 4
  br label %2287

2287:                                             ; preds = %2268
  %2288 = load i32, ptr %NEXT_PC, align 4
  store i32 %2288, ptr %PC, align 4
  %2289 = add i32 %2288, 3
  store i32 %2289, ptr %NEXT_PC, align 4
  %2290 = load i32, ptr %EBP, align 4
  %2291 = load i32, ptr %SSBASE, align 4
  %2292 = sub i32 %2290, 24
  %2293 = add i32 %2292, %2291
  %2294 = load i32, ptr %EAX, align 4
  %2295 = load ptr, ptr %MEMORY, align 4
  %2296 = call noundef ptr @__remill_write_memory_32(ptr noundef %2295, i32 noundef %2293, i32 noundef %2294) #3
  store ptr %2296, ptr %MEMORY, align 4
  br label %2297

2297:                                             ; preds = %2287
  %2298 = load i32, ptr %NEXT_PC, align 4
  store i32 %2298, ptr %PC, align 4
  %2299 = add i32 %2298, 2
  store i32 %2299, ptr %NEXT_PC, align 4
  %2300 = load i32, ptr %EAX, align 4
  %2301 = load i32, ptr %EAX, align 4
  %2302 = load ptr, ptr %MEMORY, align 4
  %2303 = and i32 %2301, %2300
  %2304 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2304, align 1
  %2305 = trunc i32 %2303 to i8
  %2306 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2305)
  %2307 = and i8 %2306, 1
  %2308 = xor i8 %2307, 1
  %2309 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2308, ptr %2309, align 1
  %2310 = icmp eq i32 %2303, 0
  %2311 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2310, i32 noundef %2300, i32 noundef %2301, i32 noundef %2303) #3
  %2312 = zext i1 %2311 to i8
  %2313 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2312, ptr %2313, align 1
  %2314 = icmp slt i32 %2303, 0
  %2315 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2314, i32 noundef %2300, i32 noundef %2301, i32 noundef %2303) #3
  %2316 = zext i1 %2315 to i8
  %2317 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2316, ptr %2317, align 1
  %2318 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2318, align 1
  %2319 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2319, align 1
  %2320 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2320, ptr %2319, align 1
  store ptr %2302, ptr %MEMORY, align 4
  br label %2321

2321:                                             ; preds = %2297
  %2322 = load i32, ptr %NEXT_PC, align 4
  store i32 %2322, ptr %PC, align 4
  %2323 = add i32 %2322, 2
  store i32 %2323, ptr %NEXT_PC, align 4
  %2324 = load i32, ptr %NEXT_PC, align 4
  %2325 = add i32 %2324, 85
  %2326 = load i32, ptr %NEXT_PC, align 4
  %2327 = load ptr, ptr %MEMORY, align 4
  %2328 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2329 = load i8, ptr %2328, align 1
  %2330 = icmp ne i8 %2329, 0
  %2331 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %2332 = load i8, ptr %2331, align 1
  %2333 = icmp ne i8 %2332, 0
  %2334 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %2335 = load i8, ptr %2334, align 1
  %2336 = icmp ne i8 %2335, 0
  %2337 = xor i1 %2333, %2336
  %2338 = or i1 %2330, %2337
  %2339 = call zeroext i1 @__remill_compare_sle(i1 noundef zeroext %2338) #4
  %2340 = zext i1 %2339 to i8
  store i8 %2340, ptr %BRANCH_TAKEN, align 1
  %2341 = select i1 %2339, i32 %2325, i32 %2326
  store i32 %2341, ptr %NEXT_PC, align 4
  store ptr %2327, ptr %MEMORY, align 4
  %2342 = load i8, ptr %BRANCH_TAKEN, align 1
  %2343 = icmp eq i8 %2342, 1
  br i1 %2343, label %2344, label %2381

2344:                                             ; preds = %2755, %2740, %2575, %2321
  %2345 = load i32, ptr %NEXT_PC, align 4
  store i32 %2345, ptr %PC, align 4
  %2346 = add i32 %2345, 3
  store i32 %2346, ptr %NEXT_PC, align 4
  %2347 = load i32, ptr %EBX, align 4
  %2348 = load ptr, ptr %MEMORY, align 4
  %2349 = sub i32 %2347, 23
  %2350 = icmp ult i32 %2347, 23
  %2351 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2350, i32 noundef %2347, i32 noundef 23, i32 noundef %2349) #3
  %2352 = zext i1 %2351 to i8
  %2353 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2352, ptr %2353, align 1
  %2354 = trunc i32 %2349 to i8
  %2355 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2354)
  %2356 = and i8 %2355, 1
  %2357 = xor i8 %2356, 1
  %2358 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2357, ptr %2358, align 1
  %2359 = xor i32 %2349, %2347
  %2360 = xor i32 %2359, 23
  %2361 = trunc i32 %2360 to i8
  %2362 = lshr i8 %2361, 4
  %2363 = and i8 %2362, 1
  %2364 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2363, ptr %2364, align 1
  %2365 = icmp eq i32 %2347, 23
  %2366 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2365, i32 noundef %2347, i32 noundef 23, i32 noundef %2349) #3
  %2367 = zext i1 %2366 to i8
  %2368 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2367, ptr %2368, align 1
  %2369 = icmp slt i32 %2349, 0
  %2370 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2369, i32 noundef %2347, i32 noundef 23, i32 noundef %2349) #3
  %2371 = zext i1 %2370 to i8
  %2372 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2371, ptr %2372, align 1
  %2373 = xor i32 23, %2347
  %2374 = lshr i32 %2373, 31
  %2375 = lshr i32 %2359, 31
  %2376 = add nuw nsw i32 %2375, %2374
  %2377 = icmp eq i32 %2376, 2
  %2378 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2377, i32 noundef %2347, i32 noundef 23, i32 noundef %2349) #3
  %2379 = zext i1 %2378 to i8
  %2380 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2379, ptr %2380, align 1
  store ptr %2348, ptr %MEMORY, align 4
  br label %2797

2381:                                             ; preds = %2321
  %2382 = load i32, ptr %NEXT_PC, align 4
  store i32 %2382, ptr %PC, align 4
  %2383 = add i32 %2382, 6
  store i32 %2383, ptr %NEXT_PC, align 4
  %2384 = load i32, ptr %DSBASE, align 4
  %2385 = add i32 13215224, %2384
  %2386 = load ptr, ptr %MEMORY, align 4
  %2387 = call noundef i32 @__remill_read_memory_32(ptr noundef %2386, i32 noundef %2385) #3
  store i32 %2387, ptr %ECX, align 4
  store ptr %2386, ptr %MEMORY, align 4
  br label %2388

2388:                                             ; preds = %2381
  %2389 = load i32, ptr %NEXT_PC, align 4
  store i32 %2389, ptr %PC, align 4
  %2390 = add i32 %2389, 3
  store i32 %2390, ptr %NEXT_PC, align 4
  %2391 = load i32, ptr %EBX, align 4
  %2392 = load ptr, ptr %MEMORY, align 4
  %2393 = sub i32 %2391, 122
  %2394 = icmp ult i32 %2391, 122
  %2395 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2394, i32 noundef %2391, i32 noundef 122, i32 noundef %2393) #3
  %2396 = zext i1 %2395 to i8
  %2397 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2396, ptr %2397, align 1
  %2398 = trunc i32 %2393 to i8
  %2399 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2398)
  %2400 = and i8 %2399, 1
  %2401 = xor i8 %2400, 1
  %2402 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2401, ptr %2402, align 1
  %2403 = xor i32 %2393, %2391
  %2404 = xor i32 %2403, 122
  %2405 = trunc i32 %2404 to i8
  %2406 = lshr i8 %2405, 4
  %2407 = and i8 %2406, 1
  %2408 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2407, ptr %2408, align 1
  %2409 = icmp eq i32 %2391, 122
  %2410 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2409, i32 noundef %2391, i32 noundef 122, i32 noundef %2393) #3
  %2411 = zext i1 %2410 to i8
  %2412 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2411, ptr %2412, align 1
  %2413 = icmp slt i32 %2393, 0
  %2414 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2413, i32 noundef %2391, i32 noundef 122, i32 noundef %2393) #3
  %2415 = zext i1 %2414 to i8
  %2416 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2415, ptr %2416, align 1
  %2417 = xor i32 122, %2391
  %2418 = lshr i32 %2417, 31
  %2419 = lshr i32 %2403, 31
  %2420 = add nuw nsw i32 %2419, %2418
  %2421 = icmp eq i32 %2420, 2
  %2422 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2421, i32 noundef %2391, i32 noundef 122, i32 noundef %2393) #3
  %2423 = zext i1 %2422 to i8
  %2424 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2423, ptr %2424, align 1
  store ptr %2392, ptr %MEMORY, align 4
  br label %2425

2425:                                             ; preds = %2388
  %2426 = load i32, ptr %NEXT_PC, align 4
  store i32 %2426, ptr %PC, align 4
  %2427 = add i32 %2426, 2
  store i32 %2427, ptr %NEXT_PC, align 4
  %2428 = load i32, ptr %NEXT_PC, align 4
  %2429 = add i32 %2428, 9
  %2430 = load i32, ptr %NEXT_PC, align 4
  %2431 = load ptr, ptr %MEMORY, align 4
  %2432 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2433 = load i8, ptr %2432, align 1
  %2434 = icmp eq i8 %2433, 0
  %2435 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2434) #4
  %2436 = zext i1 %2435 to i8
  store i8 %2436, ptr %BRANCH_TAKEN, align 1
  %2437 = select i1 %2435, i32 %2429, i32 %2430
  store i32 %2437, ptr %NEXT_PC, align 4
  store ptr %2431, ptr %MEMORY, align 4
  %2438 = load i8, ptr %BRANCH_TAKEN, align 1
  %2439 = icmp eq i8 %2438, 1
  br i1 %2439, label %2440, label %2451

2440:                                             ; preds = %2492, %2425
  %2441 = load i32, ptr %NEXT_PC, align 4
  store i32 %2441, ptr %PC, align 4
  %2442 = add i32 %2441, 2
  store i32 %2442, ptr %NEXT_PC, align 4
  %2443 = load ptr, ptr %MEMORY, align 4
  %2444 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2445 = load i32, ptr %2444, align 8
  %2446 = add i32 %2445, -4
  %2447 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2448 = load i32, ptr %2447, align 8
  %2449 = add i32 %2446, %2448
  %2450 = call noundef ptr @__remill_write_memory_32(ptr noundef %2443, i32 noundef %2449, i32 noundef -1) #3
  store i32 %2446, ptr %2444, align 8
  store ptr %2450, ptr %MEMORY, align 4
  br label %2507

2451:                                             ; preds = %2425
  %2452 = load i32, ptr %NEXT_PC, align 4
  store i32 %2452, ptr %PC, align 4
  %2453 = add i32 %2452, 7
  store i32 %2453, ptr %NEXT_PC, align 4
  %2454 = load i32, ptr %ECX, align 4
  %2455 = load i32, ptr %DSBASE, align 4
  %2456 = add i32 %2454, 157076
  %2457 = add i32 %2456, %2455
  %2458 = load ptr, ptr %MEMORY, align 4
  %2459 = call noundef i32 @__remill_read_memory_32(ptr noundef %2458, i32 noundef %2457) #3
  %2460 = sub i32 %2459, 41
  %2461 = icmp ult i32 %2459, 41
  %2462 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2461, i32 noundef %2459, i32 noundef 41, i32 noundef %2460) #3
  %2463 = zext i1 %2462 to i8
  %2464 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2463, ptr %2464, align 1
  %2465 = trunc i32 %2460 to i8
  %2466 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2465)
  %2467 = and i8 %2466, 1
  %2468 = xor i8 %2467, 1
  %2469 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2468, ptr %2469, align 1
  %2470 = xor i32 %2460, %2459
  %2471 = xor i32 %2470, 41
  %2472 = trunc i32 %2471 to i8
  %2473 = lshr i8 %2472, 4
  %2474 = and i8 %2473, 1
  %2475 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2474, ptr %2475, align 1
  %2476 = icmp eq i32 %2459, 41
  %2477 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2476, i32 noundef %2459, i32 noundef 41, i32 noundef %2460) #3
  %2478 = zext i1 %2477 to i8
  %2479 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2478, ptr %2479, align 1
  %2480 = icmp slt i32 %2460, 0
  %2481 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2480, i32 noundef %2459, i32 noundef 41, i32 noundef %2460) #3
  %2482 = zext i1 %2481 to i8
  %2483 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2482, ptr %2483, align 1
  %2484 = xor i32 %2459, 41
  %2485 = lshr i32 %2484, 31
  %2486 = lshr i32 %2470, 31
  %2487 = add nuw nsw i32 %2486, %2485
  %2488 = icmp eq i32 %2487, 2
  %2489 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2488, i32 noundef %2459, i32 noundef 41, i32 noundef %2460) #3
  %2490 = zext i1 %2489 to i8
  %2491 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2490, ptr %2491, align 1
  store ptr %2458, ptr %MEMORY, align 4
  br label %2492

2492:                                             ; preds = %2451
  %2493 = load i32, ptr %NEXT_PC, align 4
  store i32 %2493, ptr %PC, align 4
  %2494 = add i32 %2493, 2
  store i32 %2494, ptr %NEXT_PC, align 4
  %2495 = load i32, ptr %NEXT_PC, align 4
  %2496 = add i32 %2495, 115
  %2497 = load i32, ptr %NEXT_PC, align 4
  %2498 = load ptr, ptr %MEMORY, align 4
  %2499 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2500 = load i8, ptr %2499, align 1
  %2501 = icmp ne i8 %2500, 0
  %2502 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2501) #4
  %2503 = zext i1 %2502 to i8
  store i8 %2503, ptr %BRANCH_TAKEN, align 1
  %2504 = select i1 %2502, i32 %2496, i32 %2497
  store i32 %2504, ptr %NEXT_PC, align 4
  store ptr %2498, ptr %MEMORY, align 4
  %2505 = load i8, ptr %BRANCH_TAKEN, align 1
  %2506 = icmp eq i8 %2505, 1
  br i1 %2506, label %1103, label %2440

2507:                                             ; preds = %2440
  %2508 = load i32, ptr %NEXT_PC, align 4
  store i32 %2508, ptr %PC, align 4
  %2509 = add i32 %2508, 6
  store i32 %2509, ptr %NEXT_PC, align 4
  %2510 = load i32, ptr %ECX, align 4
  %2511 = load i32, ptr %DSBASE, align 4
  %2512 = add i32 %2510, 99076
  %2513 = add i32 %2512, %2511
  %2514 = load ptr, ptr %MEMORY, align 4
  %2515 = call noundef i32 @__remill_read_memory_32(ptr noundef %2514, i32 noundef %2513) #3
  %2516 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2517 = load i32, ptr %2516, align 8
  %2518 = add i32 %2517, -4
  %2519 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2520 = load i32, ptr %2519, align 8
  %2521 = add i32 %2518, %2520
  %2522 = call noundef ptr @__remill_write_memory_32(ptr noundef %2514, i32 noundef %2521, i32 noundef %2515) #3
  store i32 %2518, ptr %2516, align 8
  store ptr %2522, ptr %MEMORY, align 4
  br label %2523

2523:                                             ; preds = %2507
  %2524 = load i32, ptr %NEXT_PC, align 4
  store i32 %2524, ptr %PC, align 4
  %2525 = add i32 %2524, 5
  store i32 %2525, ptr %NEXT_PC, align 4
  %2526 = load i32, ptr %NEXT_PC, align 4
  %2527 = sub i32 %2526, 573138
  %2528 = load i32, ptr %NEXT_PC, align 4
  %2529 = load ptr, ptr %MEMORY, align 4
  %2530 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2531 = load i32, ptr %2530, align 8
  %2532 = add i32 %2531, -4
  %2533 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2534 = load i32, ptr %2533, align 8
  %2535 = add i32 %2532, %2534
  %2536 = call noundef ptr @__remill_write_memory_32(ptr noundef %2529, i32 noundef %2535, i32 noundef %2528) #3
  store i32 %2532, ptr %2530, align 8
  %2537 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2527, ptr %2537, align 8
  store i32 %2527, ptr %NEXT_PC, align 4
  store i32 %2528, ptr %RETURN_PC, align 4
  store ptr %2536, ptr %MEMORY, align 4
  %2538 = load ptr, ptr %MEMORY, align 4
  %2539 = load i32, ptr %PC, align 4
  %2540 = call ptr @sub_748580(ptr %state, i32 %2539, ptr %2538)
  %2541 = load i32, ptr %RETURN_PC, align 4
  store i32 %2541, ptr %NEXT_PC, align 4
  br label %2542

2542:                                             ; preds = %2523
  %2543 = load i32, ptr %NEXT_PC, align 4
  store i32 %2543, ptr %PC, align 4
  %2544 = add i32 %2543, 3
  store i32 %2544, ptr %NEXT_PC, align 4
  %2545 = load i32, ptr %EAX, align 4
  %2546 = load i32, ptr %DSBASE, align 4
  %2547 = add i32 %2545, 92
  %2548 = add i32 %2547, %2546
  %2549 = load ptr, ptr %MEMORY, align 4
  %2550 = call noundef i32 @__remill_read_memory_32(ptr noundef %2549, i32 noundef %2548) #3
  store i32 %2550, ptr %EAX, align 4
  store ptr %2549, ptr %MEMORY, align 4
  br label %2551

2551:                                             ; preds = %2542
  %2552 = load i32, ptr %NEXT_PC, align 4
  store i32 %2552, ptr %PC, align 4
  %2553 = add i32 %2552, 2
  store i32 %2553, ptr %NEXT_PC, align 4
  %2554 = load i32, ptr %EAX, align 4
  %2555 = load i32, ptr %EAX, align 4
  %2556 = load ptr, ptr %MEMORY, align 4
  %2557 = and i32 %2555, %2554
  %2558 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2558, align 1
  %2559 = trunc i32 %2557 to i8
  %2560 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2559)
  %2561 = and i8 %2560, 1
  %2562 = xor i8 %2561, 1
  %2563 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2562, ptr %2563, align 1
  %2564 = icmp eq i32 %2557, 0
  %2565 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2564, i32 noundef %2554, i32 noundef %2555, i32 noundef %2557) #3
  %2566 = zext i1 %2565 to i8
  %2567 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2566, ptr %2567, align 1
  %2568 = icmp slt i32 %2557, 0
  %2569 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2568, i32 noundef %2554, i32 noundef %2555, i32 noundef %2557) #3
  %2570 = zext i1 %2569 to i8
  %2571 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2570, ptr %2571, align 1
  %2572 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2572, align 1
  %2573 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2573, align 1
  %2574 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2574, ptr %2573, align 1
  store ptr %2556, ptr %MEMORY, align 4
  br label %2575

2575:                                             ; preds = %2551
  %2576 = load i32, ptr %NEXT_PC, align 4
  store i32 %2576, ptr %PC, align 4
  %2577 = add i32 %2576, 2
  store i32 %2577, ptr %NEXT_PC, align 4
  %2578 = load i32, ptr %NEXT_PC, align 4
  %2579 = add i32 %2578, 45
  %2580 = load i32, ptr %NEXT_PC, align 4
  %2581 = load ptr, ptr %MEMORY, align 4
  %2582 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2583 = load i8, ptr %2582, align 1
  %2584 = icmp ne i8 %2583, 0
  %2585 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2584) #4
  %2586 = zext i1 %2585 to i8
  store i8 %2586, ptr %BRANCH_TAKEN, align 1
  %2587 = select i1 %2585, i32 %2579, i32 %2580
  store i32 %2587, ptr %NEXT_PC, align 4
  store ptr %2581, ptr %MEMORY, align 4
  %2588 = load i8, ptr %BRANCH_TAKEN, align 1
  %2589 = icmp eq i8 %2588, 1
  br i1 %2589, label %2344, label %2590

2590:                                             ; preds = %2575
  %2591 = load i32, ptr %NEXT_PC, align 4
  store i32 %2591, ptr %PC, align 4
  %2592 = add i32 %2591, 8
  store i32 %2592, ptr %NEXT_PC, align 4
  %2593 = load i32, ptr %DSBASE, align 4
  %2594 = add i32 11796268, %2593
  %2595 = load ptr, ptr %MEMORY, align 4
  %2596 = call i64 @__remill_read_memory_64(ptr noundef %2595, i32 noundef %2594) #3
  store i64 %2596, ptr %XMM0, align 1
  %2597 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store i64 0, ptr %2597, align 1
  store ptr %2595, ptr %MEMORY, align 4
  br label %2598

2598:                                             ; preds = %2590
  %2599 = load i32, ptr %NEXT_PC, align 4
  store i32 %2599, ptr %PC, align 4
  %2600 = add i32 %2599, 3
  store i32 %2600, ptr %NEXT_PC, align 4
  %2601 = load i32, ptr %EBP, align 4
  %2602 = sub i32 %2601, 20
  %2603 = load ptr, ptr %MEMORY, align 4
  store i32 %2602, ptr %ECX, align 4
  store ptr %2603, ptr %MEMORY, align 4
  br label %2604

2604:                                             ; preds = %2598
  %2605 = load i32, ptr %NEXT_PC, align 4
  store i32 %2605, ptr %PC, align 4
  %2606 = add i32 %2605, 3
  store i32 %2606, ptr %NEXT_PC, align 4
  %2607 = load i32, ptr %EBP, align 4
  %2608 = load i32, ptr %SSBASE, align 4
  %2609 = sub i32 %2607, 20
  %2610 = add i32 %2609, %2608
  %2611 = load i32, ptr %EAX, align 4
  %2612 = load ptr, ptr %MEMORY, align 4
  %2613 = call noundef ptr @__remill_write_memory_32(ptr noundef %2612, i32 noundef %2610, i32 noundef %2611) #3
  store ptr %2613, ptr %MEMORY, align 4
  br label %2614

2614:                                             ; preds = %2604
  %2615 = load i32, ptr %NEXT_PC, align 4
  store i32 %2615, ptr %PC, align 4
  %2616 = add i32 %2615, 5
  store i32 %2616, ptr %NEXT_PC, align 4
  %2617 = load i32, ptr %DSBASE, align 4
  %2618 = add i32 11796276, %2617
  %2619 = load ptr, ptr %MEMORY, align 4
  %2620 = call noundef i32 @__remill_read_memory_32(ptr noundef %2619, i32 noundef %2618) #3
  store i32 %2620, ptr %EAX, align 4
  store ptr %2619, ptr %MEMORY, align 4
  br label %2621

2621:                                             ; preds = %2614
  %2622 = load i32, ptr %NEXT_PC, align 4
  store i32 %2622, ptr %PC, align 4
  %2623 = add i32 %2622, 5
  store i32 %2623, ptr %NEXT_PC, align 4
  %2624 = load ptr, ptr %MEMORY, align 4
  %2625 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2626 = load i32, ptr %2625, align 8
  %2627 = add i32 %2626, -4
  %2628 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2629 = load i32, ptr %2628, align 8
  %2630 = add i32 %2627, %2629
  %2631 = call noundef ptr @__remill_write_memory_32(ptr noundef %2624, i32 noundef %2630, i32 noundef 189) #3
  store i32 %2627, ptr %2625, align 8
  store ptr %2631, ptr %MEMORY, align 4
  br label %2632

2632:                                             ; preds = %2621
  %2633 = load i32, ptr %NEXT_PC, align 4
  store i32 %2633, ptr %PC, align 4
  %2634 = add i32 %2633, 5
  store i32 %2634, ptr %NEXT_PC, align 4
  %2635 = load i32, ptr %EBP, align 4
  %2636 = load i32, ptr %SSBASE, align 4
  %2637 = sub i32 %2635, 16
  %2638 = add i32 %2637, %2636
  %2639 = load ptr, ptr %MEMORY, align 4
  %2640 = load i64, ptr %XMM0, align 1
  %2641 = call noundef ptr @__remill_write_memory_64(ptr noundef %2639, i32 noundef %2638, i64 noundef %2640) #3
  store ptr %2641, ptr %MEMORY, align 4
  br label %2642

2642:                                             ; preds = %2632
  %2643 = load i32, ptr %NEXT_PC, align 4
  store i32 %2643, ptr %PC, align 4
  %2644 = add i32 %2643, 3
  store i32 %2644, ptr %NEXT_PC, align 4
  %2645 = load i32, ptr %EBP, align 4
  %2646 = load i32, ptr %SSBASE, align 4
  %2647 = sub i32 %2645, 8
  %2648 = add i32 %2647, %2646
  %2649 = load i32, ptr %EAX, align 4
  %2650 = load ptr, ptr %MEMORY, align 4
  %2651 = call noundef ptr @__remill_write_memory_32(ptr noundef %2650, i32 noundef %2648, i32 noundef %2649) #3
  store ptr %2651, ptr %MEMORY, align 4
  br label %2652

2652:                                             ; preds = %2642
  %2653 = load i32, ptr %NEXT_PC, align 4
  store i32 %2653, ptr %PC, align 4
  %2654 = add i32 %2653, 5
  store i32 %2654, ptr %NEXT_PC, align 4
  %2655 = load i32, ptr %NEXT_PC, align 4
  %2656 = add i32 %2655, 118786
  %2657 = load i32, ptr %NEXT_PC, align 4
  %2658 = load ptr, ptr %MEMORY, align 4
  %2659 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2660 = load i32, ptr %2659, align 8
  %2661 = add i32 %2660, -4
  %2662 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2663 = load i32, ptr %2662, align 8
  %2664 = add i32 %2661, %2663
  %2665 = call noundef ptr @__remill_write_memory_32(ptr noundef %2658, i32 noundef %2664, i32 noundef %2657) #3
  store i32 %2661, ptr %2659, align 8
  %2666 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2656, ptr %2666, align 8
  store i32 %2656, ptr %NEXT_PC, align 4
  store i32 %2657, ptr %RETURN_PC, align 4
  store ptr %2665, ptr %MEMORY, align 4
  %2667 = load ptr, ptr %MEMORY, align 4
  %2668 = load i32, ptr %PC, align 4
  %2669 = call ptr @sub_7f1480(ptr %state, i32 %2668, ptr %2667)
  %2670 = load i32, ptr %RETURN_PC, align 4
  store i32 %2670, ptr %NEXT_PC, align 4
  br label %2671

2671:                                             ; preds = %2652
  %2672 = load i32, ptr %NEXT_PC, align 4
  store i32 %2672, ptr %PC, align 4
  %2673 = add i32 %2672, 1
  store i32 %2673, ptr %NEXT_PC, align 4
  %2674 = load i32, ptr %EAX, align 4
  %2675 = load ptr, ptr %MEMORY, align 4
  %2676 = add i32 %2674, 1
  store i32 %2676, ptr %EAX, align 4
  %2677 = trunc i32 %2676 to i8
  %2678 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2677)
  %2679 = and i8 %2678, 1
  %2680 = xor i8 %2679, 1
  %2681 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2680, ptr %2681, align 1
  %2682 = xor i32 %2676, %2674
  %2683 = trunc i32 %2682 to i8
  %2684 = lshr i8 %2683, 4
  %2685 = and i8 %2684, 1
  %2686 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2685, ptr %2686, align 1
  %2687 = icmp eq i32 %2676, 0
  %2688 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2687, i32 noundef %2674, i32 noundef 1, i32 noundef %2676) #3
  %2689 = zext i1 %2688 to i8
  %2690 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2689, ptr %2690, align 1
  %2691 = icmp slt i32 %2676, 0
  %2692 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2691, i32 noundef %2674, i32 noundef 1, i32 noundef %2676) #3
  %2693 = zext i1 %2692 to i8
  %2694 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2693, ptr %2694, align 1
  %2695 = lshr i32 %2682, 31
  %2696 = lshr i32 %2676, 31
  %2697 = add nuw nsw i32 %2695, %2696
  %2698 = icmp eq i32 %2697, 2
  %2699 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2698, i32 noundef %2674, i32 noundef 1, i32 noundef %2676) #3
  %2700 = zext i1 %2699 to i8
  %2701 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2700, ptr %2701, align 1
  store ptr %2675, ptr %MEMORY, align 4
  br label %2702

2702:                                             ; preds = %2671
  %2703 = load i32, ptr %NEXT_PC, align 4
  store i32 %2703, ptr %PC, align 4
  %2704 = add i32 %2703, 2
  store i32 %2704, ptr %NEXT_PC, align 4
  %2705 = load i32, ptr %EBX, align 4
  %2706 = load i32, ptr %EAX, align 4
  %2707 = load ptr, ptr %MEMORY, align 4
  %2708 = sub i32 %2705, %2706
  %2709 = icmp ult i32 %2705, %2706
  %2710 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2709, i32 noundef %2705, i32 noundef %2706, i32 noundef %2708) #3
  %2711 = zext i1 %2710 to i8
  %2712 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2711, ptr %2712, align 1
  %2713 = trunc i32 %2708 to i8
  %2714 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2713)
  %2715 = and i8 %2714, 1
  %2716 = xor i8 %2715, 1
  %2717 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2716, ptr %2717, align 1
  %2718 = xor i32 %2708, %2705
  %2719 = xor i32 %2718, %2706
  %2720 = trunc i32 %2719 to i8
  %2721 = lshr i8 %2720, 4
  %2722 = and i8 %2721, 1
  %2723 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2722, ptr %2723, align 1
  %2724 = icmp eq i32 %2705, %2706
  %2725 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2724, i32 noundef %2705, i32 noundef %2706, i32 noundef %2708) #3
  %2726 = zext i1 %2725 to i8
  %2727 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2726, ptr %2727, align 1
  %2728 = icmp slt i32 %2708, 0
  %2729 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2728, i32 noundef %2705, i32 noundef %2706, i32 noundef %2708) #3
  %2730 = zext i1 %2729 to i8
  %2731 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2730, ptr %2731, align 1
  %2732 = xor i32 %2706, %2705
  %2733 = lshr i32 %2732, 31
  %2734 = lshr i32 %2718, 31
  %2735 = add nuw nsw i32 %2734, %2733
  %2736 = icmp eq i32 %2735, 2
  %2737 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2736, i32 noundef %2705, i32 noundef %2706, i32 noundef %2708) #3
  %2738 = zext i1 %2737 to i8
  %2739 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2738, ptr %2739, align 1
  store ptr %2707, ptr %MEMORY, align 4
  br label %2740

2740:                                             ; preds = %2702
  %2741 = load i32, ptr %NEXT_PC, align 4
  store i32 %2741, ptr %PC, align 4
  %2742 = add i32 %2741, 2
  store i32 %2742, ptr %NEXT_PC, align 4
  %2743 = load i32, ptr %NEXT_PC, align 4
  %2744 = add i32 %2743, 3
  %2745 = load i32, ptr %NEXT_PC, align 4
  %2746 = load ptr, ptr %MEMORY, align 4
  %2747 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2748 = load i8, ptr %2747, align 1
  %2749 = icmp eq i8 %2748, 0
  %2750 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2749) #4
  %2751 = zext i1 %2750 to i8
  store i8 %2751, ptr %BRANCH_TAKEN, align 1
  %2752 = select i1 %2750, i32 %2744, i32 %2745
  store i32 %2752, ptr %NEXT_PC, align 4
  store ptr %2746, ptr %MEMORY, align 4
  %2753 = load i8, ptr %BRANCH_TAKEN, align 1
  %2754 = icmp eq i8 %2753, 1
  br i1 %2754, label %2344, label %2755

2755:                                             ; preds = %2740
  %2756 = load i32, ptr %NEXT_PC, align 4
  store i32 %2756, ptr %PC, align 4
  %2757 = add i32 %2756, 3
  store i32 %2757, ptr %NEXT_PC, align 4
  %2758 = load i32, ptr %ESI, align 4
  %2759 = load i32, ptr %EBP, align 4
  %2760 = load i32, ptr %SSBASE, align 4
  %2761 = sub i32 %2759, 24
  %2762 = add i32 %2761, %2760
  %2763 = load ptr, ptr %MEMORY, align 4
  %2764 = call noundef i32 @__remill_read_memory_32(ptr noundef %2763, i32 noundef %2762) #3
  %2765 = add i32 %2764, %2758
  store i32 %2765, ptr %ESI, align 4
  %2766 = icmp ult i32 %2765, %2758
  %2767 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2766, i32 noundef %2758, i32 noundef %2764, i32 noundef %2765) #3
  %2768 = zext i1 %2767 to i8
  %2769 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2768, ptr %2769, align 1
  %2770 = trunc i32 %2765 to i8
  %2771 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2770)
  %2772 = and i8 %2771, 1
  %2773 = xor i8 %2772, 1
  %2774 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2773, ptr %2774, align 1
  %2775 = xor i32 %2765, %2758
  %2776 = xor i32 %2775, %2764
  %2777 = trunc i32 %2776 to i8
  %2778 = lshr i8 %2777, 4
  %2779 = and i8 %2778, 1
  %2780 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2779, ptr %2780, align 1
  %2781 = icmp eq i32 %2765, 0
  %2782 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2781, i32 noundef %2758, i32 noundef %2764, i32 noundef %2765) #3
  %2783 = zext i1 %2782 to i8
  %2784 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2783, ptr %2784, align 1
  %2785 = icmp slt i32 %2765, 0
  %2786 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2785, i32 noundef %2758, i32 noundef %2764, i32 noundef %2765) #3
  %2787 = zext i1 %2786 to i8
  %2788 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2787, ptr %2788, align 1
  %2789 = lshr i32 %2775, 31
  %2790 = xor i32 %2765, %2764
  %2791 = lshr i32 %2790, 31
  %2792 = add nuw nsw i32 %2789, %2791
  %2793 = icmp eq i32 %2792, 2
  %2794 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2793, i32 noundef %2758, i32 noundef %2764, i32 noundef %2765) #3
  %2795 = zext i1 %2794 to i8
  %2796 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2795, ptr %2796, align 1
  store ptr %2763, ptr %MEMORY, align 4
  br label %2344

2797:                                             ; preds = %2344
  %2798 = load i32, ptr %NEXT_PC, align 4
  store i32 %2798, ptr %PC, align 4
  %2799 = add i32 %2798, 2
  store i32 %2799, ptr %NEXT_PC, align 4
  %2800 = load i32, ptr %NEXT_PC, align 4
  %2801 = add i32 %2800, 16
  %2802 = load i32, ptr %NEXT_PC, align 4
  %2803 = load ptr, ptr %MEMORY, align 4
  %2804 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2805 = load i8, ptr %2804, align 1
  %2806 = icmp eq i8 %2805, 0
  %2807 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2806) #4
  %2808 = zext i1 %2807 to i8
  store i8 %2808, ptr %BRANCH_TAKEN, align 1
  %2809 = select i1 %2807, i32 %2801, i32 %2802
  store i32 %2809, ptr %NEXT_PC, align 4
  store ptr %2803, ptr %MEMORY, align 4
  %2810 = load i8, ptr %BRANCH_TAKEN, align 1
  %2811 = icmp eq i8 %2810, 1
  br i1 %2811, label %2812, label %2849

2812:                                             ; preds = %2797
  %2813 = load i32, ptr %NEXT_PC, align 4
  store i32 %2813, ptr %PC, align 4
  %2814 = add i32 %2813, 3
  store i32 %2814, ptr %NEXT_PC, align 4
  %2815 = load i32, ptr %EBX, align 4
  %2816 = load ptr, ptr %MEMORY, align 4
  %2817 = sub i32 %2815, 24
  %2818 = icmp ult i32 %2815, 24
  %2819 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2818, i32 noundef %2815, i32 noundef 24, i32 noundef %2817) #3
  %2820 = zext i1 %2819 to i8
  %2821 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2820, ptr %2821, align 1
  %2822 = trunc i32 %2817 to i8
  %2823 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2822)
  %2824 = and i8 %2823, 1
  %2825 = xor i8 %2824, 1
  %2826 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2825, ptr %2826, align 1
  %2827 = xor i32 %2817, %2815
  %2828 = xor i32 %2827, 24
  %2829 = trunc i32 %2828 to i8
  %2830 = lshr i8 %2829, 4
  %2831 = and i8 %2830, 1
  %2832 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2831, ptr %2832, align 1
  %2833 = icmp eq i32 %2815, 24
  %2834 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2833, i32 noundef %2815, i32 noundef 24, i32 noundef %2817) #3
  %2835 = zext i1 %2834 to i8
  %2836 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2835, ptr %2836, align 1
  %2837 = icmp slt i32 %2817, 0
  %2838 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2837, i32 noundef %2815, i32 noundef 24, i32 noundef %2817) #3
  %2839 = zext i1 %2838 to i8
  %2840 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2839, ptr %2840, align 1
  %2841 = xor i32 24, %2815
  %2842 = lshr i32 %2841, 31
  %2843 = lshr i32 %2827, 31
  %2844 = add nuw nsw i32 %2843, %2842
  %2845 = icmp eq i32 %2844, 2
  %2846 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2845, i32 noundef %2815, i32 noundef 24, i32 noundef %2817) #3
  %2847 = zext i1 %2846 to i8
  %2848 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2847, ptr %2848, align 1
  store ptr %2816, ptr %MEMORY, align 4
  br label %2931

2849:                                             ; preds = %2797
  %2850 = load i32, ptr %NEXT_PC, align 4
  store i32 %2850, ptr %PC, align 4
  %2851 = add i32 %2850, 1
  store i32 %2851, ptr %NEXT_PC, align 4
  %2852 = load i32, ptr %EBX, align 4
  %2853 = load ptr, ptr %MEMORY, align 4
  %2854 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2855 = load i32, ptr %2854, align 8
  %2856 = add i32 %2855, -4
  %2857 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2858 = load i32, ptr %2857, align 8
  %2859 = add i32 %2856, %2858
  %2860 = call noundef ptr @__remill_write_memory_32(ptr noundef %2853, i32 noundef %2859, i32 noundef %2852) #3
  store i32 %2856, ptr %2854, align 8
  store ptr %2860, ptr %MEMORY, align 4
  br label %2861

2861:                                             ; preds = %2849
  %2862 = load i32, ptr %NEXT_PC, align 4
  store i32 %2862, ptr %PC, align 4
  %2863 = add i32 %2862, 6
  store i32 %2863, ptr %NEXT_PC, align 4
  %2864 = load i32, ptr %EDI, align 4
  %2865 = add i32 %2864, 5384
  %2866 = load ptr, ptr %MEMORY, align 4
  store i32 %2865, ptr %ECX, align 4
  store ptr %2866, ptr %MEMORY, align 4
  br label %2867

2867:                                             ; preds = %2861
  %2868 = load i32, ptr %NEXT_PC, align 4
  store i32 %2868, ptr %PC, align 4
  %2869 = add i32 %2868, 5
  store i32 %2869, ptr %NEXT_PC, align 4
  %2870 = load i32, ptr %NEXT_PC, align 4
  %2871 = add i32 %2870, 1514409
  %2872 = load i32, ptr %NEXT_PC, align 4
  %2873 = load ptr, ptr %MEMORY, align 4
  %2874 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2875 = load i32, ptr %2874, align 8
  %2876 = add i32 %2875, -4
  %2877 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2878 = load i32, ptr %2877, align 8
  %2879 = add i32 %2876, %2878
  %2880 = call noundef ptr @__remill_write_memory_32(ptr noundef %2873, i32 noundef %2879, i32 noundef %2872) #3
  store i32 %2876, ptr %2874, align 8
  %2881 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2871, ptr %2881, align 8
  store i32 %2871, ptr %NEXT_PC, align 4
  store i32 %2872, ptr %RETURN_PC, align 4
  store ptr %2880, ptr %MEMORY, align 4
  %2882 = load ptr, ptr %MEMORY, align 4
  %2883 = load i32, ptr %PC, align 4
  %2884 = call ptr @sub_946040(ptr %state, i32 %2883, ptr %2882)
  %2885 = load i32, ptr %RETURN_PC, align 4
  store i32 %2885, ptr %NEXT_PC, align 4
  br label %2886

2886:                                             ; preds = %2867
  %2887 = load i32, ptr %NEXT_PC, align 4
  store i32 %2887, ptr %PC, align 4
  %2888 = add i32 %2887, 2
  store i32 %2888, ptr %NEXT_PC, align 4
  %2889 = load i32, ptr %ESI, align 4
  %2890 = load i32, ptr %EAX, align 4
  %2891 = load ptr, ptr %MEMORY, align 4
  %2892 = add i32 %2890, %2889
  store i32 %2892, ptr %ESI, align 4
  %2893 = icmp ult i32 %2892, %2889
  %2894 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2893, i32 noundef %2889, i32 noundef %2890, i32 noundef %2892) #3
  %2895 = zext i1 %2894 to i8
  %2896 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2895, ptr %2896, align 1
  %2897 = trunc i32 %2892 to i8
  %2898 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2897)
  %2899 = and i8 %2898, 1
  %2900 = xor i8 %2899, 1
  %2901 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2900, ptr %2901, align 1
  %2902 = xor i32 %2892, %2889
  %2903 = xor i32 %2902, %2890
  %2904 = trunc i32 %2903 to i8
  %2905 = lshr i8 %2904, 4
  %2906 = and i8 %2905, 1
  %2907 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2906, ptr %2907, align 1
  %2908 = icmp eq i32 %2892, 0
  %2909 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2908, i32 noundef %2889, i32 noundef %2890, i32 noundef %2892) #3
  %2910 = zext i1 %2909 to i8
  %2911 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2910, ptr %2911, align 1
  %2912 = icmp slt i32 %2892, 0
  %2913 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2912, i32 noundef %2889, i32 noundef %2890, i32 noundef %2892) #3
  %2914 = zext i1 %2913 to i8
  %2915 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2914, ptr %2915, align 1
  %2916 = lshr i32 %2902, 31
  %2917 = xor i32 %2892, %2890
  %2918 = lshr i32 %2917, 31
  %2919 = add nuw nsw i32 %2916, %2918
  %2920 = icmp eq i32 %2919, 2
  %2921 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2920, i32 noundef %2889, i32 noundef %2890, i32 noundef %2892) #3
  %2922 = zext i1 %2921 to i8
  %2923 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2922, ptr %2923, align 1
  store ptr %2891, ptr %MEMORY, align 4
  br label %2924

2924:                                             ; preds = %2886
  %2925 = load i32, ptr %NEXT_PC, align 4
  store i32 %2925, ptr %PC, align 4
  %2926 = add i32 %2925, 2
  store i32 %2926, ptr %NEXT_PC, align 4
  %2927 = load i32, ptr %NEXT_PC, align 4
  %2928 = add i32 %2927, 29
  %2929 = load ptr, ptr %MEMORY, align 4
  %2930 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2928, ptr %2930, align 8
  store i32 %2928, ptr %NEXT_PC, align 4
  store ptr %2929, ptr %MEMORY, align 4
  br label %1103

2931:                                             ; preds = %2812
  %2932 = load i32, ptr %NEXT_PC, align 4
  store i32 %2932, ptr %PC, align 4
  %2933 = add i32 %2932, 2
  store i32 %2933, ptr %NEXT_PC, align 4
  %2934 = load i32, ptr %NEXT_PC, align 4
  %2935 = add i32 %2934, 9
  %2936 = load i32, ptr %NEXT_PC, align 4
  %2937 = load ptr, ptr %MEMORY, align 4
  %2938 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2939 = load i8, ptr %2938, align 1
  %2940 = icmp eq i8 %2939, 0
  %2941 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2940) #4
  %2942 = zext i1 %2941 to i8
  store i8 %2942, ptr %BRANCH_TAKEN, align 1
  %2943 = select i1 %2941, i32 %2935, i32 %2936
  store i32 %2943, ptr %NEXT_PC, align 4
  store ptr %2937, ptr %MEMORY, align 4
  %2944 = load i8, ptr %BRANCH_TAKEN, align 1
  %2945 = icmp eq i8 %2944, 1
  br i1 %2945, label %2946, label %2983

2946:                                             ; preds = %2931
  %2947 = load i32, ptr %NEXT_PC, align 4
  store i32 %2947, ptr %PC, align 4
  %2948 = add i32 %2947, 3
  store i32 %2948, ptr %NEXT_PC, align 4
  %2949 = load i32, ptr %EBX, align 4
  %2950 = load ptr, ptr %MEMORY, align 4
  %2951 = sub i32 %2949, 19
  %2952 = icmp ult i32 %2949, 19
  %2953 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2952, i32 noundef %2949, i32 noundef 19, i32 noundef %2951) #3
  %2954 = zext i1 %2953 to i8
  %2955 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2954, ptr %2955, align 1
  %2956 = trunc i32 %2951 to i8
  %2957 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2956)
  %2958 = and i8 %2957, 1
  %2959 = xor i8 %2958, 1
  %2960 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2959, ptr %2960, align 1
  %2961 = xor i32 %2951, %2949
  %2962 = xor i32 %2961, 19
  %2963 = trunc i32 %2962 to i8
  %2964 = lshr i8 %2963, 4
  %2965 = and i8 %2964, 1
  %2966 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2965, ptr %2966, align 1
  %2967 = icmp eq i32 %2949, 19
  %2968 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2967, i32 noundef %2949, i32 noundef 19, i32 noundef %2951) #3
  %2969 = zext i1 %2968 to i8
  %2970 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2969, ptr %2970, align 1
  %2971 = icmp slt i32 %2951, 0
  %2972 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2971, i32 noundef %2949, i32 noundef 19, i32 noundef %2951) #3
  %2973 = zext i1 %2972 to i8
  %2974 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2973, ptr %2974, align 1
  %2975 = xor i32 19, %2949
  %2976 = lshr i32 %2975, 31
  %2977 = lshr i32 %2961, 31
  %2978 = add nuw nsw i32 %2977, %2976
  %2979 = icmp eq i32 %2978, 2
  %2980 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2979, i32 noundef %2949, i32 noundef 19, i32 noundef %2951) #3
  %2981 = zext i1 %2980 to i8
  %2982 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2981, ptr %2982, align 1
  store ptr %2950, ptr %MEMORY, align 4
  br label %3043

2983:                                             ; preds = %2931
  %2984 = load i32, ptr %NEXT_PC, align 4
  store i32 %2984, ptr %PC, align 4
  %2985 = add i32 %2984, 7
  store i32 %2985, ptr %NEXT_PC, align 4
  %2986 = load i32, ptr %EDI, align 4
  %2987 = load i32, ptr %DSBASE, align 4
  %2988 = add i32 %2986, 6364
  %2989 = add i32 %2988, %2987
  %2990 = load ptr, ptr %MEMORY, align 4
  %2991 = call noundef i32 @__remill_read_memory_32(ptr noundef %2990, i32 noundef %2989) #3
  %2992 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %2991, i32 noundef 0, i32 noundef %2991) #3
  %2993 = zext i1 %2992 to i8
  %2994 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2993, ptr %2994, align 1
  %2995 = trunc i32 %2991 to i8
  %2996 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2995)
  %2997 = and i8 %2996, 1
  %2998 = xor i8 %2997, 1
  %2999 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2998, ptr %2999, align 1
  %3000 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3000, align 1
  %3001 = icmp eq i32 %2991, 0
  %3002 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3001, i32 noundef %2991, i32 noundef 0, i32 noundef %2991) #3
  %3003 = zext i1 %3002 to i8
  %3004 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3003, ptr %3004, align 1
  %3005 = icmp slt i32 %2991, 0
  %3006 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3005, i32 noundef %2991, i32 noundef 0, i32 noundef %2991) #3
  %3007 = zext i1 %3006 to i8
  %3008 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3007, ptr %3008, align 1
  %3009 = lshr i32 %2991, 31
  %3010 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %2991, i32 noundef 0, i32 noundef %2991) #3
  %3011 = zext i1 %3010 to i8
  %3012 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3011, ptr %3012, align 1
  store ptr %2990, ptr %MEMORY, align 4
  br label %3013

3013:                                             ; preds = %2983
  %3014 = load i32, ptr %NEXT_PC, align 4
  store i32 %3014, ptr %PC, align 4
  %3015 = add i32 %3014, 2
  store i32 %3015, ptr %NEXT_PC, align 4
  %3016 = load i32, ptr %NEXT_PC, align 4
  %3017 = add i32 %3016, 12
  %3018 = load ptr, ptr %MEMORY, align 4
  %3019 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %3017, ptr %3019, align 8
  store i32 %3017, ptr %NEXT_PC, align 4
  store ptr %3018, ptr %MEMORY, align 4
  br label %3020

3020:                                             ; preds = %3058, %3013
  %3021 = load i32, ptr %NEXT_PC, align 4
  store i32 %3021, ptr %PC, align 4
  %3022 = add i32 %3021, 2
  store i32 %3022, ptr %NEXT_PC, align 4
  %3023 = load i32, ptr %NEXT_PC, align 4
  %3024 = add i32 %3023, 1
  %3025 = load i32, ptr %NEXT_PC, align 4
  %3026 = load ptr, ptr %MEMORY, align 4
  %3027 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3028 = load i8, ptr %3027, align 1
  %3029 = icmp ne i8 %3028, 0
  %3030 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %3031 = load i8, ptr %3030, align 1
  %3032 = icmp ne i8 %3031, 0
  %3033 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %3034 = load i8, ptr %3033, align 1
  %3035 = icmp ne i8 %3034, 0
  %3036 = xor i1 %3032, %3035
  %3037 = or i1 %3029, %3036
  %3038 = call zeroext i1 @__remill_compare_sle(i1 noundef zeroext %3037) #4
  %3039 = zext i1 %3038 to i8
  store i8 %3039, ptr %BRANCH_TAKEN, align 1
  %3040 = select i1 %3038, i32 %3024, i32 %3025
  store i32 %3040, ptr %NEXT_PC, align 4
  store ptr %3026, ptr %MEMORY, align 4
  %3041 = load i8, ptr %BRANCH_TAKEN, align 1
  %3042 = icmp eq i8 %3041, 1
  br i1 %3042, label %1103, label %3088

3043:                                             ; preds = %2946
  %3044 = load i32, ptr %NEXT_PC, align 4
  store i32 %3044, ptr %PC, align 4
  %3045 = add i32 %3044, 2
  store i32 %3045, ptr %NEXT_PC, align 4
  %3046 = load i32, ptr %NEXT_PC, align 4
  %3047 = add i32 %3046, 10
  %3048 = load i32, ptr %NEXT_PC, align 4
  %3049 = load ptr, ptr %MEMORY, align 4
  %3050 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3051 = load i8, ptr %3050, align 1
  %3052 = icmp eq i8 %3051, 0
  %3053 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3052) #4
  %3054 = zext i1 %3053 to i8
  store i8 %3054, ptr %BRANCH_TAKEN, align 1
  %3055 = select i1 %3053, i32 %3047, i32 %3048
  store i32 %3055, ptr %NEXT_PC, align 4
  store ptr %3049, ptr %MEMORY, align 4
  %3056 = load i8, ptr %BRANCH_TAKEN, align 1
  %3057 = icmp eq i8 %3056, 1
  br i1 %3057, label %1103, label %3058

3058:                                             ; preds = %3043
  %3059 = load i32, ptr %NEXT_PC, align 4
  store i32 %3059, ptr %PC, align 4
  %3060 = add i32 %3059, 7
  store i32 %3060, ptr %NEXT_PC, align 4
  %3061 = load i32, ptr %EDI, align 4
  %3062 = load i32, ptr %DSBASE, align 4
  %3063 = add i32 %3061, 6368
  %3064 = add i32 %3063, %3062
  %3065 = load ptr, ptr %MEMORY, align 4
  %3066 = call noundef i32 @__remill_read_memory_32(ptr noundef %3065, i32 noundef %3064) #3
  %3067 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %3066, i32 noundef 0, i32 noundef %3066) #3
  %3068 = zext i1 %3067 to i8
  %3069 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3068, ptr %3069, align 1
  %3070 = trunc i32 %3066 to i8
  %3071 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3070)
  %3072 = and i8 %3071, 1
  %3073 = xor i8 %3072, 1
  %3074 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3073, ptr %3074, align 1
  %3075 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3075, align 1
  %3076 = icmp eq i32 %3066, 0
  %3077 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3076, i32 noundef %3066, i32 noundef 0, i32 noundef %3066) #3
  %3078 = zext i1 %3077 to i8
  %3079 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3078, ptr %3079, align 1
  %3080 = icmp slt i32 %3066, 0
  %3081 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3080, i32 noundef %3066, i32 noundef 0, i32 noundef %3066) #3
  %3082 = zext i1 %3081 to i8
  %3083 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3082, ptr %3083, align 1
  %3084 = lshr i32 %3066, 31
  %3085 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %3066, i32 noundef 0, i32 noundef %3066) #3
  %3086 = zext i1 %3085 to i8
  %3087 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3086, ptr %3087, align 1
  store ptr %3065, ptr %MEMORY, align 4
  br label %3020

3088:                                             ; preds = %3020
  %3089 = load i32, ptr %NEXT_PC, align 4
  store i32 %3089, ptr %PC, align 4
  %3090 = add i32 %3089, 1
  store i32 %3090, ptr %NEXT_PC, align 4
  %3091 = load i32, ptr %ESI, align 4
  %3092 = load ptr, ptr %MEMORY, align 4
  %3093 = add i32 %3091, 1
  store i32 %3093, ptr %ESI, align 4
  %3094 = trunc i32 %3093 to i8
  %3095 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3094)
  %3096 = and i8 %3095, 1
  %3097 = xor i8 %3096, 1
  %3098 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3097, ptr %3098, align 1
  %3099 = xor i32 %3093, %3091
  %3100 = trunc i32 %3099 to i8
  %3101 = lshr i8 %3100, 4
  %3102 = and i8 %3101, 1
  %3103 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3102, ptr %3103, align 1
  %3104 = icmp eq i32 %3093, 0
  %3105 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3104, i32 noundef %3091, i32 noundef 1, i32 noundef %3093) #3
  %3106 = zext i1 %3105 to i8
  %3107 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3106, ptr %3107, align 1
  %3108 = icmp slt i32 %3093, 0
  %3109 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3108, i32 noundef %3091, i32 noundef 1, i32 noundef %3093) #3
  %3110 = zext i1 %3109 to i8
  %3111 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3110, ptr %3111, align 1
  %3112 = lshr i32 %3099, 31
  %3113 = lshr i32 %3093, 31
  %3114 = add nuw nsw i32 %3112, %3113
  %3115 = icmp eq i32 %3114, 2
  %3116 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3115, i32 noundef %3091, i32 noundef 1, i32 noundef %3093) #3
  %3117 = zext i1 %3116 to i8
  %3118 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3117, ptr %3118, align 1
  store ptr %3092, ptr %MEMORY, align 4
  br label %1103

3119:                                             ; preds = %1103
  %3120 = load i32, ptr %NEXT_PC, align 4
  store i32 %3120, ptr %PC, align 4
  %3121 = add i32 %3120, 5
  store i32 %3121, ptr %NEXT_PC, align 4
  %3122 = load ptr, ptr %MEMORY, align 4
  %3123 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3124 = load i32, ptr %3123, align 8
  %3125 = add i32 %3124, -4
  %3126 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3127 = load i32, ptr %3126, align 8
  %3128 = add i32 %3125, %3127
  %3129 = call noundef ptr @__remill_write_memory_32(ptr noundef %3122, i32 noundef %3128, i32 noundef 139) #3
  store i32 %3125, ptr %3123, align 8
  store ptr %3129, ptr %MEMORY, align 4
  br label %3130

3130:                                             ; preds = %3119
  %3131 = load i32, ptr %NEXT_PC, align 4
  store i32 %3131, ptr %PC, align 4
  %3132 = add i32 %3131, 2
  store i32 %3132, ptr %NEXT_PC, align 4
  %3133 = load i32, ptr %EDI, align 4
  %3134 = load ptr, ptr %MEMORY, align 4
  store i32 %3133, ptr %ECX, align 4
  store ptr %3134, ptr %MEMORY, align 4
  br label %3135

3135:                                             ; preds = %3130
  %3136 = load i32, ptr %NEXT_PC, align 4
  store i32 %3136, ptr %PC, align 4
  %3137 = add i32 %3136, 7
  store i32 %3137, ptr %NEXT_PC, align 4
  %3138 = load i32, ptr %EBP, align 4
  %3139 = load i32, ptr %SSBASE, align 4
  %3140 = sub i32 %3138, 24
  %3141 = add i32 %3140, %3139
  %3142 = load ptr, ptr %MEMORY, align 4
  %3143 = call noundef ptr @__remill_write_memory_32(ptr noundef %3142, i32 noundef %3141, i32 noundef 1) #3
  store ptr %3143, ptr %MEMORY, align 4
  br label %3144

3144:                                             ; preds = %3135
  %3145 = load i32, ptr %NEXT_PC, align 4
  store i32 %3145, ptr %PC, align 4
  %3146 = add i32 %3145, 5
  store i32 %3146, ptr %NEXT_PC, align 4
  %3147 = load i32, ptr %NEXT_PC, align 4
  %3148 = sub i32 %3147, 375293
  %3149 = load i32, ptr %NEXT_PC, align 4
  %3150 = load ptr, ptr %MEMORY, align 4
  %3151 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3152 = load i32, ptr %3151, align 8
  %3153 = add i32 %3152, -4
  %3154 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3155 = load i32, ptr %3154, align 8
  %3156 = add i32 %3153, %3155
  %3157 = call noundef ptr @__remill_write_memory_32(ptr noundef %3150, i32 noundef %3156, i32 noundef %3149) #3
  store i32 %3153, ptr %3151, align 8
  %3158 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %3148, ptr %3158, align 8
  store i32 %3148, ptr %NEXT_PC, align 4
  store i32 %3149, ptr %RETURN_PC, align 4
  store ptr %3157, ptr %MEMORY, align 4
  %3159 = load ptr, ptr %MEMORY, align 4
  %3160 = load i32, ptr %PC, align 4
  %3161 = call ptr @sub_778ad0(ptr %state, i32 %3160, ptr %3159)
  %3162 = load i32, ptr %RETURN_PC, align 4
  store i32 %3162, ptr %NEXT_PC, align 4
  br label %3163

3163:                                             ; preds = %3144
  %3164 = load i32, ptr %NEXT_PC, align 4
  store i32 %3164, ptr %PC, align 4
  %3165 = add i32 %3164, 2
  store i32 %3165, ptr %NEXT_PC, align 4
  %3166 = load i8, ptr %AL, align 1
  %3167 = zext i8 %3166 to i32
  %3168 = load i8, ptr %AL, align 1
  %3169 = zext i8 %3168 to i32
  %3170 = load ptr, ptr %MEMORY, align 4
  %3171 = and i32 %3169, %3167
  %3172 = trunc i32 %3171 to i8
  %3173 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3173, align 1
  %3174 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3172)
  %3175 = and i8 %3174, 1
  %3176 = xor i8 %3175, 1
  %3177 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3176, ptr %3177, align 1
  %3178 = and i32 %3171, 255
  %3179 = icmp eq i8 %3172, 0
  %3180 = and i32 %3167, 255
  %3181 = and i32 %3169, 255
  %3182 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3179, i32 noundef %3180, i32 noundef %3181, i32 noundef %3178) #3
  %3183 = zext i1 %3182 to i8
  %3184 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3183, ptr %3184, align 1
  %3185 = icmp slt i8 %3172, 0
  %3186 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3185, i32 noundef %3180, i32 noundef %3181, i32 noundef %3178) #3
  %3187 = zext i1 %3186 to i8
  %3188 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3187, ptr %3188, align 1
  %3189 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3189, align 1
  %3190 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3190, align 1
  %3191 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3191, ptr %3190, align 1
  store ptr %3170, ptr %MEMORY, align 4
  br label %3192

3192:                                             ; preds = %3163
  %3193 = load i32, ptr %NEXT_PC, align 4
  store i32 %3193, ptr %PC, align 4
  %3194 = add i32 %3193, 2
  store i32 %3194, ptr %NEXT_PC, align 4
  %3195 = load i32, ptr %NEXT_PC, align 4
  %3196 = add i32 %3195, 18
  %3197 = load i32, ptr %NEXT_PC, align 4
  %3198 = load ptr, ptr %MEMORY, align 4
  %3199 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3200 = load i8, ptr %3199, align 1
  %3201 = icmp eq i8 %3200, 0
  %3202 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3201) #4
  %3203 = zext i1 %3202 to i8
  store i8 %3203, ptr %BRANCH_TAKEN, align 1
  %3204 = select i1 %3202, i32 %3196, i32 %3197
  store i32 %3204, ptr %NEXT_PC, align 4
  store ptr %3198, ptr %MEMORY, align 4
  %3205 = load i8, ptr %BRANCH_TAKEN, align 1
  %3206 = icmp eq i8 %3205, 1
  br i1 %3206, label %3207, label %3216

3207:                                             ; preds = %3291, %3192
  %3208 = load i32, ptr %NEXT_PC, align 4
  store i32 %3208, ptr %PC, align 4
  %3209 = add i32 %3208, 7
  store i32 %3209, ptr %NEXT_PC, align 4
  %3210 = load i32, ptr %EBP, align 4
  %3211 = load i32, ptr %SSBASE, align 4
  %3212 = sub i32 %3210, 24
  %3213 = add i32 %3212, %3211
  %3214 = load ptr, ptr %MEMORY, align 4
  %3215 = call noundef ptr @__remill_write_memory_32(ptr noundef %3214, i32 noundef %3213, i32 noundef 2) #3
  store ptr %3215, ptr %MEMORY, align 4
  br label %3306

3216:                                             ; preds = %3192
  %3217 = load i32, ptr %NEXT_PC, align 4
  store i32 %3217, ptr %PC, align 4
  %3218 = add i32 %3217, 2
  store i32 %3218, ptr %NEXT_PC, align 4
  %3219 = load ptr, ptr %MEMORY, align 4
  %3220 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3221 = load i32, ptr %3220, align 8
  %3222 = add i32 %3221, -4
  %3223 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3224 = load i32, ptr %3223, align 8
  %3225 = add i32 %3222, %3224
  %3226 = call noundef ptr @__remill_write_memory_32(ptr noundef %3219, i32 noundef %3225, i32 noundef 0) #3
  store i32 %3222, ptr %3220, align 8
  store ptr %3226, ptr %MEMORY, align 4
  br label %3227

3227:                                             ; preds = %3216
  %3228 = load i32, ptr %NEXT_PC, align 4
  store i32 %3228, ptr %PC, align 4
  %3229 = add i32 %3228, 5
  store i32 %3229, ptr %NEXT_PC, align 4
  %3230 = load ptr, ptr %MEMORY, align 4
  %3231 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3232 = load i32, ptr %3231, align 8
  %3233 = add i32 %3232, -4
  %3234 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3235 = load i32, ptr %3234, align 8
  %3236 = add i32 %3233, %3235
  %3237 = call noundef ptr @__remill_write_memory_32(ptr noundef %3230, i32 noundef %3236, i32 noundef 458) #3
  store i32 %3233, ptr %3231, align 8
  store ptr %3237, ptr %MEMORY, align 4
  br label %3238

3238:                                             ; preds = %3227
  %3239 = load i32, ptr %NEXT_PC, align 4
  store i32 %3239, ptr %PC, align 4
  %3240 = add i32 %3239, 2
  store i32 %3240, ptr %NEXT_PC, align 4
  %3241 = load i32, ptr %EDI, align 4
  %3242 = load ptr, ptr %MEMORY, align 4
  store i32 %3241, ptr %ECX, align 4
  store ptr %3242, ptr %MEMORY, align 4
  br label %3243

3243:                                             ; preds = %3238
  %3244 = load i32, ptr %NEXT_PC, align 4
  store i32 %3244, ptr %PC, align 4
  %3245 = add i32 %3244, 5
  store i32 %3245, ptr %NEXT_PC, align 4
  %3246 = load i32, ptr %NEXT_PC, align 4
  %3247 = sub i32 %3246, 375311
  %3248 = load i32, ptr %NEXT_PC, align 4
  %3249 = load ptr, ptr %MEMORY, align 4
  %3250 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3251 = load i32, ptr %3250, align 8
  %3252 = add i32 %3251, -4
  %3253 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3254 = load i32, ptr %3253, align 8
  %3255 = add i32 %3252, %3254
  %3256 = call noundef ptr @__remill_write_memory_32(ptr noundef %3249, i32 noundef %3255, i32 noundef %3248) #3
  store i32 %3252, ptr %3250, align 8
  %3257 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %3247, ptr %3257, align 8
  store i32 %3247, ptr %NEXT_PC, align 4
  store i32 %3248, ptr %RETURN_PC, align 4
  store ptr %3256, ptr %MEMORY, align 4
  %3258 = load ptr, ptr %MEMORY, align 4
  %3259 = load i32, ptr %PC, align 4
  %3260 = call ptr @sub_778ad0(ptr %state, i32 %3259, ptr %3258)
  %3261 = load i32, ptr %RETURN_PC, align 4
  store i32 %3261, ptr %NEXT_PC, align 4
  br label %3262

3262:                                             ; preds = %3243
  %3263 = load i32, ptr %NEXT_PC, align 4
  store i32 %3263, ptr %PC, align 4
  %3264 = add i32 %3263, 2
  store i32 %3264, ptr %NEXT_PC, align 4
  %3265 = load i8, ptr %AL, align 1
  %3266 = zext i8 %3265 to i32
  %3267 = load i8, ptr %AL, align 1
  %3268 = zext i8 %3267 to i32
  %3269 = load ptr, ptr %MEMORY, align 4
  %3270 = and i32 %3268, %3266
  %3271 = trunc i32 %3270 to i8
  %3272 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3272, align 1
  %3273 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3271)
  %3274 = and i8 %3273, 1
  %3275 = xor i8 %3274, 1
  %3276 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3275, ptr %3276, align 1
  %3277 = and i32 %3270, 255
  %3278 = icmp eq i8 %3271, 0
  %3279 = and i32 %3266, 255
  %3280 = and i32 %3268, 255
  %3281 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3278, i32 noundef %3279, i32 noundef %3280, i32 noundef %3277) #3
  %3282 = zext i1 %3281 to i8
  %3283 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3282, ptr %3283, align 1
  %3284 = icmp slt i8 %3271, 0
  %3285 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3284, i32 noundef %3279, i32 noundef %3280, i32 noundef %3277) #3
  %3286 = zext i1 %3285 to i8
  %3287 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3286, ptr %3287, align 1
  %3288 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3288, align 1
  %3289 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3289, align 1
  %3290 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3290, ptr %3289, align 1
  store ptr %3269, ptr %MEMORY, align 4
  br label %3291

3291:                                             ; preds = %3262
  %3292 = load i32, ptr %NEXT_PC, align 4
  store i32 %3292, ptr %PC, align 4
  %3293 = add i32 %3292, 2
  store i32 %3293, ptr %NEXT_PC, align 4
  %3294 = load i32, ptr %NEXT_PC, align 4
  %3295 = add i32 %3294, 7
  %3296 = load i32, ptr %NEXT_PC, align 4
  %3297 = load ptr, ptr %MEMORY, align 4
  %3298 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3299 = load i8, ptr %3298, align 1
  %3300 = icmp ne i8 %3299, 0
  %3301 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %3300) #4
  %3302 = zext i1 %3301 to i8
  store i8 %3302, ptr %BRANCH_TAKEN, align 1
  %3303 = select i1 %3301, i32 %3295, i32 %3296
  store i32 %3303, ptr %NEXT_PC, align 4
  store ptr %3297, ptr %MEMORY, align 4
  %3304 = load i8, ptr %BRANCH_TAKEN, align 1
  %3305 = icmp eq i8 %3304, 1
  br i1 %3305, label %3306, label %3207

3306:                                             ; preds = %3291, %3207
  %3307 = load i32, ptr %NEXT_PC, align 4
  store i32 %3307, ptr %PC, align 4
  %3308 = add i32 %3307, 6
  store i32 %3308, ptr %NEXT_PC, align 4
  %3309 = load i32, ptr %EDI, align 4
  %3310 = add i32 %3309, 5824
  %3311 = load ptr, ptr %MEMORY, align 4
  store i32 %3310, ptr %ECX, align 4
  store ptr %3311, ptr %MEMORY, align 4
  br label %3312

3312:                                             ; preds = %3306
  %3313 = load i32, ptr %NEXT_PC, align 4
  store i32 %3313, ptr %PC, align 4
  %3314 = add i32 %3313, 3
  store i32 %3314, ptr %NEXT_PC, align 4
  %3315 = load i32, ptr %EBP, align 4
  %3316 = load i32, ptr %SSBASE, align 4
  %3317 = sub i32 %3315, 24
  %3318 = add i32 %3317, %3316
  %3319 = load ptr, ptr %MEMORY, align 4
  %3320 = call noundef i32 @__remill_read_memory_32(ptr noundef %3319, i32 noundef %3318) #3
  store i32 %3320, ptr %EDI, align 4
  store ptr %3319, ptr %MEMORY, align 4
  br label %3321

3321:                                             ; preds = %3580, %3312
  %3322 = load i32, ptr %NEXT_PC, align 4
  store i32 %3322, ptr %PC, align 4
  %3323 = add i32 %3322, 2
  store i32 %3323, ptr %NEXT_PC, align 4
  %3324 = load i32, ptr %ECX, align 4
  %3325 = load i32, ptr %DSBASE, align 4
  %3326 = add i32 %3324, %3325
  %3327 = load ptr, ptr %MEMORY, align 4
  %3328 = call noundef i32 @__remill_read_memory_32(ptr noundef %3327, i32 noundef %3326) #3
  store i32 %3328, ptr %EDX, align 4
  store ptr %3327, ptr %MEMORY, align 4
  br label %3329

3329:                                             ; preds = %3321
  %3330 = load i32, ptr %NEXT_PC, align 4
  store i32 %3330, ptr %PC, align 4
  %3331 = add i32 %3330, 2
  store i32 %3331, ptr %NEXT_PC, align 4
  %3332 = load i32, ptr %EDX, align 4
  %3333 = load ptr, ptr %MEMORY, align 4
  store i32 %3332, ptr %EAX, align 4
  store ptr %3333, ptr %MEMORY, align 4
  br label %3334

3334:                                             ; preds = %3329
  %3335 = load i32, ptr %NEXT_PC, align 4
  store i32 %3335, ptr %PC, align 4
  %3336 = add i32 %3335, 5
  store i32 %3336, ptr %NEXT_PC, align 4
  %3337 = load i32, ptr %EAX, align 4
  %3338 = load ptr, ptr %MEMORY, align 4
  %3339 = and i32 32767, %3337
  store i32 %3339, ptr %EAX, align 4
  %3340 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3340, align 1
  %3341 = trunc i32 %3339 to i8
  %3342 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3341)
  %3343 = and i8 %3342, 1
  %3344 = xor i8 %3343, 1
  %3345 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3344, ptr %3345, align 1
  %3346 = icmp eq i32 %3339, 0
  %3347 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3346, i32 noundef %3337, i32 noundef 32767, i32 noundef %3339) #3
  %3348 = zext i1 %3347 to i8
  %3349 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3348, ptr %3349, align 1
  %3350 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %3337, i32 noundef 32767, i32 noundef %3339) #3
  %3351 = zext i1 %3350 to i8
  %3352 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3351, ptr %3352, align 1
  %3353 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3353, align 1
  %3354 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3354, align 1
  store ptr %3338, ptr %MEMORY, align 4
  br label %3355

3355:                                             ; preds = %3334
  %3356 = load i32, ptr %NEXT_PC, align 4
  store i32 %3356, ptr %PC, align 4
  %3357 = add i32 %3356, 2
  store i32 %3357, ptr %NEXT_PC, align 4
  %3358 = load i32, ptr %EAX, align 4
  %3359 = load i32, ptr %EBX, align 4
  %3360 = load ptr, ptr %MEMORY, align 4
  %3361 = sub i32 %3358, %3359
  %3362 = icmp ult i32 %3358, %3359
  %3363 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3362, i32 noundef %3358, i32 noundef %3359, i32 noundef %3361) #3
  %3364 = zext i1 %3363 to i8
  %3365 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3364, ptr %3365, align 1
  %3366 = trunc i32 %3361 to i8
  %3367 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3366)
  %3368 = and i8 %3367, 1
  %3369 = xor i8 %3368, 1
  %3370 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3369, ptr %3370, align 1
  %3371 = xor i32 %3361, %3358
  %3372 = xor i32 %3371, %3359
  %3373 = trunc i32 %3372 to i8
  %3374 = lshr i8 %3373, 4
  %3375 = and i8 %3374, 1
  %3376 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3375, ptr %3376, align 1
  %3377 = icmp eq i32 %3358, %3359
  %3378 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3377, i32 noundef %3358, i32 noundef %3359, i32 noundef %3361) #3
  %3379 = zext i1 %3378 to i8
  %3380 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3379, ptr %3380, align 1
  %3381 = icmp slt i32 %3361, 0
  %3382 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3381, i32 noundef %3358, i32 noundef %3359, i32 noundef %3361) #3
  %3383 = zext i1 %3382 to i8
  %3384 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3383, ptr %3384, align 1
  %3385 = xor i32 %3359, %3358
  %3386 = lshr i32 %3385, 31
  %3387 = lshr i32 %3371, 31
  %3388 = add nuw nsw i32 %3387, %3386
  %3389 = icmp eq i32 %3388, 2
  %3390 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3389, i32 noundef %3358, i32 noundef %3359, i32 noundef %3361) #3
  %3391 = zext i1 %3390 to i8
  %3392 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3391, ptr %3392, align 1
  store ptr %3360, ptr %MEMORY, align 4
  br label %3393

3393:                                             ; preds = %3355
  %3394 = load i32, ptr %NEXT_PC, align 4
  store i32 %3394, ptr %PC, align 4
  %3395 = add i32 %3394, 2
  store i32 %3395, ptr %NEXT_PC, align 4
  %3396 = load i32, ptr %NEXT_PC, align 4
  %3397 = add i32 %3396, 10
  %3398 = load i32, ptr %NEXT_PC, align 4
  %3399 = load ptr, ptr %MEMORY, align 4
  %3400 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3401 = load i8, ptr %3400, align 1
  %3402 = icmp eq i8 %3401, 0
  %3403 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3402) #4
  %3404 = zext i1 %3403 to i8
  store i8 %3404, ptr %BRANCH_TAKEN, align 1
  %3405 = select i1 %3403, i32 %3397, i32 %3398
  store i32 %3405, ptr %NEXT_PC, align 4
  store ptr %3399, ptr %MEMORY, align 4
  %3406 = load i8, ptr %BRANCH_TAKEN, align 1
  %3407 = icmp eq i8 %3406, 1
  br i1 %3407, label %3408, label %3445

3408:                                             ; preds = %3512, %3497, %3393
  %3409 = load i32, ptr %NEXT_PC, align 4
  store i32 %3409, ptr %PC, align 4
  %3410 = add i32 %3409, 3
  store i32 %3410, ptr %NEXT_PC, align 4
  %3411 = load i32, ptr %ECX, align 4
  %3412 = load ptr, ptr %MEMORY, align 4
  %3413 = add i32 4, %3411
  store i32 %3413, ptr %ECX, align 4
  %3414 = icmp ult i32 %3413, %3411
  %3415 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3414, i32 noundef %3411, i32 noundef 4, i32 noundef %3413) #3
  %3416 = zext i1 %3415 to i8
  %3417 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3416, ptr %3417, align 1
  %3418 = trunc i32 %3413 to i8
  %3419 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3418)
  %3420 = and i8 %3419, 1
  %3421 = xor i8 %3420, 1
  %3422 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3421, ptr %3422, align 1
  %3423 = xor i32 %3413, %3411
  %3424 = xor i32 %3423, 4
  %3425 = trunc i32 %3424 to i8
  %3426 = lshr i8 %3425, 4
  %3427 = and i8 %3426, 1
  %3428 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3427, ptr %3428, align 1
  %3429 = icmp eq i32 %3413, 0
  %3430 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3429, i32 noundef %3411, i32 noundef 4, i32 noundef %3413) #3
  %3431 = zext i1 %3430 to i8
  %3432 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3431, ptr %3432, align 1
  %3433 = icmp slt i32 %3413, 0
  %3434 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3433, i32 noundef %3411, i32 noundef 4, i32 noundef %3413) #3
  %3435 = zext i1 %3434 to i8
  %3436 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3435, ptr %3436, align 1
  %3437 = lshr i32 %3423, 31
  %3438 = xor i32 %3413, 4
  %3439 = lshr i32 %3438, 31
  %3440 = add nuw nsw i32 %3437, %3439
  %3441 = icmp eq i32 %3440, 2
  %3442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3441, i32 noundef %3411, i32 noundef 4, i32 noundef %3413) #3
  %3443 = zext i1 %3442 to i8
  %3444 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3443, ptr %3444, align 1
  store ptr %3412, ptr %MEMORY, align 4
  br label %3543

3445:                                             ; preds = %3393
  %3446 = load i32, ptr %NEXT_PC, align 4
  store i32 %3446, ptr %PC, align 4
  %3447 = add i32 %3446, 1
  store i32 %3447, ptr %NEXT_PC, align 4
  %3448 = load i32, ptr %ESI, align 4
  %3449 = load ptr, ptr %MEMORY, align 4
  %3450 = add i32 %3448, 1
  store i32 %3450, ptr %ESI, align 4
  %3451 = trunc i32 %3450 to i8
  %3452 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3451)
  %3453 = and i8 %3452, 1
  %3454 = xor i8 %3453, 1
  %3455 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3454, ptr %3455, align 1
  %3456 = xor i32 %3450, %3448
  %3457 = trunc i32 %3456 to i8
  %3458 = lshr i8 %3457, 4
  %3459 = and i8 %3458, 1
  %3460 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3459, ptr %3460, align 1
  %3461 = icmp eq i32 %3450, 0
  %3462 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3461, i32 noundef %3448, i32 noundef 1, i32 noundef %3450) #3
  %3463 = zext i1 %3462 to i8
  %3464 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3463, ptr %3464, align 1
  %3465 = icmp slt i32 %3450, 0
  %3466 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3465, i32 noundef %3448, i32 noundef 1, i32 noundef %3450) #3
  %3467 = zext i1 %3466 to i8
  %3468 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3467, ptr %3468, align 1
  %3469 = lshr i32 %3456, 31
  %3470 = lshr i32 %3450, 31
  %3471 = add nuw nsw i32 %3469, %3470
  %3472 = icmp eq i32 %3471, 2
  %3473 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3472, i32 noundef %3448, i32 noundef 1, i32 noundef %3450) #3
  %3474 = zext i1 %3473 to i8
  %3475 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3474, ptr %3475, align 1
  store ptr %3449, ptr %MEMORY, align 4
  br label %3476

3476:                                             ; preds = %3445
  %3477 = load i32, ptr %NEXT_PC, align 4
  store i32 %3477, ptr %PC, align 4
  %3478 = add i32 %3477, 6
  store i32 %3478, ptr %NEXT_PC, align 4
  %3479 = load i32, ptr %EDX, align 4
  %3480 = load ptr, ptr %MEMORY, align 4
  %3481 = and i32 32768, %3479
  %3482 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3482, align 1
  %3483 = trunc i32 %3481 to i8
  %3484 = and i8 %3483, 1
  %3485 = xor i8 %3484, 1
  %3486 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3485, ptr %3486, align 1
  %3487 = icmp eq i32 %3481, 0
  %3488 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3487, i32 noundef %3479, i32 noundef 32768, i32 noundef %3481) #3
  %3489 = zext i1 %3488 to i8
  %3490 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3489, ptr %3490, align 1
  %3491 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %3479, i32 noundef 32768, i32 noundef %3481) #3
  %3492 = zext i1 %3491 to i8
  %3493 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3492, ptr %3493, align 1
  %3494 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3494, align 1
  %3495 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3495, align 1
  %3496 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3496, ptr %3495, align 1
  store ptr %3480, ptr %MEMORY, align 4
  br label %3497

3497:                                             ; preds = %3476
  %3498 = load i32, ptr %NEXT_PC, align 4
  store i32 %3498, ptr %PC, align 4
  %3499 = add i32 %3498, 2
  store i32 %3499, ptr %NEXT_PC, align 4
  %3500 = load i32, ptr %NEXT_PC, align 4
  %3501 = add i32 %3500, 1
  %3502 = load i32, ptr %NEXT_PC, align 4
  %3503 = load ptr, ptr %MEMORY, align 4
  %3504 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3505 = load i8, ptr %3504, align 1
  %3506 = icmp ne i8 %3505, 0
  %3507 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %3506) #4
  %3508 = zext i1 %3507 to i8
  store i8 %3508, ptr %BRANCH_TAKEN, align 1
  %3509 = select i1 %3507, i32 %3501, i32 %3502
  store i32 %3509, ptr %NEXT_PC, align 4
  store ptr %3503, ptr %MEMORY, align 4
  %3510 = load i8, ptr %BRANCH_TAKEN, align 1
  %3511 = icmp eq i8 %3510, 1
  br i1 %3511, label %3408, label %3512

3512:                                             ; preds = %3497
  %3513 = load i32, ptr %NEXT_PC, align 4
  store i32 %3513, ptr %PC, align 4
  %3514 = add i32 %3513, 1
  store i32 %3514, ptr %NEXT_PC, align 4
  %3515 = load i32, ptr %ESI, align 4
  %3516 = load ptr, ptr %MEMORY, align 4
  %3517 = add i32 %3515, 1
  store i32 %3517, ptr %ESI, align 4
  %3518 = trunc i32 %3517 to i8
  %3519 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3518)
  %3520 = and i8 %3519, 1
  %3521 = xor i8 %3520, 1
  %3522 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3521, ptr %3522, align 1
  %3523 = xor i32 %3517, %3515
  %3524 = trunc i32 %3523 to i8
  %3525 = lshr i8 %3524, 4
  %3526 = and i8 %3525, 1
  %3527 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3526, ptr %3527, align 1
  %3528 = icmp eq i32 %3517, 0
  %3529 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3528, i32 noundef %3515, i32 noundef 1, i32 noundef %3517) #3
  %3530 = zext i1 %3529 to i8
  %3531 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3530, ptr %3531, align 1
  %3532 = icmp slt i32 %3517, 0
  %3533 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3532, i32 noundef %3515, i32 noundef 1, i32 noundef %3517) #3
  %3534 = zext i1 %3533 to i8
  %3535 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3534, ptr %3535, align 1
  %3536 = lshr i32 %3523, 31
  %3537 = lshr i32 %3517, 31
  %3538 = add nuw nsw i32 %3536, %3537
  %3539 = icmp eq i32 %3538, 2
  %3540 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3539, i32 noundef %3515, i32 noundef 1, i32 noundef %3517) #3
  %3541 = zext i1 %3540 to i8
  %3542 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3541, ptr %3542, align 1
  store ptr %3516, ptr %MEMORY, align 4
  br label %3408

3543:                                             ; preds = %3408
  %3544 = load i32, ptr %NEXT_PC, align 4
  store i32 %3544, ptr %PC, align 4
  %3545 = add i32 %3544, 3
  store i32 %3545, ptr %NEXT_PC, align 4
  %3546 = load i32, ptr %EDI, align 4
  %3547 = load ptr, ptr %MEMORY, align 4
  %3548 = sub i32 %3546, 1
  store i32 %3548, ptr %EDI, align 4
  %3549 = icmp ult i32 %3546, 1
  %3550 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3549, i32 noundef %3546, i32 noundef 1, i32 noundef %3548) #3
  %3551 = zext i1 %3550 to i8
  %3552 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3551, ptr %3552, align 1
  %3553 = trunc i32 %3548 to i8
  %3554 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3553)
  %3555 = and i8 %3554, 1
  %3556 = xor i8 %3555, 1
  %3557 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3556, ptr %3557, align 1
  %3558 = xor i32 %3548, %3546
  %3559 = xor i32 %3558, 1
  %3560 = trunc i32 %3559 to i8
  %3561 = lshr i8 %3560, 4
  %3562 = and i8 %3561, 1
  %3563 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3562, ptr %3563, align 1
  %3564 = icmp eq i32 %3546, 1
  %3565 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3564, i32 noundef %3546, i32 noundef 1, i32 noundef %3548) #3
  %3566 = zext i1 %3565 to i8
  %3567 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3566, ptr %3567, align 1
  %3568 = icmp slt i32 %3548, 0
  %3569 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3568, i32 noundef %3546, i32 noundef 1, i32 noundef %3548) #3
  %3570 = zext i1 %3569 to i8
  %3571 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3570, ptr %3571, align 1
  %3572 = xor i32 1, %3546
  %3573 = lshr i32 %3572, 31
  %3574 = lshr i32 %3558, 31
  %3575 = add nuw nsw i32 %3574, %3573
  %3576 = icmp eq i32 %3575, 2
  %3577 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3576, i32 noundef %3546, i32 noundef 1, i32 noundef %3548) #3
  %3578 = zext i1 %3577 to i8
  %3579 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3578, ptr %3579, align 1
  store ptr %3547, ptr %MEMORY, align 4
  br label %3580

3580:                                             ; preds = %3543
  %3581 = load i32, ptr %NEXT_PC, align 4
  store i32 %3581, ptr %PC, align 4
  %3582 = add i32 %3581, 2
  store i32 %3582, ptr %NEXT_PC, align 4
  %3583 = load i32, ptr %NEXT_PC, align 4
  %3584 = sub i32 %3583, 31
  %3585 = load i32, ptr %NEXT_PC, align 4
  %3586 = load ptr, ptr %MEMORY, align 4
  %3587 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3588 = load i8, ptr %3587, align 1
  %3589 = icmp eq i8 %3588, 0
  %3590 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3589) #4
  %3591 = zext i1 %3590 to i8
  store i8 %3591, ptr %BRANCH_TAKEN, align 1
  %3592 = select i1 %3590, i32 %3584, i32 %3585
  store i32 %3592, ptr %NEXT_PC, align 4
  store ptr %3586, ptr %MEMORY, align 4
  %3593 = load i8, ptr %BRANCH_TAKEN, align 1
  %3594 = icmp eq i8 %3593, 1
  br i1 %3594, label %3321, label %3595

3595:                                             ; preds = %3580
  %3596 = load i32, ptr %NEXT_PC, align 4
  store i32 %3596, ptr %PC, align 4
  %3597 = add i32 %3596, 3
  store i32 %3597, ptr %NEXT_PC, align 4
  %3598 = load i32, ptr %EBP, align 4
  %3599 = load i32, ptr %SSBASE, align 4
  %3600 = sub i32 %3598, 28
  %3601 = add i32 %3600, %3599
  %3602 = load ptr, ptr %MEMORY, align 4
  %3603 = call noundef i32 @__remill_read_memory_32(ptr noundef %3602, i32 noundef %3601) #3
  store i32 %3603, ptr %EDI, align 4
  store ptr %3602, ptr %MEMORY, align 4
  br label %3604

3604:                                             ; preds = %3595
  %3605 = load i32, ptr %NEXT_PC, align 4
  store i32 %3605, ptr %PC, align 4
  %3606 = add i32 %3605, 6
  store i32 %3606, ptr %NEXT_PC, align 4
  %3607 = load i32, ptr %EDI, align 4
  %3608 = load i32, ptr %DSBASE, align 4
  %3609 = add i32 %3607, 6084
  %3610 = add i32 %3609, %3608
  %3611 = load ptr, ptr %MEMORY, align 4
  %3612 = call noundef i32 @__remill_read_memory_32(ptr noundef %3611, i32 noundef %3610) #3
  store i32 %3612, ptr %EAX, align 4
  store ptr %3611, ptr %MEMORY, align 4
  br label %3613

3613:                                             ; preds = %3604
  %3614 = load i32, ptr %NEXT_PC, align 4
  store i32 %3614, ptr %PC, align 4
  %3615 = add i32 %3614, 2
  store i32 %3615, ptr %NEXT_PC, align 4
  %3616 = load i32, ptr %EAX, align 4
  %3617 = load i32, ptr %EAX, align 4
  %3618 = load ptr, ptr %MEMORY, align 4
  %3619 = and i32 %3617, %3616
  %3620 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3620, align 1
  %3621 = trunc i32 %3619 to i8
  %3622 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3621)
  %3623 = and i8 %3622, 1
  %3624 = xor i8 %3623, 1
  %3625 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3624, ptr %3625, align 1
  %3626 = icmp eq i32 %3619, 0
  %3627 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3626, i32 noundef %3616, i32 noundef %3617, i32 noundef %3619) #3
  %3628 = zext i1 %3627 to i8
  %3629 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3628, ptr %3629, align 1
  %3630 = icmp slt i32 %3619, 0
  %3631 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3630, i32 noundef %3616, i32 noundef %3617, i32 noundef %3619) #3
  %3632 = zext i1 %3631 to i8
  %3633 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3632, ptr %3633, align 1
  %3634 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3634, align 1
  %3635 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3635, align 1
  %3636 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3636, ptr %3635, align 1
  store ptr %3618, ptr %MEMORY, align 4
  br label %3637

3637:                                             ; preds = %3613
  %3638 = load i32, ptr %NEXT_PC, align 4
  store i32 %3638, ptr %PC, align 4
  %3639 = add i32 %3638, 2
  store i32 %3639, ptr %NEXT_PC, align 4
  %3640 = load i32, ptr %NEXT_PC, align 4
  %3641 = add i32 %3640, 35
  %3642 = load i32, ptr %NEXT_PC, align 4
  %3643 = load ptr, ptr %MEMORY, align 4
  %3644 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3645 = load i8, ptr %3644, align 1
  %3646 = icmp ne i8 %3645, 0
  %3647 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %3646) #4
  %3648 = zext i1 %3647 to i8
  store i8 %3648, ptr %BRANCH_TAKEN, align 1
  %3649 = select i1 %3647, i32 %3641, i32 %3642
  store i32 %3649, ptr %NEXT_PC, align 4
  store ptr %3643, ptr %MEMORY, align 4
  %3650 = load i8, ptr %BRANCH_TAKEN, align 1
  %3651 = icmp eq i8 %3650, 1
  br i1 %3651, label %3652, label %3661

3652:                                             ; preds = %3947, %3932, %3890, %3758, %3701, %3637
  %3653 = load i32, ptr %NEXT_PC, align 4
  store i32 %3653, ptr %PC, align 4
  %3654 = add i32 %3653, 6
  store i32 %3654, ptr %NEXT_PC, align 4
  %3655 = load i32, ptr %EDI, align 4
  %3656 = load i32, ptr %DSBASE, align 4
  %3657 = add i32 %3655, 5964
  %3658 = add i32 %3657, %3656
  %3659 = load ptr, ptr %MEMORY, align 4
  %3660 = call noundef i32 @__remill_read_memory_32(ptr noundef %3659, i32 noundef %3658) #3
  store i32 %3660, ptr %EAX, align 4
  store ptr %3659, ptr %MEMORY, align 4
  br label %3978

3661:                                             ; preds = %3637
  %3662 = load i32, ptr %NEXT_PC, align 4
  store i32 %3662, ptr %PC, align 4
  %3663 = add i32 %3662, 3
  store i32 %3663, ptr %NEXT_PC, align 4
  %3664 = load i32, ptr %EAX, align 4
  %3665 = load i32, ptr %DSBASE, align 4
  %3666 = add i32 %3664, %3665
  %3667 = load ptr, ptr %MEMORY, align 4
  %3668 = call noundef i32 @__remill_read_memory_32(ptr noundef %3667, i32 noundef %3666) #3
  %3669 = sub i32 %3668, 2
  %3670 = icmp ult i32 %3668, 2
  %3671 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3670, i32 noundef %3668, i32 noundef 2, i32 noundef %3669) #3
  %3672 = zext i1 %3671 to i8
  %3673 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3672, ptr %3673, align 1
  %3674 = trunc i32 %3669 to i8
  %3675 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3674)
  %3676 = and i8 %3675, 1
  %3677 = xor i8 %3676, 1
  %3678 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3677, ptr %3678, align 1
  %3679 = xor i32 %3669, %3668
  %3680 = xor i32 %3679, 2
  %3681 = trunc i32 %3680 to i8
  %3682 = lshr i8 %3681, 4
  %3683 = and i8 %3682, 1
  %3684 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3683, ptr %3684, align 1
  %3685 = icmp eq i32 %3668, 2
  %3686 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3685, i32 noundef %3668, i32 noundef 2, i32 noundef %3669) #3
  %3687 = zext i1 %3686 to i8
  %3688 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3687, ptr %3688, align 1
  %3689 = icmp slt i32 %3669, 0
  %3690 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3689, i32 noundef %3668, i32 noundef 2, i32 noundef %3669) #3
  %3691 = zext i1 %3690 to i8
  %3692 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3691, ptr %3692, align 1
  %3693 = xor i32 %3668, 2
  %3694 = lshr i32 %3693, 31
  %3695 = lshr i32 %3679, 31
  %3696 = add nuw nsw i32 %3695, %3694
  %3697 = icmp eq i32 %3696, 2
  %3698 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3697, i32 noundef %3668, i32 noundef 2, i32 noundef %3669) #3
  %3699 = zext i1 %3698 to i8
  %3700 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3699, ptr %3700, align 1
  store ptr %3667, ptr %MEMORY, align 4
  br label %3701

3701:                                             ; preds = %3661
  %3702 = load i32, ptr %NEXT_PC, align 4
  store i32 %3702, ptr %PC, align 4
  %3703 = add i32 %3702, 2
  store i32 %3703, ptr %NEXT_PC, align 4
  %3704 = load i32, ptr %NEXT_PC, align 4
  %3705 = add i32 %3704, 30
  %3706 = load i32, ptr %NEXT_PC, align 4
  %3707 = load ptr, ptr %MEMORY, align 4
  %3708 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3709 = load i8, ptr %3708, align 1
  %3710 = icmp eq i8 %3709, 0
  %3711 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3710) #4
  %3712 = zext i1 %3711 to i8
  store i8 %3712, ptr %BRANCH_TAKEN, align 1
  %3713 = select i1 %3711, i32 %3705, i32 %3706
  store i32 %3713, ptr %NEXT_PC, align 4
  store ptr %3707, ptr %MEMORY, align 4
  %3714 = load i8, ptr %BRANCH_TAKEN, align 1
  %3715 = icmp eq i8 %3714, 1
  br i1 %3715, label %3652, label %3716

3716:                                             ; preds = %3701
  %3717 = load i32, ptr %NEXT_PC, align 4
  store i32 %3717, ptr %PC, align 4
  %3718 = add i32 %3717, 3
  store i32 %3718, ptr %NEXT_PC, align 4
  %3719 = load i32, ptr %EAX, align 4
  %3720 = load i32, ptr %DSBASE, align 4
  %3721 = add i32 %3719, 4
  %3722 = add i32 %3721, %3720
  %3723 = load i32, ptr %EBX, align 4
  %3724 = load ptr, ptr %MEMORY, align 4
  %3725 = call noundef i32 @__remill_read_memory_32(ptr noundef %3724, i32 noundef %3722) #3
  %3726 = sub i32 %3725, %3723
  %3727 = icmp ult i32 %3725, %3723
  %3728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3727, i32 noundef %3725, i32 noundef %3723, i32 noundef %3726) #3
  %3729 = zext i1 %3728 to i8
  %3730 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3729, ptr %3730, align 1
  %3731 = trunc i32 %3726 to i8
  %3732 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3731)
  %3733 = and i8 %3732, 1
  %3734 = xor i8 %3733, 1
  %3735 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3734, ptr %3735, align 1
  %3736 = xor i32 %3726, %3725
  %3737 = xor i32 %3736, %3723
  %3738 = trunc i32 %3737 to i8
  %3739 = lshr i8 %3738, 4
  %3740 = and i8 %3739, 1
  %3741 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3740, ptr %3741, align 1
  %3742 = icmp eq i32 %3725, %3723
  %3743 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3742, i32 noundef %3725, i32 noundef %3723, i32 noundef %3726) #3
  %3744 = zext i1 %3743 to i8
  %3745 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3744, ptr %3745, align 1
  %3746 = icmp slt i32 %3726, 0
  %3747 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3746, i32 noundef %3725, i32 noundef %3723, i32 noundef %3726) #3
  %3748 = zext i1 %3747 to i8
  %3749 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3748, ptr %3749, align 1
  %3750 = xor i32 %3725, %3723
  %3751 = lshr i32 %3750, 31
  %3752 = lshr i32 %3736, 31
  %3753 = add nuw nsw i32 %3752, %3751
  %3754 = icmp eq i32 %3753, 2
  %3755 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3754, i32 noundef %3725, i32 noundef %3723, i32 noundef %3726) #3
  %3756 = zext i1 %3755 to i8
  %3757 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3756, ptr %3757, align 1
  store ptr %3724, ptr %MEMORY, align 4
  br label %3758

3758:                                             ; preds = %3716
  %3759 = load i32, ptr %NEXT_PC, align 4
  store i32 %3759, ptr %PC, align 4
  %3760 = add i32 %3759, 2
  store i32 %3760, ptr %NEXT_PC, align 4
  %3761 = load i32, ptr %NEXT_PC, align 4
  %3762 = add i32 %3761, 25
  %3763 = load i32, ptr %NEXT_PC, align 4
  %3764 = load ptr, ptr %MEMORY, align 4
  %3765 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3766 = load i8, ptr %3765, align 1
  %3767 = icmp eq i8 %3766, 0
  %3768 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3767) #4
  %3769 = zext i1 %3768 to i8
  store i8 %3769, ptr %BRANCH_TAKEN, align 1
  %3770 = select i1 %3768, i32 %3762, i32 %3763
  store i32 %3770, ptr %NEXT_PC, align 4
  store ptr %3764, ptr %MEMORY, align 4
  %3771 = load i8, ptr %BRANCH_TAKEN, align 1
  %3772 = icmp eq i8 %3771, 1
  br i1 %3772, label %3652, label %3773

3773:                                             ; preds = %3758
  %3774 = load i32, ptr %NEXT_PC, align 4
  store i32 %3774, ptr %PC, align 4
  %3775 = add i32 %3774, 6
  store i32 %3775, ptr %NEXT_PC, align 4
  %3776 = load i32, ptr %EDI, align 4
  %3777 = load i32, ptr %DSBASE, align 4
  %3778 = add i32 %3776, 12068
  %3779 = add i32 %3778, %3777
  %3780 = load ptr, ptr %MEMORY, align 4
  %3781 = call noundef i32 @__remill_read_memory_32(ptr noundef %3780, i32 noundef %3779) #3
  store i32 %3781, ptr %EAX, align 4
  store ptr %3780, ptr %MEMORY, align 4
  br label %3782

3782:                                             ; preds = %3773
  %3783 = load i32, ptr %NEXT_PC, align 4
  store i32 %3783, ptr %PC, align 4
  %3784 = add i32 %3783, 2
  store i32 %3784, ptr %NEXT_PC, align 4
  %3785 = load i32, ptr %EAX, align 4
  %3786 = load i32, ptr %EAX, align 4
  %3787 = load ptr, ptr %MEMORY, align 4
  %3788 = and i32 %3786, %3785
  %3789 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3789, align 1
  %3790 = trunc i32 %3788 to i8
  %3791 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3790)
  %3792 = and i8 %3791, 1
  %3793 = xor i8 %3792, 1
  %3794 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3793, ptr %3794, align 1
  %3795 = icmp eq i32 %3788, 0
  %3796 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3795, i32 noundef %3785, i32 noundef %3786, i32 noundef %3788) #3
  %3797 = zext i1 %3796 to i8
  %3798 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3797, ptr %3798, align 1
  %3799 = icmp slt i32 %3788, 0
  %3800 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3799, i32 noundef %3785, i32 noundef %3786, i32 noundef %3788) #3
  %3801 = zext i1 %3800 to i8
  %3802 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3801, ptr %3802, align 1
  %3803 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3803, align 1
  %3804 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3804, align 1
  %3805 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3805, ptr %3804, align 1
  store ptr %3787, ptr %MEMORY, align 4
  br label %3806

3806:                                             ; preds = %3782
  %3807 = load i32, ptr %NEXT_PC, align 4
  store i32 %3807, ptr %PC, align 4
  %3808 = add i32 %3807, 2
  store i32 %3808, ptr %NEXT_PC, align 4
  %3809 = load i32, ptr %NEXT_PC, align 4
  %3810 = add i32 %3809, 4
  %3811 = load i32, ptr %NEXT_PC, align 4
  %3812 = load ptr, ptr %MEMORY, align 4
  %3813 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3814 = load i8, ptr %3813, align 1
  %3815 = icmp ne i8 %3814, 0
  %3816 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %3815) #4
  %3817 = zext i1 %3816 to i8
  store i8 %3817, ptr %BRANCH_TAKEN, align 1
  %3818 = select i1 %3816, i32 %3810, i32 %3811
  store i32 %3818, ptr %NEXT_PC, align 4
  store ptr %3812, ptr %MEMORY, align 4
  %3819 = load i8, ptr %BRANCH_TAKEN, align 1
  %3820 = icmp eq i8 %3819, 1
  br i1 %3820, label %3821, label %3852

3821:                                             ; preds = %3890, %3806
  %3822 = load i32, ptr %NEXT_PC, align 4
  store i32 %3822, ptr %PC, align 4
  %3823 = add i32 %3822, 1
  store i32 %3823, ptr %NEXT_PC, align 4
  %3824 = load i32, ptr %ESI, align 4
  %3825 = load ptr, ptr %MEMORY, align 4
  %3826 = add i32 %3824, 1
  store i32 %3826, ptr %ESI, align 4
  %3827 = trunc i32 %3826 to i8
  %3828 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3827)
  %3829 = and i8 %3828, 1
  %3830 = xor i8 %3829, 1
  %3831 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3830, ptr %3831, align 1
  %3832 = xor i32 %3826, %3824
  %3833 = trunc i32 %3832 to i8
  %3834 = lshr i8 %3833, 4
  %3835 = and i8 %3834, 1
  %3836 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3835, ptr %3836, align 1
  %3837 = icmp eq i32 %3826, 0
  %3838 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3837, i32 noundef %3824, i32 noundef 1, i32 noundef %3826) #3
  %3839 = zext i1 %3838 to i8
  %3840 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3839, ptr %3840, align 1
  %3841 = icmp slt i32 %3826, 0
  %3842 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3841, i32 noundef %3824, i32 noundef 1, i32 noundef %3826) #3
  %3843 = zext i1 %3842 to i8
  %3844 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3843, ptr %3844, align 1
  %3845 = lshr i32 %3832, 31
  %3846 = lshr i32 %3826, 31
  %3847 = add nuw nsw i32 %3845, %3846
  %3848 = icmp eq i32 %3847, 2
  %3849 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3848, i32 noundef %3824, i32 noundef 1, i32 noundef %3826) #3
  %3850 = zext i1 %3849 to i8
  %3851 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3850, ptr %3851, align 1
  store ptr %3825, ptr %MEMORY, align 4
  br label %3905

3852:                                             ; preds = %3806
  %3853 = load i32, ptr %NEXT_PC, align 4
  store i32 %3853, ptr %PC, align 4
  %3854 = add i32 %3853, 2
  store i32 %3854, ptr %NEXT_PC, align 4
  %3855 = load i32, ptr %EAX, align 4
  %3856 = load i32, ptr %EBX, align 4
  %3857 = load ptr, ptr %MEMORY, align 4
  %3858 = sub i32 %3855, %3856
  %3859 = icmp ult i32 %3855, %3856
  %3860 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3859, i32 noundef %3855, i32 noundef %3856, i32 noundef %3858) #3
  %3861 = zext i1 %3860 to i8
  %3862 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3861, ptr %3862, align 1
  %3863 = trunc i32 %3858 to i8
  %3864 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3863)
  %3865 = and i8 %3864, 1
  %3866 = xor i8 %3865, 1
  %3867 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3866, ptr %3867, align 1
  %3868 = xor i32 %3858, %3855
  %3869 = xor i32 %3868, %3856
  %3870 = trunc i32 %3869 to i8
  %3871 = lshr i8 %3870, 4
  %3872 = and i8 %3871, 1
  %3873 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3872, ptr %3873, align 1
  %3874 = icmp eq i32 %3855, %3856
  %3875 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3874, i32 noundef %3855, i32 noundef %3856, i32 noundef %3858) #3
  %3876 = zext i1 %3875 to i8
  %3877 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3876, ptr %3877, align 1
  %3878 = icmp slt i32 %3858, 0
  %3879 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3878, i32 noundef %3855, i32 noundef %3856, i32 noundef %3858) #3
  %3880 = zext i1 %3879 to i8
  %3881 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3880, ptr %3881, align 1
  %3882 = xor i32 %3856, %3855
  %3883 = lshr i32 %3882, 31
  %3884 = lshr i32 %3868, 31
  %3885 = add nuw nsw i32 %3884, %3883
  %3886 = icmp eq i32 %3885, 2
  %3887 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3886, i32 noundef %3855, i32 noundef %3856, i32 noundef %3858) #3
  %3888 = zext i1 %3887 to i8
  %3889 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3888, ptr %3889, align 1
  store ptr %3857, ptr %MEMORY, align 4
  br label %3890

3890:                                             ; preds = %3852
  %3891 = load i32, ptr %NEXT_PC, align 4
  store i32 %3891, ptr %PC, align 4
  %3892 = add i32 %3891, 2
  store i32 %3892, ptr %NEXT_PC, align 4
  %3893 = load i32, ptr %NEXT_PC, align 4
  %3894 = add i32 %3893, 11
  %3895 = load i32, ptr %NEXT_PC, align 4
  %3896 = load ptr, ptr %MEMORY, align 4
  %3897 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3898 = load i8, ptr %3897, align 1
  %3899 = icmp eq i8 %3898, 0
  %3900 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3899) #4
  %3901 = zext i1 %3900 to i8
  store i8 %3901, ptr %BRANCH_TAKEN, align 1
  %3902 = select i1 %3900, i32 %3894, i32 %3895
  store i32 %3902, ptr %NEXT_PC, align 4
  store ptr %3896, ptr %MEMORY, align 4
  %3903 = load i8, ptr %BRANCH_TAKEN, align 1
  %3904 = icmp eq i8 %3903, 1
  br i1 %3904, label %3652, label %3821

3905:                                             ; preds = %3821
  %3906 = load i32, ptr %NEXT_PC, align 4
  store i32 %3906, ptr %PC, align 4
  %3907 = add i32 %3906, 7
  store i32 %3907, ptr %NEXT_PC, align 4
  %3908 = load i32, ptr %EDI, align 4
  %3909 = load i32, ptr %DSBASE, align 4
  %3910 = add i32 %3908, 6092
  %3911 = add i32 %3910, %3909
  %3912 = load ptr, ptr %MEMORY, align 4
  %3913 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %3912, i32 noundef %3911) #3
  %3914 = and i8 %3913, 2
  %3915 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3915, align 1
  %3916 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3914)
  %3917 = and i8 %3916, 1
  %3918 = xor i8 %3917, 1
  %3919 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3918, ptr %3919, align 1
  %3920 = zext i8 %3914 to i32
  %3921 = icmp eq i8 %3914, 0
  %3922 = zext i8 %3913 to i32
  %3923 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3921, i32 noundef %3922, i32 noundef 2, i32 noundef %3920) #3
  %3924 = zext i1 %3923 to i8
  %3925 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3924, ptr %3925, align 1
  %3926 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %3922, i32 noundef 2, i32 noundef %3920) #3
  %3927 = zext i1 %3926 to i8
  %3928 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3927, ptr %3928, align 1
  %3929 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3929, align 1
  %3930 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3930, align 1
  %3931 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3931, ptr %3930, align 1
  store ptr %3912, ptr %MEMORY, align 4
  br label %3932

3932:                                             ; preds = %3905
  %3933 = load i32, ptr %NEXT_PC, align 4
  store i32 %3933, ptr %PC, align 4
  %3934 = add i32 %3933, 2
  store i32 %3934, ptr %NEXT_PC, align 4
  %3935 = load i32, ptr %NEXT_PC, align 4
  %3936 = add i32 %3935, 1
  %3937 = load i32, ptr %NEXT_PC, align 4
  %3938 = load ptr, ptr %MEMORY, align 4
  %3939 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3940 = load i8, ptr %3939, align 1
  %3941 = icmp ne i8 %3940, 0
  %3942 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %3941) #4
  %3943 = zext i1 %3942 to i8
  store i8 %3943, ptr %BRANCH_TAKEN, align 1
  %3944 = select i1 %3942, i32 %3936, i32 %3937
  store i32 %3944, ptr %NEXT_PC, align 4
  store ptr %3938, ptr %MEMORY, align 4
  %3945 = load i8, ptr %BRANCH_TAKEN, align 1
  %3946 = icmp eq i8 %3945, 1
  br i1 %3946, label %3652, label %3947

3947:                                             ; preds = %3932
  %3948 = load i32, ptr %NEXT_PC, align 4
  store i32 %3948, ptr %PC, align 4
  %3949 = add i32 %3948, 1
  store i32 %3949, ptr %NEXT_PC, align 4
  %3950 = load i32, ptr %ESI, align 4
  %3951 = load ptr, ptr %MEMORY, align 4
  %3952 = add i32 %3950, 1
  store i32 %3952, ptr %ESI, align 4
  %3953 = trunc i32 %3952 to i8
  %3954 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3953)
  %3955 = and i8 %3954, 1
  %3956 = xor i8 %3955, 1
  %3957 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3956, ptr %3957, align 1
  %3958 = xor i32 %3952, %3950
  %3959 = trunc i32 %3958 to i8
  %3960 = lshr i8 %3959, 4
  %3961 = and i8 %3960, 1
  %3962 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3961, ptr %3962, align 1
  %3963 = icmp eq i32 %3952, 0
  %3964 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3963, i32 noundef %3950, i32 noundef 1, i32 noundef %3952) #3
  %3965 = zext i1 %3964 to i8
  %3966 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3965, ptr %3966, align 1
  %3967 = icmp slt i32 %3952, 0
  %3968 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3967, i32 noundef %3950, i32 noundef 1, i32 noundef %3952) #3
  %3969 = zext i1 %3968 to i8
  %3970 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3969, ptr %3970, align 1
  %3971 = lshr i32 %3958, 31
  %3972 = lshr i32 %3952, 31
  %3973 = add nuw nsw i32 %3971, %3972
  %3974 = icmp eq i32 %3973, 2
  %3975 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3974, i32 noundef %3950, i32 noundef 1, i32 noundef %3952) #3
  %3976 = zext i1 %3975 to i8
  %3977 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3976, ptr %3977, align 1
  store ptr %3951, ptr %MEMORY, align 4
  br label %3652

3978:                                             ; preds = %3652
  %3979 = load i32, ptr %NEXT_PC, align 4
  store i32 %3979, ptr %PC, align 4
  %3980 = add i32 %3979, 6
  store i32 %3980, ptr %NEXT_PC, align 4
  %3981 = load i32, ptr %EDI, align 4
  %3982 = load i32, ptr %DSBASE, align 4
  %3983 = add i32 %3981, 5960
  %3984 = add i32 %3983, %3982
  %3985 = load ptr, ptr %MEMORY, align 4
  %3986 = call noundef i32 @__remill_read_memory_32(ptr noundef %3985, i32 noundef %3984) #3
  store i32 %3986, ptr %EDX, align 4
  store ptr %3985, ptr %MEMORY, align 4
  br label %3987

3987:                                             ; preds = %3978
  %3988 = load i32, ptr %NEXT_PC, align 4
  store i32 %3988, ptr %PC, align 4
  %3989 = add i32 %3988, 2
  store i32 %3989, ptr %NEXT_PC, align 4
  %3990 = load i32, ptr %EAX, align 4
  %3991 = load i32, ptr %EDX, align 4
  %3992 = load ptr, ptr %MEMORY, align 4
  %3993 = sub i32 %3990, %3991
  store i32 %3993, ptr %EAX, align 4
  %3994 = icmp ult i32 %3990, %3991
  %3995 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3994, i32 noundef %3990, i32 noundef %3991, i32 noundef %3993) #3
  %3996 = zext i1 %3995 to i8
  %3997 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3996, ptr %3997, align 1
  %3998 = trunc i32 %3993 to i8
  %3999 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3998)
  %4000 = and i8 %3999, 1
  %4001 = xor i8 %4000, 1
  %4002 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4001, ptr %4002, align 1
  %4003 = xor i32 %3993, %3990
  %4004 = xor i32 %4003, %3991
  %4005 = trunc i32 %4004 to i8
  %4006 = lshr i8 %4005, 4
  %4007 = and i8 %4006, 1
  %4008 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4007, ptr %4008, align 1
  %4009 = icmp eq i32 %3990, %3991
  %4010 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4009, i32 noundef %3990, i32 noundef %3991, i32 noundef %3993) #3
  %4011 = zext i1 %4010 to i8
  %4012 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4011, ptr %4012, align 1
  %4013 = icmp slt i32 %3993, 0
  %4014 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4013, i32 noundef %3990, i32 noundef %3991, i32 noundef %3993) #3
  %4015 = zext i1 %4014 to i8
  %4016 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4015, ptr %4016, align 1
  %4017 = xor i32 %3991, %3990
  %4018 = lshr i32 %4017, 31
  %4019 = lshr i32 %4003, 31
  %4020 = add nuw nsw i32 %4019, %4018
  %4021 = icmp eq i32 %4020, 2
  %4022 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4021, i32 noundef %3990, i32 noundef %3991, i32 noundef %3993) #3
  %4023 = zext i1 %4022 to i8
  %4024 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4023, ptr %4024, align 1
  store ptr %3992, ptr %MEMORY, align 4
  br label %4025

4025:                                             ; preds = %3987
  %4026 = load i32, ptr %NEXT_PC, align 4
  store i32 %4026, ptr %PC, align 4
  %4027 = add i32 %4026, 3
  store i32 %4027, ptr %NEXT_PC, align 4
  %4028 = load i32, ptr %EAX, align 4
  %4029 = load ptr, ptr %MEMORY, align 4
  %4030 = ashr i32 %4028, 1
  %4031 = call zeroext i8 @__remill_undefined_8() #4
  %4032 = icmp ne i8 %4031, 0
  %4033 = zext i1 %4032 to i8
  %4034 = ashr i32 %4030, 1
  store i32 %4034, ptr %EAX, align 4
  %4035 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4036 = trunc i32 %4030 to i8
  %4037 = and i8 %4036, 1
  store i8 %4037, ptr %4035, align 1
  %4038 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %4039 = trunc i32 %4034 to i8
  %4040 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4039)
  %4041 = and i8 %4040, 1
  %4042 = xor i8 %4041, 1
  store i8 %4042, ptr %4038, align 1
  %4043 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %4044 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4044, ptr %4043, align 1
  %4045 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4046 = icmp eq i32 %4034, 0
  %4047 = zext i1 %4046 to i8
  store i8 %4047, ptr %4045, align 1
  %4048 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %4049 = lshr i32 %4034, 31
  %4050 = trunc nuw nsw i32 %4049 to i8
  store i8 %4050, ptr %4048, align 1
  %4051 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4033, ptr %4051, align 1
  store ptr %4029, ptr %MEMORY, align 4
  br label %4052

4052:                                             ; preds = %4025
  %4053 = load i32, ptr %NEXT_PC, align 4
  store i32 %4053, ptr %PC, align 4
  %4054 = add i32 %4053, 2
  store i32 %4054, ptr %NEXT_PC, align 4
  %4055 = load i32, ptr %EBX, align 4
  %4056 = load i32, ptr %EAX, align 4
  %4057 = load ptr, ptr %MEMORY, align 4
  %4058 = sub i32 %4055, %4056
  %4059 = icmp ult i32 %4055, %4056
  %4060 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4059, i32 noundef %4055, i32 noundef %4056, i32 noundef %4058) #3
  %4061 = zext i1 %4060 to i8
  %4062 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4061, ptr %4062, align 1
  %4063 = trunc i32 %4058 to i8
  %4064 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4063)
  %4065 = and i8 %4064, 1
  %4066 = xor i8 %4065, 1
  %4067 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4066, ptr %4067, align 1
  %4068 = xor i32 %4058, %4055
  %4069 = xor i32 %4068, %4056
  %4070 = trunc i32 %4069 to i8
  %4071 = lshr i8 %4070, 4
  %4072 = and i8 %4071, 1
  %4073 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4072, ptr %4073, align 1
  %4074 = icmp eq i32 %4055, %4056
  %4075 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4074, i32 noundef %4055, i32 noundef %4056, i32 noundef %4058) #3
  %4076 = zext i1 %4075 to i8
  %4077 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4076, ptr %4077, align 1
  %4078 = icmp slt i32 %4058, 0
  %4079 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4078, i32 noundef %4055, i32 noundef %4056, i32 noundef %4058) #3
  %4080 = zext i1 %4079 to i8
  %4081 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4080, ptr %4081, align 1
  %4082 = xor i32 %4056, %4055
  %4083 = lshr i32 %4082, 31
  %4084 = lshr i32 %4068, 31
  %4085 = add nuw nsw i32 %4084, %4083
  %4086 = icmp eq i32 %4085, 2
  %4087 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4086, i32 noundef %4055, i32 noundef %4056, i32 noundef %4058) #3
  %4088 = zext i1 %4087 to i8
  %4089 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4088, ptr %4089, align 1
  store ptr %4057, ptr %MEMORY, align 4
  br label %4090

4090:                                             ; preds = %4052
  %4091 = load i32, ptr %NEXT_PC, align 4
  store i32 %4091, ptr %PC, align 4
  %4092 = add i32 %4091, 2
  store i32 %4092, ptr %NEXT_PC, align 4
  %4093 = load i32, ptr %NEXT_PC, align 4
  %4094 = add i32 %4093, 14
  %4095 = load i32, ptr %NEXT_PC, align 4
  %4096 = load ptr, ptr %MEMORY, align 4
  %4097 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4098 = load i8, ptr %4097, align 1
  %4099 = icmp eq i8 %4098, 0
  %4100 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %4099) #4
  %4101 = zext i1 %4100 to i8
  store i8 %4101, ptr %BRANCH_TAKEN, align 1
  %4102 = select i1 %4100, i32 %4094, i32 %4095
  store i32 %4102, ptr %NEXT_PC, align 4
  store ptr %4096, ptr %MEMORY, align 4
  %4103 = load i8, ptr %BRANCH_TAKEN, align 1
  %4104 = icmp eq i8 %4103, 1
  br i1 %4104, label %4105, label %4114

4105:                                             ; preds = %4177, %4090
  %4106 = load i32, ptr %NEXT_PC, align 4
  store i32 %4106, ptr %PC, align 4
  %4107 = add i32 %4106, 6
  store i32 %4107, ptr %NEXT_PC, align 4
  %4108 = load i32, ptr %EDI, align 4
  %4109 = load i32, ptr %DSBASE, align 4
  %4110 = add i32 %4108, 8164
  %4111 = add i32 %4110, %4109
  %4112 = load ptr, ptr %MEMORY, align 4
  %4113 = call noundef i32 @__remill_read_memory_32(ptr noundef %4112, i32 noundef %4111) #3
  store i32 %4113, ptr %EAX, align 4
  store ptr %4112, ptr %MEMORY, align 4
  br label %4185

4114:                                             ; preds = %4090
  %4115 = load i32, ptr %NEXT_PC, align 4
  store i32 %4115, ptr %PC, align 4
  %4116 = add i32 %4115, 4
  store i32 %4116, ptr %NEXT_PC, align 4
  %4117 = load i32, ptr %EDX, align 4
  %4118 = load i32, ptr %EBX, align 4
  %4119 = load i32, ptr %DSBASE, align 4
  %4120 = mul i32 %4118, 4
  %4121 = add i32 %4117, %4120
  %4122 = add i32 %4121, %4119
  %4123 = load ptr, ptr %MEMORY, align 4
  %4124 = call noundef zeroext i16 @__remill_read_memory_16(ptr noundef %4123, i32 noundef %4122) #3
  %4125 = sext i16 %4124 to i32
  store i32 %4125, ptr %EAX, align 4
  store ptr %4123, ptr %MEMORY, align 4
  br label %4126

4126:                                             ; preds = %4114
  %4127 = load i32, ptr %NEXT_PC, align 4
  store i32 %4127, ptr %PC, align 4
  %4128 = add i32 %4127, 5
  store i32 %4128, ptr %NEXT_PC, align 4
  %4129 = load i32, ptr %EDX, align 4
  %4130 = load i32, ptr %EBX, align 4
  %4131 = load i32, ptr %DSBASE, align 4
  %4132 = mul i32 %4130, 4
  %4133 = add i32 %4129, %4132
  %4134 = add i32 %4133, 2
  %4135 = add i32 %4134, %4131
  %4136 = load ptr, ptr %MEMORY, align 4
  %4137 = call noundef zeroext i16 @__remill_read_memory_16(ptr noundef %4136, i32 noundef %4135) #3
  %4138 = sext i16 %4137 to i32
  store i32 %4138, ptr %ECX, align 4
  store ptr %4136, ptr %MEMORY, align 4
  br label %4139

4139:                                             ; preds = %4126
  %4140 = load i32, ptr %NEXT_PC, align 4
  store i32 %4140, ptr %PC, align 4
  %4141 = add i32 %4140, 2
  store i32 %4141, ptr %NEXT_PC, align 4
  %4142 = load i32, ptr %EAX, align 4
  %4143 = load i32, ptr %ESI, align 4
  %4144 = load ptr, ptr %MEMORY, align 4
  %4145 = add i32 %4143, %4142
  store i32 %4145, ptr %EAX, align 4
  %4146 = icmp ult i32 %4145, %4142
  %4147 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4146, i32 noundef %4142, i32 noundef %4143, i32 noundef %4145) #3
  %4148 = zext i1 %4147 to i8
  %4149 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4148, ptr %4149, align 1
  %4150 = trunc i32 %4145 to i8
  %4151 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4150)
  %4152 = and i8 %4151, 1
  %4153 = xor i8 %4152, 1
  %4154 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4153, ptr %4154, align 1
  %4155 = xor i32 %4145, %4142
  %4156 = xor i32 %4155, %4143
  %4157 = trunc i32 %4156 to i8
  %4158 = lshr i8 %4157, 4
  %4159 = and i8 %4158, 1
  %4160 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4159, ptr %4160, align 1
  %4161 = icmp eq i32 %4145, 0
  %4162 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4161, i32 noundef %4142, i32 noundef %4143, i32 noundef %4145) #3
  %4163 = zext i1 %4162 to i8
  %4164 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4163, ptr %4164, align 1
  %4165 = icmp slt i32 %4145, 0
  %4166 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4165, i32 noundef %4142, i32 noundef %4143, i32 noundef %4145) #3
  %4167 = zext i1 %4166 to i8
  %4168 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4167, ptr %4168, align 1
  %4169 = lshr i32 %4155, 31
  %4170 = xor i32 %4145, %4143
  %4171 = lshr i32 %4170, 31
  %4172 = add nuw nsw i32 %4169, %4171
  %4173 = icmp eq i32 %4172, 2
  %4174 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4173, i32 noundef %4142, i32 noundef %4143, i32 noundef %4145) #3
  %4175 = zext i1 %4174 to i8
  %4176 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4175, ptr %4176, align 1
  store ptr %4144, ptr %MEMORY, align 4
  br label %4177

4177:                                             ; preds = %4139
  %4178 = load i32, ptr %NEXT_PC, align 4
  store i32 %4178, ptr %PC, align 4
  %4179 = add i32 %4178, 3
  store i32 %4179, ptr %NEXT_PC, align 4
  %4180 = load i32, ptr %EAX, align 4
  %4181 = load i32, ptr %ECX, align 4
  %4182 = mul i32 %4181, 2
  %4183 = add i32 %4180, %4182
  %4184 = load ptr, ptr %MEMORY, align 4
  store i32 %4183, ptr %ESI, align 4
  store ptr %4184, ptr %MEMORY, align 4
  br label %4105

4185:                                             ; preds = %4105
  %4186 = load i32, ptr %NEXT_PC, align 4
  store i32 %4186, ptr %PC, align 4
  %4187 = add i32 %4186, 6
  store i32 %4187, ptr %NEXT_PC, align 4
  %4188 = load i32, ptr %EDI, align 4
  %4189 = load i32, ptr %DSBASE, align 4
  %4190 = add i32 %4188, 8160
  %4191 = add i32 %4190, %4189
  %4192 = load ptr, ptr %MEMORY, align 4
  %4193 = call noundef i32 @__remill_read_memory_32(ptr noundef %4192, i32 noundef %4191) #3
  store i32 %4193, ptr %ECX, align 4
  store ptr %4192, ptr %MEMORY, align 4
  br label %4194

4194:                                             ; preds = %4185
  %4195 = load i32, ptr %NEXT_PC, align 4
  store i32 %4195, ptr %PC, align 4
  %4196 = add i32 %4195, 2
  store i32 %4196, ptr %NEXT_PC, align 4
  %4197 = load i32, ptr %EAX, align 4
  %4198 = load i32, ptr %ECX, align 4
  %4199 = load ptr, ptr %MEMORY, align 4
  %4200 = sub i32 %4197, %4198
  store i32 %4200, ptr %EAX, align 4
  %4201 = icmp ult i32 %4197, %4198
  %4202 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4201, i32 noundef %4197, i32 noundef %4198, i32 noundef %4200) #3
  %4203 = zext i1 %4202 to i8
  %4204 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4203, ptr %4204, align 1
  %4205 = trunc i32 %4200 to i8
  %4206 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4205)
  %4207 = and i8 %4206, 1
  %4208 = xor i8 %4207, 1
  %4209 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4208, ptr %4209, align 1
  %4210 = xor i32 %4200, %4197
  %4211 = xor i32 %4210, %4198
  %4212 = trunc i32 %4211 to i8
  %4213 = lshr i8 %4212, 4
  %4214 = and i8 %4213, 1
  %4215 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4214, ptr %4215, align 1
  %4216 = icmp eq i32 %4197, %4198
  %4217 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4216, i32 noundef %4197, i32 noundef %4198, i32 noundef %4200) #3
  %4218 = zext i1 %4217 to i8
  %4219 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4218, ptr %4219, align 1
  %4220 = icmp slt i32 %4200, 0
  %4221 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4220, i32 noundef %4197, i32 noundef %4198, i32 noundef %4200) #3
  %4222 = zext i1 %4221 to i8
  %4223 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4222, ptr %4223, align 1
  %4224 = xor i32 %4198, %4197
  %4225 = lshr i32 %4224, 31
  %4226 = lshr i32 %4210, 31
  %4227 = add nuw nsw i32 %4226, %4225
  %4228 = icmp eq i32 %4227, 2
  %4229 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4228, i32 noundef %4197, i32 noundef %4198, i32 noundef %4200) #3
  %4230 = zext i1 %4229 to i8
  %4231 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4230, ptr %4231, align 1
  store ptr %4199, ptr %MEMORY, align 4
  br label %4232

4232:                                             ; preds = %4194
  %4233 = load i32, ptr %NEXT_PC, align 4
  store i32 %4233, ptr %PC, align 4
  %4234 = add i32 %4233, 2
  store i32 %4234, ptr %NEXT_PC, align 4
  %4235 = load i32, ptr %EBX, align 4
  %4236 = load i32, ptr %EAX, align 4
  %4237 = load ptr, ptr %MEMORY, align 4
  %4238 = sub i32 %4235, %4236
  %4239 = icmp ult i32 %4235, %4236
  %4240 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4239, i32 noundef %4235, i32 noundef %4236, i32 noundef %4238) #3
  %4241 = zext i1 %4240 to i8
  %4242 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4241, ptr %4242, align 1
  %4243 = trunc i32 %4238 to i8
  %4244 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4243)
  %4245 = and i8 %4244, 1
  %4246 = xor i8 %4245, 1
  %4247 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4246, ptr %4247, align 1
  %4248 = xor i32 %4238, %4235
  %4249 = xor i32 %4248, %4236
  %4250 = trunc i32 %4249 to i8
  %4251 = lshr i8 %4250, 4
  %4252 = and i8 %4251, 1
  %4253 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4252, ptr %4253, align 1
  %4254 = icmp eq i32 %4235, %4236
  %4255 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4254, i32 noundef %4235, i32 noundef %4236, i32 noundef %4238) #3
  %4256 = zext i1 %4255 to i8
  %4257 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4256, ptr %4257, align 1
  %4258 = icmp slt i32 %4238, 0
  %4259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4258, i32 noundef %4235, i32 noundef %4236, i32 noundef %4238) #3
  %4260 = zext i1 %4259 to i8
  %4261 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4260, ptr %4261, align 1
  %4262 = xor i32 %4236, %4235
  %4263 = lshr i32 %4262, 31
  %4264 = lshr i32 %4248, 31
  %4265 = add nuw nsw i32 %4264, %4263
  %4266 = icmp eq i32 %4265, 2
  %4267 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4266, i32 noundef %4235, i32 noundef %4236, i32 noundef %4238) #3
  %4268 = zext i1 %4267 to i8
  %4269 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4268, ptr %4269, align 1
  store ptr %4237, ptr %MEMORY, align 4
  br label %4270

4270:                                             ; preds = %4232
  %4271 = load i32, ptr %NEXT_PC, align 4
  store i32 %4271, ptr %PC, align 4
  %4272 = add i32 %4271, 2
  store i32 %4272, ptr %NEXT_PC, align 4
  %4273 = load i32, ptr %NEXT_PC, align 4
  %4274 = add i32 %4273, 6
  %4275 = load i32, ptr %NEXT_PC, align 4
  %4276 = load ptr, ptr %MEMORY, align 4
  %4277 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %4278 = load i8, ptr %4277, align 1
  %4279 = icmp ne i8 %4278, 0
  %4280 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %4281 = load i8, ptr %4280, align 1
  %4282 = icmp eq i8 %4281, 0
  %4283 = xor i1 %4279, %4282
  %4284 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %4283) #4
  %4285 = zext i1 %4284 to i8
  store i8 %4285, ptr %BRANCH_TAKEN, align 1
  %4286 = select i1 %4284, i32 %4274, i32 %4275
  store i32 %4286, ptr %NEXT_PC, align 4
  store ptr %4276, ptr %MEMORY, align 4
  %4287 = load i8, ptr %BRANCH_TAKEN, align 1
  %4288 = icmp eq i8 %4287, 1
  br i1 %4288, label %4289, label %4313

4289:                                             ; preds = %4270
  %4290 = load i32, ptr %NEXT_PC, align 4
  store i32 %4290, ptr %PC, align 4
  %4291 = add i32 %4290, 2
  store i32 %4291, ptr %NEXT_PC, align 4
  %4292 = load i32, ptr %EAX, align 4
  %4293 = load i32, ptr %EAX, align 4
  %4294 = load ptr, ptr %MEMORY, align 4
  %4295 = xor i32 %4293, %4292
  store i32 %4295, ptr %EAX, align 4
  %4296 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4296, align 1
  %4297 = trunc i32 %4295 to i8
  %4298 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4297)
  %4299 = and i8 %4298, 1
  %4300 = xor i8 %4299, 1
  %4301 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4300, ptr %4301, align 1
  %4302 = icmp eq i32 %4292, %4293
  %4303 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4302, i32 noundef %4292, i32 noundef %4293, i32 noundef %4295) #3
  %4304 = zext i1 %4303 to i8
  %4305 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4304, ptr %4305, align 1
  %4306 = icmp slt i32 %4295, 0
  %4307 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4306, i32 noundef %4292, i32 noundef %4293, i32 noundef %4295) #3
  %4308 = zext i1 %4307 to i8
  %4309 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4308, ptr %4309, align 1
  %4310 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4310, align 1
  %4311 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4311, align 1
  %4312 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4312, ptr %4311, align 1
  store ptr %4294, ptr %MEMORY, align 4
  br label %4332

4313:                                             ; preds = %4270
  %4314 = load i32, ptr %NEXT_PC, align 4
  store i32 %4314, ptr %PC, align 4
  %4315 = add i32 %4314, 4
  store i32 %4315, ptr %NEXT_PC, align 4
  %4316 = load i32, ptr %ECX, align 4
  %4317 = load i32, ptr %EBX, align 4
  %4318 = load i32, ptr %DSBASE, align 4
  %4319 = mul i32 %4317, 1
  %4320 = add i32 %4316, %4319
  %4321 = add i32 %4320, %4318
  %4322 = load ptr, ptr %MEMORY, align 4
  %4323 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %4322, i32 noundef %4321) #3
  %4324 = zext i8 %4323 to i32
  store i32 %4324, ptr %EAX, align 4
  store ptr %4322, ptr %MEMORY, align 4
  br label %4325

4325:                                             ; preds = %4313
  %4326 = load i32, ptr %NEXT_PC, align 4
  store i32 %4326, ptr %PC, align 4
  %4327 = add i32 %4326, 2
  store i32 %4327, ptr %NEXT_PC, align 4
  %4328 = load i32, ptr %NEXT_PC, align 4
  %4329 = add i32 %4328, 2
  %4330 = load ptr, ptr %MEMORY, align 4
  %4331 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %4329, ptr %4331, align 8
  store i32 %4329, ptr %NEXT_PC, align 4
  store ptr %4330, ptr %MEMORY, align 4
  br label %4332

4332:                                             ; preds = %4325, %4289
  %4333 = load i32, ptr %NEXT_PC, align 4
  store i32 %4333, ptr %PC, align 4
  %4334 = add i32 %4333, 6
  store i32 %4334, ptr %NEXT_PC, align 4
  %4335 = load i32, ptr %EDI, align 4
  %4336 = load i32, ptr %DSBASE, align 4
  %4337 = add i32 %4335, 12068
  %4338 = add i32 %4337, %4336
  %4339 = load ptr, ptr %MEMORY, align 4
  %4340 = call noundef i32 @__remill_read_memory_32(ptr noundef %4339, i32 noundef %4338) #3
  store i32 %4340, ptr %EDX, align 4
  store ptr %4339, ptr %MEMORY, align 4
  br label %4341

4341:                                             ; preds = %4332
  %4342 = load i32, ptr %NEXT_PC, align 4
  store i32 %4342, ptr %PC, align 4
  %4343 = add i32 %4342, 3
  store i32 %4343, ptr %NEXT_PC, align 4
  %4344 = load i32, ptr %ESI, align 4
  %4345 = add i32 %4344, 1
  %4346 = load ptr, ptr %MEMORY, align 4
  store i32 %4345, ptr %ECX, align 4
  store ptr %4346, ptr %MEMORY, align 4
  br label %4347

4347:                                             ; preds = %4341
  %4348 = load i32, ptr %NEXT_PC, align 4
  store i32 %4348, ptr %PC, align 4
  %4349 = add i32 %4348, 2
  store i32 %4349, ptr %NEXT_PC, align 4
  %4350 = load i32, ptr %EAX, align 4
  %4351 = load i32, ptr %EAX, align 4
  %4352 = load ptr, ptr %MEMORY, align 4
  %4353 = and i32 %4351, %4350
  %4354 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4354, align 1
  %4355 = trunc i32 %4353 to i8
  %4356 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4355)
  %4357 = and i8 %4356, 1
  %4358 = xor i8 %4357, 1
  %4359 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4358, ptr %4359, align 1
  %4360 = icmp eq i32 %4353, 0
  %4361 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4360, i32 noundef %4350, i32 noundef %4351, i32 noundef %4353) #3
  %4362 = zext i1 %4361 to i8
  %4363 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4362, ptr %4363, align 1
  %4364 = icmp slt i32 %4353, 0
  %4365 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4364, i32 noundef %4350, i32 noundef %4351, i32 noundef %4353) #3
  %4366 = zext i1 %4365 to i8
  %4367 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4366, ptr %4367, align 1
  %4368 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4368, align 1
  %4369 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4369, align 1
  %4370 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4370, ptr %4369, align 1
  store ptr %4352, ptr %MEMORY, align 4
  br label %4371

4371:                                             ; preds = %4347
  %4372 = load i32, ptr %NEXT_PC, align 4
  store i32 %4372, ptr %PC, align 4
  %4373 = add i32 %4372, 3
  store i32 %4373, ptr %NEXT_PC, align 4
  %4374 = load i32, ptr %ESI, align 4
  %4375 = load ptr, ptr %MEMORY, align 4
  %4376 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4377 = load i8, ptr %4376, align 1
  %4378 = icmp ne i8 %4377, 0
  %4379 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %4378) #4
  %4380 = load i32, ptr %ECX, align 4
  %4381 = select i1 %4379, i32 %4374, i32 %4380
  store i32 %4381, ptr %ECX, align 4
  store ptr %4375, ptr %MEMORY, align 4
  br label %4382

4382:                                             ; preds = %4371
  %4383 = load i32, ptr %NEXT_PC, align 4
  store i32 %4383, ptr %PC, align 4
  %4384 = add i32 %4383, 2
  store i32 %4384, ptr %NEXT_PC, align 4
  %4385 = load i32, ptr %ECX, align 4
  %4386 = load ptr, ptr %MEMORY, align 4
  store i32 %4385, ptr %ESI, align 4
  store ptr %4386, ptr %MEMORY, align 4
  br label %4387

4387:                                             ; preds = %4382
  %4388 = load i32, ptr %NEXT_PC, align 4
  store i32 %4388, ptr %PC, align 4
  %4389 = add i32 %4388, 2
  store i32 %4389, ptr %NEXT_PC, align 4
  %4390 = load i32, ptr %EDX, align 4
  %4391 = load i32, ptr %EDX, align 4
  %4392 = load ptr, ptr %MEMORY, align 4
  %4393 = and i32 %4391, %4390
  %4394 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4394, align 1
  %4395 = trunc i32 %4393 to i8
  %4396 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4395)
  %4397 = and i8 %4396, 1
  %4398 = xor i8 %4397, 1
  %4399 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4398, ptr %4399, align 1
  %4400 = icmp eq i32 %4393, 0
  %4401 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4400, i32 noundef %4390, i32 noundef %4391, i32 noundef %4393) #3
  %4402 = zext i1 %4401 to i8
  %4403 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4402, ptr %4403, align 1
  %4404 = icmp slt i32 %4393, 0
  %4405 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4404, i32 noundef %4390, i32 noundef %4391, i32 noundef %4393) #3
  %4406 = zext i1 %4405 to i8
  %4407 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4406, ptr %4407, align 1
  %4408 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4408, align 1
  %4409 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4409, align 1
  %4410 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4410, ptr %4409, align 1
  store ptr %4392, ptr %MEMORY, align 4
  br label %4411

4411:                                             ; preds = %4387
  %4412 = load i32, ptr %NEXT_PC, align 4
  store i32 %4412, ptr %PC, align 4
  %4413 = add i32 %4412, 2
  store i32 %4413, ptr %NEXT_PC, align 4
  %4414 = load i32, ptr %NEXT_PC, align 4
  %4415 = add i32 %4414, 67
  %4416 = load i32, ptr %NEXT_PC, align 4
  %4417 = load ptr, ptr %MEMORY, align 4
  %4418 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4419 = load i8, ptr %4418, align 1
  %4420 = icmp ne i8 %4419, 0
  %4421 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %4420) #4
  %4422 = zext i1 %4421 to i8
  store i8 %4422, ptr %BRANCH_TAKEN, align 1
  %4423 = select i1 %4421, i32 %4415, i32 %4416
  store i32 %4423, ptr %NEXT_PC, align 4
  store ptr %4417, ptr %MEMORY, align 4
  %4424 = load i8, ptr %BRANCH_TAKEN, align 1
  %4425 = icmp eq i8 %4424, 1
  br i1 %4425, label %4426, label %4450

4426:                                             ; preds = %4954, %4885, %4790, %4514, %4411
  %4427 = load i32, ptr %NEXT_PC, align 4
  store i32 %4427, ptr %PC, align 4
  %4428 = add i32 %4427, 2
  store i32 %4428, ptr %NEXT_PC, align 4
  %4429 = load i32, ptr %ESI, align 4
  %4430 = load i32, ptr %ESI, align 4
  %4431 = load ptr, ptr %MEMORY, align 4
  %4432 = and i32 %4430, %4429
  %4433 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4433, align 1
  %4434 = trunc i32 %4432 to i8
  %4435 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4434)
  %4436 = and i8 %4435, 1
  %4437 = xor i8 %4436, 1
  %4438 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4437, ptr %4438, align 1
  %4439 = icmp eq i32 %4432, 0
  %4440 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4439, i32 noundef %4429, i32 noundef %4430, i32 noundef %4432) #3
  %4441 = zext i1 %4440 to i8
  %4442 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4441, ptr %4442, align 1
  %4443 = icmp slt i32 %4432, 0
  %4444 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4443, i32 noundef %4429, i32 noundef %4430, i32 noundef %4432) #3
  %4445 = zext i1 %4444 to i8
  %4446 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4445, ptr %4446, align 1
  %4447 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4447, align 1
  %4448 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4448, align 1
  %4449 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4449, ptr %4448, align 1
  store ptr %4431, ptr %MEMORY, align 4
  br label %4973

4450:                                             ; preds = %4411
  %4451 = load i32, ptr %NEXT_PC, align 4
  store i32 %4451, ptr %PC, align 4
  %4452 = add i32 %4451, 2
  store i32 %4452, ptr %NEXT_PC, align 4
  %4453 = load i32, ptr %EDX, align 4
  %4454 = load ptr, ptr %MEMORY, align 4
  store i32 %4453, ptr %EAX, align 4
  store ptr %4454, ptr %MEMORY, align 4
  br label %4455

4455:                                             ; preds = %4450
  %4456 = load i32, ptr %NEXT_PC, align 4
  store i32 %4456, ptr %PC, align 4
  %4457 = add i32 %4456, 5
  store i32 %4457, ptr %NEXT_PC, align 4
  %4458 = load i32, ptr %EAX, align 4
  %4459 = load ptr, ptr %MEMORY, align 4
  %4460 = and i32 32767, %4458
  store i32 %4460, ptr %EAX, align 4
  %4461 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4461, align 1
  %4462 = trunc i32 %4460 to i8
  %4463 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4462)
  %4464 = and i8 %4463, 1
  %4465 = xor i8 %4464, 1
  %4466 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4465, ptr %4466, align 1
  %4467 = icmp eq i32 %4460, 0
  %4468 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4467, i32 noundef %4458, i32 noundef 32767, i32 noundef %4460) #3
  %4469 = zext i1 %4468 to i8
  %4470 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4469, ptr %4470, align 1
  %4471 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %4458, i32 noundef 32767, i32 noundef %4460) #3
  %4472 = zext i1 %4471 to i8
  %4473 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4472, ptr %4473, align 1
  %4474 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4474, align 1
  %4475 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4475, align 1
  store ptr %4459, ptr %MEMORY, align 4
  br label %4476

4476:                                             ; preds = %4455
  %4477 = load i32, ptr %NEXT_PC, align 4
  store i32 %4477, ptr %PC, align 4
  %4478 = add i32 %4477, 2
  store i32 %4478, ptr %NEXT_PC, align 4
  %4479 = load i32, ptr %EAX, align 4
  %4480 = load i32, ptr %EBX, align 4
  %4481 = load ptr, ptr %MEMORY, align 4
  %4482 = sub i32 %4479, %4480
  %4483 = icmp ult i32 %4479, %4480
  %4484 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4483, i32 noundef %4479, i32 noundef %4480, i32 noundef %4482) #3
  %4485 = zext i1 %4484 to i8
  %4486 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4485, ptr %4486, align 1
  %4487 = trunc i32 %4482 to i8
  %4488 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4487)
  %4489 = and i8 %4488, 1
  %4490 = xor i8 %4489, 1
  %4491 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4490, ptr %4491, align 1
  %4492 = xor i32 %4482, %4479
  %4493 = xor i32 %4492, %4480
  %4494 = trunc i32 %4493 to i8
  %4495 = lshr i8 %4494, 4
  %4496 = and i8 %4495, 1
  %4497 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4496, ptr %4497, align 1
  %4498 = icmp eq i32 %4479, %4480
  %4499 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4498, i32 noundef %4479, i32 noundef %4480, i32 noundef %4482) #3
  %4500 = zext i1 %4499 to i8
  %4501 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4500, ptr %4501, align 1
  %4502 = icmp slt i32 %4482, 0
  %4503 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4502, i32 noundef %4479, i32 noundef %4480, i32 noundef %4482) #3
  %4504 = zext i1 %4503 to i8
  %4505 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4504, ptr %4505, align 1
  %4506 = xor i32 %4480, %4479
  %4507 = lshr i32 %4506, 31
  %4508 = lshr i32 %4492, 31
  %4509 = add nuw nsw i32 %4508, %4507
  %4510 = icmp eq i32 %4509, 2
  %4511 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4510, i32 noundef %4479, i32 noundef %4480, i32 noundef %4482) #3
  %4512 = zext i1 %4511 to i8
  %4513 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4512, ptr %4513, align 1
  store ptr %4481, ptr %MEMORY, align 4
  br label %4514

4514:                                             ; preds = %4476
  %4515 = load i32, ptr %NEXT_PC, align 4
  store i32 %4515, ptr %PC, align 4
  %4516 = add i32 %4515, 2
  store i32 %4516, ptr %NEXT_PC, align 4
  %4517 = load i32, ptr %NEXT_PC, align 4
  %4518 = add i32 %4517, 56
  %4519 = load i32, ptr %NEXT_PC, align 4
  %4520 = load ptr, ptr %MEMORY, align 4
  %4521 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4522 = load i8, ptr %4521, align 1
  %4523 = icmp eq i8 %4522, 0
  %4524 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %4523) #4
  %4525 = zext i1 %4524 to i8
  store i8 %4525, ptr %BRANCH_TAKEN, align 1
  %4526 = select i1 %4524, i32 %4518, i32 %4519
  store i32 %4526, ptr %NEXT_PC, align 4
  store ptr %4520, ptr %MEMORY, align 4
  %4527 = load i8, ptr %BRANCH_TAKEN, align 1
  %4528 = icmp eq i8 %4527, 1
  br i1 %4528, label %4426, label %4529

4529:                                             ; preds = %4514
  %4530 = load i32, ptr %NEXT_PC, align 4
  store i32 %4530, ptr %PC, align 4
  %4531 = add i32 %4530, 7
  store i32 %4531, ptr %NEXT_PC, align 4
  %4532 = load i32, ptr %EDI, align 4
  %4533 = load i32, ptr %DSBASE, align 4
  %4534 = add i32 %4532, 12060
  %4535 = add i32 %4534, %4533
  %4536 = load ptr, ptr %MEMORY, align 4
  %4537 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %4536, i32 noundef %4535) #3
  %4538 = zext i8 %4537 to i32
  %4539 = zext i8 %4537 to i32
  %4540 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %4538, i32 noundef 0, i32 noundef %4539) #3
  %4541 = zext i1 %4540 to i8
  %4542 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4541, ptr %4542, align 1
  %4543 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4537)
  %4544 = and i8 %4543, 1
  %4545 = xor i8 %4544, 1
  %4546 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4545, ptr %4546, align 1
  %4547 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4547, align 1
  %4548 = icmp eq i8 %4537, 0
  %4549 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4548, i32 noundef %4538, i32 noundef 0, i32 noundef %4539) #3
  %4550 = zext i1 %4549 to i8
  %4551 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4550, ptr %4551, align 1
  %4552 = icmp slt i8 %4537, 0
  %4553 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4552, i32 noundef %4538, i32 noundef 0, i32 noundef %4539) #3
  %4554 = zext i1 %4553 to i8
  %4555 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4554, ptr %4555, align 1
  %4556 = lshr i8 %4537, 7
  %4557 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %4538, i32 noundef 0, i32 noundef %4539) #3
  %4558 = zext i1 %4557 to i8
  %4559 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4558, ptr %4559, align 1
  store ptr %4536, ptr %MEMORY, align 4
  br label %4560

4560:                                             ; preds = %4529
  %4561 = load i32, ptr %NEXT_PC, align 4
  store i32 %4561, ptr %PC, align 4
  %4562 = add i32 %4561, 2
  store i32 %4562, ptr %NEXT_PC, align 4
  %4563 = load i32, ptr %NEXT_PC, align 4
  %4564 = add i32 %4563, 19
  %4565 = load i32, ptr %NEXT_PC, align 4
  %4566 = load ptr, ptr %MEMORY, align 4
  %4567 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4568 = load i8, ptr %4567, align 1
  %4569 = icmp ne i8 %4568, 0
  %4570 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %4569) #4
  %4571 = zext i1 %4570 to i8
  store i8 %4571, ptr %BRANCH_TAKEN, align 1
  %4572 = select i1 %4570, i32 %4564, i32 %4565
  store i32 %4572, ptr %NEXT_PC, align 4
  store ptr %4566, ptr %MEMORY, align 4
  %4573 = load i8, ptr %BRANCH_TAKEN, align 1
  %4574 = icmp eq i8 %4573, 1
  br i1 %4574, label %4575, label %4581

4575:                                             ; preds = %4560
  %4576 = load i32, ptr %NEXT_PC, align 4
  store i32 %4576, ptr %PC, align 4
  %4577 = add i32 %4576, 3
  store i32 %4577, ptr %NEXT_PC, align 4
  %4578 = load i32, ptr %ECX, align 4
  %4579 = sub i32 %4578, 1
  %4580 = load ptr, ptr %MEMORY, align 4
  store i32 %4579, ptr %EAX, align 4
  store ptr %4580, ptr %MEMORY, align 4
  br label %4797

4581:                                             ; preds = %4560
  %4582 = load i32, ptr %NEXT_PC, align 4
  store i32 %4582, ptr %PC, align 4
  %4583 = add i32 %4582, 2
  store i32 %4583, ptr %NEXT_PC, align 4
  %4584 = load i32, ptr %EDX, align 4
  %4585 = load ptr, ptr %MEMORY, align 4
  store i32 %4584, ptr %ESI, align 4
  store ptr %4585, ptr %MEMORY, align 4
  br label %4586

4586:                                             ; preds = %4581
  %4587 = load i32, ptr %NEXT_PC, align 4
  store i32 %4587, ptr %PC, align 4
  %4588 = add i32 %4587, 6
  store i32 %4588, ptr %NEXT_PC, align 4
  %4589 = load i32, ptr %ESI, align 4
  %4590 = load ptr, ptr %MEMORY, align 4
  %4591 = and i32 32768, %4589
  store i32 %4591, ptr %ESI, align 4
  %4592 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4592, align 1
  %4593 = trunc i32 %4591 to i8
  %4594 = and i8 %4593, 1
  %4595 = xor i8 %4594, 1
  %4596 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4595, ptr %4596, align 1
  %4597 = icmp eq i32 %4591, 0
  %4598 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4597, i32 noundef %4589, i32 noundef 32768, i32 noundef %4591) #3
  %4599 = zext i1 %4598 to i8
  %4600 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4599, ptr %4600, align 1
  %4601 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %4589, i32 noundef 32768, i32 noundef %4591) #3
  %4602 = zext i1 %4601 to i8
  %4603 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4602, ptr %4603, align 1
  %4604 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4604, align 1
  %4605 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4605, align 1
  store ptr %4590, ptr %MEMORY, align 4
  br label %4606

4606:                                             ; preds = %4586
  %4607 = load i32, ptr %NEXT_PC, align 4
  store i32 %4607, ptr %PC, align 4
  %4608 = add i32 %4607, 2
  store i32 %4608, ptr %NEXT_PC, align 4
  %4609 = load i32, ptr %ESI, align 4
  %4610 = load ptr, ptr %MEMORY, align 4
  %4611 = sub i32 0, %4609
  store i32 %4611, ptr %ESI, align 4
  %4612 = icmp ne i32 %4609, 0
  %4613 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4612, i32 noundef 0, i32 noundef %4609, i32 noundef %4611) #3
  %4614 = zext i1 %4613 to i8
  %4615 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4614, ptr %4615, align 1
  %4616 = trunc i32 %4611 to i8
  %4617 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4616)
  %4618 = and i8 %4617, 1
  %4619 = xor i8 %4618, 1
  %4620 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4619, ptr %4620, align 1
  %4621 = xor i32 %4609, %4611
  %4622 = trunc i32 %4621 to i8
  %4623 = lshr i8 %4622, 4
  %4624 = and i8 %4623, 1
  %4625 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4624, ptr %4625, align 1
  %4626 = icmp eq i32 %4609, 0
  %4627 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4626, i32 noundef 0, i32 noundef %4609, i32 noundef %4611) #3
  %4628 = zext i1 %4627 to i8
  %4629 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4628, ptr %4629, align 1
  %4630 = icmp slt i32 %4611, 0
  %4631 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4630, i32 noundef 0, i32 noundef %4609, i32 noundef %4611) #3
  %4632 = zext i1 %4631 to i8
  %4633 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4632, ptr %4633, align 1
  %4634 = lshr i32 %4609, 31
  %4635 = lshr i32 %4611, 31
  %4636 = add nuw nsw i32 %4634, %4635
  %4637 = icmp eq i32 %4636, 2
  %4638 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4637, i32 noundef 0, i32 noundef %4609, i32 noundef %4611) #3
  %4639 = zext i1 %4638 to i8
  %4640 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4639, ptr %4640, align 1
  store ptr %4610, ptr %MEMORY, align 4
  br label %4641

4641:                                             ; preds = %4606
  %4642 = load i32, ptr %NEXT_PC, align 4
  store i32 %4642, ptr %PC, align 4
  %4643 = add i32 %4642, 2
  store i32 %4643, ptr %NEXT_PC, align 4
  %4644 = load i32, ptr %ESI, align 4
  %4645 = load i32, ptr %ESI, align 4
  %4646 = load ptr, ptr %MEMORY, align 4
  %4647 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4648 = load i8, ptr %4647, align 1
  %4649 = zext i8 %4648 to i32
  %4650 = sub i32 %4644, %4645
  %4651 = sub i32 %4650, %4649
  store i32 %4651, ptr %ESI, align 4
  %4652 = icmp ult i32 %4644, %4645
  %4653 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4652, i32 noundef %4644, i32 noundef %4645, i32 noundef %4650) #3
  br i1 %4653, label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit, label %4654

4654:                                             ; preds = %4641
  %4655 = icmp ult i32 %4650, %4649
  %4656 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4655, i32 noundef %4650, i32 noundef range(i32 0, 256) %4649, i32 noundef %4651) #3
  %4657 = zext i1 %4656 to i8
  br label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %4654, %4641
  %4658 = phi i8 [ 1, %4641 ], [ %4657, %4654 ]
  store i8 %4658, ptr %4647, align 1
  %4659 = trunc i32 %4651 to i8
  %4660 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4659)
  %4661 = and i8 %4660, 1
  %4662 = xor i8 %4661, 1
  %4663 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4662, ptr %4663, align 1
  %4664 = xor i32 %4651, %4644
  %4665 = xor i32 %4664, %4645
  %4666 = trunc i32 %4665 to i8
  %4667 = lshr i8 %4666, 4
  %4668 = and i8 %4667, 1
  %4669 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4668, ptr %4669, align 1
  %4670 = icmp eq i32 %4650, %4649
  %4671 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4670, i32 noundef %4644, i32 noundef %4645, i32 noundef %4651) #3
  %4672 = zext i1 %4671 to i8
  %4673 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4672, ptr %4673, align 1
  %4674 = icmp slt i32 %4651, 0
  %4675 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4674, i32 noundef %4644, i32 noundef %4645, i32 noundef %4651) #3
  %4676 = zext i1 %4675 to i8
  %4677 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4676, ptr %4677, align 1
  %4678 = xor i32 %4645, %4644
  %4679 = lshr i32 %4678, 31
  %4680 = lshr i32 %4664, 31
  %4681 = add nuw nsw i32 %4680, %4679
  %4682 = icmp eq i32 %4681, 2
  %4683 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4682, i32 noundef %4644, i32 noundef %4645, i32 noundef %4651) #3
  %4684 = zext i1 %4683 to i8
  %4685 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4684, ptr %4685, align 1
  store ptr %4646, ptr %MEMORY, align 4
  br label %4686

4686:                                             ; preds = %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %4687 = load i32, ptr %NEXT_PC, align 4
  store i32 %4687, ptr %PC, align 4
  %4688 = add i32 %4687, 2
  store i32 %4688, ptr %NEXT_PC, align 4
  %4689 = load i32, ptr %ESI, align 4
  %4690 = load ptr, ptr %MEMORY, align 4
  %4691 = sub i32 0, %4689
  store i32 %4691, ptr %ESI, align 4
  %4692 = icmp ne i32 %4689, 0
  %4693 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4692, i32 noundef 0, i32 noundef %4689, i32 noundef %4691) #3
  %4694 = zext i1 %4693 to i8
  %4695 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4694, ptr %4695, align 1
  %4696 = trunc i32 %4691 to i8
  %4697 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4696)
  %4698 = and i8 %4697, 1
  %4699 = xor i8 %4698, 1
  %4700 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4699, ptr %4700, align 1
  %4701 = xor i32 %4689, %4691
  %4702 = trunc i32 %4701 to i8
  %4703 = lshr i8 %4702, 4
  %4704 = and i8 %4703, 1
  %4705 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4704, ptr %4705, align 1
  %4706 = icmp eq i32 %4689, 0
  %4707 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4706, i32 noundef 0, i32 noundef %4689, i32 noundef %4691) #3
  %4708 = zext i1 %4707 to i8
  %4709 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4708, ptr %4709, align 1
  %4710 = icmp slt i32 %4691, 0
  %4711 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4710, i32 noundef 0, i32 noundef %4689, i32 noundef %4691) #3
  %4712 = zext i1 %4711 to i8
  %4713 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4712, ptr %4713, align 1
  %4714 = lshr i32 %4689, 31
  %4715 = lshr i32 %4691, 31
  %4716 = add nuw nsw i32 %4714, %4715
  %4717 = icmp eq i32 %4716, 2
  %4718 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4717, i32 noundef 0, i32 noundef %4689, i32 noundef %4691) #3
  %4719 = zext i1 %4718 to i8
  %4720 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4719, ptr %4720, align 1
  store ptr %4690, ptr %MEMORY, align 4
  br label %4721

4721:                                             ; preds = %4686
  %4722 = load i32, ptr %NEXT_PC, align 4
  store i32 %4722, ptr %PC, align 4
  %4723 = add i32 %4722, 1
  store i32 %4723, ptr %NEXT_PC, align 4
  %4724 = load i32, ptr %ESI, align 4
  %4725 = load ptr, ptr %MEMORY, align 4
  %4726 = add i32 %4724, 1
  store i32 %4726, ptr %ESI, align 4
  %4727 = trunc i32 %4726 to i8
  %4728 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4727)
  %4729 = and i8 %4728, 1
  %4730 = xor i8 %4729, 1
  %4731 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4730, ptr %4731, align 1
  %4732 = xor i32 %4726, %4724
  %4733 = trunc i32 %4732 to i8
  %4734 = lshr i8 %4733, 4
  %4735 = and i8 %4734, 1
  %4736 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4735, ptr %4736, align 1
  %4737 = icmp eq i32 %4726, 0
  %4738 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4737, i32 noundef %4724, i32 noundef 1, i32 noundef %4726) #3
  %4739 = zext i1 %4738 to i8
  %4740 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4739, ptr %4740, align 1
  %4741 = icmp slt i32 %4726, 0
  %4742 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4741, i32 noundef %4724, i32 noundef 1, i32 noundef %4726) #3
  %4743 = zext i1 %4742 to i8
  %4744 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4743, ptr %4744, align 1
  %4745 = lshr i32 %4732, 31
  %4746 = lshr i32 %4726, 31
  %4747 = add nuw nsw i32 %4745, %4746
  %4748 = icmp eq i32 %4747, 2
  %4749 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4748, i32 noundef %4724, i32 noundef 1, i32 noundef %4726) #3
  %4750 = zext i1 %4749 to i8
  %4751 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4750, ptr %4751, align 1
  store ptr %4725, ptr %MEMORY, align 4
  br label %4752

4752:                                             ; preds = %4721
  %4753 = load i32, ptr %NEXT_PC, align 4
  store i32 %4753, ptr %PC, align 4
  %4754 = add i32 %4753, 2
  store i32 %4754, ptr %NEXT_PC, align 4
  %4755 = load i32, ptr %ESI, align 4
  %4756 = load i32, ptr %ECX, align 4
  %4757 = load ptr, ptr %MEMORY, align 4
  %4758 = add i32 %4756, %4755
  store i32 %4758, ptr %ESI, align 4
  %4759 = icmp ult i32 %4758, %4755
  %4760 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4759, i32 noundef %4755, i32 noundef %4756, i32 noundef %4758) #3
  %4761 = zext i1 %4760 to i8
  %4762 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4761, ptr %4762, align 1
  %4763 = trunc i32 %4758 to i8
  %4764 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4763)
  %4765 = and i8 %4764, 1
  %4766 = xor i8 %4765, 1
  %4767 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4766, ptr %4767, align 1
  %4768 = xor i32 %4758, %4755
  %4769 = xor i32 %4768, %4756
  %4770 = trunc i32 %4769 to i8
  %4771 = lshr i8 %4770, 4
  %4772 = and i8 %4771, 1
  %4773 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4772, ptr %4773, align 1
  %4774 = icmp eq i32 %4758, 0
  %4775 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4774, i32 noundef %4755, i32 noundef %4756, i32 noundef %4758) #3
  %4776 = zext i1 %4775 to i8
  %4777 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4776, ptr %4777, align 1
  %4778 = icmp slt i32 %4758, 0
  %4779 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4778, i32 noundef %4755, i32 noundef %4756, i32 noundef %4758) #3
  %4780 = zext i1 %4779 to i8
  %4781 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4780, ptr %4781, align 1
  %4782 = lshr i32 %4768, 31
  %4783 = xor i32 %4758, %4756
  %4784 = lshr i32 %4783, 31
  %4785 = add nuw nsw i32 %4782, %4784
  %4786 = icmp eq i32 %4785, 2
  %4787 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4786, i32 noundef %4755, i32 noundef %4756, i32 noundef %4758) #3
  %4788 = zext i1 %4787 to i8
  %4789 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4788, ptr %4789, align 1
  store ptr %4757, ptr %MEMORY, align 4
  br label %4790

4790:                                             ; preds = %4752
  %4791 = load i32, ptr %NEXT_PC, align 4
  store i32 %4791, ptr %PC, align 4
  %4792 = add i32 %4791, 2
  store i32 %4792, ptr %NEXT_PC, align 4
  %4793 = load i32, ptr %NEXT_PC, align 4
  %4794 = add i32 %4793, 28
  %4795 = load ptr, ptr %MEMORY, align 4
  %4796 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %4794, ptr %4796, align 8
  store i32 %4794, ptr %NEXT_PC, align 4
  store ptr %4795, ptr %MEMORY, align 4
  br label %4426

4797:                                             ; preds = %4575
  %4798 = load i32, ptr %NEXT_PC, align 4
  store i32 %4798, ptr %PC, align 4
  %4799 = add i32 %4798, 2
  store i32 %4799, ptr %NEXT_PC, align 4
  %4800 = load i32, ptr %ESI, align 4
  %4801 = load i32, ptr %ESI, align 4
  %4802 = load ptr, ptr %MEMORY, align 4
  %4803 = xor i32 %4801, %4800
  store i32 %4803, ptr %ESI, align 4
  %4804 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4804, align 1
  %4805 = trunc i32 %4803 to i8
  %4806 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4805)
  %4807 = and i8 %4806, 1
  %4808 = xor i8 %4807, 1
  %4809 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4808, ptr %4809, align 1
  %4810 = icmp eq i32 %4800, %4801
  %4811 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4810, i32 noundef %4800, i32 noundef %4801, i32 noundef %4803) #3
  %4812 = zext i1 %4811 to i8
  %4813 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4812, ptr %4813, align 1
  %4814 = icmp slt i32 %4803, 0
  %4815 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4814, i32 noundef %4800, i32 noundef %4801, i32 noundef %4803) #3
  %4816 = zext i1 %4815 to i8
  %4817 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4816, ptr %4817, align 1
  %4818 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4818, align 1
  %4819 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4819, align 1
  %4820 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4820, ptr %4819, align 1
  store ptr %4802, ptr %MEMORY, align 4
  br label %4821

4821:                                             ; preds = %4797
  %4822 = load i32, ptr %NEXT_PC, align 4
  store i32 %4822, ptr %PC, align 4
  %4823 = add i32 %4822, 2
  store i32 %4823, ptr %NEXT_PC, align 4
  %4824 = load i32, ptr %EAX, align 4
  %4825 = load i32, ptr %EAX, align 4
  %4826 = load ptr, ptr %MEMORY, align 4
  %4827 = and i32 %4825, %4824
  %4828 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4828, align 1
  %4829 = trunc i32 %4827 to i8
  %4830 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4829)
  %4831 = and i8 %4830, 1
  %4832 = xor i8 %4831, 1
  %4833 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4832, ptr %4833, align 1
  %4834 = icmp eq i32 %4827, 0
  %4835 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4834, i32 noundef %4824, i32 noundef %4825, i32 noundef %4827) #3
  %4836 = zext i1 %4835 to i8
  %4837 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4836, ptr %4837, align 1
  %4838 = icmp slt i32 %4827, 0
  %4839 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4838, i32 noundef %4824, i32 noundef %4825, i32 noundef %4827) #3
  %4840 = zext i1 %4839 to i8
  %4841 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4840, ptr %4841, align 1
  %4842 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4842, align 1
  %4843 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4843, align 1
  %4844 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4844, ptr %4843, align 1
  store ptr %4826, ptr %MEMORY, align 4
  br label %4845

4845:                                             ; preds = %4821
  %4846 = load i32, ptr %NEXT_PC, align 4
  store i32 %4846, ptr %PC, align 4
  %4847 = add i32 %4846, 3
  store i32 %4847, ptr %NEXT_PC, align 4
  %4848 = load i32, ptr %EAX, align 4
  %4849 = load ptr, ptr %MEMORY, align 4
  %4850 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4851 = load i8, ptr %4850, align 1
  %4852 = icmp eq i8 %4851, 0
  %4853 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %4854 = load i8, ptr %4853, align 1
  %4855 = icmp ne i8 %4854, 0
  %4856 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %4857 = load i8, ptr %4856, align 1
  %4858 = icmp eq i8 %4857, 0
  %4859 = xor i1 %4855, %4858
  %4860 = and i1 %4852, %4859
  %4861 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %4860) #4
  %4862 = load i32, ptr %ESI, align 4
  %4863 = select i1 %4861, i32 %4848, i32 %4862
  store i32 %4863, ptr %ESI, align 4
  store ptr %4849, ptr %MEMORY, align 4
  br label %4864

4864:                                             ; preds = %4845
  %4865 = load i32, ptr %NEXT_PC, align 4
  store i32 %4865, ptr %PC, align 4
  %4866 = add i32 %4865, 6
  store i32 %4866, ptr %NEXT_PC, align 4
  %4867 = load i32, ptr %EDX, align 4
  %4868 = load ptr, ptr %MEMORY, align 4
  %4869 = and i32 32768, %4867
  %4870 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4870, align 1
  %4871 = trunc i32 %4869 to i8
  %4872 = and i8 %4871, 1
  %4873 = xor i8 %4872, 1
  %4874 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4873, ptr %4874, align 1
  %4875 = icmp eq i32 %4869, 0
  %4876 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4875, i32 noundef %4867, i32 noundef 32768, i32 noundef %4869) #3
  %4877 = zext i1 %4876 to i8
  %4878 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4877, ptr %4878, align 1
  %4879 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %4867, i32 noundef 32768, i32 noundef %4869) #3
  %4880 = zext i1 %4879 to i8
  %4881 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4880, ptr %4881, align 1
  %4882 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4882, align 1
  %4883 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4883, align 1
  %4884 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4884, ptr %4883, align 1
  store ptr %4868, ptr %MEMORY, align 4
  br label %4885

4885:                                             ; preds = %4864
  %4886 = load i32, ptr %NEXT_PC, align 4
  store i32 %4886, ptr %PC, align 4
  %4887 = add i32 %4886, 2
  store i32 %4887, ptr %NEXT_PC, align 4
  %4888 = load i32, ptr %NEXT_PC, align 4
  %4889 = add i32 %4888, 10
  %4890 = load i32, ptr %NEXT_PC, align 4
  %4891 = load ptr, ptr %MEMORY, align 4
  %4892 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4893 = load i8, ptr %4892, align 1
  %4894 = icmp ne i8 %4893, 0
  %4895 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %4894) #4
  %4896 = zext i1 %4895 to i8
  store i8 %4896, ptr %BRANCH_TAKEN, align 1
  %4897 = select i1 %4895, i32 %4889, i32 %4890
  store i32 %4897, ptr %NEXT_PC, align 4
  store ptr %4891, ptr %MEMORY, align 4
  %4898 = load i8, ptr %BRANCH_TAKEN, align 1
  %4899 = icmp eq i8 %4898, 1
  br i1 %4899, label %4426, label %4900

4900:                                             ; preds = %4885
  %4901 = load i32, ptr %NEXT_PC, align 4
  store i32 %4901, ptr %PC, align 4
  %4902 = add i32 %4901, 3
  store i32 %4902, ptr %NEXT_PC, align 4
  %4903 = load i32, ptr %ESI, align 4
  %4904 = sub i32 %4903, 1
  %4905 = load ptr, ptr %MEMORY, align 4
  store i32 %4904, ptr %EAX, align 4
  store ptr %4905, ptr %MEMORY, align 4
  br label %4906

4906:                                             ; preds = %4900
  %4907 = load i32, ptr %NEXT_PC, align 4
  store i32 %4907, ptr %PC, align 4
  %4908 = add i32 %4907, 2
  store i32 %4908, ptr %NEXT_PC, align 4
  %4909 = load i32, ptr %ESI, align 4
  %4910 = load i32, ptr %ESI, align 4
  %4911 = load ptr, ptr %MEMORY, align 4
  %4912 = xor i32 %4910, %4909
  store i32 %4912, ptr %ESI, align 4
  %4913 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4913, align 1
  %4914 = trunc i32 %4912 to i8
  %4915 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4914)
  %4916 = and i8 %4915, 1
  %4917 = xor i8 %4916, 1
  %4918 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4917, ptr %4918, align 1
  %4919 = icmp eq i32 %4909, %4910
  %4920 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4919, i32 noundef %4909, i32 noundef %4910, i32 noundef %4912) #3
  %4921 = zext i1 %4920 to i8
  %4922 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4921, ptr %4922, align 1
  %4923 = icmp slt i32 %4912, 0
  %4924 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4923, i32 noundef %4909, i32 noundef %4910, i32 noundef %4912) #3
  %4925 = zext i1 %4924 to i8
  %4926 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4925, ptr %4926, align 1
  %4927 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4927, align 1
  %4928 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4928, align 1
  %4929 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4929, ptr %4928, align 1
  store ptr %4911, ptr %MEMORY, align 4
  br label %4930

4930:                                             ; preds = %4906
  %4931 = load i32, ptr %NEXT_PC, align 4
  store i32 %4931, ptr %PC, align 4
  %4932 = add i32 %4931, 2
  store i32 %4932, ptr %NEXT_PC, align 4
  %4933 = load i32, ptr %EAX, align 4
  %4934 = load i32, ptr %EAX, align 4
  %4935 = load ptr, ptr %MEMORY, align 4
  %4936 = and i32 %4934, %4933
  %4937 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4937, align 1
  %4938 = trunc i32 %4936 to i8
  %4939 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4938)
  %4940 = and i8 %4939, 1
  %4941 = xor i8 %4940, 1
  %4942 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4941, ptr %4942, align 1
  %4943 = icmp eq i32 %4936, 0
  %4944 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4943, i32 noundef %4933, i32 noundef %4934, i32 noundef %4936) #3
  %4945 = zext i1 %4944 to i8
  %4946 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4945, ptr %4946, align 1
  %4947 = icmp slt i32 %4936, 0
  %4948 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4947, i32 noundef %4933, i32 noundef %4934, i32 noundef %4936) #3
  %4949 = zext i1 %4948 to i8
  %4950 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4949, ptr %4950, align 1
  %4951 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4951, align 1
  %4952 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4952, align 1
  %4953 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4953, ptr %4952, align 1
  store ptr %4935, ptr %MEMORY, align 4
  br label %4954

4954:                                             ; preds = %4930
  %4955 = load i32, ptr %NEXT_PC, align 4
  store i32 %4955, ptr %PC, align 4
  %4956 = add i32 %4955, 3
  store i32 %4956, ptr %NEXT_PC, align 4
  %4957 = load i32, ptr %EAX, align 4
  %4958 = load ptr, ptr %MEMORY, align 4
  %4959 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4960 = load i8, ptr %4959, align 1
  %4961 = icmp eq i8 %4960, 0
  %4962 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %4963 = load i8, ptr %4962, align 1
  %4964 = icmp ne i8 %4963, 0
  %4965 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %4966 = load i8, ptr %4965, align 1
  %4967 = icmp eq i8 %4966, 0
  %4968 = xor i1 %4964, %4967
  %4969 = and i1 %4961, %4968
  %4970 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %4969) #4
  %4971 = load i32, ptr %ESI, align 4
  %4972 = select i1 %4970, i32 %4957, i32 %4971
  store i32 %4972, ptr %ESI, align 4
  store ptr %4958, ptr %MEMORY, align 4
  br label %4426

4973:                                             ; preds = %4426
  %4974 = load i32, ptr %NEXT_PC, align 4
  store i32 %4974, ptr %PC, align 4
  %4975 = add i32 %4974, 2
  store i32 %4975, ptr %NEXT_PC, align 4
  %4976 = load i32, ptr %NEXT_PC, align 4
  %4977 = add i32 %4976, 19
  %4978 = load i32, ptr %NEXT_PC, align 4
  %4979 = load ptr, ptr %MEMORY, align 4
  %4980 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4981 = load i8, ptr %4980, align 1
  %4982 = icmp ne i8 %4981, 0
  %4983 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %4984 = load i8, ptr %4983, align 1
  %4985 = icmp ne i8 %4984, 0
  %4986 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %4987 = load i8, ptr %4986, align 1
  %4988 = icmp ne i8 %4987, 0
  %4989 = xor i1 %4985, %4988
  %4990 = or i1 %4982, %4989
  %4991 = call zeroext i1 @__remill_compare_sle(i1 noundef zeroext %4990) #4
  %4992 = zext i1 %4991 to i8
  store i8 %4992, ptr %BRANCH_TAKEN, align 1
  %4993 = select i1 %4991, i32 %4977, i32 %4978
  store i32 %4993, ptr %NEXT_PC, align 4
  store ptr %4979, ptr %MEMORY, align 4
  %4994 = load i8, ptr %BRANCH_TAKEN, align 1
  %4995 = icmp eq i8 %4994, 1
  br i1 %4995, label %697, label %4996

4996:                                             ; preds = %4973
  %4997 = load i32, ptr %NEXT_PC, align 4
  store i32 %4997, ptr %PC, align 4
  %4998 = add i32 %4997, 2
  store i32 %4998, ptr %NEXT_PC, align 4
  %4999 = load ptr, ptr %MEMORY, align 4
  %5000 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5001 = load i32, ptr %5000, align 8
  %5002 = add i32 %5001, -4
  %5003 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5004 = load i32, ptr %5003, align 8
  %5005 = add i32 %5002, %5004
  %5006 = call noundef ptr @__remill_write_memory_32(ptr noundef %4999, i32 noundef %5005, i32 noundef 0) #3
  store i32 %5002, ptr %5000, align 8
  store ptr %5006, ptr %MEMORY, align 4
  br label %5007

5007:                                             ; preds = %4996
  %5008 = load i32, ptr %NEXT_PC, align 4
  store i32 %5008, ptr %PC, align 4
  %5009 = add i32 %5008, 5
  store i32 %5009, ptr %NEXT_PC, align 4
  %5010 = load ptr, ptr %MEMORY, align 4
  %5011 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5012 = load i32, ptr %5011, align 8
  %5013 = add i32 %5012, -4
  %5014 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5015 = load i32, ptr %5014, align 8
  %5016 = add i32 %5013, %5015
  %5017 = call noundef ptr @__remill_write_memory_32(ptr noundef %5010, i32 noundef %5016, i32 noundef 439) #3
  store i32 %5013, ptr %5011, align 8
  store ptr %5017, ptr %MEMORY, align 4
  br label %5018

5018:                                             ; preds = %5007
  %5019 = load i32, ptr %NEXT_PC, align 4
  store i32 %5019, ptr %PC, align 4
  %5020 = add i32 %5019, 2
  store i32 %5020, ptr %NEXT_PC, align 4
  %5021 = load i32, ptr %EDI, align 4
  %5022 = load ptr, ptr %MEMORY, align 4
  store i32 %5021, ptr %ECX, align 4
  store ptr %5022, ptr %MEMORY, align 4
  br label %5023

5023:                                             ; preds = %5018
  %5024 = load i32, ptr %NEXT_PC, align 4
  store i32 %5024, ptr %PC, align 4
  %5025 = add i32 %5024, 5
  store i32 %5025, ptr %NEXT_PC, align 4
  %5026 = load i32, ptr %NEXT_PC, align 4
  %5027 = sub i32 %5026, 375576
  %5028 = load i32, ptr %NEXT_PC, align 4
  %5029 = load ptr, ptr %MEMORY, align 4
  %5030 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5031 = load i32, ptr %5030, align 8
  %5032 = add i32 %5031, -4
  %5033 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5034 = load i32, ptr %5033, align 8
  %5035 = add i32 %5032, %5034
  %5036 = call noundef ptr @__remill_write_memory_32(ptr noundef %5029, i32 noundef %5035, i32 noundef %5028) #3
  store i32 %5032, ptr %5030, align 8
  %5037 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %5027, ptr %5037, align 8
  store i32 %5027, ptr %NEXT_PC, align 4
  store i32 %5028, ptr %RETURN_PC, align 4
  store ptr %5036, ptr %MEMORY, align 4
  %5038 = load ptr, ptr %MEMORY, align 4
  %5039 = load i32, ptr %PC, align 4
  %5040 = call ptr @sub_778ad0(ptr %state, i32 %5039, ptr %5038)
  %5041 = load i32, ptr %RETURN_PC, align 4
  store i32 %5041, ptr %NEXT_PC, align 4
  br label %5042

5042:                                             ; preds = %5023
  %5043 = load i32, ptr %NEXT_PC, align 4
  store i32 %5043, ptr %PC, align 4
  %5044 = add i32 %5043, 2
  store i32 %5044, ptr %NEXT_PC, align 4
  %5045 = load i8, ptr %AL, align 1
  %5046 = zext i8 %5045 to i32
  %5047 = load i8, ptr %AL, align 1
  %5048 = zext i8 %5047 to i32
  %5049 = load ptr, ptr %MEMORY, align 4
  %5050 = and i32 %5048, %5046
  %5051 = trunc i32 %5050 to i8
  %5052 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %5052, align 1
  %5053 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5051)
  %5054 = and i8 %5053, 1
  %5055 = xor i8 %5054, 1
  %5056 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %5055, ptr %5056, align 1
  %5057 = and i32 %5050, 255
  %5058 = icmp eq i8 %5051, 0
  %5059 = and i32 %5046, 255
  %5060 = and i32 %5048, 255
  %5061 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %5058, i32 noundef %5059, i32 noundef %5060, i32 noundef %5057) #3
  %5062 = zext i1 %5061 to i8
  %5063 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %5062, ptr %5063, align 1
  %5064 = icmp slt i8 %5051, 0
  %5065 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %5064, i32 noundef %5059, i32 noundef %5060, i32 noundef %5057) #3
  %5066 = zext i1 %5065 to i8
  %5067 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %5066, ptr %5067, align 1
  %5068 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %5068, align 1
  %5069 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %5069, align 1
  %5070 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %5070, ptr %5069, align 1
  store ptr %5049, ptr %MEMORY, align 4
  br label %5071

5071:                                             ; preds = %5042
  %5072 = load i32, ptr %NEXT_PC, align 4
  store i32 %5072, ptr %PC, align 4
  %5073 = add i32 %5072, 2
  store i32 %5073, ptr %NEXT_PC, align 4
  %5074 = load i32, ptr %NEXT_PC, align 4
  %5075 = add i32 %5074, 1
  %5076 = load i32, ptr %NEXT_PC, align 4
  %5077 = load ptr, ptr %MEMORY, align 4
  %5078 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %5079 = load i8, ptr %5078, align 1
  %5080 = icmp ne i8 %5079, 0
  %5081 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %5080) #4
  %5082 = zext i1 %5081 to i8
  store i8 %5082, ptr %BRANCH_TAKEN, align 1
  %5083 = select i1 %5081, i32 %5075, i32 %5076
  store i32 %5083, ptr %NEXT_PC, align 4
  store ptr %5077, ptr %MEMORY, align 4
  %5084 = load i8, ptr %BRANCH_TAKEN, align 1
  %5085 = icmp eq i8 %5084, 1
  br i1 %5085, label %697, label %5086

5086:                                             ; preds = %5071
  %5087 = load i32, ptr %NEXT_PC, align 4
  store i32 %5087, ptr %PC, align 4
  %5088 = add i32 %5087, 1
  store i32 %5088, ptr %NEXT_PC, align 4
  %5089 = load i32, ptr %ESI, align 4
  %5090 = load ptr, ptr %MEMORY, align 4
  %5091 = add i32 %5089, 1
  store i32 %5091, ptr %ESI, align 4
  %5092 = trunc i32 %5091 to i8
  %5093 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5092)
  %5094 = and i8 %5093, 1
  %5095 = xor i8 %5094, 1
  %5096 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %5095, ptr %5096, align 1
  %5097 = xor i32 %5091, %5089
  %5098 = trunc i32 %5097 to i8
  %5099 = lshr i8 %5098, 4
  %5100 = and i8 %5099, 1
  %5101 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %5100, ptr %5101, align 1
  %5102 = icmp eq i32 %5091, 0
  %5103 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %5102, i32 noundef %5089, i32 noundef 1, i32 noundef %5091) #3
  %5104 = zext i1 %5103 to i8
  %5105 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %5104, ptr %5105, align 1
  %5106 = icmp slt i32 %5091, 0
  %5107 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %5106, i32 noundef %5089, i32 noundef 1, i32 noundef %5091) #3
  %5108 = zext i1 %5107 to i8
  %5109 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %5108, ptr %5109, align 1
  %5110 = lshr i32 %5097, 31
  %5111 = lshr i32 %5091, 31
  %5112 = add nuw nsw i32 %5110, %5111
  %5113 = icmp eq i32 %5112, 2
  %5114 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %5113, i32 noundef %5089, i32 noundef 1, i32 noundef %5091) #3
  %5115 = zext i1 %5114 to i8
  %5116 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %5115, ptr %5116, align 1
  store ptr %5090, ptr %MEMORY, align 4
  br label %697

5117:                                             ; preds = %697
  %5118 = load i32, ptr %NEXT_PC, align 4
  store i32 %5118, ptr %PC, align 4
  %5119 = add i32 %5118, 2
  store i32 %5119, ptr %NEXT_PC, align 4
  %5120 = load i32, ptr %ESI, align 4
  %5121 = load ptr, ptr %MEMORY, align 4
  store i32 %5120, ptr %EAX, align 4
  store ptr %5121, ptr %MEMORY, align 4
  br label %5122

5122:                                             ; preds = %5117
  %5123 = load i32, ptr %NEXT_PC, align 4
  store i32 %5123, ptr %PC, align 4
  %5124 = add i32 %5123, 1
  store i32 %5124, ptr %NEXT_PC, align 4
  %5125 = load ptr, ptr %MEMORY, align 4
  %5126 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5127 = load i32, ptr %5126, align 8
  %5128 = add i32 %5127, 4
  store i32 %5128, ptr %5126, align 8
  %5129 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5130 = load i32, ptr %5129, align 8
  %5131 = add i32 %5130, %5127
  %5132 = call noundef i32 @__remill_read_memory_32(ptr noundef %5125, i32 noundef %5131) #3
  store i32 %5132, ptr %EDI, align 4
  store ptr %5125, ptr %MEMORY, align 4
  br label %5133

5133:                                             ; preds = %5122
  %5134 = load i32, ptr %NEXT_PC, align 4
  store i32 %5134, ptr %PC, align 4
  %5135 = add i32 %5134, 1
  store i32 %5135, ptr %NEXT_PC, align 4
  %5136 = load ptr, ptr %MEMORY, align 4
  %5137 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5138 = load i32, ptr %5137, align 8
  %5139 = add i32 %5138, 4
  store i32 %5139, ptr %5137, align 8
  %5140 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5141 = load i32, ptr %5140, align 8
  %5142 = add i32 %5141, %5138
  %5143 = call noundef i32 @__remill_read_memory_32(ptr noundef %5136, i32 noundef %5142) #3
  store i32 %5143, ptr %ESI, align 4
  store ptr %5136, ptr %MEMORY, align 4
  br label %5144

5144:                                             ; preds = %5133
  %5145 = load i32, ptr %NEXT_PC, align 4
  store i32 %5145, ptr %PC, align 4
  %5146 = add i32 %5145, 2
  store i32 %5146, ptr %NEXT_PC, align 4
  %5147 = load i32, ptr %ECX, align 4
  %5148 = load i32, ptr %EBP, align 4
  %5149 = load ptr, ptr %MEMORY, align 4
  %5150 = xor i32 %5148, %5147
  store i32 %5150, ptr %ECX, align 4
  %5151 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %5151, align 1
  %5152 = trunc i32 %5150 to i8
  %5153 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5152)
  %5154 = and i8 %5153, 1
  %5155 = xor i8 %5154, 1
  %5156 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %5155, ptr %5156, align 1
  %5157 = icmp eq i32 %5147, %5148
  %5158 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %5157, i32 noundef %5147, i32 noundef %5148, i32 noundef %5150) #3
  %5159 = zext i1 %5158 to i8
  %5160 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %5159, ptr %5160, align 1
  %5161 = icmp slt i32 %5150, 0
  %5162 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %5161, i32 noundef %5147, i32 noundef %5148, i32 noundef %5150) #3
  %5163 = zext i1 %5162 to i8
  %5164 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %5163, ptr %5164, align 1
  %5165 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %5165, align 1
  %5166 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %5166, align 1
  %5167 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %5167, ptr %5166, align 1
  store ptr %5149, ptr %MEMORY, align 4
  br label %5168

5168:                                             ; preds = %5144
  %5169 = load i32, ptr %NEXT_PC, align 4
  store i32 %5169, ptr %PC, align 4
  %5170 = add i32 %5169, 1
  store i32 %5170, ptr %NEXT_PC, align 4
  %5171 = load ptr, ptr %MEMORY, align 4
  %5172 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5173 = load i32, ptr %5172, align 8
  %5174 = add i32 %5173, 4
  store i32 %5174, ptr %5172, align 8
  %5175 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5176 = load i32, ptr %5175, align 8
  %5177 = add i32 %5176, %5173
  %5178 = call noundef i32 @__remill_read_memory_32(ptr noundef %5171, i32 noundef %5177) #3
  store i32 %5178, ptr %EBX, align 4
  store ptr %5171, ptr %MEMORY, align 4
  br label %5179

5179:                                             ; preds = %5168
  %5180 = load i32, ptr %NEXT_PC, align 4
  store i32 %5180, ptr %PC, align 4
  %5181 = add i32 %5180, 5
  store i32 %5181, ptr %NEXT_PC, align 4
  %5182 = load i32, ptr %NEXT_PC, align 4
  %5183 = add i32 %5182, 3389954
  %5184 = load i32, ptr %NEXT_PC, align 4
  %5185 = load ptr, ptr %MEMORY, align 4
  %5186 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5187 = load i32, ptr %5186, align 8
  %5188 = add i32 %5187, -4
  %5189 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5190 = load i32, ptr %5189, align 8
  %5191 = add i32 %5188, %5190
  %5192 = call noundef ptr @__remill_write_memory_32(ptr noundef %5185, i32 noundef %5191, i32 noundef %5184) #3
  store i32 %5188, ptr %5186, align 8
  %5193 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %5183, ptr %5193, align 8
  store i32 %5183, ptr %NEXT_PC, align 4
  store i32 %5184, ptr %RETURN_PC, align 4
  store ptr %5192, ptr %MEMORY, align 4
  %5194 = load ptr, ptr %MEMORY, align 4
  %5195 = load i32, ptr %PC, align 4
  %5196 = call ptr @sub_b0fffe(ptr %state, i32 %5195, ptr %5194)
  %5197 = load i32, ptr %RETURN_PC, align 4
  store i32 %5197, ptr %NEXT_PC, align 4
  br label %5198

5198:                                             ; preds = %5179
  %5199 = load i32, ptr %NEXT_PC, align 4
  store i32 %5199, ptr %PC, align 4
  %5200 = add i32 %5199, 2
  store i32 %5200, ptr %NEXT_PC, align 4
  %5201 = load i32, ptr %EBP, align 4
  %5202 = load ptr, ptr %MEMORY, align 4
  store i32 %5201, ptr %ESP, align 4
  store ptr %5202, ptr %MEMORY, align 4
  br label %5203

5203:                                             ; preds = %5198
  %5204 = load i32, ptr %NEXT_PC, align 4
  store i32 %5204, ptr %PC, align 4
  %5205 = add i32 %5204, 1
  store i32 %5205, ptr %NEXT_PC, align 4
  %5206 = load ptr, ptr %MEMORY, align 4
  %5207 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5208 = load i32, ptr %5207, align 8
  %5209 = add i32 %5208, 4
  store i32 %5209, ptr %5207, align 8
  %5210 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5211 = load i32, ptr %5210, align 8
  %5212 = add i32 %5211, %5208
  %5213 = call noundef i32 @__remill_read_memory_32(ptr noundef %5206, i32 noundef %5212) #3
  store i32 %5213, ptr %EBP, align 4
  store ptr %5206, ptr %MEMORY, align 4
  br label %5214

5214:                                             ; preds = %5203
  %5215 = load i32, ptr %NEXT_PC, align 4
  store i32 %5215, ptr %PC, align 4
  %5216 = add i32 %5215, 3
  store i32 %5216, ptr %NEXT_PC, align 4
  %5217 = load ptr, ptr %MEMORY, align 4
  %5218 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5219 = load i32, ptr %5218, align 8
  %5220 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5221 = load i32, ptr %5220, align 8
  %5222 = add i32 %5221, %5219
  %5223 = call noundef i32 @__remill_read_memory_32(ptr noundef %5217, i32 noundef %5222) #3
  %5224 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %5223, ptr %5224, align 8
  store i32 %5223, ptr %NEXT_PC, align 4
  %5225 = load i32, ptr %5218, align 8
  %5226 = add i32 8, %5225
  store i32 %5226, ptr %5218, align 8
  store ptr %5217, ptr %MEMORY, align 4
  %5227 = load i32, ptr %NEXT_PC, align 4
  store i32 %5227, ptr %PC, align 4
  %5228 = load ptr, ptr %MEMORY, align 4
  %5229 = load i32, ptr %PC, align 4
  %5230 = tail call ptr @__remill_function_return(ptr %state, i32 %5229, ptr %5228)
  ret ptr %5230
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
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare ptr @sub_418d70(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2


; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_sle(i1 noundef zeroext) #0

declare ptr @sub_b0fffe(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504), i32 noundef, ptr noundef) #0

declare ptr @sub_748580(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i64 @__remill_read_memory_64(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_64(ptr noundef, i32 noundef, i64 noundef) #0

declare ptr @sub_7f1480(ptr noalias, i32, ptr noalias)

declare ptr @sub_946040(ptr noalias, i32, ptr noalias)

declare ptr @sub_778ad0(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i16 @__remill_read_memory_16(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_sgt(i1 noundef zeroext) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
