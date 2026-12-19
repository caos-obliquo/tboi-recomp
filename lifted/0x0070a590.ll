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

define ptr @sub_70a590(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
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
  %20 = add i32 %19, 5
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %DSBASE, align 4
  %22 = add i32 13218196, %21
  %23 = load ptr, ptr %MEMORY, align 4
  %24 = call noundef i32 @__remill_read_memory_32(ptr noundef %23, i32 noundef %22) #3
  store i32 %24, ptr %EAX, align 4
  store ptr %23, ptr %MEMORY, align 4
  br label %25

25:                                               ; preds = %18
  %26 = load i32, ptr %NEXT_PC, align 4
  store i32 %26, ptr %PC, align 4
  %27 = add i32 %26, 3
  store i32 %27, ptr %NEXT_PC, align 4
  %28 = load i32, ptr %ESP, align 4
  %29 = load ptr, ptr %MEMORY, align 4
  %30 = sub i32 %28, 8
  store i32 %30, ptr %ESP, align 4
  %31 = icmp ult i32 %28, 8
  %32 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %31, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %33 = zext i1 %32 to i8
  %34 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %33, ptr %34, align 1
  %35 = trunc i32 %30 to i8
  %36 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %35)
  %37 = and i8 %36, 1
  %38 = xor i8 %37, 1
  %39 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %38, ptr %39, align 1
  %40 = xor i32 %30, %28
  %41 = xor i32 %40, 8
  %42 = trunc i32 %41 to i8
  %43 = lshr i8 %42, 4
  %44 = and i8 %43, 1
  %45 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %44, ptr %45, align 1
  %46 = icmp eq i32 %28, 8
  %47 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %46, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %48 = zext i1 %47 to i8
  %49 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %48, ptr %49, align 1
  %50 = icmp slt i32 %30, 0
  %51 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %50, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %52 = zext i1 %51 to i8
  %53 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %52, ptr %53, align 1
  %54 = xor i32 8, %28
  %55 = lshr i32 %54, 31
  %56 = lshr i32 %40, 31
  %57 = add nuw nsw i32 %56, %55
  %58 = icmp eq i32 %57, 2
  %59 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %58, i32 noundef %28, i32 noundef 8, i32 noundef %30) #3
  %60 = zext i1 %59 to i8
  %61 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %60, ptr %61, align 1
  store ptr %29, ptr %MEMORY, align 4
  br label %62

62:                                               ; preds = %25
  %63 = load i32, ptr %NEXT_PC, align 4
  store i32 %63, ptr %PC, align 4
  %64 = add i32 %63, 3
  store i32 %64, ptr %NEXT_PC, align 4
  %65 = load i32, ptr %EBP, align 4
  %66 = load i32, ptr %SSBASE, align 4
  %67 = add i32 %65, 8
  %68 = add i32 %67, %66
  %69 = load ptr, ptr %MEMORY, align 4
  %70 = call noundef i32 @__remill_read_memory_32(ptr noundef %69, i32 noundef %68) #3
  store i32 %70, ptr %EDX, align 4
  store ptr %69, ptr %MEMORY, align 4
  br label %71

71:                                               ; preds = %62
  %72 = load i32, ptr %NEXT_PC, align 4
  store i32 %72, ptr %PC, align 4
  %73 = add i32 %72, 1
  store i32 %73, ptr %NEXT_PC, align 4
  %74 = load i32, ptr %EBX, align 4
  %75 = load ptr, ptr %MEMORY, align 4
  %76 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %77 = load i32, ptr %76, align 8
  %78 = add i32 %77, -4
  %79 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %80 = load i32, ptr %79, align 8
  %81 = add i32 %78, %80
  %82 = call noundef ptr @__remill_write_memory_32(ptr noundef %75, i32 noundef %81, i32 noundef %74) #3
  store i32 %78, ptr %76, align 8
  store ptr %82, ptr %MEMORY, align 4
  br label %83

83:                                               ; preds = %71
  %84 = load i32, ptr %NEXT_PC, align 4
  store i32 %84, ptr %PC, align 4
  %85 = add i32 %84, 1
  store i32 %85, ptr %NEXT_PC, align 4
  %86 = load i32, ptr %ESI, align 4
  %87 = load ptr, ptr %MEMORY, align 4
  %88 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %89 = load i32, ptr %88, align 8
  %90 = add i32 %89, -4
  %91 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %92 = load i32, ptr %91, align 8
  %93 = add i32 %90, %92
  %94 = call noundef ptr @__remill_write_memory_32(ptr noundef %87, i32 noundef %93, i32 noundef %86) #3
  store i32 %90, ptr %88, align 8
  store ptr %94, ptr %MEMORY, align 4
  br label %95

95:                                               ; preds = %83
  %96 = load i32, ptr %NEXT_PC, align 4
  store i32 %96, ptr %PC, align 4
  %97 = add i32 %96, 2
  store i32 %97, ptr %NEXT_PC, align 4
  %98 = load i32, ptr %ECX, align 4
  %99 = load ptr, ptr %MEMORY, align 4
  store i32 %98, ptr %ESI, align 4
  store ptr %99, ptr %MEMORY, align 4
  br label %100

100:                                              ; preds = %95
  %101 = load i32, ptr %NEXT_PC, align 4
  store i32 %101, ptr %PC, align 4
  %102 = add i32 %101, 1
  store i32 %102, ptr %NEXT_PC, align 4
  %103 = load i32, ptr %EDI, align 4
  %104 = load ptr, ptr %MEMORY, align 4
  %105 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %106 = load i32, ptr %105, align 8
  %107 = add i32 %106, -4
  %108 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %109 = load i32, ptr %108, align 8
  %110 = add i32 %107, %109
  %111 = call noundef ptr @__remill_write_memory_32(ptr noundef %104, i32 noundef %110, i32 noundef %103) #3
  store i32 %107, ptr %105, align 8
  store ptr %111, ptr %MEMORY, align 4
  br label %112

112:                                              ; preds = %100
  %113 = load i32, ptr %NEXT_PC, align 4
  store i32 %113, ptr %PC, align 4
  %114 = add i32 %113, 6
  store i32 %114, ptr %NEXT_PC, align 4
  %115 = load i32, ptr %ESI, align 4
  %116 = load i32, ptr %DSBASE, align 4
  %117 = add i32 %115, 156952
  %118 = add i32 %117, %116
  %119 = load i32, ptr %EDX, align 4
  %120 = load ptr, ptr %MEMORY, align 4
  %121 = call noundef ptr @__remill_write_memory_32(ptr noundef %120, i32 noundef %118, i32 noundef %119) #3
  store ptr %121, ptr %MEMORY, align 4
  br label %122

122:                                              ; preds = %112
  %123 = load i32, ptr %NEXT_PC, align 4
  store i32 %123, ptr %PC, align 4
  %124 = add i32 %123, 7
  store i32 %124, ptr %NEXT_PC, align 4
  %125 = load i32, ptr %EAX, align 4
  %126 = load i32, ptr %DSBASE, align 4
  %127 = add i32 %125, 173662
  %128 = add i32 %127, %126
  %129 = load ptr, ptr %MEMORY, align 4
  %130 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %129, i32 noundef %128) #3
  %131 = zext i8 %130 to i32
  %132 = zext i8 %130 to i32
  %133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %134 = zext i1 %133 to i8
  %135 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %134, ptr %135, align 1
  %136 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %130)
  %137 = and i8 %136, 1
  %138 = xor i8 %137, 1
  %139 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %138, ptr %139, align 1
  %140 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %140, align 1
  %141 = icmp eq i8 %130, 0
  %142 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %141, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %143 = zext i1 %142 to i8
  %144 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %143, ptr %144, align 1
  %145 = icmp slt i8 %130, 0
  %146 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %145, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %147 = zext i1 %146 to i8
  %148 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %147, ptr %148, align 1
  %149 = lshr i8 %130, 7
  %150 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %131, i32 noundef 0, i32 noundef %132) #3
  %151 = zext i1 %150 to i8
  %152 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %151, ptr %152, align 1
  store ptr %129, ptr %MEMORY, align 4
  br label %153

