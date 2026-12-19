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

define ptr @sub_4223a0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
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
  %20 = add i32 %19, 1
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %ECX, align 4
  %22 = load ptr, ptr %MEMORY, align 4
  %23 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %24 = load i32, ptr %23, align 8
  %25 = add i32 %24, -4
  %26 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %27 = load i32, ptr %26, align 8
  %28 = add i32 %25, %27
  %29 = call noundef ptr @__remill_write_memory_32(ptr noundef %22, i32 noundef %28, i32 noundef %21) #3
  store i32 %25, ptr %23, align 8
  store ptr %29, ptr %MEMORY, align 4
  br label %30

30:                                               ; preds = %18
  %31 = load i32, ptr %NEXT_PC, align 4
  store i32 %31, ptr %PC, align 4
  %32 = add i32 %31, 3
  store i32 %32, ptr %NEXT_PC, align 4
  %33 = load i32, ptr %EBP, align 4
  %34 = load i32, ptr %SSBASE, align 4
  %35 = add i32 %33, 20
  %36 = add i32 %35, %34
  %37 = load ptr, ptr %MEMORY, align 4
  %38 = call noundef i32 @__remill_read_memory_32(ptr noundef %37, i32 noundef %36) #3
  store i32 %38, ptr %EAX, align 4
  store ptr %37, ptr %MEMORY, align 4
  br label %39

39:                                               ; preds = %30
  %40 = load i32, ptr %NEXT_PC, align 4
  store i32 %40, ptr %PC, align 4
  %41 = add i32 %40, 3
  store i32 %41, ptr %NEXT_PC, align 4
  %42 = load i32, ptr %EAX, align 4
  %43 = load i32, ptr %EBP, align 4
  %44 = load i32, ptr %SSBASE, align 4
  %45 = add i32 %43, 28
  %46 = add i32 %45, %44
  %47 = load ptr, ptr %MEMORY, align 4
  %48 = call noundef i32 @__remill_read_memory_32(ptr noundef %47, i32 noundef %46) #3
  %49 = add i32 %48, %42
  store i32 %49, ptr %EAX, align 4
  %50 = icmp ult i32 %49, %42
  %51 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %50, i32 noundef %42, i32 noundef %48, i32 noundef %49) #3
  %52 = zext i1 %51 to i8
  %53 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %52, ptr %53, align 1
  %54 = trunc i32 %49 to i8
  %55 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %54)
  %56 = and i8 %55, 1
  %57 = xor i8 %56, 1
  %58 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %57, ptr %58, align 1
  %59 = xor i32 %49, %42
  %60 = xor i32 %59, %48
  %61 = trunc i32 %60 to i8
  %62 = lshr i8 %61, 4
  %63 = and i8 %62, 1
  %64 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %63, ptr %64, align 1
  %65 = icmp eq i32 %49, 0
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %65, i32 noundef %42, i32 noundef %48, i32 noundef %49) #3
  %67 = zext i1 %66 to i8
  %68 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %67, ptr %68, align 1
  %69 = icmp slt i32 %49, 0
  %70 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %69, i32 noundef %42, i32 noundef %48, i32 noundef %49) #3
  %71 = zext i1 %70 to i8
  %72 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %71, ptr %72, align 1
  %73 = lshr i32 %59, 31
  %74 = xor i32 %49, %48
  %75 = lshr i32 %74, 31
  %76 = add nuw nsw i32 %73, %75
  %77 = icmp eq i32 %76, 2
  %78 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %77, i32 noundef %42, i32 noundef %48, i32 noundef %49) #3
  %79 = zext i1 %78 to i8
  %80 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %79, ptr %80, align 1
  store ptr %47, ptr %MEMORY, align 4
  br label %81

81:                                               ; preds = %39
  %82 = load i32, ptr %NEXT_PC, align 4
  store i32 %82, ptr %PC, align 4
  %83 = add i32 %82, 1
  store i32 %83, ptr %NEXT_PC, align 4
  %84 = load i32, ptr %EBX, align 4
  %85 = load ptr, ptr %MEMORY, align 4
  %86 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %87 = load i32, ptr %86, align 8
  %88 = add i32 %87, -4
  %89 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %90 = load i32, ptr %89, align 8
  %91 = add i32 %88, %90
  %92 = call noundef ptr @__remill_write_memory_32(ptr noundef %85, i32 noundef %91, i32 noundef %84) #3
  store i32 %88, ptr %86, align 8
  store ptr %92, ptr %MEMORY, align 4
  br label %93

93:                                               ; preds = %81
  %94 = load i32, ptr %NEXT_PC, align 4
  store i32 %94, ptr %PC, align 4
  %95 = add i32 %94, 1
  store i32 %95, ptr %NEXT_PC, align 4
  %96 = load i32, ptr %ESI, align 4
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
  %107 = add i32 %106, 1
  store i32 %107, ptr %NEXT_PC, align 4
  %108 = load i32, ptr %EDI, align 4
  %109 = load ptr, ptr %MEMORY, align 4
  %110 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %111 = load i32, ptr %110, align 8
  %112 = add i32 %111, -4
  %113 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %114 = load i32, ptr %113, align 8
  %115 = add i32 %112, %114
  %116 = call noundef ptr @__remill_write_memory_32(ptr noundef %109, i32 noundef %115, i32 noundef %108) #3
  store i32 %112, ptr %110, align 8
  store ptr %116, ptr %MEMORY, align 4
  br label %117

117:                                              ; preds = %105
  %118 = load i32, ptr %NEXT_PC, align 4
  store i32 %118, ptr %PC, align 4
  %119 = add i32 %118, 2
  store i32 %119, ptr %NEXT_PC, align 4
  %120 = load i32, ptr %ECX, align 4
  %121 = load ptr, ptr %MEMORY, align 4
  store i32 %120, ptr %EDI, align 4
  store ptr %121, ptr %MEMORY, align 4
  br label %122

