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

define ptr @sub_748580(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %FSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 7, i32 0, i32 0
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
  %20 = add i32 %19, 2
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load ptr, ptr %MEMORY, align 4
  %22 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %23 = load i32, ptr %22, align 8
  %24 = add i32 %23, -4
  %25 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %26 = load i32, ptr %25, align 8
  %27 = add i32 %24, %26
  %28 = call noundef ptr @__remill_write_memory_32(ptr noundef %21, i32 noundef %27, i32 noundef -1) #3
  store i32 %24, ptr %22, align 8
  store ptr %28, ptr %MEMORY, align 4
  br label %29

29:                                               ; preds = %18
  %30 = load i32, ptr %NEXT_PC, align 4
  store i32 %30, ptr %PC, align 4
  %31 = add i32 %30, 5
  store i32 %31, ptr %NEXT_PC, align 4
  %32 = load ptr, ptr %MEMORY, align 4
  %33 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %34 = load i32, ptr %33, align 8
  %35 = add i32 %34, -4
  %36 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %37 = load i32, ptr %36, align 8
  %38 = add i32 %35, %37
  %39 = call noundef ptr @__remill_write_memory_32(ptr noundef %32, i32 noundef %38, i32 noundef 11660849) #3
  store i32 %35, ptr %33, align 8
  store ptr %39, ptr %MEMORY, align 4
  br label %40

40:                                               ; preds = %29
  %41 = load i32, ptr %NEXT_PC, align 4
  store i32 %41, ptr %PC, align 4
  %42 = add i32 %41, 6
  store i32 %42, ptr %NEXT_PC, align 4
  %43 = load i32, ptr %FSBASE, align 4
  %44 = add i32 0, %43
  %45 = load ptr, ptr %MEMORY, align 4
  %46 = call noundef i32 @__remill_read_memory_32(ptr noundef %45, i32 noundef %44) #3
  store i32 %46, ptr %EAX, align 4
  store ptr %45, ptr %MEMORY, align 4
  br label %47

47:                                               ; preds = %40
  %48 = load i32, ptr %NEXT_PC, align 4
  store i32 %48, ptr %PC, align 4
  %49 = add i32 %48, 1
  store i32 %49, ptr %NEXT_PC, align 4
  %50 = load i32, ptr %EAX, align 4
  %51 = load ptr, ptr %MEMORY, align 4
  %52 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %53 = load i32, ptr %52, align 8
  %54 = add i32 %53, -4
  %55 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %56 = load i32, ptr %55, align 8
  %57 = add i32 %54, %56
  %58 = call noundef ptr @__remill_write_memory_32(ptr noundef %51, i32 noundef %57, i32 noundef %50) #3
  store i32 %54, ptr %52, align 8
  store ptr %58, ptr %MEMORY, align 4
  br label %59

59:                                               ; preds = %47
  %60 = load i32, ptr %NEXT_PC, align 4
  store i32 %60, ptr %PC, align 4
  %61 = add i32 %60, 1
  store i32 %61, ptr %NEXT_PC, align 4
  %62 = load i32, ptr %ESI, align 4
  %63 = load ptr, ptr %MEMORY, align 4
  %64 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %65 = load i32, ptr %64, align 8
  %66 = add i32 %65, -4
  %67 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %68 = load i32, ptr %67, align 8
  %69 = add i32 %66, %68
  %70 = call noundef ptr @__remill_write_memory_32(ptr noundef %63, i32 noundef %69, i32 noundef %62) #3
  store i32 %66, ptr %64, align 8
  store ptr %70, ptr %MEMORY, align 4
  br label %71

71:                                               ; preds = %59
  %72 = load i32, ptr %NEXT_PC, align 4
  store i32 %72, ptr %PC, align 4
  %73 = add i32 %72, 1
  store i32 %73, ptr %NEXT_PC, align 4
  %74 = load i32, ptr %EDI, align 4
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
  %85 = add i32 %84, 5
  store i32 %85, ptr %NEXT_PC, align 4
  %86 = load i32, ptr %DSBASE, align 4
  %87 = add i32 12719028, %86
  %88 = load ptr, ptr %MEMORY, align 4
  %89 = call noundef i32 @__remill_read_memory_32(ptr noundef %88, i32 noundef %87) #3
  store i32 %89, ptr %EAX, align 4
  store ptr %88, ptr %MEMORY, align 4
  br label %90

90:                                               ; preds = %83
  %91 = load i32, ptr %NEXT_PC, align 4
  store i32 %91, ptr %PC, align 4
  %92 = add i32 %91, 2
  store i32 %92, ptr %NEXT_PC, align 4
  %93 = load i32, ptr %EAX, align 4
  %94 = load i32, ptr %EBP, align 4
  %95 = load ptr, ptr %MEMORY, align 4
  %96 = xor i32 %94, %93
  store i32 %96, ptr %EAX, align 4
  %97 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %97, align 1
  %98 = trunc i32 %96 to i8
  %99 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %98)
  %100 = and i8 %99, 1
  %101 = xor i8 %100, 1
  %102 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %101, ptr %102, align 1
  %103 = icmp eq i32 %93, %94
  %104 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %103, i32 noundef %93, i32 noundef %94, i32 noundef %96) #3
  %105 = zext i1 %104 to i8
  %106 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %105, ptr %106, align 1
  %107 = icmp slt i32 %96, 0
  %108 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %107, i32 noundef %93, i32 noundef %94, i32 noundef %96) #3
  %109 = zext i1 %108 to i8
  %110 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %109, ptr %110, align 1
  %111 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %111, align 1
  %112 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %112, align 1
  %113 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %113, ptr %112, align 1
  store ptr %95, ptr %MEMORY, align 4
  br label %114

114:                                              ; preds = %90
  %115 = load i32, ptr %NEXT_PC, align 4
  store i32 %115, ptr %PC, align 4
  %116 = add i32 %115, 1
  store i32 %116, ptr %NEXT_PC, align 4
  %117 = load i32, ptr %EAX, align 4
  %118 = load ptr, ptr %MEMORY, align 4
  %119 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %120 = load i32, ptr %119, align 8
  %121 = add i32 %120, -4
  %122 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %123 = load i32, ptr %122, align 8
  %124 = add i32 %121, %123
  %125 = call noundef ptr @__remill_write_memory_32(ptr noundef %118, i32 noundef %124, i32 noundef %117) #3
  store i32 %121, ptr %119, align 8
  store ptr %125, ptr %MEMORY, align 4
  br label %126

126:                                              ; preds = %114
  %127 = load i32, ptr %NEXT_PC, align 4
  store i32 %127, ptr %PC, align 4
  %128 = add i32 %127, 3
  store i32 %128, ptr %NEXT_PC, align 4
  %129 = load i32, ptr %EBP, align 4
  %130 = sub i32 %129, 12
  %131 = load ptr, ptr %MEMORY, align 4
  store i32 %130, ptr %EAX, align 4
  store ptr %131, ptr %MEMORY, align 4
  br label %132

132:                                              ; preds = %126
  %133 = load i32, ptr %NEXT_PC, align 4
  store i32 %133, ptr %PC, align 4
  %134 = add i32 %133, 6
  store i32 %134, ptr %NEXT_PC, align 4
  %135 = load i32, ptr %FSBASE, align 4
  %136 = add i32 0, %135
  %137 = load i32, ptr %EAX, align 4
  %138 = load ptr, ptr %MEMORY, align 4
  %139 = call noundef ptr @__remill_write_memory_32(ptr noundef %138, i32 noundef %136, i32 noundef %137) #3
  store ptr %139, ptr %MEMORY, align 4
  br label %140

140:                                              ; preds = %132
  %141 = load i32, ptr %NEXT_PC, align 4
  store i32 %141, ptr %PC, align 4
  %142 = add i32 %141, 2
  store i32 %142, ptr %NEXT_PC, align 4
  %143 = load i32, ptr %ECX, align 4
  %144 = load ptr, ptr %MEMORY, align 4
  store i32 %143, ptr %ESI, align 4
  store ptr %144, ptr %MEMORY, align 4
  br label %145

145:                                              ; preds = %140
  %146 = load i32, ptr %NEXT_PC, align 4
  store i32 %146, ptr %PC, align 4
  %147 = add i32 %146, 6
  store i32 %147, ptr %NEXT_PC, align 4
  %148 = load i32, ptr %FSBASE, align 4
  %149 = add i32 44, %148
  %150 = load ptr, ptr %MEMORY, align 4
  %151 = call noundef i32 @__remill_read_memory_32(ptr noundef %150, i32 noundef %149) #3
  store i32 %151, ptr %EAX, align 4
  store ptr %150, ptr %MEMORY, align 4
  br label %152

152:                                              ; preds = %145
  %153 = load i32, ptr %NEXT_PC, align 4
  store i32 %153, ptr %PC, align 4
  %154 = add i32 %153, 2
  store i32 %154, ptr %NEXT_PC, align 4
  %155 = load i32, ptr %EAX, align 4
  %156 = load i32, ptr %DSBASE, align 4
  %157 = add i32 %155, %156
  %158 = load ptr, ptr %MEMORY, align 4
  %159 = call noundef i32 @__remill_read_memory_32(ptr noundef %158, i32 noundef %157) #3
  store i32 %159, ptr %EDX, align 4
  store ptr %158, ptr %MEMORY, align 4
  br label %160

160:                                              ; preds = %152
  %161 = load i32, ptr %NEXT_PC, align 4
  store i32 %161, ptr %PC, align 4
  %162 = add i32 %161, 5
  store i32 %162, ptr %NEXT_PC, align 4
  %163 = load i32, ptr %DSBASE, align 4
  %164 = add i32 13267456, %163
  %165 = load ptr, ptr %MEMORY, align 4
  %166 = call noundef i32 @__remill_read_memory_32(ptr noundef %165, i32 noundef %164) #3
  store i32 %166, ptr %EAX, align 4
  store ptr %165, ptr %MEMORY, align 4
  br label %167

167:                                              ; preds = %160
  %168 = load i32, ptr %NEXT_PC, align 4
  store i32 %168, ptr %PC, align 4
  %169 = add i32 %168, 6
  store i32 %169, ptr %NEXT_PC, align 4
  %170 = load i32, ptr %EAX, align 4
  %171 = load i32, ptr %EDX, align 4
  %172 = load i32, ptr %DSBASE, align 4
  %173 = add i32 %171, 12
  %174 = add i32 %173, %172
  %175 = load ptr, ptr %MEMORY, align 4
  %176 = call noundef i32 @__remill_read_memory_32(ptr noundef %175, i32 noundef %174) #3
  %177 = sub i32 %170, %176
  %178 = icmp ult i32 %170, %176
  %179 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %178, i32 noundef %170, i32 noundef %176, i32 noundef %177) #3
  %180 = zext i1 %179 to i8
  %181 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %180, ptr %181, align 1
  %182 = trunc i32 %177 to i8
  %183 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %182)
  %184 = and i8 %183, 1
  %185 = xor i8 %184, 1
  %186 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %185, ptr %186, align 1
  %187 = xor i32 %177, %170
  %188 = xor i32 %187, %176
  %189 = trunc i32 %188 to i8
  %190 = lshr i8 %189, 4
  %191 = and i8 %190, 1
  %192 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %191, ptr %192, align 1
  %193 = icmp eq i32 %170, %176
  %194 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %193, i32 noundef %170, i32 noundef %176, i32 noundef %177) #3
  %195 = zext i1 %194 to i8
  %196 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %195, ptr %196, align 1
  %197 = icmp slt i32 %177, 0
  %198 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %197, i32 noundef %170, i32 noundef %176, i32 noundef %177) #3
  %199 = zext i1 %198 to i8
  %200 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %199, ptr %200, align 1
  %201 = xor i32 %176, %170
  %202 = lshr i32 %201, 31
  %203 = lshr i32 %187, 31
  %204 = add nuw nsw i32 %203, %202
  %205 = icmp eq i32 %204, 2
  %206 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %205, i32 noundef %170, i32 noundef %176, i32 noundef %177) #3
  %207 = zext i1 %206 to i8
  %208 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %207, ptr %208, align 1
  store ptr %175, ptr %MEMORY, align 4
  br label %209

209:                                              ; preds = %167
  %210 = load i32, ptr %NEXT_PC, align 4
  store i32 %210, ptr %PC, align 4
  %211 = add i32 %210, 6
  store i32 %211, ptr %NEXT_PC, align 4
  %212 = load i32, ptr %NEXT_PC, align 4
  %213 = add i32 %212, 324
  %214 = load i32, ptr %NEXT_PC, align 4
  %215 = load ptr, ptr %MEMORY, align 4
  %216 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %217 = load i8, ptr %216, align 1
  %218 = icmp eq i8 %217, 0
  %219 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %220 = load i8, ptr %219, align 1
  %221 = icmp ne i8 %220, 0
  %222 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %223 = load i8, ptr %222, align 1
  %224 = icmp eq i8 %223, 0
  %225 = xor i1 %221, %224
  %226 = and i1 %218, %225
  %227 = call zeroext i1 @__remill_compare_sgt(i1 noundef zeroext %226) #4
  %228 = zext i1 %227 to i8
  store i8 %228, ptr %BRANCH_TAKEN, align 1
  %229 = select i1 %227, i32 %213, i32 %214
  store i32 %229, ptr %NEXT_PC, align 4
  store ptr %215, ptr %MEMORY, align 4
  %230 = load i8, ptr %BRANCH_TAKEN, align 1
  %231 = icmp eq i8 %230, 1
  br i1 %231, label %232, label %243

232:                                              ; preds = %209
  %233 = load i32, ptr %NEXT_PC, align 4
  store i32 %233, ptr %PC, align 4
  %234 = add i32 %233, 5
  store i32 %234, ptr %NEXT_PC, align 4
  %235 = load ptr, ptr %MEMORY, align 4
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %237 = load i32, ptr %236, align 8
  %238 = add i32 %237, -4
  %239 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %240 = load i32, ptr %239, align 8
  %241 = add i32 %238, %240
  %242 = call noundef ptr @__remill_write_memory_32(ptr noundef %235, i32 noundef %241, i32 noundef 13267456) #3
  store i32 %238, ptr %236, align 8
  store ptr %242, ptr %MEMORY, align 4
  br label %2050

243:                                              ; preds = %2298, %2145, %209
  %244 = load i32, ptr %NEXT_PC, align 4
  store i32 %244, ptr %PC, align 4
  %245 = add i32 %244, 3
  store i32 %245, ptr %NEXT_PC, align 4
  %246 = load i32, ptr %EBP, align 4
  %247 = load i32, ptr %SSBASE, align 4
  %248 = add i32 %246, 12
  %249 = add i32 %248, %247
  %250 = load ptr, ptr %MEMORY, align 4
  %251 = call noundef i32 @__remill_read_memory_32(ptr noundef %250, i32 noundef %249) #3
  store i32 %251, ptr %ECX, align 4
  store ptr %250, ptr %MEMORY, align 4
  br label %252

252:                                              ; preds = %243
  %253 = load i32, ptr %NEXT_PC, align 4
  store i32 %253, ptr %PC, align 4
  %254 = add i32 %253, 2
  store i32 %254, ptr %NEXT_PC, align 4
  %255 = load i32, ptr %ECX, align 4
  %256 = load i32, ptr %ECX, align 4
  %257 = load ptr, ptr %MEMORY, align 4
  %258 = and i32 %256, %255
  %259 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %259, align 1
  %260 = trunc i32 %258 to i8
  %261 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %260)
  %262 = and i8 %261, 1
  %263 = xor i8 %262, 1
  %264 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %263, ptr %264, align 1
  %265 = icmp eq i32 %258, 0
  %266 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %265, i32 noundef %255, i32 noundef %256, i32 noundef %258) #3
  %267 = zext i1 %266 to i8
  %268 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %267, ptr %268, align 1
  %269 = icmp slt i32 %258, 0
  %270 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %269, i32 noundef %255, i32 noundef %256, i32 noundef %258) #3
  %271 = zext i1 %270 to i8
  %272 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %271, ptr %272, align 1
  %273 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %273, align 1
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %274, align 1
  %275 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %275, ptr %274, align 1
  store ptr %257, ptr %MEMORY, align 4
  br label %276

276:                                              ; preds = %252
  %277 = load i32, ptr %NEXT_PC, align 4
  store i32 %277, ptr %PC, align 4
  %278 = add i32 %277, 2
  store i32 %278, ptr %NEXT_PC, align 4
  %279 = load i32, ptr %NEXT_PC, align 4
  %280 = add i32 %279, 6
  %281 = load i32, ptr %NEXT_PC, align 4
  %282 = load ptr, ptr %MEMORY, align 4
  %283 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %284 = load i8, ptr %283, align 1
  %285 = icmp eq i8 %284, 0
  %286 = zext i1 %285 to i8
  store i8 %286, ptr %BRANCH_TAKEN, align 1
  %287 = select i1 %285, i32 %280, i32 %281
  store i32 %287, ptr %NEXT_PC, align 4
  store ptr %282, ptr %MEMORY, align 4
  %288 = load i8, ptr %BRANCH_TAKEN, align 1
  %289 = icmp eq i8 %288, 1
  br i1 %289, label %290, label %327

290:                                              ; preds = %327, %276
  %291 = load i32, ptr %NEXT_PC, align 4
  store i32 %291, ptr %PC, align 4
  %292 = add i32 %291, 3
  store i32 %292, ptr %NEXT_PC, align 4
  %293 = load i32, ptr %ECX, align 4
  %294 = load ptr, ptr %MEMORY, align 4
  %295 = sub i32 %293, 3
  %296 = icmp ult i32 %293, 3
  %297 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %296, i32 noundef %293, i32 noundef 3, i32 noundef %295) #3
  %298 = zext i1 %297 to i8
  %299 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %298, ptr %299, align 1
  %300 = trunc i32 %295 to i8
  %301 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %300)
  %302 = and i8 %301, 1
  %303 = xor i8 %302, 1
  %304 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %303, ptr %304, align 1
  %305 = xor i32 %295, %293
  %306 = xor i32 %305, 3
  %307 = trunc i32 %306 to i8
  %308 = lshr i8 %307, 4
  %309 = and i8 %308, 1
  %310 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %309, ptr %310, align 1
  %311 = icmp eq i32 %293, 3
  %312 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %311, i32 noundef %293, i32 noundef 3, i32 noundef %295) #3
  %313 = zext i1 %312 to i8
  %314 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %313, ptr %314, align 1
  %315 = icmp slt i32 %295, 0
  %316 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %315, i32 noundef %293, i32 noundef 3, i32 noundef %295) #3
  %317 = zext i1 %316 to i8
  %318 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %317, ptr %318, align 1
  %319 = xor i32 3, %293
  %320 = lshr i32 %319, 31
  %321 = lshr i32 %305, 31
  %322 = add nuw nsw i32 %321, %320
  %323 = icmp eq i32 %322, 2
  %324 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %323, i32 noundef %293, i32 noundef 3, i32 noundef %295) #3
  %325 = zext i1 %324 to i8
  %326 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %325, ptr %326, align 1
  store ptr %294, ptr %MEMORY, align 4
  br label %336

