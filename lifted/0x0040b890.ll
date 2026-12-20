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

define ptr @sub_40b890(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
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
  %23 = sub i32 %21, 8
  store i32 %23, ptr %ESP, align 4
  %24 = icmp ult i32 %21, 8
  %25 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %24, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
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
  %40 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %39, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
  %41 = zext i1 %40 to i8
  %42 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %41, ptr %42, align 1
  %43 = icmp slt i32 %23, 0
  %44 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %43, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
  %45 = zext i1 %44 to i8
  %46 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %45, ptr %46, align 1
  %47 = xor i32 8, %21
  %48 = lshr i32 %47, 31
  %49 = lshr i32 %33, 31
  %50 = add nuw nsw i32 %49, %48
  %51 = icmp eq i32 %50, 2
  %52 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %51, i32 noundef %21, i32 noundef 8, i32 noundef %23) #3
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
  %69 = add i32 %68, 2
  store i32 %69, ptr %NEXT_PC, align 4
  %70 = load i32, ptr %ECX, align 4
  %71 = load ptr, ptr %MEMORY, align 4
  store i32 %70, ptr %EAX, align 4
  store ptr %71, ptr %MEMORY, align 4
  br label %72

72:                                               ; preds = %67
  %73 = load i32, ptr %NEXT_PC, align 4
  store i32 %73, ptr %PC, align 4
  %74 = add i32 %73, 3
  store i32 %74, ptr %NEXT_PC, align 4
  %75 = load i32, ptr %EBP, align 4
  %76 = load i32, ptr %SSBASE, align 4
  %77 = add i32 %75, 8
  %78 = add i32 %77, %76
  %79 = load ptr, ptr %MEMORY, align 4
  %80 = call noundef i32 @__remill_read_memory_32(ptr noundef %79, i32 noundef %78) #3
  store i32 %80, ptr %ECX, align 4
  store ptr %79, ptr %MEMORY, align 4
  br label %81

81:                                               ; preds = %72
  %82 = load i32, ptr %NEXT_PC, align 4
  store i32 %82, ptr %PC, align 4
  %83 = add i32 %82, 1
  store i32 %83, ptr %NEXT_PC, align 4
  %84 = load i32, ptr %ESI, align 4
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
  %108 = load i32, ptr %EDI, align 4
  %109 = load i32, ptr %EDI, align 4
  %110 = load ptr, ptr %MEMORY, align 4
  %111 = xor i32 %109, %108
  store i32 %111, ptr %EDI, align 4
  %112 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %112, align 1
  %113 = trunc i32 %111 to i8
  %114 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %113)
  %115 = and i8 %114, 1
  %116 = xor i8 %115, 1
  %117 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %116, ptr %117, align 1
  %118 = icmp eq i32 %108, %109
  %119 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %118, i32 noundef %108, i32 noundef %109, i32 noundef %111) #3
  %120 = zext i1 %119 to i8
  %121 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %120, ptr %121, align 1
  %122 = icmp slt i32 %111, 0
  %123 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %122, i32 noundef %108, i32 noundef %109, i32 noundef %111) #3
  %124 = zext i1 %123 to i8
  %125 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %124, ptr %125, align 1
  %126 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %126, align 1
  %127 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %127, align 1
  %128 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %128, ptr %127, align 1
  store ptr %110, ptr %MEMORY, align 4
  br label %129

129:                                              ; preds = %105
  %130 = load i32, ptr %NEXT_PC, align 4
  store i32 %130, ptr %PC, align 4
  %131 = add i32 %130, 3
  store i32 %131, ptr %NEXT_PC, align 4
  %132 = load i32, ptr %EBP, align 4
  %133 = load i32, ptr %SSBASE, align 4
  %134 = sub i32 %132, 4
  %135 = add i32 %134, %133
  %136 = load i32, ptr %EAX, align 4
  %137 = load ptr, ptr %MEMORY, align 4
  %138 = call noundef ptr @__remill_write_memory_32(ptr noundef %137, i32 noundef %135, i32 noundef %136) #3
  store ptr %138, ptr %MEMORY, align 4
  br label %139

139:                                              ; preds = %129
  %140 = load i32, ptr %NEXT_PC, align 4
  store i32 %140, ptr %PC, align 4
  %141 = add i32 %140, 3
  store i32 %141, ptr %NEXT_PC, align 4
  %142 = load i32, ptr %EAX, align 4
  %143 = load i32, ptr %DSBASE, align 4
  %144 = add i32 %142, 120
  %145 = add i32 %144, %143
  %146 = load ptr, ptr %MEMORY, align 4
  %147 = call noundef i32 @__remill_read_memory_32(ptr noundef %146, i32 noundef %145) #3
  store i32 %147, ptr %EBX, align 4
  store ptr %146, ptr %MEMORY, align 4
  br label %148

148:                                              ; preds = %139
  %149 = load i32, ptr %NEXT_PC, align 4
  store i32 %149, ptr %PC, align 4
  %150 = add i32 %149, 2
  store i32 %150, ptr %NEXT_PC, align 4
  %151 = load i32, ptr %EBX, align 4
  %152 = load i32, ptr %EBX, align 4
  %153 = load ptr, ptr %MEMORY, align 4
  %154 = and i32 %152, %151
  %155 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %155, align 1
  %156 = trunc i32 %154 to i8
  %157 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %156)
  %158 = and i8 %157, 1
  %159 = xor i8 %158, 1
  %160 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %159, ptr %160, align 1
  %161 = icmp eq i32 %154, 0
  %162 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %161, i32 noundef %151, i32 noundef %152, i32 noundef %154) #3
  %163 = zext i1 %162 to i8
  %164 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %163, ptr %164, align 1
  %165 = icmp slt i32 %154, 0
  %166 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %165, i32 noundef %151, i32 noundef %152, i32 noundef %154) #3
  %167 = zext i1 %166 to i8
  %168 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %167, ptr %168, align 1
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %169, align 1
  %170 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %170, align 1
  %171 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %171, ptr %170, align 1
  store ptr %153, ptr %MEMORY, align 4
  br label %172

172:                                              ; preds = %148
  %173 = load i32, ptr %NEXT_PC, align 4
  store i32 %173, ptr %PC, align 4
  %174 = add i32 %173, 2
  store i32 %174, ptr %NEXT_PC, align 4
  %175 = load i32, ptr %NEXT_PC, align 4
  %176 = add i32 %175, 77
  %177 = load i32, ptr %NEXT_PC, align 4
  %178 = load ptr, ptr %MEMORY, align 4
  %179 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %180 = load i8, ptr %179, align 1
  %181 = icmp ne i8 %180, 0
  %182 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %181) #4
  %183 = zext i1 %182 to i8
  store i8 %183, ptr %BRANCH_TAKEN, align 1
  %184 = select i1 %182, i32 %176, i32 %177
  store i32 %184, ptr %NEXT_PC, align 4
  store ptr %178, ptr %MEMORY, align 4
  %185 = load i8, ptr %BRANCH_TAKEN, align 1
  %186 = icmp eq i8 %185, 1
  br i1 %186, label %187, label %199

187:                                              ; preds = %856, %172
  %188 = load i32, ptr %NEXT_PC, align 4
  store i32 %188, ptr %PC, align 4
  %189 = add i32 %188, 1
  store i32 %189, ptr %NEXT_PC, align 4
  %190 = load i32, ptr %ECX, align 4
  %191 = load ptr, ptr %MEMORY, align 4
  %192 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %193 = load i32, ptr %192, align 8
  %194 = add i32 %193, -4
  %195 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %196 = load i32, ptr %195, align 8
  %197 = add i32 %194, %196
  %198 = call noundef ptr @__remill_write_memory_32(ptr noundef %191, i32 noundef %197, i32 noundef %190) #3
  store i32 %194, ptr %192, align 8
  store ptr %198, ptr %MEMORY, align 4
  br label %871

199:                                              ; preds = %172
  %200 = load i32, ptr %NEXT_PC, align 4
  store i32 %200, ptr %PC, align 4
  %201 = add i32 %200, 3
  store i32 %201, ptr %NEXT_PC, align 4
  %202 = load i32, ptr %EAX, align 4
  %203 = load i32, ptr %DSBASE, align 4
  %204 = add i32 %202, 116
  %205 = add i32 %204, %203
  %206 = load ptr, ptr %MEMORY, align 4
  %207 = call noundef i32 @__remill_read_memory_32(ptr noundef %206, i32 noundef %205) #3
  store i32 %207, ptr %EAX, align 4
  store ptr %206, ptr %MEMORY, align 4
  br label %208

208:                                              ; preds = %199
  %209 = load i32, ptr %NEXT_PC, align 4
  store i32 %209, ptr %PC, align 4
  %210 = add i32 %209, 2
  store i32 %210, ptr %NEXT_PC, align 4
  %211 = load i32, ptr %EAX, align 4
  %212 = load ptr, ptr %MEMORY, align 4
  store i32 %211, ptr %ESI, align 4
  store ptr %212, ptr %MEMORY, align 4
  br label %213

213:                                              ; preds = %208
  %214 = load i32, ptr %NEXT_PC, align 4
  store i32 %214, ptr %PC, align 4
  %215 = add i32 %214, 3
  store i32 %215, ptr %NEXT_PC, align 4
  %216 = load i32, ptr %EBP, align 4
  %217 = load i32, ptr %SSBASE, align 4
  %218 = sub i32 %216, 8
  %219 = add i32 %218, %217
  %220 = load i32, ptr %EAX, align 4
  %221 = load ptr, ptr %MEMORY, align 4
  %222 = call noundef ptr @__remill_write_memory_32(ptr noundef %221, i32 noundef %219, i32 noundef %220) #3
  store ptr %222, ptr %MEMORY, align 4
  br label %223