122:                                              ; preds = %117
  %123 = load i32, ptr %NEXT_PC, align 4
  store i32 %123, ptr %PC, align 4
  %124 = add i32 %123, 3
  store i32 %124, ptr %NEXT_PC, align 4
  %125 = load i32, ptr %EBP, align 4
  %126 = load i32, ptr %SSBASE, align 4
  %127 = sub i32 %125, 4
  %128 = add i32 %127, %126
  %129 = load i32, ptr %EAX, align 4
  %130 = load ptr, ptr %MEMORY, align 4
  %131 = call noundef ptr @__remill_write_memory_32(ptr noundef %130, i32 noundef %128, i32 noundef %129) #3
  store ptr %131, ptr %MEMORY, align 4
  br label %132

132:                                              ; preds = %122
  %133 = load i32, ptr %NEXT_PC, align 4
  store i32 %133, ptr %PC, align 4
  %134 = add i32 %133, 5
  store i32 %134, ptr %NEXT_PC, align 4
  %135 = load ptr, ptr %MEMORY, align 4
  store i32 15, ptr %ESI, align 4
  store ptr %135, ptr %MEMORY, align 4
  br label %136

136:                                              ; preds = %132
  %137 = load i32, ptr %NEXT_PC, align 4
  store i32 %137, ptr %PC, align 4
  %138 = add i32 %137, 2
  store i32 %138, ptr %NEXT_PC, align 4
  %139 = load i32, ptr %EDI, align 4
  %140 = load ptr, ptr %MEMORY, align 4
  store i32 %139, ptr %EBX, align 4
  store ptr %140, ptr %MEMORY, align 4
  br label %141

141:                                              ; preds = %136
  %142 = load i32, ptr %NEXT_PC, align 4
  store i32 %142, ptr %PC, align 4
  %143 = add i32 %142, 6
  store i32 %143, ptr %NEXT_PC, align 4
  %144 = load i32, ptr %EDI, align 4
  %145 = load i32, ptr %DSBASE, align 4
  %146 = add i32 %144, %145
  %147 = load ptr, ptr %MEMORY, align 4
  %148 = call noundef ptr @__remill_write_memory_32(ptr noundef %147, i32 noundef %146, i32 noundef 0) #3
  store ptr %148, ptr %MEMORY, align 4
  br label %149

149:                                              ; preds = %141
  %150 = load i32, ptr %NEXT_PC, align 4
  store i32 %150, ptr %PC, align 4
  %151 = add i32 %150, 7
  store i32 %151, ptr %NEXT_PC, align 4
  %152 = load i32, ptr %EDI, align 4
  %153 = load i32, ptr %DSBASE, align 4
  %154 = add i32 %152, 16
  %155 = add i32 %154, %153
  %156 = load ptr, ptr %MEMORY, align 4
  %157 = call noundef ptr @__remill_write_memory_32(ptr noundef %156, i32 noundef %155, i32 noundef 0) #3
  store ptr %157, ptr %MEMORY, align 4
  br label %158

158:                                              ; preds = %149
  %159 = load i32, ptr %NEXT_PC, align 4
  store i32 %159, ptr %PC, align 4
  %160 = add i32 %159, 7
  store i32 %160, ptr %NEXT_PC, align 4
  %161 = load i32, ptr %EDI, align 4
  %162 = load i32, ptr %DSBASE, align 4
  %163 = add i32 %161, 20
  %164 = add i32 %163, %162
  %165 = load ptr, ptr %MEMORY, align 4
  %166 = call noundef ptr @__remill_write_memory_32(ptr noundef %165, i32 noundef %164, i32 noundef 0) #3
  store ptr %166, ptr %MEMORY, align 4
  br label %167

167:                                              ; preds = %158
  %168 = load i32, ptr %NEXT_PC, align 4
  store i32 %168, ptr %PC, align 4
  %169 = add i32 %168, 2
  store i32 %169, ptr %NEXT_PC, align 4
  %170 = load i32, ptr %EAX, align 4
  %171 = load i32, ptr %ESI, align 4
  %172 = load ptr, ptr %MEMORY, align 4
  %173 = sub i32 %170, %171
  %174 = icmp ult i32 %170, %171
  %175 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %174, i32 noundef %170, i32 noundef %171, i32 noundef %173) #3
  %176 = zext i1 %175 to i8
  %177 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %176, ptr %177, align 1
  %178 = trunc i32 %173 to i8
  %179 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %178)
  %180 = and i8 %179, 1
  %181 = xor i8 %180, 1
  %182 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %181, ptr %182, align 1
  %183 = xor i32 %173, %170
  %184 = xor i32 %183, %171
  %185 = trunc i32 %184 to i8
  %186 = lshr i8 %185, 4
  %187 = and i8 %186, 1
  %188 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %187, ptr %188, align 1
  %189 = icmp eq i32 %170, %171
  %190 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %189, i32 noundef %170, i32 noundef %171, i32 noundef %173) #3
  %191 = zext i1 %190 to i8
  %192 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %191, ptr %192, align 1
  %193 = icmp slt i32 %173, 0
  %194 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %193, i32 noundef %170, i32 noundef %171, i32 noundef %173) #3
  %195 = zext i1 %194 to i8
  %196 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %195, ptr %196, align 1
  %197 = xor i32 %171, %170
  %198 = lshr i32 %197, 31
  %199 = lshr i32 %183, 31
  %200 = add nuw nsw i32 %199, %198
  %201 = icmp eq i32 %200, 2
  %202 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %201, i32 noundef %170, i32 noundef %171, i32 noundef %173) #3
  %203 = zext i1 %202 to i8
  %204 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %203, ptr %204, align 1
  store ptr %172, ptr %MEMORY, align 4
  br label %205