327:                                              ; preds = %276
  %328 = load i32, ptr %NEXT_PC, align 4
  store i32 %328, ptr %PC, align 4
  %329 = add i32 %328, 6
  store i32 %329, ptr %NEXT_PC, align 4
  %330 = load i32, ptr %ESI, align 4
  %331 = load i32, ptr %DSBASE, align 4
  %332 = add i32 %330, 99084
  %333 = add i32 %332, %331
  %334 = load ptr, ptr %MEMORY, align 4
  %335 = call noundef i32 @__remill_read_memory_32(ptr noundef %334, i32 noundef %333) #3
  store i32 %335, ptr %ECX, align 4
  store ptr %334, ptr %MEMORY, align 4
  br label %290

336:                                              ; preds = %290
  %337 = load i32, ptr %NEXT_PC, align 4
  store i32 %337, ptr %PC, align 4
  %338 = add i32 %337, 6
  store i32 %338, ptr %NEXT_PC, align 4
  %339 = load i32, ptr %NEXT_PC, align 4
  %340 = add i32 %339, 157
  %341 = load i32, ptr %NEXT_PC, align 4
  %342 = load ptr, ptr %MEMORY, align 4
  %343 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %344 = load i8, ptr %343, align 1
  %345 = icmp eq i8 %344, 0
  %346 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %345) #4
  %347 = zext i1 %346 to i8
  store i8 %347, ptr %BRANCH_TAKEN, align 1
  %348 = select i1 %346, i32 %340, i32 %341
  store i32 %348, ptr %NEXT_PC, align 4
  store ptr %342, ptr %MEMORY, align 4
  %349 = load i8, ptr %BRANCH_TAKEN, align 1
  %350 = icmp eq i8 %349, 1
  br i1 %350, label %351, label %355

351:                                              ; preds = %1852, %1538, %1316, %979, %735, %486, %336
  %352 = load i32, ptr %NEXT_PC, align 4
  store i32 %352, ptr %PC, align 4
  %353 = add i32 %352, 5
  store i32 %353, ptr %NEXT_PC, align 4
  %354 = load ptr, ptr %MEMORY, align 4
  store i32 13267464, ptr %EAX, align 4
  store ptr %354, ptr %MEMORY, align 4
  br label %1335

355:                                              ; preds = %336
  %356 = load i32, ptr %NEXT_PC, align 4
  store i32 %356, ptr %PC, align 4
  %357 = add i32 %356, 3
  store i32 %357, ptr %NEXT_PC, align 4
  %358 = load i32, ptr %EBP, align 4
  %359 = load i32, ptr %SSBASE, align 4
  %360 = add i32 %358, 8
  %361 = add i32 %360, %359
  %362 = load ptr, ptr %MEMORY, align 4
  %363 = call noundef i32 @__remill_read_memory_32(ptr noundef %362, i32 noundef %361) #3
  store i32 %363, ptr %EDX, align 4
  store ptr %362, ptr %MEMORY, align 4
  br label %364

364:                                              ; preds = %355
  %365 = load i32, ptr %NEXT_PC, align 4
  store i32 %365, ptr %PC, align 4
  %366 = add i32 %365, 3
  store i32 %366, ptr %NEXT_PC, align 4
  %367 = load i32, ptr %EDX, align 4
  %368 = load ptr, ptr %MEMORY, align 4
  %369 = sub i32 %367, -100
  %370 = icmp ult i32 %367, -100
  %371 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %370, i32 noundef %367, i32 noundef -100, i32 noundef %369) #3
  %372 = zext i1 %371 to i8
  %373 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %372, ptr %373, align 1
  %374 = trunc i32 %369 to i8
  %375 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %374)
  %376 = and i8 %375, 1
  %377 = xor i8 %376, 1
  %378 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %377, ptr %378, align 1
  %379 = xor i32 %369, %367
  %380 = xor i32 %379, -100
  %381 = trunc i32 %380 to i8
  %382 = lshr i8 %381, 4
  %383 = and i8 %382, 1
  %384 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %383, ptr %384, align 1
  %385 = icmp eq i32 %367, -100
  %386 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %385, i32 noundef %367, i32 noundef -100, i32 noundef %369) #3
  %387 = zext i1 %386 to i8
  %388 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %387, ptr %388, align 1
  %389 = icmp slt i32 %369, 0
  %390 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %389, i32 noundef %367, i32 noundef -100, i32 noundef %369) #3
  %391 = zext i1 %390 to i8
  %392 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %391, ptr %392, align 1
  %393 = xor i32 -100, %367
  %394 = lshr i32 %393, 31
  %395 = lshr i32 %379, 31
  %396 = add nuw nsw i32 %395, %394
  %397 = icmp eq i32 %396, 2
  %398 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %397, i32 noundef %367, i32 noundef -100, i32 noundef %369) #3
  %399 = zext i1 %398 to i8
  %400 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %399, ptr %400, align 1
  store ptr %368, ptr %MEMORY, align 4
  br label %401

401:                                              ; preds = %364
  %402 = load i32, ptr %NEXT_PC, align 4
  store i32 %402, ptr %PC, align 4
  %403 = add i32 %402, 2
  store i32 %403, ptr %NEXT_PC, align 4
  %404 = load i32, ptr %NEXT_PC, align 4
  %405 = add i32 %404, 49
  %406 = load i32, ptr %NEXT_PC, align 4
  %407 = load ptr, ptr %MEMORY, align 4
  %408 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %409 = load i8, ptr %408, align 1
  %410 = icmp eq i8 %409, 0
  %411 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %410) #4
  %412 = zext i1 %411 to i8
  store i8 %412, ptr %BRANCH_TAKEN, align 1
  %413 = select i1 %411, i32 %405, i32 %406
  store i32 %413, ptr %NEXT_PC, align 4
  store ptr %407, ptr %MEMORY, align 4
  %414 = load i8, ptr %BRANCH_TAKEN, align 1
  %415 = icmp eq i8 %414, 1
  br i1 %415, label %416, label %453

416:                                              ; preds = %401
  %417 = load i32, ptr %NEXT_PC, align 4
  store i32 %417, ptr %PC, align 4
  %418 = add i32 %417, 3
  store i32 %418, ptr %NEXT_PC, align 4
  %419 = load i32, ptr %EDX, align 4
  %420 = load ptr, ptr %MEMORY, align 4
  %421 = sub i32 %419, -101
  %422 = icmp ult i32 %419, -101
  %423 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %422, i32 noundef %419, i32 noundef -101, i32 noundef %421) #3
  %424 = zext i1 %423 to i8
  %425 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %424, ptr %425, align 1
  %426 = trunc i32 %421 to i8
  %427 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %426)
  %428 = and i8 %427, 1
  %429 = xor i8 %428, 1
  %430 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %429, ptr %430, align 1
  %431 = xor i32 %421, %419
  %432 = xor i32 %431, -101
  %433 = trunc i32 %432 to i8
  %434 = lshr i8 %433, 4
  %435 = and i8 %434, 1
  %436 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %435, ptr %436, align 1
  %437 = icmp eq i32 %419, -101
  %438 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %437, i32 noundef %419, i32 noundef -101, i32 noundef %421) #3
  %439 = zext i1 %438 to i8
  %440 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %439, ptr %440, align 1
  %441 = icmp slt i32 %421, 0
  %442 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %441, i32 noundef %419, i32 noundef -101, i32 noundef %421) #3
  %443 = zext i1 %442 to i8
  %444 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %443, ptr %444, align 1
  %445 = xor i32 -101, %419
  %446 = lshr i32 %445, 31
  %447 = lshr i32 %431, 31
  %448 = add nuw nsw i32 %447, %446
  %449 = icmp eq i32 %448, 2
  %450 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %449, i32 noundef %419, i32 noundef -101, i32 noundef %421) #3
  %451 = zext i1 %450 to i8
  %452 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %451, ptr %452, align 1
  store ptr %420, ptr %MEMORY, align 4
  br label %684

453:                                              ; preds = %401
  %454 = load i32, ptr %NEXT_PC, align 4
  store i32 %454, ptr %PC, align 4
  %455 = add i32 %454, 6
  store i32 %455, ptr %NEXT_PC, align 4
  %456 = load i32, ptr %ESI, align 4
  %457 = load i32, ptr %DSBASE, align 4
  %458 = add i32 %456, 99076
  %459 = add i32 %458, %457
  %460 = load ptr, ptr %MEMORY, align 4
  %461 = call noundef i32 @__remill_read_memory_32(ptr noundef %460, i32 noundef %459) #3
  store i32 %461, ptr %EDX, align 4
  store ptr %460, ptr %MEMORY, align 4
  br label %462

462:                                              ; preds = %453
  %463 = load i32, ptr %NEXT_PC, align 4
  store i32 %463, ptr %PC, align 4
  %464 = add i32 %463, 2
  store i32 %464, ptr %NEXT_PC, align 4
  %465 = load i32, ptr %EDX, align 4
  %466 = load i32, ptr %EDX, align 4
  %467 = load ptr, ptr %MEMORY, align 4
  %468 = and i32 %466, %465
  %469 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %469, align 1
  %470 = trunc i32 %468 to i8
  %471 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %470)
  %472 = and i8 %471, 1
  %473 = xor i8 %472, 1
  %474 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %473, ptr %474, align 1
  %475 = icmp eq i32 %468, 0
  %476 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %475, i32 noundef %465, i32 noundef %466, i32 noundef %468) #3
  %477 = zext i1 %476 to i8
  %478 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %477, ptr %478, align 1
  %479 = icmp slt i32 %468, 0
  %480 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %479, i32 noundef %465, i32 noundef %466, i32 noundef %468) #3
  %481 = zext i1 %480 to i8
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %481, ptr %482, align 1
  %483 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %483, align 1
  %484 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %484, align 1
  %485 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %485, ptr %484, align 1
  store ptr %467, ptr %MEMORY, align 4
  br label %486

486:                                              ; preds = %462
  %487 = load i32, ptr %NEXT_PC, align 4
  store i32 %487, ptr %PC, align 4
  %488 = add i32 %487, 6
  store i32 %488, ptr %NEXT_PC, align 4
  %489 = load i32, ptr %NEXT_PC, align 4
  %490 = add i32 %489, 135
  %491 = load i32, ptr %NEXT_PC, align 4
  %492 = load ptr, ptr %MEMORY, align 4
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %494 = load i8, ptr %493, align 1
  store i8 %494, ptr %BRANCH_TAKEN, align 1
  %495 = icmp eq i8 %494, 0
  %496 = select i1 %495, i32 %491, i32 %490
  store i32 %496, ptr %NEXT_PC, align 4
  store ptr %492, ptr %MEMORY, align 4
  %497 = load i8, ptr %BRANCH_TAKEN, align 1
  %498 = icmp eq i8 %497, 1
  br i1 %498, label %351, label %499

499:                                              ; preds = %486
  %500 = load i32, ptr %NEXT_PC, align 4
  store i32 %500, ptr %PC, align 4
  %501 = add i32 %500, 2
  store i32 %501, ptr %NEXT_PC, align 4
  %502 = load i32, ptr %EAX, align 4
  %503 = load i32, ptr %EAX, align 4
  %504 = load ptr, ptr %MEMORY, align 4
  %505 = xor i32 %503, %502
  store i32 %505, ptr %EAX, align 4
  %506 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %506, align 1
  %507 = trunc i32 %505 to i8
  %508 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %507)
  %509 = and i8 %508, 1
  %510 = xor i8 %509, 1
  %511 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %510, ptr %511, align 1
  %512 = icmp eq i32 %502, %503
  %513 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %512, i32 noundef %502, i32 noundef %503, i32 noundef %505) #3
  %514 = zext i1 %513 to i8
  %515 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %514, ptr %515, align 1
  %516 = icmp slt i32 %505, 0
  %517 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %516, i32 noundef %502, i32 noundef %503, i32 noundef %505) #3
  %518 = zext i1 %517 to i8
  %519 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %518, ptr %519, align 1
  %520 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %520, align 1
  %521 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %521, align 1
  %522 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %522, ptr %521, align 1
  store ptr %504, ptr %MEMORY, align 4
  br label %523

523:                                              ; preds = %499
  %524 = load i32, ptr %NEXT_PC, align 4
  store i32 %524, ptr %PC, align 4
  %525 = add i32 %524, 2
  store i32 %525, ptr %NEXT_PC, align 4
  %526 = load i32, ptr %ECX, align 4
  %527 = load i32, ptr %ECX, align 4
  %528 = load ptr, ptr %MEMORY, align 4
  %529 = and i32 %527, %526
  %530 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %530, align 1
  %531 = trunc i32 %529 to i8
  %532 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %531)
  %533 = and i8 %532, 1
  %534 = xor i8 %533, 1
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %534, ptr %535, align 1
  %536 = icmp eq i32 %529, 0
  %537 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %536, i32 noundef %526, i32 noundef %527, i32 noundef %529) #3
  %538 = zext i1 %537 to i8
  %539 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %538, ptr %539, align 1
  %540 = icmp slt i32 %529, 0
  %541 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %540, i32 noundef %526, i32 noundef %527, i32 noundef %529) #3
  %542 = zext i1 %541 to i8
  %543 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %542, ptr %543, align 1
  %544 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %544, align 1
  %545 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %545, align 1
  %546 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %546, ptr %545, align 1
  store ptr %528, ptr %MEMORY, align 4
  br label %547

547:                                              ; preds = %523
  %548 = load i32, ptr %NEXT_PC, align 4
  store i32 %548, ptr %PC, align 4
  %549 = add i32 %548, 2
  store i32 %549, ptr %NEXT_PC, align 4
  %550 = load i32, ptr %ESI, align 4
  %551 = load ptr, ptr %MEMORY, align 4
  store i32 %550, ptr %ECX, align 4
  store ptr %551, ptr %MEMORY, align 4
  br label %552

552:                                              ; preds = %547
  %553 = load i32, ptr %NEXT_PC, align 4
  store i32 %553, ptr %PC, align 4
  %554 = add i32 %553, 3
  store i32 %554, ptr %NEXT_PC, align 4
  %555 = load ptr, ptr %MEMORY, align 4
  %556 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %557 = load i8, ptr %556, align 1
  store i8 %557, ptr %AL, align 1
  store ptr %555, ptr %MEMORY, align 4
  br label %558

558:                                              ; preds = %552
  %559 = load i32, ptr %NEXT_PC, align 4
  store i32 %559, ptr %PC, align 4
  %560 = add i32 %559, 1
  store i32 %560, ptr %NEXT_PC, align 4
  %561 = load i32, ptr %EAX, align 4
  %562 = load ptr, ptr %MEMORY, align 4
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %564 = load i32, ptr %563, align 8
  %565 = add i32 %564, -4
  %566 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %567 = load i32, ptr %566, align 8
  %568 = add i32 %565, %567
  %569 = call noundef ptr @__remill_write_memory_32(ptr noundef %562, i32 noundef %568, i32 noundef %561) #3
  store i32 %565, ptr %563, align 8
  store ptr %569, ptr %MEMORY, align 4
  br label %570

570:                                              ; preds = %558
  %571 = load i32, ptr %NEXT_PC, align 4
  store i32 %571, ptr %PC, align 4
  %572 = add i32 %571, 1
  store i32 %572, ptr %NEXT_PC, align 4
  %573 = load i32, ptr %EDX, align 4
  %574 = load ptr, ptr %MEMORY, align 4
  %575 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %576 = load i32, ptr %575, align 8
  %577 = add i32 %576, -4
  %578 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %579 = load i32, ptr %578, align 8
  %580 = add i32 %577, %579
  %581 = call noundef ptr @__remill_write_memory_32(ptr noundef %574, i32 noundef %580, i32 noundef %573) #3
  store i32 %577, ptr %575, align 8
  store ptr %581, ptr %MEMORY, align 4
  br label %582

582:                                              ; preds = %570
  %583 = load i32, ptr %NEXT_PC, align 4
  store i32 %583, ptr %PC, align 4
  %584 = add i32 %583, 5
  store i32 %584, ptr %NEXT_PC, align 4
  %585 = load i32, ptr %NEXT_PC, align 4
  %586 = add i32 %585, 1087159110
  %587 = load i32, ptr %NEXT_PC, align 4
  %588 = load ptr, ptr %MEMORY, align 4
  %589 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %590 = load i32, ptr %589, align 8
  %591 = add i32 %590, -4
  %592 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %593 = load i32, ptr %592, align 8
  %594 = add i32 %591, %593
  %595 = call noundef ptr @__remill_write_memory_32(ptr noundef %588, i32 noundef %594, i32 noundef %587) #3
  store i32 %591, ptr %589, align 8
  %596 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %586, ptr %596, align 8
  store i32 %586, ptr %NEXT_PC, align 4
  store i32 %587, ptr %RETURN_PC, align 4
  store ptr %595, ptr %MEMORY, align 4
  %597 = load ptr, ptr %MEMORY, align 4
  %598 = load i32, ptr %PC, align 4
  %599 = call ptr @sub_748580(ptr %state, i32 %598, ptr %597)
  %600 = load i32, ptr %RETURN_PC, align 4
  store i32 %600, ptr %NEXT_PC, align 4
  br label %601

601:                                              ; preds = %582
  %602 = load i32, ptr %NEXT_PC, align 4
  store i32 %602, ptr %PC, align 4
  %603 = add i32 %602, 3
  store i32 %603, ptr %NEXT_PC, align 4
  %604 = load i32, ptr %EBP, align 4
  %605 = load i32, ptr %SSBASE, align 4
  %606 = sub i32 %604, 12
  %607 = add i32 %606, %605
  %608 = load ptr, ptr %MEMORY, align 4
  %609 = call noundef i32 @__remill_read_memory_32(ptr noundef %608, i32 noundef %607) #3
  store i32 %609, ptr %ECX, align 4
  store ptr %608, ptr %MEMORY, align 4
  br label %610

610:                                              ; preds = %601
  %611 = load i32, ptr %NEXT_PC, align 4
  store i32 %611, ptr %PC, align 4
  %612 = add i32 %611, 7
  store i32 %612, ptr %NEXT_PC, align 4
  %613 = load i32, ptr %FSBASE, align 4
  %614 = add i32 0, %613
  %615 = load i32, ptr %ECX, align 4
  %616 = load ptr, ptr %MEMORY, align 4
  %617 = call noundef ptr @__remill_write_memory_32(ptr noundef %616, i32 noundef %614, i32 noundef %615) #3
  store ptr %617, ptr %MEMORY, align 4
  br label %618

