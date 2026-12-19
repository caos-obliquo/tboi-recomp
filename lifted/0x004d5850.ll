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

define ptr @sub_4d5850(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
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
  %57 = add i32 %56, 2
  store i32 %57, ptr %NEXT_PC, align 4
  %58 = load i32, ptr %ECX, align 4
  %59 = load ptr, ptr %MEMORY, align 4
  store i32 %58, ptr %EAX, align 4
  store ptr %59, ptr %MEMORY, align 4
  br label %60

60:                                               ; preds = %55
  %61 = load i32, ptr %NEXT_PC, align 4
  store i32 %61, ptr %PC, align 4
  %62 = add i32 %61, 3
  store i32 %62, ptr %NEXT_PC, align 4
  %63 = load i32, ptr %EBP, align 4
  %64 = load i32, ptr %SSBASE, align 4
  %65 = sub i32 %63, 8
  %66 = add i32 %65, %64
  %67 = load i32, ptr %EAX, align 4
  %68 = load ptr, ptr %MEMORY, align 4
  %69 = call noundef ptr @__remill_write_memory_32(ptr noundef %68, i32 noundef %66, i32 noundef %67) #3
  store ptr %69, ptr %MEMORY, align 4
  br label %70

70:                                               ; preds = %60
  %71 = load i32, ptr %NEXT_PC, align 4
  store i32 %71, ptr %PC, align 4
  %72 = add i32 %71, 1
  store i32 %72, ptr %NEXT_PC, align 4
  %73 = load i32, ptr %EBX, align 4
  %74 = load ptr, ptr %MEMORY, align 4
  %75 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %76 = load i32, ptr %75, align 8
  %77 = add i32 %76, -4
  %78 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %79 = load i32, ptr %78, align 8
  %80 = add i32 %77, %79
  %81 = call noundef ptr @__remill_write_memory_32(ptr noundef %74, i32 noundef %80, i32 noundef %73) #3
  store i32 %77, ptr %75, align 8
  store ptr %81, ptr %MEMORY, align 4
  br label %82

82:                                               ; preds = %70
  %83 = load i32, ptr %NEXT_PC, align 4
  store i32 %83, ptr %PC, align 4
  %84 = add i32 %83, 1
  store i32 %84, ptr %NEXT_PC, align 4
  %85 = load i32, ptr %ESI, align 4
  %86 = load ptr, ptr %MEMORY, align 4
  %87 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %88 = load i32, ptr %87, align 8
  %89 = add i32 %88, -4
  %90 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %91 = load i32, ptr %90, align 8
  %92 = add i32 %89, %91
  %93 = call noundef ptr @__remill_write_memory_32(ptr noundef %86, i32 noundef %92, i32 noundef %85) #3
  store i32 %89, ptr %87, align 8
  store ptr %93, ptr %MEMORY, align 4
  br label %94

94:                                               ; preds = %82
  %95 = load i32, ptr %NEXT_PC, align 4
  store i32 %95, ptr %PC, align 4
  %96 = add i32 %95, 2
  store i32 %96, ptr %NEXT_PC, align 4
  %97 = load i32, ptr %EAX, align 4
  %98 = load i32, ptr %DSBASE, align 4
  %99 = add i32 %97, %98
  %100 = load ptr, ptr %MEMORY, align 4
  %101 = call noundef i32 @__remill_read_memory_32(ptr noundef %100, i32 noundef %99) #3
  store i32 %101, ptr %ECX, align 4
  store ptr %100, ptr %MEMORY, align 4
  br label %102

102:                                              ; preds = %94
  %103 = load i32, ptr %NEXT_PC, align 4
  store i32 %103, ptr %PC, align 4
  %104 = add i32 %103, 2
  store i32 %104, ptr %NEXT_PC, align 4
  %105 = load i32, ptr %ECX, align 4
  %106 = load ptr, ptr %MEMORY, align 4
  store i32 %105, ptr %ESI, align 4
  store ptr %106, ptr %MEMORY, align 4
  br label %107

107:                                              ; preds = %102
  %108 = load i32, ptr %NEXT_PC, align 4
  store i32 %108, ptr %PC, align 4
  %109 = add i32 %108, 1
  store i32 %109, ptr %NEXT_PC, align 4
  %110 = load i32, ptr %EDI, align 4
  %111 = load ptr, ptr %MEMORY, align 4
  %112 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %113 = load i32, ptr %112, align 8
  %114 = add i32 %113, -4
  %115 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %116 = load i32, ptr %115, align 8
  %117 = add i32 %114, %116
  %118 = call noundef ptr @__remill_write_memory_32(ptr noundef %111, i32 noundef %117, i32 noundef %110) #3
  store i32 %114, ptr %112, align 8
  store ptr %118, ptr %MEMORY, align 4
  br label %119

119:                                              ; preds = %107
  %120 = load i32, ptr %NEXT_PC, align 4
  store i32 %120, ptr %PC, align 4
  %121 = add i32 %120, 3
  store i32 %121, ptr %NEXT_PC, align 4
  %122 = load i32, ptr %EBP, align 4
  %123 = load i32, ptr %SSBASE, align 4
  %124 = sub i32 %122, 4
  %125 = add i32 %124, %123
  %126 = load i32, ptr %ECX, align 4
  %127 = load ptr, ptr %MEMORY, align 4
  %128 = call noundef ptr @__remill_write_memory_32(ptr noundef %127, i32 noundef %125, i32 noundef %126) #3
  store ptr %128, ptr %MEMORY, align 4
  br label %129

129:                                              ; preds = %119
  %130 = load i32, ptr %NEXT_PC, align 4
  store i32 %130, ptr %PC, align 4
  %131 = add i32 %130, 2
  store i32 %131, ptr %NEXT_PC, align 4
  %132 = load i32, ptr %ECX, align 4
  %133 = load ptr, ptr %MEMORY, align 4
  store i32 %132, ptr %EDI, align 4
  store ptr %133, ptr %MEMORY, align 4
  br label %134

134:                                              ; preds = %129
  %135 = load i32, ptr %NEXT_PC, align 4
  store i32 %135, ptr %PC, align 4
  %136 = add i32 %135, 3
  store i32 %136, ptr %NEXT_PC, align 4
  %137 = load i32, ptr %ECX, align 4
  %138 = load i32, ptr %DSBASE, align 4
  %139 = add i32 %137, 4
  %140 = add i32 %139, %138
  %141 = load ptr, ptr %MEMORY, align 4
  %142 = call noundef i32 @__remill_read_memory_32(ptr noundef %141, i32 noundef %140) #3
  store i32 %142, ptr %EAX, align 4
  store ptr %141, ptr %MEMORY, align 4
  br label %143

143:                                              ; preds = %134
  %144 = load i32, ptr %NEXT_PC, align 4
  store i32 %144, ptr %PC, align 4
  %145 = add i32 %144, 2
  store i32 %145, ptr %NEXT_PC, align 4
  %146 = load i32, ptr %EAX, align 4
  %147 = load ptr, ptr %MEMORY, align 4
  store i32 %146, ptr %EDX, align 4
  store ptr %147, ptr %MEMORY, align 4
  br label %148

148:                                              ; preds = %143
  %149 = load i32, ptr %NEXT_PC, align 4
  store i32 %149, ptr %PC, align 4
  %150 = add i32 %149, 4
  store i32 %150, ptr %NEXT_PC, align 4
  %151 = load i32, ptr %EDX, align 4
  %152 = load i32, ptr %DSBASE, align 4
  %153 = add i32 %151, 13
  %154 = add i32 %153, %152
  %155 = load ptr, ptr %MEMORY, align 4
  %156 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %155, i32 noundef %154) #3
  %157 = zext i8 %156 to i32
  %158 = zext i8 %156 to i32
  %159 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %157, i32 noundef 0, i32 noundef %158) #3
  %160 = zext i1 %159 to i8
  %161 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %160, ptr %161, align 1
  %162 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %156)
  %163 = and i8 %162, 1
  %164 = xor i8 %163, 1
  %165 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %164, ptr %165, align 1
  %166 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %166, align 1
  %167 = icmp eq i8 %156, 0
  %168 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %167, i32 noundef %157, i32 noundef 0, i32 noundef %158) #3
  %169 = zext i1 %168 to i8
  %170 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %169, ptr %170, align 1
  %171 = icmp slt i8 %156, 0
  %172 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %171, i32 noundef %157, i32 noundef 0, i32 noundef %158) #3
  %173 = zext i1 %172 to i8
  %174 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %173, ptr %174, align 1
  %175 = lshr i8 %156, 7
  %176 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %157, i32 noundef 0, i32 noundef %158) #3
  %177 = zext i1 %176 to i8
  %178 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %177, ptr %178, align 1
  store ptr %155, ptr %MEMORY, align 4
  br label %179

179:                                              ; preds = %148
  %180 = load i32, ptr %NEXT_PC, align 4
  store i32 %180, ptr %PC, align 4
  %181 = add i32 %180, 2
  store i32 %181, ptr %NEXT_PC, align 4
  %182 = load i32, ptr %NEXT_PC, align 4
  %183 = add i32 %182, 38
  %184 = load i32, ptr %NEXT_PC, align 4
  %185 = load ptr, ptr %MEMORY, align 4
  %186 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %187 = load i8, ptr %186, align 1
  %188 = icmp eq i8 %187, 0
  %189 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %188) #4
  %190 = zext i1 %189 to i8
  store i8 %190, ptr %BRANCH_TAKEN, align 1
  %191 = select i1 %189, i32 %183, i32 %184
  store i32 %191, ptr %NEXT_PC, align 4
  store ptr %185, ptr %MEMORY, align 4
  %192 = load i8, ptr %BRANCH_TAKEN, align 1
  %193 = icmp eq i8 %192, 1
  br i1 %193, label %194, label %225

194:                                              ; preds = %459, %179
  %195 = load i32, ptr %NEXT_PC, align 4
  store i32 %195, ptr %PC, align 4
  %196 = add i32 %195, 4
  store i32 %196, ptr %NEXT_PC, align 4
  %197 = load i32, ptr %EDI, align 4
  %198 = load i32, ptr %DSBASE, align 4
  %199 = add i32 %197, 13
  %200 = add i32 %199, %198
  %201 = load ptr, ptr %MEMORY, align 4
  %202 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %201, i32 noundef %200) #3
  %203 = zext i8 %202 to i32
  %204 = zext i8 %202 to i32
  %205 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %203, i32 noundef 0, i32 noundef %204) #3
  %206 = zext i1 %205 to i8
  %207 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %206, ptr %207, align 1
  %208 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %202)
  %209 = and i8 %208, 1
  %210 = xor i8 %209, 1
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %210, ptr %211, align 1
  %212 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %212, align 1
  %213 = icmp eq i8 %202, 0
  %214 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %213, i32 noundef %203, i32 noundef 0, i32 noundef %204) #3
  %215 = zext i1 %214 to i8
  %216 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %215, ptr %216, align 1
  %217 = icmp slt i8 %202, 0
  %218 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %217, i32 noundef %203, i32 noundef 0, i32 noundef %204) #3
  %219 = zext i1 %218 to i8
  %220 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %219, ptr %220, align 1
  %221 = lshr i8 %202, 7
  %222 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %203, i32 noundef 0, i32 noundef %204) #3
  %223 = zext i1 %222 to i8
  %224 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %223, ptr %224, align 1
  store ptr %201, ptr %MEMORY, align 4
  br label %474

225:                                              ; preds = %179
  %226 = load i32, ptr %NEXT_PC, align 4
  store i32 %226, ptr %PC, align 4
  %227 = add i32 %226, 3
  store i32 %227, ptr %NEXT_PC, align 4
  %228 = load i32, ptr %EBP, align 4
  %229 = load i32, ptr %SSBASE, align 4
  %230 = add i32 %228, 8
  %231 = add i32 %230, %229
  %232 = load ptr, ptr %MEMORY, align 4
  %233 = call noundef i32 @__remill_read_memory_32(ptr noundef %232, i32 noundef %231) #3
  store i32 %233, ptr %EBX, align 4
  store ptr %232, ptr %MEMORY, align 4
  br label %234

234:                                              ; preds = %225
  %235 = load i32, ptr %NEXT_PC, align 4
  store i32 %235, ptr %PC, align 4
  %236 = add i32 %235, 2
  store i32 %236, ptr %NEXT_PC, align 4
  %237 = load i32, ptr %EBX, align 4
  %238 = load i32, ptr %DSBASE, align 4
  %239 = add i32 %237, %238
  %240 = load ptr, ptr %MEMORY, align 4
  %241 = call noundef i32 @__remill_read_memory_32(ptr noundef %240, i32 noundef %239) #3
  store i32 %241, ptr %EBX, align 4
  store ptr %240, ptr %MEMORY, align 4
  br label %242

242:                                              ; preds = %459, %234
  %243 = load i32, ptr %NEXT_PC, align 4
  store i32 %243, ptr %PC, align 4
  %244 = add i32 %243, 3
  store i32 %244, ptr %NEXT_PC, align 4
  %245 = load i32, ptr %EDX, align 4
  %246 = load i32, ptr %DSBASE, align 4
  %247 = add i32 %245, 16
  %248 = add i32 %247, %246
  %249 = load ptr, ptr %MEMORY, align 4
  %250 = call noundef i32 @__remill_read_memory_32(ptr noundef %249, i32 noundef %248) #3
  store i32 %250, ptr %ECX, align 4
  store ptr %249, ptr %MEMORY, align 4
  br label %251

251:                                              ; preds = %242
  %252 = load i32, ptr %NEXT_PC, align 4
  store i32 %252, ptr %PC, align 4
  %253 = add i32 %252, 2
  store i32 %253, ptr %NEXT_PC, align 4
  %254 = load i32, ptr %ECX, align 4
  %255 = load i32, ptr %EBX, align 4
  %256 = load ptr, ptr %MEMORY, align 4
  %257 = sub i32 %254, %255
  %258 = icmp ult i32 %254, %255
  %259 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %258, i32 noundef %254, i32 noundef %255, i32 noundef %257) #3
  %260 = zext i1 %259 to i8
  %261 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %260, ptr %261, align 1
  %262 = trunc i32 %257 to i8
  %263 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %262)
  %264 = and i8 %263, 1
  %265 = xor i8 %264, 1
  %266 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %265, ptr %266, align 1
  %267 = xor i32 %257, %254
  %268 = xor i32 %267, %255
  %269 = trunc i32 %268 to i8
  %270 = lshr i8 %269, 4
  %271 = and i8 %270, 1
  %272 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %271, ptr %272, align 1
  %273 = icmp eq i32 %254, %255
  %274 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %273, i32 noundef %254, i32 noundef %255, i32 noundef %257) #3
  %275 = zext i1 %274 to i8
  %276 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %275, ptr %276, align 1
  %277 = icmp slt i32 %257, 0
  %278 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %277, i32 noundef %254, i32 noundef %255, i32 noundef %257) #3
  %279 = zext i1 %278 to i8
  %280 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %279, ptr %280, align 1
  %281 = xor i32 %255, %254
  %282 = lshr i32 %281, 31
  %283 = lshr i32 %267, 31
  %284 = add nuw nsw i32 %283, %282
  %285 = icmp eq i32 %284, 2
  %286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %285, i32 noundef %254, i32 noundef %255, i32 noundef %257) #3
  %287 = zext i1 %286 to i8
  %288 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %287, ptr %288, align 1
  store ptr %256, ptr %MEMORY, align 4
  br label %289

