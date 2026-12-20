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

define ptr @sub_a84770(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %CL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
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
  %69 = add i32 %68, 1
  store i32 %69, ptr %NEXT_PC, align 4
  %70 = load i32, ptr %ESI, align 4
  %71 = load ptr, ptr %MEMORY, align 4
  %72 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %73 = load i32, ptr %72, align 8
  %74 = add i32 %73, -4
  %75 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %76 = load i32, ptr %75, align 8
  %77 = add i32 %74, %76
  %78 = call noundef ptr @__remill_write_memory_32(ptr noundef %71, i32 noundef %77, i32 noundef %70) #3
  store i32 %74, ptr %72, align 8
  store ptr %78, ptr %MEMORY, align 4
  br label %79

79:                                               ; preds = %67
  %80 = load i32, ptr %NEXT_PC, align 4
  store i32 %80, ptr %PC, align 4
  %81 = add i32 %80, 6
  store i32 %81, ptr %NEXT_PC, align 4
  %82 = load i32, ptr %DSBASE, align 4
  %83 = add i32 13254448, %82
  %84 = load ptr, ptr %MEMORY, align 4
  %85 = call noundef i32 @__remill_read_memory_32(ptr noundef %84, i32 noundef %83) #3
  store i32 %85, ptr %ESI, align 4
  store ptr %84, ptr %MEMORY, align 4
  br label %86

86:                                               ; preds = %79
  %87 = load i32, ptr %NEXT_PC, align 4
  store i32 %87, ptr %PC, align 4
  %88 = add i32 %87, 1
  store i32 %88, ptr %NEXT_PC, align 4
  %89 = load i32, ptr %EDI, align 4
  %90 = load ptr, ptr %MEMORY, align 4
  %91 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %92 = load i32, ptr %91, align 8
  %93 = add i32 %92, -4
  %94 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %95 = load i32, ptr %94, align 8
  %96 = add i32 %93, %95
  %97 = call noundef ptr @__remill_write_memory_32(ptr noundef %90, i32 noundef %96, i32 noundef %89) #3
  store i32 %93, ptr %91, align 8
  store ptr %97, ptr %MEMORY, align 4
  br label %98

98:                                               ; preds = %86
  %99 = load i32, ptr %NEXT_PC, align 4
  store i32 %99, ptr %PC, align 4
  %100 = add i32 %99, 3
  store i32 %100, ptr %NEXT_PC, align 4
  %101 = load i32, ptr %ESI, align 4
  %102 = add i32 %101, 48
  %103 = load ptr, ptr %MEMORY, align 4
  store i32 %102, ptr %EDI, align 4
  store ptr %103, ptr %MEMORY, align 4
  br label %104

104:                                              ; preds = %98
  %105 = load i32, ptr %NEXT_PC, align 4
  store i32 %105, ptr %PC, align 4
  %106 = add i32 %105, 2
  store i32 %106, ptr %NEXT_PC, align 4
  %107 = load i32, ptr %ESI, align 4
  %108 = load i32, ptr %ESI, align 4
  %109 = load ptr, ptr %MEMORY, align 4
  %110 = and i32 %108, %107
  %111 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %111, align 1
  %112 = trunc i32 %110 to i8
  %113 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %112)
  %114 = and i8 %113, 1
  %115 = xor i8 %114, 1
  %116 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %115, ptr %116, align 1
  %117 = icmp eq i32 %110, 0
  %118 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %117, i32 noundef %107, i32 noundef %108, i32 noundef %110) #3
  %119 = zext i1 %118 to i8
  %120 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %119, ptr %120, align 1
  %121 = icmp slt i32 %110, 0
  %122 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %121, i32 noundef %107, i32 noundef %108, i32 noundef %110) #3
  %123 = zext i1 %122 to i8
  %124 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %123, ptr %124, align 1
  %125 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %125, align 1
  %126 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %126, align 1
  %127 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %127, ptr %126, align 1
  store ptr %109, ptr %MEMORY, align 4
  br label %128

128:                                              ; preds = %104
  %129 = load i32, ptr %NEXT_PC, align 4
  store i32 %129, ptr %PC, align 4
  %130 = add i32 %129, 2
  store i32 %130, ptr %NEXT_PC, align 4
  %131 = load i32, ptr %NEXT_PC, align 4
  %132 = add i32 %131, 5
  %133 = load i32, ptr %NEXT_PC, align 4
  %134 = load ptr, ptr %MEMORY, align 4
  %135 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %136 = load i8, ptr %135, align 1
  %137 = icmp eq i8 %136, 0
  %138 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %137) #4
  %139 = zext i1 %138 to i8
  store i8 %139, ptr %BRANCH_TAKEN, align 1
  %140 = select i1 %138, i32 %132, i32 %133
  store i32 %140, ptr %NEXT_PC, align 4
  store ptr %134, ptr %MEMORY, align 4
  %141 = load i8, ptr %BRANCH_TAKEN, align 1
  %142 = icmp eq i8 %141, 1
  br i1 %142, label %143, label %150

143:                                              ; preds = %150, %128
  %144 = load i32, ptr %NEXT_PC, align 4
  store i32 %144, ptr %PC, align 4
  %145 = add i32 %144, 3
  store i32 %145, ptr %NEXT_PC, align 4
  %146 = load i8, ptr %CL, align 1
  %147 = zext i8 %146 to i32
  %148 = load ptr, ptr %MEMORY, align 4
  %149 = and i32 %147, 255
  store i32 %149, ptr %EAX, align 4
  store ptr %148, ptr %MEMORY, align 4
  br label %154

150:                                              ; preds = %128
  %151 = load i32, ptr %NEXT_PC, align 4
  store i32 %151, ptr %PC, align 4
  %152 = add i32 %151, 5
  store i32 %152, ptr %NEXT_PC, align 4
  %153 = load ptr, ptr %MEMORY, align 4
  store i32 13260536, ptr %EDI, align 4
  store ptr %153, ptr %MEMORY, align 4
  br label %143

154:                                              ; preds = %143
  %155 = load i32, ptr %NEXT_PC, align 4
  store i32 %155, ptr %PC, align 4
  %156 = add i32 %155, 3
  store i32 %156, ptr %NEXT_PC, align 4
  %157 = load i32, ptr %EAX, align 4
  %158 = load ptr, ptr %MEMORY, align 4
  store i32 %157, ptr %EAX, align 4
  %159 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %157, i32 noundef 0, i32 noundef %157) #3
  %160 = zext i1 %159 to i8
  %161 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %160, ptr %161, align 1
  %162 = trunc i32 %157 to i8
  %163 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %162)
  %164 = and i8 %163, 1
  %165 = xor i8 %164, 1
  %166 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %165, ptr %166, align 1
  %167 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %167, align 1
  %168 = icmp eq i32 %157, 0
  %169 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %168, i32 noundef %157, i32 noundef 0, i32 noundef %157) #3
  %170 = zext i1 %169 to i8
  %171 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %170, ptr %171, align 1
  %172 = icmp slt i32 %157, 0
  %173 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %172, i32 noundef %157, i32 noundef 0, i32 noundef %157) #3
  %174 = zext i1 %173 to i8
  %175 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %174, ptr %175, align 1
  %176 = lshr i32 %157, 31
  %177 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %157, i32 noundef 0, i32 noundef %157) #3
  %178 = zext i1 %177 to i8
  %179 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %178, ptr %179, align 1
  store ptr %158, ptr %MEMORY, align 4
  br label %180

180:                                              ; preds = %154
  %181 = load i32, ptr %NEXT_PC, align 4
  store i32 %181, ptr %PC, align 4
  %182 = add i32 %181, 2
  store i32 %182, ptr %NEXT_PC, align 4
  %183 = load i32, ptr %NEXT_PC, align 4
  %184 = add i32 %183, 73
  %185 = load i32, ptr %NEXT_PC, align 4
  %186 = load ptr, ptr %MEMORY, align 4
  %187 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %188 = load i8, ptr %187, align 1
  %189 = icmp ne i8 %188, 0
  %190 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %189) #4
  %191 = zext i1 %190 to i8
  store i8 %191, ptr %BRANCH_TAKEN, align 1
  %192 = select i1 %190, i32 %184, i32 %185
  store i32 %192, ptr %NEXT_PC, align 4
  store ptr %186, ptr %MEMORY, align 4
  %193 = load i8, ptr %BRANCH_TAKEN, align 1
  %194 = icmp eq i8 %193, 1
  br i1 %194, label %195, label %204

195:                                              ; preds = %180
  %196 = load i32, ptr %NEXT_PC, align 4
  store i32 %196, ptr %PC, align 4
  %197 = add i32 %196, 3
  store i32 %197, ptr %NEXT_PC, align 4
  %198 = load i32, ptr %EBP, align 4
  %199 = load i32, ptr %SSBASE, align 4
  %200 = add i32 %198, 12
  %201 = add i32 %200, %199
  %202 = load ptr, ptr %MEMORY, align 4
  %203 = call noundef i32 @__remill_read_memory_32(ptr noundef %202, i32 noundef %201) #3
  store i32 %203, ptr %ECX, align 4
  store ptr %202, ptr %MEMORY, align 4
  br label %833

204:                                              ; preds = %180
  %205 = load i32, ptr %NEXT_PC, align 4
  store i32 %205, ptr %PC, align 4
  %206 = add i32 %205, 3
  store i32 %206, ptr %NEXT_PC, align 4
  %207 = load i32, ptr %EAX, align 4
  %208 = load ptr, ptr %MEMORY, align 4
  %209 = sub i32 %207, 1
  store i32 %209, ptr %EAX, align 4
  %210 = icmp ult i32 %207, 1
  %211 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %210, i32 noundef %207, i32 noundef 1, i32 noundef %209) #3
  %212 = zext i1 %211 to i8
  %213 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %212, ptr %213, align 1
  %214 = trunc i32 %209 to i8
  %215 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %214)
  %216 = and i8 %215, 1
  %217 = xor i8 %216, 1
  %218 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %217, ptr %218, align 1
  %219 = xor i32 %209, %207
  %220 = xor i32 %219, 1
  %221 = trunc i32 %220 to i8
  %222 = lshr i8 %221, 4
  %223 = and i8 %222, 1
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %223, ptr %224, align 1
  %225 = icmp eq i32 %207, 1
  %226 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %225, i32 noundef %207, i32 noundef 1, i32 noundef %209) #3
  %227 = zext i1 %226 to i8
  %228 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %227, ptr %228, align 1
  %229 = icmp slt i32 %209, 0
  %230 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %229, i32 noundef %207, i32 noundef 1, i32 noundef %209) #3
  %231 = zext i1 %230 to i8
  %232 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %231, ptr %232, align 1
  %233 = xor i32 1, %207
  %234 = lshr i32 %233, 31
  %235 = lshr i32 %219, 31
  %236 = add nuw nsw i32 %235, %234
  %237 = icmp eq i32 %236, 2
  %238 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %237, i32 noundef %207, i32 noundef 1, i32 noundef %209) #3
  %239 = zext i1 %238 to i8
  %240 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %239, ptr %240, align 1
  store ptr %208, ptr %MEMORY, align 4
  br label %241

241:                                              ; preds = %204
  %242 = load i32, ptr %NEXT_PC, align 4
  store i32 %242, ptr %PC, align 4
  %243 = add i32 %242, 2
  store i32 %243, ptr %NEXT_PC, align 4
  %244 = load i32, ptr %NEXT_PC, align 4
  %245 = add i32 %244, 30
  %246 = load i32, ptr %NEXT_PC, align 4
  %247 = load ptr, ptr %MEMORY, align 4
  %248 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %249 = load i8, ptr %248, align 1
  %250 = icmp ne i8 %249, 0
  %251 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %250) #4
  %252 = zext i1 %251 to i8
  store i8 %252, ptr %BRANCH_TAKEN, align 1
  %253 = select i1 %251, i32 %245, i32 %246
  store i32 %253, ptr %NEXT_PC, align 4
  store ptr %247, ptr %MEMORY, align 4
  %254 = load i8, ptr %BRANCH_TAKEN, align 1
  %255 = icmp eq i8 %254, 1
  br i1 %255, label %256, label %265

256:                                              ; preds = %241
  %257 = load i32, ptr %NEXT_PC, align 4
  store i32 %257, ptr %PC, align 4
  %258 = add i32 %257, 3
  store i32 %258, ptr %NEXT_PC, align 4
  %259 = load i32, ptr %EBP, align 4
  %260 = load i32, ptr %SSBASE, align 4
  %261 = add i32 %259, 16
  %262 = add i32 %261, %260
  %263 = load ptr, ptr %MEMORY, align 4
  %264 = call noundef i32 @__remill_read_memory_32(ptr noundef %263, i32 noundef %262) #3
  store i32 %264, ptr %EAX, align 4
  store ptr %263, ptr %MEMORY, align 4
  br label %522

265:                                              ; preds = %241
  %266 = load i32, ptr %NEXT_PC, align 4
  store i32 %266, ptr %PC, align 4
  %267 = add i32 %266, 3
  store i32 %267, ptr %NEXT_PC, align 4
  %268 = load i32, ptr %EAX, align 4
  %269 = load ptr, ptr %MEMORY, align 4
  %270 = sub i32 %268, 1
  store i32 %270, ptr %EAX, align 4
  %271 = icmp ult i32 %268, 1
  %272 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %271, i32 noundef %268, i32 noundef 1, i32 noundef %270) #3
  %273 = zext i1 %272 to i8
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %273, ptr %274, align 1
  %275 = trunc i32 %270 to i8
  %276 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %275)
  %277 = and i8 %276, 1
  %278 = xor i8 %277, 1
  %279 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %278, ptr %279, align 1
  %280 = xor i32 %270, %268
  %281 = xor i32 %280, 1
  %282 = trunc i32 %281 to i8
  %283 = lshr i8 %282, 4
  %284 = and i8 %283, 1
  %285 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %284, ptr %285, align 1
  %286 = icmp eq i32 %268, 1
  %287 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %286, i32 noundef %268, i32 noundef 1, i32 noundef %270) #3
  %288 = zext i1 %287 to i8
  %289 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %288, ptr %289, align 1
  %290 = icmp slt i32 %270, 0
  %291 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %290, i32 noundef %268, i32 noundef 1, i32 noundef %270) #3
  %292 = zext i1 %291 to i8
  %293 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %292, ptr %293, align 1
  %294 = xor i32 1, %268
  %295 = lshr i32 %294, 31
  %296 = lshr i32 %280, 31
  %297 = add nuw nsw i32 %296, %295
  %298 = icmp eq i32 %297, 2
  %299 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %298, i32 noundef %268, i32 noundef 1, i32 noundef %270) #3
  %300 = zext i1 %299 to i8
  %301 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %300, ptr %301, align 1
  store ptr %269, ptr %MEMORY, align 4
  br label %302

302:                                              ; preds = %265
  %303 = load i32, ptr %NEXT_PC, align 4
  store i32 %303, ptr %PC, align 4
  %304 = add i32 %303, 2
  store i32 %304, ptr %NEXT_PC, align 4
  %305 = load i32, ptr %NEXT_PC, align 4
  %306 = add i32 %305, 16
  %307 = load i32, ptr %NEXT_PC, align 4
  %308 = load ptr, ptr %MEMORY, align 4
  %309 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %310 = load i8, ptr %309, align 1
  %311 = icmp eq i8 %310, 0
  %312 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %311) #4
  %313 = zext i1 %312 to i8
  store i8 %313, ptr %BRANCH_TAKEN, align 1
  %314 = select i1 %312, i32 %306, i32 %307
  store i32 %314, ptr %NEXT_PC, align 4
  store ptr %308, ptr %MEMORY, align 4
  %315 = load i8, ptr %BRANCH_TAKEN, align 1
  %316 = icmp eq i8 %315, 1
  br i1 %316, label %317, label %341