618:                                              ; preds = %610
  %619 = load i32, ptr %NEXT_PC, align 4
  store i32 %619, ptr %PC, align 4
  %620 = add i32 %619, 1
  store i32 %620, ptr %NEXT_PC, align 4
  %621 = load ptr, ptr %MEMORY, align 4
  %622 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %623 = load i32, ptr %622, align 8
  %624 = add i32 %623, 4
  store i32 %624, ptr %622, align 8
  %625 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %626 = load i32, ptr %625, align 8
  %627 = add i32 %626, %623
  %628 = call noundef i32 @__remill_read_memory_32(ptr noundef %621, i32 noundef %627) #3
  store i32 %628, ptr %ECX, align 4
  store ptr %621, ptr %MEMORY, align 4
  br label %629

629:                                              ; preds = %618
  %630 = load i32, ptr %NEXT_PC, align 4
  store i32 %630, ptr %PC, align 4
  %631 = add i32 %630, 1
  store i32 %631, ptr %NEXT_PC, align 4
  %632 = load ptr, ptr %MEMORY, align 4
  %633 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %634 = load i32, ptr %633, align 8
  %635 = add i32 %634, 4
  store i32 %635, ptr %633, align 8
  %636 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %637 = load i32, ptr %636, align 8
  %638 = add i32 %637, %634
  %639 = call noundef i32 @__remill_read_memory_32(ptr noundef %632, i32 noundef %638) #3
  store i32 %639, ptr %EDI, align 4
  store ptr %632, ptr %MEMORY, align 4
  br label %640

640:                                              ; preds = %629
  %641 = load i32, ptr %NEXT_PC, align 4
  store i32 %641, ptr %PC, align 4
  %642 = add i32 %641, 1
  store i32 %642, ptr %NEXT_PC, align 4
  %643 = load ptr, ptr %MEMORY, align 4
  %644 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %645 = load i32, ptr %644, align 8
  %646 = add i32 %645, 4
  store i32 %646, ptr %644, align 8
  %647 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %648 = load i32, ptr %647, align 8
  %649 = add i32 %648, %645
  %650 = call noundef i32 @__remill_read_memory_32(ptr noundef %643, i32 noundef %649) #3
  store i32 %650, ptr %ESI, align 4
  store ptr %643, ptr %MEMORY, align 4
  br label %651

651:                                              ; preds = %640
  %652 = load i32, ptr %NEXT_PC, align 4
  store i32 %652, ptr %PC, align 4
  %653 = add i32 %652, 2
  store i32 %653, ptr %NEXT_PC, align 4
  %654 = load i32, ptr %EBP, align 4
  %655 = load ptr, ptr %MEMORY, align 4
  store i32 %654, ptr %ESP, align 4
  store ptr %655, ptr %MEMORY, align 4
  br label %656

656:                                              ; preds = %651
  %657 = load i32, ptr %NEXT_PC, align 4
  store i32 %657, ptr %PC, align 4
  %658 = add i32 %657, 1
  store i32 %658, ptr %NEXT_PC, align 4
  %659 = load ptr, ptr %MEMORY, align 4
  %660 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %661 = load i32, ptr %660, align 8
  %662 = add i32 %661, 4
  store i32 %662, ptr %660, align 8
  %663 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %664 = load i32, ptr %663, align 8
  %665 = add i32 %664, %661
  %666 = call noundef i32 @__remill_read_memory_32(ptr noundef %659, i32 noundef %665) #3
  store i32 %666, ptr %EBP, align 4
  store ptr %659, ptr %MEMORY, align 4
  br label %667

667:                                              ; preds = %656
  %668 = load i32, ptr %NEXT_PC, align 4
  store i32 %668, ptr %PC, align 4
  %669 = add i32 %668, 3
  store i32 %669, ptr %NEXT_PC, align 4
  %670 = load ptr, ptr %MEMORY, align 4
  %671 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %672 = load i32, ptr %671, align 8
  %673 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %674 = load i32, ptr %673, align 8
  %675 = add i32 %674, %672
  %676 = call noundef i32 @__remill_read_memory_32(ptr noundef %670, i32 noundef %675) #3
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %676, ptr %677, align 8
  store i32 %676, ptr %NEXT_PC, align 4
  %678 = load i32, ptr %671, align 8
  %679 = add i32 12, %678
  store i32 %679, ptr %671, align 8
  store ptr %670, ptr %MEMORY, align 4
  %680 = load i32, ptr %NEXT_PC, align 4
  store i32 %680, ptr %PC, align 4
  %681 = load ptr, ptr %MEMORY, align 4
  %682 = load i32, ptr %PC, align 4
  %683 = tail call ptr @__remill_function_return(ptr %state, i32 %682, ptr %681)
  ret ptr %683

684:                                              ; preds = %416
  %685 = load i32, ptr %NEXT_PC, align 4
  store i32 %685, ptr %PC, align 4
  %686 = add i32 %685, 6
  store i32 %686, ptr %NEXT_PC, align 4
  %687 = load i32, ptr %NEXT_PC, align 4
  %688 = add i32 %687, 137
  %689 = load i32, ptr %NEXT_PC, align 4
  %690 = load ptr, ptr %MEMORY, align 4
  %691 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %692 = load i8, ptr %691, align 1
  %693 = icmp eq i8 %692, 0
  %694 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %693) #4
  %695 = zext i1 %694 to i8
  store i8 %695, ptr %BRANCH_TAKEN, align 1
  %696 = select i1 %694, i32 %688, i32 %689
  store i32 %696, ptr %NEXT_PC, align 4
  store ptr %690, ptr %MEMORY, align 4
  %697 = load i8, ptr %BRANCH_TAKEN, align 1
  %698 = icmp eq i8 %697, 1
  br i1 %698, label %699, label %705

699:                                              ; preds = %684
  %700 = load i32, ptr %NEXT_PC, align 4
  store i32 %700, ptr %PC, align 4
  %701 = add i32 %700, 3
  store i32 %701, ptr %NEXT_PC, align 4
  %702 = load i32, ptr %EDX, align 4
  %703 = add i32 %702, 20
  %704 = load ptr, ptr %MEMORY, align 4
  store i32 %703, ptr %EAX, align 4
  store ptr %704, ptr %MEMORY, align 4
  br label %1501

705:                                              ; preds = %684
  %706 = load i32, ptr %NEXT_PC, align 4
  store i32 %706, ptr %PC, align 4
  %707 = add i32 %706, 7
  store i32 %707, ptr %NEXT_PC, align 4
  %708 = load i32, ptr %ESI, align 4
  %709 = load i32, ptr %DSBASE, align 4
  %710 = add i32 %708, 99076
  %711 = add i32 %710, %709
  %712 = load ptr, ptr %MEMORY, align 4
  %713 = call noundef i32 @__remill_read_memory_32(ptr noundef %712, i32 noundef %711) #3
  %714 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %713, i32 noundef 0, i32 noundef %713) #3
  %715 = zext i1 %714 to i8
  %716 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %715, ptr %716, align 1
  %717 = trunc i32 %713 to i8
  %718 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %717)
  %719 = and i8 %718, 1
  %720 = xor i8 %719, 1
  %721 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %720, ptr %721, align 1
  %722 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %722, align 1
  %723 = icmp eq i32 %713, 0
  %724 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %723, i32 noundef %713, i32 noundef 0, i32 noundef %713) #3
  %725 = zext i1 %724 to i8
  %726 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %725, ptr %726, align 1
  %727 = icmp slt i32 %713, 0
  %728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %727, i32 noundef %713, i32 noundef 0, i32 noundef %713) #3
  %729 = zext i1 %728 to i8
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %729, ptr %730, align 1
  %731 = lshr i32 %713, 31
  %732 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %713, i32 noundef 0, i32 noundef %713) #3
  %733 = zext i1 %732 to i8
  %734 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %733, ptr %734, align 1
  store ptr %712, ptr %MEMORY, align 4
  br label %735

735:                                              ; preds = %705
  %736 = load i32, ptr %NEXT_PC, align 4
  store i32 %736, ptr %PC, align 4
  %737 = add i32 %736, 2
  store i32 %737, ptr %NEXT_PC, align 4
  %738 = load i32, ptr %NEXT_PC, align 4
  %739 = add i32 %738, 82
  %740 = load i32, ptr %NEXT_PC, align 4
  %741 = load ptr, ptr %MEMORY, align 4
  %742 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %743 = load i8, ptr %742, align 1
  %744 = icmp ne i8 %743, 0
  %745 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %746 = load i8, ptr %745, align 1
  %747 = icmp ne i8 %746, 0
  %748 = xor i1 %744, %747
  %749 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %748) #4
  %750 = zext i1 %749 to i8
  store i8 %750, ptr %BRANCH_TAKEN, align 1
  %751 = select i1 %749, i32 %739, i32 %740
  store i32 %751, ptr %NEXT_PC, align 4
  store ptr %741, ptr %MEMORY, align 4
  %752 = load i8, ptr %BRANCH_TAKEN, align 1
  %753 = icmp eq i8 %752, 1
  br i1 %753, label %351, label %754

754:                                              ; preds = %735
  %755 = load i32, ptr %NEXT_PC, align 4
  store i32 %755, ptr %PC, align 4
  %756 = add i32 %755, 2
  store i32 %756, ptr %NEXT_PC, align 4
  %757 = load i32, ptr %ECX, align 4
  %758 = load i32, ptr %ECX, align 4
  %759 = load ptr, ptr %MEMORY, align 4
  %760 = and i32 %758, %757
  %761 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %761, align 1
  %762 = trunc i32 %760 to i8
  %763 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %762)
  %764 = and i8 %763, 1
  %765 = xor i8 %764, 1
  %766 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %765, ptr %766, align 1
  %767 = icmp eq i32 %760, 0
  %768 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %767, i32 noundef %757, i32 noundef %758, i32 noundef %760) #3
  %769 = zext i1 %768 to i8
  %770 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %769, ptr %770, align 1
  %771 = icmp slt i32 %760, 0
  %772 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %771, i32 noundef %757, i32 noundef %758, i32 noundef %760) #3
  %773 = zext i1 %772 to i8
  %774 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %773, ptr %774, align 1
  %775 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %775, align 1
  %776 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %776, align 1
  %777 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %777, ptr %776, align 1
  store ptr %759, ptr %MEMORY, align 4
  br label %778

778:                                              ; preds = %754
  %779 = load i32, ptr %NEXT_PC, align 4
  store i32 %779, ptr %PC, align 4
  %780 = add i32 %779, 2
  store i32 %780, ptr %NEXT_PC, align 4
  %781 = load i32, ptr %NEXT_PC, align 4
  %782 = add i32 %781, 33
  %783 = load i32, ptr %NEXT_PC, align 4
  %784 = load ptr, ptr %MEMORY, align 4
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %786 = load i8, ptr %785, align 1
  %787 = icmp eq i8 %786, 0
  %788 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %787) #4
  %789 = zext i1 %788 to i8
  store i8 %789, ptr %BRANCH_TAKEN, align 1
  %790 = select i1 %788, i32 %782, i32 %783
  store i32 %790, ptr %NEXT_PC, align 4
  store ptr %784, ptr %MEMORY, align 4
  %791 = load i8, ptr %BRANCH_TAKEN, align 1
  %792 = icmp eq i8 %791, 1
  br i1 %792, label %793, label %802

793:                                              ; preds = %778
  %794 = load i32, ptr %NEXT_PC, align 4
  store i32 %794, ptr %PC, align 4
  %795 = add i32 %794, 6
  store i32 %795, ptr %NEXT_PC, align 4
  %796 = load i32, ptr %ESI, align 4
  %797 = load i32, ptr %DSBASE, align 4
  %798 = add i32 %796, 99020
  %799 = add i32 %798, %797
  %800 = load ptr, ptr %MEMORY, align 4
  %801 = call noundef i32 @__remill_read_memory_32(ptr noundef %800, i32 noundef %799) #3
  store i32 %801, ptr %EDI, align 4
  store ptr %800, ptr %MEMORY, align 4
  br label %931

802:                                              ; preds = %778
  %803 = load i32, ptr %NEXT_PC, align 4
  store i32 %803, ptr %PC, align 4
  %804 = add i32 %803, 2
  store i32 %804, ptr %NEXT_PC, align 4
  %805 = load ptr, ptr %MEMORY, align 4
  %806 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %807 = load i32, ptr %806, align 8
  %808 = add i32 %807, -4
  %809 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %810 = load i32, ptr %809, align 8
  %811 = add i32 %808, %810
  %812 = call noundef ptr @__remill_write_memory_32(ptr noundef %805, i32 noundef %811, i32 noundef 1) #3
  store i32 %808, ptr %806, align 8
  store ptr %812, ptr %MEMORY, align 4
  br label %813

813:                                              ; preds = %802
  %814 = load i32, ptr %NEXT_PC, align 4
  store i32 %814, ptr %PC, align 4
  %815 = add i32 %814, 5
  store i32 %815, ptr %NEXT_PC, align 4
  %816 = load ptr, ptr %MEMORY, align 4
  %817 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %818 = load i32, ptr %817, align 8
  %819 = add i32 %818, -4
  %820 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %821 = load i32, ptr %820, align 8
  %822 = add i32 %819, %821
  %823 = call noundef ptr @__remill_write_memory_32(ptr noundef %816, i32 noundef %822, i32 noundef 162) #3
  store i32 %819, ptr %817, align 8
  store ptr %823, ptr %MEMORY, align 4
  br label %824

824:                                              ; preds = %813
  %825 = load i32, ptr %NEXT_PC, align 4
  store i32 %825, ptr %PC, align 4
  %826 = add i32 %825, 2
  store i32 %826, ptr %NEXT_PC, align 4
  %827 = load i32, ptr %ESI, align 4
  %828 = load ptr, ptr %MEMORY, align 4
  store i32 %827, ptr %ECX, align 4
  store ptr %828, ptr %MEMORY, align 4
  br label %829

829:                                              ; preds = %824
  %830 = load i32, ptr %NEXT_PC, align 4
  store i32 %830, ptr %PC, align 4
  %831 = add i32 %830, 5
  store i32 %831, ptr %NEXT_PC, align 4
  %832 = load i32, ptr %NEXT_PC, align 4
  %833 = add i32 %832, 1087159055
  %834 = load i32, ptr %NEXT_PC, align 4
  %835 = load ptr, ptr %MEMORY, align 4
  %836 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %837 = load i32, ptr %836, align 8
  %838 = add i32 %837, -4
  %839 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %840 = load i32, ptr %839, align 8
  %841 = add i32 %838, %840
  %842 = call noundef ptr @__remill_write_memory_32(ptr noundef %835, i32 noundef %841, i32 noundef %834) #3
  store i32 %838, ptr %836, align 8
  %843 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %833, ptr %843, align 8
  store i32 %833, ptr %NEXT_PC, align 4
  store i32 %834, ptr %RETURN_PC, align 4
  store ptr %842, ptr %MEMORY, align 4
  %844 = load ptr, ptr %MEMORY, align 4
  %845 = load i32, ptr %PC, align 4
  %846 = call ptr @sub_748580(ptr %state, i32 %845, ptr %844)
  %847 = load i32, ptr %RETURN_PC, align 4
  store i32 %847, ptr %NEXT_PC, align 4
  br label %848

848:                                              ; preds = %829
  %849 = load i32, ptr %NEXT_PC, align 4
  store i32 %849, ptr %PC, align 4
  %850 = add i32 %849, 3
  store i32 %850, ptr %NEXT_PC, align 4
  %851 = load i32, ptr %EBP, align 4
  %852 = load i32, ptr %SSBASE, align 4
  %853 = sub i32 %851, 12
  %854 = add i32 %853, %852
  %855 = load ptr, ptr %MEMORY, align 4
  %856 = call noundef i32 @__remill_read_memory_32(ptr noundef %855, i32 noundef %854) #3
  store i32 %856, ptr %ECX, align 4
  store ptr %855, ptr %MEMORY, align 4
  br label %857

857:                                              ; preds = %848
  %858 = load i32, ptr %NEXT_PC, align 4
  store i32 %858, ptr %PC, align 4
  %859 = add i32 %858, 7
  store i32 %859, ptr %NEXT_PC, align 4
  %860 = load i32, ptr %FSBASE, align 4
  %861 = add i32 0, %860
  %862 = load i32, ptr %ECX, align 4
  %863 = load ptr, ptr %MEMORY, align 4
  %864 = call noundef ptr @__remill_write_memory_32(ptr noundef %863, i32 noundef %861, i32 noundef %862) #3
  store ptr %864, ptr %MEMORY, align 4
  br label %865

865:                                              ; preds = %857
  %866 = load i32, ptr %NEXT_PC, align 4
  store i32 %866, ptr %PC, align 4
  %867 = add i32 %866, 1
  store i32 %867, ptr %NEXT_PC, align 4
  %868 = load ptr, ptr %MEMORY, align 4
  %869 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %870 = load i32, ptr %869, align 8
  %871 = add i32 %870, 4
  store i32 %871, ptr %869, align 8
  %872 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %873 = load i32, ptr %872, align 8
  %874 = add i32 %873, %870
  %875 = call noundef i32 @__remill_read_memory_32(ptr noundef %868, i32 noundef %874) #3
  store i32 %875, ptr %ECX, align 4
  store ptr %868, ptr %MEMORY, align 4
  br label %876

876:                                              ; preds = %865
  %877 = load i32, ptr %NEXT_PC, align 4
  store i32 %877, ptr %PC, align 4
  %878 = add i32 %877, 1
  store i32 %878, ptr %NEXT_PC, align 4
  %879 = load ptr, ptr %MEMORY, align 4
  %880 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %881 = load i32, ptr %880, align 8
  %882 = add i32 %881, 4
  store i32 %882, ptr %880, align 8
  %883 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %884 = load i32, ptr %883, align 8
  %885 = add i32 %884, %881
  %886 = call noundef i32 @__remill_read_memory_32(ptr noundef %879, i32 noundef %885) #3
  store i32 %886, ptr %EDI, align 4
  store ptr %879, ptr %MEMORY, align 4
  br label %887

887:                                              ; preds = %876
  %888 = load i32, ptr %NEXT_PC, align 4
  store i32 %888, ptr %PC, align 4
  %889 = add i32 %888, 1
  store i32 %889, ptr %NEXT_PC, align 4
  %890 = load ptr, ptr %MEMORY, align 4
  %891 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %892 = load i32, ptr %891, align 8
  %893 = add i32 %892, 4
  store i32 %893, ptr %891, align 8
  %894 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %895 = load i32, ptr %894, align 8
  %896 = add i32 %895, %892
  %897 = call noundef i32 @__remill_read_memory_32(ptr noundef %890, i32 noundef %896) #3
  store i32 %897, ptr %ESI, align 4
  store ptr %890, ptr %MEMORY, align 4
  br label %898

898:                                              ; preds = %887
  %899 = load i32, ptr %NEXT_PC, align 4
  store i32 %899, ptr %PC, align 4
  %900 = add i32 %899, 2
  store i32 %900, ptr %NEXT_PC, align 4
  %901 = load i32, ptr %EBP, align 4
  %902 = load ptr, ptr %MEMORY, align 4
  store i32 %901, ptr %ESP, align 4
  store ptr %902, ptr %MEMORY, align 4
  br label %903