153:                                              ; preds = %122
  %154 = load i32, ptr %NEXT_PC, align 4
  store i32 %154, ptr %PC, align 4
  %155 = add i32 %154, 6
  store i32 %155, ptr %NEXT_PC, align 4
  %156 = load i32, ptr %NEXT_PC, align 4
  %157 = add i32 %156, 196
  %158 = load i32, ptr %NEXT_PC, align 4
  %159 = load ptr, ptr %MEMORY, align 4
  %160 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %161 = load i8, ptr %160, align 1
  %162 = icmp ne i8 %161, 0
  %163 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %162) #4
  %164 = zext i1 %163 to i8
  store i8 %164, ptr %BRANCH_TAKEN, align 1
  %165 = select i1 %163, i32 %157, i32 %158
  store i32 %165, ptr %NEXT_PC, align 4
  store ptr %159, ptr %MEMORY, align 4
  %166 = load i8, ptr %BRANCH_TAKEN, align 1
  %167 = icmp eq i8 %166, 1
  br i1 %167, label %168, label %173

168:                                              ; preds = %309, %153
  %169 = load i32, ptr %NEXT_PC, align 4
  store i32 %169, ptr %PC, align 4
  %170 = load ptr, ptr %MEMORY, align 4
  %171 = load i32, ptr %PC, align 4
  %172 = tail call ptr @__remill_missing_block(ptr %state, i32 %171, ptr %170)
  ret ptr %172

173:                                              ; preds = %153
  %174 = load i32, ptr %NEXT_PC, align 4
  store i32 %174, ptr %PC, align 4
  %175 = add i32 %174, 6
  store i32 %175, ptr %NEXT_PC, align 4
  %176 = load i32, ptr %ESI, align 4
  %177 = load i32, ptr %DSBASE, align 4
  %178 = add i32 %176, 113324
  %179 = add i32 %178, %177
  %180 = load ptr, ptr %MEMORY, align 4
  %181 = call noundef i32 @__remill_read_memory_32(ptr noundef %180, i32 noundef %179) #3
  store i32 %181, ptr %ECX, align 4
  store ptr %180, ptr %MEMORY, align 4
  br label %182

182:                                              ; preds = %173
  %183 = load i32, ptr %NEXT_PC, align 4
  store i32 %183, ptr %PC, align 4
  %184 = add i32 %183, 2
  store i32 %184, ptr %NEXT_PC, align 4
  %185 = load i32, ptr %EDI, align 4
  %186 = load i32, ptr %EDI, align 4
  %187 = load ptr, ptr %MEMORY, align 4
  %188 = xor i32 %186, %185
  store i32 %188, ptr %EDI, align 4
  %189 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %189, align 1
  %190 = trunc i32 %188 to i8
  %191 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %190)
  %192 = and i8 %191, 1
  %193 = xor i8 %192, 1
  %194 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %193, ptr %194, align 1
  %195 = icmp eq i32 %185, %186
  %196 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %195, i32 noundef %185, i32 noundef %186, i32 noundef %188) #3
  %197 = zext i1 %196 to i8
  %198 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %197, ptr %198, align 1
  %199 = icmp slt i32 %188, 0
  %200 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %199, i32 noundef %185, i32 noundef %186, i32 noundef %188) #3
  %201 = zext i1 %200 to i8
  %202 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %201, ptr %202, align 1
  %203 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %203, align 1
  %204 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %204, align 1
  %205 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %205, ptr %204, align 1
  store ptr %187, ptr %MEMORY, align 4
  br label %206

206:                                              ; preds = %182
  %207 = load i32, ptr %NEXT_PC, align 4
  store i32 %207, ptr %PC, align 4
  %208 = add i32 %207, 6
  store i32 %208, ptr %NEXT_PC, align 4
  %209 = load i32, ptr %ESI, align 4
  %210 = load i32, ptr %DSBASE, align 4
  %211 = add i32 %209, 113320
  %212 = add i32 %211, %210
  %213 = load ptr, ptr %MEMORY, align 4
  %214 = call noundef i32 @__remill_read_memory_32(ptr noundef %213, i32 noundef %212) #3
  store i32 %214, ptr %EBX, align 4
  store ptr %213, ptr %MEMORY, align 4
  br label %215

215:                                              ; preds = %206
  %216 = load i32, ptr %NEXT_PC, align 4
  store i32 %216, ptr %PC, align 4
  %217 = add i32 %216, 2
  store i32 %217, ptr %NEXT_PC, align 4
  %218 = load i32, ptr %ECX, align 4
  %219 = load ptr, ptr %MEMORY, align 4
  store i32 %218, ptr %EAX, align 4
  store ptr %219, ptr %MEMORY, align 4
  br label %220

220:                                              ; preds = %215
  %221 = load i32, ptr %NEXT_PC, align 4
  store i32 %221, ptr %PC, align 4
  %222 = add i32 %221, 2
  store i32 %222, ptr %NEXT_PC, align 4
  %223 = load i32, ptr %EAX, align 4
  %224 = load i32, ptr %EBX, align 4
  %225 = load ptr, ptr %MEMORY, align 4
  %226 = sub i32 %223, %224
  store i32 %226, ptr %EAX, align 4
  %227 = icmp ult i32 %223, %224
  %228 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %227, i32 noundef %223, i32 noundef %224, i32 noundef %226) #3
  %229 = zext i1 %228 to i8
  %230 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %229, ptr %230, align 1
  %231 = trunc i32 %226 to i8
  %232 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %231)
  %233 = and i8 %232, 1
  %234 = xor i8 %233, 1
  %235 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %234, ptr %235, align 1
  %236 = xor i32 %226, %223
  %237 = xor i32 %236, %224
  %238 = trunc i32 %237 to i8
  %239 = lshr i8 %238, 4
  %240 = and i8 %239, 1
  %241 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %240, ptr %241, align 1
  %242 = icmp eq i32 %223, %224
  %243 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %242, i32 noundef %223, i32 noundef %224, i32 noundef %226) #3
  %244 = zext i1 %243 to i8
  %245 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %244, ptr %245, align 1
  %246 = icmp slt i32 %226, 0
  %247 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %246, i32 noundef %223, i32 noundef %224, i32 noundef %226) #3
  %248 = zext i1 %247 to i8
  %249 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %248, ptr %249, align 1
  %250 = xor i32 %224, %223
  %251 = lshr i32 %250, 31
  %252 = lshr i32 %236, 31
  %253 = add nuw nsw i32 %252, %251
  %254 = icmp eq i32 %253, 2
  %255 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %254, i32 noundef %223, i32 noundef %224, i32 noundef %226) #3
  %256 = zext i1 %255 to i8
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %256, ptr %257, align 1
  store ptr %225, ptr %MEMORY, align 4
  br label %258