317:                                              ; preds = %1313, %1230, %1212, %1104, %546, %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit, %302
  %318 = load i32, ptr %NEXT_PC, align 4
  store i32 %318, ptr %PC, align 4
  %319 = add i32 %318, 2
  store i32 %319, ptr %NEXT_PC, align 4
  %320 = load i32, ptr %EAX, align 4
  %321 = load i32, ptr %EAX, align 4
  %322 = load ptr, ptr %MEMORY, align 4
  %323 = xor i32 %321, %320
  store i32 %323, ptr %EAX, align 4
  %324 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %324, align 1
  %325 = trunc i32 %323 to i8
  %326 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %325)
  %327 = and i8 %326, 1
  %328 = xor i8 %327, 1
  %329 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %328, ptr %329, align 1
  %330 = icmp eq i32 %320, %321
  %331 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %330, i32 noundef %320, i32 noundef %321, i32 noundef %323) #3
  %332 = zext i1 %331 to i8
  %333 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %332, ptr %333, align 1
  %334 = icmp slt i32 %323, 0
  %335 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %334, i32 noundef %320, i32 noundef %321, i32 noundef %323) #3
  %336 = zext i1 %335 to i8
  %337 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %336, ptr %337, align 1
  %338 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %338, align 1
  %339 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %339, align 1
  %340 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %340, ptr %339, align 1
  store ptr %322, ptr %MEMORY, align 4
  br label %456

341:                                              ; preds = %302
  %342 = load i32, ptr %NEXT_PC, align 4
  store i32 %342, ptr %PC, align 4
  %343 = add i32 %342, 5
  store i32 %343, ptr %NEXT_PC, align 4
  %344 = load i32, ptr %DSBASE, align 4
  %345 = add i32 13260536, %344
  %346 = load ptr, ptr %MEMORY, align 4
  %347 = call noundef i32 @__remill_read_memory_32(ptr noundef %346, i32 noundef %345) #3
  store i32 %347, ptr %EAX, align 4
  store ptr %346, ptr %MEMORY, align 4
  br label %348

348:                                              ; preds = %341
  %349 = load i32, ptr %NEXT_PC, align 4
  store i32 %349, ptr %PC, align 4
  %350 = add i32 %349, 3
  store i32 %350, ptr %NEXT_PC, align 4
  %351 = load i32, ptr %ESI, align 4
  %352 = load i32, ptr %DSBASE, align 4
  %353 = add i32 %351, 48
  %354 = add i32 %353, %352
  %355 = load i32, ptr %ESI, align 4
  %356 = load i32, ptr %DSBASE, align 4
  %357 = add i32 %355, 48
  %358 = add i32 %357, %356
  %359 = load i32, ptr %EAX, align 4
  %360 = load ptr, ptr %MEMORY, align 4
  %361 = call noundef i32 @__remill_read_memory_32(ptr noundef %360, i32 noundef %358) #3
  %362 = add i32 %361, %359
  %363 = call noundef ptr @__remill_write_memory_32(ptr noundef %360, i32 noundef %354, i32 noundef %362) #3
  %364 = icmp ult i32 %362, %361
  %365 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %364, i32 noundef %361, i32 noundef %359, i32 noundef %362) #3
  %366 = zext i1 %365 to i8
  %367 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %366, ptr %367, align 1
  %368 = trunc i32 %362 to i8
  %369 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %368)
  %370 = and i8 %369, 1
  %371 = xor i8 %370, 1
  %372 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %371, ptr %372, align 1
  %373 = xor i32 %362, %361
  %374 = xor i32 %373, %359
  %375 = trunc i32 %374 to i8
  %376 = lshr i8 %375, 4
  %377 = and i8 %376, 1
  %378 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %377, ptr %378, align 1
  %379 = icmp eq i32 %362, 0
  %380 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %379, i32 noundef %361, i32 noundef %359, i32 noundef %362) #3
  %381 = zext i1 %380 to i8
  %382 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %381, ptr %382, align 1
  %383 = icmp slt i32 %362, 0
  %384 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %383, i32 noundef %361, i32 noundef %359, i32 noundef %362) #3
  %385 = zext i1 %384 to i8
  %386 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %385, ptr %386, align 1
  %387 = lshr i32 %373, 31
  %388 = xor i32 %362, %359
  %389 = lshr i32 %388, 31
  %390 = add nuw nsw i32 %387, %389
  %391 = icmp eq i32 %390, 2
  %392 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %391, i32 noundef %361, i32 noundef %359, i32 noundef %362) #3
  %393 = zext i1 %392 to i8
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %393, ptr %394, align 1
  store ptr %363, ptr %MEMORY, align 4
  br label %395

395:                                              ; preds = %348
  %396 = load i32, ptr %NEXT_PC, align 4
  store i32 %396, ptr %PC, align 4
  %397 = add i32 %396, 5
  store i32 %397, ptr %NEXT_PC, align 4
  %398 = load i32, ptr %DSBASE, align 4
  %399 = add i32 13260540, %398
  %400 = load ptr, ptr %MEMORY, align 4
  %401 = call noundef i32 @__remill_read_memory_32(ptr noundef %400, i32 noundef %399) #3
  store i32 %401, ptr %EAX, align 4
  store ptr %400, ptr %MEMORY, align 4
  br label %402

402:                                              ; preds = %395
  %403 = load i32, ptr %NEXT_PC, align 4
  store i32 %403, ptr %PC, align 4
  %404 = add i32 %403, 3
  store i32 %404, ptr %NEXT_PC, align 4
  %405 = load i32, ptr %ESI, align 4
  %406 = load i32, ptr %DSBASE, align 4
  %407 = add i32 %405, 52
  %408 = add i32 %407, %406
  %409 = load i32, ptr %ESI, align 4
  %410 = load i32, ptr %DSBASE, align 4
  %411 = add i32 %409, 52
  %412 = add i32 %411, %410
  %413 = load i32, ptr %EAX, align 4
  %414 = load ptr, ptr %MEMORY, align 4
  %415 = call noundef i32 @__remill_read_memory_32(ptr noundef %414, i32 noundef %412) #3
  %416 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %417 = load i8, ptr %416, align 1
  %418 = zext i8 %417 to i32
  %419 = add i32 %415, %413
  %420 = add i32 %419, %418
  %421 = call noundef ptr @__remill_write_memory_32(ptr noundef %414, i32 noundef %408, i32 noundef %420) #3
  %422 = icmp ult i32 %419, %415
  %423 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %422, i32 noundef %415, i32 noundef %413, i32 noundef %419) #3
  br i1 %423, label %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit, label %424

424:                                              ; preds = %402
  %425 = icmp ult i32 %420, %419
  %426 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %425, i32 noundef %419, i32 noundef range(i32 0, 256) %418, i32 noundef %420) #3
  %427 = zext i1 %426 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit: ; preds = %424, %402
  %428 = phi i8 [ 1, %402 ], [ %427, %424 ]
  store i8 %428, ptr %416, align 1
  %429 = trunc i32 %420 to i8
  %430 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %429)
  %431 = and i8 %430, 1
  %432 = xor i8 %431, 1
  %433 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %432, ptr %433, align 1
  %434 = xor i32 %420, %415
  %435 = xor i32 %434, %413
  %436 = trunc i32 %435 to i8
  %437 = lshr i8 %436, 4
  %438 = and i8 %437, 1
  %439 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %438, ptr %439, align 1
  %440 = icmp eq i32 %420, 0
  %441 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %440, i32 noundef %415, i32 noundef %413, i32 noundef %420) #3
  %442 = zext i1 %441 to i8
  %443 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %442, ptr %443, align 1
  %444 = icmp slt i32 %420, 0
  %445 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %444, i32 noundef %415, i32 noundef %413, i32 noundef %420) #3
  %446 = zext i1 %445 to i8
  %447 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %446, ptr %447, align 1
  %448 = lshr i32 %434, 31
  %449 = xor i32 %420, %413
  %450 = lshr i32 %449, 31
  %451 = add nuw nsw i32 %448, %450
  %452 = icmp eq i32 %451, 2
  %453 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %452, i32 noundef %415, i32 noundef %413, i32 noundef %420) #3
  %454 = zext i1 %453 to i8
  %455 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %454, ptr %455, align 1
  store ptr %421, ptr %MEMORY, align 4
  br label %317

456:                                              ; preds = %317
  %457 = load i32, ptr %NEXT_PC, align 4
  store i32 %457, ptr %PC, align 4
  %458 = add i32 %457, 1
  store i32 %458, ptr %NEXT_PC, align 4
  %459 = load ptr, ptr %MEMORY, align 4
  %460 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %461 = load i32, ptr %460, align 8
  %462 = add i32 %461, 4
  store i32 %462, ptr %460, align 8
  %463 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %464 = load i32, ptr %463, align 8
  %465 = add i32 %464, %461
  %466 = call noundef i32 @__remill_read_memory_32(ptr noundef %459, i32 noundef %465) #3
  store i32 %466, ptr %EDI, align 4
  store ptr %459, ptr %MEMORY, align 4
  br label %467

467:                                              ; preds = %456
  %468 = load i32, ptr %NEXT_PC, align 4
  store i32 %468, ptr %PC, align 4
  %469 = add i32 %468, 1
  store i32 %469, ptr %NEXT_PC, align 4
  %470 = load ptr, ptr %MEMORY, align 4
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %472 = load i32, ptr %471, align 8
  %473 = add i32 %472, 4
  store i32 %473, ptr %471, align 8
  %474 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %475 = load i32, ptr %474, align 8
  %476 = add i32 %475, %472
  %477 = call noundef i32 @__remill_read_memory_32(ptr noundef %470, i32 noundef %476) #3
  store i32 %477, ptr %ESI, align 4
  store ptr %470, ptr %MEMORY, align 4
  br label %478

478:                                              ; preds = %467
  %479 = load i32, ptr %NEXT_PC, align 4
  store i32 %479, ptr %PC, align 4
  %480 = add i32 %479, 1
  store i32 %480, ptr %NEXT_PC, align 4
  %481 = load ptr, ptr %MEMORY, align 4
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %483 = load i32, ptr %482, align 8
  %484 = add i32 %483, 4
  store i32 %484, ptr %482, align 8
  %485 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %486 = load i32, ptr %485, align 8
  %487 = add i32 %486, %483
  %488 = call noundef i32 @__remill_read_memory_32(ptr noundef %481, i32 noundef %487) #3
  store i32 %488, ptr %EBX, align 4
  store ptr %481, ptr %MEMORY, align 4
  br label %489

489:                                              ; preds = %478
  %490 = load i32, ptr %NEXT_PC, align 4
  store i32 %490, ptr %PC, align 4
  %491 = add i32 %490, 2
  store i32 %491, ptr %NEXT_PC, align 4
  %492 = load i32, ptr %EBP, align 4
  %493 = load ptr, ptr %MEMORY, align 4
  store i32 %492, ptr %ESP, align 4
  store ptr %493, ptr %MEMORY, align 4
  br label %494

494:                                              ; preds = %489
  %495 = load i32, ptr %NEXT_PC, align 4
  store i32 %495, ptr %PC, align 4
  %496 = add i32 %495, 1
  store i32 %496, ptr %NEXT_PC, align 4
  %497 = load ptr, ptr %MEMORY, align 4
  %498 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %499 = load i32, ptr %498, align 8
  %500 = add i32 %499, 4
  store i32 %500, ptr %498, align 8
  %501 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %502 = load i32, ptr %501, align 8
  %503 = add i32 %502, %499
  %504 = call noundef i32 @__remill_read_memory_32(ptr noundef %497, i32 noundef %503) #3
  store i32 %504, ptr %EBP, align 4
  store ptr %497, ptr %MEMORY, align 4
  br label %505

505:                                              ; preds = %494
  %506 = load i32, ptr %NEXT_PC, align 4
  store i32 %506, ptr %PC, align 4
  %507 = add i32 %506, 1
  store i32 %507, ptr %NEXT_PC, align 4
  %508 = load ptr, ptr %MEMORY, align 4
  %509 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %510 = load i32, ptr %509, align 8
  %511 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %512 = load i32, ptr %511, align 8
  %513 = add i32 %512, %510
  %514 = call noundef i32 @__remill_read_memory_32(ptr noundef %508, i32 noundef %513) #3
  %515 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %514, ptr %515, align 8
  store i32 %514, ptr %NEXT_PC, align 4
  %516 = load i32, ptr %509, align 8
  %517 = add i32 %516, 4
  store i32 %517, ptr %509, align 8
  store ptr %508, ptr %MEMORY, align 4
  %518 = load i32, ptr %NEXT_PC, align 4
  store i32 %518, ptr %PC, align 4
  %519 = load ptr, ptr %MEMORY, align 4
  %520 = load i32, ptr %PC, align 4
  %521 = tail call ptr @__remill_function_return(ptr %state, i32 %520, ptr %519)
  ret ptr %521

522:                                              ; preds = %256
  %523 = load i32, ptr %NEXT_PC, align 4
  store i32 %523, ptr %PC, align 4
  %524 = add i32 %523, 2
  store i32 %524, ptr %NEXT_PC, align 4
  %525 = load i32, ptr %EAX, align 4
  %526 = load i32, ptr %EAX, align 4
  %527 = load ptr, ptr %MEMORY, align 4
  %528 = and i32 %526, %525
  %529 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %529, align 1
  %530 = trunc i32 %528 to i8
  %531 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %530)
  %532 = and i8 %531, 1
  %533 = xor i8 %532, 1
  %534 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %533, ptr %534, align 1
  %535 = icmp eq i32 %528, 0
  %536 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %535, i32 noundef %525, i32 noundef %526, i32 noundef %528) #3
  %537 = zext i1 %536 to i8
  %538 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %537, ptr %538, align 1
  %539 = icmp slt i32 %528, 0
  %540 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %539, i32 noundef %525, i32 noundef %526, i32 noundef %528) #3
  %541 = zext i1 %540 to i8
  %542 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %541, ptr %542, align 1
  %543 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %543, align 1
  %544 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %544, align 1
  %545 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %545, ptr %544, align 1
  store ptr %527, ptr %MEMORY, align 4
  br label %546

546:                                              ; preds = %522
  %547 = load i32, ptr %NEXT_PC, align 4
  store i32 %547, ptr %PC, align 4
  %548 = add i32 %547, 2
  store i32 %548, ptr %NEXT_PC, align 4
  %549 = load i32, ptr %NEXT_PC, align 4
  %550 = sub i32 %549, 16
  %551 = load i32, ptr %NEXT_PC, align 4
  %552 = load ptr, ptr %MEMORY, align 4
  %553 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %554 = load i8, ptr %553, align 1
  %555 = icmp ne i8 %554, 0
  %556 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %555) #4
  %557 = zext i1 %556 to i8
  store i8 %557, ptr %BRANCH_TAKEN, align 1
  %558 = select i1 %556, i32 %550, i32 %551
  store i32 %558, ptr %NEXT_PC, align 4
  store ptr %552, ptr %MEMORY, align 4
  %559 = load i8, ptr %BRANCH_TAKEN, align 1
  %560 = icmp eq i8 %559, 1
  br i1 %560, label %317, label %561