223:                                              ; preds = %856, %213
  %224 = load i32, ptr %NEXT_PC, align 4
  store i32 %224, ptr %PC, align 4
  %225 = add i32 %224, 4
  store i32 %225, ptr %NEXT_PC, align 4
  %226 = load i32, ptr %ESI, align 4
  %227 = load i32, ptr %DSBASE, align 4
  %228 = add i32 %226, 20
  %229 = add i32 %228, %227
  %230 = load ptr, ptr %MEMORY, align 4
  %231 = call noundef i32 @__remill_read_memory_32(ptr noundef %230, i32 noundef %229) #3
  %232 = sub i32 %231, 16
  %233 = icmp ult i32 %231, 16
  %234 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %233, i32 noundef %231, i32 noundef 16, i32 noundef %232) #3
  %235 = zext i1 %234 to i8
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %235, ptr %236, align 1
  %237 = trunc i32 %232 to i8
  %238 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %237)
  %239 = and i8 %238, 1
  %240 = xor i8 %239, 1
  %241 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %240, ptr %241, align 1
  %242 = xor i32 %232, %231
  %243 = xor i32 %242, 16
  %244 = trunc i32 %243 to i8
  %245 = lshr i8 %244, 4
  %246 = and i8 %245, 1
  %247 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %246, ptr %247, align 1
  %248 = icmp eq i32 %231, 16
  %249 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %248, i32 noundef %231, i32 noundef 16, i32 noundef %232) #3
  %250 = zext i1 %249 to i8
  %251 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %250, ptr %251, align 1
  %252 = icmp slt i32 %232, 0
  %253 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %252, i32 noundef %231, i32 noundef 16, i32 noundef %232) #3
  %254 = zext i1 %253 to i8
  %255 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %254, ptr %255, align 1
  %256 = xor i32 %231, 16
  %257 = lshr i32 %256, 31
  %258 = lshr i32 %242, 31
  %259 = add nuw nsw i32 %258, %257
  %260 = icmp eq i32 %259, 2
  %261 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %260, i32 noundef %231, i32 noundef 16, i32 noundef %232) #3
  %262 = zext i1 %261 to i8
  %263 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %262, ptr %263, align 1
  store ptr %230, ptr %MEMORY, align 4
  br label %264

264:                                              ; preds = %223
  %265 = load i32, ptr %NEXT_PC, align 4
  store i32 %265, ptr %PC, align 4
  %266 = add i32 %265, 2
  store i32 %266, ptr %NEXT_PC, align 4
  %267 = load i32, ptr %ESI, align 4
  %268 = load ptr, ptr %MEMORY, align 4
  store i32 %267, ptr %EAX, align 4
  store ptr %268, ptr %MEMORY, align 4
  br label %269

269:                                              ; preds = %264
  %270 = load i32, ptr %NEXT_PC, align 4
  store i32 %270, ptr %PC, align 4
  %271 = add i32 %270, 2
  store i32 %271, ptr %NEXT_PC, align 4
  %272 = load i32, ptr %NEXT_PC, align 4
  %273 = add i32 %272, 6
  %274 = load i32, ptr %NEXT_PC, align 4
  %275 = load ptr, ptr %MEMORY, align 4
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %277 = load i8, ptr %276, align 1
  %278 = icmp ne i8 %277, 0
  %279 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %278) #4
  %280 = zext i1 %279 to i8
  store i8 %280, ptr %BRANCH_TAKEN, align 1
  %281 = select i1 %279, i32 %273, i32 %274
  store i32 %281, ptr %NEXT_PC, align 4
  store ptr %275, ptr %MEMORY, align 4
  %282 = load i8, ptr %BRANCH_TAKEN, align 1
  %283 = icmp eq i8 %282, 1
  br i1 %283, label %284, label %292

284:                                              ; preds = %649, %300, %269
  %285 = load i32, ptr %NEXT_PC, align 4
  store i32 %285, ptr %PC, align 4
  %286 = add i32 %285, 2
  store i32 %286, ptr %NEXT_PC, align 4
  %287 = load i32, ptr %EAX, align 4
  %288 = load i32, ptr %DSBASE, align 4
  %289 = add i32 %287, %288
  %290 = load ptr, ptr %MEMORY, align 4
  %291 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %290, i32 noundef %289) #3
  store i8 %291, ptr %DL, align 1
  store ptr %290, ptr %MEMORY, align 4
  br label %307

292:                                              ; preds = %269
  %293 = load i32, ptr %NEXT_PC, align 4
  store i32 %293, ptr %PC, align 4
  %294 = add i32 %293, 2
  store i32 %294, ptr %NEXT_PC, align 4
  %295 = load i32, ptr %ESI, align 4
  %296 = load i32, ptr %DSBASE, align 4
  %297 = add i32 %295, %296
  %298 = load ptr, ptr %MEMORY, align 4
  %299 = call noundef i32 @__remill_read_memory_32(ptr noundef %298, i32 noundef %297) #3
  store i32 %299, ptr %EAX, align 4
  store ptr %298, ptr %MEMORY, align 4
  br label %300

300:                                              ; preds = %292
  %301 = load i32, ptr %NEXT_PC, align 4
  store i32 %301, ptr %PC, align 4
  %302 = add i32 %301, 4
  store i32 %302, ptr %NEXT_PC, align 4
  %303 = load i32, ptr %EAX, align 4
  %304 = load i32, ptr %DSBASE, align 4
  %305 = add i32 %303, %304
  %306 = load ptr, ptr %MEMORY, align 4
  store ptr %306, ptr %MEMORY, align 4
  br label %284

307:                                              ; preds = %284
  %308 = load i32, ptr %NEXT_PC, align 4
  store i32 %308, ptr %PC, align 4
  %309 = add i32 %308, 2
  store i32 %309, ptr %NEXT_PC, align 4
  %310 = load i8, ptr %DL, align 1
  %311 = zext i8 %310 to i32
  %312 = load i32, ptr %ECX, align 4
  %313 = load i32, ptr %DSBASE, align 4
  %314 = add i32 %312, %313
  %315 = load ptr, ptr %MEMORY, align 4
  %316 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %315, i32 noundef %314) #3
  %317 = sub i8 %310, %316
  %318 = and i32 %311, 255
  %319 = zext i8 %316 to i32
  %320 = icmp ugt i8 %316, %310
  %321 = zext i8 %317 to i32
  %322 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %320, i32 noundef %318, i32 noundef %319, i32 noundef %321) #3
  %323 = zext i1 %322 to i8
  %324 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %323, ptr %324, align 1
  %325 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %317)
  %326 = and i8 %325, 1
  %327 = xor i8 %326, 1
  %328 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %327, ptr %328, align 1
  %329 = xor i8 %317, %310
  %330 = xor i8 %329, %316
  %331 = lshr i8 %330, 4
  %332 = and i8 %331, 1
  %333 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %332, ptr %333, align 1
  %334 = icmp eq i8 %316, %310
  %335 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %334, i32 noundef %318, i32 noundef %319, i32 noundef %321) #3
  %336 = zext i1 %335 to i8
  %337 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %336, ptr %337, align 1
  %338 = icmp slt i8 %317, 0
  %339 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %338, i32 noundef %318, i32 noundef %319, i32 noundef %321) #3
  %340 = zext i1 %339 to i8
  %341 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %340, ptr %341, align 1
  %342 = xor i8 %316, %310
  %343 = lshr i8 %342, 7
  %344 = lshr i8 %329, 7
  %345 = add nuw nsw i8 %344, %343
  %346 = icmp eq i8 %345, 2
  %347 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %346, i32 noundef %318, i32 noundef %319, i32 noundef %321) #3
  %348 = zext i1 %347 to i8
  %349 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %348, ptr %349, align 1
  store ptr %315, ptr %MEMORY, align 4
  br label %350

350:                                              ; preds = %307
  %351 = load i32, ptr %NEXT_PC, align 4
  store i32 %351, ptr %PC, align 4
  %352 = add i32 %351, 2
  store i32 %352, ptr %NEXT_PC, align 4
  %353 = load i32, ptr %NEXT_PC, align 4
  %354 = add i32 %353, 26
  %355 = load i32, ptr %NEXT_PC, align 4
  %356 = load ptr, ptr %MEMORY, align 4
  %357 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %358 = load i8, ptr %357, align 1
  %359 = icmp eq i8 %358, 0
  %360 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %359) #4
  %361 = zext i1 %360 to i8
  store i8 %361, ptr %BRANCH_TAKEN, align 1
  %362 = select i1 %360, i32 %354, i32 %355
  store i32 %362, ptr %NEXT_PC, align 4
  store ptr %356, ptr %MEMORY, align 4
  %363 = load i8, ptr %BRANCH_TAKEN, align 1
  %364 = icmp eq i8 %363, 1
  br i1 %364, label %365, label %410

365:                                              ; preds = %531, %350
  %366 = load i32, ptr %NEXT_PC, align 4
  store i32 %366, ptr %PC, align 4
  %367 = add i32 %366, 2
  store i32 %367, ptr %NEXT_PC, align 4
  %368 = load i32, ptr %EAX, align 4
  %369 = load i32, ptr %EAX, align 4
  %370 = load ptr, ptr %MEMORY, align 4
  %371 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %372 = load i8, ptr %371, align 1
  %373 = zext i8 %372 to i32
  %374 = sub i32 %368, %369
  %375 = sub i32 %374, %373
  store i32 %375, ptr %EAX, align 4
  %376 = icmp ult i32 %368, %369
  %377 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %376, i32 noundef %368, i32 noundef %369, i32 noundef %374) #3
  br i1 %377, label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit, label %378

