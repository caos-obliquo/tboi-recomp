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

define ptr @sub_9d6060(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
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
  %43 = load i32, ptr %ESP, align 4
  %44 = load ptr, ptr %MEMORY, align 4
  %45 = sub i32 %43, 12
  store i32 %45, ptr %ESP, align 4
  %46 = icmp ult i32 %43, 12
  %47 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %46, i32 noundef %43, i32 noundef 12, i32 noundef %45) #2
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
  %56 = xor i32 %55, 12
  %57 = trunc i32 %56 to i8
  %58 = lshr i8 %57, 4
  %59 = and i8 %58, 1
  %60 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %59, ptr %60, align 1
  %61 = icmp eq i32 %43, 12
  %62 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %61, i32 noundef %43, i32 noundef 12, i32 noundef %45) #2
  %63 = zext i1 %62 to i8
  %64 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %63, ptr %64, align 1
  %65 = icmp slt i32 %45, 0
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %65, i32 noundef %43, i32 noundef 12, i32 noundef %45) #2
  %67 = zext i1 %66 to i8
  %68 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %67, ptr %68, align 1
  %69 = xor i32 12, %43
  %70 = lshr i32 %69, 31
  %71 = lshr i32 %55, 31
  %72 = add nuw nsw i32 %71, %70
  %73 = icmp eq i32 %72, 2
  %74 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %73, i32 noundef %43, i32 noundef 12, i32 noundef %45) #2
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
  %80 = load i32, ptr %EBX, align 4
  %81 = load ptr, ptr %MEMORY, align 4
  %82 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %83 = load i32, ptr %82, align 8
  %84 = add i32 %83, -4
  %85 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %86 = load i32, ptr %85, align 8
  %87 = add i32 %84, %86
  %88 = call noundef ptr @__remill_write_memory_32(ptr noundef %81, i32 noundef %87, i32 noundef %80) #2
  store i32 %84, ptr %82, align 8
  store ptr %88, ptr %MEMORY, align 4
  br label %89

89:                                               ; preds = %77
  %90 = load i32, ptr %NEXT_PC, align 4
  store i32 %90, ptr %PC, align 4
  %91 = add i32 %90, 3
  store i32 %91, ptr %NEXT_PC, align 4
  %92 = load i32, ptr %EBP, align 4
  %93 = load i32, ptr %SSBASE, align 4
  %94 = add i32 %92, 8
  %95 = add i32 %94, %93
  %96 = load ptr, ptr %MEMORY, align 4
  %97 = call noundef i32 @__remill_read_memory_32(ptr noundef %96, i32 noundef %95) #2
  store i32 %97, ptr %EBX, align 4
  store ptr %96, ptr %MEMORY, align 4
  br label %98

98:                                               ; preds = %89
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
  %112 = add i32 %111, 1
  store i32 %112, ptr %NEXT_PC, align 4
  %113 = load i32, ptr %EDI, align 4
  %114 = load ptr, ptr %MEMORY, align 4
  %115 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %116 = load i32, ptr %115, align 8
  %117 = add i32 %116, -4
  %118 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %119 = load i32, ptr %118, align 8
  %120 = add i32 %117, %119
  %121 = call noundef ptr @__remill_write_memory_32(ptr noundef %114, i32 noundef %120, i32 noundef %113) #2
  store i32 %117, ptr %115, align 8
  store ptr %121, ptr %MEMORY, align 4
  br label %122

122:                                              ; preds = %110
  %123 = load i32, ptr %NEXT_PC, align 4
  store i32 %123, ptr %PC, align 4
  %124 = add i32 %123, 2
  store i32 %124, ptr %NEXT_PC, align 4
  %125 = load i32, ptr %ECX, align 4
  %126 = load ptr, ptr %MEMORY, align 4
  store i32 %125, ptr %EDI, align 4
  store ptr %126, ptr %MEMORY, align 4
  br label %127

127:                                              ; preds = %122
  %128 = load i32, ptr %NEXT_PC, align 4
  store i32 %128, ptr %PC, align 4
  %129 = add i32 %128, 6
  store i32 %129, ptr %NEXT_PC, align 4
  %130 = load i32, ptr %DSBASE, align 4
  %131 = add i32 13218196, %130
  %132 = load ptr, ptr %MEMORY, align 4
  %133 = call noundef i32 @__remill_read_memory_32(ptr noundef %132, i32 noundef %131) #2
  store i32 %133, ptr %ECX, align 4
  store ptr %132, ptr %MEMORY, align 4
  br label %134

134:                                              ; preds = %127
  %135 = load i32, ptr %NEXT_PC, align 4
  store i32 %135, ptr %PC, align 4
  %136 = add i32 %135, 1
  store i32 %136, ptr %NEXT_PC, align 4
  %137 = load i32, ptr %EBX, align 4
  %138 = load ptr, ptr %MEMORY, align 4
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %140 = load i32, ptr %139, align 8
  %141 = add i32 %140, -4
  %142 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %143 = load i32, ptr %142, align 8
  %144 = add i32 %141, %143
  %145 = call noundef ptr @__remill_write_memory_32(ptr noundef %138, i32 noundef %144, i32 noundef %137) #2
  store i32 %141, ptr %139, align 8
  store ptr %145, ptr %MEMORY, align 4
  br label %146

146:                                              ; preds = %134
  %147 = load i32, ptr %NEXT_PC, align 4
  store i32 %147, ptr %PC, align 4
  %148 = add i32 %147, 4
  store i32 %148, ptr %NEXT_PC, align 4
  %149 = load i32, ptr %ESP, align 4
  %150 = load i32, ptr %SSBASE, align 4
  %151 = add i32 %149, 24
  %152 = add i32 %151, %150
  %153 = load i32, ptr %EDI, align 4
  %154 = load ptr, ptr %MEMORY, align 4
  %155 = call noundef ptr @__remill_write_memory_32(ptr noundef %154, i32 noundef %152, i32 noundef %153) #2
  store ptr %155, ptr %MEMORY, align 4
  br label %156

156:                                              ; preds = %146
  %157 = load i32, ptr %NEXT_PC, align 4
  store i32 %157, ptr %PC, align 4
  %158 = add i32 %157, 6
  store i32 %158, ptr %NEXT_PC, align 4
  %159 = load i32, ptr %ECX, align 4
  %160 = add i32 %159, 173780
  %161 = load ptr, ptr %MEMORY, align 4
  store i32 %160, ptr %ECX, align 4
  store ptr %161, ptr %MEMORY, align 4
  br label %162

162:                                              ; preds = %156
  %163 = load i32, ptr %NEXT_PC, align 4
  store i32 %163, ptr %PC, align 4
  %164 = add i32 %163, 5
  store i32 %164, ptr %NEXT_PC, align 4
  %165 = load i32, ptr %NEXT_PC, align 4
  %166 = sub i32 %165, 2746487
  %167 = load i32, ptr %NEXT_PC, align 4
  %168 = load ptr, ptr %MEMORY, align 4
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %170 = load i32, ptr %169, align 8
  %171 = add i32 %170, -4
  %172 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %173 = load i32, ptr %172, align 8
  %174 = add i32 %171, %173
  %175 = call noundef ptr @__remill_write_memory_32(ptr noundef %168, i32 noundef %174, i32 noundef %167) #2
  store i32 %171, ptr %169, align 8
  %176 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %166, ptr %176, align 8
  store i32 %166, ptr %NEXT_PC, align 4
  store i32 %167, ptr %RETURN_PC, align 4
  store ptr %175, ptr %MEMORY, align 4
  %177 = load ptr, ptr %MEMORY, align 4
  %178 = load i32, ptr %PC, align 4
  %179 = call ptr @sub_737810(ptr %state, i32 %178, ptr %177)
  %180 = load i32, ptr %RETURN_PC, align 4
  store i32 %180, ptr %NEXT_PC, align 4
  br label %181

181:                                              ; preds = %162
  %182 = load i32, ptr %NEXT_PC, align 4
  store i32 %182, ptr %PC, align 4
  %183 = add i32 %182, 4
  store i32 %183, ptr %NEXT_PC, align 4
  %184 = load i32, ptr %EBP, align 4
  %185 = load i32, ptr %SSBASE, align 4
  %186 = add i32 %184, 16
  %187 = add i32 %186, %185
  %188 = load ptr, ptr %MEMORY, align 4
  %189 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %188, i32 noundef %187) #2
  %190 = zext i8 %189 to i32
  %191 = zext i8 %189 to i32
  %192 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %190, i32 noundef 0, i32 noundef %191) #2
  %193 = zext i1 %192 to i8
  %194 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %193, ptr %194, align 1
  %195 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %189)
  %196 = and i8 %195, 1
  %197 = xor i8 %196, 1
  %198 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %197, ptr %198, align 1
  %199 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %199, align 1
  %200 = icmp eq i8 %189, 0
  %201 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %200, i32 noundef %190, i32 noundef 0, i32 noundef %191) #2
  %202 = zext i1 %201 to i8
  %203 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %202, ptr %203, align 1
  %204 = icmp slt i8 %189, 0
  %205 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %204, i32 noundef %190, i32 noundef 0, i32 noundef %191) #2
  %206 = zext i1 %205 to i8
  %207 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %206, ptr %207, align 1
  %208 = lshr i8 %189, 7
  %209 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %190, i32 noundef 0, i32 noundef %191) #2
  %210 = zext i1 %209 to i8
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %210, ptr %211, align 1
  store ptr %188, ptr %MEMORY, align 4
  br label %212