561:                                              ; preds = %546
  %562 = load i32, ptr %NEXT_PC, align 4
  store i32 %562, ptr %PC, align 4
  %563 = add i32 %562, 3
  store i32 %563, ptr %NEXT_PC, align 4
  %564 = load i32, ptr %EAX, align 4
  %565 = load i32, ptr %DSBASE, align 4
  %566 = sub i32 %564, 8
  %567 = add i32 %566, %565
  %568 = load ptr, ptr %MEMORY, align 4
  %569 = call noundef i32 @__remill_read_memory_32(ptr noundef %568, i32 noundef %567) #3
  store i32 %569, ptr %ECX, align 4
  store ptr %568, ptr %MEMORY, align 4
  br label %570

570:                                              ; preds = %561
  %571 = load i32, ptr %NEXT_PC, align 4
  store i32 %571, ptr %PC, align 4
  %572 = add i32 %571, 3
  store i32 %572, ptr %NEXT_PC, align 4
  %573 = load i32, ptr %EAX, align 4
  %574 = load i32, ptr %DSBASE, align 4
  %575 = sub i32 %573, 4
  %576 = add i32 %575, %574
  %577 = load ptr, ptr %MEMORY, align 4
  %578 = call noundef i32 @__remill_read_memory_32(ptr noundef %577, i32 noundef %576) #3
  store i32 %578, ptr %EAX, align 4
  store ptr %577, ptr %MEMORY, align 4
  br label %579

579:                                              ; preds = %570
  %580 = load i32, ptr %NEXT_PC, align 4
  store i32 %580, ptr %PC, align 4
  %581 = add i32 %580, 2
  store i32 %581, ptr %NEXT_PC, align 4
  %582 = load i32, ptr %EDI, align 4
  %583 = load i32, ptr %DSBASE, align 4
  %584 = add i32 %582, %583
  %585 = load i32, ptr %EDI, align 4
  %586 = load i32, ptr %DSBASE, align 4
  %587 = add i32 %585, %586
  %588 = load i32, ptr %EAX, align 4
  %589 = load ptr, ptr %MEMORY, align 4
  %590 = call noundef i32 @__remill_read_memory_32(ptr noundef %589, i32 noundef %587) #3
  %591 = sub i32 %590, %588
  %592 = call noundef ptr @__remill_write_memory_32(ptr noundef %589, i32 noundef %584, i32 noundef %591) #3
  %593 = icmp ult i32 %590, %588
  %594 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %593, i32 noundef %590, i32 noundef %588, i32 noundef %591) #3
  %595 = zext i1 %594 to i8
  %596 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %595, ptr %596, align 1
  %597 = trunc i32 %591 to i8
  %598 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %597)
  %599 = and i8 %598, 1
  %600 = xor i8 %599, 1
  %601 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %600, ptr %601, align 1
  %602 = xor i32 %591, %590
  %603 = xor i32 %602, %588
  %604 = trunc i32 %603 to i8
  %605 = lshr i8 %604, 4
  %606 = and i8 %605, 1
  %607 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %606, ptr %607, align 1
  %608 = icmp eq i32 %590, %588
  %609 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %608, i32 noundef %590, i32 noundef %588, i32 noundef %591) #3
  %610 = zext i1 %609 to i8
  %611 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %610, ptr %611, align 1
  %612 = icmp slt i32 %591, 0
  %613 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %612, i32 noundef %590, i32 noundef %588, i32 noundef %591) #3
  %614 = zext i1 %613 to i8
  %615 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %614, ptr %615, align 1
  %616 = xor i32 %590, %588
  %617 = lshr i32 %616, 31
  %618 = lshr i32 %602, 31
  %619 = add nuw nsw i32 %618, %617
  %620 = icmp eq i32 %619, 2
  %621 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %620, i32 noundef %590, i32 noundef %588, i32 noundef %591) #3
  %622 = zext i1 %621 to i8
  %623 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %622, ptr %623, align 1
  store ptr %592, ptr %MEMORY, align 4
  br label %624

624:                                              ; preds = %579
  %625 = load i32, ptr %NEXT_PC, align 4
  store i32 %625, ptr %PC, align 4
  %626 = add i32 %625, 1
  store i32 %626, ptr %NEXT_PC, align 4
  %627 = load i32, ptr %ECX, align 4
  %628 = load ptr, ptr %MEMORY, align 4
  %629 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %630 = load i32, ptr %629, align 8
  %631 = add i32 %630, -4
  %632 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %633 = load i32, ptr %632, align 8
  %634 = add i32 %631, %633
  %635 = call noundef ptr @__remill_write_memory_32(ptr noundef %628, i32 noundef %634, i32 noundef %627) #3
  store i32 %631, ptr %629, align 8
  store ptr %635, ptr %MEMORY, align 4
  br label %636

636:                                              ; preds = %624
  %637 = load i32, ptr %NEXT_PC, align 4
  store i32 %637, ptr %PC, align 4
  %638 = add i32 %637, 4
  store i32 %638, ptr %NEXT_PC, align 4
  %639 = load i32, ptr %EDI, align 4
  %640 = load i32, ptr %DSBASE, align 4
  %641 = add i32 %639, 4
  %642 = add i32 %641, %640
  %643 = load i32, ptr %EDI, align 4
  %644 = load i32, ptr %DSBASE, align 4
  %645 = add i32 %643, 4
  %646 = add i32 %645, %644
  %647 = load ptr, ptr %MEMORY, align 4
  %648 = call noundef i32 @__remill_read_memory_32(ptr noundef %647, i32 noundef %646) #3
  %649 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %650 = load i8, ptr %649, align 1
  %651 = zext i8 %650 to i32
  %652 = sub i32 %648, %651
  %653 = call noundef ptr @__remill_write_memory_32(ptr noundef %647, i32 noundef %642, i32 noundef %652) #3
  %654 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %648, i32 noundef 0, i32 noundef %648) #3
  br i1 %654, label %_ZN12_GLOBAL__N_13SBBI3MnWIjE2MnIjE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit, label %655

655:                                              ; preds = %636
  %656 = icmp ult i32 %648, %651
  %657 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %656, i32 noundef %648, i32 noundef range(i32 0, 256) %651, i32 noundef %652) #3
  %658 = zext i1 %657 to i8
  br label %_ZN12_GLOBAL__N_13SBBI3MnWIjE2MnIjE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SBBI3MnWIjE2MnIjE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit: ; preds = %655, %636
  %659 = phi i8 [ 1, %636 ], [ %658, %655 ]
  store i8 %659, ptr %649, align 1
  %660 = trunc i32 %652 to i8
  %661 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %660)
  %662 = and i8 %661, 1
  %663 = xor i8 %662, 1
  %664 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %663, ptr %664, align 1
  %665 = xor i32 %652, %648
  %666 = trunc i32 %665 to i8
  %667 = lshr i8 %666, 4
  %668 = and i8 %667, 1
  %669 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %668, ptr %669, align 1
  %670 = icmp eq i32 %648, %651
  %671 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %670, i32 noundef %648, i32 noundef 0, i32 noundef %652) #3
  %672 = zext i1 %671 to i8
  %673 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %672, ptr %673, align 1
  %674 = icmp slt i32 %652, 0
  %675 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %674, i32 noundef %648, i32 noundef 0, i32 noundef %652) #3
  %676 = zext i1 %675 to i8
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %676, ptr %677, align 1
  %678 = lshr i32 %648, 31
  %679 = lshr i32 %665, 31
  %680 = add nuw nsw i32 %679, %678
  %681 = icmp eq i32 %680, 2
  %682 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %681, i32 noundef %648, i32 noundef 0, i32 noundef %652) #3
  %683 = zext i1 %682 to i8
  %684 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %683, ptr %684, align 1
  store ptr %653, ptr %MEMORY, align 4
  br label %685

685:                                              ; preds = %_ZN12_GLOBAL__N_13SBBI3MnWIjE2MnIjE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit
  %686 = load i32, ptr %NEXT_PC, align 4
  store i32 %686, ptr %PC, align 4
  %687 = add i32 %686, 6
  store i32 %687, ptr %NEXT_PC, align 4
  %688 = load i32, ptr %DSBASE, align 4
  %689 = add i32 11778136, %688
  %690 = load i32, ptr %NEXT_PC, align 4
  %691 = load ptr, ptr %MEMORY, align 4
  %692 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %693 = load i32, ptr %692, align 8
  %694 = add i32 %693, -4
  %695 = call noundef i32 @__remill_read_memory_32(ptr noundef %691, i32 noundef %689) #3
  %696 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %697 = load i32, ptr %696, align 8
  %698 = add i32 %697, %694
  %699 = call noundef ptr @__remill_write_memory_32(ptr noundef %691, i32 noundef %698, i32 noundef %690) #3
  store i32 %694, ptr %692, align 8
  %700 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %695, ptr %700, align 8
  store i32 %695, ptr %NEXT_PC, align 4
  store i32 %690, ptr %RETURN_PC, align 4
  store ptr %699, ptr %MEMORY, align 4
  %701 = load ptr, ptr %MEMORY, align 4
  %702 = load i32, ptr %PC, align 4
  %703 = call ptr @__remill_function_call(ptr %state, i32 %702, ptr %701)
  br label %704

704:                                              ; preds = %685
  %705 = load i32, ptr %RETURN_PC, align 4
  store i32 %705, ptr %NEXT_PC, align 4
  br label %706

706:                                              ; preds = %704
  %707 = load i32, ptr %NEXT_PC, align 4
  store i32 %707, ptr %PC, align 4
  %708 = add i32 %707, 3
  store i32 %708, ptr %NEXT_PC, align 4
  %709 = load i32, ptr %ESP, align 4
  %710 = load ptr, ptr %MEMORY, align 4
  %711 = add i32 4, %709
  store i32 %711, ptr %ESP, align 4
  %712 = icmp ult i32 %711, %709
  %713 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %712, i32 noundef %709, i32 noundef 4, i32 noundef %711) #3
  %714 = zext i1 %713 to i8
  %715 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %714, ptr %715, align 1
  %716 = trunc i32 %711 to i8
  %717 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %716)
  %718 = and i8 %717, 1
  %719 = xor i8 %718, 1
  %720 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %719, ptr %720, align 1
  %721 = xor i32 %711, %709
  %722 = xor i32 %721, 4
  %723 = trunc i32 %722 to i8
  %724 = lshr i8 %723, 4
  %725 = and i8 %724, 1
  %726 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %725, ptr %726, align 1
  %727 = icmp eq i32 %711, 0
  %728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %727, i32 noundef %709, i32 noundef 4, i32 noundef %711) #3
  %729 = zext i1 %728 to i8
  %730 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %729, ptr %730, align 1
  %731 = icmp slt i32 %711, 0
  %732 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %731, i32 noundef %709, i32 noundef 4, i32 noundef %711) #3
  %733 = zext i1 %732 to i8
  %734 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %733, ptr %734, align 1
  %735 = lshr i32 %721, 31
  %736 = xor i32 %711, 4
  %737 = lshr i32 %736, 31
  %738 = add nuw nsw i32 %735, %737
  %739 = icmp eq i32 %738, 2
  %740 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %739, i32 noundef %709, i32 noundef 4, i32 noundef %711) #3
  %741 = zext i1 %740 to i8
  %742 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %741, ptr %742, align 1
  store ptr %710, ptr %MEMORY, align 4
  br label %743

743:                                              ; preds = %706
  %744 = load i32, ptr %NEXT_PC, align 4
  store i32 %744, ptr %PC, align 4
  %745 = add i32 %744, 2
  store i32 %745, ptr %NEXT_PC, align 4
  %746 = load i32, ptr %EAX, align 4
  %747 = load i32, ptr %EAX, align 4
  %748 = load ptr, ptr %MEMORY, align 4
  %749 = xor i32 %747, %746
  store i32 %749, ptr %EAX, align 4
  %750 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %750, align 1
  %751 = trunc i32 %749 to i8
  %752 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %751)
  %753 = and i8 %752, 1
  %754 = xor i8 %753, 1
  %755 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %754, ptr %755, align 1
  %756 = icmp eq i32 %746, %747
  %757 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %756, i32 noundef %746, i32 noundef %747, i32 noundef %749) #3
  %758 = zext i1 %757 to i8
  %759 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %758, ptr %759, align 1
  %760 = icmp slt i32 %749, 0
  %761 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %760, i32 noundef %746, i32 noundef %747, i32 noundef %749) #3
  %762 = zext i1 %761 to i8
  %763 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %762, ptr %763, align 1
  %764 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %764, align 1
  %765 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %765, align 1
  %766 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %766, ptr %765, align 1
  store ptr %748, ptr %MEMORY, align 4
  br label %767

767:                                              ; preds = %743
  %768 = load i32, ptr %NEXT_PC, align 4
  store i32 %768, ptr %PC, align 4
  %769 = add i32 %768, 1
  store i32 %769, ptr %NEXT_PC, align 4
  %770 = load ptr, ptr %MEMORY, align 4
  %771 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %772 = load i32, ptr %771, align 8
  %773 = add i32 %772, 4
  store i32 %773, ptr %771, align 8
  %774 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %775 = load i32, ptr %774, align 8
  %776 = add i32 %775, %772
  %777 = call noundef i32 @__remill_read_memory_32(ptr noundef %770, i32 noundef %776) #3
  store i32 %777, ptr %EDI, align 4
  store ptr %770, ptr %MEMORY, align 4
  br label %778

778:                                              ; preds = %767
  %779 = load i32, ptr %NEXT_PC, align 4
  store i32 %779, ptr %PC, align 4
  %780 = add i32 %779, 1
  store i32 %780, ptr %NEXT_PC, align 4
  %781 = load ptr, ptr %MEMORY, align 4
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %783 = load i32, ptr %782, align 8
  %784 = add i32 %783, 4
  store i32 %784, ptr %782, align 8
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %786 = load i32, ptr %785, align 8
  %787 = add i32 %786, %783
  %788 = call noundef i32 @__remill_read_memory_32(ptr noundef %781, i32 noundef %787) #3
  store i32 %788, ptr %ESI, align 4
  store ptr %781, ptr %MEMORY, align 4
  br label %789

789:                                              ; preds = %778
  %790 = load i32, ptr %NEXT_PC, align 4
  store i32 %790, ptr %PC, align 4
  %791 = add i32 %790, 1
  store i32 %791, ptr %NEXT_PC, align 4
  %792 = load ptr, ptr %MEMORY, align 4
  %793 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %794 = load i32, ptr %793, align 8
  %795 = add i32 %794, 4
  store i32 %795, ptr %793, align 8
  %796 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %797 = load i32, ptr %796, align 8
  %798 = add i32 %797, %794
  %799 = call noundef i32 @__remill_read_memory_32(ptr noundef %792, i32 noundef %798) #3
  store i32 %799, ptr %EBX, align 4
  store ptr %792, ptr %MEMORY, align 4
  br label %800

800:                                              ; preds = %789
  %801 = load i32, ptr %NEXT_PC, align 4
  store i32 %801, ptr %PC, align 4
  %802 = add i32 %801, 2
  store i32 %802, ptr %NEXT_PC, align 4
  %803 = load i32, ptr %EBP, align 4
  %804 = load ptr, ptr %MEMORY, align 4
  store i32 %803, ptr %ESP, align 4
  store ptr %804, ptr %MEMORY, align 4
  br label %805

