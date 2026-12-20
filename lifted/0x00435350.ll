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

define ptr @sub_435350(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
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
  %12 = call noundef ptr @__remill_write_memory_32(ptr noundef %5, i32 noundef %11, i32 noundef %4) #2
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
  %31 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %30, i32 noundef %21, i32 noundef -8, i32 noundef %23) #2
  %32 = zext i1 %31 to i8
  %33 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %32, ptr %33, align 1
  %34 = icmp slt i32 %23, 0
  %35 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %34, i32 noundef %21, i32 noundef -8, i32 noundef %23) #2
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
  %43 = load i32, ptr %EBP, align 4
  %44 = load i32, ptr %SSBASE, align 4
  %45 = add i32 %43, 8
  %46 = add i32 %45, %44
  %47 = load ptr, ptr %MEMORY, align 4
  %48 = call noundef i32 @__remill_read_memory_32(ptr noundef %47, i32 noundef %46) #2
  store i32 %48, ptr %EDX, align 4
  store ptr %47, ptr %MEMORY, align 4
  br label %49

49:                                               ; preds = %40
  %50 = load i32, ptr %NEXT_PC, align 4
  store i32 %50, ptr %PC, align 4
  %51 = add i32 %50, 3
  store i32 %51, ptr %NEXT_PC, align 4
  %52 = load i32, ptr %ESP, align 4
  %53 = load ptr, ptr %MEMORY, align 4
  %54 = sub i32 %52, 12
  store i32 %54, ptr %ESP, align 4
  %55 = icmp ult i32 %52, 12
  %56 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %55, i32 noundef %52, i32 noundef 12, i32 noundef %54) #2
  %57 = zext i1 %56 to i8
  %58 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %57, ptr %58, align 1
  %59 = trunc i32 %54 to i8
  %60 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %59)
  %61 = and i8 %60, 1
  %62 = xor i8 %61, 1
  %63 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %62, ptr %63, align 1
  %64 = xor i32 %54, %52
  %65 = xor i32 %64, 12
  %66 = trunc i32 %65 to i8
  %67 = lshr i8 %66, 4
  %68 = and i8 %67, 1
  %69 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %68, ptr %69, align 1
  %70 = icmp eq i32 %52, 12
  %71 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %70, i32 noundef %52, i32 noundef 12, i32 noundef %54) #2
  %72 = zext i1 %71 to i8
  %73 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %72, ptr %73, align 1
  %74 = icmp slt i32 %54, 0
  %75 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %74, i32 noundef %52, i32 noundef 12, i32 noundef %54) #2
  %76 = zext i1 %75 to i8
  %77 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %76, ptr %77, align 1
  %78 = xor i32 12, %52
  %79 = lshr i32 %78, 31
  %80 = lshr i32 %64, 31
  %81 = add nuw nsw i32 %80, %79
  %82 = icmp eq i32 %81, 2
  %83 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %82, i32 noundef %52, i32 noundef 12, i32 noundef %54) #2
  %84 = zext i1 %83 to i8
  %85 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %84, ptr %85, align 1
  store ptr %53, ptr %MEMORY, align 4
  br label %86

86:                                               ; preds = %49
  %87 = load i32, ptr %NEXT_PC, align 4
  store i32 %87, ptr %PC, align 4
  %88 = add i32 %87, 1
  store i32 %88, ptr %NEXT_PC, align 4
  %89 = load i32, ptr %EBX, align 4
  %90 = load ptr, ptr %MEMORY, align 4
  %91 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %92 = load i32, ptr %91, align 8
  %93 = add i32 %92, -4
  %94 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %95 = load i32, ptr %94, align 8
  %96 = add i32 %93, %95
  %97 = call noundef ptr @__remill_write_memory_32(ptr noundef %90, i32 noundef %96, i32 noundef %89) #2
  store i32 %93, ptr %91, align 8
  store ptr %97, ptr %MEMORY, align 4
  br label %98

98:                                               ; preds = %86
  %99 = load i32, ptr %NEXT_PC, align 4
  store i32 %99, ptr %PC, align 4
  %100 = add i32 %99, 1
  store i32 %100, ptr %NEXT_PC, align 4
  %101 = load i32, ptr %ESI, align 4
  %102 = load ptr, ptr %MEMORY, align 4
  %103 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %104 = load i32, ptr %103, align 8
  %105 = add i32 %104, -4
  %106 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %107 = load i32, ptr %106, align 8
  %108 = add i32 %105, %107
  %109 = call noundef ptr @__remill_write_memory_32(ptr noundef %102, i32 noundef %108, i32 noundef %101) #2
  store i32 %105, ptr %103, align 8
  store ptr %109, ptr %MEMORY, align 4
  br label %110

110:                                              ; preds = %98
  %111 = load i32, ptr %NEXT_PC, align 4
  store i32 %111, ptr %PC, align 4
  %112 = add i32 %111, 2
  store i32 %112, ptr %NEXT_PC, align 4
  %113 = load i32, ptr %ECX, align 4
  %114 = load ptr, ptr %MEMORY, align 4
  store i32 %113, ptr %ESI, align 4
  store ptr %114, ptr %MEMORY, align 4
  br label %115

115:                                              ; preds = %110
  %116 = load i32, ptr %NEXT_PC, align 4
  store i32 %116, ptr %PC, align 4
  %117 = add i32 %116, 1
  store i32 %117, ptr %NEXT_PC, align 4
  %118 = load i32, ptr %EDI, align 4
  %119 = load ptr, ptr %MEMORY, align 4
  %120 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %121 = load i32, ptr %120, align 8
  %122 = add i32 %121, -4
  %123 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %124 = load i32, ptr %123, align 8
  %125 = add i32 %122, %124
  %126 = call noundef ptr @__remill_write_memory_32(ptr noundef %119, i32 noundef %125, i32 noundef %118) #2
  store i32 %122, ptr %120, align 8
  store ptr %126, ptr %MEMORY, align 4
  br label %127

127:                                              ; preds = %115
  %128 = load i32, ptr %NEXT_PC, align 4
  store i32 %128, ptr %PC, align 4
  %129 = add i32 %128, 2
  store i32 %129, ptr %NEXT_PC, align 4
  %130 = load i32, ptr %EDX, align 4
  %131 = load i32, ptr %EDX, align 4
  %132 = load ptr, ptr %MEMORY, align 4
  %133 = and i32 %131, %130
  %134 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %134, align 1
  %135 = trunc i32 %133 to i8
  %136 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %135)
  %137 = and i8 %136, 1
  %138 = xor i8 %137, 1
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %138, ptr %139, align 1
  %140 = icmp eq i32 %133, 0
  %141 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %140, i32 noundef %130, i32 noundef %131, i32 noundef %133) #2
  %142 = zext i1 %141 to i8
  %143 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %142, ptr %143, align 1
  %144 = icmp slt i32 %133, 0
  %145 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %144, i32 noundef %130, i32 noundef %131, i32 noundef %133) #2
  %146 = zext i1 %145 to i8
  %147 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %146, ptr %147, align 1
  %148 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %148, align 1
  %149 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %149, align 1
  %150 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %150, ptr %149, align 1
  store ptr %132, ptr %MEMORY, align 4
  br label %151

151:                                              ; preds = %127
  %152 = load i32, ptr %NEXT_PC, align 4
  store i32 %152, ptr %PC, align 4
  %153 = add i32 %152, 2
  store i32 %153, ptr %NEXT_PC, align 4
  %154 = load i32, ptr %NEXT_PC, align 4
  %155 = add i32 %154, 37
  %156 = load i32, ptr %NEXT_PC, align 4
  %157 = load ptr, ptr %MEMORY, align 4
  %158 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %159 = load i8, ptr %158, align 1
  %160 = icmp ne i8 %159, 0
  %161 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %160) #3
  %162 = zext i1 %161 to i8
  store i8 %162, ptr %BRANCH_TAKEN, align 1
  %163 = select i1 %161, i32 %155, i32 %156
  store i32 %163, ptr %NEXT_PC, align 4
  store ptr %157, ptr %MEMORY, align 4
  %164 = load i8, ptr %BRANCH_TAKEN, align 1
  %165 = icmp eq i8 %164, 1
  br i1 %165, label %166, label %174

166:                                              ; preds = %151
  %167 = load i32, ptr %NEXT_PC, align 4
  store i32 %167, ptr %PC, align 4
  %168 = add i32 %167, 6
  store i32 %168, ptr %NEXT_PC, align 4
  %169 = load i32, ptr %ESI, align 4
  %170 = load i32, ptr %DSBASE, align 4
  %171 = add i32 %169, %170
  %172 = load ptr, ptr %MEMORY, align 4
  %173 = call noundef ptr @__remill_write_memory_32(ptr noundef %172, i32 noundef %171, i32 noundef 0) #2
  store ptr %173, ptr %MEMORY, align 4
  br label %284

174:                                              ; preds = %151
  %175 = load i32, ptr %NEXT_PC, align 4
  store i32 %175, ptr %PC, align 4
  %176 = add i32 %175, 3
  store i32 %176, ptr %NEXT_PC, align 4
  %177 = load i32, ptr %EDX, align 4
  %178 = load i32, ptr %DSBASE, align 4
  %179 = add i32 %177, 40
  %180 = add i32 %179, %178
  %181 = load ptr, ptr %MEMORY, align 4
  %182 = call noundef i32 @__remill_read_memory_32(ptr noundef %181, i32 noundef %180) #2
  store i32 %182, ptr %EAX, align 4
  store ptr %181, ptr %MEMORY, align 4
  br label %183