378:                                              ; preds = %365
  %379 = icmp ult i32 %374, %373
  %380 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %379, i32 noundef %374, i32 noundef range(i32 0, 256) %373, i32 noundef %375) #3
  %381 = zext i1 %380 to i8
  br label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %378, %365
  %382 = phi i8 [ 1, %365 ], [ %381, %378 ]
  store i8 %382, ptr %371, align 1
  %383 = trunc i32 %375 to i8
  %384 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %383)
  %385 = and i8 %384, 1
  %386 = xor i8 %385, 1
  %387 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %386, ptr %387, align 1
  %388 = xor i32 %375, %368
  %389 = xor i32 %388, %369
  %390 = trunc i32 %389 to i8
  %391 = lshr i8 %390, 4
  %392 = and i8 %391, 1
  %393 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %392, ptr %393, align 1
  %394 = icmp eq i32 %374, %373
  %395 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %394, i32 noundef %368, i32 noundef %369, i32 noundef %375) #3
  %396 = zext i1 %395 to i8
  %397 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %396, ptr %397, align 1
  %398 = icmp slt i32 %375, 0
  %399 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %398, i32 noundef %368, i32 noundef %369, i32 noundef %375) #3
  %400 = zext i1 %399 to i8
  %401 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %400, ptr %401, align 1
  %402 = xor i32 %369, %368
  %403 = lshr i32 %402, 31
  %404 = lshr i32 %388, 31
  %405 = add nuw nsw i32 %404, %403
  %406 = icmp eq i32 %405, 2
  %407 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %406, i32 noundef %368, i32 noundef %369, i32 noundef %375) #3
  %408 = zext i1 %407 to i8
  %409 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %408, ptr %409, align 1
  store ptr %370, ptr %MEMORY, align 4
  br label %695

410:                                              ; preds = %350
  %411 = load i32, ptr %NEXT_PC, align 4
  store i32 %411, ptr %PC, align 4
  %412 = add i32 %411, 2
  store i32 %412, ptr %NEXT_PC, align 4
  %413 = load i8, ptr %DL, align 1
  %414 = zext i8 %413 to i32
  %415 = load i8, ptr %DL, align 1
  %416 = zext i8 %415 to i32
  %417 = load ptr, ptr %MEMORY, align 4
  %418 = and i32 %416, %414
  %419 = trunc i32 %418 to i8
  %420 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %420, align 1
  %421 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %419)
  %422 = and i8 %421, 1
  %423 = xor i8 %422, 1
  %424 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %423, ptr %424, align 1
  %425 = and i32 %418, 255
  %426 = icmp eq i8 %419, 0
  %427 = and i32 %414, 255
  %428 = and i32 %416, 255
  %429 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %426, i32 noundef %427, i32 noundef %428, i32 noundef %425) #3
  %430 = zext i1 %429 to i8
  %431 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %430, ptr %431, align 1
  %432 = icmp slt i8 %419, 0
  %433 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %432, i32 noundef %427, i32 noundef %428, i32 noundef %425) #3
  %434 = zext i1 %433 to i8
  %435 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %434, ptr %435, align 1
  %436 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %436, align 1
  %437 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %437, align 1
  %438 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %438, ptr %437, align 1
  store ptr %417, ptr %MEMORY, align 4
  br label %439

439:                                              ; preds = %410
  %440 = load i32, ptr %NEXT_PC, align 4
  store i32 %440, ptr %PC, align 4
  %441 = add i32 %440, 2
  store i32 %441, ptr %NEXT_PC, align 4
  %442 = load i32, ptr %NEXT_PC, align 4
  %443 = add i32 %442, 18
  %444 = load i32, ptr %NEXT_PC, align 4
  %445 = load ptr, ptr %MEMORY, align 4
  %446 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %447 = load i8, ptr %446, align 1
  %448 = icmp ne i8 %447, 0
  %449 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %448) #4
  %450 = zext i1 %449 to i8
  store i8 %450, ptr %BRANCH_TAKEN, align 1
  %451 = select i1 %449, i32 %443, i32 %444
  store i32 %451, ptr %NEXT_PC, align 4
  store ptr %445, ptr %MEMORY, align 4
  %452 = load i8, ptr %BRANCH_TAKEN, align 1
  %453 = icmp eq i8 %452, 1
  br i1 %453, label %454, label %478

454:                                              ; preds = %649, %439
  %455 = load i32, ptr %NEXT_PC, align 4
  store i32 %455, ptr %PC, align 4
  %456 = add i32 %455, 2
  store i32 %456, ptr %NEXT_PC, align 4
  %457 = load i32, ptr %EAX, align 4
  %458 = load i32, ptr %EAX, align 4
  %459 = load ptr, ptr %MEMORY, align 4
  %460 = xor i32 %458, %457
  store i32 %460, ptr %EAX, align 4
  %461 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %461, align 1
  %462 = trunc i32 %460 to i8
  %463 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %462)
  %464 = and i8 %463, 1
  %465 = xor i8 %464, 1
  %466 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %465, ptr %466, align 1
  %467 = icmp eq i32 %457, %458
  %468 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %467, i32 noundef %457, i32 noundef %458, i32 noundef %460) #3
  %469 = zext i1 %468 to i8
  %470 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %469, ptr %470, align 1
  %471 = icmp slt i32 %460, 0
  %472 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %471, i32 noundef %457, i32 noundef %458, i32 noundef %460) #3
  %473 = zext i1 %472 to i8
  %474 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %473, ptr %474, align 1
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %475, align 1
  %476 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %476, align 1
  %477 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %477, ptr %476, align 1
  store ptr %459, ptr %MEMORY, align 4
  br label %664

478:                                              ; preds = %439
  %479 = load i32, ptr %NEXT_PC, align 4
  store i32 %479, ptr %PC, align 4
  %480 = add i32 %479, 3
  store i32 %480, ptr %NEXT_PC, align 4
  %481 = load i32, ptr %EAX, align 4
  %482 = load i32, ptr %DSBASE, align 4
  %483 = add i32 %481, 1
  %484 = add i32 %483, %482
  %485 = load ptr, ptr %MEMORY, align 4
  %486 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %485, i32 noundef %484) #3
  store i8 %486, ptr %DL, align 1
  store ptr %485, ptr %MEMORY, align 4
  br label %487

487:                                              ; preds = %478
  %488 = load i32, ptr %NEXT_PC, align 4
  store i32 %488, ptr %PC, align 4
  %489 = add i32 %488, 3
  store i32 %489, ptr %NEXT_PC, align 4
  %490 = load i8, ptr %DL, align 1
  %491 = zext i8 %490 to i32
  %492 = load i32, ptr %ECX, align 4
  %493 = load i32, ptr %DSBASE, align 4
  %494 = add i32 %492, 1
  %495 = add i32 %494, %493
  %496 = load ptr, ptr %MEMORY, align 4
  %497 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %496, i32 noundef %495) #3
  %498 = sub i8 %490, %497
  %499 = and i32 %491, 255
  %500 = zext i8 %497 to i32
  %501 = icmp ugt i8 %497, %490
  %502 = zext i8 %498 to i32
  %503 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %501, i32 noundef %499, i32 noundef %500, i32 noundef %502) #3
  %504 = zext i1 %503 to i8
  %505 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %504, ptr %505, align 1
  %506 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %498)
  %507 = and i8 %506, 1
  %508 = xor i8 %507, 1
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %508, ptr %509, align 1
  %510 = xor i8 %498, %490
  %511 = xor i8 %510, %497
  %512 = lshr i8 %511, 4
  %513 = and i8 %512, 1
  %514 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %513, ptr %514, align 1
  %515 = icmp eq i8 %497, %490
  %516 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %515, i32 noundef %499, i32 noundef %500, i32 noundef %502) #3
  %517 = zext i1 %516 to i8
  %518 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %517, ptr %518, align 1
  %519 = icmp slt i8 %498, 0
  %520 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %519, i32 noundef %499, i32 noundef %500, i32 noundef %502) #3
  %521 = zext i1 %520 to i8
  %522 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %521, ptr %522, align 1
  %523 = xor i8 %497, %490
  %524 = lshr i8 %523, 7
  %525 = lshr i8 %510, 7
  %526 = add nuw nsw i8 %525, %524
  %527 = icmp eq i8 %526, 2
  %528 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %527, i32 noundef %499, i32 noundef %500, i32 noundef %502) #3
  %529 = zext i1 %528 to i8
  %530 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %529, ptr %530, align 1
  store ptr %496, ptr %MEMORY, align 4
  br label %531

531:                                              ; preds = %487
  %532 = load i32, ptr %NEXT_PC, align 4
  store i32 %532, ptr %PC, align 4
  %533 = add i32 %532, 2
  store i32 %533, ptr %NEXT_PC, align 4
  %534 = load i32, ptr %NEXT_PC, align 4
  %535 = add i32 %534, 14
  %536 = load i32, ptr %NEXT_PC, align 4
  %537 = load ptr, ptr %MEMORY, align 4
  %538 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %539 = load i8, ptr %538, align 1
  %540 = icmp eq i8 %539, 0
  %541 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %540) #4
  %542 = zext i1 %541 to i8
  store i8 %542, ptr %BRANCH_TAKEN, align 1
  %543 = select i1 %541, i32 %535, i32 %536
  store i32 %543, ptr %NEXT_PC, align 4
  store ptr %537, ptr %MEMORY, align 4
  %544 = load i8, ptr %BRANCH_TAKEN, align 1
  %545 = icmp eq i8 %544, 1
  br i1 %545, label %365, label %546

546:                                              ; preds = %531
  %547 = load i32, ptr %NEXT_PC, align 4
  store i32 %547, ptr %PC, align 4
  %548 = add i32 %547, 3
  store i32 %548, ptr %NEXT_PC, align 4
  %549 = load i32, ptr %EAX, align 4
  %550 = load ptr, ptr %MEMORY, align 4
  %551 = add i32 2, %549
  store i32 %551, ptr %EAX, align 4
  %552 = icmp ult i32 %551, %549
  %553 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %552, i32 noundef %549, i32 noundef 2, i32 noundef %551) #3
  %554 = zext i1 %553 to i8
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %554, ptr %555, align 1
  %556 = trunc i32 %551 to i8
  %557 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %556)
  %558 = and i8 %557, 1
  %559 = xor i8 %558, 1
  %560 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %559, ptr %560, align 1
  %561 = xor i32 %551, %549
  %562 = xor i32 %561, 2
  %563 = trunc i32 %562 to i8
  %564 = lshr i8 %563, 4
  %565 = and i8 %564, 1
  %566 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %565, ptr %566, align 1
  %567 = icmp eq i32 %551, 0
  %568 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %567, i32 noundef %549, i32 noundef 2, i32 noundef %551) #3
  %569 = zext i1 %568 to i8
  %570 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %569, ptr %570, align 1
  %571 = icmp slt i32 %551, 0
  %572 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %571, i32 noundef %549, i32 noundef 2, i32 noundef %551) #3
  %573 = zext i1 %572 to i8
  %574 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %573, ptr %574, align 1
  %575 = lshr i32 %561, 31
  %576 = xor i32 %551, 2
  %577 = lshr i32 %576, 31
  %578 = add nuw nsw i32 %575, %577
  %579 = icmp eq i32 %578, 2
  %580 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %579, i32 noundef %549, i32 noundef 2, i32 noundef %551) #3
  %581 = zext i1 %580 to i8
  %582 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %581, ptr %582, align 1
  store ptr %550, ptr %MEMORY, align 4
  br label %583