805:                                              ; preds = %800
  %806 = load i32, ptr %NEXT_PC, align 4
  store i32 %806, ptr %PC, align 4
  %807 = add i32 %806, 1
  store i32 %807, ptr %NEXT_PC, align 4
  %808 = load ptr, ptr %MEMORY, align 4
  %809 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %810 = load i32, ptr %809, align 8
  %811 = add i32 %810, 4
  store i32 %811, ptr %809, align 8
  %812 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %813 = load i32, ptr %812, align 8
  %814 = add i32 %813, %810
  %815 = call noundef i32 @__remill_read_memory_32(ptr noundef %808, i32 noundef %814) #3
  store i32 %815, ptr %EBP, align 4
  store ptr %808, ptr %MEMORY, align 4
  br label %816

816:                                              ; preds = %805
  %817 = load i32, ptr %NEXT_PC, align 4
  store i32 %817, ptr %PC, align 4
  %818 = add i32 %817, 1
  store i32 %818, ptr %NEXT_PC, align 4
  %819 = load ptr, ptr %MEMORY, align 4
  %820 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %821 = load i32, ptr %820, align 8
  %822 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %823 = load i32, ptr %822, align 8
  %824 = add i32 %823, %821
  %825 = call noundef i32 @__remill_read_memory_32(ptr noundef %819, i32 noundef %824) #3
  %826 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %825, ptr %826, align 8
  store i32 %825, ptr %NEXT_PC, align 4
  %827 = load i32, ptr %820, align 8
  %828 = add i32 %827, 4
  store i32 %828, ptr %820, align 8
  store ptr %819, ptr %MEMORY, align 4
  %829 = load i32, ptr %NEXT_PC, align 4
  store i32 %829, ptr %PC, align 4
  %830 = load ptr, ptr %MEMORY, align 4
  %831 = load i32, ptr %PC, align 4
  %832 = tail call ptr @__remill_function_return(ptr %state, i32 %831, ptr %830)
  ret ptr %832

833:                                              ; preds = %195
  %834 = load i32, ptr %NEXT_PC, align 4
  store i32 %834, ptr %PC, align 4
  %835 = add i32 %834, 2
  store i32 %835, ptr %NEXT_PC, align 4
  %836 = load i32, ptr %EDX, align 4
  %837 = load i32, ptr %EDX, align 4
  %838 = load ptr, ptr %MEMORY, align 4
  %839 = and i32 %837, %836
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %840, align 1
  %841 = trunc i32 %839 to i8
  %842 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %841)
  %843 = and i8 %842, 1
  %844 = xor i8 %843, 1
  %845 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %844, ptr %845, align 1
  %846 = icmp eq i32 %839, 0
  %847 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %846, i32 noundef %836, i32 noundef %837, i32 noundef %839) #3
  %848 = zext i1 %847 to i8
  %849 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %848, ptr %849, align 1
  %850 = icmp slt i32 %839, 0
  %851 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %850, i32 noundef %836, i32 noundef %837, i32 noundef %839) #3
  %852 = zext i1 %851 to i8
  %853 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %852, ptr %853, align 1
  %854 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %854, align 1
  %855 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %855, align 1
  %856 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %856, ptr %855, align 1
  store ptr %838, ptr %MEMORY, align 4
  br label %857

857:                                              ; preds = %833
  %858 = load i32, ptr %NEXT_PC, align 4
  store i32 %858, ptr %PC, align 4
  %859 = add i32 %858, 5
  store i32 %859, ptr %NEXT_PC, align 4
  %860 = load ptr, ptr %MEMORY, align 4
  store i32 1, ptr %EBX, align 4
  store ptr %860, ptr %MEMORY, align 4
  br label %861

861:                                              ; preds = %857
  %862 = load i32, ptr %NEXT_PC, align 4
  store i32 %862, ptr %PC, align 4
  %863 = add i32 %862, 3
  store i32 %863, ptr %NEXT_PC, align 4
  %864 = load i32, ptr %EDX, align 4
  %865 = load ptr, ptr %MEMORY, align 4
  %866 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %867 = load i8, ptr %866, align 1
  %868 = icmp eq i8 %867, 0
  %869 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %868) #4
  %870 = load i32, ptr %EBX, align 4
  %871 = select i1 %869, i32 %864, i32 %870
  store i32 %871, ptr %EBX, align 4
  store ptr %865, ptr %MEMORY, align 4
  br label %872

872:                                              ; preds = %861
  %873 = load i32, ptr %NEXT_PC, align 4
  store i32 %873, ptr %PC, align 4
  %874 = add i32 %873, 3
  store i32 %874, ptr %NEXT_PC, align 4
  %875 = load i32, ptr %EBP, align 4
  %876 = load i32, ptr %SSBASE, align 4
  %877 = add i32 %875, 8
  %878 = add i32 %877, %876
  %879 = load ptr, ptr %MEMORY, align 4
  %880 = call noundef i32 @__remill_read_memory_32(ptr noundef %879, i32 noundef %878) #3
  store i32 %880, ptr %EDX, align 4
  store ptr %879, ptr %MEMORY, align 4
  br label %881

881:                                              ; preds = %872
  %882 = load i32, ptr %NEXT_PC, align 4
  store i32 %882, ptr %PC, align 4
  %883 = add i32 %882, 2
  store i32 %883, ptr %NEXT_PC, align 4
  %884 = load i32, ptr %EAX, align 4
  %885 = load i32, ptr %EAX, align 4
  %886 = load ptr, ptr %MEMORY, align 4
  %887 = xor i32 %885, %884
  store i32 %887, ptr %EAX, align 4
  %888 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %888, align 1
  %889 = trunc i32 %887 to i8
  %890 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %889)
  %891 = and i8 %890, 1
  %892 = xor i8 %891, 1
  %893 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %892, ptr %893, align 1
  %894 = icmp eq i32 %884, %885
  %895 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %894, i32 noundef %884, i32 noundef %885, i32 noundef %887) #3
  %896 = zext i1 %895 to i8
  %897 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %896, ptr %897, align 1
  %898 = icmp slt i32 %887, 0
  %899 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %898, i32 noundef %884, i32 noundef %885, i32 noundef %887) #3
  %900 = zext i1 %899 to i8
  %901 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %900, ptr %901, align 1
  %902 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %902, align 1
  %903 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %903, align 1
  %904 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %904, ptr %903, align 1
  store ptr %886, ptr %MEMORY, align 4
  br label %905

905:                                              ; preds = %881
  %906 = load i32, ptr %NEXT_PC, align 4
  store i32 %906, ptr %PC, align 4
  %907 = add i32 %906, 2
  store i32 %907, ptr %NEXT_PC, align 4
  %908 = load i32, ptr %EBX, align 4
  %909 = load ptr, ptr %MEMORY, align 4
  store i32 %908, ptr %ESI, align 4
  store ptr %909, ptr %MEMORY, align 4
  br label %910

910:                                              ; preds = %905
  %911 = load i32, ptr %NEXT_PC, align 4
  store i32 %911, ptr %PC, align 4
  %912 = add i32 %911, 2
  store i32 %912, ptr %NEXT_PC, align 4
  %913 = load i32, ptr %ESI, align 4
  %914 = load i32, ptr %EDX, align 4
  %915 = load ptr, ptr %MEMORY, align 4
  %916 = add i32 %914, %913
  store i32 %916, ptr %ESI, align 4
  %917 = icmp ult i32 %916, %913
  %918 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %917, i32 noundef %913, i32 noundef %914, i32 noundef %916) #3
  %919 = zext i1 %918 to i8
  %920 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %919, ptr %920, align 1
  %921 = trunc i32 %916 to i8
  %922 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %921)
  %923 = and i8 %922, 1
  %924 = xor i8 %923, 1
  %925 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %924, ptr %925, align 1
  %926 = xor i32 %916, %913
  %927 = xor i32 %926, %914
  %928 = trunc i32 %927 to i8
  %929 = lshr i8 %928, 4
  %930 = and i8 %929, 1
  %931 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %930, ptr %931, align 1
  %932 = icmp eq i32 %916, 0
  %933 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %932, i32 noundef %913, i32 noundef %914, i32 noundef %916) #3
  %934 = zext i1 %933 to i8
  %935 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %934, ptr %935, align 1
  %936 = icmp slt i32 %916, 0
  %937 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %936, i32 noundef %913, i32 noundef %914, i32 noundef %916) #3
  %938 = zext i1 %937 to i8
  %939 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %938, ptr %939, align 1
  %940 = lshr i32 %926, 31
  %941 = xor i32 %916, %914
  %942 = lshr i32 %941, 31
  %943 = add nuw nsw i32 %940, %942
  %944 = icmp eq i32 %943, 2
  %945 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %944, i32 noundef %913, i32 noundef %914, i32 noundef %916) #3
  %946 = zext i1 %945 to i8
  %947 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %946, ptr %947, align 1
  store ptr %915, ptr %MEMORY, align 4
  br label %948

948:                                              ; preds = %910
  %949 = load i32, ptr %NEXT_PC, align 4
  store i32 %949, ptr %PC, align 4
  %950 = add i32 %949, 2
  store i32 %950, ptr %NEXT_PC, align 4
  %951 = load i32, ptr %EAX, align 4
  %952 = load i32, ptr %ECX, align 4
  %953 = load ptr, ptr %MEMORY, align 4
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %955 = load i8, ptr %954, align 1
  %956 = zext i8 %955 to i32
  %957 = add i32 %952, %951
  %958 = add i32 %957, %956
  store i32 %958, ptr %EAX, align 4
  %959 = icmp ult i32 %957, %951
  %960 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %959, i32 noundef %951, i32 noundef %952, i32 noundef %957) #3
  br i1 %960, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit, label %961

961:                                              ; preds = %948
  %962 = icmp ult i32 %958, %957
  %963 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %962, i32 noundef %957, i32 noundef range(i32 0, 256) %956, i32 noundef %958) #3
  %964 = zext i1 %963 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %961, %948
  %965 = phi i8 [ 1, %948 ], [ %964, %961 ]
  store i8 %965, ptr %954, align 1
  %966 = trunc i32 %958 to i8
  %967 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %966)
  %968 = and i8 %967, 1
  %969 = xor i8 %968, 1
  %970 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %969, ptr %970, align 1
  %971 = xor i32 %958, %951
  %972 = xor i32 %971, %952
  %973 = trunc i32 %972 to i8
  %974 = lshr i8 %973, 4
  %975 = and i8 %974, 1
  %976 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %975, ptr %976, align 1
  %977 = icmp eq i32 %958, 0
  %978 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %977, i32 noundef %951, i32 noundef %952, i32 noundef %958) #3
  %979 = zext i1 %978 to i8
  %980 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %979, ptr %980, align 1
  %981 = icmp slt i32 %958, 0
  %982 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %981, i32 noundef %951, i32 noundef %952, i32 noundef %958) #3
  %983 = zext i1 %982 to i8
  %984 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %983, ptr %984, align 1
  %985 = lshr i32 %971, 31
  %986 = xor i32 %958, %952
  %987 = lshr i32 %986, 31
  %988 = add nuw nsw i32 %985, %987
  %989 = icmp eq i32 %988, 2
  %990 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %989, i32 noundef %951, i32 noundef %952, i32 noundef %958) #3
  %991 = zext i1 %990 to i8
  %992 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %991, ptr %992, align 1
  store ptr %953, ptr %MEMORY, align 4
  br label %993

993:                                              ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %994 = load i32, ptr %NEXT_PC, align 4
  store i32 %994, ptr %PC, align 4
  %995 = add i32 %994, 3
  store i32 %995, ptr %NEXT_PC, align 4
  %996 = load i32, ptr %ESI, align 4
  %997 = load ptr, ptr %MEMORY, align 4
  %998 = add i32 7, %996
  store i32 %998, ptr %ESI, align 4
  %999 = icmp ult i32 %998, %996
  %1000 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %999, i32 noundef %996, i32 noundef 7, i32 noundef %998) #3
  %1001 = zext i1 %1000 to i8
  %1002 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1001, ptr %1002, align 1
  %1003 = trunc i32 %998 to i8
  %1004 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1003)
  %1005 = and i8 %1004, 1
  %1006 = xor i8 %1005, 1
  %1007 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1006, ptr %1007, align 1
  %1008 = xor i32 %998, %996
  %1009 = xor i32 %1008, 7
  %1010 = trunc i32 %1009 to i8
  %1011 = lshr i8 %1010, 4
  %1012 = and i8 %1011, 1
  %1013 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1012, ptr %1013, align 1
  %1014 = icmp eq i32 %998, 0
  %1015 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1014, i32 noundef %996, i32 noundef 7, i32 noundef %998) #3
  %1016 = zext i1 %1015 to i8
  %1017 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1016, ptr %1017, align 1
  %1018 = icmp slt i32 %998, 0
  %1019 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1018, i32 noundef %996, i32 noundef 7, i32 noundef %998) #3
  %1020 = zext i1 %1019 to i8
  %1021 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1020, ptr %1021, align 1
  %1022 = lshr i32 %1008, 31
  %1023 = xor i32 %998, 7
  %1024 = lshr i32 %1023, 31
  %1025 = add nuw nsw i32 %1022, %1024
  %1026 = icmp eq i32 %1025, 2
  %1027 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1026, i32 noundef %996, i32 noundef 7, i32 noundef %998) #3
  %1028 = zext i1 %1027 to i8
  %1029 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1028, ptr %1029, align 1
  store ptr %997, ptr %MEMORY, align 4
  br label %1030

1030:                                             ; preds = %993
  %1031 = load i32, ptr %NEXT_PC, align 4
  store i32 %1031, ptr %PC, align 4
  %1032 = add i32 %1031, 3
  store i32 %1032, ptr %NEXT_PC, align 4
  %1033 = load i32, ptr %EAX, align 4
  %1034 = load ptr, ptr %MEMORY, align 4
  %1035 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1036 = load i8, ptr %1035, align 1
  %1037 = zext i8 %1036 to i32
  %1038 = add i32 %1033, %1037
  store i32 %1038, ptr %EAX, align 4
  %1039 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1033, i32 noundef 0, i32 noundef %1033) #3
  br i1 %1039, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit, label %1040

1040:                                             ; preds = %1030
  %1041 = icmp ult i32 %1038, %1033
  %1042 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1041, i32 noundef %1033, i32 noundef range(i32 0, 256) %1037, i32 noundef %1038) #3
  %1043 = zext i1 %1042 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit: ; preds = %1040, %1030
  %1044 = phi i8 [ 1, %1030 ], [ %1043, %1040 ]
  store i8 %1044, ptr %1035, align 1
  %1045 = trunc i32 %1038 to i8
  %1046 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1045)
  %1047 = and i8 %1046, 1
  %1048 = xor i8 %1047, 1
  %1049 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1048, ptr %1049, align 1
  %1050 = xor i32 %1038, %1033
  %1051 = trunc i32 %1050 to i8
  %1052 = lshr i8 %1051, 4
  %1053 = and i8 %1052, 1
  %1054 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1053, ptr %1054, align 1
  %1055 = icmp eq i32 %1038, 0
  %1056 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1055, i32 noundef %1033, i32 noundef 0, i32 noundef %1038) #3
  %1057 = zext i1 %1056 to i8
  %1058 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1057, ptr %1058, align 1
  %1059 = icmp slt i32 %1038, 0
  %1060 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1059, i32 noundef %1033, i32 noundef 0, i32 noundef %1038) #3
  %1061 = zext i1 %1060 to i8
  %1062 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1061, ptr %1062, align 1
  %1063 = lshr i32 %1050, 31
  %1064 = lshr i32 %1038, 31
  %1065 = add nuw nsw i32 %1063, %1064
  %1066 = icmp eq i32 %1065, 2
  %1067 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1066, i32 noundef %1033, i32 noundef 0, i32 noundef %1038) #3
  %1068 = zext i1 %1067 to i8
  %1069 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1068, ptr %1069, align 1
  store ptr %1034, ptr %MEMORY, align 4
  br label %1070