183:                                              ; preds = %174
  %184 = load i32, ptr %NEXT_PC, align 4
  store i32 %184, ptr %PC, align 4
  %185 = add i32 %184, 2
  store i32 %185, ptr %NEXT_PC, align 4
  %186 = load i32, ptr %ESI, align 4
  %187 = load i32, ptr %DSBASE, align 4
  %188 = add i32 %186, %187
  %189 = load i32, ptr %EAX, align 4
  %190 = load ptr, ptr %MEMORY, align 4
  %191 = call noundef ptr @__remill_write_memory_32(ptr noundef %190, i32 noundef %188, i32 noundef %189) #2
  store ptr %191, ptr %MEMORY, align 4
  br label %192

192:                                              ; preds = %183
  %193 = load i32, ptr %NEXT_PC, align 4
  store i32 %193, ptr %PC, align 4
  %194 = add i32 %193, 3
  store i32 %194, ptr %NEXT_PC, align 4
  %195 = load i32, ptr %EDX, align 4
  %196 = load i32, ptr %DSBASE, align 4
  %197 = add i32 %195, 44
  %198 = add i32 %197, %196
  %199 = load ptr, ptr %MEMORY, align 4
  %200 = call noundef i32 @__remill_read_memory_32(ptr noundef %199, i32 noundef %198) #2
  store i32 %200, ptr %EAX, align 4
  store ptr %199, ptr %MEMORY, align 4
  br label %201

201:                                              ; preds = %192
  %202 = load i32, ptr %NEXT_PC, align 4
  store i32 %202, ptr %PC, align 4
  %203 = add i32 %202, 3
  store i32 %203, ptr %NEXT_PC, align 4
  %204 = load i32, ptr %ESI, align 4
  %205 = load i32, ptr %DSBASE, align 4
  %206 = add i32 %204, 4
  %207 = add i32 %206, %205
  %208 = load i32, ptr %EAX, align 4
  %209 = load ptr, ptr %MEMORY, align 4
  %210 = call noundef ptr @__remill_write_memory_32(ptr noundef %209, i32 noundef %207, i32 noundef %208) #2
  store ptr %210, ptr %MEMORY, align 4
  br label %211

211:                                              ; preds = %201
  %212 = load i32, ptr %NEXT_PC, align 4
  store i32 %212, ptr %PC, align 4
  %213 = add i32 %212, 3
  store i32 %213, ptr %NEXT_PC, align 4
  %214 = load i32, ptr %EDX, align 4
  %215 = load i32, ptr %DSBASE, align 4
  %216 = add i32 %214, 52
  %217 = add i32 %216, %215
  %218 = load ptr, ptr %MEMORY, align 4
  %219 = call noundef i32 @__remill_read_memory_32(ptr noundef %218, i32 noundef %217) #2
  store i32 %219, ptr %EAX, align 4
  store ptr %218, ptr %MEMORY, align 4
  br label %220

220:                                              ; preds = %211
  %221 = load i32, ptr %NEXT_PC, align 4
  store i32 %221, ptr %PC, align 4
  %222 = add i32 %221, 3
  store i32 %222, ptr %NEXT_PC, align 4
  %223 = load i32, ptr %ESI, align 4
  %224 = load i32, ptr %DSBASE, align 4
  %225 = add i32 %223, 8
  %226 = add i32 %225, %224
  %227 = load i32, ptr %EAX, align 4
  %228 = load ptr, ptr %MEMORY, align 4
  %229 = call noundef ptr @__remill_write_memory_32(ptr noundef %228, i32 noundef %226, i32 noundef %227) #2
  store ptr %229, ptr %MEMORY, align 4
  br label %230

230:                                              ; preds = %220
  %231 = load i32, ptr %NEXT_PC, align 4
  store i32 %231, ptr %PC, align 4
  %232 = add i32 %231, 3
  store i32 %232, ptr %NEXT_PC, align 4
  %233 = load i32, ptr %EDX, align 4
  %234 = load i32, ptr %DSBASE, align 4
  %235 = add i32 %233, 56
  %236 = add i32 %235, %234
  %237 = load ptr, ptr %MEMORY, align 4
  %238 = call noundef i32 @__remill_read_memory_32(ptr noundef %237, i32 noundef %236) #2
  store i32 %238, ptr %EAX, align 4
  store ptr %237, ptr %MEMORY, align 4
  br label %239

239:                                              ; preds = %230
  %240 = load i32, ptr %NEXT_PC, align 4
  store i32 %240, ptr %PC, align 4
  %241 = add i32 %240, 3
  store i32 %241, ptr %NEXT_PC, align 4
  %242 = load i32, ptr %ESI, align 4
  %243 = load i32, ptr %DSBASE, align 4
  %244 = add i32 %242, 12
  %245 = add i32 %244, %243
  %246 = load i32, ptr %EAX, align 4
  %247 = load ptr, ptr %MEMORY, align 4
  %248 = call noundef ptr @__remill_write_memory_32(ptr noundef %247, i32 noundef %245, i32 noundef %246) #2
  store ptr %248, ptr %MEMORY, align 4
  br label %249

249:                                              ; preds = %239
  %250 = load i32, ptr %NEXT_PC, align 4
  store i32 %250, ptr %PC, align 4
  %251 = add i32 %250, 6
  store i32 %251, ptr %NEXT_PC, align 4
  %252 = load i32, ptr %EDX, align 4
  %253 = load i32, ptr %DSBASE, align 4
  %254 = add i32 %252, 828
  %255 = add i32 %254, %253
  %256 = load ptr, ptr %MEMORY, align 4
  %257 = call noundef i32 @__remill_read_memory_32(ptr noundef %256, i32 noundef %255) #2
  store i32 %257, ptr %EAX, align 4
  store ptr %256, ptr %MEMORY, align 4
  br label %258

258:                                              ; preds = %249
  %259 = load i32, ptr %NEXT_PC, align 4
  store i32 %259, ptr %PC, align 4
  %260 = add i32 %259, 6
  store i32 %260, ptr %NEXT_PC, align 4
  %261 = load i32, ptr %EDX, align 4
  %262 = load i32, ptr %DSBASE, align 4
  %263 = add i32 %261, 832
  %264 = add i32 %263, %262
  %265 = load ptr, ptr %MEMORY, align 4
  %266 = call noundef i32 @__remill_read_memory_32(ptr noundef %265, i32 noundef %264) #2
  store i32 %266, ptr %ECX, align 4
  store ptr %265, ptr %MEMORY, align 4
  br label %267

267:                                              ; preds = %258
  %268 = load i32, ptr %NEXT_PC, align 4
  store i32 %268, ptr %PC, align 4
  %269 = add i32 %268, 2
  store i32 %269, ptr %NEXT_PC, align 4
  %270 = load i32, ptr %NEXT_PC, align 4
  %271 = add i32 %270, 38
  %272 = load ptr, ptr %MEMORY, align 4
  %273 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %271, ptr %273, align 8
  store i32 %271, ptr %NEXT_PC, align 4
  store ptr %272, ptr %MEMORY, align 4
  br label %274

274:                                              ; preds = %318, %267
  %275 = load i32, ptr %NEXT_PC, align 4
  store i32 %275, ptr %PC, align 4
  %276 = add i32 %275, 4
  store i32 %276, ptr %NEXT_PC, align 4
  %277 = load i32, ptr %ESP, align 4
  %278 = load i32, ptr %SSBASE, align 4
  %279 = add i32 %277, 20
  %280 = add i32 %279, %278
  %281 = load i32, ptr %ECX, align 4
  %282 = load ptr, ptr %MEMORY, align 4
  %283 = call noundef ptr @__remill_write_memory_32(ptr noundef %282, i32 noundef %280, i32 noundef %281) #2
  store ptr %283, ptr %MEMORY, align 4
  br label %325

284:                                              ; preds = %166
  %285 = load i32, ptr %NEXT_PC, align 4
  store i32 %285, ptr %PC, align 4
  %286 = add i32 %285, 7
  store i32 %286, ptr %NEXT_PC, align 4
  %287 = load i32, ptr %ESI, align 4
  %288 = load i32, ptr %DSBASE, align 4
  %289 = add i32 %287, 4
  %290 = add i32 %289, %288
  %291 = load ptr, ptr %MEMORY, align 4
  %292 = call noundef ptr @__remill_write_memory_32(ptr noundef %291, i32 noundef %290, i32 noundef 0) #2
  store ptr %292, ptr %MEMORY, align 4
  br label %293

293:                                              ; preds = %284
  %294 = load i32, ptr %NEXT_PC, align 4
  store i32 %294, ptr %PC, align 4
  %295 = add i32 %294, 7
  store i32 %295, ptr %NEXT_PC, align 4
  %296 = load i32, ptr %ESI, align 4
  %297 = load i32, ptr %DSBASE, align 4
  %298 = add i32 %296, 8
  %299 = add i32 %298, %297
  %300 = load ptr, ptr %MEMORY, align 4
  %301 = call noundef ptr @__remill_write_memory_32(ptr noundef %300, i32 noundef %299, i32 noundef 0) #2
  store ptr %301, ptr %MEMORY, align 4
  br label %302