205:                                              ; preds = %167
  %206 = load i32, ptr %NEXT_PC, align 4
  store i32 %206, ptr %PC, align 4
  %207 = add i32 %206, 2
  store i32 %207, ptr %NEXT_PC, align 4
  %208 = load i32, ptr %NEXT_PC, align 4
  %209 = add i32 %208, 45
  %210 = load i32, ptr %NEXT_PC, align 4
  %211 = load ptr, ptr %MEMORY, align 4
  %212 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %213 = load i8, ptr %212, align 1
  %214 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %215 = load i8, ptr %214, align 1
  %216 = or i8 %215, %213
  %217 = icmp ne i8 %216, 0
  %218 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %217) #4
  %219 = zext i1 %218 to i8
  store i8 %219, ptr %BRANCH_TAKEN, align 1
  %220 = select i1 %218, i32 %209, i32 %210
  store i32 %220, ptr %NEXT_PC, align 4
  store ptr %211, ptr %MEMORY, align 4
  %221 = load i8, ptr %BRANCH_TAKEN, align 1
  %222 = icmp eq i8 %221, 1
  br i1 %222, label %223, label %233

223:                                              ; preds = %418, %205
  %224 = load i32, ptr %NEXT_PC, align 4
  store i32 %224, ptr %PC, align 4
  %225 = add i32 %224, 3
  store i32 %225, ptr %NEXT_PC, align 4
  %226 = load i32, ptr %EDI, align 4
  %227 = load i32, ptr %DSBASE, align 4
  %228 = add i32 %226, 20
  %229 = add i32 %228, %227
  %230 = load i32, ptr %ESI, align 4
  %231 = load ptr, ptr %MEMORY, align 4
  %232 = call noundef ptr @__remill_write_memory_32(ptr noundef %231, i32 noundef %229, i32 noundef %230) #3
  store ptr %232, ptr %MEMORY, align 4
  br label %427

233:                                              ; preds = %205
  %234 = load i32, ptr %NEXT_PC, align 4
  store i32 %234, ptr %PC, align 4
  %235 = add i32 %234, 2
  store i32 %235, ptr %NEXT_PC, align 4
  %236 = load i32, ptr %EAX, align 4
  %237 = load ptr, ptr %MEMORY, align 4
  store i32 %236, ptr %ESI, align 4
  store ptr %237, ptr %MEMORY, align 4
  br label %238

238:                                              ; preds = %233
  %239 = load i32, ptr %NEXT_PC, align 4
  store i32 %239, ptr %PC, align 4
  %240 = add i32 %239, 3
  store i32 %240, ptr %NEXT_PC, align 4
  %241 = load i32, ptr %ESI, align 4
  %242 = load ptr, ptr %MEMORY, align 4
  %243 = or i32 15, %241
  store i32 %243, ptr %ESI, align 4
  %244 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %244, align 1
  %245 = trunc i32 %243 to i8
  %246 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %245)
  %247 = and i8 %246, 1
  %248 = xor i8 %247, 1
  %249 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %248, ptr %249, align 1
  %250 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %241, i32 noundef 15, i32 noundef %243) #3
  %251 = zext i1 %250 to i8
  %252 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %251, ptr %252, align 1
  %253 = icmp slt i32 %243, 0
  %254 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %253, i32 noundef %241, i32 noundef 15, i32 noundef %243) #3
  %255 = zext i1 %254 to i8
  %256 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %255, ptr %256, align 1
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %257, align 1
  %258 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %258, align 1
  %259 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %259, ptr %258, align 1
  store ptr %242, ptr %MEMORY, align 4
  br label %260

260:                                              ; preds = %238
  %261 = load i32, ptr %NEXT_PC, align 4
  store i32 %261, ptr %PC, align 4
  %262 = add i32 %261, 6
  store i32 %262, ptr %NEXT_PC, align 4
  %263 = load i32, ptr %ESI, align 4
  %264 = load ptr, ptr %MEMORY, align 4
  %265 = sub i32 %263, 2147483647
  %266 = icmp ult i32 %263, 2147483647
  %267 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %266, i32 noundef %263, i32 noundef 2147483647, i32 noundef %265) #3
  %268 = zext i1 %267 to i8
  %269 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %268, ptr %269, align 1
  %270 = trunc i32 %265 to i8
  %271 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %270)
  %272 = and i8 %271, 1
  %273 = xor i8 %272, 1
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %273, ptr %274, align 1
  %275 = xor i32 %265, %263
  %276 = xor i32 %275, 2147483647
  %277 = trunc i32 %276 to i8
  %278 = lshr i8 %277, 4
  %279 = and i8 %278, 1
  %280 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %279, ptr %280, align 1
  %281 = icmp eq i32 %263, 2147483647
  %282 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %281, i32 noundef %263, i32 noundef 2147483647, i32 noundef %265) #3
  %283 = zext i1 %282 to i8
  %284 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %283, ptr %284, align 1
  %285 = icmp slt i32 %265, 0
  %286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %285, i32 noundef %263, i32 noundef 2147483647, i32 noundef %265) #3
  %287 = zext i1 %286 to i8
  %288 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %287, ptr %288, align 1
  %289 = xor i32 2147483647, %263
  %290 = lshr i32 %289, 31
  %291 = lshr i32 %275, 31
  %292 = add nuw nsw i32 %291, %290
  %293 = icmp eq i32 %292, 2
  %294 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %293, i32 noundef %263, i32 noundef 2147483647, i32 noundef %265) #3
  %295 = zext i1 %294 to i8
  %296 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %295, ptr %296, align 1
  store ptr %264, ptr %MEMORY, align 4
  br label %297

297:                                              ; preds = %260
  %298 = load i32, ptr %NEXT_PC, align 4
  store i32 %298, ptr %PC, align 4
  %299 = add i32 %298, 2
  store i32 %299, ptr %NEXT_PC, align 4
  %300 = load i32, ptr %NEXT_PC, align 4
  %301 = add i32 %300, 7
  %302 = load i32, ptr %NEXT_PC, align 4
  %303 = load ptr, ptr %MEMORY, align 4
  %304 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %305 = load i8, ptr %304, align 1
  %306 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %307 = load i8, ptr %306, align 1
  %308 = or i8 %307, %305
  %309 = icmp ne i8 %308, 0
  %310 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %309) #4
  %311 = zext i1 %310 to i8
  store i8 %311, ptr %BRANCH_TAKEN, align 1
  %312 = select i1 %310, i32 %301, i32 %302
  store i32 %312, ptr %NEXT_PC, align 4
  store ptr %303, ptr %MEMORY, align 4
  %313 = load i8, ptr %BRANCH_TAKEN, align 1
  %314 = icmp eq i8 %313, 1
  br i1 %314, label %315, label %319