289:                                              ; preds = %251
  %290 = load i32, ptr %NEXT_PC, align 4
  store i32 %290, ptr %PC, align 4
  %291 = add i32 %290, 2
  store i32 %291, ptr %NEXT_PC, align 4
  %292 = load i32, ptr %NEXT_PC, align 4
  %293 = add i32 %292, 5
  %294 = load i32, ptr %NEXT_PC, align 4
  %295 = load ptr, ptr %MEMORY, align 4
  %296 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %297 = load i8, ptr %296, align 1
  %298 = icmp eq i8 %297, 0
  %299 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %298) #4
  %300 = zext i1 %299 to i8
  store i8 %300, ptr %BRANCH_TAKEN, align 1
  %301 = select i1 %299, i32 %293, i32 %294
  store i32 %301, ptr %NEXT_PC, align 4
  store ptr %295, ptr %MEMORY, align 4
  %302 = load i8, ptr %BRANCH_TAKEN, align 1
  %303 = icmp eq i8 %302, 1
  br i1 %303, label %304, label %335

304:                                              ; preds = %289
  %305 = load i32, ptr %NEXT_PC, align 4
  store i32 %305, ptr %PC, align 4
  %306 = add i32 %305, 4
  store i32 %306, ptr %NEXT_PC, align 4
  %307 = load i32, ptr %EDI, align 4
  %308 = load i32, ptr %DSBASE, align 4
  %309 = add i32 %307, 13
  %310 = add i32 %309, %308
  %311 = load ptr, ptr %MEMORY, align 4
  %312 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %311, i32 noundef %310) #3
  %313 = zext i8 %312 to i32
  %314 = zext i8 %312 to i32
  %315 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %313, i32 noundef 0, i32 noundef %314) #3
  %316 = zext i1 %315 to i8
  %317 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %316, ptr %317, align 1
  %318 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %312)
  %319 = and i8 %318, 1
  %320 = xor i8 %319, 1
  %321 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %320, ptr %321, align 1
  %322 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %322, align 1
  %323 = icmp eq i8 %312, 0
  %324 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %323, i32 noundef %313, i32 noundef 0, i32 noundef %314) #3
  %325 = zext i1 %324 to i8
  %326 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %325, ptr %326, align 1
  %327 = icmp slt i8 %312, 0
  %328 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %327, i32 noundef %313, i32 noundef 0, i32 noundef %314) #3
  %329 = zext i1 %328 to i8
  %330 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %329, ptr %330, align 1
  %331 = lshr i8 %312, 7
  %332 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %313, i32 noundef 0, i32 noundef %314) #3
  %333 = zext i1 %332 to i8
  %334 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %333, ptr %334, align 1
  store ptr %311, ptr %MEMORY, align 4
  br label %382

335:                                              ; preds = %289
  %336 = load i32, ptr %NEXT_PC, align 4
  store i32 %336, ptr %PC, align 4
  %337 = add i32 %336, 3
  store i32 %337, ptr %NEXT_PC, align 4
  %338 = load i32, ptr %EDX, align 4
  %339 = load i32, ptr %DSBASE, align 4
  %340 = add i32 %338, 8
  %341 = add i32 %340, %339
  %342 = load ptr, ptr %MEMORY, align 4
  %343 = call noundef i32 @__remill_read_memory_32(ptr noundef %342, i32 noundef %341) #3
  store i32 %343, ptr %EDX, align 4
  store ptr %342, ptr %MEMORY, align 4
  br label %344

344:                                              ; preds = %335
  %345 = load i32, ptr %NEXT_PC, align 4
  store i32 %345, ptr %PC, align 4
  %346 = add i32 %345, 2
  store i32 %346, ptr %NEXT_PC, align 4
  %347 = load i32, ptr %NEXT_PC, align 4
  %348 = add i32 %347, 15
  %349 = load ptr, ptr %MEMORY, align 4
  %350 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %348, ptr %350, align 8
  store i32 %348, ptr %NEXT_PC, align 4
  store ptr %349, ptr %MEMORY, align 4
  br label %351

351:                                              ; preds = %451, %344
  %352 = load i32, ptr %NEXT_PC, align 4
  store i32 %352, ptr %PC, align 4
  %353 = add i32 %352, 4
  store i32 %353, ptr %NEXT_PC, align 4
  %354 = load i32, ptr %EDX, align 4
  %355 = load i32, ptr %DSBASE, align 4
  %356 = add i32 %354, 13
  %357 = add i32 %356, %355
  %358 = load ptr, ptr %MEMORY, align 4
  %359 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %358, i32 noundef %357) #3
  %360 = zext i8 %359 to i32
  %361 = zext i8 %359 to i32
  %362 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %360, i32 noundef 0, i32 noundef %361) #3
  %363 = zext i1 %362 to i8
  %364 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %363, ptr %364, align 1
  %365 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %359)
  %366 = and i8 %365, 1
  %367 = xor i8 %366, 1
  %368 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %367, ptr %368, align 1
  %369 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %369, align 1
  %370 = icmp eq i8 %359, 0
  %371 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %370, i32 noundef %360, i32 noundef 0, i32 noundef %361) #3
  %372 = zext i1 %371 to i8
  %373 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %372, ptr %373, align 1
  %374 = icmp slt i8 %359, 0
  %375 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %374, i32 noundef %360, i32 noundef 0, i32 noundef %361) #3
  %376 = zext i1 %375 to i8
  %377 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %376, ptr %377, align 1
  %378 = lshr i8 %359, 7
  %379 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %360, i32 noundef 0, i32 noundef %361) #3
  %380 = zext i1 %379 to i8
  %381 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %380, ptr %381, align 1
  store ptr %358, ptr %MEMORY, align 4
  br label %459

382:                                              ; preds = %304
  %383 = load i32, ptr %NEXT_PC, align 4
  store i32 %383, ptr %PC, align 4
  %384 = add i32 %383, 2
  store i32 %384, ptr %NEXT_PC, align 4
  %385 = load i32, ptr %NEXT_PC, align 4
  %386 = add i32 %385, 5
  %387 = load i32, ptr %NEXT_PC, align 4
  %388 = load ptr, ptr %MEMORY, align 4
  %389 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %390 = load i8, ptr %389, align 1
  %391 = icmp ne i8 %390, 0
  %392 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %391) #4
  %393 = zext i1 %392 to i8
  store i8 %393, ptr %BRANCH_TAKEN, align 1
  %394 = select i1 %392, i32 %386, i32 %387
  store i32 %394, ptr %NEXT_PC, align 4
  store ptr %388, ptr %MEMORY, align 4
  %395 = load i8, ptr %BRANCH_TAKEN, align 1
  %396 = icmp eq i8 %395, 1
  br i1 %396, label %397, label %402

397:                                              ; preds = %440, %382
  %398 = load i32, ptr %NEXT_PC, align 4
  store i32 %398, ptr %PC, align 4
  %399 = add i32 %398, 2
  store i32 %399, ptr %NEXT_PC, align 4
  %400 = load i32, ptr %EDX, align 4
  %401 = load ptr, ptr %MEMORY, align 4
  store i32 %400, ptr %ESI, align 4
  store ptr %401, ptr %MEMORY, align 4
  br label %451

402:                                              ; preds = %382
  %403 = load i32, ptr %NEXT_PC, align 4
  store i32 %403, ptr %PC, align 4
  %404 = add i32 %403, 2
  store i32 %404, ptr %NEXT_PC, align 4
  %405 = load i32, ptr %EBX, align 4
  %406 = load i32, ptr %ECX, align 4
  %407 = load ptr, ptr %MEMORY, align 4
  %408 = sub i32 %405, %406
  %409 = icmp ult i32 %405, %406
  %410 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %409, i32 noundef %405, i32 noundef %406, i32 noundef %408) #3
  %411 = zext i1 %410 to i8
  %412 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %411, ptr %412, align 1
  %413 = trunc i32 %408 to i8
  %414 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %413)
  %415 = and i8 %414, 1
  %416 = xor i8 %415, 1
  %417 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %416, ptr %417, align 1
  %418 = xor i32 %408, %405
  %419 = xor i32 %418, %406
  %420 = trunc i32 %419 to i8
  %421 = lshr i8 %420, 4
  %422 = and i8 %421, 1
  %423 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %422, ptr %423, align 1
  %424 = icmp eq i32 %405, %406
  %425 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %424, i32 noundef %405, i32 noundef %406, i32 noundef %408) #3
  %426 = zext i1 %425 to i8
  %427 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %426, ptr %427, align 1
  %428 = icmp slt i32 %408, 0
  %429 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %428, i32 noundef %405, i32 noundef %406, i32 noundef %408) #3
  %430 = zext i1 %429 to i8
  %431 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %430, ptr %431, align 1
  %432 = xor i32 %406, %405
  %433 = lshr i32 %432, 31
  %434 = lshr i32 %418, 31
  %435 = add nuw nsw i32 %434, %433
  %436 = icmp eq i32 %435, 2
  %437 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %436, i32 noundef %405, i32 noundef %406, i32 noundef %408) #3
  %438 = zext i1 %437 to i8
  %439 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %438, ptr %439, align 1
  store ptr %407, ptr %MEMORY, align 4
  br label %440

440:                                              ; preds = %402
  %441 = load i32, ptr %NEXT_PC, align 4
  store i32 %441, ptr %PC, align 4
  %442 = add i32 %441, 3
  store i32 %442, ptr %NEXT_PC, align 4
  %443 = load i32, ptr %EDX, align 4
  %444 = load ptr, ptr %MEMORY, align 4
  %445 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %446 = load i8, ptr %445, align 1
  %447 = icmp ne i8 %446, 0
  %448 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %447) #4
  %449 = load i32, ptr %EDI, align 4
  %450 = select i1 %448, i32 %443, i32 %449
  store i32 %450, ptr %EDI, align 4
  store ptr %444, ptr %MEMORY, align 4
  br label %397

451:                                              ; preds = %397
  %452 = load i32, ptr %NEXT_PC, align 4
  store i32 %452, ptr %PC, align 4
  %453 = add i32 %452, 2
  store i32 %453, ptr %NEXT_PC, align 4
  %454 = load i32, ptr %EDX, align 4
  %455 = load i32, ptr %DSBASE, align 4
  %456 = add i32 %454, %455
  %457 = load ptr, ptr %MEMORY, align 4
  %458 = call noundef i32 @__remill_read_memory_32(ptr noundef %457, i32 noundef %456) #3
  store i32 %458, ptr %EDX, align 4
  store ptr %457, ptr %MEMORY, align 4
  br label %351

459:                                              ; preds = %351
  %460 = load i32, ptr %NEXT_PC, align 4
  store i32 %460, ptr %PC, align 4
  %461 = add i32 %460, 2
  store i32 %461, ptr %NEXT_PC, align 4
  %462 = load i32, ptr %NEXT_PC, align 4
  %463 = sub i32 %462, 33
  %464 = load i32, ptr %NEXT_PC, align 4
  %465 = load ptr, ptr %MEMORY, align 4
  %466 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %467 = load i8, ptr %466, align 1
  %468 = icmp ne i8 %467, 0
  %469 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %468) #4
  %470 = zext i1 %469 to i8
  store i8 %470, ptr %BRANCH_TAKEN, align 1
  %471 = select i1 %469, i32 %463, i32 %464
  store i32 %471, ptr %NEXT_PC, align 4
  store ptr %465, ptr %MEMORY, align 4
  %472 = load i8, ptr %BRANCH_TAKEN, align 1
  %473 = icmp eq i8 %472, 1
  br i1 %473, label %242, label %194

474:                                              ; preds = %194
  %475 = load i32, ptr %NEXT_PC, align 4
  store i32 %475, ptr %PC, align 4
  %476 = add i32 %475, 2
  store i32 %476, ptr %NEXT_PC, align 4
  %477 = load i32, ptr %NEXT_PC, align 4
  %478 = add i32 %477, 2
  %479 = load i32, ptr %NEXT_PC, align 4
  %480 = load ptr, ptr %MEMORY, align 4
  %481 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %482 = load i8, ptr %481, align 1
  %483 = icmp eq i8 %482, 0
  %484 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %483) #4
  %485 = zext i1 %484 to i8
  store i8 %485, ptr %BRANCH_TAKEN, align 1
  %486 = select i1 %484, i32 %478, i32 %479
  store i32 %486, ptr %NEXT_PC, align 4
  store ptr %480, ptr %MEMORY, align 4
  %487 = load i8, ptr %BRANCH_TAKEN, align 1
  %488 = icmp eq i8 %487, 1
  br i1 %488, label %489, label %520

489:                                              ; preds = %520, %474
  %490 = load i32, ptr %NEXT_PC, align 4
  store i32 %490, ptr %PC, align 4
  %491 = add i32 %490, 4
  store i32 %491, ptr %NEXT_PC, align 4
  %492 = load i32, ptr %EAX, align 4
  %493 = load i32, ptr %DSBASE, align 4
  %494 = add i32 %492, 13
  %495 = add i32 %494, %493
  %496 = load ptr, ptr %MEMORY, align 4
  %497 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %496, i32 noundef %495) #3
  %498 = zext i8 %497 to i32
  %499 = zext i8 %497 to i32
  %500 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %498, i32 noundef 0, i32 noundef %499) #3
  %501 = zext i1 %500 to i8
  %502 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %501, ptr %502, align 1
  %503 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %497)
  %504 = and i8 %503, 1
  %505 = xor i8 %504, 1
  %506 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %505, ptr %506, align 1
  %507 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %507, align 1
  %508 = icmp eq i8 %497, 0
  %509 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %508, i32 noundef %498, i32 noundef 0, i32 noundef %499) #3
  %510 = zext i1 %509 to i8
  %511 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %510, ptr %511, align 1
  %512 = icmp slt i8 %497, 0
  %513 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %512, i32 noundef %498, i32 noundef 0, i32 noundef %499) #3
  %514 = zext i1 %513 to i8
  %515 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %514, ptr %515, align 1
  %516 = lshr i8 %497, 7
  %517 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %498, i32 noundef 0, i32 noundef %499) #3
  %518 = zext i1 %517 to i8
  %519 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %518, ptr %519, align 1
  store ptr %496, ptr %MEMORY, align 4
  br label %528

520:                                              ; preds = %474
  %521 = load i32, ptr %NEXT_PC, align 4
  store i32 %521, ptr %PC, align 4
  %522 = add i32 %521, 2
  store i32 %522, ptr %NEXT_PC, align 4
  %523 = load i32, ptr %EDI, align 4
  %524 = load i32, ptr %DSBASE, align 4
  %525 = add i32 %523, %524
  %526 = load ptr, ptr %MEMORY, align 4
  %527 = call noundef i32 @__remill_read_memory_32(ptr noundef %526, i32 noundef %525) #3
  store i32 %527, ptr %EAX, align 4
  store ptr %526, ptr %MEMORY, align 4
  br label %489