903:                                              ; preds = %898
  %904 = load i32, ptr %NEXT_PC, align 4
  store i32 %904, ptr %PC, align 4
  %905 = add i32 %904, 1
  store i32 %905, ptr %NEXT_PC, align 4
  %906 = load ptr, ptr %MEMORY, align 4
  %907 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %908 = load i32, ptr %907, align 8
  %909 = add i32 %908, 4
  store i32 %909, ptr %907, align 8
  %910 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %911 = load i32, ptr %910, align 8
  %912 = add i32 %911, %908
  %913 = call noundef i32 @__remill_read_memory_32(ptr noundef %906, i32 noundef %912) #3
  store i32 %913, ptr %EBP, align 4
  store ptr %906, ptr %MEMORY, align 4
  br label %914

914:                                              ; preds = %903
  %915 = load i32, ptr %NEXT_PC, align 4
  store i32 %915, ptr %PC, align 4
  %916 = add i32 %915, 3
  store i32 %916, ptr %NEXT_PC, align 4
  %917 = load ptr, ptr %MEMORY, align 4
  %918 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %919 = load i32, ptr %918, align 8
  %920 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %921 = load i32, ptr %920, align 8
  %922 = add i32 %921, %919
  %923 = call noundef i32 @__remill_read_memory_32(ptr noundef %917, i32 noundef %922) #3
  %924 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %923, ptr %924, align 8
  store i32 %923, ptr %NEXT_PC, align 4
  %925 = load i32, ptr %918, align 8
  %926 = add i32 12, %925
  store i32 %926, ptr %918, align 8
  store ptr %917, ptr %MEMORY, align 4
  %927 = load i32, ptr %NEXT_PC, align 4
  store i32 %927, ptr %PC, align 4
  %928 = load ptr, ptr %MEMORY, align 4
  %929 = load i32, ptr %PC, align 4
  %930 = tail call ptr @__remill_function_return(ptr %state, i32 %929, ptr %928)
  ret ptr %930

931:                                              ; preds = %793
  %932 = load i32, ptr %NEXT_PC, align 4
  store i32 %932, ptr %PC, align 4
  %933 = add i32 %932, 2
  store i32 %933, ptr %NEXT_PC, align 4
  %934 = load i32, ptr %ECX, align 4
  %935 = load i32, ptr %ECX, align 4
  %936 = load ptr, ptr %MEMORY, align 4
  %937 = xor i32 %935, %934
  store i32 %937, ptr %ECX, align 4
  %938 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %938, align 1
  %939 = trunc i32 %937 to i8
  %940 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %939)
  %941 = and i8 %940, 1
  %942 = xor i8 %941, 1
  %943 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %942, ptr %943, align 1
  %944 = icmp eq i32 %934, %935
  %945 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %944, i32 noundef %934, i32 noundef %935, i32 noundef %937) #3
  %946 = zext i1 %945 to i8
  %947 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %946, ptr %947, align 1
  %948 = icmp slt i32 %937, 0
  %949 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %948, i32 noundef %934, i32 noundef %935, i32 noundef %937) #3
  %950 = zext i1 %949 to i8
  %951 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %950, ptr %951, align 1
  %952 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %952, align 1
  %953 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %953, align 1
  %954 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %954, ptr %953, align 1
  store ptr %936, ptr %MEMORY, align 4
  br label %955

955:                                              ; preds = %931
  %956 = load i32, ptr %NEXT_PC, align 4
  store i32 %956, ptr %PC, align 4
  %957 = add i32 %956, 2
  store i32 %957, ptr %NEXT_PC, align 4
  %958 = load i32, ptr %EDI, align 4
  %959 = load i32, ptr %EDI, align 4
  %960 = load ptr, ptr %MEMORY, align 4
  %961 = and i32 %959, %958
  %962 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %962, align 1
  %963 = trunc i32 %961 to i8
  %964 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %963)
  %965 = and i8 %964, 1
  %966 = xor i8 %965, 1
  %967 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %966, ptr %967, align 1
  %968 = icmp eq i32 %961, 0
  %969 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %968, i32 noundef %958, i32 noundef %959, i32 noundef %961) #3
  %970 = zext i1 %969 to i8
  %971 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %970, ptr %971, align 1
  %972 = icmp slt i32 %961, 0
  %973 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %972, i32 noundef %958, i32 noundef %959, i32 noundef %961) #3
  %974 = zext i1 %973 to i8
  %975 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %974, ptr %975, align 1
  %976 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %976, align 1
  %977 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %977, align 1
  %978 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %978, ptr %977, align 1
  store ptr %960, ptr %MEMORY, align 4
  br label %979

979:                                              ; preds = %955
  %980 = load i32, ptr %NEXT_PC, align 4
  store i32 %980, ptr %PC, align 4
  %981 = add i32 %980, 2
  store i32 %981, ptr %NEXT_PC, align 4
  %982 = load i32, ptr %NEXT_PC, align 4
  %983 = add i32 %982, 33
  %984 = load i32, ptr %NEXT_PC, align 4
  %985 = load ptr, ptr %MEMORY, align 4
  %986 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %987 = load i8, ptr %986, align 1
  %988 = icmp ne i8 %987, 0
  %989 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %990 = load i8, ptr %989, align 1
  %991 = icmp ne i8 %990, 0
  %992 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %993 = load i8, ptr %992, align 1
  %994 = icmp ne i8 %993, 0
  %995 = xor i1 %991, %994
  %996 = or i1 %988, %995
  %997 = call zeroext i1 @__remill_compare_sle(i1 noundef zeroext %996) #4
  %998 = zext i1 %997 to i8
  store i8 %998, ptr %BRANCH_TAKEN, align 1
  %999 = select i1 %997, i32 %983, i32 %984
  store i32 %999, ptr %NEXT_PC, align 4
  store ptr %985, ptr %MEMORY, align 4
  %1000 = load i8, ptr %BRANCH_TAKEN, align 1
  %1001 = icmp eq i8 %1000, 1
  br i1 %1001, label %351, label %1002

1002:                                             ; preds = %979
  %1003 = load i32, ptr %NEXT_PC, align 4
  store i32 %1003, ptr %PC, align 4
  %1004 = add i32 %1003, 3
  store i32 %1004, ptr %NEXT_PC, align 4
  %1005 = load i32, ptr %ESI, align 4
  %1006 = add i32 %1005, 36
  %1007 = load ptr, ptr %MEMORY, align 4
  store i32 %1006, ptr %EAX, align 4
  store ptr %1007, ptr %MEMORY, align 4
  br label %1008

1008:                                             ; preds = %1316, %1002
  %1009 = load i32, ptr %NEXT_PC, align 4
  store i32 %1009, ptr %PC, align 4
  %1010 = add i32 %1009, 4
  store i32 %1010, ptr %NEXT_PC, align 4
  %1011 = load i32, ptr %EAX, align 4
  %1012 = load i32, ptr %DSBASE, align 4
  %1013 = sub i32 %1011, 4
  %1014 = add i32 %1013, %1012
  %1015 = load ptr, ptr %MEMORY, align 4
  %1016 = call noundef i32 @__remill_read_memory_32(ptr noundef %1015, i32 noundef %1014) #3
  %1017 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1016, i32 noundef 0, i32 noundef %1016) #3
  %1018 = zext i1 %1017 to i8
  %1019 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1018, ptr %1019, align 1
  %1020 = trunc i32 %1016 to i8
  %1021 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1020)
  %1022 = and i8 %1021, 1
  %1023 = xor i8 %1022, 1
  %1024 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1023, ptr %1024, align 1
  %1025 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1025, align 1
  %1026 = icmp eq i32 %1016, 0
  %1027 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1026, i32 noundef %1016, i32 noundef 0, i32 noundef %1016) #3
  %1028 = zext i1 %1027 to i8
  %1029 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1028, ptr %1029, align 1
  %1030 = icmp slt i32 %1016, 0
  %1031 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1030, i32 noundef %1016, i32 noundef 0, i32 noundef %1016) #3
  %1032 = zext i1 %1031 to i8
  %1033 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1032, ptr %1033, align 1
  %1034 = lshr i32 %1016, 31
  %1035 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1016, i32 noundef 0, i32 noundef %1016) #3
  %1036 = zext i1 %1035 to i8
  %1037 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1036, ptr %1037, align 1
  store ptr %1015, ptr %MEMORY, align 4
  br label %1038

1038:                                             ; preds = %1008
  %1039 = load i32, ptr %NEXT_PC, align 4
  store i32 %1039, ptr %PC, align 4
  %1040 = add i32 %1039, 2
  store i32 %1040, ptr %NEXT_PC, align 4
  %1041 = load i32, ptr %NEXT_PC, align 4
  %1042 = add i32 %1041, 14
  %1043 = load i32, ptr %NEXT_PC, align 4
  %1044 = load ptr, ptr %MEMORY, align 4
  %1045 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1046 = load i8, ptr %1045, align 1
  %1047 = icmp eq i8 %1046, 0
  %1048 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1047) #4
  %1049 = zext i1 %1048 to i8
  store i8 %1049, ptr %BRANCH_TAKEN, align 1
  %1050 = select i1 %1048, i32 %1042, i32 %1043
  store i32 %1050, ptr %NEXT_PC, align 4
  store ptr %1044, ptr %MEMORY, align 4
  %1051 = load i8, ptr %BRANCH_TAKEN, align 1
  %1052 = icmp eq i8 %1051, 1
  br i1 %1052, label %1053, label %1084

1053:                                             ; preds = %1189, %1133, %1038
  %1054 = load i32, ptr %NEXT_PC, align 4
  store i32 %1054, ptr %PC, align 4
  %1055 = add i32 %1054, 1
  store i32 %1055, ptr %NEXT_PC, align 4
  %1056 = load i32, ptr %ECX, align 4
  %1057 = load ptr, ptr %MEMORY, align 4
  %1058 = add i32 %1056, 1
  store i32 %1058, ptr %ECX, align 4
  %1059 = trunc i32 %1058 to i8
  %1060 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1059)
  %1061 = and i8 %1060, 1
  %1062 = xor i8 %1061, 1
  %1063 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1062, ptr %1063, align 1
  %1064 = xor i32 %1058, %1056
  %1065 = trunc i32 %1064 to i8
  %1066 = lshr i8 %1065, 4
  %1067 = and i8 %1066, 1
  %1068 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1067, ptr %1068, align 1
  %1069 = icmp eq i32 %1058, 0
  %1070 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1069, i32 noundef %1056, i32 noundef 1, i32 noundef %1058) #3
  %1071 = zext i1 %1070 to i8
  %1072 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1071, ptr %1072, align 1
  %1073 = icmp slt i32 %1058, 0
  %1074 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1073, i32 noundef %1056, i32 noundef 1, i32 noundef %1058) #3
  %1075 = zext i1 %1074 to i8
  %1076 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1075, ptr %1076, align 1
  %1077 = lshr i32 %1064, 31
  %1078 = lshr i32 %1058, 31
  %1079 = add nuw nsw i32 %1077, %1078
  %1080 = icmp eq i32 %1079, 2
  %1081 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1080, i32 noundef %1056, i32 noundef 1, i32 noundef %1058) #3
  %1082 = zext i1 %1081 to i8
  %1083 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1082, ptr %1083, align 1
  store ptr %1057, ptr %MEMORY, align 4
  br label %1241

1084:                                             ; preds = %1038
  %1085 = load i32, ptr %NEXT_PC, align 4
  store i32 %1085, ptr %PC, align 4
  %1086 = add i32 %1085, 2
  store i32 %1086, ptr %NEXT_PC, align 4
  %1087 = load i32, ptr %EAX, align 4
  %1088 = load i32, ptr %DSBASE, align 4
  %1089 = add i32 %1087, %1088
  %1090 = load ptr, ptr %MEMORY, align 4
  %1091 = call noundef i32 @__remill_read_memory_32(ptr noundef %1090, i32 noundef %1089) #3
  store i32 %1091, ptr %EDX, align 4
  store ptr %1090, ptr %MEMORY, align 4
  br label %1092

1092:                                             ; preds = %1084
  %1093 = load i32, ptr %NEXT_PC, align 4
  store i32 %1093, ptr %PC, align 4
  %1094 = add i32 %1093, 4
  store i32 %1094, ptr %NEXT_PC, align 4
  %1095 = load i32, ptr %EDX, align 4
  %1096 = load i32, ptr %DSBASE, align 4
  %1097 = add i32 %1095, 8
  %1098 = add i32 %1097, %1096
  %1099 = load ptr, ptr %MEMORY, align 4
  %1100 = call noundef i32 @__remill_read_memory_32(ptr noundef %1099, i32 noundef %1098) #3
  %1101 = sub i32 %1100, 1
  %1102 = icmp ult i32 %1100, 1
  %1103 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1102, i32 noundef %1100, i32 noundef 1, i32 noundef %1101) #3
  %1104 = zext i1 %1103 to i8
  %1105 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1104, ptr %1105, align 1
  %1106 = trunc i32 %1101 to i8
  %1107 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1106)
  %1108 = and i8 %1107, 1
  %1109 = xor i8 %1108, 1
  %1110 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1109, ptr %1110, align 1
  %1111 = xor i32 %1101, %1100
  %1112 = xor i32 %1111, 1
  %1113 = trunc i32 %1112 to i8
  %1114 = lshr i8 %1113, 4
  %1115 = and i8 %1114, 1
  %1116 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1115, ptr %1116, align 1
  %1117 = icmp eq i32 %1100, 1
  %1118 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1117, i32 noundef %1100, i32 noundef 1, i32 noundef %1101) #3
  %1119 = zext i1 %1118 to i8
  %1120 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1119, ptr %1120, align 1
  %1121 = icmp slt i32 %1101, 0
  %1122 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1121, i32 noundef %1100, i32 noundef 1, i32 noundef %1101) #3
  %1123 = zext i1 %1122 to i8
  %1124 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1123, ptr %1124, align 1
  %1125 = xor i32 %1100, 1
  %1126 = lshr i32 %1125, 31
  %1127 = lshr i32 %1111, 31
  %1128 = add nuw nsw i32 %1127, %1126
  %1129 = icmp eq i32 %1128, 2
  %1130 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1129, i32 noundef %1100, i32 noundef 1, i32 noundef %1101) #3
  %1131 = zext i1 %1130 to i8
  %1132 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1131, ptr %1132, align 1
  store ptr %1099, ptr %MEMORY, align 4
  br label %1133

1133:                                             ; preds = %1092
  %1134 = load i32, ptr %NEXT_PC, align 4
  store i32 %1134, ptr %PC, align 4
  %1135 = add i32 %1134, 2
  store i32 %1135, ptr %NEXT_PC, align 4
  %1136 = load i32, ptr %NEXT_PC, align 4
  %1137 = add i32 %1136, 6
  %1138 = load i32, ptr %NEXT_PC, align 4
  %1139 = load ptr, ptr %MEMORY, align 4
  %1140 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1141 = load i8, ptr %1140, align 1
  %1142 = icmp eq i8 %1141, 0
  %1143 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1142) #4
  %1144 = zext i1 %1143 to i8
  store i8 %1144, ptr %BRANCH_TAKEN, align 1
  %1145 = select i1 %1143, i32 %1137, i32 %1138
  store i32 %1145, ptr %NEXT_PC, align 4
  store ptr %1139, ptr %MEMORY, align 4
  %1146 = load i8, ptr %BRANCH_TAKEN, align 1
  %1147 = icmp eq i8 %1146, 1
  br i1 %1147, label %1053, label %1148

1148:                                             ; preds = %1133
  %1149 = load i32, ptr %NEXT_PC, align 4
  store i32 %1149, ptr %PC, align 4
  %1150 = add i32 %1149, 4
  store i32 %1150, ptr %NEXT_PC, align 4
  %1151 = load i32, ptr %EDX, align 4
  %1152 = load i32, ptr %DSBASE, align 4
  %1153 = add i32 %1151, 16
  %1154 = add i32 %1153, %1152
  %1155 = load ptr, ptr %MEMORY, align 4
  %1156 = call noundef i32 @__remill_read_memory_32(ptr noundef %1155, i32 noundef %1154) #3
  %1157 = sub i32 %1156, 10
  %1158 = icmp ult i32 %1156, 10
  %1159 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1158, i32 noundef %1156, i32 noundef 10, i32 noundef %1157) #3
  %1160 = zext i1 %1159 to i8
  %1161 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1160, ptr %1161, align 1
  %1162 = trunc i32 %1157 to i8
  %1163 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1162)
  %1164 = and i8 %1163, 1
  %1165 = xor i8 %1164, 1
  %1166 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1165, ptr %1166, align 1
  %1167 = xor i32 %1157, %1156
  %1168 = xor i32 %1167, 10
  %1169 = trunc i32 %1168 to i8
  %1170 = lshr i8 %1169, 4
  %1171 = and i8 %1170, 1
  %1172 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1171, ptr %1172, align 1
  %1173 = icmp eq i32 %1156, 10
  %1174 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1173, i32 noundef %1156, i32 noundef 10, i32 noundef %1157) #3
  %1175 = zext i1 %1174 to i8
  %1176 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1175, ptr %1176, align 1
  %1177 = icmp slt i32 %1157, 0
  %1178 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1177, i32 noundef %1156, i32 noundef 10, i32 noundef %1157) #3
  %1179 = zext i1 %1178 to i8
  %1180 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1179, ptr %1180, align 1
  %1181 = xor i32 %1156, 10
  %1182 = lshr i32 %1181, 31
  %1183 = lshr i32 %1167, 31
  %1184 = add nuw nsw i32 %1183, %1182
  %1185 = icmp eq i32 %1184, 2
  %1186 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1185, i32 noundef %1156, i32 noundef 10, i32 noundef %1157) #3
  %1187 = zext i1 %1186 to i8
  %1188 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1187, ptr %1188, align 1
  store ptr %1155, ptr %MEMORY, align 4
  br label %1189

1189:                                             ; preds = %1148
  %1190 = load i32, ptr %NEXT_PC, align 4
  store i32 %1190, ptr %PC, align 4
  %1191 = add i32 %1190, 2
  store i32 %1191, ptr %NEXT_PC, align 4
  %1192 = load i32, ptr %NEXT_PC, align 4
  %1193 = add i32 %1192, 34
  %1194 = load i32, ptr %NEXT_PC, align 4
  %1195 = load ptr, ptr %MEMORY, align 4
  %1196 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1197 = load i8, ptr %1196, align 1
  %1198 = icmp ne i8 %1197, 0
  %1199 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1198) #4
  %1200 = zext i1 %1199 to i8
  store i8 %1200, ptr %BRANCH_TAKEN, align 1
  %1201 = select i1 %1199, i32 %1193, i32 %1194
  store i32 %1201, ptr %NEXT_PC, align 4
  store ptr %1195, ptr %MEMORY, align 4
  %1202 = load i8, ptr %BRANCH_TAKEN, align 1
  %1203 = icmp eq i8 %1202, 1
  br i1 %1203, label %1204, label %1053