315:                                              ; preds = %297
  %316 = load i32, ptr %NEXT_PC, align 4
  store i32 %316, ptr %PC, align 4
  %317 = add i32 %316, 5
  store i32 %317, ptr %NEXT_PC, align 4
  %318 = load ptr, ptr %MEMORY, align 4
  store i32 22, ptr %EAX, align 4
  store ptr %318, ptr %MEMORY, align 4
  br label %336

319:                                              ; preds = %297
  %320 = load i32, ptr %NEXT_PC, align 4
  store i32 %320, ptr %PC, align 4
  %321 = add i32 %320, 5
  store i32 %321, ptr %NEXT_PC, align 4
  %322 = load ptr, ptr %MEMORY, align 4
  store i32 2147483647, ptr %ESI, align 4
  store ptr %322, ptr %MEMORY, align 4
  br label %323

323:                                              ; preds = %319
  %324 = load i32, ptr %NEXT_PC, align 4
  store i32 %324, ptr %PC, align 4
  %325 = add i32 %324, 2
  store i32 %325, ptr %NEXT_PC, align 4
  %326 = load i32, ptr %NEXT_PC, align 4
  %327 = add i32 %326, 10
  %328 = load ptr, ptr %MEMORY, align 4
  %329 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %327, ptr %329, align 8
  store i32 %327, ptr %NEXT_PC, align 4
  store ptr %328, ptr %MEMORY, align 4
  br label %330

330:                                              ; preds = %374, %323
  %331 = load i32, ptr %NEXT_PC, align 4
  store i32 %331, ptr %PC, align 4
  %332 = add i32 %331, 3
  store i32 %332, ptr %NEXT_PC, align 4
  %333 = load i32, ptr %ESI, align 4
  %334 = add i32 %333, 1
  %335 = load ptr, ptr %MEMORY, align 4
  store i32 %334, ptr %ECX, align 4
  store ptr %335, ptr %MEMORY, align 4
  br label %385

336:                                              ; preds = %315
  %337 = load i32, ptr %NEXT_PC, align 4
  store i32 %337, ptr %PC, align 4
  %338 = add i32 %337, 2
  store i32 %338, ptr %NEXT_PC, align 4
  %339 = load i32, ptr %ESI, align 4
  %340 = load i32, ptr %EAX, align 4
  %341 = load ptr, ptr %MEMORY, align 4
  %342 = sub i32 %339, %340
  %343 = icmp ult i32 %339, %340
  %344 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %343, i32 noundef %339, i32 noundef %340, i32 noundef %342) #3
  %345 = zext i1 %344 to i8
  %346 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %345, ptr %346, align 1
  %347 = trunc i32 %342 to i8
  %348 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %347)
  %349 = and i8 %348, 1
  %350 = xor i8 %349, 1
  %351 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %350, ptr %351, align 1
  %352 = xor i32 %342, %339
  %353 = xor i32 %352, %340
  %354 = trunc i32 %353 to i8
  %355 = lshr i8 %354, 4
  %356 = and i8 %355, 1
  %357 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %356, ptr %357, align 1
  %358 = icmp eq i32 %339, %340
  %359 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %358, i32 noundef %339, i32 noundef %340, i32 noundef %342) #3
  %360 = zext i1 %359 to i8
  %361 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %360, ptr %361, align 1
  %362 = icmp slt i32 %342, 0
  %363 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %362, i32 noundef %339, i32 noundef %340, i32 noundef %342) #3
  %364 = zext i1 %363 to i8
  %365 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %364, ptr %365, align 1
  %366 = xor i32 %340, %339
  %367 = lshr i32 %366, 31
  %368 = lshr i32 %352, 31
  %369 = add nuw nsw i32 %368, %367
  %370 = icmp eq i32 %369, 2
  %371 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %370, i32 noundef %339, i32 noundef %340, i32 noundef %342) #3
  %372 = zext i1 %371 to i8
  %373 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %372, ptr %373, align 1
  store ptr %341, ptr %MEMORY, align 4
  br label %374

374:                                              ; preds = %336
  %375 = load i32, ptr %NEXT_PC, align 4
  store i32 %375, ptr %PC, align 4
  %376 = add i32 %375, 3
  store i32 %376, ptr %NEXT_PC, align 4
  %377 = load i32, ptr %EAX, align 4
  %378 = load ptr, ptr %MEMORY, align 4
  %379 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %380 = load i8, ptr %379, align 1
  %381 = icmp ne i8 %380, 0
  %382 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %381) #4
  %383 = load i32, ptr %ESI, align 4
  %384 = select i1 %382, i32 %377, i32 %383
  store i32 %384, ptr %ESI, align 4
  store ptr %378, ptr %MEMORY, align 4
  br label %330

385:                                              ; preds = %330
  %386 = load i32, ptr %NEXT_PC, align 4
  store i32 %386, ptr %PC, align 4
  %387 = add i32 %386, 5
  store i32 %387, ptr %NEXT_PC, align 4
  %388 = load i32, ptr %NEXT_PC, align 4
  %389 = sub i32 %388, 82551
  %390 = load i32, ptr %NEXT_PC, align 4
  %391 = load ptr, ptr %MEMORY, align 4
  %392 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %393 = load i32, ptr %392, align 8
  %394 = add i32 %393, -4
  %395 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %396 = load i32, ptr %395, align 8
  %397 = add i32 %394, %396
  %398 = call noundef ptr @__remill_write_memory_32(ptr noundef %391, i32 noundef %397, i32 noundef %390) #3
  store i32 %394, ptr %392, align 8
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %389, ptr %399, align 8
  store i32 %389, ptr %NEXT_PC, align 4
  store i32 %390, ptr %RETURN_PC, align 4
  store ptr %398, ptr %MEMORY, align 4
  %400 = load ptr, ptr %MEMORY, align 4
  %401 = load i32, ptr %PC, align 4
  %402 = call ptr @sub_40e180(ptr %state, i32 %401, ptr %400)
  %403 = load i32, ptr %RETURN_PC, align 4
  store i32 %403, ptr %NEXT_PC, align 4
  br label %404