212:                                              ; preds = %181
  %213 = load i32, ptr %NEXT_PC, align 4
  store i32 %213, ptr %PC, align 4
  %214 = add i32 %213, 2
  store i32 %214, ptr %NEXT_PC, align 4
  %215 = load i32, ptr %NEXT_PC, align 4
  %216 = add i32 %215, 27
  %217 = load i32, ptr %NEXT_PC, align 4
  %218 = load ptr, ptr %MEMORY, align 4
  %219 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %220 = load i8, ptr %219, align 1
  %221 = icmp ne i8 %220, 0
  %222 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %221) #3
  %223 = zext i1 %222 to i8
  store i8 %223, ptr %BRANCH_TAKEN, align 1
  %224 = select i1 %222, i32 %216, i32 %217
  store i32 %224, ptr %NEXT_PC, align 4
  store ptr %218, ptr %MEMORY, align 4
  %225 = load i8, ptr %BRANCH_TAKEN, align 1
  %226 = icmp eq i8 %225, 1
  br i1 %226, label %227, label %255

227:                                              ; preds = %346, %279, %212
  %228 = load i32, ptr %NEXT_PC, align 4
  store i32 %228, ptr %PC, align 4
  %229 = add i32 %228, 2
  store i32 %229, ptr %NEXT_PC, align 4
  %230 = load i8, ptr %AL, align 1
  %231 = zext i8 %230 to i32
  %232 = load i8, ptr %AL, align 1
  %233 = zext i8 %232 to i32
  %234 = load ptr, ptr %MEMORY, align 4
  %235 = xor i8 %232, %230
  store i8 %235, ptr %AL, align 1
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %236, align 1
  %237 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %235)
  %238 = and i8 %237, 1
  %239 = xor i8 %238, 1
  %240 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %239, ptr %240, align 1
  %241 = zext i8 %235 to i32
  %242 = icmp eq i8 %230, %232
  %243 = and i32 %231, 255
  %244 = and i32 %233, 255
  %245 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %242, i32 noundef %243, i32 noundef %244, i32 noundef %241) #2
  %246 = zext i1 %245 to i8
  %247 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %246, ptr %247, align 1
  %248 = icmp slt i8 %235, 0
  %249 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %248, i32 noundef %243, i32 noundef %244, i32 noundef %241) #2
  %250 = zext i1 %249 to i8
  %251 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %250, ptr %251, align 1
  %252 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %252, align 1
  %253 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %253, align 1
  %254 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %254, ptr %253, align 1
  store ptr %234, ptr %MEMORY, align 4
  br label %385

255:                                              ; preds = %212
  %256 = load i32, ptr %NEXT_PC, align 4
  store i32 %256, ptr %PC, align 4
  %257 = add i32 %256, 2
  store i32 %257, ptr %NEXT_PC, align 4
  %258 = load i32, ptr %EAX, align 4
  %259 = load i32, ptr %EAX, align 4
  %260 = load ptr, ptr %MEMORY, align 4
  %261 = and i32 %259, %258
  %262 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %262, align 1
  %263 = trunc i32 %261 to i8
  %264 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %263)
  %265 = and i8 %264, 1
  %266 = xor i8 %265, 1
  %267 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %266, ptr %267, align 1
  %268 = icmp eq i32 %261, 0
  %269 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %268, i32 noundef %258, i32 noundef %259, i32 noundef %261) #2
  %270 = zext i1 %269 to i8
  %271 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %270, ptr %271, align 1
  %272 = icmp slt i32 %261, 0
  %273 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %272, i32 noundef %258, i32 noundef %259, i32 noundef %261) #2
  %274 = zext i1 %273 to i8
  %275 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %274, ptr %275, align 1
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %276, align 1
  %277 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %277, align 1
  %278 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %278, ptr %277, align 1
  store ptr %260, ptr %MEMORY, align 4
  br label %279

279:                                              ; preds = %255
  %280 = load i32, ptr %NEXT_PC, align 4
  store i32 %280, ptr %PC, align 4
  %281 = add i32 %280, 2
  store i32 %281, ptr %NEXT_PC, align 4
  %282 = load i32, ptr %NEXT_PC, align 4
  %283 = add i32 %282, 23
  %284 = load i32, ptr %NEXT_PC, align 4
  %285 = load ptr, ptr %MEMORY, align 4
  %286 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %287 = load i8, ptr %286, align 1
  %288 = icmp ne i8 %287, 0
  %289 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %288) #3
  %290 = zext i1 %289 to i8
  store i8 %290, ptr %BRANCH_TAKEN, align 1
  %291 = select i1 %289, i32 %283, i32 %284
  store i32 %291, ptr %NEXT_PC, align 4
  store ptr %285, ptr %MEMORY, align 4
  %292 = load i8, ptr %BRANCH_TAKEN, align 1
  %293 = icmp eq i8 %292, 1
  br i1 %293, label %227, label %294

294:                                              ; preds = %279
  %295 = load i32, ptr %NEXT_PC, align 4
  store i32 %295, ptr %PC, align 4
  %296 = add i32 %295, 6
  store i32 %296, ptr %NEXT_PC, align 4
  %297 = load i32, ptr %EAX, align 4
  %298 = load i32, ptr %DSBASE, align 4
  %299 = add i32 %297, 184
  %300 = add i32 %299, %298
  %301 = load ptr, ptr %MEMORY, align 4
  %302 = call noundef i32 @__remill_read_memory_32(ptr noundef %301, i32 noundef %300) #2
  store i32 %302, ptr %EAX, align 4
  store ptr %301, ptr %MEMORY, align 4
  br label %303

303:                                              ; preds = %294
  %304 = load i32, ptr %NEXT_PC, align 4
  store i32 %304, ptr %PC, align 4
  %305 = add i32 %304, 5
  store i32 %305, ptr %NEXT_PC, align 4
  %306 = load i32, ptr %EAX, align 4
  %307 = load ptr, ptr %MEMORY, align 4
  %308 = and i32 -2147483648, %306
  store i32 %308, ptr %EAX, align 4
  %309 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %309, align 1
  %310 = trunc i32 %308 to i8
  %311 = and i8 %310, 1
  %312 = xor i8 %311, 1
  %313 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %312, ptr %313, align 1
  %314 = icmp eq i32 %308, 0
  %315 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %314, i32 noundef %306, i32 noundef -2147483648, i32 noundef %308) #2
  %316 = zext i1 %315 to i8
  %317 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %316, ptr %317, align 1
  %318 = icmp slt i32 %308, 0
  %319 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %318, i32 noundef %306, i32 noundef -2147483648, i32 noundef %308) #2
  %320 = zext i1 %319 to i8
  %321 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %320, ptr %321, align 1
  %322 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %322, align 1
  %323 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %323, align 1
  store ptr %307, ptr %MEMORY, align 4
  br label %324

324:                                              ; preds = %303
  %325 = load i32, ptr %NEXT_PC, align 4
  store i32 %325, ptr %PC, align 4
  %326 = add i32 %325, 3
  store i32 %326, ptr %NEXT_PC, align 4
  %327 = load i32, ptr %EAX, align 4
  %328 = load ptr, ptr %MEMORY, align 4
  store i32 %327, ptr %EAX, align 4
  %329 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %329, align 1
  %330 = trunc i32 %327 to i8
  %331 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %330)
  %332 = and i8 %331, 1
  %333 = xor i8 %332, 1
  %334 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %333, ptr %334, align 1
  %335 = icmp eq i32 %327, 0
  %336 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %335, i32 noundef %327, i32 noundef 0, i32 noundef %327) #2
  %337 = zext i1 %336 to i8
  %338 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %337, ptr %338, align 1
  %339 = icmp slt i32 %327, 0
  %340 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %339, i32 noundef %327, i32 noundef 0, i32 noundef %327) #2
  %341 = zext i1 %340 to i8
  %342 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %341, ptr %342, align 1
  %343 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %343, align 1
  %344 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %344, align 1
  %345 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %345, ptr %344, align 1
  store ptr %328, ptr %MEMORY, align 4
  br label %346