583:                                              ; preds = %546
  %584 = load i32, ptr %NEXT_PC, align 4
  store i32 %584, ptr %PC, align 4
  %585 = add i32 %584, 3
  store i32 %585, ptr %NEXT_PC, align 4
  %586 = load i32, ptr %ECX, align 4
  %587 = load ptr, ptr %MEMORY, align 4
  %588 = add i32 2, %586
  store i32 %588, ptr %ECX, align 4
  %589 = icmp ult i32 %588, %586
  %590 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %589, i32 noundef %586, i32 noundef 2, i32 noundef %588) #3
  %591 = zext i1 %590 to i8
  %592 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %591, ptr %592, align 1
  %593 = trunc i32 %588 to i8
  %594 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %593)
  %595 = and i8 %594, 1
  %596 = xor i8 %595, 1
  %597 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %596, ptr %597, align 1
  %598 = xor i32 %588, %586
  %599 = xor i32 %598, 2
  %600 = trunc i32 %599 to i8
  %601 = lshr i8 %600, 4
  %602 = and i8 %601, 1
  %603 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %602, ptr %603, align 1
  %604 = icmp eq i32 %588, 0
  %605 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %604, i32 noundef %586, i32 noundef 2, i32 noundef %588) #3
  %606 = zext i1 %605 to i8
  %607 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %606, ptr %607, align 1
  %608 = icmp slt i32 %588, 0
  %609 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %608, i32 noundef %586, i32 noundef 2, i32 noundef %588) #3
  %610 = zext i1 %609 to i8
  %611 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %610, ptr %611, align 1
  %612 = lshr i32 %598, 31
  %613 = xor i32 %588, 2
  %614 = lshr i32 %613, 31
  %615 = add nuw nsw i32 %612, %614
  %616 = icmp eq i32 %615, 2
  %617 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %616, i32 noundef %586, i32 noundef 2, i32 noundef %588) #3
  %618 = zext i1 %617 to i8
  %619 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %618, ptr %619, align 1
  store ptr %587, ptr %MEMORY, align 4
  br label %620

620:                                              ; preds = %583
  %621 = load i32, ptr %NEXT_PC, align 4
  store i32 %621, ptr %PC, align 4
  %622 = add i32 %621, 2
  store i32 %622, ptr %NEXT_PC, align 4
  %623 = load i8, ptr %DL, align 1
  %624 = zext i8 %623 to i32
  %625 = load i8, ptr %DL, align 1
  %626 = zext i8 %625 to i32
  %627 = load ptr, ptr %MEMORY, align 4
  %628 = and i32 %626, %624
  %629 = trunc i32 %628 to i8
  %630 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %630, align 1
  %631 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %629)
  %632 = and i8 %631, 1
  %633 = xor i8 %632, 1
  %634 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %633, ptr %634, align 1
  %635 = and i32 %628, 255
  %636 = icmp eq i8 %629, 0
  %637 = and i32 %624, 255
  %638 = and i32 %626, 255
  %639 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %636, i32 noundef %637, i32 noundef %638, i32 noundef %635) #3
  %640 = zext i1 %639 to i8
  %641 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %640, ptr %641, align 1
  %642 = icmp slt i8 %629, 0
  %643 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %642, i32 noundef %637, i32 noundef %638, i32 noundef %635) #3
  %644 = zext i1 %643 to i8
  %645 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %644, ptr %645, align 1
  %646 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %646, align 1
  %647 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %647, align 1
  %648 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %648, ptr %647, align 1
  store ptr %627, ptr %MEMORY, align 4
  br label %649

649:                                              ; preds = %620
  %650 = load i32, ptr %NEXT_PC, align 4
  store i32 %650, ptr %PC, align 4
  %651 = add i32 %650, 2
  store i32 %651, ptr %NEXT_PC, align 4
  %652 = load i32, ptr %NEXT_PC, align 4
  %653 = sub i32 %652, 28
  %654 = load i32, ptr %NEXT_PC, align 4
  %655 = load ptr, ptr %MEMORY, align 4
  %656 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %657 = load i8, ptr %656, align 1
  %658 = icmp eq i8 %657, 0
  %659 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %658) #4
  %660 = zext i1 %659 to i8
  store i8 %660, ptr %BRANCH_TAKEN, align 1
  %661 = select i1 %659, i32 %653, i32 %654
  store i32 %661, ptr %NEXT_PC, align 4
  store ptr %655, ptr %MEMORY, align 4
  %662 = load i8, ptr %BRANCH_TAKEN, align 1
  %663 = icmp eq i8 %662, 1
  br i1 %663, label %284, label %454

664:                                              ; preds = %454
  %665 = load i32, ptr %NEXT_PC, align 4
  store i32 %665, ptr %PC, align 4
  %666 = add i32 %665, 2
  store i32 %666, ptr %NEXT_PC, align 4
  %667 = load i32, ptr %NEXT_PC, align 4
  %668 = add i32 %667, 5
  %669 = load ptr, ptr %MEMORY, align 4
  %670 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %668, ptr %670, align 8
  store i32 %668, ptr %NEXT_PC, align 4
  store ptr %669, ptr %MEMORY, align 4
  br label %671

671:                                              ; preds = %695, %664
  %672 = load i32, ptr %NEXT_PC, align 4
  store i32 %672, ptr %PC, align 4
  %673 = add i32 %672, 2
  store i32 %673, ptr %NEXT_PC, align 4
  %674 = load i32, ptr %EAX, align 4
  %675 = load i32, ptr %EAX, align 4
  %676 = load ptr, ptr %MEMORY, align 4
  %677 = and i32 %675, %674
  %678 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %678, align 1
  %679 = trunc i32 %677 to i8
  %680 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %679)
  %681 = and i8 %680, 1
  %682 = xor i8 %681, 1
  %683 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %682, ptr %683, align 1
  %684 = icmp eq i32 %677, 0
  %685 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %684, i32 noundef %674, i32 noundef %675, i32 noundef %677) #3
  %686 = zext i1 %685 to i8
  %687 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %686, ptr %687, align 1
  %688 = icmp slt i32 %677, 0
  %689 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %688, i32 noundef %674, i32 noundef %675, i32 noundef %677) #3
  %690 = zext i1 %689 to i8
  %691 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %690, ptr %691, align 1
  %692 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %692, align 1
  %693 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %693, align 1
  %694 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %694, ptr %693, align 1
  store ptr %676, ptr %MEMORY, align 4
  br label %717

695:                                              ; preds = %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %696 = load i32, ptr %NEXT_PC, align 4
  store i32 %696, ptr %PC, align 4
  %697 = add i32 %696, 3
  store i32 %697, ptr %NEXT_PC, align 4
  %698 = load i32, ptr %EAX, align 4
  %699 = load ptr, ptr %MEMORY, align 4
  %700 = or i32 1, %698
  store i32 %700, ptr %EAX, align 4
  %701 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %701, align 1
  %702 = trunc i32 %700 to i8
  %703 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %702)
  %704 = and i8 %703, 1
  %705 = xor i8 %704, 1
  %706 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %705, ptr %706, align 1
  %707 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %698, i32 noundef 1, i32 noundef %700) #3
  %708 = zext i1 %707 to i8
  %709 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %708, ptr %709, align 1
  %710 = icmp slt i32 %700, 0
  %711 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %710, i32 noundef %698, i32 noundef 1, i32 noundef %700) #3
  %712 = zext i1 %711 to i8
  %713 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %712, ptr %713, align 1
  %714 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %714, align 1
  %715 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %715, align 1
  %716 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %716, ptr %715, align 1
  store ptr %699, ptr %MEMORY, align 4
  br label %671

717:                                              ; preds = %671
  %718 = load i32, ptr %NEXT_PC, align 4
  store i32 %718, ptr %PC, align 4
  %719 = add i32 %718, 2
  store i32 %719, ptr %NEXT_PC, align 4
  %720 = load i32, ptr %NEXT_PC, align 4
  %721 = add i32 %720, 41
  %722 = load i32, ptr %NEXT_PC, align 4
  %723 = load ptr, ptr %MEMORY, align 4
  %724 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %725 = load i8, ptr %724, align 1
  %726 = icmp ne i8 %725, 0
  %727 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %726) #4
  %728 = zext i1 %727 to i8
  store i8 %728, ptr %BRANCH_TAKEN, align 1
  %729 = select i1 %727, i32 %721, i32 %722
  store i32 %729, ptr %NEXT_PC, align 4
  store ptr %723, ptr %MEMORY, align 4
  %730 = load i8, ptr %BRANCH_TAKEN, align 1
  %731 = icmp eq i8 %730, 1
  br i1 %731, label %732, label %741

732:                                              ; preds = %717
  %733 = load i32, ptr %NEXT_PC, align 4
  store i32 %733, ptr %PC, align 4
  %734 = add i32 %733, 3
  store i32 %734, ptr %NEXT_PC, align 4
  %735 = load i32, ptr %EBP, align 4
  %736 = load i32, ptr %SSBASE, align 4
  %737 = sub i32 %735, 4
  %738 = add i32 %737, %736
  %739 = load ptr, ptr %MEMORY, align 4
  %740 = call noundef i32 @__remill_read_memory_32(ptr noundef %739, i32 noundef %738) #3
  store i32 %740, ptr %ECX, align 4
  store ptr %739, ptr %MEMORY, align 4
  br label %1043