302:                                              ; preds = %293
  %303 = load i32, ptr %NEXT_PC, align 4
  store i32 %303, ptr %PC, align 4
  %304 = add i32 %303, 7
  store i32 %304, ptr %NEXT_PC, align 4
  %305 = load i32, ptr %ESI, align 4
  %306 = load i32, ptr %DSBASE, align 4
  %307 = add i32 %305, 12
  %308 = add i32 %307, %306
  %309 = load ptr, ptr %MEMORY, align 4
  %310 = call noundef ptr @__remill_write_memory_32(ptr noundef %309, i32 noundef %308, i32 noundef 0) #2
  store ptr %310, ptr %MEMORY, align 4
  br label %311

311:                                              ; preds = %302
  %312 = load i32, ptr %NEXT_PC, align 4
  store i32 %312, ptr %PC, align 4
  %313 = add i32 %312, 5
  store i32 %313, ptr %NEXT_PC, align 4
  %314 = load i32, ptr %DSBASE, align 4
  %315 = add i32 13244152, %314
  %316 = load ptr, ptr %MEMORY, align 4
  %317 = call noundef i32 @__remill_read_memory_32(ptr noundef %316, i32 noundef %315) #2
  store i32 %317, ptr %EAX, align 4
  store ptr %316, ptr %MEMORY, align 4
  br label %318

318:                                              ; preds = %311
  %319 = load i32, ptr %NEXT_PC, align 4
  store i32 %319, ptr %PC, align 4
  %320 = add i32 %319, 6
  store i32 %320, ptr %NEXT_PC, align 4
  %321 = load i32, ptr %DSBASE, align 4
  %322 = add i32 13244156, %321
  %323 = load ptr, ptr %MEMORY, align 4
  %324 = call noundef i32 @__remill_read_memory_32(ptr noundef %323, i32 noundef %322) #2
  store i32 %324, ptr %ECX, align 4
  store ptr %323, ptr %MEMORY, align 4
  br label %274

325:                                              ; preds = %274
  %326 = load i32, ptr %NEXT_PC, align 4
  store i32 %326, ptr %PC, align 4
  %327 = add i32 %326, 4
  store i32 %327, ptr %NEXT_PC, align 4
  %328 = load i32, ptr %ESP, align 4
  %329 = add i32 %328, 16
  %330 = load ptr, ptr %MEMORY, align 4
  store i32 %329, ptr %ECX, align 4
  store ptr %330, ptr %MEMORY, align 4
  br label %331

331:                                              ; preds = %325
  %332 = load i32, ptr %NEXT_PC, align 4
  store i32 %332, ptr %PC, align 4
  %333 = add i32 %332, 4
  store i32 %333, ptr %NEXT_PC, align 4
  %334 = load i32, ptr %ESP, align 4
  %335 = load i32, ptr %SSBASE, align 4
  %336 = add i32 %334, 16
  %337 = add i32 %336, %335
  %338 = load i32, ptr %EAX, align 4
  %339 = load ptr, ptr %MEMORY, align 4
  %340 = call noundef ptr @__remill_write_memory_32(ptr noundef %339, i32 noundef %337, i32 noundef %338) #2
  store ptr %340, ptr %MEMORY, align 4
  br label %341

341:                                              ; preds = %331
  %342 = load i32, ptr %NEXT_PC, align 4
  store i32 %342, ptr %PC, align 4
  %343 = add i32 %342, 2
  store i32 %343, ptr %NEXT_PC, align 4
  %344 = load i32, ptr %ECX, align 4
  %345 = load i32, ptr %DSBASE, align 4
  %346 = add i32 %344, %345
  %347 = load ptr, ptr %MEMORY, align 4
  %348 = call noundef i32 @__remill_read_memory_32(ptr noundef %347, i32 noundef %346) #2
  store i32 %348, ptr %EAX, align 4
  store ptr %347, ptr %MEMORY, align 4
  br label %349

349:                                              ; preds = %341
  %350 = load i32, ptr %NEXT_PC, align 4
  store i32 %350, ptr %PC, align 4
  %351 = add i32 %350, 3
  store i32 %351, ptr %NEXT_PC, align 4
  %352 = load i32, ptr %ECX, align 4
  %353 = load i32, ptr %DSBASE, align 4
  %354 = add i32 %352, 4
  %355 = add i32 %354, %353
  %356 = load ptr, ptr %MEMORY, align 4
  %357 = call noundef i32 @__remill_read_memory_32(ptr noundef %356, i32 noundef %355) #2
  store i32 %357, ptr %ECX, align 4
  store ptr %356, ptr %MEMORY, align 4
  br label %358

358:                                              ; preds = %349
  %359 = load i32, ptr %NEXT_PC, align 4
  store i32 %359, ptr %PC, align 4
  %360 = add i32 %359, 3
  store i32 %360, ptr %NEXT_PC, align 4
  %361 = load i32, ptr %ESI, align 4
  %362 = load i32, ptr %DSBASE, align 4
  %363 = add i32 %361, 16
  %364 = add i32 %363, %362
  %365 = load i32, ptr %EAX, align 4
  %366 = load ptr, ptr %MEMORY, align 4
  %367 = call noundef ptr @__remill_write_memory_32(ptr noundef %366, i32 noundef %364, i32 noundef %365) #2
  store ptr %367, ptr %MEMORY, align 4
  br label %368

368:                                              ; preds = %358
  %369 = load i32, ptr %NEXT_PC, align 4
  store i32 %369, ptr %PC, align 4
  %370 = add i32 %369, 3
  store i32 %370, ptr %NEXT_PC, align 4
  %371 = load i32, ptr %ESI, align 4
  %372 = load i32, ptr %DSBASE, align 4
  %373 = add i32 %371, 20
  %374 = add i32 %373, %372
  %375 = load i32, ptr %ECX, align 4
  %376 = load ptr, ptr %MEMORY, align 4
  %377 = call noundef ptr @__remill_write_memory_32(ptr noundef %376, i32 noundef %374, i32 noundef %375) #2
  store ptr %377, ptr %MEMORY, align 4
  br label %378

378:                                              ; preds = %368
  %379 = load i32, ptr %NEXT_PC, align 4
  store i32 %379, ptr %PC, align 4
  %380 = add i32 %379, 2
  store i32 %380, ptr %NEXT_PC, align 4
  %381 = load i32, ptr %EDX, align 4
  %382 = load i32, ptr %EDX, align 4
  %383 = load ptr, ptr %MEMORY, align 4
  %384 = and i32 %382, %381
  %385 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %385, align 1
  %386 = trunc i32 %384 to i8
  %387 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %386)
  %388 = and i8 %387, 1
  %389 = xor i8 %388, 1
  %390 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %389, ptr %390, align 1
  %391 = icmp eq i32 %384, 0
  %392 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %391, i32 noundef %381, i32 noundef %382, i32 noundef %384) #2
  %393 = zext i1 %392 to i8
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %393, ptr %394, align 1
  %395 = icmp slt i32 %384, 0
  %396 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %395, i32 noundef %381, i32 noundef %382, i32 noundef %384) #2
  %397 = zext i1 %396 to i8
  %398 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %397, ptr %398, align 1
  %399 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %399, align 1
  %400 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %400, align 1
  %401 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %401, ptr %400, align 1
  store ptr %383, ptr %MEMORY, align 4
  br label %402

402:                                              ; preds = %378
  %403 = load i32, ptr %NEXT_PC, align 4
  store i32 %403, ptr %PC, align 4
  %404 = add i32 %403, 2
  store i32 %404, ptr %NEXT_PC, align 4
  %405 = load i32, ptr %NEXT_PC, align 4
  %406 = add i32 %405, 14
  %407 = load i32, ptr %NEXT_PC, align 4
  %408 = load ptr, ptr %MEMORY, align 4
  %409 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %410 = load i8, ptr %409, align 1
  %411 = icmp ne i8 %410, 0
  %412 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %411) #3
  %413 = zext i1 %412 to i8
  store i8 %413, ptr %BRANCH_TAKEN, align 1
  %414 = select i1 %412, i32 %406, i32 %407
  store i32 %414, ptr %NEXT_PC, align 4
  store ptr %408, ptr %MEMORY, align 4
  %415 = load i8, ptr %BRANCH_TAKEN, align 1
  %416 = icmp eq i8 %415, 1
  br i1 %416, label %417, label %424

417:                                              ; preds = %402
  %418 = load i32, ptr %NEXT_PC, align 4
  store i32 %418, ptr %PC, align 4
  %419 = add i32 %418, 5
  store i32 %419, ptr %NEXT_PC, align 4
  %420 = load i32, ptr %DSBASE, align 4
  %421 = add i32 13244152, %420
  %422 = load ptr, ptr %MEMORY, align 4
  %423 = call noundef i32 @__remill_read_memory_32(ptr noundef %422, i32 noundef %421) #2
  store i32 %423, ptr %EAX, align 4
  store ptr %422, ptr %MEMORY, align 4
  br label %459