528:                                              ; preds = %489
  %529 = load i32, ptr %NEXT_PC, align 4
  store i32 %529, ptr %PC, align 4
  %530 = add i32 %529, 2
  store i32 %530, ptr %NEXT_PC, align 4
  %531 = load i32, ptr %NEXT_PC, align 4
  %532 = add i32 %531, 30
  %533 = load i32, ptr %NEXT_PC, align 4
  %534 = load ptr, ptr %MEMORY, align 4
  %535 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %536 = load i8, ptr %535, align 1
  %537 = icmp eq i8 %536, 0
  %538 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %537) #4
  %539 = zext i1 %538 to i8
  store i8 %539, ptr %BRANCH_TAKEN, align 1
  %540 = select i1 %538, i32 %532, i32 %533
  store i32 %540, ptr %NEXT_PC, align 4
  store ptr %534, ptr %MEMORY, align 4
  %541 = load i8, ptr %BRANCH_TAKEN, align 1
  %542 = icmp eq i8 %541, 1
  br i1 %542, label %543, label %567

543:                                              ; preds = %711, %528
  %544 = load i32, ptr %NEXT_PC, align 4
  store i32 %544, ptr %PC, align 4
  %545 = add i32 %544, 2
  store i32 %545, ptr %NEXT_PC, align 4
  %546 = load i32, ptr %EBX, align 4
  %547 = load i32, ptr %EBX, align 4
  %548 = load ptr, ptr %MEMORY, align 4
  %549 = xor i32 %547, %546
  store i32 %549, ptr %EBX, align 4
  %550 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %550, align 1
  %551 = trunc i32 %549 to i8
  %552 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %551)
  %553 = and i8 %552, 1
  %554 = xor i8 %553, 1
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %554, ptr %555, align 1
  %556 = icmp eq i32 %546, %547
  %557 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %556, i32 noundef %546, i32 noundef %547, i32 noundef %549) #3
  %558 = zext i1 %557 to i8
  %559 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %558, ptr %559, align 1
  %560 = icmp slt i32 %549, 0
  %561 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %560, i32 noundef %546, i32 noundef %547, i32 noundef %549) #3
  %562 = zext i1 %561 to i8
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %562, ptr %563, align 1
  %564 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %564, align 1
  %565 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %565, align 1
  %566 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %566, ptr %565, align 1
  store ptr %548, ptr %MEMORY, align 4
  br label %726

567:                                              ; preds = %528
  %568 = load i32, ptr %NEXT_PC, align 4
  store i32 %568, ptr %PC, align 4
  %569 = add i32 %568, 3
  store i32 %569, ptr %NEXT_PC, align 4
  %570 = load i32, ptr %EBP, align 4
  %571 = load i32, ptr %SSBASE, align 4
  %572 = add i32 %570, 8
  %573 = add i32 %572, %571
  %574 = load ptr, ptr %MEMORY, align 4
  %575 = call noundef i32 @__remill_read_memory_32(ptr noundef %574, i32 noundef %573) #3
  store i32 %575, ptr %ECX, align 4
  store ptr %574, ptr %MEMORY, align 4
  br label %576

576:                                              ; preds = %567
  %577 = load i32, ptr %NEXT_PC, align 4
  store i32 %577, ptr %PC, align 4
  %578 = add i32 %577, 2
  store i32 %578, ptr %NEXT_PC, align 4
  %579 = load i32, ptr %ECX, align 4
  %580 = load i32, ptr %DSBASE, align 4
  %581 = add i32 %579, %580
  %582 = load ptr, ptr %MEMORY, align 4
  %583 = call noundef i32 @__remill_read_memory_32(ptr noundef %582, i32 noundef %581) #3
  store i32 %583, ptr %ECX, align 4
  store ptr %582, ptr %MEMORY, align 4
  br label %584

584:                                              ; preds = %576
  %585 = load i32, ptr %NEXT_PC, align 4
  store i32 %585, ptr %PC, align 4
  %586 = add i32 %585, 5
  store i32 %586, ptr %NEXT_PC, align 4
  %587 = load i32, ptr %EAX, align 4
  %588 = load i32, ptr %EAX, align 4
  %589 = load i32, ptr %DSBASE, align 4
  %590 = mul i32 %588, 1
  %591 = add i32 %587, %590
  %592 = add i32 %591, %589
  %593 = load ptr, ptr %MEMORY, align 4
  store ptr %593, ptr %MEMORY, align 4
  br label %594

594:                                              ; preds = %711, %584
  %595 = load i32, ptr %NEXT_PC, align 4
  store i32 %595, ptr %PC, align 4
  %596 = add i32 %595, 3
  store i32 %596, ptr %NEXT_PC, align 4
  %597 = load i32, ptr %ECX, align 4
  %598 = load i32, ptr %EAX, align 4
  %599 = load i32, ptr %DSBASE, align 4
  %600 = add i32 %598, 16
  %601 = add i32 %600, %599
  %602 = load ptr, ptr %MEMORY, align 4
  %603 = call noundef i32 @__remill_read_memory_32(ptr noundef %602, i32 noundef %601) #3
  %604 = sub i32 %597, %603
  %605 = icmp ult i32 %597, %603
  %606 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %605, i32 noundef %597, i32 noundef %603, i32 noundef %604) #3
  %607 = zext i1 %606 to i8
  %608 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %607, ptr %608, align 1
  %609 = trunc i32 %604 to i8
  %610 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %609)
  %611 = and i8 %610, 1
  %612 = xor i8 %611, 1
  %613 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %612, ptr %613, align 1
  %614 = xor i32 %604, %597
  %615 = xor i32 %614, %603
  %616 = trunc i32 %615 to i8
  %617 = lshr i8 %616, 4
  %618 = and i8 %617, 1
  %619 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %618, ptr %619, align 1
  %620 = icmp eq i32 %597, %603
  %621 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %620, i32 noundef %597, i32 noundef %603, i32 noundef %604) #3
  %622 = zext i1 %621 to i8
  %623 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %622, ptr %623, align 1
  %624 = icmp slt i32 %604, 0
  %625 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %624, i32 noundef %597, i32 noundef %603, i32 noundef %604) #3
  %626 = zext i1 %625 to i8
  %627 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %626, ptr %627, align 1
  %628 = xor i32 %603, %597
  %629 = lshr i32 %628, 31
  %630 = lshr i32 %614, 31
  %631 = add nuw nsw i32 %630, %629
  %632 = icmp eq i32 %631, 2
  %633 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %632, i32 noundef %597, i32 noundef %603, i32 noundef %604) #3
  %634 = zext i1 %633 to i8
  %635 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %634, ptr %635, align 1
  store ptr %602, ptr %MEMORY, align 4
  br label %636

636:                                              ; preds = %594
  %637 = load i32, ptr %NEXT_PC, align 4
  store i32 %637, ptr %PC, align 4
  %638 = add i32 %637, 2
  store i32 %638, ptr %NEXT_PC, align 4
  %639 = load i32, ptr %NEXT_PC, align 4
  %640 = add i32 %639, 6
  %641 = load i32, ptr %NEXT_PC, align 4
  %642 = load ptr, ptr %MEMORY, align 4
  %643 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %644 = load i8, ptr %643, align 1
  %645 = icmp eq i8 %644, 0
  %646 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %645) #4
  %647 = zext i1 %646 to i8
  store i8 %647, ptr %BRANCH_TAKEN, align 1
  %648 = select i1 %646, i32 %640, i32 %641
  store i32 %648, ptr %NEXT_PC, align 4
  store ptr %642, ptr %MEMORY, align 4
  %649 = load i8, ptr %BRANCH_TAKEN, align 1
  %650 = icmp eq i8 %649, 1
  br i1 %650, label %651, label %660

651:                                              ; preds = %636
  %652 = load i32, ptr %NEXT_PC, align 4
  store i32 %652, ptr %PC, align 4
  %653 = add i32 %652, 3
  store i32 %653, ptr %NEXT_PC, align 4
  %654 = load i32, ptr %EAX, align 4
  %655 = load i32, ptr %DSBASE, align 4
  %656 = add i32 %654, 8
  %657 = add i32 %656, %655
  %658 = load ptr, ptr %MEMORY, align 4
  %659 = call noundef i32 @__remill_read_memory_32(ptr noundef %658, i32 noundef %657) #3
  store i32 %659, ptr %EAX, align 4
  store ptr %658, ptr %MEMORY, align 4
  br label %680

660:                                              ; preds = %636
  %661 = load i32, ptr %NEXT_PC, align 4
  store i32 %661, ptr %PC, align 4
  %662 = add i32 %661, 2
  store i32 %662, ptr %NEXT_PC, align 4
  %663 = load i32, ptr %EAX, align 4
  %664 = load ptr, ptr %MEMORY, align 4
  store i32 %663, ptr %EDI, align 4
  store ptr %664, ptr %MEMORY, align 4
  br label %665

665:                                              ; preds = %660
  %666 = load i32, ptr %NEXT_PC, align 4
  store i32 %666, ptr %PC, align 4
  %667 = add i32 %666, 2
  store i32 %667, ptr %NEXT_PC, align 4
  %668 = load i32, ptr %EAX, align 4
  %669 = load i32, ptr %DSBASE, align 4
  %670 = add i32 %668, %669
  %671 = load ptr, ptr %MEMORY, align 4
  %672 = call noundef i32 @__remill_read_memory_32(ptr noundef %671, i32 noundef %670) #3
  store i32 %672, ptr %EAX, align 4
  store ptr %671, ptr %MEMORY, align 4
  br label %673

673:                                              ; preds = %665
  %674 = load i32, ptr %NEXT_PC, align 4
  store i32 %674, ptr %PC, align 4
  %675 = add i32 %674, 2
  store i32 %675, ptr %NEXT_PC, align 4
  %676 = load i32, ptr %NEXT_PC, align 4
  %677 = add i32 %676, 3
  %678 = load ptr, ptr %MEMORY, align 4
  %679 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %677, ptr %679, align 8
  store i32 %677, ptr %NEXT_PC, align 4
  store ptr %678, ptr %MEMORY, align 4
  br label %680

680:                                              ; preds = %673, %651
  %681 = load i32, ptr %NEXT_PC, align 4
  store i32 %681, ptr %PC, align 4
  %682 = add i32 %681, 4
  store i32 %682, ptr %NEXT_PC, align 4
  %683 = load i32, ptr %EAX, align 4
  %684 = load i32, ptr %DSBASE, align 4
  %685 = add i32 %683, 13
  %686 = add i32 %685, %684
  %687 = load ptr, ptr %MEMORY, align 4
  %688 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %687, i32 noundef %686) #3
  %689 = zext i8 %688 to i32
  %690 = zext i8 %688 to i32
  %691 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %689, i32 noundef 0, i32 noundef %690) #3
  %692 = zext i1 %691 to i8
  %693 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %692, ptr %693, align 1
  %694 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %688)
  %695 = and i8 %694, 1
  %696 = xor i8 %695, 1
  %697 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %696, ptr %697, align 1
  %698 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %698, align 1
  %699 = icmp eq i8 %688, 0
  %700 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %699, i32 noundef %689, i32 noundef 0, i32 noundef %690) #3
  %701 = zext i1 %700 to i8
  %702 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %701, ptr %702, align 1
  %703 = icmp slt i8 %688, 0
  %704 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %703, i32 noundef %689, i32 noundef 0, i32 noundef %690) #3
  %705 = zext i1 %704 to i8
  %706 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %705, ptr %706, align 1
  %707 = lshr i8 %688, 7
  %708 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %689, i32 noundef 0, i32 noundef %690) #3
  %709 = zext i1 %708 to i8
  %710 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %709, ptr %710, align 1
  store ptr %687, ptr %MEMORY, align 4
  br label %711

711:                                              ; preds = %680
  %712 = load i32, ptr %NEXT_PC, align 4
  store i32 %712, ptr %PC, align 4
  %713 = add i32 %712, 2
  store i32 %713, ptr %NEXT_PC, align 4
  %714 = load i32, ptr %NEXT_PC, align 4
  %715 = sub i32 %714, 20
  %716 = load i32, ptr %NEXT_PC, align 4
  %717 = load ptr, ptr %MEMORY, align 4
  %718 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %719 = load i8, ptr %718, align 1
  %720 = icmp ne i8 %719, 0
  %721 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %720) #4
  %722 = zext i1 %721 to i8
  store i8 %722, ptr %BRANCH_TAKEN, align 1
  %723 = select i1 %721, i32 %715, i32 %716
  store i32 %723, ptr %NEXT_PC, align 4
  store ptr %717, ptr %MEMORY, align 4
  %724 = load i8, ptr %BRANCH_TAKEN, align 1
  %725 = icmp eq i8 %724, 1
  br i1 %725, label %594, label %543

726:                                              ; preds = %543
  %727 = load i32, ptr %NEXT_PC, align 4
  store i32 %727, ptr %PC, align 4
  %728 = add i32 %727, 2
  store i32 %728, ptr %NEXT_PC, align 4
  %729 = load i32, ptr %ESI, align 4
  %730 = load ptr, ptr %MEMORY, align 4
  store i32 %729, ptr %EAX, align 4
  store ptr %730, ptr %MEMORY, align 4
  br label %731

731:                                              ; preds = %726
  %732 = load i32, ptr %NEXT_PC, align 4
  store i32 %732, ptr %PC, align 4
  %733 = add i32 %732, 3
  store i32 %733, ptr %NEXT_PC, align 4
  %734 = load i32, ptr %EBP, align 4
  %735 = load i32, ptr %SSBASE, align 4
  %736 = sub i32 %734, 12
  %737 = add i32 %736, %735
  %738 = load i32, ptr %EBX, align 4
  %739 = load ptr, ptr %MEMORY, align 4
  %740 = call noundef ptr @__remill_write_memory_32(ptr noundef %739, i32 noundef %737, i32 noundef %738) #3
  store ptr %740, ptr %MEMORY, align 4
  br label %741

741:                                              ; preds = %731
  %742 = load i32, ptr %NEXT_PC, align 4
  store i32 %742, ptr %PC, align 4
  %743 = add i32 %742, 2
  store i32 %743, ptr %NEXT_PC, align 4
  %744 = load i32, ptr %ESI, align 4
  %745 = load i32, ptr %EDI, align 4
  %746 = load ptr, ptr %MEMORY, align 4
  %747 = sub i32 %744, %745
  %748 = icmp ult i32 %744, %745
  %749 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %748, i32 noundef %744, i32 noundef %745, i32 noundef %747) #3
  %750 = zext i1 %749 to i8
  %751 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %750, ptr %751, align 1
  %752 = trunc i32 %747 to i8
  %753 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %752)
  %754 = and i8 %753, 1
  %755 = xor i8 %754, 1
  %756 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %755, ptr %756, align 1
  %757 = xor i32 %747, %744
  %758 = xor i32 %757, %745
  %759 = trunc i32 %758 to i8
  %760 = lshr i8 %759, 4
  %761 = and i8 %760, 1
  %762 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %761, ptr %762, align 1
  %763 = icmp eq i32 %744, %745
  %764 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %763, i32 noundef %744, i32 noundef %745, i32 noundef %747) #3
  %765 = zext i1 %764 to i8
  %766 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %765, ptr %766, align 1
  %767 = icmp slt i32 %747, 0
  %768 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %767, i32 noundef %744, i32 noundef %745, i32 noundef %747) #3
  %769 = zext i1 %768 to i8
  %770 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %769, ptr %770, align 1
  %771 = xor i32 %745, %744
  %772 = lshr i32 %771, 31
  %773 = lshr i32 %757, 31
  %774 = add nuw nsw i32 %773, %772
  %775 = icmp eq i32 %774, 2
  %776 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %775, i32 noundef %744, i32 noundef %745, i32 noundef %747) #3
  %777 = zext i1 %776 to i8
  %778 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %777, ptr %778, align 1
  store ptr %746, ptr %MEMORY, align 4
  br label %779