346:                                              ; preds = %324
  %347 = load i32, ptr %NEXT_PC, align 4
  store i32 %347, ptr %PC, align 4
  %348 = add i32 %347, 2
  store i32 %348, ptr %NEXT_PC, align 4
  %349 = load i32, ptr %NEXT_PC, align 4
  %350 = add i32 %349, 7
  %351 = load i32, ptr %NEXT_PC, align 4
  %352 = load ptr, ptr %MEMORY, align 4
  %353 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %354 = load i8, ptr %353, align 1
  %355 = icmp ne i8 %354, 0
  %356 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %355) #3
  %357 = zext i1 %356 to i8
  store i8 %357, ptr %BRANCH_TAKEN, align 1
  %358 = select i1 %356, i32 %350, i32 %351
  store i32 %358, ptr %NEXT_PC, align 4
  store ptr %352, ptr %MEMORY, align 4
  %359 = load i8, ptr %BRANCH_TAKEN, align 1
  %360 = icmp eq i8 %359, 1
  br i1 %360, label %227, label %361

361:                                              ; preds = %346
  %362 = load i32, ptr %NEXT_PC, align 4
  store i32 %362, ptr %PC, align 4
  %363 = add i32 %362, 5
  store i32 %363, ptr %NEXT_PC, align 4
  %364 = load i32, ptr %ESP, align 4
  %365 = load i32, ptr %SSBASE, align 4
  %366 = add i32 %364, 19
  %367 = add i32 %366, %365
  %368 = load ptr, ptr %MEMORY, align 4
  %369 = call noundef ptr @__remill_write_memory_8(ptr noundef %368, i32 noundef %367, i8 noundef zeroext 1) #2
  store ptr %369, ptr %MEMORY, align 4
  br label %370

370:                                              ; preds = %361
  %371 = load i32, ptr %NEXT_PC, align 4
  store i32 %371, ptr %PC, align 4
  %372 = add i32 %371, 2
  store i32 %372, ptr %NEXT_PC, align 4
  %373 = load i32, ptr %NEXT_PC, align 4
  %374 = add i32 %373, 6
  %375 = load ptr, ptr %MEMORY, align 4
  %376 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %374, ptr %376, align 8
  store i32 %374, ptr %NEXT_PC, align 4
  store ptr %375, ptr %MEMORY, align 4
  br label %377

377:                                              ; preds = %385, %370
  %378 = load i32, ptr %NEXT_PC, align 4
  store i32 %378, ptr %PC, align 4
  %379 = add i32 %378, 2
  store i32 %379, ptr %NEXT_PC, align 4
  %380 = load i32, ptr %EDI, align 4
  %381 = load i32, ptr %DSBASE, align 4
  %382 = add i32 %380, %381
  %383 = load ptr, ptr %MEMORY, align 4
  %384 = call noundef i32 @__remill_read_memory_32(ptr noundef %383, i32 noundef %382) #2
  store i32 %384, ptr %ESI, align 4
  store ptr %383, ptr %MEMORY, align 4
  br label %396

385:                                              ; preds = %227
  %386 = load i32, ptr %NEXT_PC, align 4
  store i32 %386, ptr %PC, align 4
  %387 = add i32 %386, 4
  store i32 %387, ptr %NEXT_PC, align 4
  %388 = load i32, ptr %ESP, align 4
  %389 = load i32, ptr %SSBASE, align 4
  %390 = add i32 %388, 19
  %391 = add i32 %390, %389
  %392 = load i8, ptr %AL, align 1
  %393 = zext i8 %392 to i32
  %394 = load ptr, ptr %MEMORY, align 4
  %395 = call noundef ptr @__remill_write_memory_8(ptr noundef %394, i32 noundef %391, i8 noundef zeroext %392) #2
  store ptr %395, ptr %MEMORY, align 4
  br label %377

396:                                              ; preds = %377
  %397 = load i32, ptr %NEXT_PC, align 4
  store i32 %397, ptr %PC, align 4
  %398 = add i32 %397, 3
  store i32 %398, ptr %NEXT_PC, align 4
  %399 = load i32, ptr %ESI, align 4
  %400 = load i32, ptr %EDI, align 4
  %401 = load i32, ptr %DSBASE, align 4
  %402 = add i32 %400, 4
  %403 = add i32 %402, %401
  %404 = load ptr, ptr %MEMORY, align 4
  %405 = call noundef i32 @__remill_read_memory_32(ptr noundef %404, i32 noundef %403) #2
  %406 = sub i32 %399, %405
  %407 = icmp ult i32 %399, %405
  %408 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %407, i32 noundef %399, i32 noundef %405, i32 noundef %406) #2
  %409 = zext i1 %408 to i8
  %410 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %409, ptr %410, align 1
  %411 = trunc i32 %406 to i8
  %412 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %411)
  %413 = and i8 %412, 1
  %414 = xor i8 %413, 1
  %415 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %414, ptr %415, align 1
  %416 = xor i32 %406, %399
  %417 = xor i32 %416, %405
  %418 = trunc i32 %417 to i8
  %419 = lshr i8 %418, 4
  %420 = and i8 %419, 1
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %420, ptr %421, align 1
  %422 = icmp eq i32 %399, %405
  %423 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %422, i32 noundef %399, i32 noundef %405, i32 noundef %406) #2
  %424 = zext i1 %423 to i8
  %425 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %424, ptr %425, align 1
  %426 = icmp slt i32 %406, 0
  %427 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %426, i32 noundef %399, i32 noundef %405, i32 noundef %406) #2
  %428 = zext i1 %427 to i8
  %429 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %428, ptr %429, align 1
  %430 = xor i32 %405, %399
  %431 = lshr i32 %430, 31
  %432 = lshr i32 %416, 31
  %433 = add nuw nsw i32 %432, %431
  %434 = icmp eq i32 %433, 2
  %435 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %434, i32 noundef %399, i32 noundef %405, i32 noundef %406) #2
  %436 = zext i1 %435 to i8
  %437 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %436, ptr %437, align 1
  store ptr %404, ptr %MEMORY, align 4
  br label %438

438:                                              ; preds = %396
  %439 = load i32, ptr %NEXT_PC, align 4
  store i32 %439, ptr %PC, align 4
  %440 = add i32 %439, 2
  store i32 %440, ptr %NEXT_PC, align 4
  %441 = load i32, ptr %NEXT_PC, align 4
  %442 = add i32 %441, 64
  %443 = load i32, ptr %NEXT_PC, align 4
  %444 = load ptr, ptr %MEMORY, align 4
  %445 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %446 = load i8, ptr %445, align 1
  %447 = icmp ne i8 %446, 0
  %448 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %447) #3
  %449 = zext i1 %448 to i8
  store i8 %449, ptr %BRANCH_TAKEN, align 1
  %450 = select i1 %448, i32 %442, i32 %443
  store i32 %450, ptr %NEXT_PC, align 4
  store ptr %444, ptr %MEMORY, align 4
  %451 = load i8, ptr %BRANCH_TAKEN, align 1
  %452 = icmp eq i8 %451, 1
  br i1 %452, label %453, label %477

453:                                              ; preds = %921, %438
  %454 = load i32, ptr %NEXT_PC, align 4
  store i32 %454, ptr %PC, align 4
  %455 = add i32 %454, 2
  store i32 %455, ptr %NEXT_PC, align 4
  %456 = load i32, ptr %EAX, align 4
  %457 = load i32, ptr %EAX, align 4
  %458 = load ptr, ptr %MEMORY, align 4
  %459 = xor i32 %457, %456
  store i32 %459, ptr %EAX, align 4
  %460 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %460, align 1
  %461 = trunc i32 %459 to i8
  %462 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %461)
  %463 = and i8 %462, 1
  %464 = xor i8 %463, 1
  %465 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %464, ptr %465, align 1
  %466 = icmp eq i32 %456, %457
  %467 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %466, i32 noundef %456, i32 noundef %457, i32 noundef %459) #2
  %468 = zext i1 %467 to i8
  %469 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %468, ptr %469, align 1
  %470 = icmp slt i32 %459, 0
  %471 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %470, i32 noundef %456, i32 noundef %457, i32 noundef %459) #2
  %472 = zext i1 %471 to i8
  %473 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %472, ptr %473, align 1
  %474 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %474, align 1
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %475, align 1
  %476 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %476, ptr %475, align 1
  store ptr %458, ptr %MEMORY, align 4
  br label %936