424:                                              ; preds = %402
  %425 = load i32, ptr %NEXT_PC, align 4
  store i32 %425, ptr %PC, align 4
  %426 = add i32 %425, 6
  store i32 %426, ptr %NEXT_PC, align 4
  %427 = load i32, ptr %EDX, align 4
  %428 = load i32, ptr %DSBASE, align 4
  %429 = add i32 %427, 864
  %430 = add i32 %429, %428
  %431 = load ptr, ptr %MEMORY, align 4
  %432 = call noundef i32 @__remill_read_memory_32(ptr noundef %431, i32 noundef %430) #2
  store i32 %432, ptr %EAX, align 4
  store ptr %431, ptr %MEMORY, align 4
  br label %433

433:                                              ; preds = %424
  %434 = load i32, ptr %NEXT_PC, align 4
  store i32 %434, ptr %PC, align 4
  %435 = add i32 %434, 6
  store i32 %435, ptr %NEXT_PC, align 4
  %436 = load i32, ptr %EDX, align 4
  %437 = load i32, ptr %DSBASE, align 4
  %438 = add i32 %436, 868
  %439 = add i32 %438, %437
  %440 = load ptr, ptr %MEMORY, align 4
  %441 = call noundef i32 @__remill_read_memory_32(ptr noundef %440, i32 noundef %439) #2
  store i32 %441, ptr %ECX, align 4
  store ptr %440, ptr %MEMORY, align 4
  br label %442

442:                                              ; preds = %433
  %443 = load i32, ptr %NEXT_PC, align 4
  store i32 %443, ptr %PC, align 4
  %444 = add i32 %443, 2
  store i32 %444, ptr %NEXT_PC, align 4
  %445 = load i32, ptr %NEXT_PC, align 4
  %446 = add i32 %445, 11
  %447 = load ptr, ptr %MEMORY, align 4
  %448 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %446, ptr %448, align 8
  store i32 %446, ptr %NEXT_PC, align 4
  store ptr %447, ptr %MEMORY, align 4
  br label %449

449:                                              ; preds = %459, %442
  %450 = load i32, ptr %NEXT_PC, align 4
  store i32 %450, ptr %PC, align 4
  %451 = add i32 %450, 4
  store i32 %451, ptr %NEXT_PC, align 4
  %452 = load i32, ptr %ESP, align 4
  %453 = load i32, ptr %SSBASE, align 4
  %454 = add i32 %452, 20
  %455 = add i32 %454, %453
  %456 = load i32, ptr %ECX, align 4
  %457 = load ptr, ptr %MEMORY, align 4
  %458 = call noundef ptr @__remill_write_memory_32(ptr noundef %457, i32 noundef %455, i32 noundef %456) #2
  store ptr %458, ptr %MEMORY, align 4
  br label %466

459:                                              ; preds = %417
  %460 = load i32, ptr %NEXT_PC, align 4
  store i32 %460, ptr %PC, align 4
  %461 = add i32 %460, 6
  store i32 %461, ptr %NEXT_PC, align 4
  %462 = load i32, ptr %DSBASE, align 4
  %463 = add i32 13244156, %462
  %464 = load ptr, ptr %MEMORY, align 4
  %465 = call noundef i32 @__remill_read_memory_32(ptr noundef %464, i32 noundef %463) #2
  store i32 %465, ptr %ECX, align 4
  store ptr %464, ptr %MEMORY, align 4
  br label %449

466:                                              ; preds = %449
  %467 = load i32, ptr %NEXT_PC, align 4
  store i32 %467, ptr %PC, align 4
  %468 = add i32 %467, 4
  store i32 %468, ptr %NEXT_PC, align 4
  %469 = load i32, ptr %ESP, align 4
  %470 = add i32 %469, 16
  %471 = load ptr, ptr %MEMORY, align 4
  store i32 %470, ptr %ECX, align 4
  store ptr %471, ptr %MEMORY, align 4
  br label %472

472:                                              ; preds = %466
  %473 = load i32, ptr %NEXT_PC, align 4
  store i32 %473, ptr %PC, align 4
  %474 = add i32 %473, 4
  store i32 %474, ptr %NEXT_PC, align 4
  %475 = load i32, ptr %ESP, align 4
  %476 = load i32, ptr %SSBASE, align 4
  %477 = add i32 %475, 16
  %478 = add i32 %477, %476
  %479 = load i32, ptr %EAX, align 4
  %480 = load ptr, ptr %MEMORY, align 4
  %481 = call noundef ptr @__remill_write_memory_32(ptr noundef %480, i32 noundef %478, i32 noundef %479) #2
  store ptr %481, ptr %MEMORY, align 4
  br label %482

482:                                              ; preds = %472
  %483 = load i32, ptr %NEXT_PC, align 4
  store i32 %483, ptr %PC, align 4
  %484 = add i32 %483, 2
  store i32 %484, ptr %NEXT_PC, align 4
  %485 = load i32, ptr %ECX, align 4
  %486 = load i32, ptr %DSBASE, align 4
  %487 = add i32 %485, %486
  %488 = load ptr, ptr %MEMORY, align 4
  %489 = call noundef i32 @__remill_read_memory_32(ptr noundef %488, i32 noundef %487) #2
  store i32 %489, ptr %EAX, align 4
  store ptr %488, ptr %MEMORY, align 4
  br label %490

490:                                              ; preds = %482
  %491 = load i32, ptr %NEXT_PC, align 4
  store i32 %491, ptr %PC, align 4
  %492 = add i32 %491, 3
  store i32 %492, ptr %NEXT_PC, align 4
  %493 = load i32, ptr %ECX, align 4
  %494 = load i32, ptr %DSBASE, align 4
  %495 = add i32 %493, 4
  %496 = add i32 %495, %494
  %497 = load ptr, ptr %MEMORY, align 4
  %498 = call noundef i32 @__remill_read_memory_32(ptr noundef %497, i32 noundef %496) #2
  store i32 %498, ptr %ECX, align 4
  store ptr %497, ptr %MEMORY, align 4
  br label %499

499:                                              ; preds = %490
  %500 = load i32, ptr %NEXT_PC, align 4
  store i32 %500, ptr %PC, align 4
  %501 = add i32 %500, 3
  store i32 %501, ptr %NEXT_PC, align 4
  %502 = load i32, ptr %ESI, align 4
  %503 = load i32, ptr %DSBASE, align 4
  %504 = add i32 %502, 24
  %505 = add i32 %504, %503
  %506 = load i32, ptr %EAX, align 4
  %507 = load ptr, ptr %MEMORY, align 4
  %508 = call noundef ptr @__remill_write_memory_32(ptr noundef %507, i32 noundef %505, i32 noundef %506) #2
  store ptr %508, ptr %MEMORY, align 4
  br label %509

509:                                              ; preds = %499
  %510 = load i32, ptr %NEXT_PC, align 4
  store i32 %510, ptr %PC, align 4
  %511 = add i32 %510, 3
  store i32 %511, ptr %NEXT_PC, align 4
  %512 = load i32, ptr %ESI, align 4
  %513 = load i32, ptr %DSBASE, align 4
  %514 = add i32 %512, 28
  %515 = add i32 %514, %513
  %516 = load i32, ptr %ECX, align 4
  %517 = load ptr, ptr %MEMORY, align 4
  %518 = call noundef ptr @__remill_write_memory_32(ptr noundef %517, i32 noundef %515, i32 noundef %516) #2
  store ptr %518, ptr %MEMORY, align 4
  br label %519

519:                                              ; preds = %509
  %520 = load i32, ptr %NEXT_PC, align 4
  store i32 %520, ptr %PC, align 4
  %521 = add i32 %520, 2
  store i32 %521, ptr %NEXT_PC, align 4
  %522 = load i32, ptr %EDX, align 4
  %523 = load i32, ptr %EDX, align 4
  %524 = load ptr, ptr %MEMORY, align 4
  %525 = and i32 %523, %522
  %526 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %526, align 1
  %527 = trunc i32 %525 to i8
  %528 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %527)
  %529 = and i8 %528, 1
  %530 = xor i8 %529, 1
  %531 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %530, ptr %531, align 1
  %532 = icmp eq i32 %525, 0
  %533 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %532, i32 noundef %522, i32 noundef %523, i32 noundef %525) #2
  %534 = zext i1 %533 to i8
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %534, ptr %535, align 1
  %536 = icmp slt i32 %525, 0
  %537 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %536, i32 noundef %522, i32 noundef %523, i32 noundef %525) #2
  %538 = zext i1 %537 to i8
  %539 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %538, ptr %539, align 1
  %540 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %540, align 1
  %541 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %541, align 1
  %542 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %542, ptr %541, align 1
  store ptr %524, ptr %MEMORY, align 4
  br label %543

543:                                              ; preds = %519
  %544 = load i32, ptr %NEXT_PC, align 4
  store i32 %544, ptr %PC, align 4
  %545 = add i32 %544, 2
  store i32 %545, ptr %NEXT_PC, align 4
  %546 = load i32, ptr %NEXT_PC, align 4
  %547 = add i32 %546, 23
  %548 = load i32, ptr %NEXT_PC, align 4
  %549 = load ptr, ptr %MEMORY, align 4
  %550 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %551 = load i8, ptr %550, align 1
  %552 = icmp ne i8 %551, 0
  %553 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %552) #3
  %554 = zext i1 %553 to i8
  store i8 %554, ptr %BRANCH_TAKEN, align 1
  %555 = select i1 %553, i32 %547, i32 %548
  store i32 %555, ptr %NEXT_PC, align 4
  store ptr %549, ptr %MEMORY, align 4
  %556 = load i8, ptr %BRANCH_TAKEN, align 1
  %557 = icmp eq i8 %556, 1
  br i1 %557, label %558, label %582