258:                                              ; preds = %220
  %259 = load i32, ptr %NEXT_PC, align 4
  store i32 %259, ptr %PC, align 4
  %260 = add i32 %259, 3
  store i32 %260, ptr %NEXT_PC, align 4
  %261 = load i32, ptr %EAX, align 4
  %262 = load ptr, ptr %MEMORY, align 4
  %263 = ashr i32 %261, 1
  %264 = call zeroext i8 @__remill_undefined_8() #4
  %265 = icmp ne i8 %264, 0
  %266 = zext i1 %265 to i8
  %267 = ashr i32 %263, 1
  store i32 %267, ptr %EAX, align 4
  %268 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %269 = trunc i32 %263 to i8
  %270 = and i8 %269, 1
  store i8 %270, ptr %268, align 1
  %271 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %272 = trunc i32 %267 to i8
  %273 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %272)
  %274 = and i8 %273, 1
  %275 = xor i8 %274, 1
  store i8 %275, ptr %271, align 1
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %277 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %277, ptr %276, align 1
  %278 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %279 = icmp eq i32 %267, 0
  %280 = zext i1 %279 to i8
  store i8 %280, ptr %278, align 1
  %281 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %282 = lshr i32 %267, 31
  %283 = trunc nuw nsw i32 %282 to i8
  store i8 %283, ptr %281, align 1
  %284 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %266, ptr %284, align 1
  store ptr %262, ptr %MEMORY, align 4
  br label %285

285:                                              ; preds = %258
  %286 = load i32, ptr %NEXT_PC, align 4
  store i32 %286, ptr %PC, align 4
  %287 = add i32 %286, 2
  store i32 %287, ptr %NEXT_PC, align 4
  %288 = load i32, ptr %EAX, align 4
  %289 = load i32, ptr %EAX, align 4
  %290 = load ptr, ptr %MEMORY, align 4
  %291 = and i32 %289, %288
  %292 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %292, align 1
  %293 = trunc i32 %291 to i8
  %294 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %293)
  %295 = and i8 %294, 1
  %296 = xor i8 %295, 1
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %296, ptr %297, align 1
  %298 = icmp eq i32 %291, 0
  %299 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %298, i32 noundef %288, i32 noundef %289, i32 noundef %291) #3
  %300 = zext i1 %299 to i8
  %301 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %300, ptr %301, align 1
  %302 = icmp slt i32 %291, 0
  %303 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %302, i32 noundef %288, i32 noundef %289, i32 noundef %291) #3
  %304 = zext i1 %303 to i8
  %305 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %304, ptr %305, align 1
  %306 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %306, align 1
  %307 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %307, align 1
  %308 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %308, ptr %307, align 1
  store ptr %290, ptr %MEMORY, align 4
  br label %309

309:                                              ; preds = %285
  %310 = load i32, ptr %NEXT_PC, align 4
  store i32 %310, ptr %PC, align 4
  %311 = add i32 %310, 6
  store i32 %311, ptr %NEXT_PC, align 4
  %312 = load i32, ptr %NEXT_PC, align 4
  %313 = add i32 %312, 167
  %314 = load i32, ptr %NEXT_PC, align 4
  %315 = load ptr, ptr %MEMORY, align 4
  %316 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %317 = load i8, ptr %316, align 1
  %318 = icmp ne i8 %317, 0
  %319 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %318) #4
  %320 = zext i1 %319 to i8
  store i8 %320, ptr %BRANCH_TAKEN, align 1
  %321 = select i1 %319, i32 %313, i32 %314
  store i32 %321, ptr %NEXT_PC, align 4
  store ptr %315, ptr %MEMORY, align 4
  %322 = load i8, ptr %BRANCH_TAKEN, align 1
  %323 = icmp eq i8 %322, 1
  br i1 %323, label %168, label %324

324:                                              ; preds = %309
  %325 = load i32, ptr %NEXT_PC, align 4
  store i32 %325, ptr %PC, align 4
  %326 = add i32 %325, 4
  store i32 %326, ptr %NEXT_PC, align 4
  %327 = load i32, ptr %EDX, align 4
  %328 = load ptr, ptr %MEMORY, align 4
  store i32 %327, ptr %XMM1, align 1
  %329 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store i32 0, ptr %329, align 1
  %330 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store i32 0, ptr %330, align 1
  %331 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store i32 0, ptr %331, align 1
  store ptr %328, ptr %MEMORY, align 4
  br label %332

332:                                              ; preds = %324
  %333 = load i32, ptr %NEXT_PC, align 4
  store i32 %333, ptr %PC, align 4
  %334 = add i32 %333, 2
  store i32 %334, ptr %NEXT_PC, align 4
  %335 = load i32, ptr %EBX, align 4
  %336 = load ptr, ptr %MEMORY, align 4
  store i32 %335, ptr %EDX, align 4
  store ptr %336, ptr %MEMORY, align 4
  br label %337

337:                                              ; preds = %332
  %338 = load i32, ptr %NEXT_PC, align 4
  store i32 %338, ptr %PC, align 4
  %339 = add i32 %338, 3
  store i32 %339, ptr %NEXT_PC, align 4
  %340 = load ptr, ptr %MEMORY, align 4
  %341 = load i32, ptr %XMM1, align 1
  %342 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %343 = load i32, ptr %342, align 1
  %344 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %345 = load i32, ptr %344, align 1
  %346 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %347 = load i32, ptr %346, align 1
  %348 = sitofp i32 %341 to float
  %349 = sitofp i32 %343 to float
  %350 = sitofp i32 %345 to float
  %351 = sitofp i32 %347 to float
  store float %348, ptr %XMM1, align 1
  %352 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %349, ptr %352, align 1
  %353 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %350, ptr %353, align 1
  %354 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %351, ptr %354, align 1
  store ptr %340, ptr %MEMORY, align 4
  br label %355

355:                                              ; preds = %337
  %356 = load i32, ptr %NEXT_PC, align 4
  store i32 %356, ptr %PC, align 4
  %357 = add i32 %356, 8
  store i32 %357, ptr %NEXT_PC, align 4
  %358 = load i32, ptr %DSBASE, align 4
  %359 = add i32 12384964, %358
  %360 = load ptr, ptr %MEMORY, align 4
  %361 = load float, ptr %XMM1, align 1
  %362 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %363 = load float, ptr %362, align 1
  %364 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %365 = load float, ptr %364, align 1
  %366 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %367 = load float, ptr %366, align 1
  %368 = call float @__remill_read_memory_f32(ptr noundef %360, i32 noundef %359) #3
  %369 = add i32 %359, 4
  %370 = call float @__remill_read_memory_f32(ptr noundef %360, i32 noundef %369) #3
  %371 = add i32 %359, 8
  %372 = call float @__remill_read_memory_f32(ptr noundef %360, i32 noundef %371) #3
  %373 = add i32 %359, 12
  %374 = call float @__remill_read_memory_f32(ptr noundef %360, i32 noundef %373) #3
  %375 = fdiv float %361, %368
  store float %375, ptr %XMM1, align 1
  %376 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %363, ptr %376, align 1
  %377 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %365, ptr %377, align 1
  %378 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %367, ptr %378, align 1
  store ptr %360, ptr %MEMORY, align 4
  br label %379

379:                                              ; preds = %355
  %380 = load i32, ptr %NEXT_PC, align 4
  store i32 %380, ptr %PC, align 4
  %381 = add i32 %380, 5
  store i32 %381, ptr %NEXT_PC, align 4
  %382 = load i32, ptr %EBP, align 4
  %383 = load i32, ptr %SSBASE, align 4
  %384 = add i32 %382, 8
  %385 = add i32 %384, %383
  %386 = load ptr, ptr %MEMORY, align 4
  %387 = load float, ptr %XMM1, align 1
  %388 = call noundef ptr @__remill_write_memory_f32(ptr noundef %386, i32 noundef %385, float noundef %387) #3
  store ptr %388, ptr %MEMORY, align 4
  br label %389