779:                                              ; preds = %741
  %780 = load i32, ptr %NEXT_PC, align 4
  store i32 %780, ptr %PC, align 4
  %781 = add i32 %780, 2
  store i32 %781, ptr %NEXT_PC, align 4
  %782 = load i32, ptr %NEXT_PC, align 4
  %783 = add i32 %782, 69
  %784 = load i32, ptr %NEXT_PC, align 4
  %785 = load ptr, ptr %MEMORY, align 4
  %786 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %787 = load i8, ptr %786, align 1
  %788 = icmp ne i8 %787, 0
  %789 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %788) #4
  %790 = zext i1 %789 to i8
  store i8 %790, ptr %BRANCH_TAKEN, align 1
  %791 = select i1 %789, i32 %783, i32 %784
  store i32 %791, ptr %NEXT_PC, align 4
  store ptr %785, ptr %MEMORY, align 4
  %792 = load i8, ptr %BRANCH_TAKEN, align 1
  %793 = icmp eq i8 %792, 1
  br i1 %793, label %794, label %803

794:                                              ; preds = %1253, %779
  %795 = load i32, ptr %NEXT_PC, align 4
  store i32 %795, ptr %PC, align 4
  %796 = add i32 %795, 3
  store i32 %796, ptr %NEXT_PC, align 4
  %797 = load i32, ptr %EBP, align 4
  %798 = load i32, ptr %SSBASE, align 4
  %799 = sub i32 %797, 4
  %800 = add i32 %799, %798
  %801 = load ptr, ptr %MEMORY, align 4
  %802 = call noundef i32 @__remill_read_memory_32(ptr noundef %801, i32 noundef %800) #3
  store i32 %802, ptr %EAX, align 4
  store ptr %801, ptr %MEMORY, align 4
  br label %1263

803:                                              ; preds = %779
  %804 = load i32, ptr %NEXT_PC, align 4
  store i32 %804, ptr %PC, align 4
  %805 = add i32 %804, 1
  store i32 %805, ptr %NEXT_PC, align 4
  %806 = load ptr, ptr %MEMORY, align 4
  store ptr %806, ptr %MEMORY, align 4
  br label %807

807:                                              ; preds = %1238, %803
  %808 = load i32, ptr %NEXT_PC, align 4
  store i32 %808, ptr %PC, align 4
  %809 = add i32 %808, 3
  store i32 %809, ptr %NEXT_PC, align 4
  %810 = load i32, ptr %EAX, align 4
  %811 = load i32, ptr %DSBASE, align 4
  %812 = add i32 %810, 8
  %813 = add i32 %812, %811
  %814 = load ptr, ptr %MEMORY, align 4
  %815 = call noundef i32 @__remill_read_memory_32(ptr noundef %814, i32 noundef %813) #3
  store i32 %815, ptr %ECX, align 4
  store ptr %814, ptr %MEMORY, align 4
  br label %816

816:                                              ; preds = %807
  %817 = load i32, ptr %NEXT_PC, align 4
  store i32 %817, ptr %PC, align 4
  %818 = add i32 %817, 1
  store i32 %818, ptr %NEXT_PC, align 4
  %819 = load i32, ptr %EBX, align 4
  %820 = load ptr, ptr %MEMORY, align 4
  %821 = add i32 %819, 1
  store i32 %821, ptr %EBX, align 4
  %822 = trunc i32 %821 to i8
  %823 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %822)
  %824 = and i8 %823, 1
  %825 = xor i8 %824, 1
  %826 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %825, ptr %826, align 1
  %827 = xor i32 %821, %819
  %828 = trunc i32 %827 to i8
  %829 = lshr i8 %828, 4
  %830 = and i8 %829, 1
  %831 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %830, ptr %831, align 1
  %832 = icmp eq i32 %821, 0
  %833 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %832, i32 noundef %819, i32 noundef 1, i32 noundef %821) #3
  %834 = zext i1 %833 to i8
  %835 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %834, ptr %835, align 1
  %836 = icmp slt i32 %821, 0
  %837 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %836, i32 noundef %819, i32 noundef 1, i32 noundef %821) #3
  %838 = zext i1 %837 to i8
  %839 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %838, ptr %839, align 1
  %840 = lshr i32 %827, 31
  %841 = lshr i32 %821, 31
  %842 = add nuw nsw i32 %840, %841
  %843 = icmp eq i32 %842, 2
  %844 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %843, i32 noundef %819, i32 noundef 1, i32 noundef %821) #3
  %845 = zext i1 %844 to i8
  %846 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %845, ptr %846, align 1
  store ptr %820, ptr %MEMORY, align 4
  br label %847

847:                                              ; preds = %816
  %848 = load i32, ptr %NEXT_PC, align 4
  store i32 %848, ptr %PC, align 4
  %849 = add i32 %848, 4
  store i32 %849, ptr %NEXT_PC, align 4
  %850 = load i32, ptr %ECX, align 4
  %851 = load i32, ptr %DSBASE, align 4
  %852 = add i32 %850, 13
  %853 = add i32 %852, %851
  %854 = load ptr, ptr %MEMORY, align 4
  %855 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %854, i32 noundef %853) #3
  %856 = zext i8 %855 to i32
  %857 = zext i8 %855 to i32
  %858 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %856, i32 noundef 0, i32 noundef %857) #3
  %859 = zext i1 %858 to i8
  %860 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %859, ptr %860, align 1
  %861 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %855)
  %862 = and i8 %861, 1
  %863 = xor i8 %862, 1
  %864 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %863, ptr %864, align 1
  %865 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %865, align 1
  %866 = icmp eq i8 %855, 0
  %867 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %866, i32 noundef %856, i32 noundef 0, i32 noundef %857) #3
  %868 = zext i1 %867 to i8
  %869 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %868, ptr %869, align 1
  %870 = icmp slt i8 %855, 0
  %871 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %870, i32 noundef %856, i32 noundef 0, i32 noundef %857) #3
  %872 = zext i1 %871 to i8
  %873 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %872, ptr %873, align 1
  %874 = lshr i8 %855, 7
  %875 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %856, i32 noundef 0, i32 noundef %857) #3
  %876 = zext i1 %875 to i8
  %877 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %876, ptr %877, align 1
  store ptr %854, ptr %MEMORY, align 4
  br label %878

878:                                              ; preds = %847
  %879 = load i32, ptr %NEXT_PC, align 4
  store i32 %879, ptr %PC, align 4
  %880 = add i32 %879, 2
  store i32 %880, ptr %NEXT_PC, align 4
  %881 = load i32, ptr %NEXT_PC, align 4
  %882 = add i32 %881, 29
  %883 = load i32, ptr %NEXT_PC, align 4
  %884 = load ptr, ptr %MEMORY, align 4
  %885 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %886 = load i8, ptr %885, align 1
  %887 = icmp ne i8 %886, 0
  %888 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %887) #4
  %889 = zext i1 %888 to i8
  store i8 %889, ptr %BRANCH_TAKEN, align 1
  %890 = select i1 %888, i32 %882, i32 %883
  store i32 %890, ptr %NEXT_PC, align 4
  store ptr %884, ptr %MEMORY, align 4
  %891 = load i8, ptr %BRANCH_TAKEN, align 1
  %892 = icmp eq i8 %891, 1
  br i1 %892, label %893, label %898

893:                                              ; preds = %878
  %894 = load i32, ptr %NEXT_PC, align 4
  store i32 %894, ptr %PC, align 4
  %895 = add i32 %894, 2
  store i32 %895, ptr %NEXT_PC, align 4
  %896 = load i32, ptr %ECX, align 4
  %897 = load ptr, ptr %MEMORY, align 4
  store i32 %896, ptr %EAX, align 4
  store ptr %897, ptr %MEMORY, align 4
  br label %1120

898:                                              ; preds = %878
  %899 = load i32, ptr %NEXT_PC, align 4
  store i32 %899, ptr %PC, align 4
  %900 = add i32 %899, 3
  store i32 %900, ptr %NEXT_PC, align 4
  %901 = load i32, ptr %EAX, align 4
  %902 = load i32, ptr %DSBASE, align 4
  %903 = add i32 %901, 4
  %904 = add i32 %903, %902
  %905 = load ptr, ptr %MEMORY, align 4
  %906 = call noundef i32 @__remill_read_memory_32(ptr noundef %905, i32 noundef %904) #3
  store i32 %906, ptr %ECX, align 4
  store ptr %905, ptr %MEMORY, align 4
  br label %907

907:                                              ; preds = %898
  %908 = load i32, ptr %NEXT_PC, align 4
  store i32 %908, ptr %PC, align 4
  %909 = add i32 %908, 4
  store i32 %909, ptr %NEXT_PC, align 4
  %910 = load i32, ptr %ECX, align 4
  %911 = load i32, ptr %DSBASE, align 4
  %912 = add i32 %910, 13
  %913 = add i32 %912, %911
  %914 = load ptr, ptr %MEMORY, align 4
  %915 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %914, i32 noundef %913) #3
  %916 = zext i8 %915 to i32
  %917 = zext i8 %915 to i32
  %918 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %916, i32 noundef 0, i32 noundef %917) #3
  %919 = zext i1 %918 to i8
  %920 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %919, ptr %920, align 1
  %921 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %915)
  %922 = and i8 %921, 1
  %923 = xor i8 %922, 1
  %924 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %923, ptr %924, align 1
  %925 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %925, align 1
  %926 = icmp eq i8 %915, 0
  %927 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %926, i32 noundef %916, i32 noundef 0, i32 noundef %917) #3
  %928 = zext i1 %927 to i8
  %929 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %928, ptr %929, align 1
  %930 = icmp slt i8 %915, 0
  %931 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %930, i32 noundef %916, i32 noundef 0, i32 noundef %917) #3
  %932 = zext i1 %931 to i8
  %933 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %932, ptr %933, align 1
  %934 = lshr i8 %915, 7
  %935 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %916, i32 noundef 0, i32 noundef %917) #3
  %936 = zext i1 %935 to i8
  %937 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %936, ptr %937, align 1
  store ptr %914, ptr %MEMORY, align 4
  br label %938

938:                                              ; preds = %907
  %939 = load i32, ptr %NEXT_PC, align 4
  store i32 %939, ptr %PC, align 4
  %940 = add i32 %939, 2
  store i32 %940, ptr %NEXT_PC, align 4
  %941 = load i32, ptr %NEXT_PC, align 4
  %942 = add i32 %941, 16
  %943 = load i32, ptr %NEXT_PC, align 4
  %944 = load ptr, ptr %MEMORY, align 4
  %945 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %946 = load i8, ptr %945, align 1
  %947 = icmp eq i8 %946, 0
  %948 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %947) #4
  %949 = zext i1 %948 to i8
  store i8 %949, ptr %BRANCH_TAKEN, align 1
  %950 = select i1 %948, i32 %942, i32 %943
  store i32 %950, ptr %NEXT_PC, align 4
  store ptr %944, ptr %MEMORY, align 4
  %951 = load i8, ptr %BRANCH_TAKEN, align 1
  %952 = icmp eq i8 %951, 1
  br i1 %952, label %953, label %958

953:                                              ; preds = %1060, %1000, %938
  %954 = load i32, ptr %NEXT_PC, align 4
  store i32 %954, ptr %PC, align 4
  %955 = add i32 %954, 2
  store i32 %955, ptr %NEXT_PC, align 4
  %956 = load i32, ptr %ECX, align 4
  %957 = load ptr, ptr %MEMORY, align 4
  store i32 %956, ptr %EAX, align 4
  store ptr %957, ptr %MEMORY, align 4
  br label %1075

958:                                              ; preds = %1060, %938
  %959 = load i32, ptr %NEXT_PC, align 4
  store i32 %959, ptr %PC, align 4
  %960 = add i32 %959, 3
  store i32 %960, ptr %NEXT_PC, align 4
  %961 = load i32, ptr %EAX, align 4
  %962 = load i32, ptr %ECX, align 4
  %963 = load i32, ptr %DSBASE, align 4
  %964 = add i32 %962, 8
  %965 = add i32 %964, %963
  %966 = load ptr, ptr %MEMORY, align 4
  %967 = call noundef i32 @__remill_read_memory_32(ptr noundef %966, i32 noundef %965) #3
  %968 = sub i32 %961, %967
  %969 = icmp ult i32 %961, %967
  %970 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %969, i32 noundef %961, i32 noundef %967, i32 noundef %968) #3
  %971 = zext i1 %970 to i8
  %972 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %971, ptr %972, align 1
  %973 = trunc i32 %968 to i8
  %974 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %973)
  %975 = and i8 %974, 1
  %976 = xor i8 %975, 1
  %977 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %976, ptr %977, align 1
  %978 = xor i32 %968, %961
  %979 = xor i32 %978, %967
  %980 = trunc i32 %979 to i8
  %981 = lshr i8 %980, 4
  %982 = and i8 %981, 1
  %983 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %982, ptr %983, align 1
  %984 = icmp eq i32 %961, %967
  %985 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %984, i32 noundef %961, i32 noundef %967, i32 noundef %968) #3
  %986 = zext i1 %985 to i8
  %987 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %986, ptr %987, align 1
  %988 = icmp slt i32 %968, 0
  %989 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %988, i32 noundef %961, i32 noundef %967, i32 noundef %968) #3
  %990 = zext i1 %989 to i8
  %991 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %990, ptr %991, align 1
  %992 = xor i32 %967, %961
  %993 = lshr i32 %992, 31
  %994 = lshr i32 %978, 31
  %995 = add nuw nsw i32 %994, %993
  %996 = icmp eq i32 %995, 2
  %997 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %996, i32 noundef %961, i32 noundef %967, i32 noundef %968) #3
  %998 = zext i1 %997 to i8
  %999 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %998, ptr %999, align 1
  store ptr %966, ptr %MEMORY, align 4
  br label %1000

1000:                                             ; preds = %958
  %1001 = load i32, ptr %NEXT_PC, align 4
  store i32 %1001, ptr %PC, align 4
  %1002 = add i32 %1001, 2
  store i32 %1002, ptr %NEXT_PC, align 4
  %1003 = load i32, ptr %NEXT_PC, align 4
  %1004 = add i32 %1003, 11
  %1005 = load i32, ptr %NEXT_PC, align 4
  %1006 = load ptr, ptr %MEMORY, align 4
  %1007 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1008 = load i8, ptr %1007, align 1
  %1009 = icmp eq i8 %1008, 0
  %1010 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1009) #4
  %1011 = zext i1 %1010 to i8
  store i8 %1011, ptr %BRANCH_TAKEN, align 1
  %1012 = select i1 %1010, i32 %1004, i32 %1005
  store i32 %1012, ptr %NEXT_PC, align 4
  store ptr %1006, ptr %MEMORY, align 4
  %1013 = load i8, ptr %BRANCH_TAKEN, align 1
  %1014 = icmp eq i8 %1013, 1
  br i1 %1014, label %953, label %1015

1015:                                             ; preds = %1000
  %1016 = load i32, ptr %NEXT_PC, align 4
  store i32 %1016, ptr %PC, align 4
  %1017 = add i32 %1016, 2
  store i32 %1017, ptr %NEXT_PC, align 4
  %1018 = load i32, ptr %ECX, align 4
  %1019 = load ptr, ptr %MEMORY, align 4
  store i32 %1018, ptr %EAX, align 4
  store ptr %1019, ptr %MEMORY, align 4
  br label %1020