1070:                                             ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit
  %1071 = load i32, ptr %NEXT_PC, align 4
  store i32 %1071, ptr %PC, align 4
  %1072 = add i32 %1071, 3
  store i32 %1072, ptr %NEXT_PC, align 4
  %1073 = load i32, ptr %EBP, align 4
  %1074 = load i32, ptr %SSBASE, align 4
  %1075 = sub i32 %1073, 12
  %1076 = add i32 %1075, %1074
  %1077 = load i32, ptr %EAX, align 4
  %1078 = load ptr, ptr %MEMORY, align 4
  %1079 = call noundef ptr @__remill_write_memory_32(ptr noundef %1078, i32 noundef %1076, i32 noundef %1077) #3
  store ptr %1079, ptr %MEMORY, align 4
  br label %1080

1080:                                             ; preds = %1070
  %1081 = load i32, ptr %NEXT_PC, align 4
  store i32 %1081, ptr %PC, align 4
  %1082 = add i32 %1081, 2
  store i32 %1082, ptr %NEXT_PC, align 4
  %1083 = load i32, ptr %EAX, align 4
  %1084 = load i32, ptr %EAX, align 4
  %1085 = load ptr, ptr %MEMORY, align 4
  %1086 = and i32 %1084, %1083
  %1087 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1087, align 1
  %1088 = trunc i32 %1086 to i8
  %1089 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1088)
  %1090 = and i8 %1089, 1
  %1091 = xor i8 %1090, 1
  %1092 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1091, ptr %1092, align 1
  %1093 = icmp eq i32 %1086, 0
  %1094 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1093, i32 noundef %1083, i32 noundef %1084, i32 noundef %1086) #3
  %1095 = zext i1 %1094 to i8
  %1096 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1095, ptr %1096, align 1
  %1097 = icmp slt i32 %1086, 0
  %1098 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1097, i32 noundef %1083, i32 noundef %1084, i32 noundef %1086) #3
  %1099 = zext i1 %1098 to i8
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1099, ptr %1100, align 1
  %1101 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1101, align 1
  %1102 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1102, align 1
  %1103 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1103, ptr %1102, align 1
  store ptr %1085, ptr %MEMORY, align 4
  br label %1104

1104:                                             ; preds = %1080
  %1105 = load i32, ptr %NEXT_PC, align 4
  store i32 %1105, ptr %PC, align 4
  %1106 = add i32 %1105, 2
  store i32 %1106, ptr %NEXT_PC, align 4
  %1107 = load i32, ptr %NEXT_PC, align 4
  %1108 = sub i32 %1107, 84
  %1109 = load i32, ptr %NEXT_PC, align 4
  %1110 = load ptr, ptr %MEMORY, align 4
  %1111 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1112 = load i8, ptr %1111, align 1
  %1113 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1114 = load i8, ptr %1113, align 1
  %1115 = or i8 %1114, %1112
  %1116 = icmp eq i8 %1115, 0
  %1117 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %1116) #4
  %1118 = zext i1 %1117 to i8
  store i8 %1118, ptr %BRANCH_TAKEN, align 1
  %1119 = select i1 %1117, i32 %1108, i32 %1109
  store i32 %1119, ptr %NEXT_PC, align 4
  store ptr %1110, ptr %MEMORY, align 4
  %1120 = load i8, ptr %BRANCH_TAKEN, align 1
  %1121 = icmp eq i8 %1120, 1
  br i1 %1121, label %317, label %1122

1122:                                             ; preds = %1104
  %1123 = load i32, ptr %NEXT_PC, align 4
  store i32 %1123, ptr %PC, align 4
  %1124 = add i32 %1123, 2
  store i32 %1124, ptr %NEXT_PC, align 4
  %1125 = load i32, ptr %NEXT_PC, align 4
  %1126 = add i32 %1125, 5
  %1127 = load i32, ptr %NEXT_PC, align 4
  %1128 = load ptr, ptr %MEMORY, align 4
  %1129 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1130 = load i8, ptr %1129, align 1
  %1131 = icmp ne i8 %1130, 0
  %1132 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1131) #4
  %1133 = zext i1 %1132 to i8
  store i8 %1133, ptr %BRANCH_TAKEN, align 1
  %1134 = select i1 %1132, i32 %1126, i32 %1127
  store i32 %1134, ptr %NEXT_PC, align 4
  store ptr %1128, ptr %MEMORY, align 4
  %1135 = load i8, ptr %BRANCH_TAKEN, align 1
  %1136 = icmp eq i8 %1135, 1
  br i1 %1136, label %1137, label %1175

1137:                                             ; preds = %1212, %1122
  %1138 = load i32, ptr %NEXT_PC, align 4
  store i32 %1138, ptr %PC, align 4
  %1139 = add i32 %1138, 2
  store i32 %1139, ptr %NEXT_PC, align 4
  %1140 = load i32, ptr %EAX, align 4
  %1141 = load i32, ptr %ECX, align 4
  %1142 = load ptr, ptr %MEMORY, align 4
  %1143 = sub i32 %1140, %1141
  %1144 = icmp ult i32 %1140, %1141
  %1145 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1144, i32 noundef %1140, i32 noundef %1141, i32 noundef %1143) #3
  %1146 = zext i1 %1145 to i8
  %1147 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1146, ptr %1147, align 1
  %1148 = trunc i32 %1143 to i8
  %1149 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1148)
  %1150 = and i8 %1149, 1
  %1151 = xor i8 %1150, 1
  %1152 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1151, ptr %1152, align 1
  %1153 = xor i32 %1143, %1140
  %1154 = xor i32 %1153, %1141
  %1155 = trunc i32 %1154 to i8
  %1156 = lshr i8 %1155, 4
  %1157 = and i8 %1156, 1
  %1158 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1157, ptr %1158, align 1
  %1159 = icmp eq i32 %1140, %1141
  %1160 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1159, i32 noundef %1140, i32 noundef %1141, i32 noundef %1143) #3
  %1161 = zext i1 %1160 to i8
  %1162 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1161, ptr %1162, align 1
  %1163 = icmp slt i32 %1143, 0
  %1164 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1163, i32 noundef %1140, i32 noundef %1141, i32 noundef %1143) #3
  %1165 = zext i1 %1164 to i8
  %1166 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1165, ptr %1166, align 1
  %1167 = xor i32 %1141, %1140
  %1168 = lshr i32 %1167, 31
  %1169 = lshr i32 %1153, 31
  %1170 = add nuw nsw i32 %1169, %1168
  %1171 = icmp eq i32 %1170, 2
  %1172 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1171, i32 noundef %1140, i32 noundef %1141, i32 noundef %1143) #3
  %1173 = zext i1 %1172 to i8
  %1174 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1173, ptr %1174, align 1
  store ptr %1142, ptr %MEMORY, align 4
  br label %1230

1175:                                             ; preds = %1122
  %1176 = load i32, ptr %NEXT_PC, align 4
  store i32 %1176, ptr %PC, align 4
  %1177 = add i32 %1176, 3
  store i32 %1177, ptr %NEXT_PC, align 4
  %1178 = load i32, ptr %ESI, align 4
  %1179 = load ptr, ptr %MEMORY, align 4
  %1180 = sub i32 %1178, -1
  %1181 = icmp ult i32 %1178, -1
  %1182 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1181, i32 noundef %1178, i32 noundef -1, i32 noundef %1180) #3
  %1183 = zext i1 %1182 to i8
  %1184 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1183, ptr %1184, align 1
  %1185 = trunc i32 %1180 to i8
  %1186 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1185)
  %1187 = and i8 %1186, 1
  %1188 = xor i8 %1187, 1
  %1189 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1188, ptr %1189, align 1
  %1190 = xor i32 %1180, %1178
  %1191 = xor i32 %1190, -1
  %1192 = trunc i32 %1191 to i8
  %1193 = lshr i8 %1192, 4
  %1194 = and i8 %1193, 1
  %1195 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1194, ptr %1195, align 1
  %1196 = icmp eq i32 %1178, -1
  %1197 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1196, i32 noundef %1178, i32 noundef -1, i32 noundef %1180) #3
  %1198 = zext i1 %1197 to i8
  %1199 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1198, ptr %1199, align 1
  %1200 = icmp slt i32 %1180, 0
  %1201 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1200, i32 noundef %1178, i32 noundef -1, i32 noundef %1180) #3
  %1202 = zext i1 %1201 to i8
  %1203 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1202, ptr %1203, align 1
  %1204 = xor i32 -1, %1178
  %1205 = lshr i32 %1204, 31
  %1206 = lshr i32 %1190, 31
  %1207 = add nuw nsw i32 %1206, %1205
  %1208 = icmp eq i32 %1207, 2
  %1209 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1208, i32 noundef %1178, i32 noundef -1, i32 noundef %1180) #3
  %1210 = zext i1 %1209 to i8
  %1211 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1210, ptr %1211, align 1
  store ptr %1179, ptr %MEMORY, align 4
  br label %1212

1212:                                             ; preds = %1175
  %1213 = load i32, ptr %NEXT_PC, align 4
  store i32 %1213, ptr %PC, align 4
  %1214 = add i32 %1213, 2
  store i32 %1214, ptr %NEXT_PC, align 4
  %1215 = load i32, ptr %NEXT_PC, align 4
  %1216 = sub i32 %1215, 91
  %1217 = load i32, ptr %NEXT_PC, align 4
  %1218 = load ptr, ptr %MEMORY, align 4
  %1219 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1220 = load i8, ptr %1219, align 1
  %1221 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1222 = load i8, ptr %1221, align 1
  %1223 = or i8 %1222, %1220
  %1224 = icmp eq i8 %1223, 0
  %1225 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %1224) #4
  %1226 = zext i1 %1225 to i8
  store i8 %1226, ptr %BRANCH_TAKEN, align 1
  %1227 = select i1 %1225, i32 %1216, i32 %1217
  store i32 %1227, ptr %NEXT_PC, align 4
  store ptr %1218, ptr %MEMORY, align 4
  %1228 = load i8, ptr %BRANCH_TAKEN, align 1
  %1229 = icmp eq i8 %1228, 1
  br i1 %1229, label %317, label %1137

1230:                                             ; preds = %1137
  %1231 = load i32, ptr %NEXT_PC, align 4
  store i32 %1231, ptr %PC, align 4
  %1232 = add i32 %1231, 2
  store i32 %1232, ptr %NEXT_PC, align 4
  %1233 = load i32, ptr %NEXT_PC, align 4
  %1234 = sub i32 %1233, 95
  %1235 = load i32, ptr %NEXT_PC, align 4
  %1236 = load ptr, ptr %MEMORY, align 4
  %1237 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1238 = load i8, ptr %1237, align 1
  %1239 = icmp ne i8 %1238, 0
  %1240 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1239) #4
  %1241 = zext i1 %1240 to i8
  store i8 %1241, ptr %BRANCH_TAKEN, align 1
  %1242 = select i1 %1240, i32 %1234, i32 %1235
  store i32 %1242, ptr %NEXT_PC, align 4
  store ptr %1236, ptr %MEMORY, align 4
  %1243 = load i8, ptr %BRANCH_TAKEN, align 1
  %1244 = icmp eq i8 %1243, 1
  br i1 %1244, label %317, label %1245

1245:                                             ; preds = %1230
  %1246 = load i32, ptr %NEXT_PC, align 4
  store i32 %1246, ptr %PC, align 4
  %1247 = add i32 %1246, 2
  store i32 %1247, ptr %NEXT_PC, align 4
  %1248 = load i32, ptr %NEXT_PC, align 4
  %1249 = add i32 %1248, 4
  %1250 = load i32, ptr %NEXT_PC, align 4
  %1251 = load ptr, ptr %MEMORY, align 4
  %1252 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1253 = load i8, ptr %1252, align 1
  %1254 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1255 = load i8, ptr %1254, align 1
  %1256 = or i8 %1255, %1253
  %1257 = icmp eq i8 %1256, 0
  %1258 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %1257) #4
  %1259 = zext i1 %1258 to i8
  store i8 %1259, ptr %BRANCH_TAKEN, align 1
  %1260 = select i1 %1258, i32 %1249, i32 %1250
  store i32 %1260, ptr %NEXT_PC, align 4
  store ptr %1251, ptr %MEMORY, align 4
  %1261 = load i8, ptr %BRANCH_TAKEN, align 1
  %1262 = icmp eq i8 %1261, 1
  br i1 %1262, label %1263, label %1275

1263:                                             ; preds = %1313, %1245
  %1264 = load i32, ptr %NEXT_PC, align 4
  store i32 %1264, ptr %PC, align 4
  %1265 = add i32 %1264, 1
  store i32 %1265, ptr %NEXT_PC, align 4
  %1266 = load i32, ptr %ESI, align 4
  %1267 = load ptr, ptr %MEMORY, align 4
  %1268 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1269 = load i32, ptr %1268, align 8
  %1270 = add i32 %1269, -4
  %1271 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1272 = load i32, ptr %1271, align 8
  %1273 = add i32 %1270, %1272
  %1274 = call noundef ptr @__remill_write_memory_32(ptr noundef %1267, i32 noundef %1273, i32 noundef %1266) #3
  store i32 %1270, ptr %1268, align 8
  store ptr %1274, ptr %MEMORY, align 4
  br label %1328

1275:                                             ; preds = %1245
  %1276 = load i32, ptr %NEXT_PC, align 4
  store i32 %1276, ptr %PC, align 4
  %1277 = add i32 %1276, 2
  store i32 %1277, ptr %NEXT_PC, align 4
  %1278 = load i32, ptr %ESI, align 4
  %1279 = load i32, ptr %EDX, align 4
  %1280 = load ptr, ptr %MEMORY, align 4
  %1281 = sub i32 %1278, %1279
  %1282 = icmp ult i32 %1278, %1279
  %1283 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1282, i32 noundef %1278, i32 noundef %1279, i32 noundef %1281) #3
  %1284 = zext i1 %1283 to i8
  %1285 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1284, ptr %1285, align 1
  %1286 = trunc i32 %1281 to i8
  %1287 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1286)
  %1288 = and i8 %1287, 1
  %1289 = xor i8 %1288, 1
  %1290 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1289, ptr %1290, align 1
  %1291 = xor i32 %1281, %1278
  %1292 = xor i32 %1291, %1279
  %1293 = trunc i32 %1292 to i8
  %1294 = lshr i8 %1293, 4
  %1295 = and i8 %1294, 1
  %1296 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1295, ptr %1296, align 1
  %1297 = icmp eq i32 %1278, %1279
  %1298 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1297, i32 noundef %1278, i32 noundef %1279, i32 noundef %1281) #3
  %1299 = zext i1 %1298 to i8
  %1300 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1299, ptr %1300, align 1
  %1301 = icmp slt i32 %1281, 0
  %1302 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1301, i32 noundef %1278, i32 noundef %1279, i32 noundef %1281) #3
  %1303 = zext i1 %1302 to i8
  %1304 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1303, ptr %1304, align 1
  %1305 = xor i32 %1279, %1278
  %1306 = lshr i32 %1305, 31
  %1307 = lshr i32 %1291, 31
  %1308 = add nuw nsw i32 %1307, %1306
  %1309 = icmp eq i32 %1308, 2
  %1310 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1309, i32 noundef %1278, i32 noundef %1279, i32 noundef %1281) #3
  %1311 = zext i1 %1310 to i8
  %1312 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1311, ptr %1312, align 1
  store ptr %1280, ptr %MEMORY, align 4
  br label %1313