389:                                              ; preds = %379
  %390 = load i32, ptr %NEXT_PC, align 4
  store i32 %390, ptr %PC, align 4
  %391 = add i32 %390, 7
  store i32 %391, ptr %NEXT_PC, align 4
  %392 = load i32, ptr %EAX, align 4
  %393 = load i32, ptr %DSBASE, align 4
  %394 = add i32 %392, %393
  %395 = load ptr, ptr %MEMORY, align 4
  store ptr %395, ptr %MEMORY, align 4
  br label %396

396:                                              ; preds = %389
  %397 = load i32, ptr %NEXT_PC, align 4
  store i32 %397, ptr %PC, align 4
  %398 = add i32 %397, 2
  store i32 %398, ptr %NEXT_PC, align 4
  %399 = load i32, ptr %ECX, align 4
  %400 = load ptr, ptr %MEMORY, align 4
  store i32 %399, ptr %EAX, align 4
  store ptr %400, ptr %MEMORY, align 4
  br label %401

401:                                              ; preds = %396
  %402 = load i32, ptr %NEXT_PC, align 4
  store i32 %402, ptr %PC, align 4
  %403 = add i32 %402, 2
  store i32 %403, ptr %NEXT_PC, align 4
  %404 = load i32, ptr %EAX, align 4
  %405 = load i32, ptr %EBX, align 4
  %406 = load ptr, ptr %MEMORY, align 4
  %407 = sub i32 %404, %405
  store i32 %407, ptr %EAX, align 4
  %408 = icmp ult i32 %404, %405
  %409 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %408, i32 noundef %404, i32 noundef %405, i32 noundef %407) #3
  %410 = zext i1 %409 to i8
  %411 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %410, ptr %411, align 1
  %412 = trunc i32 %407 to i8
  %413 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %412)
  %414 = and i8 %413, 1
  %415 = xor i8 %414, 1
  %416 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %415, ptr %416, align 1
  %417 = xor i32 %407, %404
  %418 = xor i32 %417, %405
  %419 = trunc i32 %418 to i8
  %420 = lshr i8 %419, 4
  %421 = and i8 %420, 1
  %422 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %421, ptr %422, align 1
  %423 = icmp eq i32 %404, %405
  %424 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %423, i32 noundef %404, i32 noundef %405, i32 noundef %407) #3
  %425 = zext i1 %424 to i8
  %426 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %425, ptr %426, align 1
  %427 = icmp slt i32 %407, 0
  %428 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %427, i32 noundef %404, i32 noundef %405, i32 noundef %407) #3
  %429 = zext i1 %428 to i8
  %430 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %429, ptr %430, align 1
  %431 = xor i32 %405, %404
  %432 = lshr i32 %431, 31
  %433 = lshr i32 %417, 31
  %434 = add nuw nsw i32 %433, %432
  %435 = icmp eq i32 %434, 2
  %436 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %435, i32 noundef %404, i32 noundef %405, i32 noundef %407) #3
  %437 = zext i1 %436 to i8
  %438 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %437, ptr %438, align 1
  store ptr %406, ptr %MEMORY, align 4
  br label %439

439:                                              ; preds = %401
  %440 = load i32, ptr %NEXT_PC, align 4
  store i32 %440, ptr %PC, align 4
  %441 = add i32 %440, 3
  store i32 %441, ptr %NEXT_PC, align 4
  %442 = load i32, ptr %EAX, align 4
  %443 = load ptr, ptr %MEMORY, align 4
  %444 = ashr i32 %442, 1
  %445 = call zeroext i8 @__remill_undefined_8() #4
  %446 = icmp ne i8 %445, 0
  %447 = zext i1 %446 to i8
  %448 = ashr i32 %444, 1
  store i32 %448, ptr %EAX, align 4
  %449 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %450 = trunc i32 %444 to i8
  %451 = and i8 %450, 1
  store i8 %451, ptr %449, align 1
  %452 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %453 = trunc i32 %448 to i8
  %454 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %453)
  %455 = and i8 %454, 1
  %456 = xor i8 %455, 1
  store i8 %456, ptr %452, align 1
  %457 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %458 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %458, ptr %457, align 1
  %459 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %460 = icmp eq i32 %448, 0
  %461 = zext i1 %460 to i8
  store i8 %461, ptr %459, align 1
  %462 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %463 = lshr i32 %448, 31
  %464 = trunc nuw nsw i32 %463 to i8
  store i8 %464, ptr %462, align 1
  %465 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %447, ptr %465, align 1
  store ptr %443, ptr %MEMORY, align 4
  br label %466

466:                                              ; preds = %439
  %467 = load i32, ptr %NEXT_PC, align 4
  store i32 %467, ptr %PC, align 4
  %468 = add i32 %467, 2
  store i32 %468, ptr %NEXT_PC, align 4
  %469 = load i32, ptr %EAX, align 4
  %470 = load i32, ptr %EAX, align 4
  %471 = load ptr, ptr %MEMORY, align 4
  %472 = and i32 %470, %469
  %473 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %473, align 1
  %474 = trunc i32 %472 to i8
  %475 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %474)
  %476 = and i8 %475, 1
  %477 = xor i8 %476, 1
  %478 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %477, ptr %478, align 1
  %479 = icmp eq i32 %472, 0
  %480 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %479, i32 noundef %469, i32 noundef %470, i32 noundef %472) #3
  %481 = zext i1 %480 to i8
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %481, ptr %482, align 1
  %483 = icmp slt i32 %472, 0
  %484 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %483, i32 noundef %469, i32 noundef %470, i32 noundef %472) #3
  %485 = zext i1 %484 to i8
  %486 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %485, ptr %486, align 1
  %487 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %487, align 1
  %488 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %488, align 1
  %489 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %489, ptr %488, align 1
  store ptr %471, ptr %MEMORY, align 4
  br label %490

490:                                              ; preds = %466
  %491 = load i32, ptr %NEXT_PC, align 4
  store i32 %491, ptr %PC, align 4
  %492 = add i32 %491, 2
  store i32 %492, ptr %NEXT_PC, align 4
  %493 = load i32, ptr %NEXT_PC, align 4
  %494 = add i32 %493, 32
  %495 = load i32, ptr %NEXT_PC, align 4
  %496 = load ptr, ptr %MEMORY, align 4
  %497 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %498 = load i8, ptr %497, align 1
  %499 = icmp eq i8 %498, 0
  %500 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %499) #4
  %501 = zext i1 %500 to i8
  store i8 %501, ptr %BRANCH_TAKEN, align 1
  %502 = select i1 %500, i32 %494, i32 %495
  store i32 %502, ptr %NEXT_PC, align 4
  store ptr %496, ptr %MEMORY, align 4
  %503 = load i8, ptr %BRANCH_TAKEN, align 1
  %504 = icmp eq i8 %503, 1
  br i1 %504, label %505, label %543