558:                                              ; preds = %633, %543
  %559 = load i32, ptr %NEXT_PC, align 4
  store i32 %559, ptr %PC, align 4
  %560 = add i32 %559, 2
  store i32 %560, ptr %NEXT_PC, align 4
  %561 = load i32, ptr %EDI, align 4
  %562 = load i32, ptr %EDI, align 4
  %563 = load ptr, ptr %MEMORY, align 4
  %564 = xor i32 %562, %561
  store i32 %564, ptr %EDI, align 4
  %565 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %565, align 1
  %566 = trunc i32 %564 to i8
  %567 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %566)
  %568 = and i8 %567, 1
  %569 = xor i8 %568, 1
  %570 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %569, ptr %570, align 1
  %571 = icmp eq i32 %561, %562
  %572 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %571, i32 noundef %561, i32 noundef %562, i32 noundef %564) #2
  %573 = zext i1 %572 to i8
  %574 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %573, ptr %574, align 1
  %575 = icmp slt i32 %564, 0
  %576 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %575, i32 noundef %561, i32 noundef %562, i32 noundef %564) #2
  %577 = zext i1 %576 to i8
  %578 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %577, ptr %578, align 1
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %579, align 1
  %580 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %580, align 1
  %581 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %581, ptr %580, align 1
  store ptr %563, ptr %MEMORY, align 4
  br label %668

582:                                              ; preds = %543
  %583 = load i32, ptr %NEXT_PC, align 4
  store i32 %583, ptr %PC, align 4
  %584 = add i32 %583, 6
  store i32 %584, ptr %NEXT_PC, align 4
  %585 = load i32, ptr %EDX, align 4
  %586 = load i32, ptr %DSBASE, align 4
  %587 = add i32 %585, 360
  %588 = add i32 %587, %586
  %589 = load ptr, ptr %MEMORY, align 4
  %590 = call noundef i32 @__remill_read_memory_32(ptr noundef %589, i32 noundef %588) #2
  store i32 %590, ptr %EAX, align 4
  store ptr %589, ptr %MEMORY, align 4
  br label %591

591:                                              ; preds = %582
  %592 = load i32, ptr %NEXT_PC, align 4
  store i32 %592, ptr %PC, align 4
  %593 = add i32 %592, 5
  store i32 %593, ptr %NEXT_PC, align 4
  %594 = load i32, ptr %EAX, align 4
  %595 = load ptr, ptr %MEMORY, align 4
  %596 = and i32 256, %594
  store i32 %596, ptr %EAX, align 4
  %597 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %597, align 1
  %598 = trunc i32 %596 to i8
  %599 = and i8 %598, 1
  %600 = xor i8 %599, 1
  %601 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %600, ptr %601, align 1
  %602 = icmp eq i32 %596, 0
  %603 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %602, i32 noundef %594, i32 noundef 256, i32 noundef %596) #2
  %604 = zext i1 %603 to i8
  %605 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %604, ptr %605, align 1
  %606 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %594, i32 noundef 256, i32 noundef %596) #2
  %607 = zext i1 %606 to i8
  %608 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %607, ptr %608, align 1
  %609 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %609, align 1
  %610 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %610, align 1
  store ptr %595, ptr %MEMORY, align 4
  br label %611

611:                                              ; preds = %591
  %612 = load i32, ptr %NEXT_PC, align 4
  store i32 %612, ptr %PC, align 4
  %613 = add i32 %612, 3
  store i32 %613, ptr %NEXT_PC, align 4
  %614 = load i32, ptr %EAX, align 4
  %615 = load ptr, ptr %MEMORY, align 4
  store i32 %614, ptr %EAX, align 4
  %616 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %616, align 1
  %617 = trunc i32 %614 to i8
  %618 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %617)
  %619 = and i8 %618, 1
  %620 = xor i8 %619, 1
  %621 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %620, ptr %621, align 1
  %622 = icmp eq i32 %614, 0
  %623 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %622, i32 noundef %614, i32 noundef 0, i32 noundef %614) #2
  %624 = zext i1 %623 to i8
  %625 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %624, ptr %625, align 1
  %626 = icmp slt i32 %614, 0
  %627 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %626, i32 noundef %614, i32 noundef 0, i32 noundef %614) #2
  %628 = zext i1 %627 to i8
  %629 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %628, ptr %629, align 1
  %630 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %630, align 1
  %631 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %631, align 1
  %632 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %632, ptr %631, align 1
  store ptr %615, ptr %MEMORY, align 4
  br label %633

633:                                              ; preds = %611
  %634 = load i32, ptr %NEXT_PC, align 4
  store i32 %634, ptr %PC, align 4
  %635 = add i32 %634, 2
  store i32 %635, ptr %NEXT_PC, align 4
  %636 = load i32, ptr %NEXT_PC, align 4
  %637 = add i32 %636, 7
  %638 = load i32, ptr %NEXT_PC, align 4
  %639 = load ptr, ptr %MEMORY, align 4
  %640 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %641 = load i8, ptr %640, align 1
  %642 = icmp ne i8 %641, 0
  %643 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %642) #3
  %644 = zext i1 %643 to i8
  store i8 %644, ptr %BRANCH_TAKEN, align 1
  %645 = select i1 %643, i32 %637, i32 %638
  store i32 %645, ptr %NEXT_PC, align 4
  store ptr %639, ptr %MEMORY, align 4
  %646 = load i8, ptr %BRANCH_TAKEN, align 1
  %647 = icmp eq i8 %646, 1
  br i1 %647, label %558, label %648

648:                                              ; preds = %633
  %649 = load i32, ptr %NEXT_PC, align 4
  store i32 %649, ptr %PC, align 4
  %650 = add i32 %649, 5
  store i32 %650, ptr %NEXT_PC, align 4
  %651 = load ptr, ptr %MEMORY, align 4
  store i32 1, ptr %EDI, align 4
  store ptr %651, ptr %MEMORY, align 4
  br label %652

652:                                              ; preds = %648
  %653 = load i32, ptr %NEXT_PC, align 4
  store i32 %653, ptr %PC, align 4
  %654 = add i32 %653, 2
  store i32 %654, ptr %NEXT_PC, align 4
  %655 = load i32, ptr %NEXT_PC, align 4
  %656 = add i32 %655, 6
  %657 = load ptr, ptr %MEMORY, align 4
  %658 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %656, ptr %658, align 8
  store i32 %656, ptr %NEXT_PC, align 4
  store ptr %657, ptr %MEMORY, align 4
  br label %659

659:                                              ; preds = %692, %652
  %660 = load i32, ptr %NEXT_PC, align 4
  store i32 %660, ptr %PC, align 4
  %661 = add i32 %660, 6
  store i32 %661, ptr %NEXT_PC, align 4
  %662 = load i32, ptr %EDX, align 4
  %663 = load i32, ptr %DSBASE, align 4
  %664 = add i32 %662, 360
  %665 = add i32 %664, %663
  %666 = load ptr, ptr %MEMORY, align 4
  %667 = call noundef i32 @__remill_read_memory_32(ptr noundef %666, i32 noundef %665) #2
  store i32 %667, ptr %EAX, align 4
  store ptr %666, ptr %MEMORY, align 4
  br label %731

668:                                              ; preds = %558
  %669 = load i32, ptr %NEXT_PC, align 4
  store i32 %669, ptr %PC, align 4
  %670 = add i32 %669, 2
  store i32 %670, ptr %NEXT_PC, align 4
  %671 = load i32, ptr %EDX, align 4
  %672 = load i32, ptr %EDX, align 4
  %673 = load ptr, ptr %MEMORY, align 4
  %674 = and i32 %672, %671
  %675 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %675, align 1
  %676 = trunc i32 %674 to i8
  %677 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %676)
  %678 = and i8 %677, 1
  %679 = xor i8 %678, 1
  %680 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %679, ptr %680, align 1
  %681 = icmp eq i32 %674, 0
  %682 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %681, i32 noundef %671, i32 noundef %672, i32 noundef %674) #2
  %683 = zext i1 %682 to i8
  %684 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %683, ptr %684, align 1
  %685 = icmp slt i32 %674, 0
  %686 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %685, i32 noundef %671, i32 noundef %672, i32 noundef %674) #2
  %687 = zext i1 %686 to i8
  %688 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %687, ptr %688, align 1
  %689 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %689, align 1
  %690 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %690, align 1
  %691 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %691, ptr %690, align 1
  store ptr %673, ptr %MEMORY, align 4
  br label %692

692:                                              ; preds = %668
  %693 = load i32, ptr %NEXT_PC, align 4
  store i32 %693, ptr %PC, align 4
  %694 = add i32 %693, 2
  store i32 %694, ptr %NEXT_PC, align 4
  %695 = load i32, ptr %NEXT_PC, align 4
  %696 = add i32 %695, 23
  %697 = load i32, ptr %NEXT_PC, align 4
  %698 = load ptr, ptr %MEMORY, align 4
  %699 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %700 = load i8, ptr %699, align 1
  %701 = icmp ne i8 %700, 0
  %702 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %701) #3
  %703 = zext i1 %702 to i8
  store i8 %703, ptr %BRANCH_TAKEN, align 1
  %704 = select i1 %702, i32 %696, i32 %697
  store i32 %704, ptr %NEXT_PC, align 4
  store ptr %698, ptr %MEMORY, align 4
  %705 = load i8, ptr %BRANCH_TAKEN, align 1
  %706 = icmp eq i8 %705, 1
  br i1 %706, label %707, label %659