1313:                                             ; preds = %1275
  %1314 = load i32, ptr %NEXT_PC, align 4
  store i32 %1314, ptr %PC, align 4
  %1315 = add i32 %1314, 2
  store i32 %1315, ptr %NEXT_PC, align 4
  %1316 = load i32, ptr %NEXT_PC, align 4
  %1317 = sub i32 %1316, 101
  %1318 = load i32, ptr %NEXT_PC, align 4
  %1319 = load ptr, ptr %MEMORY, align 4
  %1320 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1321 = load i8, ptr %1320, align 1
  %1322 = icmp ne i8 %1321, 0
  %1323 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1322) #4
  %1324 = zext i1 %1323 to i8
  store i8 %1324, ptr %BRANCH_TAKEN, align 1
  %1325 = select i1 %1323, i32 %1317, i32 %1318
  store i32 %1325, ptr %NEXT_PC, align 4
  store ptr %1319, ptr %MEMORY, align 4
  %1326 = load i8, ptr %BRANCH_TAKEN, align 1
  %1327 = icmp eq i8 %1326, 1
  br i1 %1327, label %317, label %1263

1328:                                             ; preds = %1263
  %1329 = load i32, ptr %NEXT_PC, align 4
  store i32 %1329, ptr %PC, align 4
  %1330 = add i32 %1329, 6
  store i32 %1330, ptr %NEXT_PC, align 4
  %1331 = load i32, ptr %DSBASE, align 4
  %1332 = add i32 11778140, %1331
  %1333 = load i32, ptr %NEXT_PC, align 4
  %1334 = load ptr, ptr %MEMORY, align 4
  %1335 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1336 = load i32, ptr %1335, align 8
  %1337 = add i32 %1336, -4
  %1338 = call noundef i32 @__remill_read_memory_32(ptr noundef %1334, i32 noundef %1332) #3
  %1339 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1340 = load i32, ptr %1339, align 8
  %1341 = add i32 %1340, %1337
  %1342 = call noundef ptr @__remill_write_memory_32(ptr noundef %1334, i32 noundef %1341, i32 noundef %1333) #3
  store i32 %1337, ptr %1335, align 8
  %1343 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1338, ptr %1343, align 8
  store i32 %1338, ptr %NEXT_PC, align 4
  store i32 %1333, ptr %RETURN_PC, align 4
  store ptr %1342, ptr %MEMORY, align 4
  %1344 = load ptr, ptr %MEMORY, align 4
  %1345 = load i32, ptr %PC, align 4
  %1346 = call ptr @__remill_function_call(ptr %state, i32 %1345, ptr %1344)
  br label %1347

1347:                                             ; preds = %1328
  %1348 = load i32, ptr %RETURN_PC, align 4
  store i32 %1348, ptr %NEXT_PC, align 4
  br label %1349

1349:                                             ; preds = %1347
  %1350 = load i32, ptr %NEXT_PC, align 4
  store i32 %1350, ptr %PC, align 4
  %1351 = add i32 %1350, 3
  store i32 %1351, ptr %NEXT_PC, align 4
  %1352 = load i32, ptr %ESP, align 4
  %1353 = load ptr, ptr %MEMORY, align 4
  %1354 = add i32 4, %1352
  store i32 %1354, ptr %ESP, align 4
  %1355 = icmp ult i32 %1354, %1352
  %1356 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1355, i32 noundef %1352, i32 noundef 4, i32 noundef %1354) #3
  %1357 = zext i1 %1356 to i8
  %1358 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1357, ptr %1358, align 1
  %1359 = trunc i32 %1354 to i8
  %1360 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1359)
  %1361 = and i8 %1360, 1
  %1362 = xor i8 %1361, 1
  %1363 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1362, ptr %1363, align 1
  %1364 = xor i32 %1354, %1352
  %1365 = xor i32 %1364, 4
  %1366 = trunc i32 %1365 to i8
  %1367 = lshr i8 %1366, 4
  %1368 = and i8 %1367, 1
  %1369 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1368, ptr %1369, align 1
  %1370 = icmp eq i32 %1354, 0
  %1371 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1370, i32 noundef %1352, i32 noundef 4, i32 noundef %1354) #3
  %1372 = zext i1 %1371 to i8
  %1373 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1372, ptr %1373, align 1
  %1374 = icmp slt i32 %1354, 0
  %1375 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1374, i32 noundef %1352, i32 noundef 4, i32 noundef %1354) #3
  %1376 = zext i1 %1375 to i8
  %1377 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1376, ptr %1377, align 1
  %1378 = lshr i32 %1364, 31
  %1379 = xor i32 %1354, 4
  %1380 = lshr i32 %1379, 31
  %1381 = add nuw nsw i32 %1378, %1380
  %1382 = icmp eq i32 %1381, 2
  %1383 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1382, i32 noundef %1352, i32 noundef 4, i32 noundef %1354) #3
  %1384 = zext i1 %1383 to i8
  %1385 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1384, ptr %1385, align 1
  store ptr %1353, ptr %MEMORY, align 4
  br label %1386

1386:                                             ; preds = %1349
  %1387 = load i32, ptr %NEXT_PC, align 4
  store i32 %1387, ptr %PC, align 4
  %1388 = add i32 %1387, 3
  store i32 %1388, ptr %NEXT_PC, align 4
  %1389 = load i32, ptr %EBP, align 4
  %1390 = load i32, ptr %SSBASE, align 4
  %1391 = sub i32 %1389, 8
  %1392 = add i32 %1391, %1390
  %1393 = load i32, ptr %EAX, align 4
  %1394 = load ptr, ptr %MEMORY, align 4
  %1395 = call noundef ptr @__remill_write_memory_32(ptr noundef %1394, i32 noundef %1392, i32 noundef %1393) #3
  store ptr %1395, ptr %MEMORY, align 4
  br label %1396

1396:                                             ; preds = %1386
  %1397 = load i32, ptr %NEXT_PC, align 4
  store i32 %1397, ptr %PC, align 4
  %1398 = add i32 %1397, 2
  store i32 %1398, ptr %NEXT_PC, align 4
  %1399 = load i32, ptr %EAX, align 4
  %1400 = load i32, ptr %EAX, align 4
  %1401 = load ptr, ptr %MEMORY, align 4
  %1402 = and i32 %1400, %1399
  %1403 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1403, align 1
  %1404 = trunc i32 %1402 to i8
  %1405 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1404)
  %1406 = and i8 %1405, 1
  %1407 = xor i8 %1406, 1
  %1408 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1407, ptr %1408, align 1
  %1409 = icmp eq i32 %1402, 0
  %1410 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1409, i32 noundef %1399, i32 noundef %1400, i32 noundef %1402) #3
  %1411 = zext i1 %1410 to i8
  %1412 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1411, ptr %1412, align 1
  %1413 = icmp slt i32 %1402, 0
  %1414 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1413, i32 noundef %1399, i32 noundef %1400, i32 noundef %1402) #3
  %1415 = zext i1 %1414 to i8
  %1416 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1415, ptr %1416, align 1
  %1417 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1417, align 1
  %1418 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1418, align 1
  %1419 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1419, ptr %1418, align 1
  store ptr %1401, ptr %MEMORY, align 4
  br label %1420

1420:                                             ; preds = %1396
  %1421 = load i32, ptr %NEXT_PC, align 4
  store i32 %1421, ptr %PC, align 4
  %1422 = add i32 %1421, 2
  store i32 %1422, ptr %NEXT_PC, align 4
  %1423 = load i32, ptr %NEXT_PC, align 4
  %1424 = add i32 %1423, 19
  %1425 = load i32, ptr %NEXT_PC, align 4
  %1426 = load ptr, ptr %MEMORY, align 4
  %1427 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1428 = load i8, ptr %1427, align 1
  %1429 = icmp eq i8 %1428, 0
  %1430 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1429) #4
  %1431 = zext i1 %1430 to i8
  store i8 %1431, ptr %BRANCH_TAKEN, align 1
  %1432 = select i1 %1430, i32 %1424, i32 %1425
  store i32 %1432, ptr %NEXT_PC, align 4
  store ptr %1426, ptr %MEMORY, align 4
  %1433 = load i8, ptr %BRANCH_TAKEN, align 1
  %1434 = icmp eq i8 %1433, 1
  br i1 %1434, label %1435, label %1441

1435:                                             ; preds = %1420
  %1436 = load i32, ptr %NEXT_PC, align 4
  store i32 %1436, ptr %PC, align 4
  %1437 = add i32 %1436, 3
  store i32 %1437, ptr %NEXT_PC, align 4
  %1438 = load i32, ptr %EAX, align 4
  %1439 = add i32 %1438, 8
  %1440 = load ptr, ptr %MEMORY, align 4
  store i32 %1439, ptr %ECX, align 4
  store ptr %1440, ptr %MEMORY, align 4
  br label %1561

1441:                                             ; preds = %1420
  %1442 = load i32, ptr %NEXT_PC, align 4
  store i32 %1442, ptr %PC, align 4
  %1443 = add i32 %1442, 5
  store i32 %1443, ptr %NEXT_PC, align 4
  %1444 = load ptr, ptr %MEMORY, align 4
  %1445 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1446 = load i32, ptr %1445, align 8
  %1447 = add i32 %1446, -4
  %1448 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1449 = load i32, ptr %1448, align 8
  %1450 = add i32 %1447, %1449
  %1451 = call noundef ptr @__remill_write_memory_32(ptr noundef %1444, i32 noundef %1450, i32 noundef 2144050646) #3
  store i32 %1447, ptr %1445, align 8
  store ptr %1451, ptr %MEMORY, align 4
  br label %1452

1452:                                             ; preds = %1441
  %1453 = load i32, ptr %NEXT_PC, align 4
  store i32 %1453, ptr %PC, align 4
  %1454 = add i32 %1453, 5
  store i32 %1454, ptr %NEXT_PC, align 4
  %1455 = load i32, ptr %NEXT_PC, align 4
  %1456 = sub i32 %1455, 292845
  %1457 = load i32, ptr %NEXT_PC, align 4
  %1458 = load ptr, ptr %MEMORY, align 4
  %1459 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1460 = load i32, ptr %1459, align 8
  %1461 = add i32 %1460, -4
  %1462 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1463 = load i32, ptr %1462, align 8
  %1464 = add i32 %1461, %1463
  %1465 = call noundef ptr @__remill_write_memory_32(ptr noundef %1458, i32 noundef %1464, i32 noundef %1457) #3
  store i32 %1461, ptr %1459, align 8
  %1466 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1456, ptr %1466, align 8
  store i32 %1456, ptr %NEXT_PC, align 4
  store i32 %1457, ptr %RETURN_PC, align 4
  store ptr %1465, ptr %MEMORY, align 4
  %1467 = load ptr, ptr %MEMORY, align 4
  %1468 = load i32, ptr %PC, align 4
  %1469 = call ptr @sub_a3d040(ptr %state, i32 %1468, ptr %1467)
  %1470 = load i32, ptr %RETURN_PC, align 4
  store i32 %1470, ptr %NEXT_PC, align 4
  br label %1471

1471:                                             ; preds = %1452
  %1472 = load i32, ptr %NEXT_PC, align 4
  store i32 %1472, ptr %PC, align 4
  %1473 = add i32 %1472, 2
  store i32 %1473, ptr %NEXT_PC, align 4
  %1474 = load i32, ptr %EAX, align 4
  %1475 = load i32, ptr %EAX, align 4
  %1476 = load ptr, ptr %MEMORY, align 4
  %1477 = xor i32 %1475, %1474
  store i32 %1477, ptr %EAX, align 4
  %1478 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1478, align 1
  %1479 = trunc i32 %1477 to i8
  %1480 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1479)
  %1481 = and i8 %1480, 1
  %1482 = xor i8 %1481, 1
  %1483 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1482, ptr %1483, align 1
  %1484 = icmp eq i32 %1474, %1475
  %1485 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1484, i32 noundef %1474, i32 noundef %1475, i32 noundef %1477) #3
  %1486 = zext i1 %1485 to i8
  %1487 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1486, ptr %1487, align 1
  %1488 = icmp slt i32 %1477, 0
  %1489 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1488, i32 noundef %1474, i32 noundef %1475, i32 noundef %1477) #3
  %1490 = zext i1 %1489 to i8
  %1491 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1490, ptr %1491, align 1
  %1492 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1492, align 1
  %1493 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1493, align 1
  %1494 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1494, ptr %1493, align 1
  store ptr %1476, ptr %MEMORY, align 4
  br label %1495

1495:                                             ; preds = %1471
  %1496 = load i32, ptr %NEXT_PC, align 4
  store i32 %1496, ptr %PC, align 4
  %1497 = add i32 %1496, 1
  store i32 %1497, ptr %NEXT_PC, align 4
  %1498 = load ptr, ptr %MEMORY, align 4
  %1499 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1500 = load i32, ptr %1499, align 8
  %1501 = add i32 %1500, 4
  store i32 %1501, ptr %1499, align 8
  %1502 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1503 = load i32, ptr %1502, align 8
  %1504 = add i32 %1503, %1500
  %1505 = call noundef i32 @__remill_read_memory_32(ptr noundef %1498, i32 noundef %1504) #3
  store i32 %1505, ptr %EDI, align 4
  store ptr %1498, ptr %MEMORY, align 4
  br label %1506

1506:                                             ; preds = %1495
  %1507 = load i32, ptr %NEXT_PC, align 4
  store i32 %1507, ptr %PC, align 4
  %1508 = add i32 %1507, 1
  store i32 %1508, ptr %NEXT_PC, align 4
  %1509 = load ptr, ptr %MEMORY, align 4
  %1510 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1511 = load i32, ptr %1510, align 8
  %1512 = add i32 %1511, 4
  store i32 %1512, ptr %1510, align 8
  %1513 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1514 = load i32, ptr %1513, align 8
  %1515 = add i32 %1514, %1511
  %1516 = call noundef i32 @__remill_read_memory_32(ptr noundef %1509, i32 noundef %1515) #3
  store i32 %1516, ptr %ESI, align 4
  store ptr %1509, ptr %MEMORY, align 4
  br label %1517

1517:                                             ; preds = %1506
  %1518 = load i32, ptr %NEXT_PC, align 4
  store i32 %1518, ptr %PC, align 4
  %1519 = add i32 %1518, 1
  store i32 %1519, ptr %NEXT_PC, align 4
  %1520 = load ptr, ptr %MEMORY, align 4
  %1521 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1522 = load i32, ptr %1521, align 8
  %1523 = add i32 %1522, 4
  store i32 %1523, ptr %1521, align 8
  %1524 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1525 = load i32, ptr %1524, align 8
  %1526 = add i32 %1525, %1522
  %1527 = call noundef i32 @__remill_read_memory_32(ptr noundef %1520, i32 noundef %1526) #3
  store i32 %1527, ptr %EBX, align 4
  store ptr %1520, ptr %MEMORY, align 4
  br label %1528