477:                                              ; preds = %438
  %478 = load i32, ptr %NEXT_PC, align 4
  store i32 %478, ptr %PC, align 4
  %479 = add i32 %478, 2
  store i32 %479, ptr %NEXT_PC, align 4
  %480 = load i32, ptr %EDI, align 4
  %481 = load ptr, ptr %MEMORY, align 4
  store i32 %480, ptr %EAX, align 4
  store ptr %481, ptr %MEMORY, align 4
  br label %482

482:                                              ; preds = %921, %477
  %483 = load i32, ptr %NEXT_PC, align 4
  store i32 %483, ptr %PC, align 4
  %484 = add i32 %483, 2
  store i32 %484, ptr %NEXT_PC, align 4
  %485 = load i32, ptr %ESI, align 4
  %486 = load i32, ptr %DSBASE, align 4
  %487 = add i32 %485, %486
  %488 = load ptr, ptr %MEMORY, align 4
  %489 = call noundef i32 @__remill_read_memory_32(ptr noundef %488, i32 noundef %487) #2
  store i32 %489, ptr %EDI, align 4
  store ptr %488, ptr %MEMORY, align 4
  br label %490

490:                                              ; preds = %482
  %491 = load i32, ptr %NEXT_PC, align 4
  store i32 %491, ptr %PC, align 4
  %492 = add i32 %491, 4
  store i32 %492, ptr %NEXT_PC, align 4
  %493 = load i32, ptr %EDI, align 4
  %494 = load i32, ptr %DSBASE, align 4
  %495 = add i32 %493, 44
  %496 = add i32 %495, %494
  %497 = load ptr, ptr %MEMORY, align 4
  %498 = call noundef i32 @__remill_read_memory_32(ptr noundef %497, i32 noundef %496) #2
  %499 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %498, i32 noundef 0, i32 noundef %498) #2
  %500 = zext i1 %499 to i8
  %501 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %500, ptr %501, align 1
  %502 = trunc i32 %498 to i8
  %503 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %502)
  %504 = and i8 %503, 1
  %505 = xor i8 %504, 1
  %506 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %505, ptr %506, align 1
  %507 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %507, align 1
  %508 = icmp eq i32 %498, 0
  %509 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %508, i32 noundef %498, i32 noundef 0, i32 noundef %498) #2
  %510 = zext i1 %509 to i8
  %511 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %510, ptr %511, align 1
  %512 = icmp slt i32 %498, 0
  %513 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %512, i32 noundef %498, i32 noundef 0, i32 noundef %498) #2
  %514 = zext i1 %513 to i8
  %515 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %514, ptr %515, align 1
  %516 = lshr i32 %498, 31
  %517 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %498, i32 noundef 0, i32 noundef %498) #2
  %518 = zext i1 %517 to i8
  %519 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %518, ptr %519, align 1
  store ptr %497, ptr %MEMORY, align 4
  br label %520

520:                                              ; preds = %490
  %521 = load i32, ptr %NEXT_PC, align 4
  store i32 %521, ptr %PC, align 4
  %522 = add i32 %521, 2
  store i32 %522, ptr %NEXT_PC, align 4
  %523 = load i32, ptr %NEXT_PC, align 4
  %524 = add i32 %523, 46
  %525 = load i32, ptr %NEXT_PC, align 4
  %526 = load ptr, ptr %MEMORY, align 4
  %527 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %528 = load i8, ptr %527, align 1
  %529 = icmp eq i8 %528, 0
  %530 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %529) #3
  %531 = zext i1 %530 to i8
  store i8 %531, ptr %BRANCH_TAKEN, align 1
  %532 = select i1 %530, i32 %524, i32 %525
  store i32 %532, ptr %NEXT_PC, align 4
  store ptr %526, ptr %MEMORY, align 4
  %533 = load i8, ptr %BRANCH_TAKEN, align 1
  %534 = icmp eq i8 %533, 1
  br i1 %534, label %535, label %572

535:                                              ; preds = %727, %520
  %536 = load i32, ptr %NEXT_PC, align 4
  store i32 %536, ptr %PC, align 4
  %537 = add i32 %536, 3
  store i32 %537, ptr %NEXT_PC, align 4
  %538 = load i32, ptr %ESI, align 4
  %539 = load ptr, ptr %MEMORY, align 4
  %540 = add i32 4, %538
  store i32 %540, ptr %ESI, align 4
  %541 = icmp ult i32 %540, %538
  %542 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %541, i32 noundef %538, i32 noundef 4, i32 noundef %540) #2
  %543 = zext i1 %542 to i8
  %544 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %543, ptr %544, align 1
  %545 = trunc i32 %540 to i8
  %546 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %545)
  %547 = and i8 %546, 1
  %548 = xor i8 %547, 1
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %548, ptr %549, align 1
  %550 = xor i32 %540, %538
  %551 = xor i32 %550, 4
  %552 = trunc i32 %551 to i8
  %553 = lshr i8 %552, 4
  %554 = and i8 %553, 1
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %554, ptr %555, align 1
  %556 = icmp eq i32 %540, 0
  %557 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %556, i32 noundef %538, i32 noundef 4, i32 noundef %540) #2
  %558 = zext i1 %557 to i8
  %559 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %558, ptr %559, align 1
  %560 = icmp slt i32 %540, 0
  %561 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %560, i32 noundef %538, i32 noundef 4, i32 noundef %540) #2
  %562 = zext i1 %561 to i8
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %562, ptr %563, align 1
  %564 = lshr i32 %550, 31
  %565 = xor i32 %540, 4
  %566 = lshr i32 %565, 31
  %567 = add nuw nsw i32 %564, %566
  %568 = icmp eq i32 %567, 2
  %569 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %568, i32 noundef %538, i32 noundef 4, i32 noundef %540) #2
  %570 = zext i1 %569 to i8
  %571 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %570, ptr %571, align 1
  store ptr %539, ptr %MEMORY, align 4
  br label %879

572:                                              ; preds = %520
  %573 = load i32, ptr %NEXT_PC, align 4
  store i32 %573, ptr %PC, align 4
  %574 = add i32 %573, 2
  store i32 %574, ptr %NEXT_PC, align 4
  %575 = load ptr, ptr %MEMORY, align 4
  %576 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %577 = load i32, ptr %576, align 8
  %578 = add i32 %577, -4
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %580 = load i32, ptr %579, align 8
  %581 = add i32 %578, %580
  %582 = call noundef ptr @__remill_write_memory_32(ptr noundef %575, i32 noundef %581, i32 noundef 0) #2
  store i32 %578, ptr %576, align 8
  store ptr %582, ptr %MEMORY, align 4
  br label %583

583:                                              ; preds = %572
  %584 = load i32, ptr %NEXT_PC, align 4
  store i32 %584, ptr %PC, align 4
  %585 = add i32 %584, 1
  store i32 %585, ptr %NEXT_PC, align 4
  %586 = load i32, ptr %EBX, align 4
  %587 = load ptr, ptr %MEMORY, align 4
  %588 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %589 = load i32, ptr %588, align 8
  %590 = add i32 %589, -4
  %591 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %592 = load i32, ptr %591, align 8
  %593 = add i32 %590, %592
  %594 = call noundef ptr @__remill_write_memory_32(ptr noundef %587, i32 noundef %593, i32 noundef %586) #2
  store i32 %590, ptr %588, align 8
  store ptr %594, ptr %MEMORY, align 4
  br label %595

595:                                              ; preds = %583
  %596 = load i32, ptr %NEXT_PC, align 4
  store i32 %596, ptr %PC, align 4
  %597 = add i32 %596, 2
  store i32 %597, ptr %NEXT_PC, align 4
  %598 = load i32, ptr %EDI, align 4
  %599 = load ptr, ptr %MEMORY, align 4
  store i32 %598, ptr %ECX, align 4
  store ptr %599, ptr %MEMORY, align 4
  br label %600

600:                                              ; preds = %595
  %601 = load i32, ptr %NEXT_PC, align 4
  store i32 %601, ptr %PC, align 4
  %602 = add i32 %601, 5
  store i32 %602, ptr %NEXT_PC, align 4
  %603 = load i32, ptr %NEXT_PC, align 4
  %604 = sub i32 %603, 2479609
  %605 = load i32, ptr %NEXT_PC, align 4
  %606 = load ptr, ptr %MEMORY, align 4
  %607 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %608 = load i32, ptr %607, align 8
  %609 = add i32 %608, -4
  %610 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %611 = load i32, ptr %610, align 8
  %612 = add i32 %609, %611
  %613 = call noundef ptr @__remill_write_memory_32(ptr noundef %606, i32 noundef %612, i32 noundef %605) #2
  store i32 %609, ptr %607, align 8
  %614 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %604, ptr %614, align 8
  store i32 %604, ptr %NEXT_PC, align 4
  store i32 %605, ptr %RETURN_PC, align 4
  store ptr %613, ptr %MEMORY, align 4
  %615 = load ptr, ptr %MEMORY, align 4
  %616 = load i32, ptr %PC, align 4
  %617 = call ptr @sub_778ad0(ptr %state, i32 %616, ptr %615)
  %618 = load i32, ptr %RETURN_PC, align 4
  store i32 %618, ptr %NEXT_PC, align 4
  br label %619