505:                                              ; preds = %639, %490
  %506 = load i32, ptr %NEXT_PC, align 4
  store i32 %506, ptr %PC, align 4
  %507 = add i32 %506, 2
  store i32 %507, ptr %NEXT_PC, align 4
  %508 = load i32, ptr %ECX, align 4
  %509 = load i32, ptr %EDX, align 4
  %510 = load ptr, ptr %MEMORY, align 4
  %511 = sub i32 %508, %509
  store i32 %511, ptr %ECX, align 4
  %512 = icmp ult i32 %508, %509
  %513 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %512, i32 noundef %508, i32 noundef %509, i32 noundef %511) #3
  %514 = zext i1 %513 to i8
  %515 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %514, ptr %515, align 1
  %516 = trunc i32 %511 to i8
  %517 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %516)
  %518 = and i8 %517, 1
  %519 = xor i8 %518, 1
  %520 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %519, ptr %520, align 1
  %521 = xor i32 %511, %508
  %522 = xor i32 %521, %509
  %523 = trunc i32 %522 to i8
  %524 = lshr i8 %523, 4
  %525 = and i8 %524, 1
  %526 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %525, ptr %526, align 1
  %527 = icmp eq i32 %508, %509
  %528 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %527, i32 noundef %508, i32 noundef %509, i32 noundef %511) #3
  %529 = zext i1 %528 to i8
  %530 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %529, ptr %530, align 1
  %531 = icmp slt i32 %511, 0
  %532 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %531, i32 noundef %508, i32 noundef %509, i32 noundef %511) #3
  %533 = zext i1 %532 to i8
  %534 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %533, ptr %534, align 1
  %535 = xor i32 %509, %508
  %536 = lshr i32 %535, 31
  %537 = lshr i32 %521, 31
  %538 = add nuw nsw i32 %537, %536
  %539 = icmp eq i32 %538, 2
  %540 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %539, i32 noundef %508, i32 noundef %509, i32 noundef %511) #3
  %541 = zext i1 %540 to i8
  %542 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %541, ptr %542, align 1
  store ptr %510, ptr %MEMORY, align 4
  br label %651

543:                                              ; preds = %490
  %544 = load i32, ptr %NEXT_PC, align 4
  store i32 %544, ptr %PC, align 4
  %545 = add i32 %544, 5
  store i32 %545, ptr %NEXT_PC, align 4
  %546 = load ptr, ptr %MEMORY, align 4
  %547 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %548 = load i32, ptr %547, align 8
  %549 = add i32 %548, -4
  %550 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %551 = load i32, ptr %550, align 8
  %552 = add i32 %549, %551
  %553 = call noundef ptr @__remill_write_memory_32(ptr noundef %546, i32 noundef %552, i32 noundef 12202436) #3
  store i32 %549, ptr %547, align 8
  store ptr %553, ptr %MEMORY, align 4
  br label %554

554:                                              ; preds = %543
  %555 = load i32, ptr %NEXT_PC, align 4
  store i32 %555, ptr %PC, align 4
  %556 = add i32 %555, 2
  store i32 %556, ptr %NEXT_PC, align 4
  %557 = load ptr, ptr %MEMORY, align 4
  %558 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %559 = load i32, ptr %558, align 8
  %560 = add i32 %559, -4
  %561 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %562 = load i32, ptr %561, align 8
  %563 = add i32 %560, %562
  %564 = call noundef ptr @__remill_write_memory_32(ptr noundef %557, i32 noundef %563, i32 noundef 16) #3
  store i32 %560, ptr %558, align 8
  store ptr %564, ptr %MEMORY, align 4
  br label %565

565:                                              ; preds = %554
  %566 = load i32, ptr %NEXT_PC, align 4
  store i32 %566, ptr %PC, align 4
  %567 = add i32 %566, 5
  store i32 %567, ptr %NEXT_PC, align 4
  %568 = load i32, ptr %NEXT_PC, align 4
  %569 = add i32 %568, 3278361
  %570 = load i32, ptr %NEXT_PC, align 4
  %571 = load ptr, ptr %MEMORY, align 4
  %572 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %573 = load i32, ptr %572, align 8
  %574 = add i32 %573, -4
  %575 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %576 = load i32, ptr %575, align 8
  %577 = add i32 %574, %576
  %578 = call noundef ptr @__remill_write_memory_32(ptr noundef %571, i32 noundef %577, i32 noundef %570) #3
  store i32 %574, ptr %572, align 8
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %569, ptr %579, align 8
  store i32 %569, ptr %NEXT_PC, align 4
  store i32 %570, ptr %RETURN_PC, align 4
  store ptr %578, ptr %MEMORY, align 4
  %580 = load ptr, ptr %MEMORY, align 4
  %581 = load i32, ptr %PC, align 4
  %582 = call ptr @sub_a2ac20(ptr %state, i32 %581, ptr %580)
  %583 = load i32, ptr %RETURN_PC, align 4
  store i32 %583, ptr %NEXT_PC, align 4
  br label %584

584:                                              ; preds = %565
  %585 = load i32, ptr %NEXT_PC, align 4
  store i32 %585, ptr %PC, align 4
  %586 = add i32 %585, 6
  store i32 %586, ptr %NEXT_PC, align 4
  %587 = load i32, ptr %ESI, align 4
  %588 = load i32, ptr %DSBASE, align 4
  %589 = add i32 %587, 113324
  %590 = add i32 %589, %588
  %591 = load ptr, ptr %MEMORY, align 4
  %592 = call noundef i32 @__remill_read_memory_32(ptr noundef %591, i32 noundef %590) #3
  store i32 %592, ptr %ECX, align 4
  store ptr %591, ptr %MEMORY, align 4
  br label %593

593:                                              ; preds = %584
  %594 = load i32, ptr %NEXT_PC, align 4
  store i32 %594, ptr %PC, align 4
  %595 = add i32 %594, 3
  store i32 %595, ptr %NEXT_PC, align 4
  %596 = load i32, ptr %ESP, align 4
  %597 = load ptr, ptr %MEMORY, align 4
  %598 = add i32 8, %596
  store i32 %598, ptr %ESP, align 4
  %599 = icmp ult i32 %598, %596
  %600 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %599, i32 noundef %596, i32 noundef 8, i32 noundef %598) #3
  %601 = zext i1 %600 to i8
  %602 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %601, ptr %602, align 1
  %603 = trunc i32 %598 to i8
  %604 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %603)
  %605 = and i8 %604, 1
  %606 = xor i8 %605, 1
  %607 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %606, ptr %607, align 1
  %608 = xor i32 %598, %596
  %609 = xor i32 %608, 8
  %610 = trunc i32 %609 to i8
  %611 = lshr i8 %610, 4
  %612 = and i8 %611, 1
  %613 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %612, ptr %613, align 1
  %614 = icmp eq i32 %598, 0
  %615 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %614, i32 noundef %596, i32 noundef 8, i32 noundef %598) #3
  %616 = zext i1 %615 to i8
  %617 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %616, ptr %617, align 1
  %618 = icmp slt i32 %598, 0
  %619 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %618, i32 noundef %596, i32 noundef 8, i32 noundef %598) #3
  %620 = zext i1 %619 to i8
  %621 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %620, ptr %621, align 1
  %622 = lshr i32 %608, 31
  %623 = xor i32 %598, 8
  %624 = lshr i32 %623, 31
  %625 = add nuw nsw i32 %622, %624
  %626 = icmp eq i32 %625, 2
  %627 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %626, i32 noundef %596, i32 noundef 8, i32 noundef %598) #3
  %628 = zext i1 %627 to i8
  %629 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %628, ptr %629, align 1
  store ptr %597, ptr %MEMORY, align 4
  br label %630

630:                                              ; preds = %593
  %631 = load i32, ptr %NEXT_PC, align 4
  store i32 %631, ptr %PC, align 4
  %632 = add i32 %631, 6
  store i32 %632, ptr %NEXT_PC, align 4
  %633 = load i32, ptr %ESI, align 4
  %634 = load i32, ptr %DSBASE, align 4
  %635 = add i32 %633, 113320
  %636 = add i32 %635, %634
  %637 = load ptr, ptr %MEMORY, align 4
  %638 = call noundef i32 @__remill_read_memory_32(ptr noundef %637, i32 noundef %636) #3
  store i32 %638, ptr %EDX, align 4
  store ptr %637, ptr %MEMORY, align 4
  br label %639