1528:                                             ; preds = %1517
  %1529 = load i32, ptr %NEXT_PC, align 4
  store i32 %1529, ptr %PC, align 4
  %1530 = add i32 %1529, 2
  store i32 %1530, ptr %NEXT_PC, align 4
  %1531 = load i32, ptr %EBP, align 4
  %1532 = load ptr, ptr %MEMORY, align 4
  store i32 %1531, ptr %ESP, align 4
  store ptr %1532, ptr %MEMORY, align 4
  br label %1533

1533:                                             ; preds = %1528
  %1534 = load i32, ptr %NEXT_PC, align 4
  store i32 %1534, ptr %PC, align 4
  %1535 = add i32 %1534, 1
  store i32 %1535, ptr %NEXT_PC, align 4
  %1536 = load ptr, ptr %MEMORY, align 4
  %1537 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1538 = load i32, ptr %1537, align 8
  %1539 = add i32 %1538, 4
  store i32 %1539, ptr %1537, align 8
  %1540 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1541 = load i32, ptr %1540, align 8
  %1542 = add i32 %1541, %1538
  %1543 = call noundef i32 @__remill_read_memory_32(ptr noundef %1536, i32 noundef %1542) #3
  store i32 %1543, ptr %EBP, align 4
  store ptr %1536, ptr %MEMORY, align 4
  br label %1544

1544:                                             ; preds = %1533
  %1545 = load i32, ptr %NEXT_PC, align 4
  store i32 %1545, ptr %PC, align 4
  %1546 = add i32 %1545, 1
  store i32 %1546, ptr %NEXT_PC, align 4
  %1547 = load ptr, ptr %MEMORY, align 4
  %1548 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1549 = load i32, ptr %1548, align 8
  %1550 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1551 = load i32, ptr %1550, align 8
  %1552 = add i32 %1551, %1549
  %1553 = call noundef i32 @__remill_read_memory_32(ptr noundef %1547, i32 noundef %1552) #3
  %1554 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1553, ptr %1554, align 8
  store i32 %1553, ptr %NEXT_PC, align 4
  %1555 = load i32, ptr %1548, align 8
  %1556 = add i32 %1555, 4
  store i32 %1556, ptr %1548, align 8
  store ptr %1547, ptr %MEMORY, align 4
  %1557 = load i32, ptr %NEXT_PC, align 4
  store i32 %1557, ptr %PC, align 4
  %1558 = load ptr, ptr %MEMORY, align 4
  %1559 = load i32, ptr %PC, align 4
  %1560 = tail call ptr @__remill_function_return(ptr %state, i32 %1559, ptr %1558)
  ret ptr %1560

1561:                                             ; preds = %1435
  %1562 = load i32, ptr %NEXT_PC, align 4
  store i32 %1562, ptr %PC, align 4
  %1563 = add i32 %1562, 2
  store i32 %1563, ptr %NEXT_PC, align 4
  %1564 = load i32, ptr %EDX, align 4
  %1565 = load i32, ptr %EDX, align 4
  %1566 = load ptr, ptr %MEMORY, align 4
  %1567 = xor i32 %1565, %1564
  store i32 %1567, ptr %EDX, align 4
  %1568 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1568, align 1
  %1569 = trunc i32 %1567 to i8
  %1570 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1569)
  %1571 = and i8 %1570, 1
  %1572 = xor i8 %1571, 1
  %1573 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1572, ptr %1573, align 1
  %1574 = icmp eq i32 %1564, %1565
  %1575 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1574, i32 noundef %1564, i32 noundef %1565, i32 noundef %1567) #3
  %1576 = zext i1 %1575 to i8
  %1577 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1576, ptr %1577, align 1
  %1578 = icmp slt i32 %1567, 0
  %1579 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1578, i32 noundef %1564, i32 noundef %1565, i32 noundef %1567) #3
  %1580 = zext i1 %1579 to i8
  %1581 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1580, ptr %1581, align 1
  %1582 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1582, align 1
  %1583 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1583, align 1
  %1584 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1584, ptr %1583, align 1
  store ptr %1566, ptr %MEMORY, align 4
  br label %1585

1585:                                             ; preds = %1561
  %1586 = load i32, ptr %NEXT_PC, align 4
  store i32 %1586, ptr %PC, align 4
  %1587 = add i32 %1586, 2
  store i32 %1587, ptr %NEXT_PC, align 4
  %1588 = load i32, ptr %ECX, align 4
  %1589 = load ptr, ptr %MEMORY, align 4
  store i32 %1588, ptr %EAX, align 4
  store ptr %1589, ptr %MEMORY, align 4
  br label %1590

1590:                                             ; preds = %1585
  %1591 = load i32, ptr %NEXT_PC, align 4
  store i32 %1591, ptr %PC, align 4
  %1592 = add i32 %1591, 3
  store i32 %1592, ptr %NEXT_PC, align 4
  %1593 = load i32, ptr %EBP, align 4
  %1594 = load i32, ptr %SSBASE, align 4
  %1595 = sub i32 %1593, 4
  %1596 = add i32 %1595, %1594
  %1597 = load i32, ptr %ECX, align 4
  %1598 = load ptr, ptr %MEMORY, align 4
  %1599 = call noundef ptr @__remill_write_memory_32(ptr noundef %1598, i32 noundef %1596, i32 noundef %1597) #3
  store ptr %1599, ptr %MEMORY, align 4
  br label %1600

1600:                                             ; preds = %1590
  %1601 = load i32, ptr %NEXT_PC, align 4
  store i32 %1601, ptr %PC, align 4
  %1602 = add i32 %1601, 2
  store i32 %1602, ptr %NEXT_PC, align 4
  %1603 = load i32, ptr %EBX, align 4
  %1604 = load i32, ptr %NEXT_PC, align 4
  %1605 = load ptr, ptr %MEMORY, align 4
  %1606 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %1607 = load i32, ptr %1606, align 8
  %1608 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %1609 = load i32, ptr %1608, align 8
  %1610 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1604, ptr %1610, align 8
  %1611 = icmp eq i32 %1603, 0
  br i1 %1611, label %1612, label %1614

1612:                                             ; preds = %1600
  %1613 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1604, ptr noundef %1605) #4
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

1614:                                             ; preds = %1600
  %1615 = zext i32 %1603 to i64
  %1616 = zext i32 %1609 to i64
  %1617 = shl nuw i64 %1616, 32
  %1618 = zext i32 %1607 to i64
  %1619 = or disjoint i64 %1617, %1618
  %1620 = freeze i64 %1619
  %1621 = freeze i64 %1615
  %1622 = udiv i64 %1620, %1621
  %1623 = icmp ult i64 %1622, 4294967296
  br i1 %1623, label %1626, label %1624

1624:                                             ; preds = %1614
  %1625 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %1604, ptr noundef %1605) #4
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

1626:                                             ; preds = %1614
  %1627 = trunc nuw i64 %1622 to i32
  %1628 = mul i64 %1622, %1621
  %1629 = sub i64 %1620, %1628
  %1630 = trunc nuw i64 %1629 to i32
  store i32 %1627, ptr %1606, align 8
  store i32 %1630, ptr %1608, align 8
  %1631 = call zeroext i8 @__remill_undefined_8() #4
  %1632 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1631, ptr %1632, align 1
  %1633 = call zeroext i8 @__remill_undefined_8() #4
  %1634 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1633, ptr %1634, align 1
  %1635 = call zeroext i8 @__remill_undefined_8() #4
  %1636 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1635, ptr %1636, align 1
  %1637 = call zeroext i8 @__remill_undefined_8() #4
  %1638 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1637, ptr %1638, align 1
  %1639 = call zeroext i8 @__remill_undefined_8() #4
  %1640 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1639, ptr %1640, align 1
  %1641 = call zeroext i8 @__remill_undefined_8() #4
  %1642 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1641, ptr %1642, align 1
  br label %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit

_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit: ; preds = %1626, %1624, %1612
  %1643 = phi ptr [ %1613, %1612 ], [ %1625, %1624 ], [ %1605, %1626 ]
  store ptr %1643, ptr %MEMORY, align 4
  br label %1644

1644:                                             ; preds = %_ZN12_GLOBAL__N_19DIVedxeaxI2RnIjLb1EEEEP6MemoryS4_R5StateT_2InIjE.exit
  %1645 = load i32, ptr %NEXT_PC, align 4
  store i32 %1645, ptr %PC, align 4
  %1646 = add i32 %1645, 2
  store i32 %1646, ptr %NEXT_PC, align 4
  %1647 = load i32, ptr %EDX, align 4
  %1648 = load i32, ptr %EDX, align 4
  %1649 = load ptr, ptr %MEMORY, align 4
  %1650 = and i32 %1648, %1647
  %1651 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1651, align 1
  %1652 = trunc i32 %1650 to i8
  %1653 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1652)
  %1654 = and i8 %1653, 1
  %1655 = xor i8 %1654, 1
  %1656 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1655, ptr %1656, align 1
  %1657 = icmp eq i32 %1650, 0
  %1658 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1657, i32 noundef %1647, i32 noundef %1648, i32 noundef %1650) #3
  %1659 = zext i1 %1658 to i8
  %1660 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1659, ptr %1660, align 1
  %1661 = icmp slt i32 %1650, 0
  %1662 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1661, i32 noundef %1647, i32 noundef %1648, i32 noundef %1650) #3
  %1663 = zext i1 %1662 to i8
  %1664 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1663, ptr %1664, align 1
  %1665 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1665, align 1
  %1666 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1666, align 1
  %1667 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1667, ptr %1666, align 1
  store ptr %1649, ptr %MEMORY, align 4
  br label %1668

1668:                                             ; preds = %1644
  %1669 = load i32, ptr %NEXT_PC, align 4
  store i32 %1669, ptr %PC, align 4
  %1670 = add i32 %1669, 2
  store i32 %1670, ptr %NEXT_PC, align 4
  %1671 = load i32, ptr %NEXT_PC, align 4
  %1672 = add i32 %1671, 7
  %1673 = load i32, ptr %NEXT_PC, align 4
  %1674 = load ptr, ptr %MEMORY, align 4
  %1675 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1676 = load i8, ptr %1675, align 1
  %1677 = icmp ne i8 %1676, 0
  %1678 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1677) #4
  %1679 = zext i1 %1678 to i8
  store i8 %1679, ptr %BRANCH_TAKEN, align 1
  %1680 = select i1 %1678, i32 %1672, i32 %1673
  store i32 %1680, ptr %NEXT_PC, align 4
  store ptr %1674, ptr %MEMORY, align 4
  %1681 = load i8, ptr %BRANCH_TAKEN, align 1
  %1682 = icmp eq i8 %1681, 1
  br i1 %1682, label %1683, label %1692

1683:                                             ; preds = %1768, %1668
  %1684 = load i32, ptr %NEXT_PC, align 4
  store i32 %1684, ptr %PC, align 4
  %1685 = add i32 %1684, 3
  store i32 %1685, ptr %NEXT_PC, align 4
  %1686 = load i32, ptr %EBP, align 4
  %1687 = load i32, ptr %SSBASE, align 4
  %1688 = sub i32 %1686, 8
  %1689 = add i32 %1688, %1687
  %1690 = load ptr, ptr %MEMORY, align 4
  %1691 = call noundef i32 @__remill_read_memory_32(ptr noundef %1690, i32 noundef %1689) #3
  store i32 %1691, ptr %EAX, align 4
  store ptr %1690, ptr %MEMORY, align 4
  br label %1778

1692:                                             ; preds = %1668
  %1693 = load i32, ptr %NEXT_PC, align 4
  store i32 %1693, ptr %PC, align 4
  %1694 = add i32 %1693, 2
  store i32 %1694, ptr %NEXT_PC, align 4
  %1695 = load i32, ptr %EBX, align 4
  %1696 = load i32, ptr %EDX, align 4
  %1697 = load ptr, ptr %MEMORY, align 4
  %1698 = sub i32 %1695, %1696
  store i32 %1698, ptr %EBX, align 4
  %1699 = icmp ult i32 %1695, %1696
  %1700 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1699, i32 noundef %1695, i32 noundef %1696, i32 noundef %1698) #3
  %1701 = zext i1 %1700 to i8
  %1702 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1701, ptr %1702, align 1
  %1703 = trunc i32 %1698 to i8
  %1704 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1703)
  %1705 = and i8 %1704, 1
  %1706 = xor i8 %1705, 1
  %1707 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1706, ptr %1707, align 1
  %1708 = xor i32 %1698, %1695
  %1709 = xor i32 %1708, %1696
  %1710 = trunc i32 %1709 to i8
  %1711 = lshr i8 %1710, 4
  %1712 = and i8 %1711, 1
  %1713 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1712, ptr %1713, align 1
  %1714 = icmp eq i32 %1695, %1696
  %1715 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1714, i32 noundef %1695, i32 noundef %1696, i32 noundef %1698) #3
  %1716 = zext i1 %1715 to i8
  %1717 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1716, ptr %1717, align 1
  %1718 = icmp slt i32 %1698, 0
  %1719 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1718, i32 noundef %1695, i32 noundef %1696, i32 noundef %1698) #3
  %1720 = zext i1 %1719 to i8
  %1721 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1720, ptr %1721, align 1
  %1722 = xor i32 %1696, %1695
  %1723 = lshr i32 %1722, 31
  %1724 = lshr i32 %1708, 31
  %1725 = add nuw nsw i32 %1724, %1723
  %1726 = icmp eq i32 %1725, 2
  %1727 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1726, i32 noundef %1695, i32 noundef %1696, i32 noundef %1698) #3
  %1728 = zext i1 %1727 to i8
  %1729 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1728, ptr %1729, align 1
  store ptr %1697, ptr %MEMORY, align 4
  br label %1730

1730:                                             ; preds = %1692
  %1731 = load i32, ptr %NEXT_PC, align 4
  store i32 %1731, ptr %PC, align 4
  %1732 = add i32 %1731, 2
  store i32 %1732, ptr %NEXT_PC, align 4
  %1733 = load i32, ptr %ECX, align 4
  %1734 = load i32, ptr %EBX, align 4
  %1735 = load ptr, ptr %MEMORY, align 4
  %1736 = add i32 %1734, %1733
  store i32 %1736, ptr %ECX, align 4
  %1737 = icmp ult i32 %1736, %1733
  %1738 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1737, i32 noundef %1733, i32 noundef %1734, i32 noundef %1736) #3
  %1739 = zext i1 %1738 to i8
  %1740 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1739, ptr %1740, align 1
  %1741 = trunc i32 %1736 to i8
  %1742 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1741)
  %1743 = and i8 %1742, 1
  %1744 = xor i8 %1743, 1
  %1745 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1744, ptr %1745, align 1
  %1746 = xor i32 %1736, %1733
  %1747 = xor i32 %1746, %1734
  %1748 = trunc i32 %1747 to i8
  %1749 = lshr i8 %1748, 4
  %1750 = and i8 %1749, 1
  %1751 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1750, ptr %1751, align 1
  %1752 = icmp eq i32 %1736, 0
  %1753 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1752, i32 noundef %1733, i32 noundef %1734, i32 noundef %1736) #3
  %1754 = zext i1 %1753 to i8
  %1755 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1754, ptr %1755, align 1
  %1756 = icmp slt i32 %1736, 0
  %1757 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1756, i32 noundef %1733, i32 noundef %1734, i32 noundef %1736) #3
  %1758 = zext i1 %1757 to i8
  %1759 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1758, ptr %1759, align 1
  %1760 = lshr i32 %1746, 31
  %1761 = xor i32 %1736, %1734
  %1762 = lshr i32 %1761, 31
  %1763 = add nuw nsw i32 %1760, %1762
  %1764 = icmp eq i32 %1763, 2
  %1765 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1764, i32 noundef %1733, i32 noundef %1734, i32 noundef %1736) #3
  %1766 = zext i1 %1765 to i8
  %1767 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1766, ptr %1767, align 1
  store ptr %1735, ptr %MEMORY, align 4
  br label %1768