619:                                              ; preds = %600
  %620 = load i32, ptr %NEXT_PC, align 4
  store i32 %620, ptr %PC, align 4
  %621 = add i32 %620, 2
  store i32 %621, ptr %NEXT_PC, align 4
  %622 = load i8, ptr %AL, align 1
  %623 = zext i8 %622 to i32
  %624 = load i8, ptr %AL, align 1
  %625 = zext i8 %624 to i32
  %626 = load ptr, ptr %MEMORY, align 4
  %627 = and i32 %625, %623
  %628 = trunc i32 %627 to i8
  %629 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %629, align 1
  %630 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %628)
  %631 = and i8 %630, 1
  %632 = xor i8 %631, 1
  %633 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %632, ptr %633, align 1
  %634 = and i32 %627, 255
  %635 = icmp eq i8 %628, 0
  %636 = and i32 %623, 255
  %637 = and i32 %625, 255
  %638 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %635, i32 noundef %636, i32 noundef %637, i32 noundef %634) #2
  %639 = zext i1 %638 to i8
  %640 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %639, ptr %640, align 1
  %641 = icmp slt i8 %628, 0
  %642 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %641, i32 noundef %636, i32 noundef %637, i32 noundef %634) #2
  %643 = zext i1 %642 to i8
  %644 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %643, ptr %644, align 1
  %645 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %645, align 1
  %646 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %646, align 1
  %647 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %647, ptr %646, align 1
  store ptr %626, ptr %MEMORY, align 4
  br label %648

648:                                              ; preds = %619
  %649 = load i32, ptr %NEXT_PC, align 4
  store i32 %649, ptr %PC, align 4
  %650 = add i32 %649, 2
  store i32 %650, ptr %NEXT_PC, align 4
  %651 = load i32, ptr %NEXT_PC, align 4
  %652 = add i32 %651, 66
  %653 = load i32, ptr %NEXT_PC, align 4
  %654 = load ptr, ptr %MEMORY, align 4
  %655 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %656 = load i8, ptr %655, align 1
  %657 = icmp eq i8 %656, 0
  %658 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %657) #3
  %659 = zext i1 %658 to i8
  store i8 %659, ptr %BRANCH_TAKEN, align 1
  %660 = select i1 %658, i32 %652, i32 %653
  store i32 %660, ptr %NEXT_PC, align 4
  store ptr %654, ptr %MEMORY, align 4
  %661 = load i8, ptr %BRANCH_TAKEN, align 1
  %662 = icmp eq i8 %661, 1
  br i1 %662, label %663, label %668

663:                                              ; preds = %648
  %664 = load i32, ptr %NEXT_PC, align 4
  store i32 %664, ptr %PC, align 4
  %665 = add i32 %664, 2
  store i32 %665, ptr %NEXT_PC, align 4
  %666 = load i32, ptr %EDI, align 4
  %667 = load ptr, ptr %MEMORY, align 4
  store i32 %666, ptr %EAX, align 4
  store ptr %667, ptr %MEMORY, align 4
  br label %1068

668:                                              ; preds = %648
  %669 = load i32, ptr %NEXT_PC, align 4
  store i32 %669, ptr %PC, align 4
  %670 = add i32 %669, 4
  store i32 %670, ptr %NEXT_PC, align 4
  %671 = load i32, ptr %ESP, align 4
  %672 = load i32, ptr %SSBASE, align 4
  %673 = add i32 %671, 19
  %674 = add i32 %673, %672
  %675 = load i8, ptr %AL, align 1
  %676 = zext i8 %675 to i32
  %677 = load ptr, ptr %MEMORY, align 4
  %678 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %677, i32 noundef %674) #2
  %679 = sub i8 %678, %675
  %680 = zext i8 %678 to i32
  %681 = and i32 %676, 255
  %682 = icmp ult i8 %678, %675
  %683 = zext i8 %679 to i32
  %684 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %682, i32 noundef %680, i32 noundef %681, i32 noundef %683) #2
  %685 = zext i1 %684 to i8
  %686 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %685, ptr %686, align 1
  %687 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %679)
  %688 = and i8 %687, 1
  %689 = xor i8 %688, 1
  %690 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %689, ptr %690, align 1
  %691 = xor i8 %679, %678
  %692 = xor i8 %691, %675
  %693 = lshr i8 %692, 4
  %694 = and i8 %693, 1
  %695 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %694, ptr %695, align 1
  %696 = icmp eq i8 %678, %675
  %697 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %696, i32 noundef %680, i32 noundef %681, i32 noundef %683) #2
  %698 = zext i1 %697 to i8
  %699 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %698, ptr %699, align 1
  %700 = icmp slt i8 %679, 0
  %701 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %700, i32 noundef %680, i32 noundef %681, i32 noundef %683) #2
  %702 = zext i1 %701 to i8
  %703 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %702, ptr %703, align 1
  %704 = xor i8 %678, %675
  %705 = lshr i8 %704, 7
  %706 = lshr i8 %691, 7
  %707 = add nuw nsw i8 %706, %705
  %708 = icmp eq i8 %707, 2
  %709 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %708, i32 noundef %680, i32 noundef %681, i32 noundef %683) #2
  %710 = zext i1 %709 to i8
  %711 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %710, ptr %711, align 1
  store ptr %677, ptr %MEMORY, align 4
  br label %712

712:                                              ; preds = %668
  %713 = load i32, ptr %NEXT_PC, align 4
  store i32 %713, ptr %PC, align 4
  %714 = add i32 %713, 2
  store i32 %714, ptr %NEXT_PC, align 4
  %715 = load i32, ptr %NEXT_PC, align 4
  %716 = add i32 %715, 22
  %717 = load i32, ptr %NEXT_PC, align 4
  %718 = load ptr, ptr %MEMORY, align 4
  %719 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %720 = load i8, ptr %719, align 1
  %721 = icmp ne i8 %720, 0
  %722 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %721) #3
  %723 = zext i1 %722 to i8
  store i8 %723, ptr %BRANCH_TAKEN, align 1
  %724 = select i1 %722, i32 %716, i32 %717
  store i32 %724, ptr %NEXT_PC, align 4
  store ptr %718, ptr %MEMORY, align 4
  %725 = load i8, ptr %BRANCH_TAKEN, align 1
  %726 = icmp eq i8 %725, 1
  br i1 %726, label %727, label %736

727:                                              ; preds = %855, %769, %712
  %728 = load i32, ptr %NEXT_PC, align 4
  store i32 %728, ptr %PC, align 4
  %729 = add i32 %728, 4
  store i32 %729, ptr %NEXT_PC, align 4
  %730 = load i32, ptr %ESP, align 4
  %731 = load i32, ptr %SSBASE, align 4
  %732 = add i32 %730, 20
  %733 = add i32 %732, %731
  %734 = load ptr, ptr %MEMORY, align 4
  %735 = call noundef i32 @__remill_read_memory_32(ptr noundef %734, i32 noundef %733) #2
  store i32 %735, ptr %EAX, align 4
  store ptr %734, ptr %MEMORY, align 4
  br label %535

736:                                              ; preds = %712
  %737 = load i32, ptr %NEXT_PC, align 4
  store i32 %737, ptr %PC, align 4
  %738 = add i32 %737, 6
  store i32 %738, ptr %NEXT_PC, align 4
  %739 = load i32, ptr %EDI, align 4
  %740 = load i32, ptr %DSBASE, align 4
  %741 = add i32 %739, 7788
  %742 = add i32 %741, %740
  %743 = load ptr, ptr %MEMORY, align 4
  %744 = call noundef i32 @__remill_read_memory_32(ptr noundef %743, i32 noundef %742) #2
  store i32 %744, ptr %ECX, align 4
  store ptr %743, ptr %MEMORY, align 4
  br label %745