1020:                                             ; preds = %1015
  %1021 = load i32, ptr %NEXT_PC, align 4
  store i32 %1021, ptr %PC, align 4
  %1022 = add i32 %1021, 3
  store i32 %1022, ptr %NEXT_PC, align 4
  %1023 = load i32, ptr %ECX, align 4
  %1024 = load i32, ptr %DSBASE, align 4
  %1025 = add i32 %1023, 4
  %1026 = add i32 %1025, %1024
  %1027 = load ptr, ptr %MEMORY, align 4
  %1028 = call noundef i32 @__remill_read_memory_32(ptr noundef %1027, i32 noundef %1026) #3
  store i32 %1028, ptr %ECX, align 4
  store ptr %1027, ptr %MEMORY, align 4
  br label %1029

1029:                                             ; preds = %1020
  %1030 = load i32, ptr %NEXT_PC, align 4
  store i32 %1030, ptr %PC, align 4
  %1031 = add i32 %1030, 4
  store i32 %1031, ptr %NEXT_PC, align 4
  %1032 = load i32, ptr %ECX, align 4
  %1033 = load i32, ptr %DSBASE, align 4
  %1034 = add i32 %1032, 13
  %1035 = add i32 %1034, %1033
  %1036 = load ptr, ptr %MEMORY, align 4
  %1037 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1036, i32 noundef %1035) #3
  %1038 = zext i8 %1037 to i32
  %1039 = zext i8 %1037 to i32
  %1040 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1038, i32 noundef 0, i32 noundef %1039) #3
  %1041 = zext i1 %1040 to i8
  %1042 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1041, ptr %1042, align 1
  %1043 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1037)
  %1044 = and i8 %1043, 1
  %1045 = xor i8 %1044, 1
  %1046 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1045, ptr %1046, align 1
  %1047 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1047, align 1
  %1048 = icmp eq i8 %1037, 0
  %1049 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1048, i32 noundef %1038, i32 noundef 0, i32 noundef %1039) #3
  %1050 = zext i1 %1049 to i8
  %1051 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1050, ptr %1051, align 1
  %1052 = icmp slt i8 %1037, 0
  %1053 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1052, i32 noundef %1038, i32 noundef 0, i32 noundef %1039) #3
  %1054 = zext i1 %1053 to i8
  %1055 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1054, ptr %1055, align 1
  %1056 = lshr i8 %1037, 7
  %1057 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1038, i32 noundef 0, i32 noundef %1039) #3
  %1058 = zext i1 %1057 to i8
  %1059 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1058, ptr %1059, align 1
  store ptr %1036, ptr %MEMORY, align 4
  br label %1060

1060:                                             ; preds = %1029
  %1061 = load i32, ptr %NEXT_PC, align 4
  store i32 %1061, ptr %PC, align 4
  %1062 = add i32 %1061, 2
  store i32 %1062, ptr %NEXT_PC, align 4
  %1063 = load i32, ptr %NEXT_PC, align 4
  %1064 = sub i32 %1063, 16
  %1065 = load i32, ptr %NEXT_PC, align 4
  %1066 = load ptr, ptr %MEMORY, align 4
  %1067 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1068 = load i8, ptr %1067, align 1
  %1069 = icmp ne i8 %1068, 0
  %1070 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1069) #4
  %1071 = zext i1 %1070 to i8
  store i8 %1071, ptr %BRANCH_TAKEN, align 1
  %1072 = select i1 %1070, i32 %1064, i32 %1065
  store i32 %1072, ptr %NEXT_PC, align 4
  store ptr %1066, ptr %MEMORY, align 4
  %1073 = load i8, ptr %BRANCH_TAKEN, align 1
  %1074 = icmp eq i8 %1073, 1
  br i1 %1074, label %958, label %953

1075:                                             ; preds = %953
  %1076 = load i32, ptr %NEXT_PC, align 4
  store i32 %1076, ptr %PC, align 4
  %1077 = add i32 %1076, 2
  store i32 %1077, ptr %NEXT_PC, align 4
  %1078 = load i32, ptr %NEXT_PC, align 4
  %1079 = add i32 %1078, 22
  %1080 = load ptr, ptr %MEMORY, align 4
  %1081 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1079, ptr %1081, align 8
  store i32 %1079, ptr %NEXT_PC, align 4
  store ptr %1080, ptr %MEMORY, align 4
  br label %1082

1082:                                             ; preds = %1223, %1159, %1075
  %1083 = load i32, ptr %NEXT_PC, align 4
  store i32 %1083, ptr %PC, align 4
  %1084 = add i32 %1083, 2
  store i32 %1084, ptr %NEXT_PC, align 4
  %1085 = load i32, ptr %EAX, align 4
  %1086 = load i32, ptr %EDI, align 4
  %1087 = load ptr, ptr %MEMORY, align 4
  %1088 = sub i32 %1085, %1086
  %1089 = icmp ult i32 %1085, %1086
  %1090 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1089, i32 noundef %1085, i32 noundef %1086, i32 noundef %1088) #3
  %1091 = zext i1 %1090 to i8
  %1092 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1091, ptr %1092, align 1
  %1093 = trunc i32 %1088 to i8
  %1094 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1093)
  %1095 = and i8 %1094, 1
  %1096 = xor i8 %1095, 1
  %1097 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1096, ptr %1097, align 1
  %1098 = xor i32 %1088, %1085
  %1099 = xor i32 %1098, %1086
  %1100 = trunc i32 %1099 to i8
  %1101 = lshr i8 %1100, 4
  %1102 = and i8 %1101, 1
  %1103 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1102, ptr %1103, align 1
  %1104 = icmp eq i32 %1085, %1086
  %1105 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1104, i32 noundef %1085, i32 noundef %1086, i32 noundef %1088) #3
  %1106 = zext i1 %1105 to i8
  %1107 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1106, ptr %1107, align 1
  %1108 = icmp slt i32 %1088, 0
  %1109 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1108, i32 noundef %1085, i32 noundef %1086, i32 noundef %1088) #3
  %1110 = zext i1 %1109 to i8
  %1111 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1110, ptr %1111, align 1
  %1112 = xor i32 %1086, %1085
  %1113 = lshr i32 %1112, 31
  %1114 = lshr i32 %1098, 31
  %1115 = add nuw nsw i32 %1114, %1113
  %1116 = icmp eq i32 %1115, 2
  %1117 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1116, i32 noundef %1085, i32 noundef %1086, i32 noundef %1088) #3
  %1118 = zext i1 %1117 to i8
  %1119 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1118, ptr %1119, align 1
  store ptr %1087, ptr %MEMORY, align 4
  br label %1238

1120:                                             ; preds = %893
  %1121 = load i32, ptr %NEXT_PC, align 4
  store i32 %1121, ptr %PC, align 4
  %1122 = add i32 %1121, 2
  store i32 %1122, ptr %NEXT_PC, align 4
  %1123 = load i32, ptr %EAX, align 4
  %1124 = load i32, ptr %DSBASE, align 4
  %1125 = add i32 %1123, %1124
  %1126 = load ptr, ptr %MEMORY, align 4
  %1127 = call noundef i32 @__remill_read_memory_32(ptr noundef %1126, i32 noundef %1125) #3
  store i32 %1127, ptr %EDX, align 4
  store ptr %1126, ptr %MEMORY, align 4
  br label %1128

1128:                                             ; preds = %1120
  %1129 = load i32, ptr %NEXT_PC, align 4
  store i32 %1129, ptr %PC, align 4
  %1130 = add i32 %1129, 4
  store i32 %1130, ptr %NEXT_PC, align 4
  %1131 = load i32, ptr %EDX, align 4
  %1132 = load i32, ptr %DSBASE, align 4
  %1133 = add i32 %1131, 13
  %1134 = add i32 %1133, %1132
  %1135 = load ptr, ptr %MEMORY, align 4
  %1136 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1135, i32 noundef %1134) #3
  %1137 = zext i8 %1136 to i32
  %1138 = zext i8 %1136 to i32
  %1139 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1137, i32 noundef 0, i32 noundef %1138) #3
  %1140 = zext i1 %1139 to i8
  %1141 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1140, ptr %1141, align 1
  %1142 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1136)
  %1143 = and i8 %1142, 1
  %1144 = xor i8 %1143, 1
  %1145 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1144, ptr %1145, align 1
  %1146 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1146, align 1
  %1147 = icmp eq i8 %1136, 0
  %1148 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1147, i32 noundef %1137, i32 noundef 0, i32 noundef %1138) #3
  %1149 = zext i1 %1148 to i8
  %1150 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1149, ptr %1150, align 1
  %1151 = icmp slt i8 %1136, 0
  %1152 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1151, i32 noundef %1137, i32 noundef 0, i32 noundef %1138) #3
  %1153 = zext i1 %1152 to i8
  %1154 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1153, ptr %1154, align 1
  %1155 = lshr i8 %1136, 7
  %1156 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1137, i32 noundef 0, i32 noundef %1138) #3
  %1157 = zext i1 %1156 to i8
  %1158 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1157, ptr %1158, align 1
  store ptr %1135, ptr %MEMORY, align 4
  br label %1159

1159:                                             ; preds = %1128
  %1160 = load i32, ptr %NEXT_PC, align 4
  store i32 %1160, ptr %PC, align 4
  %1161 = add i32 %1160, 2
  store i32 %1161, ptr %NEXT_PC, align 4
  %1162 = load i32, ptr %NEXT_PC, align 4
  %1163 = add i32 %1162, 12
  %1164 = load i32, ptr %NEXT_PC, align 4
  %1165 = load ptr, ptr %MEMORY, align 4
  %1166 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1167 = load i8, ptr %1166, align 1
  %1168 = icmp eq i8 %1167, 0
  %1169 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1168) #4
  %1170 = zext i1 %1169 to i8
  store i8 %1170, ptr %BRANCH_TAKEN, align 1
  %1171 = select i1 %1169, i32 %1163, i32 %1164
  store i32 %1171, ptr %NEXT_PC, align 4
  store ptr %1165, ptr %MEMORY, align 4
  %1172 = load i8, ptr %BRANCH_TAKEN, align 1
  %1173 = icmp eq i8 %1172, 1
  br i1 %1173, label %1082, label %1174

1174:                                             ; preds = %1223, %1159
  %1175 = load i32, ptr %NEXT_PC, align 4
  store i32 %1175, ptr %PC, align 4
  %1176 = add i32 %1175, 2
  store i32 %1176, ptr %NEXT_PC, align 4
  %1177 = load i32, ptr %EDX, align 4
  %1178 = load i32, ptr %DSBASE, align 4
  %1179 = add i32 %1177, %1178
  %1180 = load ptr, ptr %MEMORY, align 4
  %1181 = call noundef i32 @__remill_read_memory_32(ptr noundef %1180, i32 noundef %1179) #3
  store i32 %1181, ptr %ECX, align 4
  store ptr %1180, ptr %MEMORY, align 4
  br label %1182

1182:                                             ; preds = %1174
  %1183 = load i32, ptr %NEXT_PC, align 4
  store i32 %1183, ptr %PC, align 4
  %1184 = add i32 %1183, 2
  store i32 %1184, ptr %NEXT_PC, align 4
  %1185 = load i32, ptr %EDX, align 4
  %1186 = load ptr, ptr %MEMORY, align 4
  store i32 %1185, ptr %EAX, align 4
  store ptr %1186, ptr %MEMORY, align 4
  br label %1187

1187:                                             ; preds = %1182
  %1188 = load i32, ptr %NEXT_PC, align 4
  store i32 %1188, ptr %PC, align 4
  %1189 = add i32 %1188, 2
  store i32 %1189, ptr %NEXT_PC, align 4
  %1190 = load i32, ptr %ECX, align 4
  %1191 = load ptr, ptr %MEMORY, align 4
  store i32 %1190, ptr %EDX, align 4
  store ptr %1191, ptr %MEMORY, align 4
  br label %1192

1192:                                             ; preds = %1187
  %1193 = load i32, ptr %NEXT_PC, align 4
  store i32 %1193, ptr %PC, align 4
  %1194 = add i32 %1193, 4
  store i32 %1194, ptr %NEXT_PC, align 4
  %1195 = load i32, ptr %ECX, align 4
  %1196 = load i32, ptr %DSBASE, align 4
  %1197 = add i32 %1195, 13
  %1198 = add i32 %1197, %1196
  %1199 = load ptr, ptr %MEMORY, align 4
  %1200 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1199, i32 noundef %1198) #3
  %1201 = zext i8 %1200 to i32
  %1202 = zext i8 %1200 to i32
  %1203 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1201, i32 noundef 0, i32 noundef %1202) #3
  %1204 = zext i1 %1203 to i8
  %1205 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1204, ptr %1205, align 1
  %1206 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1200)
  %1207 = and i8 %1206, 1
  %1208 = xor i8 %1207, 1
  %1209 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1208, ptr %1209, align 1
  %1210 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1210, align 1
  %1211 = icmp eq i8 %1200, 0
  %1212 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1211, i32 noundef %1201, i32 noundef 0, i32 noundef %1202) #3
  %1213 = zext i1 %1212 to i8
  %1214 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1213, ptr %1214, align 1
  %1215 = icmp slt i8 %1200, 0
  %1216 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1215, i32 noundef %1201, i32 noundef 0, i32 noundef %1202) #3
  %1217 = zext i1 %1216 to i8
  %1218 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1217, ptr %1218, align 1
  %1219 = lshr i8 %1200, 7
  %1220 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1201, i32 noundef 0, i32 noundef %1202) #3
  %1221 = zext i1 %1220 to i8
  %1222 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1221, ptr %1222, align 1
  store ptr %1199, ptr %MEMORY, align 4
  br label %1223

1223:                                             ; preds = %1192
  %1224 = load i32, ptr %NEXT_PC, align 4
  store i32 %1224, ptr %PC, align 4
  %1225 = add i32 %1224, 2
  store i32 %1225, ptr %NEXT_PC, align 4
  %1226 = load i32, ptr %NEXT_PC, align 4
  %1227 = sub i32 %1226, 12
  %1228 = load i32, ptr %NEXT_PC, align 4
  %1229 = load ptr, ptr %MEMORY, align 4
  %1230 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1231 = load i8, ptr %1230, align 1
  %1232 = icmp ne i8 %1231, 0
  %1233 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1232) #4
  %1234 = zext i1 %1233 to i8
  store i8 %1234, ptr %BRANCH_TAKEN, align 1
  %1235 = select i1 %1233, i32 %1227, i32 %1228
  store i32 %1235, ptr %NEXT_PC, align 4
  store ptr %1229, ptr %MEMORY, align 4
  %1236 = load i8, ptr %BRANCH_TAKEN, align 1
  %1237 = icmp eq i8 %1236, 1
  br i1 %1237, label %1174, label %1082