1204:                                             ; preds = %1189
  %1205 = load i32, ptr %NEXT_PC, align 4
  store i32 %1205, ptr %PC, align 4
  %1206 = add i32 %1205, 3
  store i32 %1206, ptr %NEXT_PC, align 4
  %1207 = load i32, ptr %EAX, align 4
  %1208 = load ptr, ptr %MEMORY, align 4
  %1209 = add i32 -16, %1207
  store i32 %1209, ptr %EAX, align 4
  %1210 = icmp ult i32 %1209, %1207
  %1211 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1210, i32 noundef %1207, i32 noundef -16, i32 noundef %1209) #3
  %1212 = zext i1 %1211 to i8
  %1213 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1212, ptr %1213, align 1
  %1214 = trunc i32 %1209 to i8
  %1215 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1214)
  %1216 = and i8 %1215, 1
  %1217 = xor i8 %1216, 1
  %1218 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1217, ptr %1218, align 1
  %1219 = xor i32 %1209, %1207
  %1220 = xor i32 %1219, -16
  %1221 = trunc i32 %1220 to i8
  %1222 = lshr i8 %1221, 4
  %1223 = and i8 %1222, 1
  %1224 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1223, ptr %1224, align 1
  %1225 = icmp eq i32 %1209, 0
  %1226 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1225, i32 noundef %1207, i32 noundef -16, i32 noundef %1209) #3
  %1227 = zext i1 %1226 to i8
  %1228 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1227, ptr %1228, align 1
  %1229 = icmp slt i32 %1209, 0
  %1230 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1229, i32 noundef %1207, i32 noundef -16, i32 noundef %1209) #3
  %1231 = zext i1 %1230 to i8
  %1232 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1231, ptr %1232, align 1
  %1233 = lshr i32 %1219, 31
  %1234 = xor i32 %1209, -16
  %1235 = lshr i32 %1234, 31
  %1236 = add nuw nsw i32 %1233, %1235
  %1237 = icmp eq i32 %1236, 2
  %1238 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1237, i32 noundef %1207, i32 noundef -16, i32 noundef %1209) #3
  %1239 = zext i1 %1238 to i8
  %1240 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1239, ptr %1240, align 1
  store ptr %1208, ptr %MEMORY, align 4
  br label %1418

1241:                                             ; preds = %1053
  %1242 = load i32, ptr %NEXT_PC, align 4
  store i32 %1242, ptr %PC, align 4
  %1243 = add i32 %1242, 5
  store i32 %1243, ptr %NEXT_PC, align 4
  %1244 = load i32, ptr %EAX, align 4
  %1245 = load ptr, ptr %MEMORY, align 4
  %1246 = add i32 184, %1244
  store i32 %1246, ptr %EAX, align 4
  %1247 = icmp ult i32 %1246, %1244
  %1248 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1247, i32 noundef %1244, i32 noundef 184, i32 noundef %1246) #3
  %1249 = zext i1 %1248 to i8
  %1250 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1249, ptr %1250, align 1
  %1251 = trunc i32 %1246 to i8
  %1252 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1251)
  %1253 = and i8 %1252, 1
  %1254 = xor i8 %1253, 1
  %1255 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1254, ptr %1255, align 1
  %1256 = xor i32 %1246, %1244
  %1257 = xor i32 %1256, 184
  %1258 = trunc i32 %1257 to i8
  %1259 = lshr i8 %1258, 4
  %1260 = and i8 %1259, 1
  %1261 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1260, ptr %1261, align 1
  %1262 = icmp eq i32 %1246, 0
  %1263 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1262, i32 noundef %1244, i32 noundef 184, i32 noundef %1246) #3
  %1264 = zext i1 %1263 to i8
  %1265 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1264, ptr %1265, align 1
  %1266 = icmp slt i32 %1246, 0
  %1267 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1266, i32 noundef %1244, i32 noundef 184, i32 noundef %1246) #3
  %1268 = zext i1 %1267 to i8
  %1269 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1268, ptr %1269, align 1
  %1270 = lshr i32 %1256, 31
  %1271 = xor i32 %1246, 184
  %1272 = lshr i32 %1271, 31
  %1273 = add nuw nsw i32 %1270, %1272
  %1274 = icmp eq i32 %1273, 2
  %1275 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1274, i32 noundef %1244, i32 noundef 184, i32 noundef %1246) #3
  %1276 = zext i1 %1275 to i8
  %1277 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1276, ptr %1277, align 1
  store ptr %1245, ptr %MEMORY, align 4
  br label %1278

1278:                                             ; preds = %1241
  %1279 = load i32, ptr %NEXT_PC, align 4
  store i32 %1279, ptr %PC, align 4
  %1280 = add i32 %1279, 2
  store i32 %1280, ptr %NEXT_PC, align 4
  %1281 = load i32, ptr %ECX, align 4
  %1282 = load i32, ptr %EDI, align 4
  %1283 = load ptr, ptr %MEMORY, align 4
  %1284 = sub i32 %1281, %1282
  %1285 = icmp ult i32 %1281, %1282
  %1286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1285, i32 noundef %1281, i32 noundef %1282, i32 noundef %1284) #3
  %1287 = zext i1 %1286 to i8
  %1288 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1287, ptr %1288, align 1
  %1289 = trunc i32 %1284 to i8
  %1290 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1289)
  %1291 = and i8 %1290, 1
  %1292 = xor i8 %1291, 1
  %1293 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1292, ptr %1293, align 1
  %1294 = xor i32 %1284, %1281
  %1295 = xor i32 %1294, %1282
  %1296 = trunc i32 %1295 to i8
  %1297 = lshr i8 %1296, 4
  %1298 = and i8 %1297, 1
  %1299 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1298, ptr %1299, align 1
  %1300 = icmp eq i32 %1281, %1282
  %1301 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1300, i32 noundef %1281, i32 noundef %1282, i32 noundef %1284) #3
  %1302 = zext i1 %1301 to i8
  %1303 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1302, ptr %1303, align 1
  %1304 = icmp slt i32 %1284, 0
  %1305 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1304, i32 noundef %1281, i32 noundef %1282, i32 noundef %1284) #3
  %1306 = zext i1 %1305 to i8
  %1307 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1306, ptr %1307, align 1
  %1308 = xor i32 %1282, %1281
  %1309 = lshr i32 %1308, 31
  %1310 = lshr i32 %1294, 31
  %1311 = add nuw nsw i32 %1310, %1309
  %1312 = icmp eq i32 %1311, 2
  %1313 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1312, i32 noundef %1281, i32 noundef %1282, i32 noundef %1284) #3
  %1314 = zext i1 %1313 to i8
  %1315 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1314, ptr %1315, align 1
  store ptr %1283, ptr %MEMORY, align 4
  br label %1316

1316:                                             ; preds = %1278
  %1317 = load i32, ptr %NEXT_PC, align 4
  store i32 %1317, ptr %PC, align 4
  %1318 = add i32 %1317, 2
  store i32 %1318, ptr %NEXT_PC, align 4
  %1319 = load i32, ptr %NEXT_PC, align 4
  %1320 = sub i32 %1319, 30
  %1321 = load i32, ptr %NEXT_PC, align 4
  %1322 = load ptr, ptr %MEMORY, align 4
  %1323 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1324 = load i8, ptr %1323, align 1
  %1325 = icmp ne i8 %1324, 0
  %1326 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %1327 = load i8, ptr %1326, align 1
  %1328 = icmp ne i8 %1327, 0
  %1329 = xor i1 %1325, %1328
  %1330 = call zeroext i1 @__remill_compare_slt(i1 noundef zeroext %1329) #4
  %1331 = zext i1 %1330 to i8
  store i8 %1331, ptr %BRANCH_TAKEN, align 1
  %1332 = select i1 %1330, i32 %1320, i32 %1321
  store i32 %1332, ptr %NEXT_PC, align 4
  store ptr %1322, ptr %MEMORY, align 4
  %1333 = load i8, ptr %BRANCH_TAKEN, align 1
  %1334 = icmp eq i8 %1333, 1
  br i1 %1334, label %1008, label %351

1335:                                             ; preds = %351
  %1336 = load i32, ptr %NEXT_PC, align 4
  store i32 %1336, ptr %PC, align 4
  %1337 = add i32 %1336, 3
  store i32 %1337, ptr %NEXT_PC, align 4
  %1338 = load i32, ptr %EBP, align 4
  %1339 = load i32, ptr %SSBASE, align 4
  %1340 = sub i32 %1338, 12
  %1341 = add i32 %1340, %1339
  %1342 = load ptr, ptr %MEMORY, align 4
  %1343 = call noundef i32 @__remill_read_memory_32(ptr noundef %1342, i32 noundef %1341) #3
  store i32 %1343, ptr %ECX, align 4
  store ptr %1342, ptr %MEMORY, align 4
  br label %1344

1344:                                             ; preds = %1335
  %1345 = load i32, ptr %NEXT_PC, align 4
  store i32 %1345, ptr %PC, align 4
  %1346 = add i32 %1345, 7
  store i32 %1346, ptr %NEXT_PC, align 4
  %1347 = load i32, ptr %FSBASE, align 4
  %1348 = add i32 0, %1347
  %1349 = load i32, ptr %ECX, align 4
  %1350 = load ptr, ptr %MEMORY, align 4
  %1351 = call noundef ptr @__remill_write_memory_32(ptr noundef %1350, i32 noundef %1348, i32 noundef %1349) #3
  store ptr %1351, ptr %MEMORY, align 4
  br label %1352

1352:                                             ; preds = %1344
  %1353 = load i32, ptr %NEXT_PC, align 4
  store i32 %1353, ptr %PC, align 4
  %1354 = add i32 %1353, 1
  store i32 %1354, ptr %NEXT_PC, align 4
  %1355 = load ptr, ptr %MEMORY, align 4
  %1356 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1357 = load i32, ptr %1356, align 8
  %1358 = add i32 %1357, 4
  store i32 %1358, ptr %1356, align 8
  %1359 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1360 = load i32, ptr %1359, align 8
  %1361 = add i32 %1360, %1357
  %1362 = call noundef i32 @__remill_read_memory_32(ptr noundef %1355, i32 noundef %1361) #3
  store i32 %1362, ptr %ECX, align 4
  store ptr %1355, ptr %MEMORY, align 4
  br label %1363

1363:                                             ; preds = %1352
  %1364 = load i32, ptr %NEXT_PC, align 4
  store i32 %1364, ptr %PC, align 4
  %1365 = add i32 %1364, 1
  store i32 %1365, ptr %NEXT_PC, align 4
  %1366 = load ptr, ptr %MEMORY, align 4
  %1367 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1368 = load i32, ptr %1367, align 8
  %1369 = add i32 %1368, 4
  store i32 %1369, ptr %1367, align 8
  %1370 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1371 = load i32, ptr %1370, align 8
  %1372 = add i32 %1371, %1368
  %1373 = call noundef i32 @__remill_read_memory_32(ptr noundef %1366, i32 noundef %1372) #3
  store i32 %1373, ptr %EDI, align 4
  store ptr %1366, ptr %MEMORY, align 4
  br label %1374

1374:                                             ; preds = %1363
  %1375 = load i32, ptr %NEXT_PC, align 4
  store i32 %1375, ptr %PC, align 4
  %1376 = add i32 %1375, 1
  store i32 %1376, ptr %NEXT_PC, align 4
  %1377 = load ptr, ptr %MEMORY, align 4
  %1378 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1379 = load i32, ptr %1378, align 8
  %1380 = add i32 %1379, 4
  store i32 %1380, ptr %1378, align 8
  %1381 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1382 = load i32, ptr %1381, align 8
  %1383 = add i32 %1382, %1379
  %1384 = call noundef i32 @__remill_read_memory_32(ptr noundef %1377, i32 noundef %1383) #3
  store i32 %1384, ptr %ESI, align 4
  store ptr %1377, ptr %MEMORY, align 4
  br label %1385

1385:                                             ; preds = %1374
  %1386 = load i32, ptr %NEXT_PC, align 4
  store i32 %1386, ptr %PC, align 4
  %1387 = add i32 %1386, 2
  store i32 %1387, ptr %NEXT_PC, align 4
  %1388 = load i32, ptr %EBP, align 4
  %1389 = load ptr, ptr %MEMORY, align 4
  store i32 %1388, ptr %ESP, align 4
  store ptr %1389, ptr %MEMORY, align 4
  br label %1390

1390:                                             ; preds = %1385
  %1391 = load i32, ptr %NEXT_PC, align 4
  store i32 %1391, ptr %PC, align 4
  %1392 = add i32 %1391, 1
  store i32 %1392, ptr %NEXT_PC, align 4
  %1393 = load ptr, ptr %MEMORY, align 4
  %1394 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1395 = load i32, ptr %1394, align 8
  %1396 = add i32 %1395, 4
  store i32 %1396, ptr %1394, align 8
  %1397 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1398 = load i32, ptr %1397, align 8
  %1399 = add i32 %1398, %1395
  %1400 = call noundef i32 @__remill_read_memory_32(ptr noundef %1393, i32 noundef %1399) #3
  store i32 %1400, ptr %EBP, align 4
  store ptr %1393, ptr %MEMORY, align 4
  br label %1401

1401:                                             ; preds = %1390
  %1402 = load i32, ptr %NEXT_PC, align 4
  store i32 %1402, ptr %PC, align 4
  %1403 = add i32 %1402, 3
  store i32 %1403, ptr %NEXT_PC, align 4
  %1404 = load ptr, ptr %MEMORY, align 4
  %1405 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1406 = load i32, ptr %1405, align 8
  %1407 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1408 = load i32, ptr %1407, align 8
  %1409 = add i32 %1408, %1406
  %1410 = call noundef i32 @__remill_read_memory_32(ptr noundef %1404, i32 noundef %1409) #3
  %1411 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1410, ptr %1411, align 8
  store i32 %1410, ptr %NEXT_PC, align 4
  %1412 = load i32, ptr %1405, align 8
  %1413 = add i32 12, %1412
  store i32 %1413, ptr %1405, align 8
  store ptr %1404, ptr %MEMORY, align 4
  %1414 = load i32, ptr %NEXT_PC, align 4
  store i32 %1414, ptr %PC, align 4
  %1415 = load ptr, ptr %MEMORY, align 4
  %1416 = load i32, ptr %PC, align 4
  %1417 = tail call ptr @__remill_function_return(ptr %state, i32 %1416, ptr %1415)
  ret ptr %1417

1418:                                             ; preds = %1204
  %1419 = load i32, ptr %NEXT_PC, align 4
  store i32 %1419, ptr %PC, align 4
  %1420 = add i32 %1419, 3
  store i32 %1420, ptr %NEXT_PC, align 4
  %1421 = load i32, ptr %EBP, align 4
  %1422 = load i32, ptr %SSBASE, align 4
  %1423 = sub i32 %1421, 12
  %1424 = add i32 %1423, %1422
  %1425 = load ptr, ptr %MEMORY, align 4
  %1426 = call noundef i32 @__remill_read_memory_32(ptr noundef %1425, i32 noundef %1424) #3
  store i32 %1426, ptr %ECX, align 4
  store ptr %1425, ptr %MEMORY, align 4
  br label %1427

1427:                                             ; preds = %1418
  %1428 = load i32, ptr %NEXT_PC, align 4
  store i32 %1428, ptr %PC, align 4
  %1429 = add i32 %1428, 7
  store i32 %1429, ptr %NEXT_PC, align 4
  %1430 = load i32, ptr %FSBASE, align 4
  %1431 = add i32 0, %1430
  %1432 = load i32, ptr %ECX, align 4
  %1433 = load ptr, ptr %MEMORY, align 4
  %1434 = call noundef ptr @__remill_write_memory_32(ptr noundef %1433, i32 noundef %1431, i32 noundef %1432) #3
  store ptr %1434, ptr %MEMORY, align 4
  br label %1435

1435:                                             ; preds = %1427
  %1436 = load i32, ptr %NEXT_PC, align 4
  store i32 %1436, ptr %PC, align 4
  %1437 = add i32 %1436, 1
  store i32 %1437, ptr %NEXT_PC, align 4
  %1438 = load ptr, ptr %MEMORY, align 4
  %1439 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1440 = load i32, ptr %1439, align 8
  %1441 = add i32 %1440, 4
  store i32 %1441, ptr %1439, align 8
  %1442 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1443 = load i32, ptr %1442, align 8
  %1444 = add i32 %1443, %1440
  %1445 = call noundef i32 @__remill_read_memory_32(ptr noundef %1438, i32 noundef %1444) #3
  store i32 %1445, ptr %ECX, align 4
  store ptr %1438, ptr %MEMORY, align 4
  br label %1446

1446:                                             ; preds = %1435
  %1447 = load i32, ptr %NEXT_PC, align 4
  store i32 %1447, ptr %PC, align 4
  %1448 = add i32 %1447, 1
  store i32 %1448, ptr %NEXT_PC, align 4
  %1449 = load ptr, ptr %MEMORY, align 4
  %1450 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1451 = load i32, ptr %1450, align 8
  %1452 = add i32 %1451, 4
  store i32 %1452, ptr %1450, align 8
  %1453 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1454 = load i32, ptr %1453, align 8
  %1455 = add i32 %1454, %1451
  %1456 = call noundef i32 @__remill_read_memory_32(ptr noundef %1449, i32 noundef %1455) #3
  store i32 %1456, ptr %EDI, align 4
  store ptr %1449, ptr %MEMORY, align 4
  br label %1457

1457:                                             ; preds = %1446
  %1458 = load i32, ptr %NEXT_PC, align 4
  store i32 %1458, ptr %PC, align 4
  %1459 = add i32 %1458, 1
  store i32 %1459, ptr %NEXT_PC, align 4
  %1460 = load ptr, ptr %MEMORY, align 4
  %1461 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1462 = load i32, ptr %1461, align 8
  %1463 = add i32 %1462, 4
  store i32 %1463, ptr %1461, align 8
  %1464 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1465 = load i32, ptr %1464, align 8
  %1466 = add i32 %1465, %1462
  %1467 = call noundef i32 @__remill_read_memory_32(ptr noundef %1460, i32 noundef %1466) #3
  store i32 %1467, ptr %ESI, align 4
  store ptr %1460, ptr %MEMORY, align 4
  br label %1468

1468:                                             ; preds = %1457
  %1469 = load i32, ptr %NEXT_PC, align 4
  store i32 %1469, ptr %PC, align 4
  %1470 = add i32 %1469, 2
  store i32 %1470, ptr %NEXT_PC, align 4
  %1471 = load i32, ptr %EBP, align 4
  %1472 = load ptr, ptr %MEMORY, align 4
  store i32 %1471, ptr %ESP, align 4
  store ptr %1472, ptr %MEMORY, align 4
  br label %1473