745:                                              ; preds = %736
  %746 = load i32, ptr %NEXT_PC, align 4
  store i32 %746, ptr %PC, align 4
  %747 = add i32 %746, 2
  store i32 %747, ptr %NEXT_PC, align 4
  %748 = load i32, ptr %ECX, align 4
  %749 = load i32, ptr %ECX, align 4
  %750 = load ptr, ptr %MEMORY, align 4
  %751 = and i32 %749, %748
  %752 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %752, align 1
  %753 = trunc i32 %751 to i8
  %754 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %753)
  %755 = and i8 %754, 1
  %756 = xor i8 %755, 1
  %757 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %756, ptr %757, align 1
  %758 = icmp eq i32 %751, 0
  %759 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %758, i32 noundef %748, i32 noundef %749, i32 noundef %751) #2
  %760 = zext i1 %759 to i8
  %761 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %760, ptr %761, align 1
  %762 = icmp slt i32 %751, 0
  %763 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %762, i32 noundef %748, i32 noundef %749, i32 noundef %751) #2
  %764 = zext i1 %763 to i8
  %765 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %764, ptr %765, align 1
  %766 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %766, align 1
  %767 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %767, align 1
  %768 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %768, ptr %767, align 1
  store ptr %750, ptr %MEMORY, align 4
  br label %769

769:                                              ; preds = %745
  %770 = load i32, ptr %NEXT_PC, align 4
  store i32 %770, ptr %PC, align 4
  %771 = add i32 %770, 2
  store i32 %771, ptr %NEXT_PC, align 4
  %772 = load i32, ptr %NEXT_PC, align 4
  %773 = add i32 %772, 12
  %774 = load i32, ptr %NEXT_PC, align 4
  %775 = load ptr, ptr %MEMORY, align 4
  %776 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %777 = load i8, ptr %776, align 1
  %778 = icmp ne i8 %777, 0
  %779 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %778) #3
  %780 = zext i1 %779 to i8
  store i8 %780, ptr %BRANCH_TAKEN, align 1
  %781 = select i1 %779, i32 %773, i32 %774
  store i32 %781, ptr %NEXT_PC, align 4
  store ptr %775, ptr %MEMORY, align 4
  %782 = load i8, ptr %BRANCH_TAKEN, align 1
  %783 = icmp eq i8 %782, 1
  br i1 %783, label %727, label %784

784:                                              ; preds = %769
  %785 = load i32, ptr %NEXT_PC, align 4
  store i32 %785, ptr %PC, align 4
  %786 = add i32 %785, 2
  store i32 %786, ptr %NEXT_PC, align 4
  %787 = load ptr, ptr %MEMORY, align 4
  %788 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %789 = load i32, ptr %788, align 8
  %790 = add i32 %789, -4
  %791 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %792 = load i32, ptr %791, align 8
  %793 = add i32 %790, %792
  %794 = call noundef ptr @__remill_write_memory_32(ptr noundef %787, i32 noundef %793, i32 noundef 0) #2
  store i32 %790, ptr %788, align 8
  store ptr %794, ptr %MEMORY, align 4
  br label %795

795:                                              ; preds = %784
  %796 = load i32, ptr %NEXT_PC, align 4
  store i32 %796, ptr %PC, align 4
  %797 = add i32 %796, 1
  store i32 %797, ptr %NEXT_PC, align 4
  %798 = load i32, ptr %EBX, align 4
  %799 = load ptr, ptr %MEMORY, align 4
  %800 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %801 = load i32, ptr %800, align 8
  %802 = add i32 %801, -4
  %803 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %804 = load i32, ptr %803, align 8
  %805 = add i32 %802, %804
  %806 = call noundef ptr @__remill_write_memory_32(ptr noundef %799, i32 noundef %805, i32 noundef %798) #2
  store i32 %802, ptr %800, align 8
  store ptr %806, ptr %MEMORY, align 4
  br label %807

807:                                              ; preds = %795
  %808 = load i32, ptr %NEXT_PC, align 4
  store i32 %808, ptr %PC, align 4
  %809 = add i32 %808, 5
  store i32 %809, ptr %NEXT_PC, align 4
  %810 = load i32, ptr %NEXT_PC, align 4
  %811 = sub i32 %810, 2479637
  %812 = load i32, ptr %NEXT_PC, align 4
  %813 = load ptr, ptr %MEMORY, align 4
  %814 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %815 = load i32, ptr %814, align 8
  %816 = add i32 %815, -4
  %817 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %818 = load i32, ptr %817, align 8
  %819 = add i32 %816, %818
  %820 = call noundef ptr @__remill_write_memory_32(ptr noundef %813, i32 noundef %819, i32 noundef %812) #2
  store i32 %816, ptr %814, align 8
  %821 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %811, ptr %821, align 8
  store i32 %811, ptr %NEXT_PC, align 4
  store i32 %812, ptr %RETURN_PC, align 4
  store ptr %820, ptr %MEMORY, align 4
  %822 = load ptr, ptr %MEMORY, align 4
  %823 = load i32, ptr %PC, align 4
  %824 = call ptr @sub_778ad0(ptr %state, i32 %823, ptr %822)
  %825 = load i32, ptr %RETURN_PC, align 4
  store i32 %825, ptr %NEXT_PC, align 4
  br label %826

826:                                              ; preds = %807
  %827 = load i32, ptr %NEXT_PC, align 4
  store i32 %827, ptr %PC, align 4
  %828 = add i32 %827, 2
  store i32 %828, ptr %NEXT_PC, align 4
  %829 = load i8, ptr %AL, align 1
  %830 = zext i8 %829 to i32
  %831 = load i8, ptr %AL, align 1
  %832 = zext i8 %831 to i32
  %833 = load ptr, ptr %MEMORY, align 4
  %834 = and i32 %832, %830
  %835 = trunc i32 %834 to i8
  %836 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %836, align 1
  %837 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %835)
  %838 = and i8 %837, 1
  %839 = xor i8 %838, 1
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %839, ptr %840, align 1
  %841 = and i32 %834, 255
  %842 = icmp eq i8 %835, 0
  %843 = and i32 %830, 255
  %844 = and i32 %832, 255
  %845 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %842, i32 noundef %843, i32 noundef %844, i32 noundef %841) #2
  %846 = zext i1 %845 to i8
  %847 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %846, ptr %847, align 1
  %848 = icmp slt i8 %835, 0
  %849 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %848, i32 noundef %843, i32 noundef %844, i32 noundef %841) #2
  %850 = zext i1 %849 to i8
  %851 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %850, ptr %851, align 1
  %852 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %852, align 1
  %853 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %853, align 1
  %854 = call zeroext i8 @__remill_undefined_8() #3
  store i8 %854, ptr %853, align 1
  store ptr %833, ptr %MEMORY, align 4
  br label %855

855:                                              ; preds = %826
  %856 = load i32, ptr %NEXT_PC, align 4
  store i32 %856, ptr %PC, align 4
  %857 = add i32 %856, 2
  store i32 %857, ptr %NEXT_PC, align 4
  %858 = load i32, ptr %NEXT_PC, align 4
  %859 = add i32 %858, 23
  %860 = load i32, ptr %NEXT_PC, align 4
  %861 = load ptr, ptr %MEMORY, align 4
  %862 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %863 = load i8, ptr %862, align 1
  %864 = icmp eq i8 %863, 0
  %865 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %864) #3
  %866 = zext i1 %865 to i8
  store i8 %866, ptr %BRANCH_TAKEN, align 1
  %867 = select i1 %865, i32 %859, i32 %860
  store i32 %867, ptr %NEXT_PC, align 4
  store ptr %861, ptr %MEMORY, align 4
  %868 = load i8, ptr %BRANCH_TAKEN, align 1
  %869 = icmp eq i8 %868, 1
  br i1 %869, label %870, label %727

870:                                              ; preds = %855
  %871 = load i32, ptr %NEXT_PC, align 4
  store i32 %871, ptr %PC, align 4
  %872 = add i32 %871, 6
  store i32 %872, ptr %NEXT_PC, align 4
  %873 = load i32, ptr %EDI, align 4
  %874 = load i32, ptr %DSBASE, align 4
  %875 = add i32 %873, 7788
  %876 = add i32 %875, %874
  %877 = load ptr, ptr %MEMORY, align 4
  %878 = call noundef i32 @__remill_read_memory_32(ptr noundef %877, i32 noundef %876) #2
  store i32 %878, ptr %EAX, align 4
  store ptr %877, ptr %MEMORY, align 4
  br label %1002