1238:                                             ; preds = %1082
  %1239 = load i32, ptr %NEXT_PC, align 4
  store i32 %1239, ptr %PC, align 4
  %1240 = add i32 %1239, 2
  store i32 %1240, ptr %NEXT_PC, align 4
  %1241 = load i32, ptr %NEXT_PC, align 4
  %1242 = sub i32 %1241, 65
  %1243 = load i32, ptr %NEXT_PC, align 4
  %1244 = load ptr, ptr %MEMORY, align 4
  %1245 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1246 = load i8, ptr %1245, align 1
  %1247 = icmp eq i8 %1246, 0
  %1248 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1247) #4
  %1249 = zext i1 %1248 to i8
  store i8 %1249, ptr %BRANCH_TAKEN, align 1
  %1250 = select i1 %1248, i32 %1242, i32 %1243
  store i32 %1250, ptr %NEXT_PC, align 4
  store ptr %1244, ptr %MEMORY, align 4
  %1251 = load i8, ptr %BRANCH_TAKEN, align 1
  %1252 = icmp eq i8 %1251, 1
  br i1 %1252, label %807, label %1253

1253:                                             ; preds = %1238
  %1254 = load i32, ptr %NEXT_PC, align 4
  store i32 %1254, ptr %PC, align 4
  %1255 = add i32 %1254, 3
  store i32 %1255, ptr %NEXT_PC, align 4
  %1256 = load i32, ptr %EBP, align 4
  %1257 = load i32, ptr %SSBASE, align 4
  %1258 = sub i32 %1256, 12
  %1259 = add i32 %1258, %1257
  %1260 = load i32, ptr %EBX, align 4
  %1261 = load ptr, ptr %MEMORY, align 4
  %1262 = call noundef ptr @__remill_write_memory_32(ptr noundef %1261, i32 noundef %1259, i32 noundef %1260) #3
  store ptr %1262, ptr %MEMORY, align 4
  br label %794

1263:                                             ; preds = %794
  %1264 = load i32, ptr %NEXT_PC, align 4
  store i32 %1264, ptr %PC, align 4
  %1265 = add i32 %1264, 3
  store i32 %1265, ptr %NEXT_PC, align 4
  %1266 = load i32, ptr %EBP, align 4
  %1267 = load i32, ptr %SSBASE, align 4
  %1268 = add i32 %1266, 8
  %1269 = add i32 %1268, %1267
  %1270 = load i32, ptr %ESI, align 4
  %1271 = load ptr, ptr %MEMORY, align 4
  %1272 = call noundef ptr @__remill_write_memory_32(ptr noundef %1271, i32 noundef %1269, i32 noundef %1270) #3
  store ptr %1272, ptr %MEMORY, align 4
  br label %1273

1273:                                             ; preds = %1263
  %1274 = load i32, ptr %NEXT_PC, align 4
  store i32 %1274, ptr %PC, align 4
  %1275 = add i32 %1274, 2
  store i32 %1275, ptr %NEXT_PC, align 4
  %1276 = load i32, ptr %ESI, align 4
  %1277 = load i32, ptr %EAX, align 4
  %1278 = load i32, ptr %DSBASE, align 4
  %1279 = add i32 %1277, %1278
  %1280 = load ptr, ptr %MEMORY, align 4
  %1281 = call noundef i32 @__remill_read_memory_32(ptr noundef %1280, i32 noundef %1279) #3
  %1282 = sub i32 %1276, %1281
  %1283 = icmp ult i32 %1276, %1281
  %1284 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1283, i32 noundef %1276, i32 noundef %1281, i32 noundef %1282) #3
  %1285 = zext i1 %1284 to i8
  %1286 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1285, ptr %1286, align 1
  %1287 = trunc i32 %1282 to i8
  %1288 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1287)
  %1289 = and i8 %1288, 1
  %1290 = xor i8 %1289, 1
  %1291 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1290, ptr %1291, align 1
  %1292 = xor i32 %1282, %1276
  %1293 = xor i32 %1292, %1281
  %1294 = trunc i32 %1293 to i8
  %1295 = lshr i8 %1294, 4
  %1296 = and i8 %1295, 1
  %1297 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1296, ptr %1297, align 1
  %1298 = icmp eq i32 %1276, %1281
  %1299 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1298, i32 noundef %1276, i32 noundef %1281, i32 noundef %1282) #3
  %1300 = zext i1 %1299 to i8
  %1301 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1300, ptr %1301, align 1
  %1302 = icmp slt i32 %1282, 0
  %1303 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1302, i32 noundef %1276, i32 noundef %1281, i32 noundef %1282) #3
  %1304 = zext i1 %1303 to i8
  %1305 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1304, ptr %1305, align 1
  %1306 = xor i32 %1281, %1276
  %1307 = lshr i32 %1306, 31
  %1308 = lshr i32 %1292, 31
  %1309 = add nuw nsw i32 %1308, %1307
  %1310 = icmp eq i32 %1309, 2
  %1311 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1310, i32 noundef %1276, i32 noundef %1281, i32 noundef %1282) #3
  %1312 = zext i1 %1311 to i8
  %1313 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1312, ptr %1313, align 1
  store ptr %1280, ptr %MEMORY, align 4
  br label %1314

1314:                                             ; preds = %1273
  %1315 = load i32, ptr %NEXT_PC, align 4
  store i32 %1315, ptr %PC, align 4
  %1316 = add i32 %1315, 2
  store i32 %1316, ptr %NEXT_PC, align 4
  %1317 = load i32, ptr %NEXT_PC, align 4
  %1318 = add i32 %1317, 48
  %1319 = load i32, ptr %NEXT_PC, align 4
  %1320 = load ptr, ptr %MEMORY, align 4
  %1321 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1322 = load i8, ptr %1321, align 1
  %1323 = icmp eq i8 %1322, 0
  %1324 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1323) #4
  %1325 = zext i1 %1324 to i8
  store i8 %1325, ptr %BRANCH_TAKEN, align 1
  %1326 = select i1 %1324, i32 %1318, i32 %1319
  store i32 %1326, ptr %NEXT_PC, align 4
  store ptr %1320, ptr %MEMORY, align 4
  %1327 = load i8, ptr %BRANCH_TAKEN, align 1
  %1328 = icmp eq i8 %1327, 1
  br i1 %1328, label %1329, label %1367

1329:                                             ; preds = %1398, %1314
  %1330 = load i32, ptr %NEXT_PC, align 4
  store i32 %1330, ptr %PC, align 4
  %1331 = add i32 %1330, 2
  store i32 %1331, ptr %NEXT_PC, align 4
  %1332 = load i32, ptr %ESI, align 4
  %1333 = load i32, ptr %EDI, align 4
  %1334 = load ptr, ptr %MEMORY, align 4
  %1335 = sub i32 %1332, %1333
  %1336 = icmp ult i32 %1332, %1333
  %1337 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1336, i32 noundef %1332, i32 noundef %1333, i32 noundef %1335) #3
  %1338 = zext i1 %1337 to i8
  %1339 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1338, ptr %1339, align 1
  %1340 = trunc i32 %1335 to i8
  %1341 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1340)
  %1342 = and i8 %1341, 1
  %1343 = xor i8 %1342, 1
  %1344 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1343, ptr %1344, align 1
  %1345 = xor i32 %1335, %1332
  %1346 = xor i32 %1345, %1333
  %1347 = trunc i32 %1346 to i8
  %1348 = lshr i8 %1347, 4
  %1349 = and i8 %1348, 1
  %1350 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1349, ptr %1350, align 1
  %1351 = icmp eq i32 %1332, %1333
  %1352 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1351, i32 noundef %1332, i32 noundef %1333, i32 noundef %1335) #3
  %1353 = zext i1 %1352 to i8
  %1354 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1353, ptr %1354, align 1
  %1355 = icmp slt i32 %1335, 0
  %1356 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1355, i32 noundef %1332, i32 noundef %1333, i32 noundef %1335) #3
  %1357 = zext i1 %1356 to i8
  %1358 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1357, ptr %1358, align 1
  %1359 = xor i32 %1333, %1332
  %1360 = lshr i32 %1359, 31
  %1361 = lshr i32 %1345, 31
  %1362 = add nuw nsw i32 %1361, %1360
  %1363 = icmp eq i32 %1362, 2
  %1364 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1363, i32 noundef %1332, i32 noundef %1333, i32 noundef %1335) #3
  %1365 = zext i1 %1364 to i8
  %1366 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1365, ptr %1366, align 1
  store ptr %1334, ptr %MEMORY, align 4
  br label %1588

1367:                                             ; preds = %1314
  %1368 = load i32, ptr %NEXT_PC, align 4
  store i32 %1368, ptr %PC, align 4
  %1369 = add i32 %1368, 4
  store i32 %1369, ptr %NEXT_PC, align 4
  %1370 = load i32, ptr %EDI, align 4
  %1371 = load i32, ptr %DSBASE, align 4
  %1372 = add i32 %1370, 13
  %1373 = add i32 %1372, %1371
  %1374 = load ptr, ptr %MEMORY, align 4
  %1375 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %1374, i32 noundef %1373) #3
  %1376 = zext i8 %1375 to i32
  %1377 = zext i8 %1375 to i32
  %1378 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1376, i32 noundef 0, i32 noundef %1377) #3
  %1379 = zext i1 %1378 to i8
  %1380 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1379, ptr %1380, align 1
  %1381 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1375)
  %1382 = and i8 %1381, 1
  %1383 = xor i8 %1382, 1
  %1384 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1383, ptr %1384, align 1
  %1385 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1385, align 1
  %1386 = icmp eq i8 %1375, 0
  %1387 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1386, i32 noundef %1376, i32 noundef 0, i32 noundef %1377) #3
  %1388 = zext i1 %1387 to i8
  %1389 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1388, ptr %1389, align 1
  %1390 = icmp slt i8 %1375, 0
  %1391 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1390, i32 noundef %1376, i32 noundef 0, i32 noundef %1377) #3
  %1392 = zext i1 %1391 to i8
  %1393 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1392, ptr %1393, align 1
  %1394 = lshr i8 %1375, 7
  %1395 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1376, i32 noundef 0, i32 noundef %1377) #3
  %1396 = zext i1 %1395 to i8
  %1397 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1396, ptr %1397, align 1
  store ptr %1374, ptr %MEMORY, align 4
  br label %1398

1398:                                             ; preds = %1367
  %1399 = load i32, ptr %NEXT_PC, align 4
  store i32 %1399, ptr %PC, align 4
  %1400 = add i32 %1399, 2
  store i32 %1400, ptr %NEXT_PC, align 4
  %1401 = load i32, ptr %NEXT_PC, align 4
  %1402 = add i32 %1401, 42
  %1403 = load i32, ptr %NEXT_PC, align 4
  %1404 = load ptr, ptr %MEMORY, align 4
  %1405 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1406 = load i8, ptr %1405, align 1
  %1407 = icmp ne i8 %1406, 0
  %1408 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1407) #4
  %1409 = zext i1 %1408 to i8
  store i8 %1409, ptr %BRANCH_TAKEN, align 1
  %1410 = select i1 %1408, i32 %1402, i32 %1403
  store i32 %1410, ptr %NEXT_PC, align 4
  store ptr %1404, ptr %MEMORY, align 4
  %1411 = load i8, ptr %BRANCH_TAKEN, align 1
  %1412 = icmp eq i8 %1411, 1
  br i1 %1412, label %1329, label %1413

1413:                                             ; preds = %1398
  %1414 = load i32, ptr %NEXT_PC, align 4
  store i32 %1414, ptr %PC, align 4
  %1415 = add i32 %1414, 3
  store i32 %1415, ptr %NEXT_PC, align 4
  %1416 = load i32, ptr %EBP, align 4
  %1417 = load i32, ptr %SSBASE, align 4
  %1418 = sub i32 %1416, 8
  %1419 = add i32 %1418, %1417
  %1420 = load ptr, ptr %MEMORY, align 4
  %1421 = call noundef i32 @__remill_read_memory_32(ptr noundef %1420, i32 noundef %1419) #3
  store i32 %1421, ptr %EDI, align 4
  store ptr %1420, ptr %MEMORY, align 4
  br label %1422

1422:                                             ; preds = %1413
  %1423 = load i32, ptr %NEXT_PC, align 4
  store i32 %1423, ptr %PC, align 4
  %1424 = add i32 %1423, 2
  store i32 %1424, ptr %NEXT_PC, align 4
  %1425 = load i32, ptr %EAX, align 4
  %1426 = load ptr, ptr %MEMORY, align 4
  store i32 %1425, ptr %ESI, align 4
  store ptr %1426, ptr %MEMORY, align 4
  br label %1427

1427:                                             ; preds = %1422
  %1428 = load i32, ptr %NEXT_PC, align 4
  store i32 %1428, ptr %PC, align 4
  %1429 = add i32 %1428, 2
  store i32 %1429, ptr %NEXT_PC, align 4
  %1430 = load i32, ptr %EDI, align 4
  %1431 = load ptr, ptr %MEMORY, align 4
  store i32 %1430, ptr %ECX, align 4
  store ptr %1431, ptr %MEMORY, align 4
  br label %1432

1432:                                             ; preds = %1427
  %1433 = load i32, ptr %NEXT_PC, align 4
  store i32 %1433, ptr %PC, align 4
  %1434 = add i32 %1433, 3
  store i32 %1434, ptr %NEXT_PC, align 4
  %1435 = load i32, ptr %ESI, align 4
  %1436 = load i32, ptr %DSBASE, align 4
  %1437 = add i32 %1435, 4
  %1438 = add i32 %1437, %1436
  %1439 = load ptr, ptr %MEMORY, align 4
  %1440 = call noundef i32 @__remill_read_memory_32(ptr noundef %1439, i32 noundef %1438) #3
  %1441 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1442 = load i32, ptr %1441, align 8
  %1443 = add i32 %1442, -4
  %1444 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1445 = load i32, ptr %1444, align 8
  %1446 = add i32 %1443, %1445
  %1447 = call noundef ptr @__remill_write_memory_32(ptr noundef %1439, i32 noundef %1446, i32 noundef %1440) #3
  store i32 %1443, ptr %1441, align 8
  store ptr %1447, ptr %MEMORY, align 4
  br label %1448

1448:                                             ; preds = %1432
  %1449 = load i32, ptr %NEXT_PC, align 4
  store i32 %1449, ptr %PC, align 4
  %1450 = add i32 %1449, 1
  store i32 %1450, ptr %NEXT_PC, align 4
  %1451 = load i32, ptr %EDI, align 4
  %1452 = load ptr, ptr %MEMORY, align 4
  %1453 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1454 = load i32, ptr %1453, align 8
  %1455 = add i32 %1454, -4
  %1456 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1457 = load i32, ptr %1456, align 8
  %1458 = add i32 %1455, %1457
  %1459 = call noundef ptr @__remill_write_memory_32(ptr noundef %1452, i32 noundef %1458, i32 noundef %1451) #3
  store i32 %1455, ptr %1453, align 8
  store ptr %1459, ptr %MEMORY, align 4
  br label %1460