639:                                              ; preds = %630
  %640 = load i32, ptr %NEXT_PC, align 4
  store i32 %640, ptr %PC, align 4
  %641 = add i32 %640, 5
  store i32 %641, ptr %NEXT_PC, align 4
  %642 = load i32, ptr %EBP, align 4
  %643 = load i32, ptr %SSBASE, align 4
  %644 = add i32 %642, 8
  %645 = add i32 %644, %643
  %646 = load ptr, ptr %MEMORY, align 4
  %647 = call float @__remill_read_memory_f32(ptr noundef %646, i32 noundef %645) #3
  store float %647, ptr %XMM1, align 1
  %648 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %648, align 1
  %649 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %649, align 1
  %650 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %650, align 1
  store ptr %646, ptr %MEMORY, align 4
  br label %505

651:                                              ; preds = %505
  %652 = load i32, ptr %NEXT_PC, align 4
  store i32 %652, ptr %PC, align 4
  %653 = add i32 %652, 3
  store i32 %653, ptr %NEXT_PC, align 4
  %654 = load i32, ptr %ECX, align 4
  %655 = load ptr, ptr %MEMORY, align 4
  %656 = ashr i32 %654, 1
  %657 = call zeroext i8 @__remill_undefined_8() #4
  %658 = icmp ne i8 %657, 0
  %659 = zext i1 %658 to i8
  %660 = ashr i32 %656, 1
  store i32 %660, ptr %ECX, align 4
  %661 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %662 = trunc i32 %656 to i8
  %663 = and i8 %662, 1
  store i8 %663, ptr %661, align 1
  %664 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %665 = trunc i32 %660 to i8
  %666 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %665)
  %667 = and i8 %666, 1
  %668 = xor i8 %667, 1
  store i8 %668, ptr %664, align 1
  %669 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %670 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %670, ptr %669, align 1
  %671 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %672 = icmp eq i32 %660, 0
  %673 = zext i1 %672 to i8
  store i8 %673, ptr %671, align 1
  %674 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %675 = lshr i32 %660, 31
  %676 = trunc nuw nsw i32 %675 to i8
  store i8 %676, ptr %674, align 1
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %659, ptr %677, align 1
  store ptr %655, ptr %MEMORY, align 4
  br label %678

678:                                              ; preds = %651
  %679 = load i32, ptr %NEXT_PC, align 4
  store i32 %679, ptr %PC, align 4
  %680 = add i32 %679, 2
  store i32 %680, ptr %NEXT_PC, align 4
  %681 = load i32, ptr %EDI, align 4
  %682 = load i32, ptr %ECX, align 4
  %683 = load ptr, ptr %MEMORY, align 4
  %684 = sub i32 %681, %682
  %685 = icmp ult i32 %681, %682
  %686 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %685, i32 noundef %681, i32 noundef %682, i32 noundef %684) #3
  %687 = zext i1 %686 to i8
  %688 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %687, ptr %688, align 1
  %689 = trunc i32 %684 to i8
  %690 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %689)
  %691 = and i8 %690, 1
  %692 = xor i8 %691, 1
  %693 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %692, ptr %693, align 1
  %694 = xor i32 %684, %681
  %695 = xor i32 %694, %682
  %696 = trunc i32 %695 to i8
  %697 = lshr i8 %696, 4
  %698 = and i8 %697, 1
  %699 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %698, ptr %699, align 1
  %700 = icmp eq i32 %681, %682
  %701 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %700, i32 noundef %681, i32 noundef %682, i32 noundef %684) #3
  %702 = zext i1 %701 to i8
  %703 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %702, ptr %703, align 1
  %704 = icmp slt i32 %684, 0
  %705 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %704, i32 noundef %681, i32 noundef %682, i32 noundef %684) #3
  %706 = zext i1 %705 to i8
  %707 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %706, ptr %707, align 1
  %708 = xor i32 %682, %681
  %709 = lshr i32 %708, 31
  %710 = lshr i32 %694, 31
  %711 = add nuw nsw i32 %710, %709
  %712 = icmp eq i32 %711, 2
  %713 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %712, i32 noundef %681, i32 noundef %682, i32 noundef %684) #3
  %714 = zext i1 %713 to i8
  %715 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %714, ptr %715, align 1
  store ptr %683, ptr %MEMORY, align 4
  br label %716

716:                                              ; preds = %678
  %717 = load i32, ptr %NEXT_PC, align 4
  store i32 %717, ptr %PC, align 4
  %718 = add i32 %717, 2
  store i32 %718, ptr %NEXT_PC, align 4
  %719 = load i32, ptr %NEXT_PC, align 4
  %720 = add i32 %719, 3
  %721 = load i32, ptr %NEXT_PC, align 4
  %722 = load ptr, ptr %MEMORY, align 4
  %723 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %724 = load i8, ptr %723, align 1
  %725 = icmp eq i8 %724, 0
  %726 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %725) #4
  %727 = zext i1 %726 to i8
  store i8 %727, ptr %BRANCH_TAKEN, align 1
  %728 = select i1 %726, i32 %720, i32 %721
  store i32 %728, ptr %NEXT_PC, align 4
  store ptr %722, ptr %MEMORY, align 4
  %729 = load i8, ptr %BRANCH_TAKEN, align 1
  %730 = icmp eq i8 %729, 1
  br i1 %730, label %731, label %739

731:                                              ; preds = %739, %716
  %732 = load i32, ptr %NEXT_PC, align 4
  store i32 %732, ptr %PC, align 4
  %733 = add i32 %732, 2
  store i32 %733, ptr %NEXT_PC, align 4
  %734 = load i32, ptr %EDX, align 4
  %735 = load i32, ptr %DSBASE, align 4
  %736 = add i32 %734, %735
  %737 = load ptr, ptr %MEMORY, align 4
  %738 = call noundef i32 @__remill_read_memory_32(ptr noundef %737, i32 noundef %736) #3
  store i32 %738, ptr %EAX, align 4
  store ptr %737, ptr %MEMORY, align 4
  br label %747

739:                                              ; preds = %716
  %740 = load i32, ptr %NEXT_PC, align 4
  store i32 %740, ptr %PC, align 4
  %741 = add i32 %740, 3
  store i32 %741, ptr %NEXT_PC, align 4
  %742 = load i32, ptr %EDX, align 4
  %743 = load i32, ptr %EDI, align 4
  %744 = mul i32 %743, 4
  %745 = add i32 %742, %744
  %746 = load ptr, ptr %MEMORY, align 4
  store i32 %745, ptr %EDX, align 4
  store ptr %746, ptr %MEMORY, align 4
  br label %731

747:                                              ; preds = %731
  %748 = load i32, ptr %NEXT_PC, align 4
  store i32 %748, ptr %PC, align 4
  %749 = add i32 %748, 3
  store i32 %749, ptr %NEXT_PC, align 4
  %750 = load i32, ptr %EBP, align 4
  %751 = sub i32 %750, 4
  %752 = load ptr, ptr %MEMORY, align 4
  store i32 %751, ptr %ECX, align 4
  store ptr %752, ptr %MEMORY, align 4
  br label %753

753:                                              ; preds = %747
  %754 = load i32, ptr %NEXT_PC, align 4
  store i32 %754, ptr %PC, align 4
  %755 = add i32 %754, 2
  store i32 %755, ptr %NEXT_PC, align 4
  %756 = load ptr, ptr %MEMORY, align 4
  %757 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %758 = load i32, ptr %757, align 8
  %759 = add i32 %758, -4
  %760 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %761 = load i32, ptr %760, align 8
  %762 = add i32 %759, %761
  %763 = call noundef ptr @__remill_write_memory_32(ptr noundef %756, i32 noundef %762, i32 noundef 0) #3
  store i32 %759, ptr %757, align 8
  store ptr %763, ptr %MEMORY, align 4
  br label %764