879:                                              ; preds = %535
  %880 = load i32, ptr %NEXT_PC, align 4
  store i32 %880, ptr %PC, align 4
  %881 = add i32 %880, 3
  store i32 %881, ptr %NEXT_PC, align 4
  %882 = load i32, ptr %ESI, align 4
  %883 = load i32, ptr %EAX, align 4
  %884 = load i32, ptr %DSBASE, align 4
  %885 = add i32 %883, 4
  %886 = add i32 %885, %884
  %887 = load ptr, ptr %MEMORY, align 4
  %888 = call noundef i32 @__remill_read_memory_32(ptr noundef %887, i32 noundef %886) #2
  %889 = sub i32 %882, %888
  %890 = icmp ult i32 %882, %888
  %891 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %890, i32 noundef %882, i32 noundef %888, i32 noundef %889) #2
  %892 = zext i1 %891 to i8
  %893 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %892, ptr %893, align 1
  %894 = trunc i32 %889 to i8
  %895 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %894)
  %896 = and i8 %895, 1
  %897 = xor i8 %896, 1
  %898 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %897, ptr %898, align 1
  %899 = xor i32 %889, %882
  %900 = xor i32 %899, %888
  %901 = trunc i32 %900 to i8
  %902 = lshr i8 %901, 4
  %903 = and i8 %902, 1
  %904 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %903, ptr %904, align 1
  %905 = icmp eq i32 %882, %888
  %906 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %905, i32 noundef %882, i32 noundef %888, i32 noundef %889) #2
  %907 = zext i1 %906 to i8
  %908 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %907, ptr %908, align 1
  %909 = icmp slt i32 %889, 0
  %910 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %909, i32 noundef %882, i32 noundef %888, i32 noundef %889) #2
  %911 = zext i1 %910 to i8
  %912 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %911, ptr %912, align 1
  %913 = xor i32 %888, %882
  %914 = lshr i32 %913, 31
  %915 = lshr i32 %899, 31
  %916 = add nuw nsw i32 %915, %914
  %917 = icmp eq i32 %916, 2
  %918 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %917, i32 noundef %882, i32 noundef %888, i32 noundef %889) #2
  %919 = zext i1 %918 to i8
  %920 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %919, ptr %920, align 1
  store ptr %887, ptr %MEMORY, align 4
  br label %921

921:                                              ; preds = %879
  %922 = load i32, ptr %NEXT_PC, align 4
  store i32 %922, ptr %PC, align 4
  %923 = add i32 %922, 2
  store i32 %923, ptr %NEXT_PC, align 4
  %924 = load i32, ptr %NEXT_PC, align 4
  %925 = sub i32 %924, 62
  %926 = load i32, ptr %NEXT_PC, align 4
  %927 = load ptr, ptr %MEMORY, align 4
  %928 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %929 = load i8, ptr %928, align 1
  %930 = icmp eq i8 %929, 0
  %931 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %930) #3
  %932 = zext i1 %931 to i8
  store i8 %932, ptr %BRANCH_TAKEN, align 1
  %933 = select i1 %931, i32 %925, i32 %926
  store i32 %933, ptr %NEXT_PC, align 4
  store ptr %927, ptr %MEMORY, align 4
  %934 = load i8, ptr %BRANCH_TAKEN, align 1
  %935 = icmp eq i8 %934, 1
  br i1 %935, label %482, label %453

936:                                              ; preds = %453
  %937 = load i32, ptr %NEXT_PC, align 4
  store i32 %937, ptr %PC, align 4
  %938 = add i32 %937, 1
  store i32 %938, ptr %NEXT_PC, align 4
  %939 = load ptr, ptr %MEMORY, align 4
  %940 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %941 = load i32, ptr %940, align 8
  %942 = add i32 %941, 4
  store i32 %942, ptr %940, align 8
  %943 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %944 = load i32, ptr %943, align 8
  %945 = add i32 %944, %941
  %946 = call noundef i32 @__remill_read_memory_32(ptr noundef %939, i32 noundef %945) #2
  store i32 %946, ptr %EDI, align 4
  store ptr %939, ptr %MEMORY, align 4
  br label %947

947:                                              ; preds = %936
  %948 = load i32, ptr %NEXT_PC, align 4
  store i32 %948, ptr %PC, align 4
  %949 = add i32 %948, 1
  store i32 %949, ptr %NEXT_PC, align 4
  %950 = load ptr, ptr %MEMORY, align 4
  %951 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %952 = load i32, ptr %951, align 8
  %953 = add i32 %952, 4
  store i32 %953, ptr %951, align 8
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %955 = load i32, ptr %954, align 8
  %956 = add i32 %955, %952
  %957 = call noundef i32 @__remill_read_memory_32(ptr noundef %950, i32 noundef %956) #2
  store i32 %957, ptr %ESI, align 4
  store ptr %950, ptr %MEMORY, align 4
  br label %958

958:                                              ; preds = %947
  %959 = load i32, ptr %NEXT_PC, align 4
  store i32 %959, ptr %PC, align 4
  %960 = add i32 %959, 1
  store i32 %960, ptr %NEXT_PC, align 4
  %961 = load ptr, ptr %MEMORY, align 4
  %962 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %963 = load i32, ptr %962, align 8
  %964 = add i32 %963, 4
  store i32 %964, ptr %962, align 8
  %965 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %966 = load i32, ptr %965, align 8
  %967 = add i32 %966, %963
  %968 = call noundef i32 @__remill_read_memory_32(ptr noundef %961, i32 noundef %967) #2
  store i32 %968, ptr %EBX, align 4
  store ptr %961, ptr %MEMORY, align 4
  br label %969

969:                                              ; preds = %958
  %970 = load i32, ptr %NEXT_PC, align 4
  store i32 %970, ptr %PC, align 4
  %971 = add i32 %970, 2
  store i32 %971, ptr %NEXT_PC, align 4
  %972 = load i32, ptr %EBP, align 4
  %973 = load ptr, ptr %MEMORY, align 4
  store i32 %972, ptr %ESP, align 4
  store ptr %973, ptr %MEMORY, align 4
  br label %974

974:                                              ; preds = %969
  %975 = load i32, ptr %NEXT_PC, align 4
  store i32 %975, ptr %PC, align 4
  %976 = add i32 %975, 1
  store i32 %976, ptr %NEXT_PC, align 4
  %977 = load ptr, ptr %MEMORY, align 4
  %978 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %979 = load i32, ptr %978, align 8
  %980 = add i32 %979, 4
  store i32 %980, ptr %978, align 8
  %981 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %982 = load i32, ptr %981, align 8
  %983 = add i32 %982, %979
  %984 = call noundef i32 @__remill_read_memory_32(ptr noundef %977, i32 noundef %983) #2
  store i32 %984, ptr %EBP, align 4
  store ptr %977, ptr %MEMORY, align 4
  br label %985

985:                                              ; preds = %974
  %986 = load i32, ptr %NEXT_PC, align 4
  store i32 %986, ptr %PC, align 4
  %987 = add i32 %986, 3
  store i32 %987, ptr %NEXT_PC, align 4
  %988 = load ptr, ptr %MEMORY, align 4
  %989 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %990 = load i32, ptr %989, align 8
  %991 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %992 = load i32, ptr %991, align 8
  %993 = add i32 %992, %990
  %994 = call noundef i32 @__remill_read_memory_32(ptr noundef %988, i32 noundef %993) #2
  %995 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %994, ptr %995, align 8
  store i32 %994, ptr %NEXT_PC, align 4
  %996 = load i32, ptr %989, align 8
  %997 = add i32 16, %996
  store i32 %997, ptr %989, align 8
  store ptr %988, ptr %MEMORY, align 4
  %998 = load i32, ptr %NEXT_PC, align 4
  store i32 %998, ptr %PC, align 4
  %999 = load ptr, ptr %MEMORY, align 4
  %1000 = load i32, ptr %PC, align 4
  %1001 = tail call ptr @__remill_function_return(ptr %state, i32 %1000, ptr %999)
  ret ptr %1001

1002:                                             ; preds = %870
  %1003 = load i32, ptr %NEXT_PC, align 4
  store i32 %1003, ptr %PC, align 4
  %1004 = add i32 %1003, 1
  store i32 %1004, ptr %NEXT_PC, align 4
  %1005 = load ptr, ptr %MEMORY, align 4
  %1006 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1007 = load i32, ptr %1006, align 8
  %1008 = add i32 %1007, 4
  store i32 %1008, ptr %1006, align 8
  %1009 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1010 = load i32, ptr %1009, align 8
  %1011 = add i32 %1010, %1007
  %1012 = call noundef i32 @__remill_read_memory_32(ptr noundef %1005, i32 noundef %1011) #2
  store i32 %1012, ptr %EDI, align 4
  store ptr %1005, ptr %MEMORY, align 4
  br label %1013

1013:                                             ; preds = %1002
  %1014 = load i32, ptr %NEXT_PC, align 4
  store i32 %1014, ptr %PC, align 4
  %1015 = add i32 %1014, 1
  store i32 %1015, ptr %NEXT_PC, align 4
  %1016 = load ptr, ptr %MEMORY, align 4
  %1017 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1018 = load i32, ptr %1017, align 8
  %1019 = add i32 %1018, 4
  store i32 %1019, ptr %1017, align 8
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1021 = load i32, ptr %1020, align 8
  %1022 = add i32 %1021, %1018
  %1023 = call noundef i32 @__remill_read_memory_32(ptr noundef %1016, i32 noundef %1022) #2
  store i32 %1023, ptr %ESI, align 4
  store ptr %1016, ptr %MEMORY, align 4
  br label %1024