1460:                                             ; preds = %1448
  %1461 = load i32, ptr %NEXT_PC, align 4
  store i32 %1461, ptr %PC, align 4
  %1462 = add i32 %1461, 5
  store i32 %1462, ptr %NEXT_PC, align 4
  %1463 = load i32, ptr %NEXT_PC, align 4
  %1464 = sub i32 %1463, 722260
  %1465 = load i32, ptr %NEXT_PC, align 4
  %1466 = load ptr, ptr %MEMORY, align 4
  %1467 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1468 = load i32, ptr %1467, align 8
  %1469 = add i32 %1468, -4
  %1470 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1471 = load i32, ptr %1470, align 8
  %1472 = add i32 %1469, %1471
  %1473 = call noundef ptr @__remill_write_memory_32(ptr noundef %1466, i32 noundef %1472, i32 noundef %1465) #3
  store i32 %1469, ptr %1467, align 8
  %1474 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1464, ptr %1474, align 8
  store i32 %1464, ptr %NEXT_PC, align 4
  store i32 %1465, ptr %RETURN_PC, align 4
  store ptr %1473, ptr %MEMORY, align 4
  %1475 = load ptr, ptr %MEMORY, align 4
  %1476 = load i32, ptr %PC, align 4
  %1477 = call ptr @sub_4253e0(ptr %state, i32 %1476, ptr %1475)
  %1478 = load i32, ptr %RETURN_PC, align 4
  store i32 %1478, ptr %NEXT_PC, align 4
  br label %1479

1479:                                             ; preds = %1460
  %1480 = load i32, ptr %NEXT_PC, align 4
  store i32 %1480, ptr %PC, align 4
  %1481 = add i32 %1480, 3
  store i32 %1481, ptr %NEXT_PC, align 4
  %1482 = load i32, ptr %ESI, align 4
  %1483 = load i32, ptr %DSBASE, align 4
  %1484 = add i32 %1482, 4
  %1485 = add i32 %1484, %1483
  %1486 = load i32, ptr %ESI, align 4
  %1487 = load ptr, ptr %MEMORY, align 4
  %1488 = call noundef ptr @__remill_write_memory_32(ptr noundef %1487, i32 noundef %1485, i32 noundef %1486) #3
  store ptr %1488, ptr %MEMORY, align 4
  br label %1489

1489:                                             ; preds = %1479
  %1490 = load i32, ptr %NEXT_PC, align 4
  store i32 %1490, ptr %PC, align 4
  %1491 = add i32 %1490, 2
  store i32 %1491, ptr %NEXT_PC, align 4
  %1492 = load i32, ptr %ESI, align 4
  %1493 = load i32, ptr %DSBASE, align 4
  %1494 = add i32 %1492, %1493
  %1495 = load i32, ptr %ESI, align 4
  %1496 = load ptr, ptr %MEMORY, align 4
  %1497 = call noundef ptr @__remill_write_memory_32(ptr noundef %1496, i32 noundef %1494, i32 noundef %1495) #3
  store ptr %1497, ptr %MEMORY, align 4
  br label %1498

1498:                                             ; preds = %1489
  %1499 = load i32, ptr %NEXT_PC, align 4
  store i32 %1499, ptr %PC, align 4
  %1500 = add i32 %1499, 3
  store i32 %1500, ptr %NEXT_PC, align 4
  %1501 = load i32, ptr %ESI, align 4
  %1502 = load i32, ptr %DSBASE, align 4
  %1503 = add i32 %1501, 8
  %1504 = add i32 %1503, %1502
  %1505 = load i32, ptr %ESI, align 4
  %1506 = load ptr, ptr %MEMORY, align 4
  %1507 = call noundef ptr @__remill_write_memory_32(ptr noundef %1506, i32 noundef %1504, i32 noundef %1505) #3
  store ptr %1507, ptr %MEMORY, align 4
  br label %1508

1508:                                             ; preds = %1498
  %1509 = load i32, ptr %NEXT_PC, align 4
  store i32 %1509, ptr %PC, align 4
  %1510 = add i32 %1509, 7
  store i32 %1510, ptr %NEXT_PC, align 4
  %1511 = load i32, ptr %EDI, align 4
  %1512 = load i32, ptr %DSBASE, align 4
  %1513 = add i32 %1511, 4
  %1514 = add i32 %1513, %1512
  %1515 = load ptr, ptr %MEMORY, align 4
  %1516 = call noundef ptr @__remill_write_memory_32(ptr noundef %1515, i32 noundef %1514, i32 noundef 0) #3
  store ptr %1516, ptr %MEMORY, align 4
  br label %1517

1517:                                             ; preds = %1588, %1508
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
  store i32 %1527, ptr %EDI, align 4
  store ptr %1520, ptr %MEMORY, align 4
  br label %1528

1528:                                             ; preds = %1517
  %1529 = load i32, ptr %NEXT_PC, align 4
  store i32 %1529, ptr %PC, align 4
  %1530 = add i32 %1529, 1
  store i32 %1530, ptr %NEXT_PC, align 4
  %1531 = load ptr, ptr %MEMORY, align 4
  %1532 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1533 = load i32, ptr %1532, align 8
  %1534 = add i32 %1533, 4
  store i32 %1534, ptr %1532, align 8
  %1535 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1536 = load i32, ptr %1535, align 8
  %1537 = add i32 %1536, %1533
  %1538 = call noundef i32 @__remill_read_memory_32(ptr noundef %1531, i32 noundef %1537) #3
  store i32 %1538, ptr %ESI, align 4
  store ptr %1531, ptr %MEMORY, align 4
  br label %1539

1539:                                             ; preds = %1528
  %1540 = load i32, ptr %NEXT_PC, align 4
  store i32 %1540, ptr %PC, align 4
  %1541 = add i32 %1540, 2
  store i32 %1541, ptr %NEXT_PC, align 4
  %1542 = load i32, ptr %EBX, align 4
  %1543 = load ptr, ptr %MEMORY, align 4
  store i32 %1542, ptr %EAX, align 4
  store ptr %1543, ptr %MEMORY, align 4
  br label %1544

1544:                                             ; preds = %1539
  %1545 = load i32, ptr %NEXT_PC, align 4
  store i32 %1545, ptr %PC, align 4
  %1546 = add i32 %1545, 1
  store i32 %1546, ptr %NEXT_PC, align 4
  %1547 = load ptr, ptr %MEMORY, align 4
  %1548 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1549 = load i32, ptr %1548, align 8
  %1550 = add i32 %1549, 4
  store i32 %1550, ptr %1548, align 8
  %1551 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1552 = load i32, ptr %1551, align 8
  %1553 = add i32 %1552, %1549
  %1554 = call noundef i32 @__remill_read_memory_32(ptr noundef %1547, i32 noundef %1553) #3
  store i32 %1554, ptr %EBX, align 4
  store ptr %1547, ptr %MEMORY, align 4
  br label %1555

1555:                                             ; preds = %1544
  %1556 = load i32, ptr %NEXT_PC, align 4
  store i32 %1556, ptr %PC, align 4
  %1557 = add i32 %1556, 2
  store i32 %1557, ptr %NEXT_PC, align 4
  %1558 = load i32, ptr %EBP, align 4
  %1559 = load ptr, ptr %MEMORY, align 4
  store i32 %1558, ptr %ESP, align 4
  store ptr %1559, ptr %MEMORY, align 4
  br label %1560

1560:                                             ; preds = %1555
  %1561 = load i32, ptr %NEXT_PC, align 4
  store i32 %1561, ptr %PC, align 4
  %1562 = add i32 %1561, 1
  store i32 %1562, ptr %NEXT_PC, align 4
  %1563 = load ptr, ptr %MEMORY, align 4
  %1564 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1565 = load i32, ptr %1564, align 8
  %1566 = add i32 %1565, 4
  store i32 %1566, ptr %1564, align 8
  %1567 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1568 = load i32, ptr %1567, align 8
  %1569 = add i32 %1568, %1565
  %1570 = call noundef i32 @__remill_read_memory_32(ptr noundef %1563, i32 noundef %1569) #3
  store i32 %1570, ptr %EBP, align 4
  store ptr %1563, ptr %MEMORY, align 4
  br label %1571

1571:                                             ; preds = %1560
  %1572 = load i32, ptr %NEXT_PC, align 4
  store i32 %1572, ptr %PC, align 4
  %1573 = add i32 %1572, 3
  store i32 %1573, ptr %NEXT_PC, align 4
  %1574 = load ptr, ptr %MEMORY, align 4
  %1575 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1576 = load i32, ptr %1575, align 8
  %1577 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1578 = load i32, ptr %1577, align 8
  %1579 = add i32 %1578, %1576
  %1580 = call noundef i32 @__remill_read_memory_32(ptr noundef %1574, i32 noundef %1579) #3
  %1581 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1580, ptr %1581, align 8
  store i32 %1580, ptr %NEXT_PC, align 4
  %1582 = load i32, ptr %1575, align 8
  %1583 = add i32 8, %1582
  store i32 %1583, ptr %1575, align 8
  store ptr %1574, ptr %MEMORY, align 4
  %1584 = load i32, ptr %NEXT_PC, align 4
  store i32 %1584, ptr %PC, align 4
  %1585 = load ptr, ptr %MEMORY, align 4
  %1586 = load i32, ptr %PC, align 4
  %1587 = tail call ptr @__remill_function_return(ptr %state, i32 %1586, ptr %1585)
  ret ptr %1587

1588:                                             ; preds = %1329
  %1589 = load i32, ptr %NEXT_PC, align 4
  store i32 %1589, ptr %PC, align 4
  %1590 = add i32 %1589, 2
  store i32 %1590, ptr %NEXT_PC, align 4
  %1591 = load i32, ptr %NEXT_PC, align 4
  %1592 = sub i32 %1591, 15
  %1593 = load i32, ptr %NEXT_PC, align 4
  %1594 = load ptr, ptr %MEMORY, align 4
  %1595 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1596 = load i8, ptr %1595, align 1
  %1597 = icmp ne i8 %1596, 0
  %1598 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1597) #4
  %1599 = zext i1 %1598 to i8
  store i8 %1599, ptr %BRANCH_TAKEN, align 1
  %1600 = select i1 %1598, i32 %1592, i32 %1593
  store i32 %1600, ptr %NEXT_PC, align 4
  store ptr %1594, ptr %MEMORY, align 4
  %1601 = load i8, ptr %BRANCH_TAKEN, align 1
  %1602 = icmp eq i8 %1601, 1
  br i1 %1602, label %1517, label %1603

1603:                                             ; preds = %1588
  %1604 = load i32, ptr %NEXT_PC, align 4
  store i32 %1604, ptr %PC, align 4
  %1605 = add i32 %1604, 3
  store i32 %1605, ptr %NEXT_PC, align 4
  %1606 = load i32, ptr %EBP, align 4
  %1607 = load i32, ptr %SSBASE, align 4
  %1608 = sub i32 %1606, 8
  %1609 = add i32 %1608, %1607
  %1610 = load ptr, ptr %MEMORY, align 4
  %1611 = call noundef i32 @__remill_read_memory_32(ptr noundef %1610, i32 noundef %1609) #3
  store i32 %1611, ptr %EBX, align 4
  store ptr %1610, ptr %MEMORY, align 4
  br label %1612

1612:                                             ; preds = %1799, %1603
  %1613 = load i32, ptr %NEXT_PC, align 4
  store i32 %1613, ptr %PC, align 4
  %1614 = add i32 %1613, 3
  store i32 %1614, ptr %NEXT_PC, align 4
  %1615 = load i32, ptr %EBP, align 4
  %1616 = add i32 %1615, 8
  %1617 = load ptr, ptr %MEMORY, align 4
  store i32 %1616, ptr %ECX, align 4
  store ptr %1617, ptr %MEMORY, align 4
  br label %1618

1618:                                             ; preds = %1612
  %1619 = load i32, ptr %NEXT_PC, align 4
  store i32 %1619, ptr %PC, align 4
  %1620 = add i32 %1619, 5
  store i32 %1620, ptr %NEXT_PC, align 4
  %1621 = load i32, ptr %NEXT_PC, align 4
  %1622 = sub i32 %1621, 785517
  %1623 = load i32, ptr %NEXT_PC, align 4
  %1624 = load ptr, ptr %MEMORY, align 4
  %1625 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1626 = load i32, ptr %1625, align 8
  %1627 = add i32 %1626, -4
  %1628 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1629 = load i32, ptr %1628, align 8
  %1630 = add i32 %1627, %1629
  %1631 = call noundef ptr @__remill_write_memory_32(ptr noundef %1624, i32 noundef %1630, i32 noundef %1623) #3
  store i32 %1627, ptr %1625, align 8
  %1632 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1622, ptr %1632, align 8
  store i32 %1622, ptr %NEXT_PC, align 4
  store i32 %1623, ptr %RETURN_PC, align 4
  store ptr %1631, ptr %MEMORY, align 4
  %1633 = load ptr, ptr %MEMORY, align 4
  %1634 = load i32, ptr %PC, align 4
  %1635 = call ptr @sub_415cf0(ptr %state, i32 %1634, ptr %1633)
  %1636 = load i32, ptr %RETURN_PC, align 4
  store i32 %1636, ptr %NEXT_PC, align 4
  br label %1637

1637:                                             ; preds = %1618
  %1638 = load i32, ptr %NEXT_PC, align 4
  store i32 %1638, ptr %PC, align 4
  %1639 = add i32 %1638, 1
  store i32 %1639, ptr %NEXT_PC, align 4
  %1640 = load i32, ptr %ESI, align 4
  %1641 = load ptr, ptr %MEMORY, align 4
  %1642 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1643 = load i32, ptr %1642, align 8
  %1644 = add i32 %1643, -4
  %1645 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1646 = load i32, ptr %1645, align 8
  %1647 = add i32 %1644, %1646
  %1648 = call noundef ptr @__remill_write_memory_32(ptr noundef %1641, i32 noundef %1647, i32 noundef %1640) #3
  store i32 %1644, ptr %1642, align 8
  store ptr %1648, ptr %MEMORY, align 4
  br label %1649

1649:                                             ; preds = %1637
  %1650 = load i32, ptr %NEXT_PC, align 4
  store i32 %1650, ptr %PC, align 4
  %1651 = add i32 %1650, 2
  store i32 %1651, ptr %NEXT_PC, align 4
  %1652 = load i32, ptr %EBX, align 4
  %1653 = load ptr, ptr %MEMORY, align 4
  store i32 %1652, ptr %ECX, align 4
  store ptr %1653, ptr %MEMORY, align 4
  br label %1654

1654:                                             ; preds = %1649
  %1655 = load i32, ptr %NEXT_PC, align 4
  store i32 %1655, ptr %PC, align 4
  %1656 = add i32 %1655, 5
  store i32 %1656, ptr %NEXT_PC, align 4
  %1657 = load i32, ptr %NEXT_PC, align 4
  %1658 = sub i32 %1657, 780661
  %1659 = load i32, ptr %NEXT_PC, align 4
  %1660 = load ptr, ptr %MEMORY, align 4
  %1661 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1662 = load i32, ptr %1661, align 8
  %1663 = add i32 %1662, -4
  %1664 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1665 = load i32, ptr %1664, align 8
  %1666 = add i32 %1663, %1665
  %1667 = call noundef ptr @__remill_write_memory_32(ptr noundef %1660, i32 noundef %1666, i32 noundef %1659) #3
  store i32 %1663, ptr %1661, align 8
  %1668 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1658, ptr %1668, align 8
  store i32 %1658, ptr %NEXT_PC, align 4
  store i32 %1659, ptr %RETURN_PC, align 4
  store ptr %1667, ptr %MEMORY, align 4
  %1669 = load ptr, ptr %MEMORY, align 4
  %1670 = load i32, ptr %PC, align 4
  %1671 = call ptr @sub_416ff0(ptr %state, i32 %1670, ptr %1669)
  %1672 = load i32, ptr %RETURN_PC, align 4
  store i32 %1672, ptr %NEXT_PC, align 4
  br label %1673