707:                                              ; preds = %692
  %708 = load i32, ptr %NEXT_PC, align 4
  store i32 %708, ptr %PC, align 4
  %709 = add i32 %708, 2
  store i32 %709, ptr %NEXT_PC, align 4
  %710 = load i32, ptr %EDI, align 4
  %711 = load i32, ptr %EDI, align 4
  %712 = load ptr, ptr %MEMORY, align 4
  %713 = xor i32 %711, %710
  store i32 %713, ptr %EDI, align 4
  %714 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %714, align 1
  %715 = trunc i32 %713 to i8
  %716 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %715)
  %717 = and i8 %716, 1
  %718 = xor i8 %717, 1
  %719 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %718, ptr %719, align 1
  %720 = icmp eq i32 %710, %711
  %721 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %720, i32 noundef %710, i32 noundef %711, i32 noundef %713) #2
  %722 = zext i1 %721 to i8
  %723 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %722, ptr %723, align 1
  %724 = icmp slt i32 %713, 0
  %725 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %724, i32 noundef %710, i32 noundef %711, i32 noundef %713) #2
  %726 = zext i1 %725 to i8
  %727 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %726, ptr %727, align 1
  %728 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %728, align 1
  %729 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %729, align 1
  %730 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %730, ptr %729, align 1
  store ptr %712, ptr %MEMORY, align 4
  br label %788

731:                                              ; preds = %659
  %732 = load i32, ptr %NEXT_PC, align 4
  store i32 %732, ptr %PC, align 4
  %733 = add i32 %732, 5
  store i32 %733, ptr %NEXT_PC, align 4
  %734 = load i32, ptr %EAX, align 4
  %735 = load ptr, ptr %MEMORY, align 4
  %736 = and i32 536870912, %734
  store i32 %736, ptr %EAX, align 4
  %737 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %737, align 1
  %738 = trunc i32 %736 to i8
  %739 = and i8 %738, 1
  %740 = xor i8 %739, 1
  %741 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %740, ptr %741, align 1
  %742 = icmp eq i32 %736, 0
  %743 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %742, i32 noundef %734, i32 noundef 536870912, i32 noundef %736) #2
  %744 = zext i1 %743 to i8
  %745 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %744, ptr %745, align 1
  %746 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %734, i32 noundef 536870912, i32 noundef %736) #2
  %747 = zext i1 %746 to i8
  %748 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %747, ptr %748, align 1
  %749 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %749, align 1
  %750 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %750, align 1
  store ptr %735, ptr %MEMORY, align 4
  br label %751

751:                                              ; preds = %731
  %752 = load i32, ptr %NEXT_PC, align 4
  store i32 %752, ptr %PC, align 4
  %753 = add i32 %752, 3
  store i32 %753, ptr %NEXT_PC, align 4
  %754 = load i32, ptr %EAX, align 4
  %755 = load ptr, ptr %MEMORY, align 4
  store i32 %754, ptr %EAX, align 4
  %756 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %756, align 1
  %757 = trunc i32 %754 to i8
  %758 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %757)
  %759 = and i8 %758, 1
  %760 = xor i8 %759, 1
  %761 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %760, ptr %761, align 1
  %762 = icmp eq i32 %754, 0
  %763 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %762, i32 noundef %754, i32 noundef 0, i32 noundef %754) #2
  %764 = zext i1 %763 to i8
  %765 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %764, ptr %765, align 1
  %766 = icmp slt i32 %754, 0
  %767 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %766, i32 noundef %754, i32 noundef 0, i32 noundef %754) #2
  %768 = zext i1 %767 to i8
  %769 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %768, ptr %769, align 1
  %770 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %770, align 1
  %771 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %771, align 1
  %772 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %772, ptr %771, align 1
  store ptr %755, ptr %MEMORY, align 4
  br label %773

773:                                              ; preds = %751
  %774 = load i32, ptr %NEXT_PC, align 4
  store i32 %774, ptr %PC, align 4
  %775 = add i32 %774, 2
  store i32 %775, ptr %NEXT_PC, align 4
  %776 = load i32, ptr %NEXT_PC, align 4
  %777 = add i32 %776, 9
  %778 = load i32, ptr %NEXT_PC, align 4
  %779 = load ptr, ptr %MEMORY, align 4
  %780 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %781 = load i8, ptr %780, align 1
  %782 = icmp ne i8 %781, 0
  %783 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %782) #3
  %784 = zext i1 %783 to i8
  store i8 %784, ptr %BRANCH_TAKEN, align 1
  %785 = select i1 %783, i32 %777, i32 %778
  store i32 %785, ptr %NEXT_PC, align 4
  store ptr %779, ptr %MEMORY, align 4
  %786 = load i8, ptr %BRANCH_TAKEN, align 1
  %787 = icmp eq i8 %786, 1
  br i1 %787, label %788, label %812

788:                                              ; preds = %773, %707
  %789 = load i32, ptr %NEXT_PC, align 4
  store i32 %789, ptr %PC, align 4
  %790 = add i32 %789, 2
  store i32 %790, ptr %NEXT_PC, align 4
  %791 = load i32, ptr %EBX, align 4
  %792 = load i32, ptr %EBX, align 4
  %793 = load ptr, ptr %MEMORY, align 4
  %794 = xor i32 %792, %791
  store i32 %794, ptr %EBX, align 4
  %795 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %795, align 1
  %796 = trunc i32 %794 to i8
  %797 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %796)
  %798 = and i8 %797, 1
  %799 = xor i8 %798, 1
  %800 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %799, ptr %800, align 1
  %801 = icmp eq i32 %791, %792
  %802 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %801, i32 noundef %791, i32 noundef %792, i32 noundef %794) #2
  %803 = zext i1 %802 to i8
  %804 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %803, ptr %804, align 1
  %805 = icmp slt i32 %794, 0
  %806 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %805, i32 noundef %791, i32 noundef %792, i32 noundef %794) #2
  %807 = zext i1 %806 to i8
  %808 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %807, ptr %808, align 1
  %809 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %809, align 1
  %810 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %810, align 1
  %811 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %811, ptr %810, align 1
  store ptr %793, ptr %MEMORY, align 4
  br label %832

812:                                              ; preds = %773
  %813 = load i32, ptr %NEXT_PC, align 4
  store i32 %813, ptr %PC, align 4
  %814 = add i32 %813, 5
  store i32 %814, ptr %NEXT_PC, align 4
  %815 = load ptr, ptr %MEMORY, align 4
  store i32 2, ptr %EBX, align 4
  store ptr %815, ptr %MEMORY, align 4
  br label %816

816:                                              ; preds = %812
  %817 = load i32, ptr %NEXT_PC, align 4
  store i32 %817, ptr %PC, align 4
  %818 = add i32 %817, 2
  store i32 %818, ptr %NEXT_PC, align 4
  %819 = load i32, ptr %NEXT_PC, align 4
  %820 = add i32 %819, 8
  %821 = load ptr, ptr %MEMORY, align 4
  %822 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %820, ptr %822, align 8
  store i32 %820, ptr %NEXT_PC, align 4
  store ptr %821, ptr %MEMORY, align 4
  br label %823

823:                                              ; preds = %856, %816
  %824 = load i32, ptr %NEXT_PC, align 4
  store i32 %824, ptr %PC, align 4
  %825 = add i32 %824, 6
  store i32 %825, ptr %NEXT_PC, align 4
  %826 = load i32, ptr %EDX, align 4
  %827 = load i32, ptr %DSBASE, align 4
  %828 = add i32 %826, 364
  %829 = add i32 %828, %827
  %830 = load ptr, ptr %MEMORY, align 4
  %831 = call noundef i32 @__remill_read_memory_32(ptr noundef %830, i32 noundef %829) #2
  store i32 %831, ptr %ECX, align 4
  store ptr %830, ptr %MEMORY, align 4
  br label %895

832:                                              ; preds = %788
  %833 = load i32, ptr %NEXT_PC, align 4
  store i32 %833, ptr %PC, align 4
  %834 = add i32 %833, 2
  store i32 %834, ptr %NEXT_PC, align 4
  %835 = load i32, ptr %EDX, align 4
  %836 = load i32, ptr %EDX, align 4
  %837 = load ptr, ptr %MEMORY, align 4
  %838 = and i32 %836, %835
  %839 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %839, align 1
  %840 = trunc i32 %838 to i8
  %841 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %840)
  %842 = and i8 %841, 1
  %843 = xor i8 %842, 1
  %844 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %843, ptr %844, align 1
  %845 = icmp eq i32 %838, 0
  %846 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %845, i32 noundef %835, i32 noundef %836, i32 noundef %838) #2
  %847 = zext i1 %846 to i8
  %848 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %847, ptr %848, align 1
  %849 = icmp slt i32 %838, 0
  %850 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %849, i32 noundef %835, i32 noundef %836, i32 noundef %838) #2
  %851 = zext i1 %850 to i8
  %852 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %851, ptr %852, align 1
  %853 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %853, align 1
  %854 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %854, align 1
  %855 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %855, ptr %854, align 1
  store ptr %837, ptr %MEMORY, align 4
  br label %856