1024:                                             ; preds = %1013
  %1025 = load i32, ptr %NEXT_PC, align 4
  store i32 %1025, ptr %PC, align 4
  %1026 = add i32 %1025, 1
  store i32 %1026, ptr %NEXT_PC, align 4
  %1027 = load ptr, ptr %MEMORY, align 4
  %1028 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1029 = load i32, ptr %1028, align 8
  %1030 = add i32 %1029, 4
  store i32 %1030, ptr %1028, align 8
  %1031 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1032 = load i32, ptr %1031, align 8
  %1033 = add i32 %1032, %1029
  %1034 = call noundef i32 @__remill_read_memory_32(ptr noundef %1027, i32 noundef %1033) #2
  store i32 %1034, ptr %EBX, align 4
  store ptr %1027, ptr %MEMORY, align 4
  br label %1035

1035:                                             ; preds = %1024
  %1036 = load i32, ptr %NEXT_PC, align 4
  store i32 %1036, ptr %PC, align 4
  %1037 = add i32 %1036, 2
  store i32 %1037, ptr %NEXT_PC, align 4
  %1038 = load i32, ptr %EBP, align 4
  %1039 = load ptr, ptr %MEMORY, align 4
  store i32 %1038, ptr %ESP, align 4
  store ptr %1039, ptr %MEMORY, align 4
  br label %1040

1040:                                             ; preds = %1035
  %1041 = load i32, ptr %NEXT_PC, align 4
  store i32 %1041, ptr %PC, align 4
  %1042 = add i32 %1041, 1
  store i32 %1042, ptr %NEXT_PC, align 4
  %1043 = load ptr, ptr %MEMORY, align 4
  %1044 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1045 = load i32, ptr %1044, align 8
  %1046 = add i32 %1045, 4
  store i32 %1046, ptr %1044, align 8
  %1047 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1048 = load i32, ptr %1047, align 8
  %1049 = add i32 %1048, %1045
  %1050 = call noundef i32 @__remill_read_memory_32(ptr noundef %1043, i32 noundef %1049) #2
  store i32 %1050, ptr %EBP, align 4
  store ptr %1043, ptr %MEMORY, align 4
  br label %1051

1051:                                             ; preds = %1040
  %1052 = load i32, ptr %NEXT_PC, align 4
  store i32 %1052, ptr %PC, align 4
  %1053 = add i32 %1052, 3
  store i32 %1053, ptr %NEXT_PC, align 4
  %1054 = load ptr, ptr %MEMORY, align 4
  %1055 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1056 = load i32, ptr %1055, align 8
  %1057 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1058 = load i32, ptr %1057, align 8
  %1059 = add i32 %1058, %1056
  %1060 = call noundef i32 @__remill_read_memory_32(ptr noundef %1054, i32 noundef %1059) #2
  %1061 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1060, ptr %1061, align 8
  store i32 %1060, ptr %NEXT_PC, align 4
  %1062 = load i32, ptr %1055, align 8
  %1063 = add i32 16, %1062
  store i32 %1063, ptr %1055, align 8
  store ptr %1054, ptr %MEMORY, align 4
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = load ptr, ptr %MEMORY, align 4
  %1066 = load i32, ptr %PC, align 4
  %1067 = tail call ptr @__remill_function_return(ptr %state, i32 %1066, ptr %1065)
  ret ptr %1067

1068:                                             ; preds = %663
  %1069 = load i32, ptr %NEXT_PC, align 4
  store i32 %1069, ptr %PC, align 4
  %1070 = add i32 %1069, 1
  store i32 %1070, ptr %NEXT_PC, align 4
  %1071 = load ptr, ptr %MEMORY, align 4
  %1072 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1073 = load i32, ptr %1072, align 8
  %1074 = add i32 %1073, 4
  store i32 %1074, ptr %1072, align 8
  %1075 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1076 = load i32, ptr %1075, align 8
  %1077 = add i32 %1076, %1073
  %1078 = call noundef i32 @__remill_read_memory_32(ptr noundef %1071, i32 noundef %1077) #2
  store i32 %1078, ptr %EDI, align 4
  store ptr %1071, ptr %MEMORY, align 4
  br label %1079

1079:                                             ; preds = %1068
  %1080 = load i32, ptr %NEXT_PC, align 4
  store i32 %1080, ptr %PC, align 4
  %1081 = add i32 %1080, 1
  store i32 %1081, ptr %NEXT_PC, align 4
  %1082 = load ptr, ptr %MEMORY, align 4
  %1083 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1084 = load i32, ptr %1083, align 8
  %1085 = add i32 %1084, 4
  store i32 %1085, ptr %1083, align 8
  %1086 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1087 = load i32, ptr %1086, align 8
  %1088 = add i32 %1087, %1084
  %1089 = call noundef i32 @__remill_read_memory_32(ptr noundef %1082, i32 noundef %1088) #2
  store i32 %1089, ptr %ESI, align 4
  store ptr %1082, ptr %MEMORY, align 4
  br label %1090

1090:                                             ; preds = %1079
  %1091 = load i32, ptr %NEXT_PC, align 4
  store i32 %1091, ptr %PC, align 4
  %1092 = add i32 %1091, 1
  store i32 %1092, ptr %NEXT_PC, align 4
  %1093 = load ptr, ptr %MEMORY, align 4
  %1094 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1095 = load i32, ptr %1094, align 8
  %1096 = add i32 %1095, 4
  store i32 %1096, ptr %1094, align 8
  %1097 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1098 = load i32, ptr %1097, align 8
  %1099 = add i32 %1098, %1095
  %1100 = call noundef i32 @__remill_read_memory_32(ptr noundef %1093, i32 noundef %1099) #2
  store i32 %1100, ptr %EBX, align 4
  store ptr %1093, ptr %MEMORY, align 4
  br label %1101

1101:                                             ; preds = %1090
  %1102 = load i32, ptr %NEXT_PC, align 4
  store i32 %1102, ptr %PC, align 4
  %1103 = add i32 %1102, 2
  store i32 %1103, ptr %NEXT_PC, align 4
  %1104 = load i32, ptr %EBP, align 4
  %1105 = load ptr, ptr %MEMORY, align 4
  store i32 %1104, ptr %ESP, align 4
  store ptr %1105, ptr %MEMORY, align 4
  br label %1106

1106:                                             ; preds = %1101
  %1107 = load i32, ptr %NEXT_PC, align 4
  store i32 %1107, ptr %PC, align 4
  %1108 = add i32 %1107, 1
  store i32 %1108, ptr %NEXT_PC, align 4
  %1109 = load ptr, ptr %MEMORY, align 4
  %1110 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1111 = load i32, ptr %1110, align 8
  %1112 = add i32 %1111, 4
  store i32 %1112, ptr %1110, align 8
  %1113 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1114 = load i32, ptr %1113, align 8
  %1115 = add i32 %1114, %1111
  %1116 = call noundef i32 @__remill_read_memory_32(ptr noundef %1109, i32 noundef %1115) #2
  store i32 %1116, ptr %EBP, align 4
  store ptr %1109, ptr %MEMORY, align 4
  br label %1117

1117:                                             ; preds = %1106
  %1118 = load i32, ptr %NEXT_PC, align 4
  store i32 %1118, ptr %PC, align 4
  %1119 = add i32 %1118, 3
  store i32 %1119, ptr %NEXT_PC, align 4
  %1120 = load ptr, ptr %MEMORY, align 4
  %1121 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1122 = load i32, ptr %1121, align 8
  %1123 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1124 = load i32, ptr %1123, align 8
  %1125 = add i32 %1124, %1122
  %1126 = call noundef i32 @__remill_read_memory_32(ptr noundef %1120, i32 noundef %1125) #2
  %1127 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1126, ptr %1127, align 8
  store i32 %1126, ptr %NEXT_PC, align 4
  %1128 = load i32, ptr %1121, align 8
  %1129 = add i32 16, %1128
  store i32 %1129, ptr %1121, align 8
  store ptr %1120, ptr %MEMORY, align 4
  %1130 = load i32, ptr %NEXT_PC, align 4
  store i32 %1130, ptr %PC, align 4
  %1131 = load ptr, ptr %MEMORY, align 4
  %1132 = load i32, ptr %PC, align 4
  %1133 = tail call ptr @__remill_function_return(ptr %state, i32 %1132, ptr %1131)
  ret ptr %1133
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
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

declare ptr @sub_737810(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_778ad0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nobuiltin nounwind "no-builtins" }
attributes #3 = { alwaysinline nobuiltin nounwind "no-builtins" }