764:                                              ; preds = %753
  %765 = load i32, ptr %NEXT_PC, align 4
  store i32 %765, ptr %PC, align 4
  %766 = add i32 %765, 1
  store i32 %766, ptr %NEXT_PC, align 4
  %767 = load i32, ptr %ECX, align 4
  %768 = load ptr, ptr %MEMORY, align 4
  %769 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %770 = load i32, ptr %769, align 8
  %771 = add i32 %770, -4
  %772 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %773 = load i32, ptr %772, align 8
  %774 = add i32 %771, %773
  %775 = call noundef ptr @__remill_write_memory_32(ptr noundef %768, i32 noundef %774, i32 noundef %767) #3
  store i32 %771, ptr %769, align 8
  store ptr %775, ptr %MEMORY, align 4
  br label %776

776:                                              ; preds = %764
  %777 = load i32, ptr %NEXT_PC, align 4
  store i32 %777, ptr %PC, align 4
  %778 = add i32 %777, 3
  store i32 %778, ptr %NEXT_PC, align 4
  %779 = load i32, ptr %EBP, align 4
  %780 = sub i32 %779, 8
  %781 = load ptr, ptr %MEMORY, align 4
  store i32 %780, ptr %ECX, align 4
  store ptr %781, ptr %MEMORY, align 4
  br label %782

782:                                              ; preds = %776
  %783 = load i32, ptr %NEXT_PC, align 4
  store i32 %783, ptr %PC, align 4
  %784 = add i32 %783, 5
  store i32 %784, ptr %NEXT_PC, align 4
  %785 = load i32, ptr %EBP, align 4
  %786 = load i32, ptr %SSBASE, align 4
  %787 = sub i32 %785, 8
  %788 = add i32 %787, %786
  %789 = load ptr, ptr %MEMORY, align 4
  %790 = load float, ptr %XMM1, align 1
  %791 = call noundef ptr @__remill_write_memory_f32(ptr noundef %789, i32 noundef %788, float noundef %790) #3
  store ptr %791, ptr %MEMORY, align 4
  br label %792

792:                                              ; preds = %782
  %793 = load i32, ptr %NEXT_PC, align 4
  store i32 %793, ptr %PC, align 4
  %794 = add i32 %793, 1
  store i32 %794, ptr %NEXT_PC, align 4
  %795 = load i32, ptr %ECX, align 4
  %796 = load ptr, ptr %MEMORY, align 4
  %797 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %798 = load i32, ptr %797, align 8
  %799 = add i32 %798, -4
  %800 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %801 = load i32, ptr %800, align 8
  %802 = add i32 %799, %801
  %803 = call noundef ptr @__remill_write_memory_32(ptr noundef %796, i32 noundef %802, i32 noundef %795) #3
  store i32 %799, ptr %797, align 8
  store ptr %803, ptr %MEMORY, align 4
  br label %804

804:                                              ; preds = %792
  %805 = load i32, ptr %NEXT_PC, align 4
  store i32 %805, ptr %PC, align 4
  %806 = add i32 %805, 5
  store i32 %806, ptr %NEXT_PC, align 4
  %807 = load ptr, ptr %MEMORY, align 4
  %808 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %809 = load i32, ptr %808, align 8
  %810 = add i32 %809, -4
  %811 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %812 = load i32, ptr %811, align 8
  %813 = add i32 %810, %812
  %814 = call noundef ptr @__remill_write_memory_32(ptr noundef %807, i32 noundef %813, i32 noundef 10726720) #3
  store i32 %810, ptr %808, align 8
  store ptr %814, ptr %MEMORY, align 4
  br label %815

815:                                              ; preds = %804
  %816 = load i32, ptr %NEXT_PC, align 4
  store i32 %816, ptr %PC, align 4
  %817 = add i32 %816, 6
  store i32 %817, ptr %NEXT_PC, align 4
  %818 = load i32, ptr %EAX, align 4
  %819 = load i32, ptr %DSBASE, align 4
  %820 = add i32 %818, 5660
  %821 = add i32 %820, %819
  %822 = load ptr, ptr %MEMORY, align 4
  %823 = call noundef i32 @__remill_read_memory_32(ptr noundef %822, i32 noundef %821) #3
  %824 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %825 = load i32, ptr %824, align 8
  %826 = add i32 %825, -4
  %827 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %828 = load i32, ptr %827, align 8
  %829 = add i32 %826, %828
  %830 = call noundef ptr @__remill_write_memory_32(ptr noundef %822, i32 noundef %829, i32 noundef %823) #3
  store i32 %826, ptr %824, align 8
  store ptr %830, ptr %MEMORY, align 4
  br label %831

831:                                              ; preds = %815
  %832 = load i32, ptr %NEXT_PC, align 4
  store i32 %832, ptr %PC, align 4
  %833 = add i32 %832, 5
  store i32 %833, ptr %NEXT_PC, align 4
  %834 = load i32, ptr %DSBASE, align 4
  %835 = add i32 13107304, %834
  %836 = load ptr, ptr %MEMORY, align 4
  %837 = call noundef i32 @__remill_read_memory_32(ptr noundef %836, i32 noundef %835) #3
  store i32 %837, ptr %EAX, align 4
  store ptr %836, ptr %MEMORY, align 4
  br label %838

838:                                              ; preds = %831
  %839 = load i32, ptr %NEXT_PC, align 4
  store i32 %839, ptr %PC, align 4
  %840 = add i32 %839, 5
  store i32 %840, ptr %NEXT_PC, align 4
  %841 = load ptr, ptr %MEMORY, align 4
  store i32 13107304, ptr %ECX, align 4
  store ptr %841, ptr %MEMORY, align 4
  br label %842

842:                                              ; preds = %838
  %843 = load i32, ptr %NEXT_PC, align 4
  store i32 %843, ptr %PC, align 4
  %844 = add i32 %843, 7
  store i32 %844, ptr %NEXT_PC, align 4
  %845 = load i32, ptr %EBP, align 4
  %846 = load i32, ptr %SSBASE, align 4
  %847 = sub i32 %845, 4
  %848 = add i32 %847, %846
  %849 = load ptr, ptr %MEMORY, align 4
  %850 = call noundef ptr @__remill_write_memory_32(ptr noundef %849, i32 noundef %848, i32 noundef 1056964608) #3
  store ptr %850, ptr %MEMORY, align 4
  br label %851

851:                                              ; preds = %842
  %852 = load i32, ptr %NEXT_PC, align 4
  store i32 %852, ptr %PC, align 4
  %853 = add i32 %852, 3
  store i32 %853, ptr %NEXT_PC, align 4
  %854 = load i32, ptr %EAX, align 4
  %855 = load i32, ptr %DSBASE, align 4
  %856 = add i32 %854, 116
  %857 = add i32 %856, %855
  %858 = load i32, ptr %NEXT_PC, align 4
  %859 = load ptr, ptr %MEMORY, align 4
  %860 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %861 = load i32, ptr %860, align 8
  %862 = add i32 %861, -4
  %863 = call noundef i32 @__remill_read_memory_32(ptr noundef %859, i32 noundef %857) #3
  %864 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %865 = load i32, ptr %864, align 8
  %866 = add i32 %865, %862
  %867 = call noundef ptr @__remill_write_memory_32(ptr noundef %859, i32 noundef %866, i32 noundef %858) #3
  store i32 %862, ptr %860, align 8
  %868 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %863, ptr %868, align 8
  store i32 %863, ptr %NEXT_PC, align 4
  store i32 %858, ptr %RETURN_PC, align 4
  store ptr %867, ptr %MEMORY, align 4
  %869 = load ptr, ptr %MEMORY, align 4
  %870 = load i32, ptr %PC, align 4
  %871 = call ptr @__remill_function_call(ptr %state, i32 %870, ptr %869)
  br label %872