856:                                              ; preds = %832
  %857 = load i32, ptr %NEXT_PC, align 4
  store i32 %857, ptr %PC, align 4
  %858 = add i32 %857, 2
  store i32 %858, ptr %NEXT_PC, align 4
  %859 = load i32, ptr %NEXT_PC, align 4
  %860 = add i32 %859, 25
  %861 = load i32, ptr %NEXT_PC, align 4
  %862 = load ptr, ptr %MEMORY, align 4
  %863 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %864 = load i8, ptr %863, align 1
  %865 = icmp ne i8 %864, 0
  %866 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %865) #3
  %867 = zext i1 %866 to i8
  store i8 %867, ptr %BRANCH_TAKEN, align 1
  %868 = select i1 %866, i32 %860, i32 %861
  store i32 %868, ptr %NEXT_PC, align 4
  store ptr %862, ptr %MEMORY, align 4
  %869 = load i8, ptr %BRANCH_TAKEN, align 1
  %870 = icmp eq i8 %869, 1
  br i1 %870, label %871, label %823

871:                                              ; preds = %963, %856
  %872 = load i32, ptr %NEXT_PC, align 4
  store i32 %872, ptr %PC, align 4
  %873 = add i32 %872, 2
  store i32 %873, ptr %NEXT_PC, align 4
  %874 = load i32, ptr %EAX, align 4
  %875 = load i32, ptr %EAX, align 4
  %876 = load ptr, ptr %MEMORY, align 4
  %877 = xor i32 %875, %874
  store i32 %877, ptr %EAX, align 4
  %878 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %878, align 1
  %879 = trunc i32 %877 to i8
  %880 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %879)
  %881 = and i8 %880, 1
  %882 = xor i8 %881, 1
  %883 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %882, ptr %883, align 1
  %884 = icmp eq i32 %874, %875
  %885 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %884, i32 noundef %874, i32 noundef %875, i32 noundef %877) #2
  %886 = zext i1 %885 to i8
  %887 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %886, ptr %887, align 1
  %888 = icmp slt i32 %877, 0
  %889 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %888, i32 noundef %874, i32 noundef %875, i32 noundef %877) #2
  %890 = zext i1 %889 to i8
  %891 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %890, ptr %891, align 1
  %892 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %892, align 1
  %893 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %893, align 1
  %894 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %894, ptr %893, align 1
  store ptr %876, ptr %MEMORY, align 4
  br label %989

895:                                              ; preds = %823
  %896 = load i32, ptr %NEXT_PC, align 4
  store i32 %896, ptr %PC, align 4
  %897 = add i32 %896, 2
  store i32 %897, ptr %NEXT_PC, align 4
  %898 = load i32, ptr %EAX, align 4
  %899 = load i32, ptr %EAX, align 4
  %900 = load ptr, ptr %MEMORY, align 4
  %901 = xor i32 %899, %898
  store i32 %901, ptr %EAX, align 4
  %902 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %902, align 1
  %903 = trunc i32 %901 to i8
  %904 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %903)
  %905 = and i8 %904, 1
  %906 = xor i8 %905, 1
  %907 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %906, ptr %907, align 1
  %908 = icmp eq i32 %898, %899
  %909 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %908, i32 noundef %898, i32 noundef %899, i32 noundef %901) #2
  %910 = zext i1 %909 to i8
  %911 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %910, ptr %911, align 1
  %912 = icmp slt i32 %901, 0
  %913 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %912, i32 noundef %898, i32 noundef %899, i32 noundef %901) #2
  %914 = zext i1 %913 to i8
  %915 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %914, ptr %915, align 1
  %916 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %916, align 1
  %917 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %917, align 1
  %918 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %918, ptr %917, align 1
  store ptr %900, ptr %MEMORY, align 4
  br label %919

919:                                              ; preds = %895
  %920 = load i32, ptr %NEXT_PC, align 4
  store i32 %920, ptr %PC, align 4
  %921 = add i32 %920, 6
  store i32 %921, ptr %NEXT_PC, align 4
  %922 = load i32, ptr %ECX, align 4
  %923 = load ptr, ptr %MEMORY, align 4
  %924 = and i32 4194304, %922
  store i32 %924, ptr %ECX, align 4
  %925 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %925, align 1
  %926 = trunc i32 %924 to i8
  %927 = and i8 %926, 1
  %928 = xor i8 %927, 1
  %929 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %928, ptr %929, align 1
  %930 = icmp eq i32 %924, 0
  %931 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %930, i32 noundef %922, i32 noundef 4194304, i32 noundef %924) #2
  %932 = zext i1 %931 to i8
  %933 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %932, ptr %933, align 1
  %934 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %922, i32 noundef 4194304, i32 noundef %924) #2
  %935 = zext i1 %934 to i8
  %936 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %935, ptr %936, align 1
  %937 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %937, align 1
  %938 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %938, align 1
  store ptr %923, ptr %MEMORY, align 4
  br label %939

939:                                              ; preds = %919
  %940 = load i32, ptr %NEXT_PC, align 4
  store i32 %940, ptr %PC, align 4
  %941 = add i32 %940, 2
  store i32 %941, ptr %NEXT_PC, align 4
  %942 = load i32, ptr %EAX, align 4
  %943 = load i32, ptr %ECX, align 4
  %944 = load ptr, ptr %MEMORY, align 4
  %945 = or i32 %943, %942
  store i32 %945, ptr %EAX, align 4
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %946, align 1
  %947 = trunc i32 %945 to i8
  %948 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %947)
  %949 = and i8 %948, 1
  %950 = xor i8 %949, 1
  %951 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %950, ptr %951, align 1
  %952 = icmp eq i32 %945, 0
  %953 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %952, i32 noundef %942, i32 noundef %943, i32 noundef %945) #2
  %954 = zext i1 %953 to i8
  %955 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %954, ptr %955, align 1
  %956 = icmp slt i32 %945, 0
  %957 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %956, i32 noundef %942, i32 noundef %943, i32 noundef %945) #2
  %958 = zext i1 %957 to i8
  %959 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %958, ptr %959, align 1
  %960 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %960, align 1
  %961 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %961, align 1
  %962 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %962, ptr %961, align 1
  store ptr %944, ptr %MEMORY, align 4
  br label %963

963:                                              ; preds = %939
  %964 = load i32, ptr %NEXT_PC, align 4
  store i32 %964, ptr %PC, align 4
  %965 = add i32 %964, 2
  store i32 %965, ptr %NEXT_PC, align 4
  %966 = load i32, ptr %NEXT_PC, align 4
  %967 = add i32 %966, 7
  %968 = load i32, ptr %NEXT_PC, align 4
  %969 = load ptr, ptr %MEMORY, align 4
  %970 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %971 = load i8, ptr %970, align 1
  %972 = icmp ne i8 %971, 0
  %973 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %972) #3
  %974 = zext i1 %973 to i8
  store i8 %974, ptr %BRANCH_TAKEN, align 1
  %975 = select i1 %973, i32 %967, i32 %968
  store i32 %975, ptr %NEXT_PC, align 4
  store ptr %969, ptr %MEMORY, align 4
  %976 = load i8, ptr %BRANCH_TAKEN, align 1
  %977 = icmp eq i8 %976, 1
  br i1 %977, label %871, label %978

978:                                              ; preds = %963
  %979 = load i32, ptr %NEXT_PC, align 4
  store i32 %979, ptr %PC, align 4
  %980 = add i32 %979, 5
  store i32 %980, ptr %NEXT_PC, align 4
  %981 = load ptr, ptr %MEMORY, align 4
  store i32 4, ptr %EAX, align 4
  store ptr %981, ptr %MEMORY, align 4
  br label %982

982:                                              ; preds = %978
  %983 = load i32, ptr %NEXT_PC, align 4
  store i32 %983, ptr %PC, align 4
  %984 = add i32 %983, 2
  store i32 %984, ptr %NEXT_PC, align 4
  %985 = load i32, ptr %NEXT_PC, align 4
  %986 = add i32 %985, 2
  %987 = load ptr, ptr %MEMORY, align 4
  %988 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %986, ptr %988, align 8
  store i32 %986, ptr %NEXT_PC, align 4
  store ptr %987, ptr %MEMORY, align 4
  br label %989

989:                                              ; preds = %982, %871
  %990 = load i32, ptr %NEXT_PC, align 4
  store i32 %990, ptr %PC, align 4
  %991 = add i32 %990, 2
  store i32 %991, ptr %NEXT_PC, align 4
  %992 = load i32, ptr %EAX, align 4
  %993 = load i32, ptr %EBX, align 4
  %994 = load ptr, ptr %MEMORY, align 4
  %995 = or i32 %993, %992
  store i32 %995, ptr %EAX, align 4
  %996 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %996, align 1
  %997 = trunc i32 %995 to i8
  %998 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %997)
  %999 = and i8 %998, 1
  %1000 = xor i8 %999, 1
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1000, ptr %1001, align 1
  %1002 = icmp eq i32 %995, 0
  %1003 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1002, i32 noundef %992, i32 noundef %993, i32 noundef %995) #2
  %1004 = zext i1 %1003 to i8
  %1005 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1004, ptr %1005, align 1
  %1006 = icmp slt i32 %995, 0
  %1007 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1006, i32 noundef %992, i32 noundef %993, i32 noundef %995) #2
  %1008 = zext i1 %1007 to i8
  %1009 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1008, ptr %1009, align 1
  %1010 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1010, align 1
  %1011 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1011, align 1
  %1012 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %1012, ptr %1011, align 1
  store ptr %994, ptr %MEMORY, align 4
  br label %1013