1473:                                             ; preds = %1468
  %1474 = load i32, ptr %NEXT_PC, align 4
  store i32 %1474, ptr %PC, align 4
  %1475 = add i32 %1474, 1
  store i32 %1475, ptr %NEXT_PC, align 4
  %1476 = load ptr, ptr %MEMORY, align 4
  %1477 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1478 = load i32, ptr %1477, align 8
  %1479 = add i32 %1478, 4
  store i32 %1479, ptr %1477, align 8
  %1480 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1481 = load i32, ptr %1480, align 8
  %1482 = add i32 %1481, %1478
  %1483 = call noundef i32 @__remill_read_memory_32(ptr noundef %1476, i32 noundef %1482) #3
  store i32 %1483, ptr %EBP, align 4
  store ptr %1476, ptr %MEMORY, align 4
  br label %1484

1484:                                             ; preds = %1473
  %1485 = load i32, ptr %NEXT_PC, align 4
  store i32 %1485, ptr %PC, align 4
  %1486 = add i32 %1485, 3
  store i32 %1486, ptr %NEXT_PC, align 4
  %1487 = load ptr, ptr %MEMORY, align 4
  %1488 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1489 = load i32, ptr %1488, align 8
  %1490 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1491 = load i32, ptr %1490, align 8
  %1492 = add i32 %1491, %1489
  %1493 = call noundef i32 @__remill_read_memory_32(ptr noundef %1487, i32 noundef %1492) #3
  %1494 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1493, ptr %1494, align 8
  store i32 %1493, ptr %NEXT_PC, align 4
  %1495 = load i32, ptr %1488, align 8
  %1496 = add i32 12, %1495
  store i32 %1496, ptr %1488, align 8
  store ptr %1487, ptr %MEMORY, align 4
  %1497 = load i32, ptr %NEXT_PC, align 4
  store i32 %1497, ptr %PC, align 4
  %1498 = load ptr, ptr %MEMORY, align 4
  %1499 = load i32, ptr %PC, align 4
  %1500 = tail call ptr @__remill_function_return(ptr %state, i32 %1499, ptr %1498)
  ret ptr %1500

1501:                                             ; preds = %699
  %1502 = load i32, ptr %NEXT_PC, align 4
  store i32 %1502, ptr %PC, align 4
  %1503 = add i32 %1502, 5
  store i32 %1503, ptr %NEXT_PC, align 4
  %1504 = load i32, ptr %EAX, align 4
  %1505 = load ptr, ptr %MEMORY, align 4
  %1506 = sub i32 %1504, 188
  %1507 = icmp ult i32 %1504, 188
  %1508 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1507, i32 noundef %1504, i32 noundef 188, i32 noundef %1506) #3
  %1509 = zext i1 %1508 to i8
  %1510 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1509, ptr %1510, align 1
  %1511 = trunc i32 %1506 to i8
  %1512 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1511)
  %1513 = and i8 %1512, 1
  %1514 = xor i8 %1513, 1
  %1515 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1514, ptr %1515, align 1
  %1516 = xor i32 %1506, %1504
  %1517 = xor i32 %1516, 188
  %1518 = trunc i32 %1517 to i8
  %1519 = lshr i8 %1518, 4
  %1520 = and i8 %1519, 1
  %1521 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1520, ptr %1521, align 1
  %1522 = icmp eq i32 %1504, 188
  %1523 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1522, i32 noundef %1504, i32 noundef 188, i32 noundef %1506) #3
  %1524 = zext i1 %1523 to i8
  %1525 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1524, ptr %1525, align 1
  %1526 = icmp slt i32 %1506, 0
  %1527 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1526, i32 noundef %1504, i32 noundef 188, i32 noundef %1506) #3
  %1528 = zext i1 %1527 to i8
  %1529 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1528, ptr %1529, align 1
  %1530 = xor i32 188, %1504
  %1531 = lshr i32 %1530, 31
  %1532 = lshr i32 %1516, 31
  %1533 = add nuw nsw i32 %1532, %1531
  %1534 = icmp eq i32 %1533, 2
  %1535 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1534, i32 noundef %1504, i32 noundef 188, i32 noundef %1506) #3
  %1536 = zext i1 %1535 to i8
  %1537 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1536, ptr %1537, align 1
  store ptr %1505, ptr %MEMORY, align 4
  br label %1538

1538:                                             ; preds = %1501
  %1539 = load i32, ptr %NEXT_PC, align 4
  store i32 %1539, ptr %PC, align 4
  %1540 = add i32 %1539, 2
  store i32 %1540, ptr %NEXT_PC, align 4
  %1541 = load i32, ptr %NEXT_PC, align 4
  %1542 = sub i32 %1541, 56
  %1543 = load i32, ptr %NEXT_PC, align 4
  %1544 = load ptr, ptr %MEMORY, align 4
  %1545 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1546 = load i8, ptr %1545, align 1
  %1547 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1548 = load i8, ptr %1547, align 1
  %1549 = or i8 %1548, %1546
  %1550 = icmp eq i8 %1549, 0
  %1551 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %1550) #4
  %1552 = zext i1 %1551 to i8
  store i8 %1552, ptr %BRANCH_TAKEN, align 1
  %1553 = select i1 %1551, i32 %1542, i32 %1543
  store i32 %1553, ptr %NEXT_PC, align 4
  store ptr %1544, ptr %MEMORY, align 4
  %1554 = load i8, ptr %BRANCH_TAKEN, align 1
  %1555 = icmp eq i8 %1554, 1
  br i1 %1555, label %351, label %1556

1556:                                             ; preds = %1538
  %1557 = load i32, ptr %NEXT_PC, align 4
  store i32 %1557, ptr %PC, align 4
  %1558 = add i32 %1557, 2
  store i32 %1558, ptr %NEXT_PC, align 4
  %1559 = load i32, ptr %EDX, align 4
  %1560 = load i32, ptr %EDX, align 4
  %1561 = load ptr, ptr %MEMORY, align 4
  %1562 = and i32 %1560, %1559
  %1563 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1563, align 1
  %1564 = trunc i32 %1562 to i8
  %1565 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1564)
  %1566 = and i8 %1565, 1
  %1567 = xor i8 %1566, 1
  %1568 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1567, ptr %1568, align 1
  %1569 = icmp eq i32 %1562, 0
  %1570 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1569, i32 noundef %1559, i32 noundef %1560, i32 noundef %1562) #3
  %1571 = zext i1 %1570 to i8
  %1572 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1571, ptr %1572, align 1
  %1573 = icmp slt i32 %1562, 0
  %1574 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1573, i32 noundef %1559, i32 noundef %1560, i32 noundef %1562) #3
  %1575 = zext i1 %1574 to i8
  %1576 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1575, ptr %1576, align 1
  %1577 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1577, align 1
  %1578 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1578, align 1
  %1579 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1579, ptr %1578, align 1
  store ptr %1561, ptr %MEMORY, align 4
  br label %1580

1580:                                             ; preds = %1556
  %1581 = load i32, ptr %NEXT_PC, align 4
  store i32 %1581, ptr %PC, align 4
  %1582 = add i32 %1581, 2
  store i32 %1582, ptr %NEXT_PC, align 4
  %1583 = load i32, ptr %NEXT_PC, align 4
  %1584 = add i32 %1583, 33
  %1585 = load i32, ptr %NEXT_PC, align 4
  %1586 = load ptr, ptr %MEMORY, align 4
  %1587 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1588 = load i8, ptr %1587, align 1
  %1589 = icmp eq i8 %1588, 0
  %1590 = zext i1 %1589 to i8
  store i8 %1590, ptr %BRANCH_TAKEN, align 1
  %1591 = select i1 %1589, i32 %1584, i32 %1585
  store i32 %1591, ptr %NEXT_PC, align 4
  store ptr %1586, ptr %MEMORY, align 4
  %1592 = load i8, ptr %BRANCH_TAKEN, align 1
  %1593 = icmp eq i8 %1592, 1
  br i1 %1593, label %1594, label %1616

1594:                                             ; preds = %1580
  %1595 = load i32, ptr %NEXT_PC, align 4
  store i32 %1595, ptr %PC, align 4
  %1596 = add i32 %1595, 6
  store i32 %1596, ptr %NEXT_PC, align 4
  %1597 = load i32, ptr %ECX, align 4
  %1598 = load ptr, ptr %MEMORY, align 4
  %1599 = sext i32 %1597 to i64
  %1600 = mul nsw i64 169, %1599
  %1601 = trunc i64 %1600 to i32
  store i32 %1601, ptr %EAX, align 4
  %1602 = add nsw i64 %1600, -2147483648
  %1603 = icmp ult i64 %1602, -4294967296
  %1604 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1603, i32 noundef %1597, i32 noundef 169, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %1600) #3
  %1605 = zext i1 %1604 to i8
  %1606 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1605, ptr %1606, align 1
  %1607 = call zeroext i8 @__remill_undefined_8() #3
  %1608 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1607, ptr %1608, align 1
  %1609 = call zeroext i8 @__remill_undefined_8() #3
  %1610 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1609, ptr %1610, align 1
  %1611 = call zeroext i8 @__remill_undefined_8() #3
  %1612 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1611, ptr %1612, align 1
  %1613 = call zeroext i8 @__remill_undefined_8() #3
  %1614 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1613, ptr %1614, align 1
  %1615 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1605, ptr %1615, align 1
  store ptr %1598, ptr %MEMORY, align 4
  br label %1765

1616:                                             ; preds = %1580
  %1617 = load i32, ptr %NEXT_PC, align 4
  store i32 %1617, ptr %PC, align 4
  %1618 = add i32 %1617, 6
  store i32 %1618, ptr %NEXT_PC, align 4
  %1619 = load i32, ptr %EDX, align 4
  %1620 = load ptr, ptr %MEMORY, align 4
  %1621 = sext i32 %1619 to i64
  %1622 = mul nsw i64 184, %1621
  %1623 = trunc i64 %1622 to i32
  store i32 %1623, ptr %EAX, align 4
  %1624 = add nsw i64 %1622, -2147483648
  %1625 = icmp ult i64 %1624, -4294967296
  %1626 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1625, i32 noundef %1619, i32 noundef 184, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %1622) #3
  %1627 = zext i1 %1626 to i8
  %1628 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1627, ptr %1628, align 1
  %1629 = call zeroext i8 @__remill_undefined_8() #3
  %1630 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1629, ptr %1630, align 1
  %1631 = call zeroext i8 @__remill_undefined_8() #3
  %1632 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1631, ptr %1632, align 1
  %1633 = call zeroext i8 @__remill_undefined_8() #3
  %1634 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1633, ptr %1634, align 1
  %1635 = call zeroext i8 @__remill_undefined_8() #3
  %1636 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1635, ptr %1636, align 1
  %1637 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1627, ptr %1637, align 1
  store ptr %1620, ptr %MEMORY, align 4
  br label %1638

1638:                                             ; preds = %1616
  %1639 = load i32, ptr %NEXT_PC, align 4
  store i32 %1639, ptr %PC, align 4
  %1640 = add i32 %1639, 2
  store i32 %1640, ptr %NEXT_PC, align 4
  %1641 = load i32, ptr %ESI, align 4
  %1642 = load i32, ptr %EAX, align 4
  %1643 = load ptr, ptr %MEMORY, align 4
  %1644 = sub i32 %1641, %1642
  store i32 %1644, ptr %ESI, align 4
  %1645 = icmp ult i32 %1641, %1642
  %1646 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1645, i32 noundef %1641, i32 noundef %1642, i32 noundef %1644) #3
  %1647 = zext i1 %1646 to i8
  %1648 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1647, ptr %1648, align 1
  %1649 = trunc i32 %1644 to i8
  %1650 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1649)
  %1651 = and i8 %1650, 1
  %1652 = xor i8 %1651, 1
  %1653 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1652, ptr %1653, align 1
  %1654 = xor i32 %1644, %1641
  %1655 = xor i32 %1654, %1642
  %1656 = trunc i32 %1655 to i8
  %1657 = lshr i8 %1656, 4
  %1658 = and i8 %1657, 1
  %1659 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1658, ptr %1659, align 1
  %1660 = icmp eq i32 %1641, %1642
  %1661 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1660, i32 noundef %1641, i32 noundef %1642, i32 noundef %1644) #3
  %1662 = zext i1 %1661 to i8
  %1663 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1662, ptr %1663, align 1
  %1664 = icmp slt i32 %1644, 0
  %1665 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1664, i32 noundef %1641, i32 noundef %1642, i32 noundef %1644) #3
  %1666 = zext i1 %1665 to i8
  %1667 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1666, ptr %1667, align 1
  %1668 = xor i32 %1642, %1641
  %1669 = lshr i32 %1668, 31
  %1670 = lshr i32 %1654, 31
  %1671 = add nuw nsw i32 %1670, %1669
  %1672 = icmp eq i32 %1671, 2
  %1673 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1672, i32 noundef %1641, i32 noundef %1642, i32 noundef %1644) #3
  %1674 = zext i1 %1673 to i8
  %1675 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1674, ptr %1675, align 1
  store ptr %1643, ptr %MEMORY, align 4
  br label %1676

1676:                                             ; preds = %1638
  %1677 = load i32, ptr %NEXT_PC, align 4
  store i32 %1677, ptr %PC, align 4
  %1678 = add i32 %1677, 6
  store i32 %1678, ptr %NEXT_PC, align 4
  %1679 = load i32, ptr %ESI, align 4
  %1680 = add i32 %1679, 93124
  %1681 = load ptr, ptr %MEMORY, align 4
  store i32 %1680, ptr %EAX, align 4
  store ptr %1681, ptr %MEMORY, align 4
  br label %1682

1682:                                             ; preds = %1676
  %1683 = load i32, ptr %NEXT_PC, align 4
  store i32 %1683, ptr %PC, align 4
  %1684 = add i32 %1683, 3
  store i32 %1684, ptr %NEXT_PC, align 4
  %1685 = load i32, ptr %EBP, align 4
  %1686 = load i32, ptr %SSBASE, align 4
  %1687 = sub i32 %1685, 12
  %1688 = add i32 %1687, %1686
  %1689 = load ptr, ptr %MEMORY, align 4
  %1690 = call noundef i32 @__remill_read_memory_32(ptr noundef %1689, i32 noundef %1688) #3
  store i32 %1690, ptr %ECX, align 4
  store ptr %1689, ptr %MEMORY, align 4
  br label %1691

1691:                                             ; preds = %1682
  %1692 = load i32, ptr %NEXT_PC, align 4
  store i32 %1692, ptr %PC, align 4
  %1693 = add i32 %1692, 7
  store i32 %1693, ptr %NEXT_PC, align 4
  %1694 = load i32, ptr %FSBASE, align 4
  %1695 = add i32 0, %1694
  %1696 = load i32, ptr %ECX, align 4
  %1697 = load ptr, ptr %MEMORY, align 4
  %1698 = call noundef ptr @__remill_write_memory_32(ptr noundef %1697, i32 noundef %1695, i32 noundef %1696) #3
  store ptr %1698, ptr %MEMORY, align 4
  br label %1699

1699:                                             ; preds = %1691
  %1700 = load i32, ptr %NEXT_PC, align 4
  store i32 %1700, ptr %PC, align 4
  %1701 = add i32 %1700, 1
  store i32 %1701, ptr %NEXT_PC, align 4
  %1702 = load ptr, ptr %MEMORY, align 4
  %1703 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1704 = load i32, ptr %1703, align 8
  %1705 = add i32 %1704, 4
  store i32 %1705, ptr %1703, align 8
  %1706 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1707 = load i32, ptr %1706, align 8
  %1708 = add i32 %1707, %1704
  %1709 = call noundef i32 @__remill_read_memory_32(ptr noundef %1702, i32 noundef %1708) #3
  store i32 %1709, ptr %ECX, align 4
  store ptr %1702, ptr %MEMORY, align 4
  br label %1710

1710:                                             ; preds = %1699
  %1711 = load i32, ptr %NEXT_PC, align 4
  store i32 %1711, ptr %PC, align 4
  %1712 = add i32 %1711, 1
  store i32 %1712, ptr %NEXT_PC, align 4
  %1713 = load ptr, ptr %MEMORY, align 4
  %1714 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1715 = load i32, ptr %1714, align 8
  %1716 = add i32 %1715, 4
  store i32 %1716, ptr %1714, align 8
  %1717 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1718 = load i32, ptr %1717, align 8
  %1719 = add i32 %1718, %1715
  %1720 = call noundef i32 @__remill_read_memory_32(ptr noundef %1713, i32 noundef %1719) #3
  store i32 %1720, ptr %EDI, align 4
  store ptr %1713, ptr %MEMORY, align 4
  br label %1721

1721:                                             ; preds = %1710
  %1722 = load i32, ptr %NEXT_PC, align 4
  store i32 %1722, ptr %PC, align 4
  %1723 = add i32 %1722, 1
  store i32 %1723, ptr %NEXT_PC, align 4
  %1724 = load ptr, ptr %MEMORY, align 4
  %1725 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1726 = load i32, ptr %1725, align 8
  %1727 = add i32 %1726, 4
  store i32 %1727, ptr %1725, align 8
  %1728 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1729 = load i32, ptr %1728, align 8
  %1730 = add i32 %1729, %1726
  %1731 = call noundef i32 @__remill_read_memory_32(ptr noundef %1724, i32 noundef %1730) #3
  store i32 %1731, ptr %ESI, align 4
  store ptr %1724, ptr %MEMORY, align 4
  br label %1732

1732:                                             ; preds = %1721
  %1733 = load i32, ptr %NEXT_PC, align 4
  store i32 %1733, ptr %PC, align 4
  %1734 = add i32 %1733, 2
  store i32 %1734, ptr %NEXT_PC, align 4
  %1735 = load i32, ptr %EBP, align 4
  %1736 = load ptr, ptr %MEMORY, align 4
  store i32 %1735, ptr %ESP, align 4
  store ptr %1736, ptr %MEMORY, align 4
  br label %1737

1737:                                             ; preds = %1732
  %1738 = load i32, ptr %NEXT_PC, align 4
  store i32 %1738, ptr %PC, align 4
  %1739 = add i32 %1738, 1
  store i32 %1739, ptr %NEXT_PC, align 4
  %1740 = load ptr, ptr %MEMORY, align 4
  %1741 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1742 = load i32, ptr %1741, align 8
  %1743 = add i32 %1742, 4
  store i32 %1743, ptr %1741, align 8
  %1744 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1745 = load i32, ptr %1744, align 8
  %1746 = add i32 %1745, %1742
  %1747 = call noundef i32 @__remill_read_memory_32(ptr noundef %1740, i32 noundef %1746) #3
  store i32 %1747, ptr %EBP, align 4
  store ptr %1740, ptr %MEMORY, align 4
  br label %1748