741:                                              ; preds = %717
  %742 = load i32, ptr %NEXT_PC, align 4
  store i32 %742, ptr %PC, align 4
  %743 = add i32 %742, 3
  store i32 %743, ptr %NEXT_PC, align 4
  %744 = load i32, ptr %EBP, align 4
  %745 = load i32, ptr %SSBASE, align 4
  %746 = add i32 %744, 8
  %747 = add i32 %746, %745
  %748 = load ptr, ptr %MEMORY, align 4
  %749 = call noundef i32 @__remill_read_memory_32(ptr noundef %748, i32 noundef %747) #3
  store i32 %749, ptr %ECX, align 4
  store ptr %748, ptr %MEMORY, align 4
  br label %750

750:                                              ; preds = %741
  %751 = load i32, ptr %NEXT_PC, align 4
  store i32 %751, ptr %PC, align 4
  %752 = add i32 %751, 1
  store i32 %752, ptr %NEXT_PC, align 4
  %753 = load i32, ptr %EDI, align 4
  %754 = load ptr, ptr %MEMORY, align 4
  %755 = add i32 %753, 1
  store i32 %755, ptr %EDI, align 4
  %756 = trunc i32 %755 to i8
  %757 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %756)
  %758 = and i8 %757, 1
  %759 = xor i8 %758, 1
  %760 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %759, ptr %760, align 1
  %761 = xor i32 %755, %753
  %762 = trunc i32 %761 to i8
  %763 = lshr i8 %762, 4
  %764 = and i8 %763, 1
  %765 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %764, ptr %765, align 1
  %766 = icmp eq i32 %755, 0
  %767 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %766, i32 noundef %753, i32 noundef 1, i32 noundef %755) #3
  %768 = zext i1 %767 to i8
  %769 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %768, ptr %769, align 1
  %770 = icmp slt i32 %755, 0
  %771 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %770, i32 noundef %753, i32 noundef 1, i32 noundef %755) #3
  %772 = zext i1 %771 to i8
  %773 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %772, ptr %773, align 1
  %774 = lshr i32 %761, 31
  %775 = lshr i32 %755, 31
  %776 = add nuw nsw i32 %774, %775
  %777 = icmp eq i32 %776, 2
  %778 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %777, i32 noundef %753, i32 noundef 1, i32 noundef %755) #3
  %779 = zext i1 %778 to i8
  %780 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %779, ptr %780, align 1
  store ptr %754, ptr %MEMORY, align 4
  br label %781

781:                                              ; preds = %750
  %782 = load i32, ptr %NEXT_PC, align 4
  store i32 %782, ptr %PC, align 4
  %783 = add i32 %782, 6
  store i32 %783, ptr %NEXT_PC, align 4
  %784 = load i32, ptr %ESI, align 4
  %785 = load ptr, ptr %MEMORY, align 4
  %786 = add i32 316, %784
  store i32 %786, ptr %ESI, align 4
  %787 = icmp ult i32 %786, %784
  %788 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %787, i32 noundef %784, i32 noundef 316, i32 noundef %786) #3
  %789 = zext i1 %788 to i8
  %790 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %789, ptr %790, align 1
  %791 = trunc i32 %786 to i8
  %792 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %791)
  %793 = and i8 %792, 1
  %794 = xor i8 %793, 1
  %795 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %794, ptr %795, align 1
  %796 = xor i32 %786, %784
  %797 = xor i32 %796, 316
  %798 = trunc i32 %797 to i8
  %799 = lshr i8 %798, 4
  %800 = and i8 %799, 1
  %801 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %800, ptr %801, align 1
  %802 = icmp eq i32 %786, 0
  %803 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %802, i32 noundef %784, i32 noundef 316, i32 noundef %786) #3
  %804 = zext i1 %803 to i8
  %805 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %804, ptr %805, align 1
  %806 = icmp slt i32 %786, 0
  %807 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %806, i32 noundef %784, i32 noundef 316, i32 noundef %786) #3
  %808 = zext i1 %807 to i8
  %809 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %808, ptr %809, align 1
  %810 = lshr i32 %796, 31
  %811 = xor i32 %786, 316
  %812 = lshr i32 %811, 31
  %813 = add nuw nsw i32 %810, %812
  %814 = icmp eq i32 %813, 2
  %815 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %814, i32 noundef %784, i32 noundef 316, i32 noundef %786) #3
  %816 = zext i1 %815 to i8
  %817 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %816, ptr %817, align 1
  store ptr %785, ptr %MEMORY, align 4
  br label %818

818:                                              ; preds = %781
  %819 = load i32, ptr %NEXT_PC, align 4
  store i32 %819, ptr %PC, align 4
  %820 = add i32 %819, 2
  store i32 %820, ptr %NEXT_PC, align 4
  %821 = load i32, ptr %EDI, align 4
  %822 = load i32, ptr %EBX, align 4
  %823 = load ptr, ptr %MEMORY, align 4
  %824 = sub i32 %821, %822
  %825 = icmp ult i32 %821, %822
  %826 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %825, i32 noundef %821, i32 noundef %822, i32 noundef %824) #3
  %827 = zext i1 %826 to i8
  %828 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %827, ptr %828, align 1
  %829 = trunc i32 %824 to i8
  %830 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %829)
  %831 = and i8 %830, 1
  %832 = xor i8 %831, 1
  %833 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %832, ptr %833, align 1
  %834 = xor i32 %824, %821
  %835 = xor i32 %834, %822
  %836 = trunc i32 %835 to i8
  %837 = lshr i8 %836, 4
  %838 = and i8 %837, 1
  %839 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %838, ptr %839, align 1
  %840 = icmp eq i32 %821, %822
  %841 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %840, i32 noundef %821, i32 noundef %822, i32 noundef %824) #3
  %842 = zext i1 %841 to i8
  %843 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %842, ptr %843, align 1
  %844 = icmp slt i32 %824, 0
  %845 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %844, i32 noundef %821, i32 noundef %822, i32 noundef %824) #3
  %846 = zext i1 %845 to i8
  %847 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %846, ptr %847, align 1
  %848 = xor i32 %822, %821
  %849 = lshr i32 %848, 31
  %850 = lshr i32 %834, 31
  %851 = add nuw nsw i32 %850, %849
  %852 = icmp eq i32 %851, 2
  %853 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %852, i32 noundef %821, i32 noundef %822, i32 noundef %824) #3
  %854 = zext i1 %853 to i8
  %855 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %854, ptr %855, align 1
  store ptr %823, ptr %MEMORY, align 4
  br label %856

856:                                              ; preds = %818
  %857 = load i32, ptr %NEXT_PC, align 4
  store i32 %857, ptr %PC, align 4
  %858 = add i32 %857, 2
  store i32 %858, ptr %NEXT_PC, align 4
  %859 = load i32, ptr %NEXT_PC, align 4
  %860 = sub i32 %859, 69
  %861 = load i32, ptr %NEXT_PC, align 4
  %862 = load ptr, ptr %MEMORY, align 4
  %863 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %864 = load i8, ptr %863, align 1
  %865 = icmp ne i8 %864, 0
  %866 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %865) #4
  %867 = zext i1 %866 to i8
  store i8 %867, ptr %BRANCH_TAKEN, align 1
  %868 = select i1 %866, i32 %860, i32 %861
  store i32 %868, ptr %NEXT_PC, align 4
  store ptr %862, ptr %MEMORY, align 4
  %869 = load i8, ptr %BRANCH_TAKEN, align 1
  %870 = icmp eq i8 %869, 1
  br i1 %870, label %223, label %187

871:                                              ; preds = %187
  %872 = load i32, ptr %NEXT_PC, align 4
  store i32 %872, ptr %PC, align 4
  %873 = add i32 %872, 5
  store i32 %873, ptr %NEXT_PC, align 4
  %874 = load ptr, ptr %MEMORY, align 4
  %875 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %876 = load i32, ptr %875, align 8
  %877 = add i32 %876, -4
  %878 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %879 = load i32, ptr %878, align 8
  %880 = add i32 %877, %879
  %881 = call noundef ptr @__remill_write_memory_32(ptr noundef %874, i32 noundef %880, i32 noundef 11785844) #3
  store i32 %877, ptr %875, align 8
  store ptr %881, ptr %MEMORY, align 4
  br label %882

882:                                              ; preds = %871
  %883 = load i32, ptr %NEXT_PC, align 4
  store i32 %883, ptr %PC, align 4
  %884 = add i32 %883, 2
  store i32 %884, ptr %NEXT_PC, align 4
  %885 = load ptr, ptr %MEMORY, align 4
  %886 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %887 = load i32, ptr %886, align 8
  %888 = add i32 %887, -4
  %889 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %890 = load i32, ptr %889, align 8
  %891 = add i32 %888, %890
  %892 = call noundef ptr @__remill_write_memory_32(ptr noundef %885, i32 noundef %891, i32 noundef 1) #3
  store i32 %888, ptr %886, align 8
  store ptr %892, ptr %MEMORY, align 4
  br label %893

893:                                              ; preds = %882
  %894 = load i32, ptr %NEXT_PC, align 4
  store i32 %894, ptr %PC, align 4
  %895 = add i32 %894, 5
  store i32 %895, ptr %NEXT_PC, align 4
  %896 = load i32, ptr %NEXT_PC, align 4
  %897 = add i32 %896, 6419228
  %898 = load i32, ptr %NEXT_PC, align 4
  %899 = load ptr, ptr %MEMORY, align 4
  %900 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %901 = load i32, ptr %900, align 8
  %902 = add i32 %901, -4
  %903 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %904 = load i32, ptr %903, align 8
  %905 = add i32 %902, %904
  %906 = call noundef ptr @__remill_write_memory_32(ptr noundef %899, i32 noundef %905, i32 noundef %898) #3
  store i32 %902, ptr %900, align 8
  %907 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %897, ptr %907, align 8
  store i32 %897, ptr %NEXT_PC, align 4
  store i32 %898, ptr %RETURN_PC, align 4
  store ptr %906, ptr %MEMORY, align 4
  %908 = load ptr, ptr %MEMORY, align 4
  %909 = load i32, ptr %PC, align 4
  %910 = call ptr @sub_a2ac20(ptr %state, i32 %909, ptr %908)
  %911 = load i32, ptr %RETURN_PC, align 4
  store i32 %911, ptr %NEXT_PC, align 4
  br label %912