1673:                                             ; preds = %1654
  %1674 = load i32, ptr %NEXT_PC, align 4
  store i32 %1674, ptr %PC, align 4
  %1675 = add i32 %1674, 2
  store i32 %1675, ptr %NEXT_PC, align 4
  %1676 = load ptr, ptr %MEMORY, align 4
  %1677 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1678 = load i32, ptr %1677, align 8
  %1679 = add i32 %1678, -4
  %1680 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1681 = load i32, ptr %1680, align 8
  %1682 = add i32 %1679, %1681
  %1683 = call noundef ptr @__remill_write_memory_32(ptr noundef %1676, i32 noundef %1682, i32 noundef 20) #3
  store i32 %1679, ptr %1677, align 8
  store ptr %1683, ptr %MEMORY, align 4
  br label %1684

1684:                                             ; preds = %1673
  %1685 = load i32, ptr %NEXT_PC, align 4
  store i32 %1685, ptr %PC, align 4
  %1686 = add i32 %1685, 1
  store i32 %1686, ptr %NEXT_PC, align 4
  %1687 = load i32, ptr %EAX, align 4
  %1688 = load ptr, ptr %MEMORY, align 4
  %1689 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1690 = load i32, ptr %1689, align 8
  %1691 = add i32 %1690, -4
  %1692 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1693 = load i32, ptr %1692, align 8
  %1694 = add i32 %1691, %1693
  %1695 = call noundef ptr @__remill_write_memory_32(ptr noundef %1688, i32 noundef %1694, i32 noundef %1687) #3
  store i32 %1691, ptr %1689, align 8
  store ptr %1695, ptr %MEMORY, align 4
  br label %1696

1696:                                             ; preds = %1684
  %1697 = load i32, ptr %NEXT_PC, align 4
  store i32 %1697, ptr %PC, align 4
  %1698 = add i32 %1697, 5
  store i32 %1698, ptr %NEXT_PC, align 4
  %1699 = load i32, ptr %NEXT_PC, align 4
  %1700 = add i32 %1699, 6530719
  %1701 = load i32, ptr %NEXT_PC, align 4
  %1702 = load ptr, ptr %MEMORY, align 4
  %1703 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1704 = load i32, ptr %1703, align 8
  %1705 = add i32 %1704, -4
  %1706 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1707 = load i32, ptr %1706, align 8
  %1708 = add i32 %1705, %1707
  %1709 = call noundef ptr @__remill_write_memory_32(ptr noundef %1702, i32 noundef %1708, i32 noundef %1701) #3
  store i32 %1705, ptr %1703, align 8
  %1710 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1700, ptr %1710, align 8
  store i32 %1700, ptr %NEXT_PC, align 4
  store i32 %1701, ptr %RETURN_PC, align 4
  store ptr %1709, ptr %MEMORY, align 4
  %1711 = load ptr, ptr %MEMORY, align 4
  %1712 = load i32, ptr %PC, align 4
  %1713 = call ptr @sub_b1000c(ptr %state, i32 %1712, ptr %1711)
  %1714 = load i32, ptr %RETURN_PC, align 4
  store i32 %1714, ptr %NEXT_PC, align 4
  br label %1715

1715:                                             ; preds = %1696
  %1716 = load i32, ptr %NEXT_PC, align 4
  store i32 %1716, ptr %PC, align 4
  %1717 = add i32 %1716, 3
  store i32 %1717, ptr %NEXT_PC, align 4
  %1718 = load i32, ptr %EBP, align 4
  %1719 = load i32, ptr %SSBASE, align 4
  %1720 = add i32 %1718, 8
  %1721 = add i32 %1720, %1719
  %1722 = load ptr, ptr %MEMORY, align 4
  %1723 = call noundef i32 @__remill_read_memory_32(ptr noundef %1722, i32 noundef %1721) #3
  store i32 %1723, ptr %ESI, align 4
  store ptr %1722, ptr %MEMORY, align 4
  br label %1724

1724:                                             ; preds = %1715
  %1725 = load i32, ptr %NEXT_PC, align 4
  store i32 %1725, ptr %PC, align 4
  %1726 = add i32 %1725, 3
  store i32 %1726, ptr %NEXT_PC, align 4
  %1727 = load i32, ptr %ESP, align 4
  %1728 = load ptr, ptr %MEMORY, align 4
  %1729 = add i32 8, %1727
  store i32 %1729, ptr %ESP, align 4
  %1730 = icmp ult i32 %1729, %1727
  %1731 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1730, i32 noundef %1727, i32 noundef 8, i32 noundef %1729) #3
  %1732 = zext i1 %1731 to i8
  %1733 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1732, ptr %1733, align 1
  %1734 = trunc i32 %1729 to i8
  %1735 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1734)
  %1736 = and i8 %1735, 1
  %1737 = xor i8 %1736, 1
  %1738 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1737, ptr %1738, align 1
  %1739 = xor i32 %1729, %1727
  %1740 = xor i32 %1739, 8
  %1741 = trunc i32 %1740 to i8
  %1742 = lshr i8 %1741, 4
  %1743 = and i8 %1742, 1
  %1744 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1743, ptr %1744, align 1
  %1745 = icmp eq i32 %1729, 0
  %1746 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1745, i32 noundef %1727, i32 noundef 8, i32 noundef %1729) #3
  %1747 = zext i1 %1746 to i8
  %1748 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1747, ptr %1748, align 1
  %1749 = icmp slt i32 %1729, 0
  %1750 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1749, i32 noundef %1727, i32 noundef 8, i32 noundef %1729) #3
  %1751 = zext i1 %1750 to i8
  %1752 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1751, ptr %1752, align 1
  %1753 = lshr i32 %1739, 31
  %1754 = xor i32 %1729, 8
  %1755 = lshr i32 %1754, 31
  %1756 = add nuw nsw i32 %1753, %1755
  %1757 = icmp eq i32 %1756, 2
  %1758 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1757, i32 noundef %1727, i32 noundef 8, i32 noundef %1729) #3
  %1759 = zext i1 %1758 to i8
  %1760 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1759, ptr %1760, align 1
  store ptr %1728, ptr %MEMORY, align 4
  br label %1761

1761:                                             ; preds = %1724
  %1762 = load i32, ptr %NEXT_PC, align 4
  store i32 %1762, ptr %PC, align 4
  %1763 = add i32 %1762, 2
  store i32 %1763, ptr %NEXT_PC, align 4
  %1764 = load i32, ptr %ESI, align 4
  %1765 = load i32, ptr %EDI, align 4
  %1766 = load ptr, ptr %MEMORY, align 4
  %1767 = sub i32 %1764, %1765
  %1768 = icmp ult i32 %1764, %1765
  %1769 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1768, i32 noundef %1764, i32 noundef %1765, i32 noundef %1767) #3
  %1770 = zext i1 %1769 to i8
  %1771 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1770, ptr %1771, align 1
  %1772 = trunc i32 %1767 to i8
  %1773 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1772)
  %1774 = and i8 %1773, 1
  %1775 = xor i8 %1774, 1
  %1776 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1775, ptr %1776, align 1
  %1777 = xor i32 %1767, %1764
  %1778 = xor i32 %1777, %1765
  %1779 = trunc i32 %1778 to i8
  %1780 = lshr i8 %1779, 4
  %1781 = and i8 %1780, 1
  %1782 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1781, ptr %1782, align 1
  %1783 = icmp eq i32 %1764, %1765
  %1784 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1783, i32 noundef %1764, i32 noundef %1765, i32 noundef %1767) #3
  %1785 = zext i1 %1784 to i8
  %1786 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1785, ptr %1786, align 1
  %1787 = icmp slt i32 %1767, 0
  %1788 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1787, i32 noundef %1764, i32 noundef %1765, i32 noundef %1767) #3
  %1789 = zext i1 %1788 to i8
  %1790 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1789, ptr %1790, align 1
  %1791 = xor i32 %1765, %1764
  %1792 = lshr i32 %1791, 31
  %1793 = lshr i32 %1777, 31
  %1794 = add nuw nsw i32 %1793, %1792
  %1795 = icmp eq i32 %1794, 2
  %1796 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1795, i32 noundef %1764, i32 noundef %1765, i32 noundef %1767) #3
  %1797 = zext i1 %1796 to i8
  %1798 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1797, ptr %1798, align 1
  store ptr %1766, ptr %MEMORY, align 4
  br label %1799

1799:                                             ; preds = %1761
  %1800 = load i32, ptr %NEXT_PC, align 4
  store i32 %1800, ptr %PC, align 4
  %1801 = add i32 %1800, 2
  store i32 %1801, ptr %NEXT_PC, align 4
  %1802 = load i32, ptr %NEXT_PC, align 4
  %1803 = sub i32 %1802, 34
  %1804 = load i32, ptr %NEXT_PC, align 4
  %1805 = load ptr, ptr %MEMORY, align 4
  %1806 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1807 = load i8, ptr %1806, align 1
  %1808 = icmp eq i8 %1807, 0
  %1809 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1808) #4
  %1810 = zext i1 %1809 to i8
  store i8 %1810, ptr %BRANCH_TAKEN, align 1
  %1811 = select i1 %1809, i32 %1803, i32 %1804
  store i32 %1811, ptr %NEXT_PC, align 4
  store ptr %1805, ptr %MEMORY, align 4
  %1812 = load i8, ptr %BRANCH_TAKEN, align 1
  %1813 = icmp eq i8 %1812, 1
  br i1 %1813, label %1612, label %1814

1814:                                             ; preds = %1799
  %1815 = load i32, ptr %NEXT_PC, align 4
  store i32 %1815, ptr %PC, align 4
  %1816 = add i32 %1815, 3
  store i32 %1816, ptr %NEXT_PC, align 4
  %1817 = load i32, ptr %EBP, align 4
  %1818 = load i32, ptr %SSBASE, align 4
  %1819 = sub i32 %1817, 12
  %1820 = add i32 %1819, %1818
  %1821 = load ptr, ptr %MEMORY, align 4
  %1822 = call noundef i32 @__remill_read_memory_32(ptr noundef %1821, i32 noundef %1820) #3
  store i32 %1822, ptr %EAX, align 4
  store ptr %1821, ptr %MEMORY, align 4
  br label %1823

1823:                                             ; preds = %1814
  %1824 = load i32, ptr %NEXT_PC, align 4
  store i32 %1824, ptr %PC, align 4
  %1825 = add i32 %1824, 1
  store i32 %1825, ptr %NEXT_PC, align 4
  %1826 = load ptr, ptr %MEMORY, align 4
  %1827 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1828 = load i32, ptr %1827, align 8
  %1829 = add i32 %1828, 4
  store i32 %1829, ptr %1827, align 8
  %1830 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1831 = load i32, ptr %1830, align 8
  %1832 = add i32 %1831, %1828
  %1833 = call noundef i32 @__remill_read_memory_32(ptr noundef %1826, i32 noundef %1832) #3
  store i32 %1833, ptr %EDI, align 4
  store ptr %1826, ptr %MEMORY, align 4
  br label %1834

1834:                                             ; preds = %1823
  %1835 = load i32, ptr %NEXT_PC, align 4
  store i32 %1835, ptr %PC, align 4
  %1836 = add i32 %1835, 1
  store i32 %1836, ptr %NEXT_PC, align 4
  %1837 = load ptr, ptr %MEMORY, align 4
  %1838 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1839 = load i32, ptr %1838, align 8
  %1840 = add i32 %1839, 4
  store i32 %1840, ptr %1838, align 8
  %1841 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1842 = load i32, ptr %1841, align 8
  %1843 = add i32 %1842, %1839
  %1844 = call noundef i32 @__remill_read_memory_32(ptr noundef %1837, i32 noundef %1843) #3
  store i32 %1844, ptr %ESI, align 4
  store ptr %1837, ptr %MEMORY, align 4
  br label %1845

1845:                                             ; preds = %1834
  %1846 = load i32, ptr %NEXT_PC, align 4
  store i32 %1846, ptr %PC, align 4
  %1847 = add i32 %1846, 1
  store i32 %1847, ptr %NEXT_PC, align 4
  %1848 = load ptr, ptr %MEMORY, align 4
  %1849 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1850 = load i32, ptr %1849, align 8
  %1851 = add i32 %1850, 4
  store i32 %1851, ptr %1849, align 8
  %1852 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1853 = load i32, ptr %1852, align 8
  %1854 = add i32 %1853, %1850
  %1855 = call noundef i32 @__remill_read_memory_32(ptr noundef %1848, i32 noundef %1854) #3
  store i32 %1855, ptr %EBX, align 4
  store ptr %1848, ptr %MEMORY, align 4
  br label %1856

1856:                                             ; preds = %1845
  %1857 = load i32, ptr %NEXT_PC, align 4
  store i32 %1857, ptr %PC, align 4
  %1858 = add i32 %1857, 2
  store i32 %1858, ptr %NEXT_PC, align 4
  %1859 = load i32, ptr %EBP, align 4
  %1860 = load ptr, ptr %MEMORY, align 4
  store i32 %1859, ptr %ESP, align 4
  store ptr %1860, ptr %MEMORY, align 4
  br label %1861

1861:                                             ; preds = %1856
  %1862 = load i32, ptr %NEXT_PC, align 4
  store i32 %1862, ptr %PC, align 4
  %1863 = add i32 %1862, 1
  store i32 %1863, ptr %NEXT_PC, align 4
  %1864 = load ptr, ptr %MEMORY, align 4
  %1865 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1866 = load i32, ptr %1865, align 8
  %1867 = add i32 %1866, 4
  store i32 %1867, ptr %1865, align 8
  %1868 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1869 = load i32, ptr %1868, align 8
  %1870 = add i32 %1869, %1866
  %1871 = call noundef i32 @__remill_read_memory_32(ptr noundef %1864, i32 noundef %1870) #3
  store i32 %1871, ptr %EBP, align 4
  store ptr %1864, ptr %MEMORY, align 4
  br label %1872

1872:                                             ; preds = %1861
  %1873 = load i32, ptr %NEXT_PC, align 4
  store i32 %1873, ptr %PC, align 4
  %1874 = add i32 %1873, 3
  store i32 %1874, ptr %NEXT_PC, align 4
  %1875 = load ptr, ptr %MEMORY, align 4
  %1876 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1877 = load i32, ptr %1876, align 8
  %1878 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1879 = load i32, ptr %1878, align 8
  %1880 = add i32 %1879, %1877
  %1881 = call noundef i32 @__remill_read_memory_32(ptr noundef %1875, i32 noundef %1880) #3
  %1882 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1881, ptr %1882, align 8
  store i32 %1881, ptr %NEXT_PC, align 4
  %1883 = load i32, ptr %1876, align 8
  %1884 = add i32 8, %1883
  store i32 %1884, ptr %1876, align 8
  store ptr %1875, ptr %MEMORY, align 4
  %1885 = load i32, ptr %NEXT_PC, align 4
  store i32 %1885, ptr %PC, align 4
  %1886 = load ptr, ptr %MEMORY, align 4
  %1887 = load i32, ptr %PC, align 4
  %1888 = tail call ptr @__remill_function_return(ptr %state, i32 %1887, ptr %1886)
  ret ptr %1888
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
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

declare ptr @sub_4253e0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_415cf0(ptr noalias, i32, ptr noalias)

declare ptr @sub_416ff0(ptr noalias, i32, ptr noalias)

declare ptr @sub_b1000c(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