404:                                              ; preds = %385
  %405 = load i32, ptr %NEXT_PC, align 4
  store i32 %405, ptr %PC, align 4
  %406 = add i32 %405, 2
  store i32 %406, ptr %NEXT_PC, align 4
  %407 = load i32, ptr %EAX, align 4
  %408 = load ptr, ptr %MEMORY, align 4
  store i32 %407, ptr %EBX, align 4
  store ptr %408, ptr %MEMORY, align 4
  br label %409

409:                                              ; preds = %404
  %410 = load i32, ptr %NEXT_PC, align 4
  store i32 %410, ptr %PC, align 4
  %411 = add i32 %410, 3
  store i32 %411, ptr %NEXT_PC, align 4
  %412 = load i32, ptr %EBP, align 4
  %413 = load i32, ptr %SSBASE, align 4
  %414 = sub i32 %412, 4
  %415 = add i32 %414, %413
  %416 = load ptr, ptr %MEMORY, align 4
  %417 = call noundef i32 @__remill_read_memory_32(ptr noundef %416, i32 noundef %415) #3
  store i32 %417, ptr %EAX, align 4
  store ptr %416, ptr %MEMORY, align 4
  br label %418

418:                                              ; preds = %409
  %419 = load i32, ptr %NEXT_PC, align 4
  store i32 %419, ptr %PC, align 4
  %420 = add i32 %419, 2
  store i32 %420, ptr %NEXT_PC, align 4
  %421 = load i32, ptr %EDI, align 4
  %422 = load i32, ptr %DSBASE, align 4
  %423 = add i32 %421, %422
  %424 = load i32, ptr %EBX, align 4
  %425 = load ptr, ptr %MEMORY, align 4
  %426 = call noundef ptr @__remill_write_memory_32(ptr noundef %425, i32 noundef %423, i32 noundef %424) #3
  store ptr %426, ptr %MEMORY, align 4
  br label %223

427:                                              ; preds = %223
  %428 = load i32, ptr %NEXT_PC, align 4
  store i32 %428, ptr %PC, align 4
  %429 = add i32 %428, 3
  store i32 %429, ptr %NEXT_PC, align 4
  %430 = load i32, ptr %EBP, align 4
  %431 = load i32, ptr %SSBASE, align 4
  %432 = add i32 %430, 20
  %433 = add i32 %432, %431
  %434 = load ptr, ptr %MEMORY, align 4
  %435 = call noundef i32 @__remill_read_memory_32(ptr noundef %434, i32 noundef %433) #3
  store i32 %435, ptr %ESI, align 4
  store ptr %434, ptr %MEMORY, align 4
  br label %436

436:                                              ; preds = %427
  %437 = load i32, ptr %NEXT_PC, align 4
  store i32 %437, ptr %PC, align 4
  %438 = add i32 %437, 1
  store i32 %438, ptr %NEXT_PC, align 4
  %439 = load i32, ptr %ESI, align 4
  %440 = load ptr, ptr %MEMORY, align 4
  %441 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %442 = load i32, ptr %441, align 8
  %443 = add i32 %442, -4
  %444 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %445 = load i32, ptr %444, align 8
  %446 = add i32 %443, %445
  %447 = call noundef ptr @__remill_write_memory_32(ptr noundef %440, i32 noundef %446, i32 noundef %439) #3
  store i32 %443, ptr %441, align 8
  store ptr %447, ptr %MEMORY, align 4
  br label %448

448:                                              ; preds = %436
  %449 = load i32, ptr %NEXT_PC, align 4
  store i32 %449, ptr %PC, align 4
  %450 = add i32 %449, 3
  store i32 %450, ptr %NEXT_PC, align 4
  %451 = load i32, ptr %EBP, align 4
  %452 = load i32, ptr %SSBASE, align 4
  %453 = add i32 %451, 16
  %454 = add i32 %453, %452
  %455 = load ptr, ptr %MEMORY, align 4
  %456 = call noundef i32 @__remill_read_memory_32(ptr noundef %455, i32 noundef %454) #3
  %457 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %458 = load i32, ptr %457, align 8
  %459 = add i32 %458, -4
  %460 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %461 = load i32, ptr %460, align 8
  %462 = add i32 %459, %461
  %463 = call noundef ptr @__remill_write_memory_32(ptr noundef %455, i32 noundef %462, i32 noundef %456) #3
  store i32 %459, ptr %457, align 8
  store ptr %463, ptr %MEMORY, align 4
  br label %464

464:                                              ; preds = %448
  %465 = load i32, ptr %NEXT_PC, align 4
  store i32 %465, ptr %PC, align 4
  %466 = add i32 %465, 3
  store i32 %466, ptr %NEXT_PC, align 4
  %467 = load i32, ptr %EDI, align 4
  %468 = load i32, ptr %DSBASE, align 4
  %469 = add i32 %467, 16
  %470 = add i32 %469, %468
  %471 = load i32, ptr %EAX, align 4
  %472 = load ptr, ptr %MEMORY, align 4
  %473 = call noundef ptr @__remill_write_memory_32(ptr noundef %472, i32 noundef %470, i32 noundef %471) #3
  store ptr %473, ptr %MEMORY, align 4
  br label %474