912:                                              ; preds = %893
  %913 = load i32, ptr %NEXT_PC, align 4
  store i32 %913, ptr %PC, align 4
  %914 = add i32 %913, 3
  store i32 %914, ptr %NEXT_PC, align 4
  %915 = load i32, ptr %ESP, align 4
  %916 = load ptr, ptr %MEMORY, align 4
  %917 = add i32 12, %915
  store i32 %917, ptr %ESP, align 4
  %918 = icmp ult i32 %917, %915
  %919 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %918, i32 noundef %915, i32 noundef 12, i32 noundef %917) #3
  %920 = zext i1 %919 to i8
  %921 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %920, ptr %921, align 1
  %922 = trunc i32 %917 to i8
  %923 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %922)
  %924 = and i8 %923, 1
  %925 = xor i8 %924, 1
  %926 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %925, ptr %926, align 1
  %927 = xor i32 %917, %915
  %928 = xor i32 %927, 12
  %929 = trunc i32 %928 to i8
  %930 = lshr i8 %929, 4
  %931 = and i8 %930, 1
  %932 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %931, ptr %932, align 1
  %933 = icmp eq i32 %917, 0
  %934 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %933, i32 noundef %915, i32 noundef 12, i32 noundef %917) #3
  %935 = zext i1 %934 to i8
  %936 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %935, ptr %936, align 1
  %937 = icmp slt i32 %917, 0
  %938 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %937, i32 noundef %915, i32 noundef 12, i32 noundef %917) #3
  %939 = zext i1 %938 to i8
  %940 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %939, ptr %940, align 1
  %941 = lshr i32 %927, 31
  %942 = xor i32 %917, 12
  %943 = lshr i32 %942, 31
  %944 = add nuw nsw i32 %941, %943
  %945 = icmp eq i32 %944, 2
  %946 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %945, i32 noundef %915, i32 noundef 12, i32 noundef %917) #3
  %947 = zext i1 %946 to i8
  %948 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %947, ptr %948, align 1
  store ptr %916, ptr %MEMORY, align 4
  br label %949

949:                                              ; preds = %912
  %950 = load i32, ptr %NEXT_PC, align 4
  store i32 %950, ptr %PC, align 4
  %951 = add i32 %950, 2
  store i32 %951, ptr %NEXT_PC, align 4
  %952 = load i8, ptr %AL, align 1
  %953 = zext i8 %952 to i32
  %954 = load i8, ptr %AL, align 1
  %955 = zext i8 %954 to i32
  %956 = load ptr, ptr %MEMORY, align 4
  %957 = xor i8 %954, %952
  store i8 %957, ptr %AL, align 1
  %958 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %958, align 1
  %959 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %957)
  %960 = and i8 %959, 1
  %961 = xor i8 %960, 1
  %962 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %961, ptr %962, align 1
  %963 = zext i8 %957 to i32
  %964 = icmp eq i8 %952, %954
  %965 = and i32 %953, 255
  %966 = and i32 %955, 255
  %967 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %964, i32 noundef %965, i32 noundef %966, i32 noundef %963) #3
  %968 = zext i1 %967 to i8
  %969 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %968, ptr %969, align 1
  %970 = icmp slt i8 %957, 0
  %971 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %970, i32 noundef %965, i32 noundef %966, i32 noundef %963) #3
  %972 = zext i1 %971 to i8
  %973 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %972, ptr %973, align 1
  %974 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %974, align 1
  %975 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %975, align 1
  %976 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %976, ptr %975, align 1
  store ptr %956, ptr %MEMORY, align 4
  br label %977

977:                                              ; preds = %949
  %978 = load i32, ptr %NEXT_PC, align 4
  store i32 %978, ptr %PC, align 4
  %979 = add i32 %978, 1
  store i32 %979, ptr %NEXT_PC, align 4
  %980 = load ptr, ptr %MEMORY, align 4
  %981 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %982 = load i32, ptr %981, align 8
  %983 = add i32 %982, 4
  store i32 %983, ptr %981, align 8
  %984 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %985 = load i32, ptr %984, align 8
  %986 = add i32 %985, %982
  %987 = call noundef i32 @__remill_read_memory_32(ptr noundef %980, i32 noundef %986) #3
  store i32 %987, ptr %EDI, align 4
  store ptr %980, ptr %MEMORY, align 4
  br label %988

988:                                              ; preds = %977
  %989 = load i32, ptr %NEXT_PC, align 4
  store i32 %989, ptr %PC, align 4
  %990 = add i32 %989, 1
  store i32 %990, ptr %NEXT_PC, align 4
  %991 = load ptr, ptr %MEMORY, align 4
  %992 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %993 = load i32, ptr %992, align 8
  %994 = add i32 %993, 4
  store i32 %994, ptr %992, align 8
  %995 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %996 = load i32, ptr %995, align 8
  %997 = add i32 %996, %993
  %998 = call noundef i32 @__remill_read_memory_32(ptr noundef %991, i32 noundef %997) #3
  store i32 %998, ptr %ESI, align 4
  store ptr %991, ptr %MEMORY, align 4
  br label %999

999:                                              ; preds = %988
  %1000 = load i32, ptr %NEXT_PC, align 4
  store i32 %1000, ptr %PC, align 4
  %1001 = add i32 %1000, 1
  store i32 %1001, ptr %NEXT_PC, align 4
  %1002 = load ptr, ptr %MEMORY, align 4
  %1003 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1004 = load i32, ptr %1003, align 8
  %1005 = add i32 %1004, 4
  store i32 %1005, ptr %1003, align 8
  %1006 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1007 = load i32, ptr %1006, align 8
  %1008 = add i32 %1007, %1004
  %1009 = call noundef i32 @__remill_read_memory_32(ptr noundef %1002, i32 noundef %1008) #3
  store i32 %1009, ptr %EBX, align 4
  store ptr %1002, ptr %MEMORY, align 4
  br label %1010

1010:                                             ; preds = %999
  %1011 = load i32, ptr %NEXT_PC, align 4
  store i32 %1011, ptr %PC, align 4
  %1012 = add i32 %1011, 2
  store i32 %1012, ptr %NEXT_PC, align 4
  %1013 = load i32, ptr %EBP, align 4
  %1014 = load ptr, ptr %MEMORY, align 4
  store i32 %1013, ptr %ESP, align 4
  store ptr %1014, ptr %MEMORY, align 4
  br label %1015

1015:                                             ; preds = %1010
  %1016 = load i32, ptr %NEXT_PC, align 4
  store i32 %1016, ptr %PC, align 4
  %1017 = add i32 %1016, 1
  store i32 %1017, ptr %NEXT_PC, align 4
  %1018 = load ptr, ptr %MEMORY, align 4
  %1019 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1020 = load i32, ptr %1019, align 8
  %1021 = add i32 %1020, 4
  store i32 %1021, ptr %1019, align 8
  %1022 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1023 = load i32, ptr %1022, align 8
  %1024 = add i32 %1023, %1020
  %1025 = call noundef i32 @__remill_read_memory_32(ptr noundef %1018, i32 noundef %1024) #3
  store i32 %1025, ptr %EBP, align 4
  store ptr %1018, ptr %MEMORY, align 4
  br label %1026

1026:                                             ; preds = %1015
  %1027 = load i32, ptr %NEXT_PC, align 4
  store i32 %1027, ptr %PC, align 4
  %1028 = add i32 %1027, 3
  store i32 %1028, ptr %NEXT_PC, align 4
  %1029 = load ptr, ptr %MEMORY, align 4
  %1030 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1031 = load i32, ptr %1030, align 8
  %1032 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1033 = load i32, ptr %1032, align 8
  %1034 = add i32 %1033, %1031
  %1035 = call noundef i32 @__remill_read_memory_32(ptr noundef %1029, i32 noundef %1034) #3
  %1036 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1035, ptr %1036, align 8
  store i32 %1035, ptr %NEXT_PC, align 4
  %1037 = load i32, ptr %1030, align 8
  %1038 = add i32 12, %1037
  store i32 %1038, ptr %1030, align 8
  store ptr %1029, ptr %MEMORY, align 4
  %1039 = load i32, ptr %NEXT_PC, align 4
  store i32 %1039, ptr %PC, align 4
  %1040 = load ptr, ptr %MEMORY, align 4
  %1041 = load i32, ptr %PC, align 4
  %1042 = tail call ptr @__remill_function_return(ptr %state, i32 %1041, ptr %1040)
  ret ptr %1042

1043:                                             ; preds = %732
  %1044 = load i32, ptr %NEXT_PC, align 4
  store i32 %1044, ptr %PC, align 4
  %1045 = add i32 %1044, 6
  store i32 %1045, ptr %NEXT_PC, align 4
  %1046 = load i32, ptr %EDI, align 4
  %1047 = load ptr, ptr %MEMORY, align 4
  %1048 = sext i32 %1046 to i64
  %1049 = mul nsw i64 316, %1048
  %1050 = trunc i64 %1049 to i32
  store i32 %1050, ptr %EAX, align 4
  %1051 = add nsw i64 %1049, -2147483648
  %1052 = icmp ult i64 %1051, -4294967296
  %1053 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1052, i32 noundef %1046, i32 noundef 316, i64 noundef range(i64 -4611686016279904256, 4611686018427387905) %1049) #3
  %1054 = zext i1 %1053 to i8
  %1055 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1054, ptr %1055, align 1
  %1056 = call zeroext i8 @__remill_undefined_8() #3
  %1057 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1056, ptr %1057, align 1
  %1058 = call zeroext i8 @__remill_undefined_8() #3
  %1059 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1058, ptr %1059, align 1
  %1060 = call zeroext i8 @__remill_undefined_8() #3
  %1061 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1060, ptr %1061, align 1
  %1062 = call zeroext i8 @__remill_undefined_8() #3
  %1063 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1062, ptr %1063, align 1
  %1064 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1054, ptr %1064, align 1
  store ptr %1047, ptr %MEMORY, align 4
  br label %1065