1768:                                             ; preds = %1730
  %1769 = load i32, ptr %NEXT_PC, align 4
  store i32 %1769, ptr %PC, align 4
  %1770 = add i32 %1769, 3
  store i32 %1770, ptr %NEXT_PC, align 4
  %1771 = load i32, ptr %EBP, align 4
  %1772 = load i32, ptr %SSBASE, align 4
  %1773 = sub i32 %1771, 4
  %1774 = add i32 %1773, %1772
  %1775 = load i32, ptr %ECX, align 4
  %1776 = load ptr, ptr %MEMORY, align 4
  %1777 = call noundef ptr @__remill_write_memory_32(ptr noundef %1776, i32 noundef %1774, i32 noundef %1775) #3
  store ptr %1777, ptr %MEMORY, align 4
  br label %1683

1778:                                             ; preds = %1683
  %1779 = load i32, ptr %NEXT_PC, align 4
  store i32 %1779, ptr %PC, align 4
  %1780 = add i32 %1779, 3
  store i32 %1780, ptr %NEXT_PC, align 4
  %1781 = load i32, ptr %ECX, align 4
  %1782 = load i32, ptr %DSBASE, align 4
  %1783 = sub i32 %1781, 4
  %1784 = add i32 %1783, %1782
  %1785 = load i32, ptr %ESI, align 4
  %1786 = load ptr, ptr %MEMORY, align 4
  %1787 = call noundef ptr @__remill_write_memory_32(ptr noundef %1786, i32 noundef %1784, i32 noundef %1785) #3
  store ptr %1787, ptr %MEMORY, align 4
  br label %1788

1788:                                             ; preds = %1778
  %1789 = load i32, ptr %NEXT_PC, align 4
  store i32 %1789, ptr %PC, align 4
  %1790 = add i32 %1789, 3
  store i32 %1790, ptr %NEXT_PC, align 4
  %1791 = load i32, ptr %ECX, align 4
  %1792 = load i32, ptr %DSBASE, align 4
  %1793 = sub i32 %1791, 8
  %1794 = add i32 %1793, %1792
  %1795 = load i32, ptr %EAX, align 4
  %1796 = load ptr, ptr %MEMORY, align 4
  %1797 = call noundef ptr @__remill_write_memory_32(ptr noundef %1796, i32 noundef %1794, i32 noundef %1795) #3
  store ptr %1797, ptr %MEMORY, align 4
  br label %1798

1798:                                             ; preds = %1788
  %1799 = load i32, ptr %NEXT_PC, align 4
  store i32 %1799, ptr %PC, align 4
  %1800 = add i32 %1799, 2
  store i32 %1800, ptr %NEXT_PC, align 4
  %1801 = load i32, ptr %EDI, align 4
  %1802 = load i32, ptr %DSBASE, align 4
  %1803 = add i32 %1801, %1802
  %1804 = load i32, ptr %EDI, align 4
  %1805 = load i32, ptr %DSBASE, align 4
  %1806 = add i32 %1804, %1805
  %1807 = load i32, ptr %ESI, align 4
  %1808 = load ptr, ptr %MEMORY, align 4
  %1809 = call noundef i32 @__remill_read_memory_32(ptr noundef %1808, i32 noundef %1806) #3
  %1810 = add i32 %1809, %1807
  %1811 = call noundef ptr @__remill_write_memory_32(ptr noundef %1808, i32 noundef %1803, i32 noundef %1810) #3
  %1812 = icmp ult i32 %1810, %1809
  %1813 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1812, i32 noundef %1809, i32 noundef %1807, i32 noundef %1810) #3
  %1814 = zext i1 %1813 to i8
  %1815 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1814, ptr %1815, align 1
  %1816 = trunc i32 %1810 to i8
  %1817 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1816)
  %1818 = and i8 %1817, 1
  %1819 = xor i8 %1818, 1
  %1820 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1819, ptr %1820, align 1
  %1821 = xor i32 %1810, %1809
  %1822 = xor i32 %1821, %1807
  %1823 = trunc i32 %1822 to i8
  %1824 = lshr i8 %1823, 4
  %1825 = and i8 %1824, 1
  %1826 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1825, ptr %1826, align 1
  %1827 = icmp eq i32 %1810, 0
  %1828 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1827, i32 noundef %1809, i32 noundef %1807, i32 noundef %1810) #3
  %1829 = zext i1 %1828 to i8
  %1830 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1829, ptr %1830, align 1
  %1831 = icmp slt i32 %1810, 0
  %1832 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1831, i32 noundef %1809, i32 noundef %1807, i32 noundef %1810) #3
  %1833 = zext i1 %1832 to i8
  %1834 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1833, ptr %1834, align 1
  %1835 = lshr i32 %1821, 31
  %1836 = xor i32 %1810, %1807
  %1837 = lshr i32 %1836, 31
  %1838 = add nuw nsw i32 %1835, %1837
  %1839 = icmp eq i32 %1838, 2
  %1840 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1839, i32 noundef %1809, i32 noundef %1807, i32 noundef %1810) #3
  %1841 = zext i1 %1840 to i8
  %1842 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1841, ptr %1842, align 1
  store ptr %1811, ptr %MEMORY, align 4
  br label %1843

1843:                                             ; preds = %1798
  %1844 = load i32, ptr %NEXT_PC, align 4
  store i32 %1844, ptr %PC, align 4
  %1845 = add i32 %1844, 3
  store i32 %1845, ptr %NEXT_PC, align 4
  %1846 = load i32, ptr %EBP, align 4
  %1847 = load i32, ptr %SSBASE, align 4
  %1848 = sub i32 %1846, 12
  %1849 = add i32 %1848, %1847
  %1850 = load ptr, ptr %MEMORY, align 4
  %1851 = call noundef i32 @__remill_read_memory_32(ptr noundef %1850, i32 noundef %1849) #3
  store i32 %1851, ptr %ECX, align 4
  store ptr %1850, ptr %MEMORY, align 4
  br label %1852

1852:                                             ; preds = %1843
  %1853 = load i32, ptr %NEXT_PC, align 4
  store i32 %1853, ptr %PC, align 4
  %1854 = add i32 %1853, 3
  store i32 %1854, ptr %NEXT_PC, align 4
  %1855 = load i32, ptr %EDI, align 4
  %1856 = load i32, ptr %DSBASE, align 4
  %1857 = add i32 %1855, 4
  %1858 = add i32 %1857, %1856
  %1859 = load i32, ptr %EDI, align 4
  %1860 = load i32, ptr %DSBASE, align 4
  %1861 = add i32 %1859, 4
  %1862 = add i32 %1861, %1860
  %1863 = load i32, ptr %ECX, align 4
  %1864 = load ptr, ptr %MEMORY, align 4
  %1865 = call noundef i32 @__remill_read_memory_32(ptr noundef %1864, i32 noundef %1862) #3
  %1866 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1867 = load i8, ptr %1866, align 1
  %1868 = zext i8 %1867 to i32
  %1869 = add i32 %1865, %1863
  %1870 = add i32 %1869, %1868
  %1871 = call noundef ptr @__remill_write_memory_32(ptr noundef %1864, i32 noundef %1858, i32 noundef %1870) #3
  %1872 = icmp ult i32 %1869, %1865
  %1873 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1872, i32 noundef %1865, i32 noundef %1863, i32 noundef %1869) #3
  br i1 %1873, label %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit1, label %1874

1874:                                             ; preds = %1852
  %1875 = icmp ult i32 %1870, %1869
  %1876 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1875, i32 noundef %1869, i32 noundef range(i32 0, 256) %1868, i32 noundef %1870) #3
  %1877 = zext i1 %1876 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit1

_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit1: ; preds = %1874, %1852
  %1878 = phi i8 [ 1, %1852 ], [ %1877, %1874 ]
  store i8 %1878, ptr %1866, align 1
  %1879 = trunc i32 %1870 to i8
  %1880 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1879)
  %1881 = and i8 %1880, 1
  %1882 = xor i8 %1881, 1
  %1883 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1882, ptr %1883, align 1
  %1884 = xor i32 %1870, %1865
  %1885 = xor i32 %1884, %1863
  %1886 = trunc i32 %1885 to i8
  %1887 = lshr i8 %1886, 4
  %1888 = and i8 %1887, 1
  %1889 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1888, ptr %1889, align 1
  %1890 = icmp eq i32 %1870, 0
  %1891 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1890, i32 noundef %1865, i32 noundef %1863, i32 noundef %1870) #3
  %1892 = zext i1 %1891 to i8
  %1893 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1892, ptr %1893, align 1
  %1894 = icmp slt i32 %1870, 0
  %1895 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1894, i32 noundef %1865, i32 noundef %1863, i32 noundef %1870) #3
  %1896 = zext i1 %1895 to i8
  %1897 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1896, ptr %1897, align 1
  %1898 = lshr i32 %1884, 31
  %1899 = xor i32 %1870, %1863
  %1900 = lshr i32 %1899, 31
  %1901 = add nuw nsw i32 %1898, %1900
  %1902 = icmp eq i32 %1901, 2
  %1903 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1902, i32 noundef %1865, i32 noundef %1863, i32 noundef %1870) #3
  %1904 = zext i1 %1903 to i8
  %1905 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1904, ptr %1905, align 1
  store ptr %1871, ptr %MEMORY, align 4
  br label %1906

1906:                                             ; preds = %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit1
  %1907 = load i32, ptr %NEXT_PC, align 4
  store i32 %1907, ptr %PC, align 4
  %1908 = add i32 %1907, 3
  store i32 %1908, ptr %NEXT_PC, align 4
  %1909 = load i32, ptr %EBP, align 4
  %1910 = load i32, ptr %SSBASE, align 4
  %1911 = sub i32 %1909, 4
  %1912 = add i32 %1911, %1910
  %1913 = load ptr, ptr %MEMORY, align 4
  %1914 = call noundef i32 @__remill_read_memory_32(ptr noundef %1913, i32 noundef %1912) #3
  store i32 %1914, ptr %EAX, align 4
  store ptr %1913, ptr %MEMORY, align 4
  br label %1915

1915:                                             ; preds = %1906
  %1916 = load i32, ptr %NEXT_PC, align 4
  store i32 %1916, ptr %PC, align 4
  %1917 = add i32 %1916, 1
  store i32 %1917, ptr %NEXT_PC, align 4
  %1918 = load ptr, ptr %MEMORY, align 4
  %1919 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1920 = load i32, ptr %1919, align 8
  %1921 = add i32 %1920, 4
  store i32 %1921, ptr %1919, align 8
  %1922 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1923 = load i32, ptr %1922, align 8
  %1924 = add i32 %1923, %1920
  %1925 = call noundef i32 @__remill_read_memory_32(ptr noundef %1918, i32 noundef %1924) #3
  store i32 %1925, ptr %EDI, align 4
  store ptr %1918, ptr %MEMORY, align 4
  br label %1926

1926:                                             ; preds = %1915
  %1927 = load i32, ptr %NEXT_PC, align 4
  store i32 %1927, ptr %PC, align 4
  %1928 = add i32 %1927, 1
  store i32 %1928, ptr %NEXT_PC, align 4
  %1929 = load ptr, ptr %MEMORY, align 4
  %1930 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1931 = load i32, ptr %1930, align 8
  %1932 = add i32 %1931, 4
  store i32 %1932, ptr %1930, align 8
  %1933 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1934 = load i32, ptr %1933, align 8
  %1935 = add i32 %1934, %1931
  %1936 = call noundef i32 @__remill_read_memory_32(ptr noundef %1929, i32 noundef %1935) #3
  store i32 %1936, ptr %ESI, align 4
  store ptr %1929, ptr %MEMORY, align 4
  br label %1937

1937:                                             ; preds = %1926
  %1938 = load i32, ptr %NEXT_PC, align 4
  store i32 %1938, ptr %PC, align 4
  %1939 = add i32 %1938, 1
  store i32 %1939, ptr %NEXT_PC, align 4
  %1940 = load ptr, ptr %MEMORY, align 4
  %1941 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1942 = load i32, ptr %1941, align 8
  %1943 = add i32 %1942, 4
  store i32 %1943, ptr %1941, align 8
  %1944 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1945 = load i32, ptr %1944, align 8
  %1946 = add i32 %1945, %1942
  %1947 = call noundef i32 @__remill_read_memory_32(ptr noundef %1940, i32 noundef %1946) #3
  store i32 %1947, ptr %EBX, align 4
  store ptr %1940, ptr %MEMORY, align 4
  br label %1948

1948:                                             ; preds = %1937
  %1949 = load i32, ptr %NEXT_PC, align 4
  store i32 %1949, ptr %PC, align 4
  %1950 = add i32 %1949, 2
  store i32 %1950, ptr %NEXT_PC, align 4
  %1951 = load i32, ptr %EBP, align 4
  %1952 = load ptr, ptr %MEMORY, align 4
  store i32 %1951, ptr %ESP, align 4
  store ptr %1952, ptr %MEMORY, align 4
  br label %1953

1953:                                             ; preds = %1948
  %1954 = load i32, ptr %NEXT_PC, align 4
  store i32 %1954, ptr %PC, align 4
  %1955 = add i32 %1954, 1
  store i32 %1955, ptr %NEXT_PC, align 4
  %1956 = load ptr, ptr %MEMORY, align 4
  %1957 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1958 = load i32, ptr %1957, align 8
  %1959 = add i32 %1958, 4
  store i32 %1959, ptr %1957, align 8
  %1960 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1961 = load i32, ptr %1960, align 8
  %1962 = add i32 %1961, %1958
  %1963 = call noundef i32 @__remill_read_memory_32(ptr noundef %1956, i32 noundef %1962) #3
  store i32 %1963, ptr %EBP, align 4
  store ptr %1956, ptr %MEMORY, align 4
  br label %1964

1964:                                             ; preds = %1953
  %1965 = load i32, ptr %NEXT_PC, align 4
  store i32 %1965, ptr %PC, align 4
  %1966 = add i32 %1965, 1
  store i32 %1966, ptr %NEXT_PC, align 4
  %1967 = load ptr, ptr %MEMORY, align 4
  %1968 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1969 = load i32, ptr %1968, align 8
  %1970 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1971 = load i32, ptr %1970, align 8
  %1972 = add i32 %1971, %1969
  %1973 = call noundef i32 @__remill_read_memory_32(ptr noundef %1967, i32 noundef %1972) #3
  %1974 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1973, ptr %1974, align 8
  store i32 %1973, ptr %NEXT_PC, align 4
  %1975 = load i32, ptr %1968, align 8
  %1976 = add i32 %1975, 4
  store i32 %1976, ptr %1968, align 8
  store ptr %1967, ptr %MEMORY, align 4
  %1977 = load i32, ptr %NEXT_PC, align 4
  store i32 %1977, ptr %PC, align 4
  %1978 = load ptr, ptr %MEMORY, align 4
  %1979 = load i32, ptr %PC, align 4
  %1980 = tail call ptr @__remill_function_return(ptr %state, i32 %1979, ptr %1978)
  ret ptr %1980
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

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_a3d040(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504), i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