872:                                              ; preds = %851
  %873 = load i32, ptr %RETURN_PC, align 4
  store i32 %873, ptr %NEXT_PC, align 4
  br label %874

874:                                              ; preds = %872
  %875 = load i32, ptr %NEXT_PC, align 4
  store i32 %875, ptr %PC, align 4
  %876 = add i32 %875, 6
  store i32 %876, ptr %NEXT_PC, align 4
  %877 = load i32, ptr %ESI, align 4
  %878 = load i32, ptr %DSBASE, align 4
  %879 = add i32 %877, 113324
  %880 = add i32 %879, %878
  %881 = load ptr, ptr %MEMORY, align 4
  %882 = call noundef i32 @__remill_read_memory_32(ptr noundef %881, i32 noundef %880) #3
  store i32 %882, ptr %ECX, align 4
  store ptr %881, ptr %MEMORY, align 4
  br label %883

883:                                              ; preds = %874
  %884 = load i32, ptr %NEXT_PC, align 4
  store i32 %884, ptr %PC, align 4
  %885 = add i32 %884, 1
  store i32 %885, ptr %NEXT_PC, align 4
  %886 = load i32, ptr %EDI, align 4
  %887 = load ptr, ptr %MEMORY, align 4
  %888 = add i32 %886, 1
  store i32 %888, ptr %EDI, align 4
  %889 = trunc i32 %888 to i8
  %890 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %889)
  %891 = and i8 %890, 1
  %892 = xor i8 %891, 1
  %893 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %892, ptr %893, align 1
  %894 = xor i32 %888, %886
  %895 = trunc i32 %894 to i8
  %896 = lshr i8 %895, 4
  %897 = and i8 %896, 1
  %898 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %897, ptr %898, align 1
  %899 = icmp eq i32 %888, 0
  %900 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %899, i32 noundef %886, i32 noundef 1, i32 noundef %888) #3
  %901 = zext i1 %900 to i8
  %902 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %901, ptr %902, align 1
  %903 = icmp slt i32 %888, 0
  %904 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %903, i32 noundef %886, i32 noundef 1, i32 noundef %888) #3
  %905 = zext i1 %904 to i8
  %906 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %905, ptr %906, align 1
  %907 = lshr i32 %894, 31
  %908 = lshr i32 %888, 31
  %909 = add nuw nsw i32 %907, %908
  %910 = icmp eq i32 %909, 2
  %911 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %910, i32 noundef %886, i32 noundef 1, i32 noundef %888) #3
  %912 = zext i1 %911 to i8
  %913 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %912, ptr %913, align 1
  store ptr %887, ptr %MEMORY, align 4
  br label %914

914:                                              ; preds = %883
  %915 = load i32, ptr %NEXT_PC, align 4
  store i32 %915, ptr %PC, align 4
  %916 = add i32 %915, 6
  store i32 %916, ptr %NEXT_PC, align 4
  %917 = load i32, ptr %ESI, align 4
  %918 = load i32, ptr %DSBASE, align 4
  %919 = add i32 %917, 113320
  %920 = add i32 %919, %918
  %921 = load ptr, ptr %MEMORY, align 4
  %922 = call noundef i32 @__remill_read_memory_32(ptr noundef %921, i32 noundef %920) #3
  store i32 %922, ptr %EBX, align 4
  store ptr %921, ptr %MEMORY, align 4
  br label %923

923:                                              ; preds = %914
  %924 = load i32, ptr %NEXT_PC, align 4
  store i32 %924, ptr %PC, align 4
  %925 = add i32 %924, 2
  store i32 %925, ptr %NEXT_PC, align 4
  %926 = load i32, ptr %ECX, align 4
  %927 = load ptr, ptr %MEMORY, align 4
  store i32 %926, ptr %EAX, align 4
  store ptr %927, ptr %MEMORY, align 4
  br label %928

928:                                              ; preds = %923
  %929 = load i32, ptr %NEXT_PC, align 4
  store i32 %929, ptr %PC, align 4
  %930 = add i32 %929, 5
  store i32 %930, ptr %NEXT_PC, align 4
  %931 = load i32, ptr %EBP, align 4
  %932 = load i32, ptr %SSBASE, align 4
  %933 = add i32 %931, 8
  %934 = add i32 %933, %932
  %935 = load ptr, ptr %MEMORY, align 4
  %936 = call float @__remill_read_memory_f32(ptr noundef %935, i32 noundef %934) #3
  store float %936, ptr %XMM1, align 1
  %937 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %937, align 1
  %938 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %938, align 1
  %939 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %939, align 1
  store ptr %935, ptr %MEMORY, align 4
  br label %940

940:                                              ; preds = %928
  %941 = load i32, ptr %NEXT_PC, align 4
  store i32 %941, ptr %PC, align 4
  %942 = add i32 %941, 2
  store i32 %942, ptr %NEXT_PC, align 4
  %943 = load i32, ptr %EAX, align 4
  %944 = load i32, ptr %EBX, align 4
  %945 = load ptr, ptr %MEMORY, align 4
  %946 = sub i32 %943, %944
  store i32 %946, ptr %EAX, align 4
  %947 = icmp ult i32 %943, %944
  %948 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %947, i32 noundef %943, i32 noundef %944, i32 noundef %946) #3
  %949 = zext i1 %948 to i8
  %950 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %949, ptr %950, align 1
  %951 = trunc i32 %946 to i8
  %952 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %951)
  %953 = and i8 %952, 1
  %954 = xor i8 %953, 1
  %955 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %954, ptr %955, align 1
  %956 = xor i32 %946, %943
  %957 = xor i32 %956, %944
  %958 = trunc i32 %957 to i8
  %959 = lshr i8 %958, 4
  %960 = and i8 %959, 1
  %961 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %960, ptr %961, align 1
  %962 = icmp eq i32 %943, %944
  %963 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %962, i32 noundef %943, i32 noundef %944, i32 noundef %946) #3
  %964 = zext i1 %963 to i8
  %965 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %964, ptr %965, align 1
  %966 = icmp slt i32 %946, 0
  %967 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %966, i32 noundef %943, i32 noundef %944, i32 noundef %946) #3
  %968 = zext i1 %967 to i8
  %969 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %968, ptr %969, align 1
  %970 = xor i32 %944, %943
  %971 = lshr i32 %970, 31
  %972 = lshr i32 %956, 31
  %973 = add nuw nsw i32 %972, %971
  %974 = icmp eq i32 %973, 2
  %975 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %974, i32 noundef %943, i32 noundef %944, i32 noundef %946) #3
  %976 = zext i1 %975 to i8
  %977 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %976, ptr %977, align 1
  store ptr %945, ptr %MEMORY, align 4
  br label %978

978:                                              ; preds = %940
  %979 = load i32, ptr %NEXT_PC, align 4
  store i32 %979, ptr %PC, align 4
  %980 = add i32 %979, 0
  store i32 %980, ptr %NEXT_PC, align 4
  %981 = load ptr, ptr %MEMORY, align 4
  store i32 32, ptr %state, align 16
  store ptr %981, ptr %MEMORY, align 4
  %982 = load i32, ptr %NEXT_PC, align 4
  store i32 %982, ptr %PC, align 4
  %983 = load ptr, ptr %MEMORY, align 4
  %984 = load i32, ptr %PC, align 4
  %985 = tail call ptr @__remill_error(ptr %state, i32 %984, ptr %983)
  ret ptr %985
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

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_missing_block(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504), i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