1065:                                             ; preds = %1043
  %1066 = load i32, ptr %NEXT_PC, align 4
  store i32 %1066, ptr %PC, align 4
  %1067 = add i32 %1066, 3
  store i32 %1067, ptr %NEXT_PC, align 4
  %1068 = load i32, ptr %ECX, align 4
  %1069 = load ptr, ptr %MEMORY, align 4
  %1070 = add i32 48, %1068
  store i32 %1070, ptr %ECX, align 4
  %1071 = icmp ult i32 %1070, %1068
  %1072 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1071, i32 noundef %1068, i32 noundef 48, i32 noundef %1070) #3
  %1073 = zext i1 %1072 to i8
  %1074 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1073, ptr %1074, align 1
  %1075 = trunc i32 %1070 to i8
  %1076 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1075)
  %1077 = and i8 %1076, 1
  %1078 = xor i8 %1077, 1
  %1079 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1078, ptr %1079, align 1
  %1080 = xor i32 %1070, %1068
  %1081 = xor i32 %1080, 48
  %1082 = trunc i32 %1081 to i8
  %1083 = lshr i8 %1082, 4
  %1084 = and i8 %1083, 1
  %1085 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1084, ptr %1085, align 1
  %1086 = icmp eq i32 %1070, 0
  %1087 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1086, i32 noundef %1068, i32 noundef 48, i32 noundef %1070) #3
  %1088 = zext i1 %1087 to i8
  %1089 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1088, ptr %1089, align 1
  %1090 = icmp slt i32 %1070, 0
  %1091 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1090, i32 noundef %1068, i32 noundef 48, i32 noundef %1070) #3
  %1092 = zext i1 %1091 to i8
  %1093 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1092, ptr %1093, align 1
  %1094 = lshr i32 %1080, 31
  %1095 = xor i32 %1070, 48
  %1096 = lshr i32 %1095, 31
  %1097 = add nuw nsw i32 %1094, %1096
  %1098 = icmp eq i32 %1097, 2
  %1099 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1098, i32 noundef %1068, i32 noundef 48, i32 noundef %1070) #3
  %1100 = zext i1 %1099 to i8
  %1101 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1100, ptr %1101, align 1
  store ptr %1069, ptr %MEMORY, align 4
  br label %1102

1102:                                             ; preds = %1065
  %1103 = load i32, ptr %NEXT_PC, align 4
  store i32 %1103, ptr %PC, align 4
  %1104 = add i32 %1103, 3
  store i32 %1104, ptr %NEXT_PC, align 4
  %1105 = load i32, ptr %EAX, align 4
  %1106 = load i32, ptr %EBP, align 4
  %1107 = load i32, ptr %SSBASE, align 4
  %1108 = sub i32 %1106, 8
  %1109 = add i32 %1108, %1107
  %1110 = load ptr, ptr %MEMORY, align 4
  %1111 = call noundef i32 @__remill_read_memory_32(ptr noundef %1110, i32 noundef %1109) #3
  %1112 = add i32 %1111, %1105
  store i32 %1112, ptr %EAX, align 4
  %1113 = icmp ult i32 %1112, %1105
  %1114 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1113, i32 noundef %1105, i32 noundef %1111, i32 noundef %1112) #3
  %1115 = zext i1 %1114 to i8
  %1116 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1115, ptr %1116, align 1
  %1117 = trunc i32 %1112 to i8
  %1118 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1117)
  %1119 = and i8 %1118, 1
  %1120 = xor i8 %1119, 1
  %1121 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1120, ptr %1121, align 1
  %1122 = xor i32 %1112, %1105
  %1123 = xor i32 %1122, %1111
  %1124 = trunc i32 %1123 to i8
  %1125 = lshr i8 %1124, 4
  %1126 = and i8 %1125, 1
  %1127 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1126, ptr %1127, align 1
  %1128 = icmp eq i32 %1112, 0
  %1129 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1128, i32 noundef %1105, i32 noundef %1111, i32 noundef %1112) #3
  %1130 = zext i1 %1129 to i8
  %1131 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1130, ptr %1131, align 1
  %1132 = icmp slt i32 %1112, 0
  %1133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1132, i32 noundef %1105, i32 noundef %1111, i32 noundef %1112) #3
  %1134 = zext i1 %1133 to i8
  %1135 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1134, ptr %1135, align 1
  %1136 = lshr i32 %1122, 31
  %1137 = xor i32 %1112, %1111
  %1138 = lshr i32 %1137, 31
  %1139 = add nuw nsw i32 %1136, %1138
  %1140 = icmp eq i32 %1139, 2
  %1141 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1140, i32 noundef %1105, i32 noundef %1111, i32 noundef %1112) #3
  %1142 = zext i1 %1141 to i8
  %1143 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1142, ptr %1143, align 1
  store ptr %1110, ptr %MEMORY, align 4
  br label %1144

1144:                                             ; preds = %1102
  %1145 = load i32, ptr %NEXT_PC, align 4
  store i32 %1145, ptr %PC, align 4
  %1146 = add i32 %1145, 4
  store i32 %1146, ptr %NEXT_PC, align 4
  %1147 = load i32, ptr %EBP, align 4
  %1148 = load i32, ptr %SSBASE, align 4
  %1149 = add i32 %1147, 12
  %1150 = add i32 %1149, %1148
  %1151 = load ptr, ptr %MEMORY, align 4
  %1152 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1151, i32 noundef %1150) #3
  %1153 = zext i8 %1152 to i32
  %1154 = zext i8 %1152 to i32
  %1155 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1153, i32 noundef 0, i32 noundef %1154) #3
  %1156 = zext i1 %1155 to i8
  %1157 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1156, ptr %1157, align 1
  %1158 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1152)
  %1159 = and i8 %1158, 1
  %1160 = xor i8 %1159, 1
  %1161 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1160, ptr %1161, align 1
  %1162 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1162, align 1
  %1163 = icmp eq i8 %1152, 0
  %1164 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1163, i32 noundef %1153, i32 noundef 0, i32 noundef %1154) #3
  %1165 = zext i1 %1164 to i8
  %1166 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1165, ptr %1166, align 1
  %1167 = icmp slt i8 %1152, 0
  %1168 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1167, i32 noundef %1153, i32 noundef 0, i32 noundef %1154) #3
  %1169 = zext i1 %1168 to i8
  %1170 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1169, ptr %1170, align 1
  %1171 = lshr i8 %1152, 7
  %1172 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1153, i32 noundef 0, i32 noundef %1154) #3
  %1173 = zext i1 %1172 to i8
  %1174 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1173, ptr %1174, align 1
  store ptr %1151, ptr %MEMORY, align 4
  br label %1175

1175:                                             ; preds = %1144
  %1176 = load i32, ptr %NEXT_PC, align 4
  store i32 %1176, ptr %PC, align 4
  %1177 = add i32 %1176, 1
  store i32 %1177, ptr %NEXT_PC, align 4
  %1178 = load i32, ptr %EAX, align 4
  %1179 = load ptr, ptr %MEMORY, align 4
  %1180 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1181 = load i32, ptr %1180, align 8
  %1182 = add i32 %1181, -4
  %1183 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1184 = load i32, ptr %1183, align 8
  %1185 = add i32 %1182, %1184
  %1186 = call noundef ptr @__remill_write_memory_32(ptr noundef %1179, i32 noundef %1185, i32 noundef %1178) #3
  store i32 %1182, ptr %1180, align 8
  store ptr %1186, ptr %MEMORY, align 4
  br label %1187

1187:                                             ; preds = %1175
  %1188 = load i32, ptr %NEXT_PC, align 4
  store i32 %1188, ptr %PC, align 4
  %1189 = add i32 %1188, 2
  store i32 %1189, ptr %NEXT_PC, align 4
  %1190 = load i32, ptr %NEXT_PC, align 4
  %1191 = add i32 %1190, 16
  %1192 = load i32, ptr %NEXT_PC, align 4
  %1193 = load ptr, ptr %MEMORY, align 4
  %1194 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1195 = load i8, ptr %1194, align 1
  %1196 = icmp ne i8 %1195, 0
  %1197 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1196) #4
  %1198 = zext i1 %1197 to i8
  store i8 %1198, ptr %BRANCH_TAKEN, align 1
  %1199 = select i1 %1197, i32 %1191, i32 %1192
  store i32 %1199, ptr %NEXT_PC, align 4
  store ptr %1193, ptr %MEMORY, align 4
  %1200 = load i8, ptr %BRANCH_TAKEN, align 1
  %1201 = icmp eq i8 %1200, 1
  br i1 %1201, label %1202, label %1221

1202:                                             ; preds = %1187
  %1203 = load i32, ptr %NEXT_PC, align 4
  store i32 %1203, ptr %PC, align 4
  %1204 = add i32 %1203, 5
  store i32 %1204, ptr %NEXT_PC, align 4
  %1205 = load i32, ptr %NEXT_PC, align 4
  %1206 = sub i32 %1205, 7421
  %1207 = load i32, ptr %NEXT_PC, align 4
  %1208 = load ptr, ptr %MEMORY, align 4
  %1209 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1210 = load i32, ptr %1209, align 8
  %1211 = add i32 %1210, -4
  %1212 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1213 = load i32, ptr %1212, align 8
  %1214 = add i32 %1211, %1213
  %1215 = call noundef ptr @__remill_write_memory_32(ptr noundef %1208, i32 noundef %1214, i32 noundef %1207) #3
  store i32 %1211, ptr %1209, align 8
  %1216 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1206, ptr %1216, align 8
  store i32 %1206, ptr %NEXT_PC, align 4
  store i32 %1207, ptr %RETURN_PC, align 4
  store ptr %1215, ptr %MEMORY, align 4
  %1217 = load ptr, ptr %MEMORY, align 4
  %1218 = load i32, ptr %PC, align 4
  %1219 = call ptr @sub_409c40(ptr %state, i32 %1218, ptr %1217)
  %1220 = load i32, ptr %RETURN_PC, align 4
  store i32 %1220, ptr %NEXT_PC, align 4
  br label %1310