1748:                                             ; preds = %1737
  %1749 = load i32, ptr %NEXT_PC, align 4
  store i32 %1749, ptr %PC, align 4
  %1750 = add i32 %1749, 3
  store i32 %1750, ptr %NEXT_PC, align 4
  %1751 = load ptr, ptr %MEMORY, align 4
  %1752 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1753 = load i32, ptr %1752, align 8
  %1754 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1755 = load i32, ptr %1754, align 8
  %1756 = add i32 %1755, %1753
  %1757 = call noundef i32 @__remill_read_memory_32(ptr noundef %1751, i32 noundef %1756) #3
  %1758 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1757, ptr %1758, align 8
  store i32 %1757, ptr %NEXT_PC, align 4
  %1759 = load i32, ptr %1752, align 8
  %1760 = add i32 12, %1759
  store i32 %1760, ptr %1752, align 8
  store ptr %1751, ptr %MEMORY, align 4
  %1761 = load i32, ptr %NEXT_PC, align 4
  store i32 %1761, ptr %PC, align 4
  %1762 = load ptr, ptr %MEMORY, align 4
  %1763 = load i32, ptr %PC, align 4
  %1764 = tail call ptr @__remill_function_return(ptr %state, i32 %1763, ptr %1762)
  ret ptr %1764

1765:                                             ; preds = %1594
  %1766 = load i32, ptr %NEXT_PC, align 4
  store i32 %1766, ptr %PC, align 4
  %1767 = add i32 %1766, 2
  store i32 %1767, ptr %NEXT_PC, align 4
  %1768 = load i32, ptr %EAX, align 4
  %1769 = load i32, ptr %EDX, align 4
  %1770 = load ptr, ptr %MEMORY, align 4
  %1771 = add i32 %1769, %1768
  store i32 %1771, ptr %EAX, align 4
  %1772 = icmp ult i32 %1771, %1768
  %1773 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1772, i32 noundef %1768, i32 noundef %1769, i32 noundef %1771) #3
  %1774 = zext i1 %1773 to i8
  %1775 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1774, ptr %1775, align 1
  %1776 = trunc i32 %1771 to i8
  %1777 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1776)
  %1778 = and i8 %1777, 1
  %1779 = xor i8 %1778, 1
  %1780 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1779, ptr %1780, align 1
  %1781 = xor i32 %1771, %1768
  %1782 = xor i32 %1781, %1769
  %1783 = trunc i32 %1782 to i8
  %1784 = lshr i8 %1783, 4
  %1785 = and i8 %1784, 1
  %1786 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1785, ptr %1786, align 1
  %1787 = icmp eq i32 %1771, 0
  %1788 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1787, i32 noundef %1768, i32 noundef %1769, i32 noundef %1771) #3
  %1789 = zext i1 %1788 to i8
  %1790 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1789, ptr %1790, align 1
  %1791 = icmp slt i32 %1771, 0
  %1792 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1791, i32 noundef %1768, i32 noundef %1769, i32 noundef %1771) #3
  %1793 = zext i1 %1792 to i8
  %1794 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1793, ptr %1794, align 1
  %1795 = lshr i32 %1781, 31
  %1796 = xor i32 %1771, %1769
  %1797 = lshr i32 %1796, 31
  %1798 = add nuw nsw i32 %1795, %1797
  %1799 = icmp eq i32 %1798, 2
  %1800 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1799, i32 noundef %1768, i32 noundef %1769, i32 noundef %1771) #3
  %1801 = zext i1 %1800 to i8
  %1802 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1801, ptr %1802, align 1
  store ptr %1770, ptr %MEMORY, align 4
  br label %1803

1803:                                             ; preds = %1765
  %1804 = load i32, ptr %NEXT_PC, align 4
  store i32 %1804, ptr %PC, align 4
  %1805 = add i32 %1804, 7
  store i32 %1805, ptr %NEXT_PC, align 4
  %1806 = load i32, ptr %ESI, align 4
  %1807 = load i32, ptr %EAX, align 4
  %1808 = load i32, ptr %DSBASE, align 4
  %1809 = mul i32 %1807, 4
  %1810 = add i32 %1806, %1809
  %1811 = add i32 %1810, 96988
  %1812 = add i32 %1811, %1808
  %1813 = load ptr, ptr %MEMORY, align 4
  %1814 = call noundef i32 @__remill_read_memory_32(ptr noundef %1813, i32 noundef %1812) #3
  store i32 %1814, ptr %EAX, align 4
  store ptr %1813, ptr %MEMORY, align 4
  br label %1815

1815:                                             ; preds = %1803
  %1816 = load i32, ptr %NEXT_PC, align 4
  store i32 %1816, ptr %PC, align 4
  %1817 = add i32 %1816, 5
  store i32 %1817, ptr %NEXT_PC, align 4
  %1818 = load i32, ptr %EAX, align 4
  %1819 = load ptr, ptr %MEMORY, align 4
  %1820 = sub i32 %1818, 526
  %1821 = icmp ult i32 %1818, 526
  %1822 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1821, i32 noundef %1818, i32 noundef 526, i32 noundef %1820) #3
  %1823 = zext i1 %1822 to i8
  %1824 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1823, ptr %1824, align 1
  %1825 = trunc i32 %1820 to i8
  %1826 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1825)
  %1827 = and i8 %1826, 1
  %1828 = xor i8 %1827, 1
  %1829 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1828, ptr %1829, align 1
  %1830 = xor i32 %1820, %1818
  %1831 = xor i32 %1830, 526
  %1832 = trunc i32 %1831 to i8
  %1833 = lshr i8 %1832, 4
  %1834 = and i8 %1833, 1
  %1835 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1834, ptr %1835, align 1
  %1836 = icmp eq i32 %1818, 526
  %1837 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1836, i32 noundef %1818, i32 noundef 526, i32 noundef %1820) #3
  %1838 = zext i1 %1837 to i8
  %1839 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1838, ptr %1839, align 1
  %1840 = icmp slt i32 %1820, 0
  %1841 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1840, i32 noundef %1818, i32 noundef 526, i32 noundef %1820) #3
  %1842 = zext i1 %1841 to i8
  %1843 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1842, ptr %1843, align 1
  %1844 = xor i32 526, %1818
  %1845 = lshr i32 %1844, 31
  %1846 = lshr i32 %1830, 31
  %1847 = add nuw nsw i32 %1846, %1845
  %1848 = icmp eq i32 %1847, 2
  %1849 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1848, i32 noundef %1818, i32 noundef 526, i32 noundef %1820) #3
  %1850 = zext i1 %1849 to i8
  %1851 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1850, ptr %1851, align 1
  store ptr %1819, ptr %MEMORY, align 4
  br label %1852

1852:                                             ; preds = %1815
  %1853 = load i32, ptr %NEXT_PC, align 4
  store i32 %1853, ptr %PC, align 4
  %1854 = add i32 %1853, 2
  store i32 %1854, ptr %NEXT_PC, align 4
  %1855 = load i32, ptr %NEXT_PC, align 4
  %1856 = sub i32 %1855, 115
  %1857 = load i32, ptr %NEXT_PC, align 4
  %1858 = load ptr, ptr %MEMORY, align 4
  %1859 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1860 = load i8, ptr %1859, align 1
  %1861 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1862 = load i8, ptr %1861, align 1
  %1863 = or i8 %1862, %1860
  %1864 = icmp eq i8 %1863, 0
  %1865 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %1864) #4
  %1866 = zext i1 %1865 to i8
  store i8 %1866, ptr %BRANCH_TAKEN, align 1
  %1867 = select i1 %1865, i32 %1856, i32 %1857
  store i32 %1867, ptr %NEXT_PC, align 4
  store ptr %1858, ptr %MEMORY, align 4
  %1868 = load i8, ptr %BRANCH_TAKEN, align 1
  %1869 = icmp eq i8 %1868, 1
  br i1 %1869, label %351, label %1870

1870:                                             ; preds = %1852
  %1871 = load i32, ptr %NEXT_PC, align 4
  store i32 %1871, ptr %PC, align 4
  %1872 = add i32 %1871, 6
  store i32 %1872, ptr %NEXT_PC, align 4
  %1873 = load i32, ptr %EAX, align 4
  %1874 = load ptr, ptr %MEMORY, align 4
  %1875 = sext i32 %1873 to i64
  %1876 = mul nsw i64 184, %1875
  %1877 = trunc i64 %1876 to i32
  store i32 %1877, ptr %EAX, align 4
  %1878 = add nsw i64 %1876, -2147483648
  %1879 = icmp ult i64 %1878, -4294967296
  %1880 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1879, i32 noundef %1873, i32 noundef 184, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %1876) #3
  %1881 = zext i1 %1880 to i8
  %1882 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1881, ptr %1882, align 1
  %1883 = call zeroext i8 @__remill_undefined_8() #3
  %1884 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1883, ptr %1884, align 1
  %1885 = call zeroext i8 @__remill_undefined_8() #3
  %1886 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1885, ptr %1886, align 1
  %1887 = call zeroext i8 @__remill_undefined_8() #3
  %1888 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1887, ptr %1888, align 1
  %1889 = call zeroext i8 @__remill_undefined_8() #3
  %1890 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1889, ptr %1890, align 1
  %1891 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1881, ptr %1891, align 1
  store ptr %1874, ptr %MEMORY, align 4
  br label %1892

1892:                                             ; preds = %1870
  %1893 = load i32, ptr %NEXT_PC, align 4
  store i32 %1893, ptr %PC, align 4
  %1894 = add i32 %1893, 3
  store i32 %1894, ptr %NEXT_PC, align 4
  %1895 = load i32, ptr %EAX, align 4
  %1896 = load ptr, ptr %MEMORY, align 4
  %1897 = add i32 20, %1895
  store i32 %1897, ptr %EAX, align 4
  %1898 = icmp ult i32 %1897, %1895
  %1899 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1898, i32 noundef %1895, i32 noundef 20, i32 noundef %1897) #3
  %1900 = zext i1 %1899 to i8
  %1901 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1900, ptr %1901, align 1
  %1902 = trunc i32 %1897 to i8
  %1903 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1902)
  %1904 = and i8 %1903, 1
  %1905 = xor i8 %1904, 1
  %1906 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1905, ptr %1906, align 1
  %1907 = xor i32 %1897, %1895
  %1908 = xor i32 %1907, 20
  %1909 = trunc i32 %1908 to i8
  %1910 = lshr i8 %1909, 4
  %1911 = and i8 %1910, 1
  %1912 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1911, ptr %1912, align 1
  %1913 = icmp eq i32 %1897, 0
  %1914 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1913, i32 noundef %1895, i32 noundef 20, i32 noundef %1897) #3
  %1915 = zext i1 %1914 to i8
  %1916 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1915, ptr %1916, align 1
  %1917 = icmp slt i32 %1897, 0
  %1918 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1917, i32 noundef %1895, i32 noundef 20, i32 noundef %1897) #3
  %1919 = zext i1 %1918 to i8
  %1920 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1919, ptr %1920, align 1
  %1921 = lshr i32 %1907, 31
  %1922 = xor i32 %1897, 20
  %1923 = lshr i32 %1922, 31
  %1924 = add nuw nsw i32 %1921, %1923
  %1925 = icmp eq i32 %1924, 2
  %1926 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1925, i32 noundef %1895, i32 noundef 20, i32 noundef %1897) #3
  %1927 = zext i1 %1926 to i8
  %1928 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1927, ptr %1928, align 1
  store ptr %1896, ptr %MEMORY, align 4
  br label %1929

1929:                                             ; preds = %1892
  %1930 = load i32, ptr %NEXT_PC, align 4
  store i32 %1930, ptr %PC, align 4
  %1931 = add i32 %1930, 2
  store i32 %1931, ptr %NEXT_PC, align 4
  %1932 = load i32, ptr %EAX, align 4
  %1933 = load i32, ptr %ESI, align 4
  %1934 = load ptr, ptr %MEMORY, align 4
  %1935 = add i32 %1933, %1932
  store i32 %1935, ptr %EAX, align 4
  %1936 = icmp ult i32 %1935, %1932
  %1937 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1936, i32 noundef %1932, i32 noundef %1933, i32 noundef %1935) #3
  %1938 = zext i1 %1937 to i8
  %1939 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1938, ptr %1939, align 1
  %1940 = trunc i32 %1935 to i8
  %1941 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1940)
  %1942 = and i8 %1941, 1
  %1943 = xor i8 %1942, 1
  %1944 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1943, ptr %1944, align 1
  %1945 = xor i32 %1935, %1932
  %1946 = xor i32 %1945, %1933
  %1947 = trunc i32 %1946 to i8
  %1948 = lshr i8 %1947, 4
  %1949 = and i8 %1948, 1
  %1950 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1949, ptr %1950, align 1
  %1951 = icmp eq i32 %1935, 0
  %1952 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1951, i32 noundef %1932, i32 noundef %1933, i32 noundef %1935) #3
  %1953 = zext i1 %1952 to i8
  %1954 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1953, ptr %1954, align 1
  %1955 = icmp slt i32 %1935, 0
  %1956 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1955, i32 noundef %1932, i32 noundef %1933, i32 noundef %1935) #3
  %1957 = zext i1 %1956 to i8
  %1958 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1957, ptr %1958, align 1
  %1959 = lshr i32 %1945, 31
  %1960 = xor i32 %1935, %1933
  %1961 = lshr i32 %1960, 31
  %1962 = add nuw nsw i32 %1959, %1961
  %1963 = icmp eq i32 %1962, 2
  %1964 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1963, i32 noundef %1932, i32 noundef %1933, i32 noundef %1935) #3
  %1965 = zext i1 %1964 to i8
  %1966 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1965, ptr %1966, align 1
  store ptr %1934, ptr %MEMORY, align 4
  br label %1967

1967:                                             ; preds = %1929
  %1968 = load i32, ptr %NEXT_PC, align 4
  store i32 %1968, ptr %PC, align 4
  %1969 = add i32 %1968, 3
  store i32 %1969, ptr %NEXT_PC, align 4
  %1970 = load i32, ptr %EBP, align 4
  %1971 = load i32, ptr %SSBASE, align 4
  %1972 = sub i32 %1970, 12
  %1973 = add i32 %1972, %1971
  %1974 = load ptr, ptr %MEMORY, align 4
  %1975 = call noundef i32 @__remill_read_memory_32(ptr noundef %1974, i32 noundef %1973) #3
  store i32 %1975, ptr %ECX, align 4
  store ptr %1974, ptr %MEMORY, align 4
  br label %1976

1976:                                             ; preds = %1967
  %1977 = load i32, ptr %NEXT_PC, align 4
  store i32 %1977, ptr %PC, align 4
  %1978 = add i32 %1977, 7
  store i32 %1978, ptr %NEXT_PC, align 4
  %1979 = load i32, ptr %FSBASE, align 4
  %1980 = add i32 0, %1979
  %1981 = load i32, ptr %ECX, align 4
  %1982 = load ptr, ptr %MEMORY, align 4
  %1983 = call noundef ptr @__remill_write_memory_32(ptr noundef %1982, i32 noundef %1980, i32 noundef %1981) #3
  store ptr %1983, ptr %MEMORY, align 4
  br label %1984

1984:                                             ; preds = %1976
  %1985 = load i32, ptr %NEXT_PC, align 4
  store i32 %1985, ptr %PC, align 4
  %1986 = add i32 %1985, 1
  store i32 %1986, ptr %NEXT_PC, align 4
  %1987 = load ptr, ptr %MEMORY, align 4
  %1988 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1989 = load i32, ptr %1988, align 8
  %1990 = add i32 %1989, 4
  store i32 %1990, ptr %1988, align 8
  %1991 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1992 = load i32, ptr %1991, align 8
  %1993 = add i32 %1992, %1989
  %1994 = call noundef i32 @__remill_read_memory_32(ptr noundef %1987, i32 noundef %1993) #3
  store i32 %1994, ptr %ECX, align 4
  store ptr %1987, ptr %MEMORY, align 4
  br label %1995

1995:                                             ; preds = %1984
  %1996 = load i32, ptr %NEXT_PC, align 4
  store i32 %1996, ptr %PC, align 4
  %1997 = add i32 %1996, 1
  store i32 %1997, ptr %NEXT_PC, align 4
  %1998 = load ptr, ptr %MEMORY, align 4
  %1999 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2000 = load i32, ptr %1999, align 8
  %2001 = add i32 %2000, 4
  store i32 %2001, ptr %1999, align 8
  %2002 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2003 = load i32, ptr %2002, align 8
  %2004 = add i32 %2003, %2000
  %2005 = call noundef i32 @__remill_read_memory_32(ptr noundef %1998, i32 noundef %2004) #3
  store i32 %2005, ptr %EDI, align 4
  store ptr %1998, ptr %MEMORY, align 4
  br label %2006

2006:                                             ; preds = %1995
  %2007 = load i32, ptr %NEXT_PC, align 4
  store i32 %2007, ptr %PC, align 4
  %2008 = add i32 %2007, 1
  store i32 %2008, ptr %NEXT_PC, align 4
  %2009 = load ptr, ptr %MEMORY, align 4
  %2010 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2011 = load i32, ptr %2010, align 8
  %2012 = add i32 %2011, 4
  store i32 %2012, ptr %2010, align 8
  %2013 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2014 = load i32, ptr %2013, align 8
  %2015 = add i32 %2014, %2011
  %2016 = call noundef i32 @__remill_read_memory_32(ptr noundef %2009, i32 noundef %2015) #3
  store i32 %2016, ptr %ESI, align 4
  store ptr %2009, ptr %MEMORY, align 4
  br label %2017

2017:                                             ; preds = %2006
  %2018 = load i32, ptr %NEXT_PC, align 4
  store i32 %2018, ptr %PC, align 4
  %2019 = add i32 %2018, 2
  store i32 %2019, ptr %NEXT_PC, align 4
  %2020 = load i32, ptr %EBP, align 4
  %2021 = load ptr, ptr %MEMORY, align 4
  store i32 %2020, ptr %ESP, align 4
  store ptr %2021, ptr %MEMORY, align 4
  br label %2022

2022:                                             ; preds = %2017
  %2023 = load i32, ptr %NEXT_PC, align 4
  store i32 %2023, ptr %PC, align 4
  %2024 = add i32 %2023, 1
  store i32 %2024, ptr %NEXT_PC, align 4
  %2025 = load ptr, ptr %MEMORY, align 4
  %2026 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2027 = load i32, ptr %2026, align 8
  %2028 = add i32 %2027, 4
  store i32 %2028, ptr %2026, align 8
  %2029 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2030 = load i32, ptr %2029, align 8
  %2031 = add i32 %2030, %2027
  %2032 = call noundef i32 @__remill_read_memory_32(ptr noundef %2025, i32 noundef %2031) #3
  store i32 %2032, ptr %EBP, align 4
  store ptr %2025, ptr %MEMORY, align 4
  br label %2033