474:                                              ; preds = %464
  %475 = load i32, ptr %NEXT_PC, align 4
  store i32 %475, ptr %PC, align 4
  %476 = add i32 %475, 1
  store i32 %476, ptr %NEXT_PC, align 4
  %477 = load i32, ptr %EBX, align 4
  %478 = load ptr, ptr %MEMORY, align 4
  %479 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %480 = load i32, ptr %479, align 8
  %481 = add i32 %480, -4
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %483 = load i32, ptr %482, align 8
  %484 = add i32 %481, %483
  %485 = call noundef ptr @__remill_write_memory_32(ptr noundef %478, i32 noundef %484, i32 noundef %477) #3
  store i32 %481, ptr %479, align 8
  store ptr %485, ptr %MEMORY, align 4
  br label %486

486:                                              ; preds = %474
  %487 = load i32, ptr %NEXT_PC, align 4
  store i32 %487, ptr %PC, align 4
  %488 = add i32 %487, 5
  store i32 %488, ptr %NEXT_PC, align 4
  %489 = load i32, ptr %NEXT_PC, align 4
  %490 = add i32 %489, 7270590
  %491 = load i32, ptr %NEXT_PC, align 4
  %492 = load ptr, ptr %MEMORY, align 4
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %494 = load i32, ptr %493, align 8
  %495 = add i32 %494, -4
  %496 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %497 = load i32, ptr %496, align 8
  %498 = add i32 %495, %497
  %499 = call noundef ptr @__remill_write_memory_32(ptr noundef %492, i32 noundef %498, i32 noundef %491) #3
  store i32 %495, ptr %493, align 8
  %500 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %490, ptr %500, align 8
  store i32 %490, ptr %NEXT_PC, align 4
  store i32 %491, ptr %RETURN_PC, align 4
  store ptr %499, ptr %MEMORY, align 4
  %501 = load ptr, ptr %MEMORY, align 4
  %502 = load i32, ptr %PC, align 4
  %503 = call ptr @sub_b114cf(ptr %state, i32 %502, ptr %501)
  %504 = load i32, ptr %RETURN_PC, align 4
  store i32 %504, ptr %NEXT_PC, align 4
  br label %505

505:                                              ; preds = %486
  %506 = load i32, ptr %NEXT_PC, align 4
  store i32 %506, ptr %PC, align 4
  %507 = add i32 %506, 3
  store i32 %507, ptr %NEXT_PC, align 4
  %508 = load i32, ptr %ESP, align 4
  %509 = load ptr, ptr %MEMORY, align 4
  %510 = add i32 12, %508
  store i32 %510, ptr %ESP, align 4
  %511 = icmp ult i32 %510, %508
  %512 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %511, i32 noundef %508, i32 noundef 12, i32 noundef %510) #3
  %513 = zext i1 %512 to i8
  %514 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %513, ptr %514, align 1
  %515 = trunc i32 %510 to i8
  %516 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %515)
  %517 = and i8 %516, 1
  %518 = xor i8 %517, 1
  %519 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %518, ptr %519, align 1
  %520 = xor i32 %510, %508
  %521 = xor i32 %520, 12
  %522 = trunc i32 %521 to i8
  %523 = lshr i8 %522, 4
  %524 = and i8 %523, 1
  %525 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %524, ptr %525, align 1
  %526 = icmp eq i32 %510, 0
  %527 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %526, i32 noundef %508, i32 noundef 12, i32 noundef %510) #3
  %528 = zext i1 %527 to i8
  %529 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %528, ptr %529, align 1
  %530 = icmp slt i32 %510, 0
  %531 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %530, i32 noundef %508, i32 noundef 12, i32 noundef %510) #3
  %532 = zext i1 %531 to i8
  %533 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %532, ptr %533, align 1
  %534 = lshr i32 %520, 31
  %535 = xor i32 %510, 12
  %536 = lshr i32 %535, 31
  %537 = add nuw nsw i32 %534, %536
  %538 = icmp eq i32 %537, 2
  %539 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %538, i32 noundef %508, i32 noundef 12, i32 noundef %510) #3
  %540 = zext i1 %539 to i8
  %541 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %540, ptr %541, align 1
  store ptr %509, ptr %MEMORY, align 4
  br label %542

542:                                              ; preds = %505
  %543 = load i32, ptr %NEXT_PC, align 4
  store i32 %543, ptr %PC, align 4
  %544 = add i32 %543, 3
  store i32 %544, ptr %NEXT_PC, align 4
  %545 = load i32, ptr %EBX, align 4
  %546 = load i32, ptr %ESI, align 4
  %547 = mul i32 %546, 1
  %548 = add i32 %545, %547
  %549 = load ptr, ptr %MEMORY, align 4
  store i32 %548, ptr %EAX, align 4
  store ptr %549, ptr %MEMORY, align 4
  br label %550

550:                                              ; preds = %542
  %551 = load i32, ptr %NEXT_PC, align 4
  store i32 %551, ptr %PC, align 4
  %552 = add i32 %551, 3
  store i32 %552, ptr %NEXT_PC, align 4
  %553 = load i32, ptr %EBP, align 4
  %554 = load i32, ptr %SSBASE, align 4
  %555 = add i32 %553, 28
  %556 = add i32 %555, %554
  %557 = load ptr, ptr %MEMORY, align 4
  %558 = call noundef i32 @__remill_read_memory_32(ptr noundef %557, i32 noundef %556) #3
  %559 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %560 = load i32, ptr %559, align 8
  %561 = add i32 %560, -4
  %562 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %563 = load i32, ptr %562, align 8
  %564 = add i32 %561, %563
  %565 = call noundef ptr @__remill_write_memory_32(ptr noundef %557, i32 noundef %564, i32 noundef %558) #3
  store i32 %561, ptr %559, align 8
  store ptr %565, ptr %MEMORY, align 4
  br label %566