1013:                                             ; preds = %989
  %1014 = load i32, ptr %NEXT_PC, align 4
  store i32 %1014, ptr %PC, align 4
  %1015 = add i32 %1014, 3
  store i32 %1015, ptr %NEXT_PC, align 4
  %1016 = load i32, ptr %ESI, align 4
  %1017 = load i32, ptr %DSBASE, align 4
  %1018 = add i32 %1016, 36
  %1019 = add i32 %1018, %1017
  %1020 = load i32, ptr %EDX, align 4
  %1021 = load ptr, ptr %MEMORY, align 4
  %1022 = call noundef ptr @__remill_write_memory_32(ptr noundef %1021, i32 noundef %1019, i32 noundef %1020) #2
  store ptr %1022, ptr %MEMORY, align 4
  br label %1023

1023:                                             ; preds = %1013
  %1024 = load i32, ptr %NEXT_PC, align 4
  store i32 %1024, ptr %PC, align 4
  %1025 = add i32 %1024, 2
  store i32 %1025, ptr %NEXT_PC, align 4
  %1026 = load i32, ptr %EAX, align 4
  %1027 = load i32, ptr %EDI, align 4
  %1028 = load ptr, ptr %MEMORY, align 4
  %1029 = or i32 %1027, %1026
  store i32 %1029, ptr %EAX, align 4
  %1030 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1030, align 1
  %1031 = trunc i32 %1029 to i8
  %1032 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1031)
  %1033 = and i8 %1032, 1
  %1034 = xor i8 %1033, 1
  %1035 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1034, ptr %1035, align 1
  %1036 = icmp eq i32 %1029, 0
  %1037 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1036, i32 noundef %1026, i32 noundef %1027, i32 noundef %1029) #2
  %1038 = zext i1 %1037 to i8
  %1039 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1038, ptr %1039, align 1
  %1040 = icmp slt i32 %1029, 0
  %1041 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1040, i32 noundef %1026, i32 noundef %1027, i32 noundef %1029) #2
  %1042 = zext i1 %1041 to i8
  %1043 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1042, ptr %1043, align 1
  %1044 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1044, align 1
  %1045 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1045, align 1
  %1046 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %1046, ptr %1045, align 1
  store ptr %1028, ptr %MEMORY, align 4
  br label %1047

1047:                                             ; preds = %1023
  %1048 = load i32, ptr %NEXT_PC, align 4
  store i32 %1048, ptr %PC, align 4
  %1049 = add i32 %1048, 3
  store i32 %1049, ptr %NEXT_PC, align 4
  %1050 = load i32, ptr %ESI, align 4
  %1051 = load i32, ptr %DSBASE, align 4
  %1052 = add i32 %1050, 32
  %1053 = add i32 %1052, %1051
  %1054 = load i32, ptr %EAX, align 4
  %1055 = load ptr, ptr %MEMORY, align 4
  %1056 = call noundef ptr @__remill_write_memory_32(ptr noundef %1055, i32 noundef %1053, i32 noundef %1054) #2
  store ptr %1056, ptr %MEMORY, align 4
  br label %1057

1057:                                             ; preds = %1047
  %1058 = load i32, ptr %NEXT_PC, align 4
  store i32 %1058, ptr %PC, align 4
  %1059 = add i32 %1058, 2
  store i32 %1059, ptr %NEXT_PC, align 4
  %1060 = load i32, ptr %ESI, align 4
  %1061 = load ptr, ptr %MEMORY, align 4
  store i32 %1060, ptr %EAX, align 4
  store ptr %1061, ptr %MEMORY, align 4
  br label %1062

1062:                                             ; preds = %1057
  %1063 = load i32, ptr %NEXT_PC, align 4
  store i32 %1063, ptr %PC, align 4
  %1064 = add i32 %1063, 1
  store i32 %1064, ptr %NEXT_PC, align 4
  %1065 = load ptr, ptr %MEMORY, align 4
  %1066 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1067 = load i32, ptr %1066, align 8
  %1068 = add i32 %1067, 4
  store i32 %1068, ptr %1066, align 8
  %1069 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1070 = load i32, ptr %1069, align 8
  %1071 = add i32 %1070, %1067
  %1072 = call noundef i32 @__remill_read_memory_32(ptr noundef %1065, i32 noundef %1071) #2
  store i32 %1072, ptr %EDI, align 4
  store ptr %1065, ptr %MEMORY, align 4
  br label %1073

1073:                                             ; preds = %1062
  %1074 = load i32, ptr %NEXT_PC, align 4
  store i32 %1074, ptr %PC, align 4
  %1075 = add i32 %1074, 1
  store i32 %1075, ptr %NEXT_PC, align 4
  %1076 = load ptr, ptr %MEMORY, align 4
  %1077 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1078 = load i32, ptr %1077, align 8
  %1079 = add i32 %1078, 4
  store i32 %1079, ptr %1077, align 8
  %1080 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1081 = load i32, ptr %1080, align 8
  %1082 = add i32 %1081, %1078
  %1083 = call noundef i32 @__remill_read_memory_32(ptr noundef %1076, i32 noundef %1082) #2
  store i32 %1083, ptr %ESI, align 4
  store ptr %1076, ptr %MEMORY, align 4
  br label %1084

1084:                                             ; preds = %1073
  %1085 = load i32, ptr %NEXT_PC, align 4
  store i32 %1085, ptr %PC, align 4
  %1086 = add i32 %1085, 1
  store i32 %1086, ptr %NEXT_PC, align 4
  %1087 = load ptr, ptr %MEMORY, align 4
  %1088 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1089 = load i32, ptr %1088, align 8
  %1090 = add i32 %1089, 4
  store i32 %1090, ptr %1088, align 8
  %1091 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1092 = load i32, ptr %1091, align 8
  %1093 = add i32 %1092, %1089
  %1094 = call noundef i32 @__remill_read_memory_32(ptr noundef %1087, i32 noundef %1093) #2
  store i32 %1094, ptr %EBX, align 4
  store ptr %1087, ptr %MEMORY, align 4
  br label %1095

1095:                                             ; preds = %1084
  %1096 = load i32, ptr %NEXT_PC, align 4
  store i32 %1096, ptr %PC, align 4
  %1097 = add i32 %1096, 2
  store i32 %1097, ptr %NEXT_PC, align 4
  %1098 = load i32, ptr %EBP, align 4
  %1099 = load ptr, ptr %MEMORY, align 4
  store i32 %1098, ptr %ESP, align 4
  store ptr %1099, ptr %MEMORY, align 4
  br label %1100

1100:                                             ; preds = %1095
  %1101 = load i32, ptr %NEXT_PC, align 4
  store i32 %1101, ptr %PC, align 4
  %1102 = add i32 %1101, 1
  store i32 %1102, ptr %NEXT_PC, align 4
  %1103 = load ptr, ptr %MEMORY, align 4
  %1104 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1105 = load i32, ptr %1104, align 8
  %1106 = add i32 %1105, 4
  store i32 %1106, ptr %1104, align 8
  %1107 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1108 = load i32, ptr %1107, align 8
  %1109 = add i32 %1108, %1105
  %1110 = call noundef i32 @__remill_read_memory_32(ptr noundef %1103, i32 noundef %1109) #2
  store i32 %1110, ptr %EBP, align 4
  store ptr %1103, ptr %MEMORY, align 4
  br label %1111

1111:                                             ; preds = %1100
  %1112 = load i32, ptr %NEXT_PC, align 4
  store i32 %1112, ptr %PC, align 4
  %1113 = add i32 %1112, 3
  store i32 %1113, ptr %NEXT_PC, align 4
  %1114 = load ptr, ptr %MEMORY, align 4
  %1115 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1116 = load i32, ptr %1115, align 8
  %1117 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1118 = load i32, ptr %1117, align 8
  %1119 = add i32 %1118, %1116
  %1120 = call noundef i32 @__remill_read_memory_32(ptr noundef %1114, i32 noundef %1119) #2
  %1121 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1120, ptr %1121, align 8
  store i32 %1120, ptr %NEXT_PC, align 4
  %1122 = load i32, ptr %1115, align 8
  %1123 = add i32 8, %1122
  store i32 %1123, ptr %1115, align 8
  store ptr %1114, ptr %MEMORY, align 4
  %1124 = load i32, ptr %NEXT_PC, align 4
  store i32 %1124, ptr %PC, align 4
  %1125 = load ptr, ptr %MEMORY, align 4
  %1126 = load i32, ptr %PC, align 4
  %1127 = tail call ptr @__remill_function_return(ptr %state, i32 %1126, ptr %1125)
  ret ptr %1127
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
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nobuiltin nounwind "no-builtins" }
attributes #3 = { alwaysinline nobuiltin nounwind "no-builtins" }