2033:                                             ; preds = %2022
  %2034 = load i32, ptr %NEXT_PC, align 4
  store i32 %2034, ptr %PC, align 4
  %2035 = add i32 %2034, 3
  store i32 %2035, ptr %NEXT_PC, align 4
  %2036 = load ptr, ptr %MEMORY, align 4
  %2037 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2038 = load i32, ptr %2037, align 8
  %2039 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2040 = load i32, ptr %2039, align 8
  %2041 = add i32 %2040, %2038
  %2042 = call noundef i32 @__remill_read_memory_32(ptr noundef %2036, i32 noundef %2041) #3
  %2043 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2042, ptr %2043, align 8
  store i32 %2042, ptr %NEXT_PC, align 4
  %2044 = load i32, ptr %2037, align 8
  %2045 = add i32 12, %2044
  store i32 %2045, ptr %2037, align 8
  store ptr %2036, ptr %MEMORY, align 4
  %2046 = load i32, ptr %NEXT_PC, align 4
  store i32 %2046, ptr %PC, align 4
  %2047 = load ptr, ptr %MEMORY, align 4
  %2048 = load i32, ptr %PC, align 4
  %2049 = tail call ptr @__remill_function_return(ptr %state, i32 %2048, ptr %2047)
  ret ptr %2049

2050:                                             ; preds = %232
  %2051 = load i32, ptr %NEXT_PC, align 4
  store i32 %2051, ptr %PC, align 4
  %2052 = add i32 %2051, 5
  store i32 %2052, ptr %NEXT_PC, align 4
  %2053 = load i32, ptr %NEXT_PC, align 4
  %2054 = add i32 %2053, 3963491
  %2055 = load i32, ptr %NEXT_PC, align 4
  %2056 = load ptr, ptr %MEMORY, align 4
  %2057 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2058 = load i32, ptr %2057, align 8
  %2059 = add i32 %2058, -4
  %2060 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2061 = load i32, ptr %2060, align 8
  %2062 = add i32 %2059, %2061
  %2063 = call noundef ptr @__remill_write_memory_32(ptr noundef %2056, i32 noundef %2062, i32 noundef %2055) #3
  store i32 %2059, ptr %2057, align 8
  %2064 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2054, ptr %2064, align 8
  store i32 %2054, ptr %NEXT_PC, align 4
  store i32 %2055, ptr %RETURN_PC, align 4
  store ptr %2063, ptr %MEMORY, align 4
  %2065 = load ptr, ptr %MEMORY, align 4
  %2066 = load i32, ptr %PC, align 4
  %2067 = call ptr @sub_b10170(ptr %state, i32 %2066, ptr %2065)
  %2068 = load i32, ptr %RETURN_PC, align 4
  store i32 %2068, ptr %NEXT_PC, align 4
  br label %2069

2069:                                             ; preds = %2050
  %2070 = load i32, ptr %NEXT_PC, align 4
  store i32 %2070, ptr %PC, align 4
  %2071 = add i32 %2070, 3
  store i32 %2071, ptr %NEXT_PC, align 4
  %2072 = load i32, ptr %ESP, align 4
  %2073 = load ptr, ptr %MEMORY, align 4
  %2074 = add i32 4, %2072
  store i32 %2074, ptr %ESP, align 4
  %2075 = icmp ult i32 %2074, %2072
  %2076 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2075, i32 noundef %2072, i32 noundef 4, i32 noundef %2074) #3
  %2077 = zext i1 %2076 to i8
  %2078 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2077, ptr %2078, align 1
  %2079 = trunc i32 %2074 to i8
  %2080 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2079)
  %2081 = and i8 %2080, 1
  %2082 = xor i8 %2081, 1
  %2083 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2082, ptr %2083, align 1
  %2084 = xor i32 %2074, %2072
  %2085 = xor i32 %2084, 4
  %2086 = trunc i32 %2085 to i8
  %2087 = lshr i8 %2086, 4
  %2088 = and i8 %2087, 1
  %2089 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2088, ptr %2089, align 1
  %2090 = icmp eq i32 %2074, 0
  %2091 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2090, i32 noundef %2072, i32 noundef 4, i32 noundef %2074) #3
  %2092 = zext i1 %2091 to i8
  %2093 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2092, ptr %2093, align 1
  %2094 = icmp slt i32 %2074, 0
  %2095 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2094, i32 noundef %2072, i32 noundef 4, i32 noundef %2074) #3
  %2096 = zext i1 %2095 to i8
  %2097 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2096, ptr %2097, align 1
  %2098 = lshr i32 %2084, 31
  %2099 = xor i32 %2074, 4
  %2100 = lshr i32 %2099, 31
  %2101 = add nuw nsw i32 %2098, %2100
  %2102 = icmp eq i32 %2101, 2
  %2103 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2102, i32 noundef %2072, i32 noundef 4, i32 noundef %2074) #3
  %2104 = zext i1 %2103 to i8
  %2105 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2104, ptr %2105, align 1
  store ptr %2073, ptr %MEMORY, align 4
  br label %2106

2106:                                             ; preds = %2069
  %2107 = load i32, ptr %NEXT_PC, align 4
  store i32 %2107, ptr %PC, align 4
  %2108 = add i32 %2107, 7
  store i32 %2108, ptr %NEXT_PC, align 4
  %2109 = load i32, ptr %DSBASE, align 4
  %2110 = add i32 13267456, %2109
  %2111 = load ptr, ptr %MEMORY, align 4
  %2112 = call noundef i32 @__remill_read_memory_32(ptr noundef %2111, i32 noundef %2110) #3
  %2113 = sub i32 %2112, -1
  %2114 = icmp ult i32 %2112, -1
  %2115 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2114, i32 noundef %2112, i32 noundef -1, i32 noundef %2113) #3
  %2116 = zext i1 %2115 to i8
  %2117 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2116, ptr %2117, align 1
  %2118 = trunc i32 %2113 to i8
  %2119 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2118)
  %2120 = and i8 %2119, 1
  %2121 = xor i8 %2120, 1
  %2122 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2121, ptr %2122, align 1
  %2123 = xor i32 %2113, %2112
  %2124 = xor i32 %2123, -1
  %2125 = trunc i32 %2124 to i8
  %2126 = lshr i8 %2125, 4
  %2127 = and i8 %2126, 1
  %2128 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2127, ptr %2128, align 1
  %2129 = icmp eq i32 %2112, -1
  %2130 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2129, i32 noundef %2112, i32 noundef -1, i32 noundef %2113) #3
  %2131 = zext i1 %2130 to i8
  %2132 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2131, ptr %2132, align 1
  %2133 = icmp slt i32 %2113, 0
  %2134 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2133, i32 noundef %2112, i32 noundef -1, i32 noundef %2113) #3
  %2135 = zext i1 %2134 to i8
  %2136 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2135, ptr %2136, align 1
  %2137 = xor i32 %2112, -1
  %2138 = lshr i32 %2137, 31
  %2139 = lshr i32 %2123, 31
  %2140 = add nuw nsw i32 %2139, %2138
  %2141 = icmp eq i32 %2140, 2
  %2142 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2141, i32 noundef %2112, i32 noundef -1, i32 noundef %2113) #3
  %2143 = zext i1 %2142 to i8
  %2144 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2143, ptr %2144, align 1
  store ptr %2111, ptr %MEMORY, align 4
  br label %2145

2145:                                             ; preds = %2106
  %2146 = load i32, ptr %NEXT_PC, align 4
  store i32 %2146, ptr %PC, align 4
  %2147 = add i32 %2146, 6
  store i32 %2147, ptr %NEXT_PC, align 4
  %2148 = load i32, ptr %NEXT_PC, align 4
  %2149 = sub i32 %2148, 350
  %2150 = load i32, ptr %NEXT_PC, align 4
  %2151 = load ptr, ptr %MEMORY, align 4
  %2152 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2153 = load i8, ptr %2152, align 1
  %2154 = icmp eq i8 %2153, 0
  %2155 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2154) #4
  %2156 = zext i1 %2155 to i8
  store i8 %2156, ptr %BRANCH_TAKEN, align 1
  %2157 = select i1 %2155, i32 %2149, i32 %2150
  store i32 %2157, ptr %NEXT_PC, align 4
  store ptr %2151, ptr %MEMORY, align 4
  %2158 = load i8, ptr %BRANCH_TAKEN, align 1
  %2159 = icmp eq i8 %2158, 1
  br i1 %2159, label %243, label %2160

2160:                                             ; preds = %2145
  %2161 = load i32, ptr %NEXT_PC, align 4
  store i32 %2161, ptr %PC, align 4
  %2162 = add i32 %2161, 5
  store i32 %2162, ptr %NEXT_PC, align 4
  %2163 = load ptr, ptr %MEMORY, align 4
  store i32 13267464, ptr %ECX, align 4
  store ptr %2163, ptr %MEMORY, align 4
  br label %2164

2164:                                             ; preds = %2160
  %2165 = load i32, ptr %NEXT_PC, align 4
  store i32 %2165, ptr %PC, align 4
  %2166 = add i32 %2165, 7
  store i32 %2166, ptr %NEXT_PC, align 4
  %2167 = load i32, ptr %EBP, align 4
  %2168 = load i32, ptr %SSBASE, align 4
  %2169 = sub i32 %2167, 4
  %2170 = add i32 %2169, %2168
  %2171 = load ptr, ptr %MEMORY, align 4
  %2172 = call noundef ptr @__remill_write_memory_32(ptr noundef %2171, i32 noundef %2170, i32 noundef 0) #3
  store ptr %2172, ptr %MEMORY, align 4
  br label %2173

2173:                                             ; preds = %2164
  %2174 = load i32, ptr %NEXT_PC, align 4
  store i32 %2174, ptr %PC, align 4
  %2175 = add i32 %2174, 5
  store i32 %2175, ptr %NEXT_PC, align 4
  %2176 = load i32, ptr %NEXT_PC, align 4
  %2177 = sub i32 %2176, 336590
  %2178 = load i32, ptr %NEXT_PC, align 4
  %2179 = load ptr, ptr %MEMORY, align 4
  %2180 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2181 = load i32, ptr %2180, align 8
  %2182 = add i32 %2181, -4
  %2183 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2184 = load i32, ptr %2183, align 8
  %2185 = add i32 %2182, %2184
  %2186 = call noundef ptr @__remill_write_memory_32(ptr noundef %2179, i32 noundef %2185, i32 noundef %2178) #3
  store i32 %2182, ptr %2180, align 8
  %2187 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2177, ptr %2187, align 8
  store i32 %2177, ptr %NEXT_PC, align 4
  store i32 %2178, ptr %RETURN_PC, align 4
  store ptr %2186, ptr %MEMORY, align 4
  %2188 = load ptr, ptr %MEMORY, align 4
  %2189 = load i32, ptr %PC, align 4
  %2190 = call ptr @sub_6f6460(ptr %state, i32 %2189, ptr %2188)
  %2191 = load i32, ptr %RETURN_PC, align 4
  store i32 %2191, ptr %NEXT_PC, align 4
  br label %2192

2192:                                             ; preds = %2173
  %2193 = load i32, ptr %NEXT_PC, align 4
  store i32 %2193, ptr %PC, align 4
  %2194 = add i32 %2193, 5
  store i32 %2194, ptr %NEXT_PC, align 4
  %2195 = load ptr, ptr %MEMORY, align 4
  %2196 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2197 = load i32, ptr %2196, align 8
  %2198 = add i32 %2197, -4
  %2199 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2200 = load i32, ptr %2199, align 8
  %2201 = add i32 %2198, %2200
  %2202 = call noundef ptr @__remill_write_memory_32(ptr noundef %2195, i32 noundef %2201, i32 noundef 11766208) #3
  store i32 %2198, ptr %2196, align 8
  store ptr %2202, ptr %MEMORY, align 4
  br label %2203

2203:                                             ; preds = %2192
  %2204 = load i32, ptr %NEXT_PC, align 4
  store i32 %2204, ptr %PC, align 4
  %2205 = add i32 %2204, 5
  store i32 %2205, ptr %NEXT_PC, align 4
  %2206 = load i32, ptr %NEXT_PC, align 4
  %2207 = add i32 %2206, 3964234
  %2208 = load i32, ptr %NEXT_PC, align 4
  %2209 = load ptr, ptr %MEMORY, align 4
  %2210 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2211 = load i32, ptr %2210, align 8
  %2212 = add i32 %2211, -4
  %2213 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2214 = load i32, ptr %2213, align 8
  %2215 = add i32 %2212, %2214
  %2216 = call noundef ptr @__remill_write_memory_32(ptr noundef %2209, i32 noundef %2215, i32 noundef %2208) #3
  store i32 %2212, ptr %2210, align 8
  %2217 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2207, ptr %2217, align 8
  store i32 %2207, ptr %NEXT_PC, align 4
  store i32 %2208, ptr %RETURN_PC, align 4
  store ptr %2216, ptr %MEMORY, align 4
  %2218 = load ptr, ptr %MEMORY, align 4
  %2219 = load i32, ptr %PC, align 4
  %2220 = call ptr @sub_b10482(ptr %state, i32 %2219, ptr %2218)
  %2221 = load i32, ptr %RETURN_PC, align 4
  store i32 %2221, ptr %NEXT_PC, align 4
  br label %2222

2222:                                             ; preds = %2203
  %2223 = load i32, ptr %NEXT_PC, align 4
  store i32 %2223, ptr %PC, align 4
  %2224 = add i32 %2223, 5
  store i32 %2224, ptr %NEXT_PC, align 4
  %2225 = load ptr, ptr %MEMORY, align 4
  %2226 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2227 = load i32, ptr %2226, align 8
  %2228 = add i32 %2227, -4
  %2229 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2230 = load i32, ptr %2229, align 8
  %2231 = add i32 %2228, %2230
  %2232 = call noundef ptr @__remill_write_memory_32(ptr noundef %2225, i32 noundef %2231, i32 noundef 13267456) #3
  store i32 %2228, ptr %2226, align 8
  store ptr %2232, ptr %MEMORY, align 4
  br label %2233

2233:                                             ; preds = %2222
  %2234 = load i32, ptr %NEXT_PC, align 4
  store i32 %2234, ptr %PC, align 4
  %2235 = add i32 %2234, 7
  store i32 %2235, ptr %NEXT_PC, align 4
  %2236 = load i32, ptr %EBP, align 4
  %2237 = load i32, ptr %SSBASE, align 4
  %2238 = sub i32 %2236, 4
  %2239 = add i32 %2238, %2237
  %2240 = load ptr, ptr %MEMORY, align 4
  %2241 = call noundef ptr @__remill_write_memory_32(ptr noundef %2240, i32 noundef %2239, i32 noundef -1) #3
  store ptr %2241, ptr %MEMORY, align 4
  br label %2242

2242:                                             ; preds = %2233
  %2243 = load i32, ptr %NEXT_PC, align 4
  store i32 %2243, ptr %PC, align 4
  %2244 = add i32 %2243, 5
  store i32 %2244, ptr %NEXT_PC, align 4
  %2245 = load i32, ptr %NEXT_PC, align 4
  %2246 = add i32 %2245, 3963357
  %2247 = load i32, ptr %NEXT_PC, align 4
  %2248 = load ptr, ptr %MEMORY, align 4
  %2249 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2250 = load i32, ptr %2249, align 8
  %2251 = add i32 %2250, -4
  %2252 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2253 = load i32, ptr %2252, align 8
  %2254 = add i32 %2251, %2253
  %2255 = call noundef ptr @__remill_write_memory_32(ptr noundef %2248, i32 noundef %2254, i32 noundef %2247) #3
  store i32 %2251, ptr %2249, align 8
  %2256 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2246, ptr %2256, align 8
  store i32 %2246, ptr %NEXT_PC, align 4
  store i32 %2247, ptr %RETURN_PC, align 4
  store ptr %2255, ptr %MEMORY, align 4
  %2257 = load ptr, ptr %MEMORY, align 4
  %2258 = load i32, ptr %PC, align 4
  %2259 = call ptr @sub_b10126(ptr %state, i32 %2258, ptr %2257)
  %2260 = load i32, ptr %RETURN_PC, align 4
  store i32 %2260, ptr %NEXT_PC, align 4
  br label %2261

2261:                                             ; preds = %2242
  %2262 = load i32, ptr %NEXT_PC, align 4
  store i32 %2262, ptr %PC, align 4
  %2263 = add i32 %2262, 3
  store i32 %2263, ptr %NEXT_PC, align 4
  %2264 = load i32, ptr %ESP, align 4
  %2265 = load ptr, ptr %MEMORY, align 4
  %2266 = add i32 8, %2264
  store i32 %2266, ptr %ESP, align 4
  %2267 = icmp ult i32 %2266, %2264
  %2268 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2267, i32 noundef %2264, i32 noundef 8, i32 noundef %2266) #3
  %2269 = zext i1 %2268 to i8
  %2270 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2269, ptr %2270, align 1
  %2271 = trunc i32 %2266 to i8
  %2272 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2271)
  %2273 = and i8 %2272, 1
  %2274 = xor i8 %2273, 1
  %2275 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2274, ptr %2275, align 1
  %2276 = xor i32 %2266, %2264
  %2277 = xor i32 %2276, 8
  %2278 = trunc i32 %2277 to i8
  %2279 = lshr i8 %2278, 4
  %2280 = and i8 %2279, 1
  %2281 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2280, ptr %2281, align 1
  %2282 = icmp eq i32 %2266, 0
  %2283 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2282, i32 noundef %2264, i32 noundef 8, i32 noundef %2266) #3
  %2284 = zext i1 %2283 to i8
  %2285 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2284, ptr %2285, align 1
  %2286 = icmp slt i32 %2266, 0
  %2287 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2286, i32 noundef %2264, i32 noundef 8, i32 noundef %2266) #3
  %2288 = zext i1 %2287 to i8
  %2289 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2288, ptr %2289, align 1
  %2290 = lshr i32 %2276, 31
  %2291 = xor i32 %2266, 8
  %2292 = lshr i32 %2291, 31
  %2293 = add nuw nsw i32 %2290, %2292
  %2294 = icmp eq i32 %2293, 2
  %2295 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2294, i32 noundef %2264, i32 noundef 8, i32 noundef %2266) #3
  %2296 = zext i1 %2295 to i8
  %2297 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2296, ptr %2297, align 1
  store ptr %2265, ptr %MEMORY, align 4
  br label %2298

2298:                                             ; preds = %2261
  %2299 = load i32, ptr %NEXT_PC, align 4
  store i32 %2299, ptr %PC, align 4
  %2300 = add i32 %2299, 5
  store i32 %2300, ptr %NEXT_PC, align 4
  %2301 = load i32, ptr %NEXT_PC, align 4
  %2302 = sub i32 %2301, 402
  %2303 = load ptr, ptr %MEMORY, align 4
  %2304 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2302, ptr %2304, align 8
  store i32 %2302, ptr %NEXT_PC, align 4
  store ptr %2303, ptr %MEMORY, align 4
  br label %243
}

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_32(ptr noundef, i32 noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local i32 @__remill_read_memory_32(ptr noundef, i32 noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.ctpop.i8(i8) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_zero(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_sign(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_carry(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_flag_computation_overflow(i1 noundef zeroext, ...) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_sgt(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0


; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare dso_local zeroext i1 @__remill_compare_slt(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_sle(i1 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

declare ptr @sub_b10170(ptr noalias, i32, ptr noalias)

declare ptr @sub_6f6460(ptr noalias, i32, ptr noalias)

declare ptr @sub_b10482(ptr noalias, i32, ptr noalias)

declare ptr @sub_b10126(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