566:                                              ; preds = %550
  %567 = load i32, ptr %NEXT_PC, align 4
  store i32 %567, ptr %PC, align 4
  %568 = add i32 %567, 3
  store i32 %568, ptr %NEXT_PC, align 4
  %569 = load i32, ptr %EBP, align 4
  %570 = load i32, ptr %SSBASE, align 4
  %571 = add i32 %569, 24
  %572 = add i32 %571, %570
  %573 = load ptr, ptr %MEMORY, align 4
  %574 = call noundef i32 @__remill_read_memory_32(ptr noundef %573, i32 noundef %572) #3
  %575 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %576 = load i32, ptr %575, align 8
  %577 = add i32 %576, -4
  %578 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %579 = load i32, ptr %578, align 8
  %580 = add i32 %577, %579
  %581 = call noundef ptr @__remill_write_memory_32(ptr noundef %573, i32 noundef %580, i32 noundef %574) #3
  store i32 %577, ptr %575, align 8
  store ptr %581, ptr %MEMORY, align 4
  br label %582

582:                                              ; preds = %566
  %583 = load i32, ptr %NEXT_PC, align 4
  store i32 %583, ptr %PC, align 4
  %584 = add i32 %583, 1
  store i32 %584, ptr %NEXT_PC, align 4
  %585 = load i32, ptr %EAX, align 4
  %586 = load ptr, ptr %MEMORY, align 4
  %587 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %588 = load i32, ptr %587, align 8
  %589 = add i32 %588, -4
  %590 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %591 = load i32, ptr %590, align 8
  %592 = add i32 %589, %591
  %593 = call noundef ptr @__remill_write_memory_32(ptr noundef %586, i32 noundef %592, i32 noundef %585) #3
  store i32 %589, ptr %587, align 8
  store ptr %593, ptr %MEMORY, align 4
  br label %594

594:                                              ; preds = %582
  %595 = load i32, ptr %NEXT_PC, align 4
  store i32 %595, ptr %PC, align 4
  %596 = add i32 %595, 5
  store i32 %596, ptr %NEXT_PC, align 4
  %597 = load i32, ptr %NEXT_PC, align 4
  %598 = add i32 %597, 7270572
  %599 = load i32, ptr %NEXT_PC, align 4
  %600 = load ptr, ptr %MEMORY, align 4
  %601 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %602 = load i32, ptr %601, align 8
  %603 = add i32 %602, -4
  %604 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %605 = load i32, ptr %604, align 8
  %606 = add i32 %603, %605
  %607 = call noundef ptr @__remill_write_memory_32(ptr noundef %600, i32 noundef %606, i32 noundef %599) #3
  store i32 %603, ptr %601, align 8
  %608 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %598, ptr %608, align 8
  store i32 %598, ptr %NEXT_PC, align 4
  store i32 %599, ptr %RETURN_PC, align 4
  store ptr %607, ptr %MEMORY, align 4
  %609 = load ptr, ptr %MEMORY, align 4
  %610 = load i32, ptr %PC, align 4
  %611 = call ptr @sub_b114cf(ptr %state, i32 %610, ptr %609)
  %612 = load i32, ptr %RETURN_PC, align 4
  store i32 %612, ptr %NEXT_PC, align 4
  br label %613

613:                                              ; preds = %594
  %614 = load i32, ptr %NEXT_PC, align 4
  store i32 %614, ptr %PC, align 4
  %615 = add i32 %614, 3
  store i32 %615, ptr %NEXT_PC, align 4
  %616 = load i32, ptr %EBP, align 4
  %617 = load i32, ptr %SSBASE, align 4
  %618 = sub i32 %616, 4
  %619 = add i32 %618, %617
  %620 = load ptr, ptr %MEMORY, align 4
  %621 = call noundef i32 @__remill_read_memory_32(ptr noundef %620, i32 noundef %619) #3
  store i32 %621, ptr %EAX, align 4
  store ptr %620, ptr %MEMORY, align 4
  br label %622

622:                                              ; preds = %613
  %623 = load i32, ptr %NEXT_PC, align 4
  store i32 %623, ptr %PC, align 4
  %624 = add i32 %623, 3
  store i32 %624, ptr %NEXT_PC, align 4
  %625 = load i32, ptr %ESP, align 4
  %626 = load ptr, ptr %MEMORY, align 4
  %627 = add i32 12, %625
  store i32 %627, ptr %ESP, align 4
  %628 = icmp ult i32 %627, %625
  %629 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %628, i32 noundef %625, i32 noundef 12, i32 noundef %627) #3
  %630 = zext i1 %629 to i8
  %631 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %630, ptr %631, align 1
  %632 = trunc i32 %627 to i8
  %633 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %632)
  %634 = and i8 %633, 1
  %635 = xor i8 %634, 1
  %636 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %635, ptr %636, align 1
  %637 = xor i32 %627, %625
  %638 = xor i32 %637, 12
  %639 = trunc i32 %638 to i8
  %640 = lshr i8 %639, 4
  %641 = and i8 %640, 1
  %642 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %641, ptr %642, align 1
  %643 = icmp eq i32 %627, 0
  %644 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %643, i32 noundef %625, i32 noundef 12, i32 noundef %627) #3
  %645 = zext i1 %644 to i8
  %646 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %645, ptr %646, align 1
  %647 = icmp slt i32 %627, 0
  %648 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %647, i32 noundef %625, i32 noundef 12, i32 noundef %627) #3
  %649 = zext i1 %648 to i8
  %650 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %649, ptr %650, align 1
  %651 = lshr i32 %637, 31
  %652 = xor i32 %627, 12
  %653 = lshr i32 %652, 31
  %654 = add nuw nsw i32 %651, %653
  %655 = icmp eq i32 %654, 2
  %656 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %655, i32 noundef %625, i32 noundef 12, i32 noundef %627) #3
  %657 = zext i1 %656 to i8
  %658 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %657, ptr %658, align 1
  store ptr %626, ptr %MEMORY, align 4
  br label %659