1221:                                             ; preds = %1187
  %1222 = load i32, ptr %NEXT_PC, align 4
  store i32 %1222, ptr %PC, align 4
  %1223 = add i32 %1222, 5
  store i32 %1223, ptr %NEXT_PC, align 4
  %1224 = load i32, ptr %NEXT_PC, align 4
  %1225 = sub i32 %1224, 7757
  %1226 = load i32, ptr %NEXT_PC, align 4
  %1227 = load ptr, ptr %MEMORY, align 4
  %1228 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1229 = load i32, ptr %1228, align 8
  %1230 = add i32 %1229, -4
  %1231 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1232 = load i32, ptr %1231, align 8
  %1233 = add i32 %1230, %1232
  %1234 = call noundef ptr @__remill_write_memory_32(ptr noundef %1227, i32 noundef %1233, i32 noundef %1226) #3
  store i32 %1230, ptr %1228, align 8
  %1235 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1225, ptr %1235, align 8
  store i32 %1225, ptr %NEXT_PC, align 4
  store i32 %1226, ptr %RETURN_PC, align 4
  store ptr %1234, ptr %MEMORY, align 4
  %1236 = load ptr, ptr %MEMORY, align 4
  %1237 = load i32, ptr %PC, align 4
  %1238 = call ptr @sub_409ae0(ptr %state, i32 %1237, ptr %1236)
  %1239 = load i32, ptr %RETURN_PC, align 4
  store i32 %1239, ptr %NEXT_PC, align 4
  br label %1240

1240:                                             ; preds = %1221
  %1241 = load i32, ptr %NEXT_PC, align 4
  store i32 %1241, ptr %PC, align 4
  %1242 = add i32 %1241, 2
  store i32 %1242, ptr %NEXT_PC, align 4
  %1243 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %AL, align 1
  store ptr %1243, ptr %MEMORY, align 4
  br label %1244

1244:                                             ; preds = %1240
  %1245 = load i32, ptr %NEXT_PC, align 4
  store i32 %1245, ptr %PC, align 4
  %1246 = add i32 %1245, 1
  store i32 %1246, ptr %NEXT_PC, align 4
  %1247 = load ptr, ptr %MEMORY, align 4
  %1248 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1249 = load i32, ptr %1248, align 8
  %1250 = add i32 %1249, 4
  store i32 %1250, ptr %1248, align 8
  %1251 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1252 = load i32, ptr %1251, align 8
  %1253 = add i32 %1252, %1249
  %1254 = call noundef i32 @__remill_read_memory_32(ptr noundef %1247, i32 noundef %1253) #3
  store i32 %1254, ptr %EDI, align 4
  store ptr %1247, ptr %MEMORY, align 4
  br label %1255

1255:                                             ; preds = %1244
  %1256 = load i32, ptr %NEXT_PC, align 4
  store i32 %1256, ptr %PC, align 4
  %1257 = add i32 %1256, 1
  store i32 %1257, ptr %NEXT_PC, align 4
  %1258 = load ptr, ptr %MEMORY, align 4
  %1259 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1260 = load i32, ptr %1259, align 8
  %1261 = add i32 %1260, 4
  store i32 %1261, ptr %1259, align 8
  %1262 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1263 = load i32, ptr %1262, align 8
  %1264 = add i32 %1263, %1260
  %1265 = call noundef i32 @__remill_read_memory_32(ptr noundef %1258, i32 noundef %1264) #3
  store i32 %1265, ptr %ESI, align 4
  store ptr %1258, ptr %MEMORY, align 4
  br label %1266

1266:                                             ; preds = %1255
  %1267 = load i32, ptr %NEXT_PC, align 4
  store i32 %1267, ptr %PC, align 4
  %1268 = add i32 %1267, 1
  store i32 %1268, ptr %NEXT_PC, align 4
  %1269 = load ptr, ptr %MEMORY, align 4
  %1270 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1271 = load i32, ptr %1270, align 8
  %1272 = add i32 %1271, 4
  store i32 %1272, ptr %1270, align 8
  %1273 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1274 = load i32, ptr %1273, align 8
  %1275 = add i32 %1274, %1271
  %1276 = call noundef i32 @__remill_read_memory_32(ptr noundef %1269, i32 noundef %1275) #3
  store i32 %1276, ptr %EBX, align 4
  store ptr %1269, ptr %MEMORY, align 4
  br label %1277

1277:                                             ; preds = %1266
  %1278 = load i32, ptr %NEXT_PC, align 4
  store i32 %1278, ptr %PC, align 4
  %1279 = add i32 %1278, 2
  store i32 %1279, ptr %NEXT_PC, align 4
  %1280 = load i32, ptr %EBP, align 4
  %1281 = load ptr, ptr %MEMORY, align 4
  store i32 %1280, ptr %ESP, align 4
  store ptr %1281, ptr %MEMORY, align 4
  br label %1282

1282:                                             ; preds = %1277
  %1283 = load i32, ptr %NEXT_PC, align 4
  store i32 %1283, ptr %PC, align 4
  %1284 = add i32 %1283, 1
  store i32 %1284, ptr %NEXT_PC, align 4
  %1285 = load ptr, ptr %MEMORY, align 4
  %1286 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1287 = load i32, ptr %1286, align 8
  %1288 = add i32 %1287, 4
  store i32 %1288, ptr %1286, align 8
  %1289 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1290 = load i32, ptr %1289, align 8
  %1291 = add i32 %1290, %1287
  %1292 = call noundef i32 @__remill_read_memory_32(ptr noundef %1285, i32 noundef %1291) #3
  store i32 %1292, ptr %EBP, align 4
  store ptr %1285, ptr %MEMORY, align 4
  br label %1293

1293:                                             ; preds = %1282
  %1294 = load i32, ptr %NEXT_PC, align 4
  store i32 %1294, ptr %PC, align 4
  %1295 = add i32 %1294, 3
  store i32 %1295, ptr %NEXT_PC, align 4
  %1296 = load ptr, ptr %MEMORY, align 4
  %1297 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1298 = load i32, ptr %1297, align 8
  %1299 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1300 = load i32, ptr %1299, align 8
  %1301 = add i32 %1300, %1298
  %1302 = call noundef i32 @__remill_read_memory_32(ptr noundef %1296, i32 noundef %1301) #3
  %1303 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1302, ptr %1303, align 8
  store i32 %1302, ptr %NEXT_PC, align 4
  %1304 = load i32, ptr %1297, align 8
  %1305 = add i32 12, %1304
  store i32 %1305, ptr %1297, align 8
  store ptr %1296, ptr %MEMORY, align 4
  %1306 = load i32, ptr %NEXT_PC, align 4
  store i32 %1306, ptr %PC, align 4
  %1307 = load ptr, ptr %MEMORY, align 4
  %1308 = load i32, ptr %PC, align 4
  %1309 = tail call ptr @__remill_function_return(ptr %state, i32 %1308, ptr %1307)
  ret ptr %1309

1310:                                             ; preds = %1202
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
  %1335 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %AL, align 1
  store ptr %1335, ptr %MEMORY, align 4
  br label %1336

1336:                                             ; preds = %1332
  %1337 = load i32, ptr %NEXT_PC, align 4
  store i32 %1337, ptr %PC, align 4
  %1338 = add i32 %1337, 1
  store i32 %1338, ptr %NEXT_PC, align 4
  %1339 = load ptr, ptr %MEMORY, align 4
  %1340 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1341 = load i32, ptr %1340, align 8
  %1342 = add i32 %1341, 4
  store i32 %1342, ptr %1340, align 8
  %1343 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1344 = load i32, ptr %1343, align 8
  %1345 = add i32 %1344, %1341
  %1346 = call noundef i32 @__remill_read_memory_32(ptr noundef %1339, i32 noundef %1345) #3
  store i32 %1346, ptr %EBX, align 4
  store ptr %1339, ptr %MEMORY, align 4
  br label %1347

1347:                                             ; preds = %1336
  %1348 = load i32, ptr %NEXT_PC, align 4
  store i32 %1348, ptr %PC, align 4
  %1349 = add i32 %1348, 2
  store i32 %1349, ptr %NEXT_PC, align 4
  %1350 = load i32, ptr %EBP, align 4
  %1351 = load ptr, ptr %MEMORY, align 4
  store i32 %1350, ptr %ESP, align 4
  store ptr %1351, ptr %MEMORY, align 4
  br label %1352

1352:                                             ; preds = %1347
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
  store i32 %1362, ptr %EBP, align 4
  store ptr %1355, ptr %MEMORY, align 4
  br label %1363

1363:                                             ; preds = %1352
  %1364 = load i32, ptr %NEXT_PC, align 4
  store i32 %1364, ptr %PC, align 4
  %1365 = add i32 %1364, 3
  store i32 %1365, ptr %NEXT_PC, align 4
  %1366 = load ptr, ptr %MEMORY, align 4
  %1367 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1368 = load i32, ptr %1367, align 8
  %1369 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1370 = load i32, ptr %1369, align 8
  %1371 = add i32 %1370, %1368
  %1372 = call noundef i32 @__remill_read_memory_32(ptr noundef %1366, i32 noundef %1371) #3
  %1373 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1372, ptr %1373, align 8
  store i32 %1372, ptr %NEXT_PC, align 4
  %1374 = load i32, ptr %1367, align 8
  %1375 = add i32 12, %1374
  store i32 %1375, ptr %1367, align 8
  store ptr %1366, ptr %MEMORY, align 4
  %1376 = load i32, ptr %NEXT_PC, align 4
  store i32 %1376, ptr %PC, align 4
  %1377 = load ptr, ptr %MEMORY, align 4
  %1378 = load i32, ptr %PC, align 4
  %1379 = tail call ptr @__remill_function_return(ptr %state, i32 %1378, ptr %1377)
  ret ptr %1379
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

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_409c40(ptr noalias, i32, ptr noalias)

declare ptr @sub_409ae0(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