659:                                              ; preds = %622
  %660 = load i32, ptr %NEXT_PC, align 4
  store i32 %660, ptr %PC, align 4
  %661 = add i32 %660, 4
  store i32 %661, ptr %NEXT_PC, align 4
  %662 = load i32, ptr %EBX, align 4
  %663 = load i32, ptr %EAX, align 4
  %664 = load i32, ptr %DSBASE, align 4
  %665 = mul i32 %663, 1
  %666 = add i32 %662, %665
  %667 = add i32 %666, %664
  %668 = load ptr, ptr %MEMORY, align 4
  %669 = call noundef ptr @__remill_write_memory_8(ptr noundef %668, i32 noundef %667, i8 noundef zeroext 0) #3
  store ptr %669, ptr %MEMORY, align 4
  br label %670

670:                                              ; preds = %659
  %671 = load i32, ptr %NEXT_PC, align 4
  store i32 %671, ptr %PC, align 4
  %672 = add i32 %671, 2
  store i32 %672, ptr %NEXT_PC, align 4
  %673 = load i32, ptr %EDI, align 4
  %674 = load ptr, ptr %MEMORY, align 4
  store i32 %673, ptr %EAX, align 4
  store ptr %674, ptr %MEMORY, align 4
  br label %675

675:                                              ; preds = %670
  %676 = load i32, ptr %NEXT_PC, align 4
  store i32 %676, ptr %PC, align 4
  %677 = add i32 %676, 1
  store i32 %677, ptr %NEXT_PC, align 4
  %678 = load ptr, ptr %MEMORY, align 4
  %679 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %680 = load i32, ptr %679, align 8
  %681 = add i32 %680, 4
  store i32 %681, ptr %679, align 8
  %682 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %683 = load i32, ptr %682, align 8
  %684 = add i32 %683, %680
  %685 = call noundef i32 @__remill_read_memory_32(ptr noundef %678, i32 noundef %684) #3
  store i32 %685, ptr %EDI, align 4
  store ptr %678, ptr %MEMORY, align 4
  br label %686

686:                                              ; preds = %675
  %687 = load i32, ptr %NEXT_PC, align 4
  store i32 %687, ptr %PC, align 4
  %688 = add i32 %687, 1
  store i32 %688, ptr %NEXT_PC, align 4
  %689 = load ptr, ptr %MEMORY, align 4
  %690 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %691 = load i32, ptr %690, align 8
  %692 = add i32 %691, 4
  store i32 %692, ptr %690, align 8
  %693 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %694 = load i32, ptr %693, align 8
  %695 = add i32 %694, %691
  %696 = call noundef i32 @__remill_read_memory_32(ptr noundef %689, i32 noundef %695) #3
  store i32 %696, ptr %ESI, align 4
  store ptr %689, ptr %MEMORY, align 4
  br label %697

697:                                              ; preds = %686
  %698 = load i32, ptr %NEXT_PC, align 4
  store i32 %698, ptr %PC, align 4
  %699 = add i32 %698, 1
  store i32 %699, ptr %NEXT_PC, align 4
  %700 = load ptr, ptr %MEMORY, align 4
  %701 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %702 = load i32, ptr %701, align 8
  %703 = add i32 %702, 4
  store i32 %703, ptr %701, align 8
  %704 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %705 = load i32, ptr %704, align 8
  %706 = add i32 %705, %702
  %707 = call noundef i32 @__remill_read_memory_32(ptr noundef %700, i32 noundef %706) #3
  store i32 %707, ptr %EBX, align 4
  store ptr %700, ptr %MEMORY, align 4
  br label %708

708:                                              ; preds = %697
  %709 = load i32, ptr %NEXT_PC, align 4
  store i32 %709, ptr %PC, align 4
  %710 = add i32 %709, 2
  store i32 %710, ptr %NEXT_PC, align 4
  %711 = load i32, ptr %EBP, align 4
  %712 = load ptr, ptr %MEMORY, align 4
  store i32 %711, ptr %ESP, align 4
  store ptr %712, ptr %MEMORY, align 4
  br label %713

713:                                              ; preds = %708
  %714 = load i32, ptr %NEXT_PC, align 4
  store i32 %714, ptr %PC, align 4
  %715 = add i32 %714, 1
  store i32 %715, ptr %NEXT_PC, align 4
  %716 = load ptr, ptr %MEMORY, align 4
  %717 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %718 = load i32, ptr %717, align 8
  %719 = add i32 %718, 4
  store i32 %719, ptr %717, align 8
  %720 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %721 = load i32, ptr %720, align 8
  %722 = add i32 %721, %718
  %723 = call noundef i32 @__remill_read_memory_32(ptr noundef %716, i32 noundef %722) #3
  store i32 %723, ptr %EBP, align 4
  store ptr %716, ptr %MEMORY, align 4
  br label %724

724:                                              ; preds = %713
  %725 = load i32, ptr %NEXT_PC, align 4
  store i32 %725, ptr %PC, align 4
  %726 = add i32 %725, 3
  store i32 %726, ptr %NEXT_PC, align 4
  %727 = load ptr, ptr %MEMORY, align 4
  %728 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %729 = load i32, ptr %728, align 8
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %731 = load i32, ptr %730, align 8
  %732 = add i32 %731, %729
  %733 = call noundef i32 @__remill_read_memory_32(ptr noundef %727, i32 noundef %732) #3
  %734 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %733, ptr %734, align 8
  store i32 %733, ptr %NEXT_PC, align 4
  %735 = load i32, ptr %728, align 8
  %736 = add i32 28, %735
  store i32 %736, ptr %728, align 8
  store ptr %727, ptr %MEMORY, align 4
  %737 = load i32, ptr %NEXT_PC, align 4
  store i32 %737, ptr %PC, align 4
  %738 = load ptr, ptr %MEMORY, align 4
  %739 = load i32, ptr %PC, align 4
  %740 = tail call ptr @__remill_function_return(ptr %state, i32 %739, ptr %738)
  ret ptr %740
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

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

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_40e180(ptr noalias, i32, ptr noalias)

declare ptr @sub_b114cf(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
