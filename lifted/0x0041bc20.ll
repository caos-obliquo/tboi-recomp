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

define ptr @sub_41bc20(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM1 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0
  %XMM2 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 2, i32 0, i32 0, i32 0, i32 0
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
  %XMM3 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 3, i32 0, i32 0, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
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
  %39 = call noundef ptr @__remill_write_memory_32(ptr noundef %32, i32 noundef %38, i32 noundef 11609406) #3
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
  %61 = add i32 %60, 3
  store i32 %61, ptr %NEXT_PC, align 4
  %62 = load i32, ptr %ESP, align 4
  %63 = load ptr, ptr %MEMORY, align 4
  %64 = sub i32 %62, 48
  store i32 %64, ptr %ESP, align 4
  %65 = icmp ult i32 %62, 48
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %65, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %67 = zext i1 %66 to i8
  %68 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %67, ptr %68, align 1
  %69 = trunc i32 %64 to i8
  %70 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %69)
  %71 = and i8 %70, 1
  %72 = xor i8 %71, 1
  %73 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %72, ptr %73, align 1
  %74 = xor i32 %64, %62
  %75 = xor i32 %74, 48
  %76 = trunc i32 %75 to i8
  %77 = lshr i8 %76, 4
  %78 = and i8 %77, 1
  %79 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %78, ptr %79, align 1
  %80 = icmp eq i32 %62, 48
  %81 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %80, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %82 = zext i1 %81 to i8
  %83 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %82, ptr %83, align 1
  %84 = icmp slt i32 %64, 0
  %85 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %84, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %86 = zext i1 %85 to i8
  %87 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %86, ptr %87, align 1
  %88 = xor i32 48, %62
  %89 = lshr i32 %88, 31
  %90 = lshr i32 %74, 31
  %91 = add nuw nsw i32 %90, %89
  %92 = icmp eq i32 %91, 2
  %93 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %92, i32 noundef %62, i32 noundef 48, i32 noundef %64) #3
  %94 = zext i1 %93 to i8
  %95 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %94, ptr %95, align 1
  store ptr %63, ptr %MEMORY, align 4
  br label %96

96:                                               ; preds = %59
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
  %110 = add i32 %109, 1
  store i32 %110, ptr %NEXT_PC, align 4
  %111 = load i32, ptr %ESI, align 4
  %112 = load ptr, ptr %MEMORY, align 4
  %113 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %114 = load i32, ptr %113, align 8
  %115 = add i32 %114, -4
  %116 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %117 = load i32, ptr %116, align 8
  %118 = add i32 %115, %117
  %119 = call noundef ptr @__remill_write_memory_32(ptr noundef %112, i32 noundef %118, i32 noundef %111) #3
  store i32 %115, ptr %113, align 8
  store ptr %119, ptr %MEMORY, align 4
  br label %120

120:                                              ; preds = %108
  %121 = load i32, ptr %NEXT_PC, align 4
  store i32 %121, ptr %PC, align 4
  %122 = add i32 %121, 1
  store i32 %122, ptr %NEXT_PC, align 4
  %123 = load i32, ptr %EDI, align 4
  %124 = load ptr, ptr %MEMORY, align 4
  %125 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %126 = load i32, ptr %125, align 8
  %127 = add i32 %126, -4
  %128 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %129 = load i32, ptr %128, align 8
  %130 = add i32 %127, %129
  %131 = call noundef ptr @__remill_write_memory_32(ptr noundef %124, i32 noundef %130, i32 noundef %123) #3
  store i32 %127, ptr %125, align 8
  store ptr %131, ptr %MEMORY, align 4
  br label %132

132:                                              ; preds = %120
  %133 = load i32, ptr %NEXT_PC, align 4
  store i32 %133, ptr %PC, align 4
  %134 = add i32 %133, 5
  store i32 %134, ptr %NEXT_PC, align 4
  %135 = load i32, ptr %DSBASE, align 4
  %136 = add i32 12719028, %135
  %137 = load ptr, ptr %MEMORY, align 4
  %138 = call noundef i32 @__remill_read_memory_32(ptr noundef %137, i32 noundef %136) #3
  store i32 %138, ptr %EAX, align 4
  store ptr %137, ptr %MEMORY, align 4
  br label %139

139:                                              ; preds = %132
  %140 = load i32, ptr %NEXT_PC, align 4
  store i32 %140, ptr %PC, align 4
  %141 = add i32 %140, 2
  store i32 %141, ptr %NEXT_PC, align 4
  %142 = load i32, ptr %EAX, align 4
  %143 = load i32, ptr %EBP, align 4
  %144 = load ptr, ptr %MEMORY, align 4
  %145 = xor i32 %143, %142
  store i32 %145, ptr %EAX, align 4
  %146 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %146, align 1
  %147 = trunc i32 %145 to i8
  %148 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %147)
  %149 = and i8 %148, 1
  %150 = xor i8 %149, 1
  %151 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %150, ptr %151, align 1
  %152 = icmp eq i32 %142, %143
  %153 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %152, i32 noundef %142, i32 noundef %143, i32 noundef %145) #3
  %154 = zext i1 %153 to i8
  %155 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %154, ptr %155, align 1
  %156 = icmp slt i32 %145, 0
  %157 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %156, i32 noundef %142, i32 noundef %143, i32 noundef %145) #3
  %158 = zext i1 %157 to i8
  %159 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %158, ptr %159, align 1
  %160 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %160, align 1
  %161 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %161, align 1
  %162 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %162, ptr %161, align 1
  store ptr %144, ptr %MEMORY, align 4
  br label %163

163:                                              ; preds = %139
  %164 = load i32, ptr %NEXT_PC, align 4
  store i32 %164, ptr %PC, align 4
  %165 = add i32 %164, 1
  store i32 %165, ptr %NEXT_PC, align 4
  %166 = load i32, ptr %EAX, align 4
  %167 = load ptr, ptr %MEMORY, align 4
  %168 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %169 = load i32, ptr %168, align 8
  %170 = add i32 %169, -4
  %171 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %172 = load i32, ptr %171, align 8
  %173 = add i32 %170, %172
  %174 = call noundef ptr @__remill_write_memory_32(ptr noundef %167, i32 noundef %173, i32 noundef %166) #3
  store i32 %170, ptr %168, align 8
  store ptr %174, ptr %MEMORY, align 4
  br label %175

175:                                              ; preds = %163
  %176 = load i32, ptr %NEXT_PC, align 4
  store i32 %176, ptr %PC, align 4
  %177 = add i32 %176, 3
  store i32 %177, ptr %NEXT_PC, align 4
  %178 = load i32, ptr %EBP, align 4
  %179 = sub i32 %178, 12
  %180 = load ptr, ptr %MEMORY, align 4
  store i32 %179, ptr %EAX, align 4
  store ptr %180, ptr %MEMORY, align 4
  br label %181

181:                                              ; preds = %175
  %182 = load i32, ptr %NEXT_PC, align 4
  store i32 %182, ptr %PC, align 4
  %183 = add i32 %182, 6
  store i32 %183, ptr %NEXT_PC, align 4
  %184 = load i32, ptr %FSBASE, align 4
  %185 = add i32 0, %184
  %186 = load i32, ptr %EAX, align 4
  %187 = load ptr, ptr %MEMORY, align 4
  %188 = call noundef ptr @__remill_write_memory_32(ptr noundef %187, i32 noundef %185, i32 noundef %186) #3
  store ptr %188, ptr %MEMORY, align 4
  br label %189

189:                                              ; preds = %181
  %190 = load i32, ptr %NEXT_PC, align 4
  store i32 %190, ptr %PC, align 4
  %191 = add i32 %190, 5
  store i32 %191, ptr %NEXT_PC, align 4
  %192 = load i32, ptr %EBP, align 4
  %193 = load i32, ptr %SSBASE, align 4
  %194 = sub i32 %192, 20
  %195 = add i32 %194, %193
  %196 = load ptr, ptr %MEMORY, align 4
  %197 = load float, ptr %XMM3, align 1
  %198 = call noundef ptr @__remill_write_memory_f32(ptr noundef %196, i32 noundef %195, float noundef %197) #3
  store ptr %198, ptr %MEMORY, align 4
  br label %199

199:                                              ; preds = %189
  %200 = load i32, ptr %NEXT_PC, align 4
  store i32 %200, ptr %PC, align 4
  %201 = add i32 %200, 3
  store i32 %201, ptr %NEXT_PC, align 4
  %202 = load i32, ptr %EBP, align 4
  %203 = load i32, ptr %SSBASE, align 4
  %204 = sub i32 %202, 40
  %205 = add i32 %204, %203
  %206 = load i32, ptr %ECX, align 4
  %207 = load ptr, ptr %MEMORY, align 4
  %208 = call noundef ptr @__remill_write_memory_32(ptr noundef %207, i32 noundef %205, i32 noundef %206) #3
  store ptr %208, ptr %MEMORY, align 4
  br label %209

209:                                              ; preds = %199
  %210 = load i32, ptr %NEXT_PC, align 4
  store i32 %210, ptr %PC, align 4
  %211 = add i32 %210, 7
  store i32 %211, ptr %NEXT_PC, align 4
  %212 = load i32, ptr %EBP, align 4
  %213 = load i32, ptr %SSBASE, align 4
  %214 = sub i32 %212, 4
  %215 = add i32 %214, %213
  %216 = load ptr, ptr %MEMORY, align 4
  %217 = call noundef ptr @__remill_write_memory_32(ptr noundef %216, i32 noundef %215, i32 noundef 0) #3
  store ptr %217, ptr %MEMORY, align 4
  br label %218

218:                                              ; preds = %209
  %219 = load i32, ptr %NEXT_PC, align 4
  store i32 %219, ptr %PC, align 4
  %220 = add i32 %219, 7
  store i32 %220, ptr %NEXT_PC, align 4
  %221 = load i32, ptr %EBP, align 4
  %222 = load i32, ptr %SSBASE, align 4
  %223 = sub i32 %221, 48
  %224 = add i32 %223, %222
  %225 = load ptr, ptr %MEMORY, align 4
  %226 = call noundef ptr @__remill_write_memory_32(ptr noundef %225, i32 noundef %224, i32 noundef 0) #3
  store ptr %226, ptr %MEMORY, align 4
  br label %227

227:                                              ; preds = %218
  %228 = load i32, ptr %NEXT_PC, align 4
  store i32 %228, ptr %PC, align 4
  %229 = add i32 %228, 5
  store i32 %229, ptr %NEXT_PC, align 4
  %230 = load i32, ptr %NEXT_PC, align 4
  %231 = add i32 %230, 6735885
  %232 = load i32, ptr %NEXT_PC, align 4
  %233 = load ptr, ptr %MEMORY, align 4
  %234 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %235 = load i32, ptr %234, align 8
  %236 = add i32 %235, -4
  %237 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %238 = load i32, ptr %237, align 8
  %239 = add i32 %236, %238
  %240 = call noundef ptr @__remill_write_memory_32(ptr noundef %233, i32 noundef %239, i32 noundef %232) #3
  store i32 %236, ptr %234, align 8
  %241 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %231, ptr %241, align 8
  store i32 %231, ptr %NEXT_PC, align 4
  store i32 %232, ptr %RETURN_PC, align 4
  store ptr %240, ptr %MEMORY, align 4
  %242 = load ptr, ptr %MEMORY, align 4
  %243 = load i32, ptr %PC, align 4
  %244 = call ptr @sub_a88470(ptr %state, i32 %243, ptr %242)
  %245 = load i32, ptr %RETURN_PC, align 4
  store i32 %245, ptr %NEXT_PC, align 4
  br label %246

246:                                              ; preds = %227
  %247 = load i32, ptr %NEXT_PC, align 4
  store i32 %247, ptr %PC, align 4
  %248 = add i32 %247, 2
  store i32 %248, ptr %NEXT_PC, align 4
  %249 = load i32, ptr %EDX, align 4
  %250 = load ptr, ptr %MEMORY, align 4
  store i32 %249, ptr %ECX, align 4
  store ptr %250, ptr %MEMORY, align 4
  br label %251

251:                                              ; preds = %246
  %252 = load i32, ptr %NEXT_PC, align 4
  store i32 %252, ptr %PC, align 4
  %253 = add i32 %252, 5
  store i32 %253, ptr %NEXT_PC, align 4
  %254 = load i32, ptr %EBP, align 4
  %255 = load i32, ptr %SSBASE, align 4
  %256 = sub i32 %254, 20
  %257 = add i32 %256, %255
  %258 = load ptr, ptr %MEMORY, align 4
  %259 = call float @__remill_read_memory_f32(ptr noundef %258, i32 noundef %257) #3
  store float %259, ptr %XMM0, align 1
  %260 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %260, align 1
  %261 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %261, align 1
  %262 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %262, align 1
  store ptr %258, ptr %MEMORY, align 4
  br label %263

263:                                              ; preds = %251
  %264 = load i32, ptr %NEXT_PC, align 4
  store i32 %264, ptr %PC, align 4
  %265 = add i32 %264, 2
  store i32 %265, ptr %NEXT_PC, align 4
  %266 = load i32, ptr %EAX, align 4
  %267 = load ptr, ptr %MEMORY, align 4
  store i32 %266, ptr %EDI, align 4
  store ptr %267, ptr %MEMORY, align 4
  br label %268

268:                                              ; preds = %263
  %269 = load i32, ptr %NEXT_PC, align 4
  store i32 %269, ptr %PC, align 4
  %270 = add i32 %269, 3
  store i32 %270, ptr %NEXT_PC, align 4
  %271 = load i32, ptr %EBP, align 4
  %272 = load i32, ptr %SSBASE, align 4
  %273 = sub i32 %271, 24
  %274 = add i32 %273, %272
  %275 = load i32, ptr %ECX, align 4
  %276 = load ptr, ptr %MEMORY, align 4
  %277 = call noundef ptr @__remill_write_memory_32(ptr noundef %276, i32 noundef %274, i32 noundef %275) #3
  store ptr %277, ptr %MEMORY, align 4
  br label %278

278:                                              ; preds = %268
  %279 = load i32, ptr %NEXT_PC, align 4
  store i32 %279, ptr %PC, align 4
  %280 = add i32 %279, 5
  store i32 %280, ptr %NEXT_PC, align 4
  %281 = load ptr, ptr %MEMORY, align 4
  store i32 -675924773, ptr %EBX, align 4
  store ptr %281, ptr %MEMORY, align 4
  br label %282

282:                                              ; preds = %278
  %283 = load i32, ptr %NEXT_PC, align 4
  store i32 %283, ptr %PC, align 4
  %284 = add i32 %283, 5
  store i32 %284, ptr %NEXT_PC, align 4
  %285 = load i32, ptr %EBP, align 4
  %286 = load i32, ptr %SSBASE, align 4
  %287 = sub i32 %285, 44
  %288 = add i32 %287, %286
  %289 = load ptr, ptr %MEMORY, align 4
  %290 = load float, ptr %XMM0, align 1
  %291 = call noundef ptr @__remill_write_memory_f32(ptr noundef %289, i32 noundef %288, float noundef %290) #3
  store ptr %291, ptr %MEMORY, align 4
  br label %292

292:                                              ; preds = %282
  %293 = load i32, ptr %NEXT_PC, align 4
  store i32 %293, ptr %PC, align 4
  %294 = add i32 %293, 2
  store i32 %294, ptr %NEXT_PC, align 4
  %295 = load i32, ptr %EBX, align 4
  %296 = load ptr, ptr %MEMORY, align 4
  %297 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %298 = load i32, ptr %297, align 8
  %299 = zext i32 %298 to i64
  %300 = zext i32 %295 to i64
  %301 = mul nuw i64 %299, %300
  %302 = trunc i64 %301 to i32
  store i32 %302, ptr %297, align 8
  %303 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %304 = lshr i64 %301, 32
  %305 = trunc nuw i64 %304 to i32
  store i32 %305, ptr %303, align 8
  %306 = icmp ugt i64 %301, 4294967295
  %307 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %306, i32 noundef %298, i32 noundef %295, i64 noundef range(i64 0, -8589934590) %301) #3
  %308 = zext i1 %307 to i8
  %309 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %308, ptr %309, align 1
  %310 = call zeroext i8 @__remill_undefined_8() #3
  %311 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %310, ptr %311, align 1
  %312 = call zeroext i8 @__remill_undefined_8() #3
  %313 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %312, ptr %313, align 1
  %314 = call zeroext i8 @__remill_undefined_8() #3
  %315 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %314, ptr %315, align 1
  %316 = call zeroext i8 @__remill_undefined_8() #3
  %317 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %316, ptr %317, align 1
  %318 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %308, ptr %318, align 1
  store ptr %296, ptr %MEMORY, align 4
  br label %319

319:                                              ; preds = %292
  %320 = load i32, ptr %NEXT_PC, align 4
  store i32 %320, ptr %PC, align 4
  %321 = add i32 %320, 2
  store i32 %321, ptr %NEXT_PC, align 4
  %322 = load i32, ptr %EDX, align 4
  %323 = load ptr, ptr %MEMORY, align 4
  store i32 %322, ptr %ESI, align 4
  store ptr %323, ptr %MEMORY, align 4
  br label %324

324:                                              ; preds = %319
  %325 = load i32, ptr %NEXT_PC, align 4
  store i32 %325, ptr %PC, align 4
  %326 = add i32 %325, 3
  store i32 %326, ptr %NEXT_PC, align 4
  %327 = load i32, ptr %EBP, align 4
  %328 = load i32, ptr %SSBASE, align 4
  %329 = sub i32 %327, 36
  %330 = add i32 %329, %328
  %331 = load i32, ptr %EAX, align 4
  %332 = load ptr, ptr %MEMORY, align 4
  %333 = call noundef ptr @__remill_write_memory_32(ptr noundef %332, i32 noundef %330, i32 noundef %331) #3
  store ptr %333, ptr %MEMORY, align 4
  br label %334

334:                                              ; preds = %324
  %335 = load i32, ptr %NEXT_PC, align 4
  store i32 %335, ptr %PC, align 4
  %336 = add i32 %335, 2
  store i32 %336, ptr %NEXT_PC, align 4
  %337 = load i32, ptr %EDI, align 4
  %338 = load ptr, ptr %MEMORY, align 4
  store i32 %337, ptr %EAX, align 4
  store ptr %338, ptr %MEMORY, align 4
  br label %339

339:                                              ; preds = %334
  %340 = load i32, ptr %NEXT_PC, align 4
  store i32 %340, ptr %PC, align 4
  %341 = add i32 %340, 5
  store i32 %341, ptr %NEXT_PC, align 4
  %342 = load ptr, ptr %MEMORY, align 4
  store i32 1125899906, ptr %EDX, align 4
  store ptr %342, ptr %MEMORY, align 4
  br label %343

343:                                              ; preds = %339
  %344 = load i32, ptr %NEXT_PC, align 4
  store i32 %344, ptr %PC, align 4
  %345 = add i32 %344, 2
  store i32 %345, ptr %NEXT_PC, align 4
  %346 = load i32, ptr %EDX, align 4
  %347 = load ptr, ptr %MEMORY, align 4
  %348 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %349 = load i32, ptr %348, align 8
  %350 = zext i32 %349 to i64
  %351 = zext i32 %346 to i64
  %352 = mul nuw i64 %350, %351
  %353 = trunc i64 %352 to i32
  store i32 %353, ptr %348, align 8
  %354 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %355 = lshr i64 %352, 32
  %356 = trunc nuw i64 %355 to i32
  store i32 %356, ptr %354, align 8
  %357 = icmp ugt i64 %352, 4294967295
  %358 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %357, i32 noundef %349, i32 noundef %346, i64 noundef range(i64 0, -8589934590) %352) #3
  %359 = zext i1 %358 to i8
  %360 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %359, ptr %360, align 1
  %361 = call zeroext i8 @__remill_undefined_8() #3
  %362 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %361, ptr %362, align 1
  %363 = call zeroext i8 @__remill_undefined_8() #3
  %364 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %363, ptr %364, align 1
  %365 = call zeroext i8 @__remill_undefined_8() #3
  %366 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %365, ptr %366, align 1
  %367 = call zeroext i8 @__remill_undefined_8() #3
  %368 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %367, ptr %368, align 1
  %369 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %359, ptr %369, align 1
  store ptr %347, ptr %MEMORY, align 4
  br label %370

370:                                              ; preds = %343
  %371 = load i32, ptr %NEXT_PC, align 4
  store i32 %371, ptr %PC, align 4
  %372 = add i32 %371, 2
  store i32 %372, ptr %NEXT_PC, align 4
  %373 = load i32, ptr %EAX, align 4
  %374 = load ptr, ptr %MEMORY, align 4
  store i32 %373, ptr %EDI, align 4
  store ptr %374, ptr %MEMORY, align 4
  br label %375

375:                                              ; preds = %370
  %376 = load i32, ptr %NEXT_PC, align 4
  store i32 %376, ptr %PC, align 4
  %377 = add i32 %376, 3
  store i32 %377, ptr %NEXT_PC, align 4
  %378 = load i32, ptr %EBP, align 4
  %379 = load i32, ptr %SSBASE, align 4
  %380 = sub i32 %378, 32
  %381 = add i32 %380, %379
  %382 = load i32, ptr %EDX, align 4
  %383 = load ptr, ptr %MEMORY, align 4
  %384 = call noundef ptr @__remill_write_memory_32(ptr noundef %383, i32 noundef %381, i32 noundef %382) #3
  store ptr %384, ptr %MEMORY, align 4
  br label %385

385:                                              ; preds = %375
  %386 = load i32, ptr %NEXT_PC, align 4
  store i32 %386, ptr %PC, align 4
  %387 = add i32 %386, 2
  store i32 %387, ptr %NEXT_PC, align 4
  %388 = load i32, ptr %ECX, align 4
  %389 = load ptr, ptr %MEMORY, align 4
  store i32 %388, ptr %EAX, align 4
  store ptr %389, ptr %MEMORY, align 4
  br label %390

390:                                              ; preds = %385
  %391 = load i32, ptr %NEXT_PC, align 4
  store i32 %391, ptr %PC, align 4
  %392 = add i32 %391, 2
  store i32 %392, ptr %NEXT_PC, align 4
  %393 = load i32, ptr %EBX, align 4
  %394 = load ptr, ptr %MEMORY, align 4
  %395 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %396 = load i32, ptr %395, align 8
  %397 = zext i32 %396 to i64
  %398 = zext i32 %393 to i64
  %399 = mul nuw i64 %397, %398
  %400 = trunc i64 %399 to i32
  store i32 %400, ptr %395, align 8
  %401 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %402 = lshr i64 %399, 32
  %403 = trunc nuw i64 %402 to i32
  store i32 %403, ptr %401, align 8
  %404 = icmp ugt i64 %399, 4294967295
  %405 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %404, i32 noundef %396, i32 noundef %393, i64 noundef range(i64 0, -8589934590) %399) #3
  %406 = zext i1 %405 to i8
  %407 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %406, ptr %407, align 1
  %408 = call zeroext i8 @__remill_undefined_8() #3
  %409 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %408, ptr %409, align 1
  %410 = call zeroext i8 @__remill_undefined_8() #3
  %411 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %410, ptr %411, align 1
  %412 = call zeroext i8 @__remill_undefined_8() #3
  %413 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %412, ptr %413, align 1
  %414 = call zeroext i8 @__remill_undefined_8() #3
  %415 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %414, ptr %415, align 1
  %416 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %406, ptr %416, align 1
  store ptr %394, ptr %MEMORY, align 4
  br label %417

417:                                              ; preds = %390
  %418 = load i32, ptr %NEXT_PC, align 4
  store i32 %418, ptr %PC, align 4
  %419 = add i32 %418, 2
  store i32 %419, ptr %NEXT_PC, align 4
  %420 = load i32, ptr %EAX, align 4
  %421 = load ptr, ptr %MEMORY, align 4
  store i32 %420, ptr %ECX, align 4
  store ptr %421, ptr %MEMORY, align 4
  br label %422

422:                                              ; preds = %417
  %423 = load i32, ptr %NEXT_PC, align 4
  store i32 %423, ptr %PC, align 4
  %424 = add i32 %423, 2
  store i32 %424, ptr %NEXT_PC, align 4
  %425 = load i32, ptr %EDX, align 4
  %426 = load ptr, ptr %MEMORY, align 4
  store i32 %425, ptr %EBX, align 4
  store ptr %426, ptr %MEMORY, align 4
  br label %427

427:                                              ; preds = %422
  %428 = load i32, ptr %NEXT_PC, align 4
  store i32 %428, ptr %PC, align 4
  %429 = add i32 %428, 3
  store i32 %429, ptr %NEXT_PC, align 4
  %430 = load i32, ptr %EBP, align 4
  %431 = load i32, ptr %SSBASE, align 4
  %432 = sub i32 %430, 24
  %433 = add i32 %432, %431
  %434 = load ptr, ptr %MEMORY, align 4
  %435 = call noundef i32 @__remill_read_memory_32(ptr noundef %434, i32 noundef %433) #3
  store i32 %435, ptr %EAX, align 4
  store ptr %434, ptr %MEMORY, align 4
  br label %436

436:                                              ; preds = %427
  %437 = load i32, ptr %NEXT_PC, align 4
  store i32 %437, ptr %PC, align 4
  %438 = add i32 %437, 5
  store i32 %438, ptr %NEXT_PC, align 4
  %439 = load ptr, ptr %MEMORY, align 4
  store i32 1125899906, ptr %EDX, align 4
  store ptr %439, ptr %MEMORY, align 4
  br label %440

440:                                              ; preds = %436
  %441 = load i32, ptr %NEXT_PC, align 4
  store i32 %441, ptr %PC, align 4
  %442 = add i32 %441, 2
  store i32 %442, ptr %NEXT_PC, align 4
  %443 = load i32, ptr %EDX, align 4
  %444 = load ptr, ptr %MEMORY, align 4
  %445 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %446 = load i32, ptr %445, align 8
  %447 = zext i32 %446 to i64
  %448 = zext i32 %443 to i64
  %449 = mul nuw i64 %447, %448
  %450 = trunc i64 %449 to i32
  store i32 %450, ptr %445, align 8
  %451 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %452 = lshr i64 %449, 32
  %453 = trunc nuw i64 %452 to i32
  store i32 %453, ptr %451, align 8
  %454 = icmp ugt i64 %449, 4294967295
  %455 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %454, i32 noundef %446, i32 noundef %443, i64 noundef range(i64 0, -8589934590) %449) #3
  %456 = zext i1 %455 to i8
  %457 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %456, ptr %457, align 1
  %458 = call zeroext i8 @__remill_undefined_8() #3
  %459 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %458, ptr %459, align 1
  %460 = call zeroext i8 @__remill_undefined_8() #3
  %461 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %460, ptr %461, align 1
  %462 = call zeroext i8 @__remill_undefined_8() #3
  %463 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %462, ptr %463, align 1
  %464 = call zeroext i8 @__remill_undefined_8() #3
  %465 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %464, ptr %465, align 1
  %466 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %456, ptr %466, align 1
  store ptr %444, ptr %MEMORY, align 4
  br label %467

467:                                              ; preds = %440
  %468 = load i32, ptr %NEXT_PC, align 4
  store i32 %468, ptr %PC, align 4
  %469 = add i32 %468, 2
  store i32 %469, ptr %NEXT_PC, align 4
  %470 = load i32, ptr %ECX, align 4
  %471 = load i32, ptr %ESI, align 4
  %472 = load ptr, ptr %MEMORY, align 4
  %473 = add i32 %471, %470
  store i32 %473, ptr %ECX, align 4
  %474 = icmp ult i32 %473, %470
  %475 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %474, i32 noundef %470, i32 noundef %471, i32 noundef %473) #3
  %476 = zext i1 %475 to i8
  %477 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %476, ptr %477, align 1
  %478 = trunc i32 %473 to i8
  %479 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %478)
  %480 = and i8 %479, 1
  %481 = xor i8 %480, 1
  %482 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %481, ptr %482, align 1
  %483 = xor i32 %473, %470
  %484 = xor i32 %483, %471
  %485 = trunc i32 %484 to i8
  %486 = lshr i8 %485, 4
  %487 = and i8 %486, 1
  %488 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %487, ptr %488, align 1
  %489 = icmp eq i32 %473, 0
  %490 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %489, i32 noundef %470, i32 noundef %471, i32 noundef %473) #3
  %491 = zext i1 %490 to i8
  %492 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %491, ptr %492, align 1
  %493 = icmp slt i32 %473, 0
  %494 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %493, i32 noundef %470, i32 noundef %471, i32 noundef %473) #3
  %495 = zext i1 %494 to i8
  %496 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %495, ptr %496, align 1
  %497 = lshr i32 %483, 31
  %498 = xor i32 %473, %471
  %499 = lshr i32 %498, 31
  %500 = add nuw nsw i32 %497, %499
  %501 = icmp eq i32 %500, 2
  %502 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %501, i32 noundef %470, i32 noundef %471, i32 noundef %473) #3
  %503 = zext i1 %502 to i8
  %504 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %503, ptr %504, align 1
  store ptr %472, ptr %MEMORY, align 4
  br label %505

505:                                              ; preds = %467
  %506 = load i32, ptr %NEXT_PC, align 4
  store i32 %506, ptr %PC, align 4
  %507 = add i32 %506, 3
  store i32 %507, ptr %NEXT_PC, align 4
  %508 = load i32, ptr %EBP, align 4
  %509 = load i32, ptr %SSBASE, align 4
  %510 = add i32 %508, 12
  %511 = add i32 %510, %509
  %512 = load ptr, ptr %MEMORY, align 4
  %513 = call noundef i32 @__remill_read_memory_32(ptr noundef %512, i32 noundef %511) #3
  store i32 %513, ptr %ESI, align 4
  store ptr %512, ptr %MEMORY, align 4
  br label %514

514:                                              ; preds = %505
  %515 = load i32, ptr %NEXT_PC, align 4
  store i32 %515, ptr %PC, align 4
  %516 = add i32 %515, 3
  store i32 %516, ptr %NEXT_PC, align 4
  %517 = load i32, ptr %EBP, align 4
  %518 = load i32, ptr %SSBASE, align 4
  %519 = sub i32 %517, 24
  %520 = add i32 %519, %518
  %521 = load i32, ptr %EAX, align 4
  %522 = load ptr, ptr %MEMORY, align 4
  %523 = call noundef ptr @__remill_write_memory_32(ptr noundef %522, i32 noundef %520, i32 noundef %521) #3
  store ptr %523, ptr %MEMORY, align 4
  br label %524

524:                                              ; preds = %514
  %525 = load i32, ptr %NEXT_PC, align 4
  store i32 %525, ptr %PC, align 4
  %526 = add i32 %525, 3
  store i32 %526, ptr %NEXT_PC, align 4
  %527 = load i32, ptr %EBX, align 4
  %528 = load ptr, ptr %MEMORY, align 4
  %529 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %530 = load i8, ptr %529, align 1
  %531 = zext i8 %530 to i32
  %532 = add i32 %527, %531
  store i32 %532, ptr %EBX, align 4
  %533 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %527, i32 noundef 0, i32 noundef %527) #3
  br i1 %533, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit6, label %534

534:                                              ; preds = %524
  %535 = icmp ult i32 %532, %527
  %536 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %535, i32 noundef %527, i32 noundef range(i32 0, 256) %531, i32 noundef %532) #3
  %537 = zext i1 %536 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit6

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit6: ; preds = %534, %524
  %538 = phi i8 [ 1, %524 ], [ %537, %534 ]
  store i8 %538, ptr %529, align 1
  %539 = trunc i32 %532 to i8
  %540 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %539)
  %541 = and i8 %540, 1
  %542 = xor i8 %541, 1
  %543 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %542, ptr %543, align 1
  %544 = xor i32 %532, %527
  %545 = trunc i32 %544 to i8
  %546 = lshr i8 %545, 4
  %547 = and i8 %546, 1
  %548 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %547, ptr %548, align 1
  %549 = icmp eq i32 %532, 0
  %550 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %549, i32 noundef %527, i32 noundef 0, i32 noundef %532) #3
  %551 = zext i1 %550 to i8
  %552 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %551, ptr %552, align 1
  %553 = icmp slt i32 %532, 0
  %554 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %553, i32 noundef %527, i32 noundef 0, i32 noundef %532) #3
  %555 = zext i1 %554 to i8
  %556 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %555, ptr %556, align 1
  %557 = lshr i32 %544, 31
  %558 = lshr i32 %532, 31
  %559 = add nuw nsw i32 %557, %558
  %560 = icmp eq i32 %559, 2
  %561 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %560, i32 noundef %527, i32 noundef 0, i32 noundef %532) #3
  %562 = zext i1 %561 to i8
  %563 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %562, ptr %563, align 1
  store ptr %528, ptr %MEMORY, align 4
  br label %564

564:                                              ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit6
  %565 = load i32, ptr %NEXT_PC, align 4
  store i32 %565, ptr %PC, align 4
  %566 = add i32 %565, 2
  store i32 %566, ptr %NEXT_PC, align 4
  %567 = load i32, ptr %EDI, align 4
  %568 = load i32, ptr %ECX, align 4
  %569 = load ptr, ptr %MEMORY, align 4
  %570 = add i32 %568, %567
  store i32 %570, ptr %EDI, align 4
  %571 = icmp ult i32 %570, %567
  %572 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %571, i32 noundef %567, i32 noundef %568, i32 noundef %570) #3
  %573 = zext i1 %572 to i8
  %574 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %573, ptr %574, align 1
  %575 = trunc i32 %570 to i8
  %576 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %575)
  %577 = and i8 %576, 1
  %578 = xor i8 %577, 1
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %578, ptr %579, align 1
  %580 = xor i32 %570, %567
  %581 = xor i32 %580, %568
  %582 = trunc i32 %581 to i8
  %583 = lshr i8 %582, 4
  %584 = and i8 %583, 1
  %585 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %584, ptr %585, align 1
  %586 = icmp eq i32 %570, 0
  %587 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %586, i32 noundef %567, i32 noundef %568, i32 noundef %570) #3
  %588 = zext i1 %587 to i8
  %589 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %588, ptr %589, align 1
  %590 = icmp slt i32 %570, 0
  %591 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %590, i32 noundef %567, i32 noundef %568, i32 noundef %570) #3
  %592 = zext i1 %591 to i8
  %593 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %592, ptr %593, align 1
  %594 = lshr i32 %580, 31
  %595 = xor i32 %570, %568
  %596 = lshr i32 %595, 31
  %597 = add nuw nsw i32 %594, %596
  %598 = icmp eq i32 %597, 2
  %599 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %598, i32 noundef %567, i32 noundef %568, i32 noundef %570) #3
  %600 = zext i1 %599 to i8
  %601 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %600, ptr %601, align 1
  store ptr %569, ptr %MEMORY, align 4
  br label %602

602:                                              ; preds = %564
  %603 = load i32, ptr %NEXT_PC, align 4
  store i32 %603, ptr %PC, align 4
  %604 = add i32 %603, 3
  store i32 %604, ptr %NEXT_PC, align 4
  %605 = load i32, ptr %EBP, align 4
  %606 = load i32, ptr %SSBASE, align 4
  %607 = sub i32 %605, 32
  %608 = add i32 %607, %606
  %609 = load ptr, ptr %MEMORY, align 4
  %610 = call noundef i32 @__remill_read_memory_32(ptr noundef %609, i32 noundef %608) #3
  store i32 %610, ptr %ECX, align 4
  store ptr %609, ptr %MEMORY, align 4
  br label %611

611:                                              ; preds = %602
  %612 = load i32, ptr %NEXT_PC, align 4
  store i32 %612, ptr %PC, align 4
  %613 = add i32 %612, 3
  store i32 %613, ptr %NEXT_PC, align 4
  %614 = load i32, ptr %ECX, align 4
  %615 = load ptr, ptr %MEMORY, align 4
  %616 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %617 = load i8, ptr %616, align 1
  %618 = zext i8 %617 to i32
  %619 = add i32 %614, %618
  store i32 %619, ptr %ECX, align 4
  %620 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %614, i32 noundef 0, i32 noundef %614) #3
  br i1 %620, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit7, label %621

621:                                              ; preds = %611
  %622 = icmp ult i32 %619, %614
  %623 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %622, i32 noundef %614, i32 noundef range(i32 0, 256) %618, i32 noundef %619) #3
  %624 = zext i1 %623 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit7

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit7: ; preds = %621, %611
  %625 = phi i8 [ 1, %611 ], [ %624, %621 ]
  store i8 %625, ptr %616, align 1
  %626 = trunc i32 %619 to i8
  %627 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %626)
  %628 = and i8 %627, 1
  %629 = xor i8 %628, 1
  %630 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %629, ptr %630, align 1
  %631 = xor i32 %619, %614
  %632 = trunc i32 %631 to i8
  %633 = lshr i8 %632, 4
  %634 = and i8 %633, 1
  %635 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %634, ptr %635, align 1
  %636 = icmp eq i32 %619, 0
  %637 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %636, i32 noundef %614, i32 noundef 0, i32 noundef %619) #3
  %638 = zext i1 %637 to i8
  %639 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %638, ptr %639, align 1
  %640 = icmp slt i32 %619, 0
  %641 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %640, i32 noundef %614, i32 noundef 0, i32 noundef %619) #3
  %642 = zext i1 %641 to i8
  %643 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %642, ptr %643, align 1
  %644 = lshr i32 %631, 31
  %645 = lshr i32 %619, 31
  %646 = add nuw nsw i32 %644, %645
  %647 = icmp eq i32 %646, 2
  %648 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %647, i32 noundef %614, i32 noundef 0, i32 noundef %619) #3
  %649 = zext i1 %648 to i8
  %650 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %649, ptr %650, align 1
  store ptr %615, ptr %MEMORY, align 4
  br label %651

651:                                              ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit7
  %652 = load i32, ptr %NEXT_PC, align 4
  store i32 %652, ptr %PC, align 4
  %653 = add i32 %652, 3
  store i32 %653, ptr %NEXT_PC, align 4
  %654 = load i32, ptr %EBP, align 4
  %655 = load i32, ptr %SSBASE, align 4
  %656 = sub i32 %654, 60
  %657 = add i32 %656, %655
  %658 = load i32, ptr %EDI, align 4
  %659 = load ptr, ptr %MEMORY, align 4
  %660 = call noundef ptr @__remill_write_memory_32(ptr noundef %659, i32 noundef %657, i32 noundef %658) #3
  store ptr %660, ptr %MEMORY, align 4
  br label %661

661:                                              ; preds = %651
  %662 = load i32, ptr %NEXT_PC, align 4
  store i32 %662, ptr %PC, align 4
  %663 = add i32 %662, 2
  store i32 %663, ptr %NEXT_PC, align 4
  %664 = load i32, ptr %EAX, align 4
  %665 = load i32, ptr %EAX, align 4
  %666 = load ptr, ptr %MEMORY, align 4
  %667 = xor i32 %665, %664
  store i32 %667, ptr %EAX, align 4
  %668 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %668, align 1
  %669 = trunc i32 %667 to i8
  %670 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %669)
  %671 = and i8 %670, 1
  %672 = xor i8 %671, 1
  %673 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %672, ptr %673, align 1
  %674 = icmp eq i32 %664, %665
  %675 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %674, i32 noundef %664, i32 noundef %665, i32 noundef %667) #3
  %676 = zext i1 %675 to i8
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %676, ptr %677, align 1
  %678 = icmp slt i32 %667, 0
  %679 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %678, i32 noundef %664, i32 noundef %665, i32 noundef %667) #3
  %680 = zext i1 %679 to i8
  %681 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %680, ptr %681, align 1
  %682 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %682, align 1
  %683 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %683, align 1
  %684 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %684, ptr %683, align 1
  store ptr %666, ptr %MEMORY, align 4
  br label %685

685:                                              ; preds = %661
  %686 = load i32, ptr %NEXT_PC, align 4
  store i32 %686, ptr %PC, align 4
  %687 = add i32 %686, 2
  store i32 %687, ptr %NEXT_PC, align 4
  %688 = load i32, ptr %EBX, align 4
  %689 = load i32, ptr %ECX, align 4
  %690 = load ptr, ptr %MEMORY, align 4
  %691 = add i32 %689, %688
  store i32 %691, ptr %EBX, align 4
  %692 = icmp ult i32 %691, %688
  %693 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %692, i32 noundef %688, i32 noundef %689, i32 noundef %691) #3
  %694 = zext i1 %693 to i8
  %695 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %694, ptr %695, align 1
  %696 = trunc i32 %691 to i8
  %697 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %696)
  %698 = and i8 %697, 1
  %699 = xor i8 %698, 1
  %700 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %699, ptr %700, align 1
  %701 = xor i32 %691, %688
  %702 = xor i32 %701, %689
  %703 = trunc i32 %702 to i8
  %704 = lshr i8 %703, 4
  %705 = and i8 %704, 1
  %706 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %705, ptr %706, align 1
  %707 = icmp eq i32 %691, 0
  %708 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %707, i32 noundef %688, i32 noundef %689, i32 noundef %691) #3
  %709 = zext i1 %708 to i8
  %710 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %709, ptr %710, align 1
  %711 = icmp slt i32 %691, 0
  %712 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %711, i32 noundef %688, i32 noundef %689, i32 noundef %691) #3
  %713 = zext i1 %712 to i8
  %714 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %713, ptr %714, align 1
  %715 = lshr i32 %701, 31
  %716 = xor i32 %691, %689
  %717 = lshr i32 %716, 31
  %718 = add nuw nsw i32 %715, %717
  %719 = icmp eq i32 %718, 2
  %720 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %719, i32 noundef %688, i32 noundef %689, i32 noundef %691) #3
  %721 = zext i1 %720 to i8
  %722 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %721, ptr %722, align 1
  store ptr %690, ptr %MEMORY, align 4
  br label %723

723:                                              ; preds = %685
  %724 = load i32, ptr %NEXT_PC, align 4
  store i32 %724, ptr %PC, align 4
  %725 = add i32 %724, 3
  store i32 %725, ptr %NEXT_PC, align 4
  %726 = load i32, ptr %EBP, align 4
  %727 = load i32, ptr %SSBASE, align 4
  %728 = sub i32 %726, 24
  %729 = add i32 %728, %727
  %730 = load ptr, ptr %MEMORY, align 4
  %731 = call noundef i32 @__remill_read_memory_32(ptr noundef %730, i32 noundef %729) #3
  store i32 %731, ptr %ECX, align 4
  store ptr %730, ptr %MEMORY, align 4
  br label %732

732:                                              ; preds = %723
  %733 = load i32, ptr %NEXT_PC, align 4
  store i32 %733, ptr %PC, align 4
  %734 = add i32 %733, 2
  store i32 %734, ptr %NEXT_PC, align 4
  %735 = load i32, ptr %EAX, align 4
  %736 = load i32, ptr %EAX, align 4
  %737 = load ptr, ptr %MEMORY, align 4
  %738 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %739 = load i8, ptr %738, align 1
  %740 = zext i8 %739 to i32
  %741 = add i32 %736, %735
  %742 = add i32 %741, %740
  store i32 %742, ptr %EAX, align 4
  %743 = icmp ult i32 %741, %735
  %744 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %743, i32 noundef %735, i32 noundef %736, i32 noundef %741) #3
  br i1 %744, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit5, label %745

745:                                              ; preds = %732
  %746 = icmp ult i32 %742, %741
  %747 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %746, i32 noundef %741, i32 noundef range(i32 0, 256) %740, i32 noundef %742) #3
  %748 = zext i1 %747 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit5

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit5: ; preds = %745, %732
  %749 = phi i8 [ 1, %732 ], [ %748, %745 ]
  store i8 %749, ptr %738, align 1
  %750 = trunc i32 %742 to i8
  %751 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %750)
  %752 = and i8 %751, 1
  %753 = xor i8 %752, 1
  %754 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %753, ptr %754, align 1
  %755 = xor i32 %742, %735
  %756 = xor i32 %755, %736
  %757 = trunc i32 %756 to i8
  %758 = lshr i8 %757, 4
  %759 = and i8 %758, 1
  %760 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %759, ptr %760, align 1
  %761 = icmp eq i32 %742, 0
  %762 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %761, i32 noundef %735, i32 noundef %736, i32 noundef %742) #3
  %763 = zext i1 %762 to i8
  %764 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %763, ptr %764, align 1
  %765 = icmp slt i32 %742, 0
  %766 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %765, i32 noundef %735, i32 noundef %736, i32 noundef %742) #3
  %767 = zext i1 %766 to i8
  %768 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %767, ptr %768, align 1
  %769 = lshr i32 %755, 31
  %770 = xor i32 %742, %736
  %771 = lshr i32 %770, 31
  %772 = add nuw nsw i32 %769, %771
  %773 = icmp eq i32 %772, 2
  %774 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %773, i32 noundef %735, i32 noundef %736, i32 noundef %742) #3
  %775 = zext i1 %774 to i8
  %776 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %775, ptr %776, align 1
  store ptr %737, ptr %MEMORY, align 4
  br label %777

777:                                              ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit5
  %778 = load i32, ptr %NEXT_PC, align 4
  store i32 %778, ptr %PC, align 4
  %779 = add i32 %778, 2
  store i32 %779, ptr %NEXT_PC, align 4
  %780 = load i32, ptr %ECX, align 4
  %781 = load i32, ptr %EBX, align 4
  %782 = load ptr, ptr %MEMORY, align 4
  %783 = add i32 %781, %780
  store i32 %783, ptr %ECX, align 4
  %784 = icmp ult i32 %783, %780
  %785 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %784, i32 noundef %780, i32 noundef %781, i32 noundef %783) #3
  %786 = zext i1 %785 to i8
  %787 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %786, ptr %787, align 1
  %788 = trunc i32 %783 to i8
  %789 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %788)
  %790 = and i8 %789, 1
  %791 = xor i8 %790, 1
  %792 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %791, ptr %792, align 1
  %793 = xor i32 %783, %780
  %794 = xor i32 %793, %781
  %795 = trunc i32 %794 to i8
  %796 = lshr i8 %795, 4
  %797 = and i8 %796, 1
  %798 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %797, ptr %798, align 1
  %799 = icmp eq i32 %783, 0
  %800 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %799, i32 noundef %780, i32 noundef %781, i32 noundef %783) #3
  %801 = zext i1 %800 to i8
  %802 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %801, ptr %802, align 1
  %803 = icmp slt i32 %783, 0
  %804 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %803, i32 noundef %780, i32 noundef %781, i32 noundef %783) #3
  %805 = zext i1 %804 to i8
  %806 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %805, ptr %806, align 1
  %807 = lshr i32 %793, 31
  %808 = xor i32 %783, %781
  %809 = lshr i32 %808, 31
  %810 = add nuw nsw i32 %807, %809
  %811 = icmp eq i32 %810, 2
  %812 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %811, i32 noundef %780, i32 noundef %781, i32 noundef %783) #3
  %813 = zext i1 %812 to i8
  %814 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %813, ptr %814, align 1
  store ptr %782, ptr %MEMORY, align 4
  br label %815

815:                                              ; preds = %777
  %816 = load i32, ptr %NEXT_PC, align 4
  store i32 %816, ptr %PC, align 4
  %817 = add i32 %816, 3
  store i32 %817, ptr %NEXT_PC, align 4
  %818 = load i32, ptr %EBP, align 4
  %819 = load i32, ptr %SSBASE, align 4
  %820 = sub i32 %818, 40
  %821 = add i32 %820, %819
  %822 = load ptr, ptr %MEMORY, align 4
  %823 = call noundef i32 @__remill_read_memory_32(ptr noundef %822, i32 noundef %821) #3
  store i32 %823, ptr %EBX, align 4
  store ptr %822, ptr %MEMORY, align 4
  br label %824

824:                                              ; preds = %815
  %825 = load i32, ptr %NEXT_PC, align 4
  store i32 %825, ptr %PC, align 4
  %826 = add i32 %825, 2
  store i32 %826, ptr %NEXT_PC, align 4
  %827 = load i32, ptr %EDX, align 4
  %828 = load i32, ptr %EAX, align 4
  %829 = load ptr, ptr %MEMORY, align 4
  %830 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %831 = load i8, ptr %830, align 1
  %832 = zext i8 %831 to i32
  %833 = add i32 %828, %827
  %834 = add i32 %833, %832
  store i32 %834, ptr %EDX, align 4
  %835 = icmp ult i32 %833, %827
  %836 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %835, i32 noundef %827, i32 noundef %828, i32 noundef %833) #3
  br i1 %836, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit4, label %837

837:                                              ; preds = %824
  %838 = icmp ult i32 %834, %833
  %839 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %838, i32 noundef %833, i32 noundef range(i32 0, 256) %832, i32 noundef %834) #3
  %840 = zext i1 %839 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit4

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit4: ; preds = %837, %824
  %841 = phi i8 [ 1, %824 ], [ %840, %837 ]
  store i8 %841, ptr %830, align 1
  %842 = trunc i32 %834 to i8
  %843 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %842)
  %844 = and i8 %843, 1
  %845 = xor i8 %844, 1
  %846 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %845, ptr %846, align 1
  %847 = xor i32 %834, %827
  %848 = xor i32 %847, %828
  %849 = trunc i32 %848 to i8
  %850 = lshr i8 %849, 4
  %851 = and i8 %850, 1
  %852 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %851, ptr %852, align 1
  %853 = icmp eq i32 %834, 0
  %854 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %853, i32 noundef %827, i32 noundef %828, i32 noundef %834) #3
  %855 = zext i1 %854 to i8
  %856 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %855, ptr %856, align 1
  %857 = icmp slt i32 %834, 0
  %858 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %857, i32 noundef %827, i32 noundef %828, i32 noundef %834) #3
  %859 = zext i1 %858 to i8
  %860 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %859, ptr %860, align 1
  %861 = lshr i32 %847, 31
  %862 = xor i32 %834, %828
  %863 = lshr i32 %862, 31
  %864 = add nuw nsw i32 %861, %863
  %865 = icmp eq i32 %864, 2
  %866 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %865, i32 noundef %827, i32 noundef %828, i32 noundef %834) #3
  %867 = zext i1 %866 to i8
  %868 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %867, ptr %868, align 1
  store ptr %829, ptr %MEMORY, align 4
  br label %869

869:                                              ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit4
  %870 = load i32, ptr %NEXT_PC, align 4
  store i32 %870, ptr %PC, align 4
  %871 = add i32 %870, 5
  store i32 %871, ptr %NEXT_PC, align 4
  %872 = load i32, ptr %EBP, align 4
  %873 = load i32, ptr %SSBASE, align 4
  %874 = sub i32 %872, 40
  %875 = add i32 %874, %873
  %876 = load ptr, ptr %MEMORY, align 4
  %877 = load float, ptr %XMM0, align 1
  %878 = call noundef ptr @__remill_write_memory_f32(ptr noundef %876, i32 noundef %875, float noundef %877) #3
  store ptr %878, ptr %MEMORY, align 4
  br label %879

879:                                              ; preds = %869
  %880 = load i32, ptr %NEXT_PC, align 4
  store i32 %880, ptr %PC, align 4
  %881 = add i32 %880, 3
  store i32 %881, ptr %NEXT_PC, align 4
  %882 = load i32, ptr %EBP, align 4
  %883 = load i32, ptr %SSBASE, align 4
  %884 = add i32 %882, 16
  %885 = add i32 %884, %883
  %886 = load ptr, ptr %MEMORY, align 4
  %887 = call noundef i32 @__remill_read_memory_32(ptr noundef %886, i32 noundef %885) #3
  store i32 %887, ptr %EAX, align 4
  store ptr %886, ptr %MEMORY, align 4
  br label %888

888:                                              ; preds = %879
  %889 = load i32, ptr %NEXT_PC, align 4
  store i32 %889, ptr %PC, align 4
  %890 = add i32 %889, 4
  store i32 %890, ptr %NEXT_PC, align 4
  %891 = load i32, ptr %ECX, align 4
  %892 = load i32, ptr %EDX, align 4
  %893 = load ptr, ptr %MEMORY, align 4
  %894 = call i32 @llvm.fshr.i32(i32 %892, i32 %891, i32 18)
  store i32 %894, ptr %ECX, align 4
  %895 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %896 = lshr i32 %891, 17
  %897 = trunc i32 %896 to i8
  %898 = and i8 %897, 1
  store i8 %898, ptr %895, align 1
  %899 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %900 = trunc i32 %894 to i8
  %901 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %900)
  %902 = and i8 %901, 1
  %903 = xor i8 %902, 1
  store i8 %903, ptr %899, align 1
  %904 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %905 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %905, ptr %904, align 1
  %906 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %907 = icmp eq i32 %894, 0
  %908 = zext i1 %907 to i8
  store i8 %908, ptr %906, align 1
  %909 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %910 = lshr i32 %894, 31
  %911 = trunc nuw nsw i32 %910 to i8
  store i8 %911, ptr %909, align 1
  %912 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %913 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %913, ptr %912, align 1
  store ptr %893, ptr %MEMORY, align 4
  br label %914

914:                                              ; preds = %888
  %915 = load i32, ptr %NEXT_PC, align 4
  store i32 %915, ptr %PC, align 4
  %916 = add i32 %915, 7
  store i32 %916, ptr %NEXT_PC, align 4
  %917 = load i32, ptr %EBX, align 4
  %918 = load i32, ptr %DSBASE, align 4
  %919 = add i32 %917, 124
  %920 = add i32 %919, %918
  %921 = load ptr, ptr %MEMORY, align 4
  %922 = call noundef ptr @__remill_write_memory_32(ptr noundef %921, i32 noundef %920, i32 noundef 0) #3
  store ptr %922, ptr %MEMORY, align 4
  br label %923

923:                                              ; preds = %914
  %924 = load i32, ptr %NEXT_PC, align 4
  store i32 %924, ptr %PC, align 4
  %925 = add i32 %924, 3
  store i32 %925, ptr %NEXT_PC, align 4
  %926 = load i32, ptr %EBX, align 4
  %927 = add i32 %926, 112
  %928 = load ptr, ptr %MEMORY, align 4
  store i32 %927, ptr %EDI, align 4
  store ptr %928, ptr %MEMORY, align 4
  br label %929

929:                                              ; preds = %923
  %930 = load i32, ptr %NEXT_PC, align 4
  store i32 %930, ptr %PC, align 4
  %931 = add i32 %930, 3
  store i32 %931, ptr %NEXT_PC, align 4
  %932 = load i32, ptr %EDX, align 4
  %933 = load ptr, ptr %MEMORY, align 4
  %934 = lshr i32 %932, 17
  %935 = call zeroext i8 @__remill_undefined_8() #4
  %936 = icmp ne i8 %935, 0
  %937 = lshr i32 %934, 1
  store i32 %937, ptr %EDX, align 4
  %938 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %939 = trunc i32 %934 to i8
  %940 = and i8 %939, 1
  store i8 %940, ptr %938, align 1
  %941 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %942 = trunc i32 %937 to i8
  %943 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %942)
  %944 = and i8 %943, 1
  %945 = xor i8 %944, 1
  store i8 %945, ptr %941, align 1
  %946 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %947 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %947, ptr %946, align 1
  %948 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %949 = icmp eq i32 %937, 0
  %950 = zext i1 %949 to i8
  store i8 %950, ptr %948, align 1
  %951 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %951, align 1
  %952 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %953 = zext i1 %936 to i8
  store i8 %953, ptr %952, align 1
  store ptr %933, ptr %MEMORY, align 4
  br label %954

954:                                              ; preds = %929
  %955 = load i32, ptr %NEXT_PC, align 4
  store i32 %955, ptr %PC, align 4
  %956 = add i32 %955, 3
  store i32 %956, ptr %NEXT_PC, align 4
  %957 = load i32, ptr %EBP, align 4
  %958 = load i32, ptr %SSBASE, align 4
  %959 = sub i32 %957, 24
  %960 = add i32 %959, %958
  %961 = load i32, ptr %ECX, align 4
  %962 = load ptr, ptr %MEMORY, align 4
  %963 = call noundef ptr @__remill_write_memory_32(ptr noundef %962, i32 noundef %960, i32 noundef %961) #3
  store ptr %963, ptr %MEMORY, align 4
  br label %964

964:                                              ; preds = %954
  %965 = load i32, ptr %NEXT_PC, align 4
  store i32 %965, ptr %PC, align 4
  %966 = add i32 %965, 3
  store i32 %966, ptr %NEXT_PC, align 4
  %967 = load i32, ptr %EBP, align 4
  %968 = load i32, ptr %SSBASE, align 4
  %969 = sub i32 %967, 32
  %970 = add i32 %969, %968
  %971 = load i32, ptr %EDX, align 4
  %972 = load ptr, ptr %MEMORY, align 4
  %973 = call noundef ptr @__remill_write_memory_32(ptr noundef %972, i32 noundef %970, i32 noundef %971) #3
  store ptr %973, ptr %MEMORY, align 4
  br label %974

974:                                              ; preds = %964
  %975 = load i32, ptr %NEXT_PC, align 4
  store i32 %975, ptr %PC, align 4
  %976 = add i32 %975, 2
  store i32 %976, ptr %NEXT_PC, align 4
  %977 = load i8, ptr %AL, align 1
  %978 = zext i8 %977 to i32
  %979 = load ptr, ptr %MEMORY, align 4
  %980 = and i32 1, %978
  %981 = trunc i32 %980 to i8
  %982 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %982, align 1
  %983 = and i8 %981, 1
  %984 = xor i8 %983, 1
  %985 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %984, ptr %985, align 1
  %986 = icmp eq i8 %981, 0
  %987 = and i32 %978, 255
  %988 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %986, i32 noundef %987, i32 noundef 1, i32 noundef %980) #3
  %989 = zext i1 %988 to i8
  %990 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %989, ptr %990, align 1
  %991 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %987, i32 noundef 1, i32 noundef %980) #3
  %992 = zext i1 %991 to i8
  %993 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %992, ptr %993, align 1
  %994 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %994, align 1
  %995 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %995, align 1
  %996 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %996, ptr %995, align 1
  store ptr %979, ptr %MEMORY, align 4
  br label %997

997:                                              ; preds = %974
  %998 = load i32, ptr %NEXT_PC, align 4
  store i32 %998, ptr %PC, align 4
  %999 = add i32 %998, 2
  store i32 %999, ptr %NEXT_PC, align 4
  %1000 = load i32, ptr %NEXT_PC, align 4
  %1001 = add i32 %1000, 16
  %1002 = load i32, ptr %NEXT_PC, align 4
  %1003 = load ptr, ptr %MEMORY, align 4
  %1004 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1005 = load i8, ptr %1004, align 1
  %1006 = icmp ne i8 %1005, 0
  %1007 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1006) #4
  %1008 = zext i1 %1007 to i8
  store i8 %1008, ptr %BRANCH_TAKEN, align 1
  %1009 = select i1 %1007, i32 %1001, i32 %1002
  store i32 %1009, ptr %NEXT_PC, align 4
  store ptr %1003, ptr %MEMORY, align 4
  %1010 = load i8, ptr %BRANCH_TAKEN, align 1
  %1011 = icmp eq i8 %1010, 1
  br i1 %1011, label %1012, label %1036

1012:                                             ; preds = %1105, %997
  %1013 = load i32, ptr %NEXT_PC, align 4
  store i32 %1013, ptr %PC, align 4
  %1014 = add i32 %1013, 2
  store i32 %1014, ptr %NEXT_PC, align 4
  %1015 = load i8, ptr %AL, align 1
  %1016 = zext i8 %1015 to i32
  %1017 = load ptr, ptr %MEMORY, align 4
  %1018 = and i32 4, %1016
  %1019 = trunc i32 %1018 to i8
  %1020 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1020, align 1
  %1021 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1019)
  %1022 = and i8 %1021, 1
  %1023 = xor i8 %1022, 1
  %1024 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1023, ptr %1024, align 1
  %1025 = icmp eq i8 %1019, 0
  %1026 = and i32 %1016, 255
  %1027 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1025, i32 noundef %1026, i32 noundef 4, i32 noundef %1018) #3
  %1028 = zext i1 %1027 to i8
  %1029 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1028, ptr %1029, align 1
  %1030 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %1026, i32 noundef 4, i32 noundef %1018) #3
  %1031 = zext i1 %1030 to i8
  %1032 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1031, ptr %1032, align 1
  %1033 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1033, align 1
  %1034 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1034, align 1
  %1035 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1035, ptr %1034, align 1
  store ptr %1017, ptr %MEMORY, align 4
  br label %1114

1036:                                             ; preds = %997
  %1037 = load i32, ptr %NEXT_PC, align 4
  store i32 %1037, ptr %PC, align 4
  %1038 = add i32 %1037, 2
  store i32 %1038, ptr %NEXT_PC, align 4
  %1039 = load i32, ptr %EBX, align 4
  %1040 = load i32, ptr %DSBASE, align 4
  %1041 = add i32 %1039, %1040
  %1042 = load ptr, ptr %MEMORY, align 4
  %1043 = call noundef i32 @__remill_read_memory_32(ptr noundef %1042, i32 noundef %1041) #3
  store i32 %1043, ptr %ECX, align 4
  store ptr %1042, ptr %MEMORY, align 4
  br label %1044

1044:                                             ; preds = %1036
  %1045 = load i32, ptr %NEXT_PC, align 4
  store i32 %1045, ptr %PC, align 4
  %1046 = add i32 %1045, 3
  store i32 %1046, ptr %NEXT_PC, align 4
  %1047 = load i32, ptr %EBP, align 4
  %1048 = sub i32 %1047, 44
  %1049 = load ptr, ptr %MEMORY, align 4
  store i32 %1048, ptr %EAX, align 4
  store ptr %1049, ptr %MEMORY, align 4
  br label %1050

1050:                                             ; preds = %1044
  %1051 = load i32, ptr %NEXT_PC, align 4
  store i32 %1051, ptr %PC, align 4
  %1052 = add i32 %1051, 1
  store i32 %1052, ptr %NEXT_PC, align 4
  %1053 = load i32, ptr %EAX, align 4
  %1054 = load ptr, ptr %MEMORY, align 4
  %1055 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1056 = load i32, ptr %1055, align 8
  %1057 = add i32 %1056, -4
  %1058 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1059 = load i32, ptr %1058, align 8
  %1060 = add i32 %1057, %1059
  %1061 = call noundef ptr @__remill_write_memory_32(ptr noundef %1054, i32 noundef %1060, i32 noundef %1053) #3
  store i32 %1057, ptr %1055, align 8
  store ptr %1061, ptr %MEMORY, align 4
  br label %1062

1062:                                             ; preds = %1050
  %1063 = load i32, ptr %NEXT_PC, align 4
  store i32 %1063, ptr %PC, align 4
  %1064 = add i32 %1063, 1
  store i32 %1064, ptr %NEXT_PC, align 4
  %1065 = load i32, ptr %ESI, align 4
  %1066 = load ptr, ptr %MEMORY, align 4
  %1067 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1068 = load i32, ptr %1067, align 8
  %1069 = add i32 %1068, -4
  %1070 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1071 = load i32, ptr %1070, align 8
  %1072 = add i32 %1069, %1071
  %1073 = call noundef ptr @__remill_write_memory_32(ptr noundef %1066, i32 noundef %1072, i32 noundef %1065) #3
  store i32 %1069, ptr %1067, align 8
  store ptr %1073, ptr %MEMORY, align 4
  br label %1074

1074:                                             ; preds = %1062
  %1075 = load i32, ptr %NEXT_PC, align 4
  store i32 %1075, ptr %PC, align 4
  %1076 = add i32 %1075, 1
  store i32 %1076, ptr %NEXT_PC, align 4
  %1077 = load i32, ptr %EDI, align 4
  %1078 = load ptr, ptr %MEMORY, align 4
  %1079 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1080 = load i32, ptr %1079, align 8
  %1081 = add i32 %1080, -4
  %1082 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1083 = load i32, ptr %1082, align 8
  %1084 = add i32 %1081, %1083
  %1085 = call noundef ptr @__remill_write_memory_32(ptr noundef %1078, i32 noundef %1084, i32 noundef %1077) #3
  store i32 %1081, ptr %1079, align 8
  store ptr %1085, ptr %MEMORY, align 4
  br label %1086

1086:                                             ; preds = %1074
  %1087 = load i32, ptr %NEXT_PC, align 4
  store i32 %1087, ptr %PC, align 4
  %1088 = add i32 %1087, 5
  store i32 %1088, ptr %NEXT_PC, align 4
  %1089 = load i32, ptr %NEXT_PC, align 4
  %1090 = add i32 %1089, 7210
  %1091 = load i32, ptr %NEXT_PC, align 4
  %1092 = load ptr, ptr %MEMORY, align 4
  %1093 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1094 = load i32, ptr %1093, align 8
  %1095 = add i32 %1094, -4
  %1096 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1097 = load i32, ptr %1096, align 8
  %1098 = add i32 %1095, %1097
  %1099 = call noundef ptr @__remill_write_memory_32(ptr noundef %1092, i32 noundef %1098, i32 noundef %1091) #3
  store i32 %1095, ptr %1093, align 8
  %1100 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1090, ptr %1100, align 8
  store i32 %1090, ptr %NEXT_PC, align 4
  store i32 %1091, ptr %RETURN_PC, align 4
  store ptr %1099, ptr %MEMORY, align 4
  %1101 = load ptr, ptr %MEMORY, align 4
  %1102 = load i32, ptr %PC, align 4
  %1103 = call ptr @sub_41d920(ptr %state, i32 %1102, ptr %1101)
  %1104 = load i32, ptr %RETURN_PC, align 4
  store i32 %1104, ptr %NEXT_PC, align 4
  br label %1105

1105:                                             ; preds = %1086
  %1106 = load i32, ptr %NEXT_PC, align 4
  store i32 %1106, ptr %PC, align 4
  %1107 = add i32 %1106, 3
  store i32 %1107, ptr %NEXT_PC, align 4
  %1108 = load i32, ptr %EBP, align 4
  %1109 = load i32, ptr %SSBASE, align 4
  %1110 = add i32 %1108, 16
  %1111 = add i32 %1110, %1109
  %1112 = load ptr, ptr %MEMORY, align 4
  %1113 = call noundef i32 @__remill_read_memory_32(ptr noundef %1112, i32 noundef %1111) #3
  store i32 %1113, ptr %EAX, align 4
  store ptr %1112, ptr %MEMORY, align 4
  br label %1012

1114:                                             ; preds = %1012
  %1115 = load i32, ptr %NEXT_PC, align 4
  store i32 %1115, ptr %PC, align 4
  %1116 = add i32 %1115, 2
  store i32 %1116, ptr %NEXT_PC, align 4
  %1117 = load i32, ptr %NEXT_PC, align 4
  %1118 = add i32 %1117, 17
  %1119 = load i32, ptr %NEXT_PC, align 4
  %1120 = load ptr, ptr %MEMORY, align 4
  %1121 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1122 = load i8, ptr %1121, align 1
  %1123 = icmp ne i8 %1122, 0
  %1124 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1123) #4
  %1125 = zext i1 %1124 to i8
  store i8 %1125, ptr %BRANCH_TAKEN, align 1
  %1126 = select i1 %1124, i32 %1118, i32 %1119
  store i32 %1126, ptr %NEXT_PC, align 4
  store ptr %1120, ptr %MEMORY, align 4
  %1127 = load i8, ptr %BRANCH_TAKEN, align 1
  %1128 = icmp eq i8 %1127, 1
  br i1 %1128, label %1129, label %1153

1129:                                             ; preds = %1223, %1114
  %1130 = load i32, ptr %NEXT_PC, align 4
  store i32 %1130, ptr %PC, align 4
  %1131 = add i32 %1130, 2
  store i32 %1131, ptr %NEXT_PC, align 4
  %1132 = load i8, ptr %AL, align 1
  %1133 = zext i8 %1132 to i32
  %1134 = load ptr, ptr %MEMORY, align 4
  %1135 = and i32 8, %1133
  %1136 = trunc i32 %1135 to i8
  %1137 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1137, align 1
  %1138 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1136)
  %1139 = and i8 %1138, 1
  %1140 = xor i8 %1139, 1
  %1141 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1140, ptr %1141, align 1
  %1142 = icmp eq i8 %1136, 0
  %1143 = and i32 %1133, 255
  %1144 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1142, i32 noundef %1143, i32 noundef 8, i32 noundef %1135) #3
  %1145 = zext i1 %1144 to i8
  %1146 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1145, ptr %1146, align 1
  %1147 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %1143, i32 noundef 8, i32 noundef %1135) #3
  %1148 = zext i1 %1147 to i8
  %1149 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1148, ptr %1149, align 1
  %1150 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1150, align 1
  %1151 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1151, align 1
  %1152 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1152, ptr %1151, align 1
  store ptr %1134, ptr %MEMORY, align 4
  br label %1232

1153:                                             ; preds = %1114
  %1154 = load i32, ptr %NEXT_PC, align 4
  store i32 %1154, ptr %PC, align 4
  %1155 = add i32 %1154, 3
  store i32 %1155, ptr %NEXT_PC, align 4
  %1156 = load i32, ptr %EBX, align 4
  %1157 = load i32, ptr %DSBASE, align 4
  %1158 = add i32 %1156, 4
  %1159 = add i32 %1158, %1157
  %1160 = load ptr, ptr %MEMORY, align 4
  %1161 = call noundef i32 @__remill_read_memory_32(ptr noundef %1160, i32 noundef %1159) #3
  store i32 %1161, ptr %ECX, align 4
  store ptr %1160, ptr %MEMORY, align 4
  br label %1162

1162:                                             ; preds = %1153
  %1163 = load i32, ptr %NEXT_PC, align 4
  store i32 %1163, ptr %PC, align 4
  %1164 = add i32 %1163, 3
  store i32 %1164, ptr %NEXT_PC, align 4
  %1165 = load i32, ptr %EBP, align 4
  %1166 = sub i32 %1165, 44
  %1167 = load ptr, ptr %MEMORY, align 4
  store i32 %1166, ptr %EAX, align 4
  store ptr %1167, ptr %MEMORY, align 4
  br label %1168

1168:                                             ; preds = %1162
  %1169 = load i32, ptr %NEXT_PC, align 4
  store i32 %1169, ptr %PC, align 4
  %1170 = add i32 %1169, 1
  store i32 %1170, ptr %NEXT_PC, align 4
  %1171 = load i32, ptr %EAX, align 4
  %1172 = load ptr, ptr %MEMORY, align 4
  %1173 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1174 = load i32, ptr %1173, align 8
  %1175 = add i32 %1174, -4
  %1176 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1177 = load i32, ptr %1176, align 8
  %1178 = add i32 %1175, %1177
  %1179 = call noundef ptr @__remill_write_memory_32(ptr noundef %1172, i32 noundef %1178, i32 noundef %1171) #3
  store i32 %1175, ptr %1173, align 8
  store ptr %1179, ptr %MEMORY, align 4
  br label %1180

1180:                                             ; preds = %1168
  %1181 = load i32, ptr %NEXT_PC, align 4
  store i32 %1181, ptr %PC, align 4
  %1182 = add i32 %1181, 1
  store i32 %1182, ptr %NEXT_PC, align 4
  %1183 = load i32, ptr %ESI, align 4
  %1184 = load ptr, ptr %MEMORY, align 4
  %1185 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1186 = load i32, ptr %1185, align 8
  %1187 = add i32 %1186, -4
  %1188 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1189 = load i32, ptr %1188, align 8
  %1190 = add i32 %1187, %1189
  %1191 = call noundef ptr @__remill_write_memory_32(ptr noundef %1184, i32 noundef %1190, i32 noundef %1183) #3
  store i32 %1187, ptr %1185, align 8
  store ptr %1191, ptr %MEMORY, align 4
  br label %1192

1192:                                             ; preds = %1180
  %1193 = load i32, ptr %NEXT_PC, align 4
  store i32 %1193, ptr %PC, align 4
  %1194 = add i32 %1193, 1
  store i32 %1194, ptr %NEXT_PC, align 4
  %1195 = load i32, ptr %EDI, align 4
  %1196 = load ptr, ptr %MEMORY, align 4
  %1197 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1198 = load i32, ptr %1197, align 8
  %1199 = add i32 %1198, -4
  %1200 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1201 = load i32, ptr %1200, align 8
  %1202 = add i32 %1199, %1201
  %1203 = call noundef ptr @__remill_write_memory_32(ptr noundef %1196, i32 noundef %1202, i32 noundef %1195) #3
  store i32 %1199, ptr %1197, align 8
  store ptr %1203, ptr %MEMORY, align 4
  br label %1204

1204:                                             ; preds = %1192
  %1205 = load i32, ptr %NEXT_PC, align 4
  store i32 %1205, ptr %PC, align 4
  %1206 = add i32 %1205, 5
  store i32 %1206, ptr %NEXT_PC, align 4
  %1207 = load i32, ptr %NEXT_PC, align 4
  %1208 = add i32 %1207, 7189
  %1209 = load i32, ptr %NEXT_PC, align 4
  %1210 = load ptr, ptr %MEMORY, align 4
  %1211 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1212 = load i32, ptr %1211, align 8
  %1213 = add i32 %1212, -4
  %1214 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1215 = load i32, ptr %1214, align 8
  %1216 = add i32 %1213, %1215
  %1217 = call noundef ptr @__remill_write_memory_32(ptr noundef %1210, i32 noundef %1216, i32 noundef %1209) #3
  store i32 %1213, ptr %1211, align 8
  %1218 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1208, ptr %1218, align 8
  store i32 %1208, ptr %NEXT_PC, align 4
  store i32 %1209, ptr %RETURN_PC, align 4
  store ptr %1217, ptr %MEMORY, align 4
  %1219 = load ptr, ptr %MEMORY, align 4
  %1220 = load i32, ptr %PC, align 4
  %1221 = call ptr @sub_41d920(ptr %state, i32 %1220, ptr %1219)
  %1222 = load i32, ptr %RETURN_PC, align 4
  store i32 %1222, ptr %NEXT_PC, align 4
  br label %1223

1223:                                             ; preds = %1204
  %1224 = load i32, ptr %NEXT_PC, align 4
  store i32 %1224, ptr %PC, align 4
  %1225 = add i32 %1224, 3
  store i32 %1225, ptr %NEXT_PC, align 4
  %1226 = load i32, ptr %EBP, align 4
  %1227 = load i32, ptr %SSBASE, align 4
  %1228 = add i32 %1226, 16
  %1229 = add i32 %1228, %1227
  %1230 = load ptr, ptr %MEMORY, align 4
  %1231 = call noundef i32 @__remill_read_memory_32(ptr noundef %1230, i32 noundef %1229) #3
  store i32 %1231, ptr %EAX, align 4
  store ptr %1230, ptr %MEMORY, align 4
  br label %1129

1232:                                             ; preds = %1129
  %1233 = load i32, ptr %NEXT_PC, align 4
  store i32 %1233, ptr %PC, align 4
  %1234 = add i32 %1233, 2
  store i32 %1234, ptr %NEXT_PC, align 4
  %1235 = load i32, ptr %NEXT_PC, align 4
  %1236 = add i32 %1235, 17
  %1237 = load i32, ptr %NEXT_PC, align 4
  %1238 = load ptr, ptr %MEMORY, align 4
  %1239 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1240 = load i8, ptr %1239, align 1
  %1241 = icmp ne i8 %1240, 0
  %1242 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1241) #4
  %1243 = zext i1 %1242 to i8
  store i8 %1243, ptr %BRANCH_TAKEN, align 1
  %1244 = select i1 %1242, i32 %1236, i32 %1237
  store i32 %1244, ptr %NEXT_PC, align 4
  store ptr %1238, ptr %MEMORY, align 4
  %1245 = load i8, ptr %BRANCH_TAKEN, align 1
  %1246 = icmp eq i8 %1245, 1
  br i1 %1246, label %1247, label %1271

1247:                                             ; preds = %1341, %1232
  %1248 = load i32, ptr %NEXT_PC, align 4
  store i32 %1248, ptr %PC, align 4
  %1249 = add i32 %1248, 2
  store i32 %1249, ptr %NEXT_PC, align 4
  %1250 = load i8, ptr %AL, align 1
  %1251 = zext i8 %1250 to i32
  %1252 = load ptr, ptr %MEMORY, align 4
  %1253 = and i32 2, %1251
  %1254 = trunc i32 %1253 to i8
  %1255 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1255, align 1
  %1256 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1254)
  %1257 = and i8 %1256, 1
  %1258 = xor i8 %1257, 1
  %1259 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1258, ptr %1259, align 1
  %1260 = icmp eq i8 %1254, 0
  %1261 = and i32 %1251, 255
  %1262 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1260, i32 noundef %1261, i32 noundef 2, i32 noundef %1253) #3
  %1263 = zext i1 %1262 to i8
  %1264 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1263, ptr %1264, align 1
  %1265 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %1261, i32 noundef 2, i32 noundef %1253) #3
  %1266 = zext i1 %1265 to i8
  %1267 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1266, ptr %1267, align 1
  %1268 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1268, align 1
  %1269 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1269, align 1
  %1270 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1270, ptr %1269, align 1
  store ptr %1252, ptr %MEMORY, align 4
  br label %1350

1271:                                             ; preds = %1232
  %1272 = load i32, ptr %NEXT_PC, align 4
  store i32 %1272, ptr %PC, align 4
  %1273 = add i32 %1272, 3
  store i32 %1273, ptr %NEXT_PC, align 4
  %1274 = load i32, ptr %EBX, align 4
  %1275 = load i32, ptr %DSBASE, align 4
  %1276 = add i32 %1274, 8
  %1277 = add i32 %1276, %1275
  %1278 = load ptr, ptr %MEMORY, align 4
  %1279 = call noundef i32 @__remill_read_memory_32(ptr noundef %1278, i32 noundef %1277) #3
  store i32 %1279, ptr %ECX, align 4
  store ptr %1278, ptr %MEMORY, align 4
  br label %1280

1280:                                             ; preds = %1271
  %1281 = load i32, ptr %NEXT_PC, align 4
  store i32 %1281, ptr %PC, align 4
  %1282 = add i32 %1281, 3
  store i32 %1282, ptr %NEXT_PC, align 4
  %1283 = load i32, ptr %EBP, align 4
  %1284 = sub i32 %1283, 44
  %1285 = load ptr, ptr %MEMORY, align 4
  store i32 %1284, ptr %EAX, align 4
  store ptr %1285, ptr %MEMORY, align 4
  br label %1286

1286:                                             ; preds = %1280
  %1287 = load i32, ptr %NEXT_PC, align 4
  store i32 %1287, ptr %PC, align 4
  %1288 = add i32 %1287, 1
  store i32 %1288, ptr %NEXT_PC, align 4
  %1289 = load i32, ptr %EAX, align 4
  %1290 = load ptr, ptr %MEMORY, align 4
  %1291 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1292 = load i32, ptr %1291, align 8
  %1293 = add i32 %1292, -4
  %1294 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1295 = load i32, ptr %1294, align 8
  %1296 = add i32 %1293, %1295
  %1297 = call noundef ptr @__remill_write_memory_32(ptr noundef %1290, i32 noundef %1296, i32 noundef %1289) #3
  store i32 %1293, ptr %1291, align 8
  store ptr %1297, ptr %MEMORY, align 4
  br label %1298

1298:                                             ; preds = %1286
  %1299 = load i32, ptr %NEXT_PC, align 4
  store i32 %1299, ptr %PC, align 4
  %1300 = add i32 %1299, 1
  store i32 %1300, ptr %NEXT_PC, align 4
  %1301 = load i32, ptr %ESI, align 4
  %1302 = load ptr, ptr %MEMORY, align 4
  %1303 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1304 = load i32, ptr %1303, align 8
  %1305 = add i32 %1304, -4
  %1306 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1307 = load i32, ptr %1306, align 8
  %1308 = add i32 %1305, %1307
  %1309 = call noundef ptr @__remill_write_memory_32(ptr noundef %1302, i32 noundef %1308, i32 noundef %1301) #3
  store i32 %1305, ptr %1303, align 8
  store ptr %1309, ptr %MEMORY, align 4
  br label %1310

1310:                                             ; preds = %1298
  %1311 = load i32, ptr %NEXT_PC, align 4
  store i32 %1311, ptr %PC, align 4
  %1312 = add i32 %1311, 1
  store i32 %1312, ptr %NEXT_PC, align 4
  %1313 = load i32, ptr %EDI, align 4
  %1314 = load ptr, ptr %MEMORY, align 4
  %1315 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1316 = load i32, ptr %1315, align 8
  %1317 = add i32 %1316, -4
  %1318 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1319 = load i32, ptr %1318, align 8
  %1320 = add i32 %1317, %1319
  %1321 = call noundef ptr @__remill_write_memory_32(ptr noundef %1314, i32 noundef %1320, i32 noundef %1313) #3
  store i32 %1317, ptr %1315, align 8
  store ptr %1321, ptr %MEMORY, align 4
  br label %1322

1322:                                             ; preds = %1310
  %1323 = load i32, ptr %NEXT_PC, align 4
  store i32 %1323, ptr %PC, align 4
  %1324 = add i32 %1323, 5
  store i32 %1324, ptr %NEXT_PC, align 4
  %1325 = load i32, ptr %NEXT_PC, align 4
  %1326 = add i32 %1325, 7168
  %1327 = load i32, ptr %NEXT_PC, align 4
  %1328 = load ptr, ptr %MEMORY, align 4
  %1329 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1330 = load i32, ptr %1329, align 8
  %1331 = add i32 %1330, -4
  %1332 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1333 = load i32, ptr %1332, align 8
  %1334 = add i32 %1331, %1333
  %1335 = call noundef ptr @__remill_write_memory_32(ptr noundef %1328, i32 noundef %1334, i32 noundef %1327) #3
  store i32 %1331, ptr %1329, align 8
  %1336 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1326, ptr %1336, align 8
  store i32 %1326, ptr %NEXT_PC, align 4
  store i32 %1327, ptr %RETURN_PC, align 4
  store ptr %1335, ptr %MEMORY, align 4
  %1337 = load ptr, ptr %MEMORY, align 4
  %1338 = load i32, ptr %PC, align 4
  %1339 = call ptr @sub_41d920(ptr %state, i32 %1338, ptr %1337)
  %1340 = load i32, ptr %RETURN_PC, align 4
  store i32 %1340, ptr %NEXT_PC, align 4
  br label %1341

1341:                                             ; preds = %1322
  %1342 = load i32, ptr %NEXT_PC, align 4
  store i32 %1342, ptr %PC, align 4
  %1343 = add i32 %1342, 3
  store i32 %1343, ptr %NEXT_PC, align 4
  %1344 = load i32, ptr %EBP, align 4
  %1345 = load i32, ptr %SSBASE, align 4
  %1346 = add i32 %1344, 16
  %1347 = add i32 %1346, %1345
  %1348 = load ptr, ptr %MEMORY, align 4
  %1349 = call noundef i32 @__remill_read_memory_32(ptr noundef %1348, i32 noundef %1347) #3
  store i32 %1349, ptr %EAX, align 4
  store ptr %1348, ptr %MEMORY, align 4
  br label %1247

1350:                                             ; preds = %1247
  %1351 = load i32, ptr %NEXT_PC, align 4
  store i32 %1351, ptr %PC, align 4
  %1352 = add i32 %1351, 2
  store i32 %1352, ptr %NEXT_PC, align 4
  %1353 = load i32, ptr %NEXT_PC, align 4
  %1354 = add i32 %1353, 17
  %1355 = load i32, ptr %NEXT_PC, align 4
  %1356 = load ptr, ptr %MEMORY, align 4
  %1357 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1358 = load i8, ptr %1357, align 1
  %1359 = icmp ne i8 %1358, 0
  %1360 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1359) #4
  %1361 = zext i1 %1360 to i8
  store i8 %1361, ptr %BRANCH_TAKEN, align 1
  %1362 = select i1 %1360, i32 %1354, i32 %1355
  store i32 %1362, ptr %NEXT_PC, align 4
  store ptr %1356, ptr %MEMORY, align 4
  %1363 = load i8, ptr %BRANCH_TAKEN, align 1
  %1364 = icmp eq i8 %1363, 1
  br i1 %1364, label %1365, label %1389

1365:                                             ; preds = %1459, %1350
  %1366 = load i32, ptr %NEXT_PC, align 4
  store i32 %1366, ptr %PC, align 4
  %1367 = add i32 %1366, 2
  store i32 %1367, ptr %NEXT_PC, align 4
  %1368 = load i8, ptr %AL, align 1
  %1369 = zext i8 %1368 to i32
  %1370 = load ptr, ptr %MEMORY, align 4
  %1371 = and i32 16, %1369
  %1372 = trunc i32 %1371 to i8
  %1373 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1373, align 1
  %1374 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1372)
  %1375 = and i8 %1374, 1
  %1376 = xor i8 %1375, 1
  %1377 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1376, ptr %1377, align 1
  %1378 = icmp eq i8 %1372, 0
  %1379 = and i32 %1369, 255
  %1380 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1378, i32 noundef %1379, i32 noundef 16, i32 noundef %1371) #3
  %1381 = zext i1 %1380 to i8
  %1382 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1381, ptr %1382, align 1
  %1383 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %1379, i32 noundef 16, i32 noundef %1371) #3
  %1384 = zext i1 %1383 to i8
  %1385 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1384, ptr %1385, align 1
  %1386 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1386, align 1
  %1387 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1387, align 1
  %1388 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1388, ptr %1387, align 1
  store ptr %1370, ptr %MEMORY, align 4
  br label %1468

1389:                                             ; preds = %1350
  %1390 = load i32, ptr %NEXT_PC, align 4
  store i32 %1390, ptr %PC, align 4
  %1391 = add i32 %1390, 3
  store i32 %1391, ptr %NEXT_PC, align 4
  %1392 = load i32, ptr %EBX, align 4
  %1393 = load i32, ptr %DSBASE, align 4
  %1394 = add i32 %1392, 12
  %1395 = add i32 %1394, %1393
  %1396 = load ptr, ptr %MEMORY, align 4
  %1397 = call noundef i32 @__remill_read_memory_32(ptr noundef %1396, i32 noundef %1395) #3
  store i32 %1397, ptr %ECX, align 4
  store ptr %1396, ptr %MEMORY, align 4
  br label %1398

1398:                                             ; preds = %1389
  %1399 = load i32, ptr %NEXT_PC, align 4
  store i32 %1399, ptr %PC, align 4
  %1400 = add i32 %1399, 3
  store i32 %1400, ptr %NEXT_PC, align 4
  %1401 = load i32, ptr %EBP, align 4
  %1402 = sub i32 %1401, 44
  %1403 = load ptr, ptr %MEMORY, align 4
  store i32 %1402, ptr %EAX, align 4
  store ptr %1403, ptr %MEMORY, align 4
  br label %1404

1404:                                             ; preds = %1398
  %1405 = load i32, ptr %NEXT_PC, align 4
  store i32 %1405, ptr %PC, align 4
  %1406 = add i32 %1405, 1
  store i32 %1406, ptr %NEXT_PC, align 4
  %1407 = load i32, ptr %EAX, align 4
  %1408 = load ptr, ptr %MEMORY, align 4
  %1409 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1410 = load i32, ptr %1409, align 8
  %1411 = add i32 %1410, -4
  %1412 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1413 = load i32, ptr %1412, align 8
  %1414 = add i32 %1411, %1413
  %1415 = call noundef ptr @__remill_write_memory_32(ptr noundef %1408, i32 noundef %1414, i32 noundef %1407) #3
  store i32 %1411, ptr %1409, align 8
  store ptr %1415, ptr %MEMORY, align 4
  br label %1416

1416:                                             ; preds = %1404
  %1417 = load i32, ptr %NEXT_PC, align 4
  store i32 %1417, ptr %PC, align 4
  %1418 = add i32 %1417, 1
  store i32 %1418, ptr %NEXT_PC, align 4
  %1419 = load i32, ptr %ESI, align 4
  %1420 = load ptr, ptr %MEMORY, align 4
  %1421 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1422 = load i32, ptr %1421, align 8
  %1423 = add i32 %1422, -4
  %1424 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1425 = load i32, ptr %1424, align 8
  %1426 = add i32 %1423, %1425
  %1427 = call noundef ptr @__remill_write_memory_32(ptr noundef %1420, i32 noundef %1426, i32 noundef %1419) #3
  store i32 %1423, ptr %1421, align 8
  store ptr %1427, ptr %MEMORY, align 4
  br label %1428

1428:                                             ; preds = %1416
  %1429 = load i32, ptr %NEXT_PC, align 4
  store i32 %1429, ptr %PC, align 4
  %1430 = add i32 %1429, 1
  store i32 %1430, ptr %NEXT_PC, align 4
  %1431 = load i32, ptr %EDI, align 4
  %1432 = load ptr, ptr %MEMORY, align 4
  %1433 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1434 = load i32, ptr %1433, align 8
  %1435 = add i32 %1434, -4
  %1436 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1437 = load i32, ptr %1436, align 8
  %1438 = add i32 %1435, %1437
  %1439 = call noundef ptr @__remill_write_memory_32(ptr noundef %1432, i32 noundef %1438, i32 noundef %1431) #3
  store i32 %1435, ptr %1433, align 8
  store ptr %1439, ptr %MEMORY, align 4
  br label %1440

1440:                                             ; preds = %1428
  %1441 = load i32, ptr %NEXT_PC, align 4
  store i32 %1441, ptr %PC, align 4
  %1442 = add i32 %1441, 5
  store i32 %1442, ptr %NEXT_PC, align 4
  %1443 = load i32, ptr %NEXT_PC, align 4
  %1444 = add i32 %1443, 7147
  %1445 = load i32, ptr %NEXT_PC, align 4
  %1446 = load ptr, ptr %MEMORY, align 4
  %1447 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1448 = load i32, ptr %1447, align 8
  %1449 = add i32 %1448, -4
  %1450 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1451 = load i32, ptr %1450, align 8
  %1452 = add i32 %1449, %1451
  %1453 = call noundef ptr @__remill_write_memory_32(ptr noundef %1446, i32 noundef %1452, i32 noundef %1445) #3
  store i32 %1449, ptr %1447, align 8
  %1454 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1444, ptr %1454, align 8
  store i32 %1444, ptr %NEXT_PC, align 4
  store i32 %1445, ptr %RETURN_PC, align 4
  store ptr %1453, ptr %MEMORY, align 4
  %1455 = load ptr, ptr %MEMORY, align 4
  %1456 = load i32, ptr %PC, align 4
  %1457 = call ptr @sub_41d920(ptr %state, i32 %1456, ptr %1455)
  %1458 = load i32, ptr %RETURN_PC, align 4
  store i32 %1458, ptr %NEXT_PC, align 4
  br label %1459

1459:                                             ; preds = %1440
  %1460 = load i32, ptr %NEXT_PC, align 4
  store i32 %1460, ptr %PC, align 4
  %1461 = add i32 %1460, 3
  store i32 %1461, ptr %NEXT_PC, align 4
  %1462 = load i32, ptr %EBP, align 4
  %1463 = load i32, ptr %SSBASE, align 4
  %1464 = add i32 %1462, 16
  %1465 = add i32 %1464, %1463
  %1466 = load ptr, ptr %MEMORY, align 4
  %1467 = call noundef i32 @__remill_read_memory_32(ptr noundef %1466, i32 noundef %1465) #3
  store i32 %1467, ptr %EAX, align 4
  store ptr %1466, ptr %MEMORY, align 4
  br label %1365

1468:                                             ; preds = %1365
  %1469 = load i32, ptr %NEXT_PC, align 4
  store i32 %1469, ptr %PC, align 4
  %1470 = add i32 %1469, 2
  store i32 %1470, ptr %NEXT_PC, align 4
  %1471 = load i32, ptr %NEXT_PC, align 4
  %1472 = add i32 %1471, 17
  %1473 = load i32, ptr %NEXT_PC, align 4
  %1474 = load ptr, ptr %MEMORY, align 4
  %1475 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1476 = load i8, ptr %1475, align 1
  %1477 = icmp ne i8 %1476, 0
  %1478 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1477) #4
  %1479 = zext i1 %1478 to i8
  store i8 %1479, ptr %BRANCH_TAKEN, align 1
  %1480 = select i1 %1478, i32 %1472, i32 %1473
  store i32 %1480, ptr %NEXT_PC, align 4
  store ptr %1474, ptr %MEMORY, align 4
  %1481 = load i8, ptr %BRANCH_TAKEN, align 1
  %1482 = icmp eq i8 %1481, 1
  br i1 %1482, label %1483, label %1507

1483:                                             ; preds = %1577, %1468
  %1484 = load i32, ptr %NEXT_PC, align 4
  store i32 %1484, ptr %PC, align 4
  %1485 = add i32 %1484, 2
  store i32 %1485, ptr %NEXT_PC, align 4
  %1486 = load i8, ptr %AL, align 1
  %1487 = zext i8 %1486 to i32
  %1488 = load ptr, ptr %MEMORY, align 4
  %1489 = and i32 32, %1487
  %1490 = trunc i32 %1489 to i8
  %1491 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1491, align 1
  %1492 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1490)
  %1493 = and i8 %1492, 1
  %1494 = xor i8 %1493, 1
  %1495 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1494, ptr %1495, align 1
  %1496 = icmp eq i8 %1490, 0
  %1497 = and i32 %1487, 255
  %1498 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1496, i32 noundef %1497, i32 noundef 32, i32 noundef %1489) #3
  %1499 = zext i1 %1498 to i8
  %1500 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1499, ptr %1500, align 1
  %1501 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %1497, i32 noundef 32, i32 noundef %1489) #3
  %1502 = zext i1 %1501 to i8
  %1503 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1502, ptr %1503, align 1
  %1504 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1504, align 1
  %1505 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1505, align 1
  %1506 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1506, ptr %1505, align 1
  store ptr %1488, ptr %MEMORY, align 4
  br label %1586

1507:                                             ; preds = %1468
  %1508 = load i32, ptr %NEXT_PC, align 4
  store i32 %1508, ptr %PC, align 4
  %1509 = add i32 %1508, 3
  store i32 %1509, ptr %NEXT_PC, align 4
  %1510 = load i32, ptr %EBX, align 4
  %1511 = load i32, ptr %DSBASE, align 4
  %1512 = add i32 %1510, 16
  %1513 = add i32 %1512, %1511
  %1514 = load ptr, ptr %MEMORY, align 4
  %1515 = call noundef i32 @__remill_read_memory_32(ptr noundef %1514, i32 noundef %1513) #3
  store i32 %1515, ptr %ECX, align 4
  store ptr %1514, ptr %MEMORY, align 4
  br label %1516

1516:                                             ; preds = %1507
  %1517 = load i32, ptr %NEXT_PC, align 4
  store i32 %1517, ptr %PC, align 4
  %1518 = add i32 %1517, 3
  store i32 %1518, ptr %NEXT_PC, align 4
  %1519 = load i32, ptr %EBP, align 4
  %1520 = sub i32 %1519, 44
  %1521 = load ptr, ptr %MEMORY, align 4
  store i32 %1520, ptr %EAX, align 4
  store ptr %1521, ptr %MEMORY, align 4
  br label %1522

1522:                                             ; preds = %1516
  %1523 = load i32, ptr %NEXT_PC, align 4
  store i32 %1523, ptr %PC, align 4
  %1524 = add i32 %1523, 1
  store i32 %1524, ptr %NEXT_PC, align 4
  %1525 = load i32, ptr %EAX, align 4
  %1526 = load ptr, ptr %MEMORY, align 4
  %1527 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1528 = load i32, ptr %1527, align 8
  %1529 = add i32 %1528, -4
  %1530 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1531 = load i32, ptr %1530, align 8
  %1532 = add i32 %1529, %1531
  %1533 = call noundef ptr @__remill_write_memory_32(ptr noundef %1526, i32 noundef %1532, i32 noundef %1525) #3
  store i32 %1529, ptr %1527, align 8
  store ptr %1533, ptr %MEMORY, align 4
  br label %1534

1534:                                             ; preds = %1522
  %1535 = load i32, ptr %NEXT_PC, align 4
  store i32 %1535, ptr %PC, align 4
  %1536 = add i32 %1535, 1
  store i32 %1536, ptr %NEXT_PC, align 4
  %1537 = load i32, ptr %ESI, align 4
  %1538 = load ptr, ptr %MEMORY, align 4
  %1539 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1540 = load i32, ptr %1539, align 8
  %1541 = add i32 %1540, -4
  %1542 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1543 = load i32, ptr %1542, align 8
  %1544 = add i32 %1541, %1543
  %1545 = call noundef ptr @__remill_write_memory_32(ptr noundef %1538, i32 noundef %1544, i32 noundef %1537) #3
  store i32 %1541, ptr %1539, align 8
  store ptr %1545, ptr %MEMORY, align 4
  br label %1546

1546:                                             ; preds = %1534
  %1547 = load i32, ptr %NEXT_PC, align 4
  store i32 %1547, ptr %PC, align 4
  %1548 = add i32 %1547, 1
  store i32 %1548, ptr %NEXT_PC, align 4
  %1549 = load i32, ptr %EDI, align 4
  %1550 = load ptr, ptr %MEMORY, align 4
  %1551 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1552 = load i32, ptr %1551, align 8
  %1553 = add i32 %1552, -4
  %1554 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1555 = load i32, ptr %1554, align 8
  %1556 = add i32 %1553, %1555
  %1557 = call noundef ptr @__remill_write_memory_32(ptr noundef %1550, i32 noundef %1556, i32 noundef %1549) #3
  store i32 %1553, ptr %1551, align 8
  store ptr %1557, ptr %MEMORY, align 4
  br label %1558

1558:                                             ; preds = %1546
  %1559 = load i32, ptr %NEXT_PC, align 4
  store i32 %1559, ptr %PC, align 4
  %1560 = add i32 %1559, 5
  store i32 %1560, ptr %NEXT_PC, align 4
  %1561 = load i32, ptr %NEXT_PC, align 4
  %1562 = add i32 %1561, 7126
  %1563 = load i32, ptr %NEXT_PC, align 4
  %1564 = load ptr, ptr %MEMORY, align 4
  %1565 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1566 = load i32, ptr %1565, align 8
  %1567 = add i32 %1566, -4
  %1568 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1569 = load i32, ptr %1568, align 8
  %1570 = add i32 %1567, %1569
  %1571 = call noundef ptr @__remill_write_memory_32(ptr noundef %1564, i32 noundef %1570, i32 noundef %1563) #3
  store i32 %1567, ptr %1565, align 8
  %1572 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1562, ptr %1572, align 8
  store i32 %1562, ptr %NEXT_PC, align 4
  store i32 %1563, ptr %RETURN_PC, align 4
  store ptr %1571, ptr %MEMORY, align 4
  %1573 = load ptr, ptr %MEMORY, align 4
  %1574 = load i32, ptr %PC, align 4
  %1575 = call ptr @sub_41d920(ptr %state, i32 %1574, ptr %1573)
  %1576 = load i32, ptr %RETURN_PC, align 4
  store i32 %1576, ptr %NEXT_PC, align 4
  br label %1577

1577:                                             ; preds = %1558
  %1578 = load i32, ptr %NEXT_PC, align 4
  store i32 %1578, ptr %PC, align 4
  %1579 = add i32 %1578, 3
  store i32 %1579, ptr %NEXT_PC, align 4
  %1580 = load i32, ptr %EBP, align 4
  %1581 = load i32, ptr %SSBASE, align 4
  %1582 = add i32 %1580, 16
  %1583 = add i32 %1582, %1581
  %1584 = load ptr, ptr %MEMORY, align 4
  %1585 = call noundef i32 @__remill_read_memory_32(ptr noundef %1584, i32 noundef %1583) #3
  store i32 %1585, ptr %EAX, align 4
  store ptr %1584, ptr %MEMORY, align 4
  br label %1483

1586:                                             ; preds = %1483
  %1587 = load i32, ptr %NEXT_PC, align 4
  store i32 %1587, ptr %PC, align 4
  %1588 = add i32 %1587, 6
  store i32 %1588, ptr %NEXT_PC, align 4
  %1589 = load i32, ptr %NEXT_PC, align 4
  %1590 = add i32 %1589, 138
  %1591 = load i32, ptr %NEXT_PC, align 4
  %1592 = load ptr, ptr %MEMORY, align 4
  %1593 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1594 = load i8, ptr %1593, align 1
  %1595 = icmp ne i8 %1594, 0
  %1596 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1595) #4
  %1597 = zext i1 %1596 to i8
  store i8 %1597, ptr %BRANCH_TAKEN, align 1
  %1598 = select i1 %1596, i32 %1590, i32 %1591
  store i32 %1598, ptr %NEXT_PC, align 4
  store ptr %1592, ptr %MEMORY, align 4
  %1599 = load i8, ptr %BRANCH_TAKEN, align 1
  %1600 = icmp eq i8 %1599, 1
  br i1 %1600, label %1601, label %1613

1601:                                             ; preds = %2564, %1782, %1586
  %1602 = load i32, ptr %NEXT_PC, align 4
  store i32 %1602, ptr %PC, align 4
  %1603 = add i32 %1602, 5
  store i32 %1603, ptr %NEXT_PC, align 4
  %1604 = load i32, ptr %EBP, align 4
  %1605 = load i32, ptr %SSBASE, align 4
  %1606 = sub i32 %1604, 20
  %1607 = add i32 %1606, %1605
  %1608 = load ptr, ptr %MEMORY, align 4
  %1609 = call float @__remill_read_memory_f32(ptr noundef %1608, i32 noundef %1607) #3
  store float %1609, ptr %XMM3, align 1
  %1610 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float 0.000000e+00, ptr %1610, align 1
  %1611 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float 0.000000e+00, ptr %1611, align 1
  %1612 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float 0.000000e+00, ptr %1612, align 1
  store ptr %1608, ptr %MEMORY, align 4
  br label %2579

1613:                                             ; preds = %1586
  %1614 = load i32, ptr %NEXT_PC, align 4
  store i32 %1614, ptr %PC, align 4
  %1615 = add i32 %1614, 6
  store i32 %1615, ptr %NEXT_PC, align 4
  %1616 = load i32, ptr %DSBASE, align 4
  %1617 = add i32 13215224, %1616
  %1618 = load ptr, ptr %MEMORY, align 4
  %1619 = call noundef i32 @__remill_read_memory_32(ptr noundef %1618, i32 noundef %1617) #3
  store i32 %1619, ptr %ESI, align 4
  store ptr %1618, ptr %MEMORY, align 4
  br label %1620

1620:                                             ; preds = %1613
  %1621 = load i32, ptr %NEXT_PC, align 4
  store i32 %1621, ptr %PC, align 4
  %1622 = add i32 %1621, 2
  store i32 %1622, ptr %NEXT_PC, align 4
  %1623 = load i32, ptr %EDI, align 4
  %1624 = load i32, ptr %EDI, align 4
  %1625 = load ptr, ptr %MEMORY, align 4
  %1626 = xor i32 %1624, %1623
  store i32 %1626, ptr %EDI, align 4
  %1627 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1627, align 1
  %1628 = trunc i32 %1626 to i8
  %1629 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1628)
  %1630 = and i8 %1629, 1
  %1631 = xor i8 %1630, 1
  %1632 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1631, ptr %1632, align 1
  %1633 = icmp eq i32 %1623, %1624
  %1634 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1633, i32 noundef %1623, i32 noundef %1624, i32 noundef %1626) #3
  %1635 = zext i1 %1634 to i8
  %1636 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1635, ptr %1636, align 1
  %1637 = icmp slt i32 %1626, 0
  %1638 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1637, i32 noundef %1623, i32 noundef %1624, i32 noundef %1626) #3
  %1639 = zext i1 %1638 to i8
  %1640 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1639, ptr %1640, align 1
  %1641 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1641, align 1
  %1642 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1642, align 1
  %1643 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1643, ptr %1642, align 1
  store ptr %1625, ptr %MEMORY, align 4
  br label %1644

1644:                                             ; preds = %1620
  %1645 = load i32, ptr %NEXT_PC, align 4
  store i32 %1645, ptr %PC, align 4
  %1646 = add i32 %1645, 6
  store i32 %1646, ptr %NEXT_PC, align 4
  %1647 = load i32, ptr %ESI, align 4
  %1648 = load ptr, ptr %MEMORY, align 4
  %1649 = add i32 113320, %1647
  store i32 %1649, ptr %ESI, align 4
  %1650 = icmp ult i32 %1649, %1647
  %1651 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1650, i32 noundef %1647, i32 noundef 113320, i32 noundef %1649) #3
  %1652 = zext i1 %1651 to i8
  %1653 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1652, ptr %1653, align 1
  %1654 = trunc i32 %1649 to i8
  %1655 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1654)
  %1656 = and i8 %1655, 1
  %1657 = xor i8 %1656, 1
  %1658 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1657, ptr %1658, align 1
  %1659 = xor i32 %1649, %1647
  %1660 = xor i32 %1659, 113320
  %1661 = trunc i32 %1660 to i8
  %1662 = lshr i8 %1661, 4
  %1663 = and i8 %1662, 1
  %1664 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1663, ptr %1664, align 1
  %1665 = icmp eq i32 %1649, 0
  %1666 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1665, i32 noundef %1647, i32 noundef 113320, i32 noundef %1649) #3
  %1667 = zext i1 %1666 to i8
  %1668 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1667, ptr %1668, align 1
  %1669 = icmp slt i32 %1649, 0
  %1670 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1669, i32 noundef %1647, i32 noundef 113320, i32 noundef %1649) #3
  %1671 = zext i1 %1670 to i8
  %1672 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1671, ptr %1672, align 1
  %1673 = lshr i32 %1659, 31
  %1674 = xor i32 %1649, 113320
  %1675 = lshr i32 %1674, 31
  %1676 = add nuw nsw i32 %1673, %1675
  %1677 = icmp eq i32 %1676, 2
  %1678 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1677, i32 noundef %1647, i32 noundef 113320, i32 noundef %1649) #3
  %1679 = zext i1 %1678 to i8
  %1680 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1679, ptr %1680, align 1
  store ptr %1648, ptr %MEMORY, align 4
  br label %1681

1681:                                             ; preds = %1644
  %1682 = load i32, ptr %NEXT_PC, align 4
  store i32 %1682, ptr %PC, align 4
  %1683 = add i32 %1682, 3
  store i32 %1683, ptr %NEXT_PC, align 4
  %1684 = load i32, ptr %ESI, align 4
  %1685 = load i32, ptr %DSBASE, align 4
  %1686 = add i32 %1684, 4
  %1687 = add i32 %1686, %1685
  %1688 = load ptr, ptr %MEMORY, align 4
  %1689 = call noundef i32 @__remill_read_memory_32(ptr noundef %1688, i32 noundef %1687) #3
  store i32 %1689, ptr %EAX, align 4
  store ptr %1688, ptr %MEMORY, align 4
  br label %1690

1690:                                             ; preds = %1681
  %1691 = load i32, ptr %NEXT_PC, align 4
  store i32 %1691, ptr %PC, align 4
  %1692 = add i32 %1691, 2
  store i32 %1692, ptr %NEXT_PC, align 4
  %1693 = load i32, ptr %EAX, align 4
  %1694 = load i32, ptr %ESI, align 4
  %1695 = load i32, ptr %DSBASE, align 4
  %1696 = add i32 %1694, %1695
  %1697 = load ptr, ptr %MEMORY, align 4
  %1698 = call noundef i32 @__remill_read_memory_32(ptr noundef %1697, i32 noundef %1696) #3
  %1699 = sub i32 %1693, %1698
  store i32 %1699, ptr %EAX, align 4
  %1700 = icmp ult i32 %1693, %1698
  %1701 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1700, i32 noundef %1693, i32 noundef %1698, i32 noundef %1699) #3
  %1702 = zext i1 %1701 to i8
  %1703 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1702, ptr %1703, align 1
  %1704 = trunc i32 %1699 to i8
  %1705 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1704)
  %1706 = and i8 %1705, 1
  %1707 = xor i8 %1706, 1
  %1708 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1707, ptr %1708, align 1
  %1709 = xor i32 %1699, %1693
  %1710 = xor i32 %1709, %1698
  %1711 = trunc i32 %1710 to i8
  %1712 = lshr i8 %1711, 4
  %1713 = and i8 %1712, 1
  %1714 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1713, ptr %1714, align 1
  %1715 = icmp eq i32 %1693, %1698
  %1716 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1715, i32 noundef %1693, i32 noundef %1698, i32 noundef %1699) #3
  %1717 = zext i1 %1716 to i8
  %1718 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1717, ptr %1718, align 1
  %1719 = icmp slt i32 %1699, 0
  %1720 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1719, i32 noundef %1693, i32 noundef %1698, i32 noundef %1699) #3
  %1721 = zext i1 %1720 to i8
  %1722 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1721, ptr %1722, align 1
  %1723 = xor i32 %1698, %1693
  %1724 = lshr i32 %1723, 31
  %1725 = lshr i32 %1709, 31
  %1726 = add nuw nsw i32 %1725, %1724
  %1727 = icmp eq i32 %1726, 2
  %1728 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1727, i32 noundef %1693, i32 noundef %1698, i32 noundef %1699) #3
  %1729 = zext i1 %1728 to i8
  %1730 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1729, ptr %1730, align 1
  store ptr %1697, ptr %MEMORY, align 4
  br label %1731

1731:                                             ; preds = %1690
  %1732 = load i32, ptr %NEXT_PC, align 4
  store i32 %1732, ptr %PC, align 4
  %1733 = add i32 %1732, 3
  store i32 %1733, ptr %NEXT_PC, align 4
  %1734 = load i32, ptr %EAX, align 4
  %1735 = load ptr, ptr %MEMORY, align 4
  %1736 = ashr i32 %1734, 1
  %1737 = call zeroext i8 @__remill_undefined_8() #4
  %1738 = icmp ne i8 %1737, 0
  %1739 = zext i1 %1738 to i8
  %1740 = ashr i32 %1736, 1
  store i32 %1740, ptr %EAX, align 4
  %1741 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1742 = trunc i32 %1736 to i8
  %1743 = and i8 %1742, 1
  store i8 %1743, ptr %1741, align 1
  %1744 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1745 = trunc i32 %1740 to i8
  %1746 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1745)
  %1747 = and i8 %1746, 1
  %1748 = xor i8 %1747, 1
  store i8 %1748, ptr %1744, align 1
  %1749 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1750 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1750, ptr %1749, align 1
  %1751 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1752 = icmp eq i32 %1740, 0
  %1753 = zext i1 %1752 to i8
  store i8 %1753, ptr %1751, align 1
  %1754 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1755 = lshr i32 %1740, 31
  %1756 = trunc nuw nsw i32 %1755 to i8
  store i8 %1756, ptr %1754, align 1
  %1757 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1739, ptr %1757, align 1
  store ptr %1735, ptr %MEMORY, align 4
  br label %1758

1758:                                             ; preds = %1731
  %1759 = load i32, ptr %NEXT_PC, align 4
  store i32 %1759, ptr %PC, align 4
  %1760 = add i32 %1759, 2
  store i32 %1760, ptr %NEXT_PC, align 4
  %1761 = load i32, ptr %EAX, align 4
  %1762 = load i32, ptr %EAX, align 4
  %1763 = load ptr, ptr %MEMORY, align 4
  %1764 = and i32 %1762, %1761
  %1765 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1765, align 1
  %1766 = trunc i32 %1764 to i8
  %1767 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1766)
  %1768 = and i8 %1767, 1
  %1769 = xor i8 %1768, 1
  %1770 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1769, ptr %1770, align 1
  %1771 = icmp eq i32 %1764, 0
  %1772 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1771, i32 noundef %1761, i32 noundef %1762, i32 noundef %1764) #3
  %1773 = zext i1 %1772 to i8
  %1774 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1773, ptr %1774, align 1
  %1775 = icmp slt i32 %1764, 0
  %1776 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1775, i32 noundef %1761, i32 noundef %1762, i32 noundef %1764) #3
  %1777 = zext i1 %1776 to i8
  %1778 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1777, ptr %1778, align 1
  %1779 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1779, align 1
  %1780 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1780, align 1
  %1781 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1781, ptr %1780, align 1
  store ptr %1763, ptr %MEMORY, align 4
  br label %1782

1782:                                             ; preds = %1758
  %1783 = load i32, ptr %NEXT_PC, align 4
  store i32 %1783, ptr %PC, align 4
  %1784 = add i32 %1783, 2
  store i32 %1784, ptr %NEXT_PC, align 4
  %1785 = load i32, ptr %NEXT_PC, align 4
  %1786 = add i32 %1785, 112
  %1787 = load i32, ptr %NEXT_PC, align 4
  %1788 = load ptr, ptr %MEMORY, align 4
  %1789 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1790 = load i8, ptr %1789, align 1
  %1791 = icmp ne i8 %1790, 0
  %1792 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1791) #4
  %1793 = zext i1 %1792 to i8
  store i8 %1793, ptr %BRANCH_TAKEN, align 1
  %1794 = select i1 %1792, i32 %1786, i32 %1787
  store i32 %1794, ptr %NEXT_PC, align 4
  store ptr %1788, ptr %MEMORY, align 4
  %1795 = load i8, ptr %BRANCH_TAKEN, align 1
  %1796 = icmp eq i8 %1795, 1
  br i1 %1796, label %1601, label %1797

1797:                                             ; preds = %1782
  %1798 = load i32, ptr %NEXT_PC, align 4
  store i32 %1798, ptr %PC, align 4
  %1799 = add i32 %1798, 1
  store i32 %1799, ptr %NEXT_PC, align 4
  %1800 = load ptr, ptr %MEMORY, align 4
  store ptr %1800, ptr %MEMORY, align 4
  br label %1801

1801:                                             ; preds = %2564, %1797
  %1802 = load i32, ptr %NEXT_PC, align 4
  store i32 %1802, ptr %PC, align 4
  %1803 = add i32 %1802, 3
  store i32 %1803, ptr %NEXT_PC, align 4
  %1804 = load i32, ptr %ESI, align 4
  %1805 = load i32, ptr %DSBASE, align 4
  %1806 = add i32 %1804, 4
  %1807 = add i32 %1806, %1805
  %1808 = load ptr, ptr %MEMORY, align 4
  %1809 = call noundef i32 @__remill_read_memory_32(ptr noundef %1808, i32 noundef %1807) #3
  store i32 %1809, ptr %ECX, align 4
  store ptr %1808, ptr %MEMORY, align 4
  br label %1810

1810:                                             ; preds = %1801
  %1811 = load i32, ptr %NEXT_PC, align 4
  store i32 %1811, ptr %PC, align 4
  %1812 = add i32 %1811, 2
  store i32 %1812, ptr %NEXT_PC, align 4
  %1813 = load i32, ptr %ECX, align 4
  %1814 = load ptr, ptr %MEMORY, align 4
  store i32 %1813, ptr %EAX, align 4
  store ptr %1814, ptr %MEMORY, align 4
  br label %1815

1815:                                             ; preds = %1810
  %1816 = load i32, ptr %NEXT_PC, align 4
  store i32 %1816, ptr %PC, align 4
  %1817 = add i32 %1816, 2
  store i32 %1817, ptr %NEXT_PC, align 4
  %1818 = load i32, ptr %EAX, align 4
  %1819 = load i32, ptr %ESI, align 4
  %1820 = load i32, ptr %DSBASE, align 4
  %1821 = add i32 %1819, %1820
  %1822 = load ptr, ptr %MEMORY, align 4
  %1823 = call noundef i32 @__remill_read_memory_32(ptr noundef %1822, i32 noundef %1821) #3
  %1824 = sub i32 %1818, %1823
  store i32 %1824, ptr %EAX, align 4
  %1825 = icmp ult i32 %1818, %1823
  %1826 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1825, i32 noundef %1818, i32 noundef %1823, i32 noundef %1824) #3
  %1827 = zext i1 %1826 to i8
  %1828 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1827, ptr %1828, align 1
  %1829 = trunc i32 %1824 to i8
  %1830 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1829)
  %1831 = and i8 %1830, 1
  %1832 = xor i8 %1831, 1
  %1833 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1832, ptr %1833, align 1
  %1834 = xor i32 %1824, %1818
  %1835 = xor i32 %1834, %1823
  %1836 = trunc i32 %1835 to i8
  %1837 = lshr i8 %1836, 4
  %1838 = and i8 %1837, 1
  %1839 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1838, ptr %1839, align 1
  %1840 = icmp eq i32 %1818, %1823
  %1841 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1840, i32 noundef %1818, i32 noundef %1823, i32 noundef %1824) #3
  %1842 = zext i1 %1841 to i8
  %1843 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1842, ptr %1843, align 1
  %1844 = icmp slt i32 %1824, 0
  %1845 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1844, i32 noundef %1818, i32 noundef %1823, i32 noundef %1824) #3
  %1846 = zext i1 %1845 to i8
  %1847 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1846, ptr %1847, align 1
  %1848 = xor i32 %1823, %1818
  %1849 = lshr i32 %1848, 31
  %1850 = lshr i32 %1834, 31
  %1851 = add nuw nsw i32 %1850, %1849
  %1852 = icmp eq i32 %1851, 2
  %1853 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1852, i32 noundef %1818, i32 noundef %1823, i32 noundef %1824) #3
  %1854 = zext i1 %1853 to i8
  %1855 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1854, ptr %1855, align 1
  store ptr %1822, ptr %MEMORY, align 4
  br label %1856

1856:                                             ; preds = %1815
  %1857 = load i32, ptr %NEXT_PC, align 4
  store i32 %1857, ptr %PC, align 4
  %1858 = add i32 %1857, 3
  store i32 %1858, ptr %NEXT_PC, align 4
  %1859 = load i32, ptr %EAX, align 4
  %1860 = load ptr, ptr %MEMORY, align 4
  %1861 = ashr i32 %1859, 1
  %1862 = call zeroext i8 @__remill_undefined_8() #4
  %1863 = icmp ne i8 %1862, 0
  %1864 = zext i1 %1863 to i8
  %1865 = ashr i32 %1861, 1
  store i32 %1865, ptr %EAX, align 4
  %1866 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1867 = trunc i32 %1861 to i8
  %1868 = and i8 %1867, 1
  store i8 %1868, ptr %1866, align 1
  %1869 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1870 = trunc i32 %1865 to i8
  %1871 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1870)
  %1872 = and i8 %1871, 1
  %1873 = xor i8 %1872, 1
  store i8 %1873, ptr %1869, align 1
  %1874 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1875 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1875, ptr %1874, align 1
  %1876 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1877 = icmp eq i32 %1865, 0
  %1878 = zext i1 %1877 to i8
  store i8 %1878, ptr %1876, align 1
  %1879 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1880 = lshr i32 %1865, 31
  %1881 = trunc nuw nsw i32 %1880 to i8
  store i8 %1881, ptr %1879, align 1
  %1882 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1864, ptr %1882, align 1
  store ptr %1860, ptr %MEMORY, align 4
  br label %1883

1883:                                             ; preds = %1856
  %1884 = load i32, ptr %NEXT_PC, align 4
  store i32 %1884, ptr %PC, align 4
  %1885 = add i32 %1884, 2
  store i32 %1885, ptr %NEXT_PC, align 4
  %1886 = load i32, ptr %EAX, align 4
  %1887 = load i32, ptr %EAX, align 4
  %1888 = load ptr, ptr %MEMORY, align 4
  %1889 = and i32 %1887, %1886
  %1890 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1890, align 1
  %1891 = trunc i32 %1889 to i8
  %1892 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1891)
  %1893 = and i8 %1892, 1
  %1894 = xor i8 %1893, 1
  %1895 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1894, ptr %1895, align 1
  %1896 = icmp eq i32 %1889, 0
  %1897 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1896, i32 noundef %1886, i32 noundef %1887, i32 noundef %1889) #3
  %1898 = zext i1 %1897 to i8
  %1899 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1898, ptr %1899, align 1
  %1900 = icmp slt i32 %1889, 0
  %1901 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1900, i32 noundef %1886, i32 noundef %1887, i32 noundef %1889) #3
  %1902 = zext i1 %1901 to i8
  %1903 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1902, ptr %1903, align 1
  %1904 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1904, align 1
  %1905 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1905, align 1
  %1906 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1906, ptr %1905, align 1
  store ptr %1888, ptr %MEMORY, align 4
  br label %1907

1907:                                             ; preds = %1883
  %1908 = load i32, ptr %NEXT_PC, align 4
  store i32 %1908, ptr %PC, align 4
  %1909 = add i32 %1908, 2
  store i32 %1909, ptr %NEXT_PC, align 4
  %1910 = load i32, ptr %NEXT_PC, align 4
  %1911 = add i32 %1910, 18
  %1912 = load i32, ptr %NEXT_PC, align 4
  %1913 = load ptr, ptr %MEMORY, align 4
  %1914 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1915 = load i8, ptr %1914, align 1
  %1916 = icmp eq i8 %1915, 0
  %1917 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1916) #4
  %1918 = zext i1 %1917 to i8
  store i8 %1918, ptr %BRANCH_TAKEN, align 1
  %1919 = select i1 %1917, i32 %1911, i32 %1912
  store i32 %1919, ptr %NEXT_PC, align 4
  store ptr %1913, ptr %MEMORY, align 4
  %1920 = load i8, ptr %BRANCH_TAKEN, align 1
  %1921 = icmp eq i8 %1920, 1
  br i1 %1921, label %1922, label %1930

1922:                                             ; preds = %1980, %1907
  %1923 = load i32, ptr %NEXT_PC, align 4
  store i32 %1923, ptr %PC, align 4
  %1924 = add i32 %1923, 2
  store i32 %1924, ptr %NEXT_PC, align 4
  %1925 = load i32, ptr %ESI, align 4
  %1926 = load i32, ptr %DSBASE, align 4
  %1927 = add i32 %1925, %1926
  %1928 = load ptr, ptr %MEMORY, align 4
  %1929 = call noundef i32 @__remill_read_memory_32(ptr noundef %1928, i32 noundef %1927) #3
  store i32 %1929, ptr %EAX, align 4
  store ptr %1928, ptr %MEMORY, align 4
  br label %2017

1930:                                             ; preds = %1907
  %1931 = load i32, ptr %NEXT_PC, align 4
  store i32 %1931, ptr %PC, align 4
  %1932 = add i32 %1931, 5
  store i32 %1932, ptr %NEXT_PC, align 4
  %1933 = load ptr, ptr %MEMORY, align 4
  %1934 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1935 = load i32, ptr %1934, align 8
  %1936 = add i32 %1935, -4
  %1937 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1938 = load i32, ptr %1937, align 8
  %1939 = add i32 %1936, %1938
  %1940 = call noundef ptr @__remill_write_memory_32(ptr noundef %1933, i32 noundef %1939, i32 noundef 12202436) #3
  store i32 %1936, ptr %1934, align 8
  store ptr %1940, ptr %MEMORY, align 4
  br label %1941

1941:                                             ; preds = %1930
  %1942 = load i32, ptr %NEXT_PC, align 4
  store i32 %1942, ptr %PC, align 4
  %1943 = add i32 %1942, 2
  store i32 %1943, ptr %NEXT_PC, align 4
  %1944 = load ptr, ptr %MEMORY, align 4
  %1945 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1946 = load i32, ptr %1945, align 8
  %1947 = add i32 %1946, -4
  %1948 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1949 = load i32, ptr %1948, align 8
  %1950 = add i32 %1947, %1949
  %1951 = call noundef ptr @__remill_write_memory_32(ptr noundef %1944, i32 noundef %1950, i32 noundef 16) #3
  store i32 %1947, ptr %1945, align 8
  store ptr %1951, ptr %MEMORY, align 4
  br label %1952

1952:                                             ; preds = %1941
  %1953 = load i32, ptr %NEXT_PC, align 4
  store i32 %1953, ptr %PC, align 4
  %1954 = add i32 %1953, 5
  store i32 %1954, ptr %NEXT_PC, align 4
  %1955 = load i32, ptr %NEXT_PC, align 4
  %1956 = add i32 %1955, 6352534
  %1957 = load i32, ptr %NEXT_PC, align 4
  %1958 = load ptr, ptr %MEMORY, align 4
  %1959 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1960 = load i32, ptr %1959, align 8
  %1961 = add i32 %1960, -4
  %1962 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1963 = load i32, ptr %1962, align 8
  %1964 = add i32 %1961, %1963
  %1965 = call noundef ptr @__remill_write_memory_32(ptr noundef %1958, i32 noundef %1964, i32 noundef %1957) #3
  store i32 %1961, ptr %1959, align 8
  %1966 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1956, ptr %1966, align 8
  store i32 %1956, ptr %NEXT_PC, align 4
  store i32 %1957, ptr %RETURN_PC, align 4
  store ptr %1965, ptr %MEMORY, align 4
  %1967 = load ptr, ptr %MEMORY, align 4
  %1968 = load i32, ptr %PC, align 4
  %1969 = call ptr @sub_a2ac20(ptr %state, i32 %1968, ptr %1967)
  %1970 = load i32, ptr %RETURN_PC, align 4
  store i32 %1970, ptr %NEXT_PC, align 4
  br label %1971

1971:                                             ; preds = %1952
  %1972 = load i32, ptr %NEXT_PC, align 4
  store i32 %1972, ptr %PC, align 4
  %1973 = add i32 %1972, 3
  store i32 %1973, ptr %NEXT_PC, align 4
  %1974 = load i32, ptr %ESI, align 4
  %1975 = load i32, ptr %DSBASE, align 4
  %1976 = add i32 %1974, 4
  %1977 = add i32 %1976, %1975
  %1978 = load ptr, ptr %MEMORY, align 4
  %1979 = call noundef i32 @__remill_read_memory_32(ptr noundef %1978, i32 noundef %1977) #3
  store i32 %1979, ptr %ECX, align 4
  store ptr %1978, ptr %MEMORY, align 4
  br label %1980

1980:                                             ; preds = %1971
  %1981 = load i32, ptr %NEXT_PC, align 4
  store i32 %1981, ptr %PC, align 4
  %1982 = add i32 %1981, 3
  store i32 %1982, ptr %NEXT_PC, align 4
  %1983 = load i32, ptr %ESP, align 4
  %1984 = load ptr, ptr %MEMORY, align 4
  %1985 = add i32 8, %1983
  store i32 %1985, ptr %ESP, align 4
  %1986 = icmp ult i32 %1985, %1983
  %1987 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1986, i32 noundef %1983, i32 noundef 8, i32 noundef %1985) #3
  %1988 = zext i1 %1987 to i8
  %1989 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1988, ptr %1989, align 1
  %1990 = trunc i32 %1985 to i8
  %1991 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1990)
  %1992 = and i8 %1991, 1
  %1993 = xor i8 %1992, 1
  %1994 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1993, ptr %1994, align 1
  %1995 = xor i32 %1985, %1983
  %1996 = xor i32 %1995, 8
  %1997 = trunc i32 %1996 to i8
  %1998 = lshr i8 %1997, 4
  %1999 = and i8 %1998, 1
  %2000 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1999, ptr %2000, align 1
  %2001 = icmp eq i32 %1985, 0
  %2002 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2001, i32 noundef %1983, i32 noundef 8, i32 noundef %1985) #3
  %2003 = zext i1 %2002 to i8
  %2004 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2003, ptr %2004, align 1
  %2005 = icmp slt i32 %1985, 0
  %2006 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2005, i32 noundef %1983, i32 noundef 8, i32 noundef %1985) #3
  %2007 = zext i1 %2006 to i8
  %2008 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2007, ptr %2008, align 1
  %2009 = lshr i32 %1995, 31
  %2010 = xor i32 %1985, 8
  %2011 = lshr i32 %2010, 31
  %2012 = add nuw nsw i32 %2009, %2011
  %2013 = icmp eq i32 %2012, 2
  %2014 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2013, i32 noundef %1983, i32 noundef 8, i32 noundef %1985) #3
  %2015 = zext i1 %2014 to i8
  %2016 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2015, ptr %2016, align 1
  store ptr %1984, ptr %MEMORY, align 4
  br label %1922

2017:                                             ; preds = %1922
  %2018 = load i32, ptr %NEXT_PC, align 4
  store i32 %2018, ptr %PC, align 4
  %2019 = add i32 %2018, 2
  store i32 %2019, ptr %NEXT_PC, align 4
  %2020 = load i32, ptr %ECX, align 4
  %2021 = load i32, ptr %EAX, align 4
  %2022 = load ptr, ptr %MEMORY, align 4
  %2023 = sub i32 %2020, %2021
  store i32 %2023, ptr %ECX, align 4
  %2024 = icmp ult i32 %2020, %2021
  %2025 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2024, i32 noundef %2020, i32 noundef %2021, i32 noundef %2023) #3
  %2026 = zext i1 %2025 to i8
  %2027 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2026, ptr %2027, align 1
  %2028 = trunc i32 %2023 to i8
  %2029 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2028)
  %2030 = and i8 %2029, 1
  %2031 = xor i8 %2030, 1
  %2032 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2031, ptr %2032, align 1
  %2033 = xor i32 %2023, %2020
  %2034 = xor i32 %2033, %2021
  %2035 = trunc i32 %2034 to i8
  %2036 = lshr i8 %2035, 4
  %2037 = and i8 %2036, 1
  %2038 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2037, ptr %2038, align 1
  %2039 = icmp eq i32 %2020, %2021
  %2040 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2039, i32 noundef %2020, i32 noundef %2021, i32 noundef %2023) #3
  %2041 = zext i1 %2040 to i8
  %2042 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2041, ptr %2042, align 1
  %2043 = icmp slt i32 %2023, 0
  %2044 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2043, i32 noundef %2020, i32 noundef %2021, i32 noundef %2023) #3
  %2045 = zext i1 %2044 to i8
  %2046 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2045, ptr %2046, align 1
  %2047 = xor i32 %2021, %2020
  %2048 = lshr i32 %2047, 31
  %2049 = lshr i32 %2033, 31
  %2050 = add nuw nsw i32 %2049, %2048
  %2051 = icmp eq i32 %2050, 2
  %2052 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2051, i32 noundef %2020, i32 noundef %2021, i32 noundef %2023) #3
  %2053 = zext i1 %2052 to i8
  %2054 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2053, ptr %2054, align 1
  store ptr %2022, ptr %MEMORY, align 4
  br label %2055

2055:                                             ; preds = %2017
  %2056 = load i32, ptr %NEXT_PC, align 4
  store i32 %2056, ptr %PC, align 4
  %2057 = add i32 %2056, 3
  store i32 %2057, ptr %NEXT_PC, align 4
  %2058 = load i32, ptr %ECX, align 4
  %2059 = load ptr, ptr %MEMORY, align 4
  %2060 = ashr i32 %2058, 1
  %2061 = call zeroext i8 @__remill_undefined_8() #4
  %2062 = icmp ne i8 %2061, 0
  %2063 = zext i1 %2062 to i8
  %2064 = ashr i32 %2060, 1
  store i32 %2064, ptr %ECX, align 4
  %2065 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2066 = trunc i32 %2060 to i8
  %2067 = and i8 %2066, 1
  store i8 %2067, ptr %2065, align 1
  %2068 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %2069 = trunc i32 %2064 to i8
  %2070 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2069)
  %2071 = and i8 %2070, 1
  %2072 = xor i8 %2071, 1
  store i8 %2072, ptr %2068, align 1
  %2073 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %2074 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2074, ptr %2073, align 1
  %2075 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2076 = icmp eq i32 %2064, 0
  %2077 = zext i1 %2076 to i8
  store i8 %2077, ptr %2075, align 1
  %2078 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %2079 = lshr i32 %2064, 31
  %2080 = trunc nuw nsw i32 %2079 to i8
  store i8 %2080, ptr %2078, align 1
  %2081 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2063, ptr %2081, align 1
  store ptr %2059, ptr %MEMORY, align 4
  br label %2082

2082:                                             ; preds = %2055
  %2083 = load i32, ptr %NEXT_PC, align 4
  store i32 %2083, ptr %PC, align 4
  %2084 = add i32 %2083, 2
  store i32 %2084, ptr %NEXT_PC, align 4
  %2085 = load i32, ptr %EDI, align 4
  %2086 = load i32, ptr %ECX, align 4
  %2087 = load ptr, ptr %MEMORY, align 4
  %2088 = sub i32 %2085, %2086
  %2089 = icmp ult i32 %2085, %2086
  %2090 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2089, i32 noundef %2085, i32 noundef %2086, i32 noundef %2088) #3
  %2091 = zext i1 %2090 to i8
  %2092 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2091, ptr %2092, align 1
  %2093 = trunc i32 %2088 to i8
  %2094 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2093)
  %2095 = and i8 %2094, 1
  %2096 = xor i8 %2095, 1
  %2097 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2096, ptr %2097, align 1
  %2098 = xor i32 %2088, %2085
  %2099 = xor i32 %2098, %2086
  %2100 = trunc i32 %2099 to i8
  %2101 = lshr i8 %2100, 4
  %2102 = and i8 %2101, 1
  %2103 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2102, ptr %2103, align 1
  %2104 = icmp eq i32 %2085, %2086
  %2105 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2104, i32 noundef %2085, i32 noundef %2086, i32 noundef %2088) #3
  %2106 = zext i1 %2105 to i8
  %2107 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2106, ptr %2107, align 1
  %2108 = icmp slt i32 %2088, 0
  %2109 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2108, i32 noundef %2085, i32 noundef %2086, i32 noundef %2088) #3
  %2110 = zext i1 %2109 to i8
  %2111 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2110, ptr %2111, align 1
  %2112 = xor i32 %2086, %2085
  %2113 = lshr i32 %2112, 31
  %2114 = lshr i32 %2098, 31
  %2115 = add nuw nsw i32 %2114, %2113
  %2116 = icmp eq i32 %2115, 2
  %2117 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2116, i32 noundef %2085, i32 noundef %2086, i32 noundef %2088) #3
  %2118 = zext i1 %2117 to i8
  %2119 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2118, ptr %2119, align 1
  store ptr %2087, ptr %MEMORY, align 4
  br label %2120

2120:                                             ; preds = %2082
  %2121 = load i32, ptr %NEXT_PC, align 4
  store i32 %2121, ptr %PC, align 4
  %2122 = add i32 %2121, 2
  store i32 %2122, ptr %NEXT_PC, align 4
  %2123 = load i32, ptr %NEXT_PC, align 4
  %2124 = add i32 %2123, 3
  %2125 = load i32, ptr %NEXT_PC, align 4
  %2126 = load ptr, ptr %MEMORY, align 4
  %2127 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2128 = load i8, ptr %2127, align 1
  %2129 = icmp eq i8 %2128, 0
  %2130 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %2129) #4
  %2131 = zext i1 %2130 to i8
  store i8 %2131, ptr %BRANCH_TAKEN, align 1
  %2132 = select i1 %2130, i32 %2124, i32 %2125
  store i32 %2132, ptr %NEXT_PC, align 4
  store ptr %2126, ptr %MEMORY, align 4
  %2133 = load i8, ptr %BRANCH_TAKEN, align 1
  %2134 = icmp eq i8 %2133, 1
  br i1 %2134, label %2135, label %2144

2135:                                             ; preds = %2144, %2120
  %2136 = load i32, ptr %NEXT_PC, align 4
  store i32 %2136, ptr %PC, align 4
  %2137 = add i32 %2136, 3
  store i32 %2137, ptr %NEXT_PC, align 4
  %2138 = load i32, ptr %EBX, align 4
  %2139 = load i32, ptr %DSBASE, align 4
  %2140 = add i32 %2138, 124
  %2141 = add i32 %2140, %2139
  %2142 = load ptr, ptr %MEMORY, align 4
  %2143 = call noundef i32 @__remill_read_memory_32(ptr noundef %2142, i32 noundef %2141) #3
  store i32 %2143, ptr %ECX, align 4
  store ptr %2142, ptr %MEMORY, align 4
  br label %2152

2144:                                             ; preds = %2120
  %2145 = load i32, ptr %NEXT_PC, align 4
  store i32 %2145, ptr %PC, align 4
  %2146 = add i32 %2145, 3
  store i32 %2146, ptr %NEXT_PC, align 4
  %2147 = load i32, ptr %EAX, align 4
  %2148 = load i32, ptr %EDI, align 4
  %2149 = mul i32 %2148, 4
  %2150 = add i32 %2147, %2149
  %2151 = load ptr, ptr %MEMORY, align 4
  store i32 %2150, ptr %EAX, align 4
  store ptr %2151, ptr %MEMORY, align 4
  br label %2135

2152:                                             ; preds = %2135
  %2153 = load i32, ptr %NEXT_PC, align 4
  store i32 %2153, ptr %PC, align 4
  %2154 = add i32 %2153, 2
  store i32 %2154, ptr %NEXT_PC, align 4
  %2155 = load i32, ptr %EAX, align 4
  %2156 = load i32, ptr %DSBASE, align 4
  %2157 = add i32 %2155, %2156
  %2158 = load ptr, ptr %MEMORY, align 4
  %2159 = call noundef i32 @__remill_read_memory_32(ptr noundef %2158, i32 noundef %2157) #3
  store i32 %2159, ptr %ESI, align 4
  store ptr %2158, ptr %MEMORY, align 4
  br label %2160

2160:                                             ; preds = %2152
  %2161 = load i32, ptr %NEXT_PC, align 4
  store i32 %2161, ptr %PC, align 4
  %2162 = add i32 %2161, 3
  store i32 %2162, ptr %NEXT_PC, align 4
  %2163 = load i32, ptr %ECX, align 4
  %2164 = add i32 %2163, 1
  %2165 = load ptr, ptr %MEMORY, align 4
  store i32 %2164, ptr %EAX, align 4
  store ptr %2165, ptr %MEMORY, align 4
  br label %2166

2166:                                             ; preds = %2160
  %2167 = load i32, ptr %NEXT_PC, align 4
  store i32 %2167, ptr %PC, align 4
  %2168 = add i32 %2167, 3
  store i32 %2168, ptr %NEXT_PC, align 4
  %2169 = load i32, ptr %EAX, align 4
  %2170 = load i32, ptr %EBX, align 4
  %2171 = load i32, ptr %DSBASE, align 4
  %2172 = add i32 %2170, 120
  %2173 = add i32 %2172, %2171
  %2174 = load ptr, ptr %MEMORY, align 4
  %2175 = call noundef i32 @__remill_read_memory_32(ptr noundef %2174, i32 noundef %2173) #3
  %2176 = sub i32 %2169, %2175
  %2177 = icmp ult i32 %2169, %2175
  %2178 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2177, i32 noundef %2169, i32 noundef %2175, i32 noundef %2176) #3
  %2179 = zext i1 %2178 to i8
  %2180 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2179, ptr %2180, align 1
  %2181 = trunc i32 %2176 to i8
  %2182 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2181)
  %2183 = and i8 %2182, 1
  %2184 = xor i8 %2183, 1
  %2185 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2184, ptr %2185, align 1
  %2186 = xor i32 %2176, %2169
  %2187 = xor i32 %2186, %2175
  %2188 = trunc i32 %2187 to i8
  %2189 = lshr i8 %2188, 4
  %2190 = and i8 %2189, 1
  %2191 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2190, ptr %2191, align 1
  %2192 = icmp eq i32 %2169, %2175
  %2193 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2192, i32 noundef %2169, i32 noundef %2175, i32 noundef %2176) #3
  %2194 = zext i1 %2193 to i8
  %2195 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2194, ptr %2195, align 1
  %2196 = icmp slt i32 %2176, 0
  %2197 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2196, i32 noundef %2169, i32 noundef %2175, i32 noundef %2176) #3
  %2198 = zext i1 %2197 to i8
  %2199 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2198, ptr %2199, align 1
  %2200 = xor i32 %2175, %2169
  %2201 = lshr i32 %2200, 31
  %2202 = lshr i32 %2186, 31
  %2203 = add nuw nsw i32 %2202, %2201
  %2204 = icmp eq i32 %2203, 2
  %2205 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2204, i32 noundef %2169, i32 noundef %2175, i32 noundef %2176) #3
  %2206 = zext i1 %2205 to i8
  %2207 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2206, ptr %2207, align 1
  store ptr %2174, ptr %MEMORY, align 4
  br label %2208

2208:                                             ; preds = %2166
  %2209 = load i32, ptr %NEXT_PC, align 4
  store i32 %2209, ptr %PC, align 4
  %2210 = add i32 %2209, 2
  store i32 %2210, ptr %NEXT_PC, align 4
  %2211 = load i32, ptr %NEXT_PC, align 4
  %2212 = add i32 %2211, 18
  %2213 = load i32, ptr %NEXT_PC, align 4
  %2214 = load ptr, ptr %MEMORY, align 4
  %2215 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2216 = load i8, ptr %2215, align 1
  %2217 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2218 = load i8, ptr %2217, align 1
  %2219 = or i8 %2218, %2216
  %2220 = icmp ne i8 %2219, 0
  %2221 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2220) #4
  %2222 = zext i1 %2221 to i8
  store i8 %2222, ptr %BRANCH_TAKEN, align 1
  %2223 = select i1 %2221, i32 %2212, i32 %2213
  store i32 %2223, ptr %NEXT_PC, align 4
  store ptr %2214, ptr %MEMORY, align 4
  %2224 = load i8, ptr %BRANCH_TAKEN, align 1
  %2225 = icmp eq i8 %2224, 1
  br i1 %2225, label %2226, label %2235

2226:                                             ; preds = %2285, %2208
  %2227 = load i32, ptr %NEXT_PC, align 4
  store i32 %2227, ptr %PC, align 4
  %2228 = add i32 %2227, 3
  store i32 %2228, ptr %NEXT_PC, align 4
  %2229 = load i32, ptr %EBX, align 4
  %2230 = load i32, ptr %DSBASE, align 4
  %2231 = add i32 %2229, 116
  %2232 = add i32 %2231, %2230
  %2233 = load ptr, ptr %MEMORY, align 4
  %2234 = call noundef i32 @__remill_read_memory_32(ptr noundef %2233, i32 noundef %2232) #3
  store i32 %2234, ptr %EAX, align 4
  store ptr %2233, ptr %MEMORY, align 4
  br label %2322

2235:                                             ; preds = %2208
  %2236 = load i32, ptr %NEXT_PC, align 4
  store i32 %2236, ptr %PC, align 4
  %2237 = add i32 %2236, 5
  store i32 %2237, ptr %NEXT_PC, align 4
  %2238 = load ptr, ptr %MEMORY, align 4
  %2239 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2240 = load i32, ptr %2239, align 8
  %2241 = add i32 %2240, -4
  %2242 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2243 = load i32, ptr %2242, align 8
  %2244 = add i32 %2241, %2243
  %2245 = call noundef ptr @__remill_write_memory_32(ptr noundef %2238, i32 noundef %2244, i32 noundef 11790320) #3
  store i32 %2241, ptr %2239, align 8
  store ptr %2245, ptr %MEMORY, align 4
  br label %2246

2246:                                             ; preds = %2235
  %2247 = load i32, ptr %NEXT_PC, align 4
  store i32 %2247, ptr %PC, align 4
  %2248 = add i32 %2247, 2
  store i32 %2248, ptr %NEXT_PC, align 4
  %2249 = load ptr, ptr %MEMORY, align 4
  %2250 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2251 = load i32, ptr %2250, align 8
  %2252 = add i32 %2251, -4
  %2253 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2254 = load i32, ptr %2253, align 8
  %2255 = add i32 %2252, %2254
  %2256 = call noundef ptr @__remill_write_memory_32(ptr noundef %2249, i32 noundef %2255, i32 noundef 16) #3
  store i32 %2252, ptr %2250, align 8
  store ptr %2256, ptr %MEMORY, align 4
  br label %2257

2257:                                             ; preds = %2246
  %2258 = load i32, ptr %NEXT_PC, align 4
  store i32 %2258, ptr %PC, align 4
  %2259 = add i32 %2258, 5
  store i32 %2259, ptr %NEXT_PC, align 4
  %2260 = load i32, ptr %NEXT_PC, align 4
  %2261 = add i32 %2260, 6352489
  %2262 = load i32, ptr %NEXT_PC, align 4
  %2263 = load ptr, ptr %MEMORY, align 4
  %2264 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2265 = load i32, ptr %2264, align 8
  %2266 = add i32 %2265, -4
  %2267 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2268 = load i32, ptr %2267, align 8
  %2269 = add i32 %2266, %2268
  %2270 = call noundef ptr @__remill_write_memory_32(ptr noundef %2263, i32 noundef %2269, i32 noundef %2262) #3
  store i32 %2266, ptr %2264, align 8
  %2271 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2261, ptr %2271, align 8
  store i32 %2261, ptr %NEXT_PC, align 4
  store i32 %2262, ptr %RETURN_PC, align 4
  store ptr %2270, ptr %MEMORY, align 4
  %2272 = load ptr, ptr %MEMORY, align 4
  %2273 = load i32, ptr %PC, align 4
  %2274 = call ptr @sub_a2ac20(ptr %state, i32 %2273, ptr %2272)
  %2275 = load i32, ptr %RETURN_PC, align 4
  store i32 %2275, ptr %NEXT_PC, align 4
  br label %2276

2276:                                             ; preds = %2257
  %2277 = load i32, ptr %NEXT_PC, align 4
  store i32 %2277, ptr %PC, align 4
  %2278 = add i32 %2277, 3
  store i32 %2278, ptr %NEXT_PC, align 4
  %2279 = load i32, ptr %EBX, align 4
  %2280 = load i32, ptr %DSBASE, align 4
  %2281 = add i32 %2279, 124
  %2282 = add i32 %2281, %2280
  %2283 = load ptr, ptr %MEMORY, align 4
  %2284 = call noundef i32 @__remill_read_memory_32(ptr noundef %2283, i32 noundef %2282) #3
  store i32 %2284, ptr %ECX, align 4
  store ptr %2283, ptr %MEMORY, align 4
  br label %2285

2285:                                             ; preds = %2276
  %2286 = load i32, ptr %NEXT_PC, align 4
  store i32 %2286, ptr %PC, align 4
  %2287 = add i32 %2286, 3
  store i32 %2287, ptr %NEXT_PC, align 4
  %2288 = load i32, ptr %ESP, align 4
  %2289 = load ptr, ptr %MEMORY, align 4
  %2290 = add i32 8, %2288
  store i32 %2290, ptr %ESP, align 4
  %2291 = icmp ult i32 %2290, %2288
  %2292 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2291, i32 noundef %2288, i32 noundef 8, i32 noundef %2290) #3
  %2293 = zext i1 %2292 to i8
  %2294 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2293, ptr %2294, align 1
  %2295 = trunc i32 %2290 to i8
  %2296 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2295)
  %2297 = and i8 %2296, 1
  %2298 = xor i8 %2297, 1
  %2299 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2298, ptr %2299, align 1
  %2300 = xor i32 %2290, %2288
  %2301 = xor i32 %2300, 8
  %2302 = trunc i32 %2301 to i8
  %2303 = lshr i8 %2302, 4
  %2304 = and i8 %2303, 1
  %2305 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2304, ptr %2305, align 1
  %2306 = icmp eq i32 %2290, 0
  %2307 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2306, i32 noundef %2288, i32 noundef 8, i32 noundef %2290) #3
  %2308 = zext i1 %2307 to i8
  %2309 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2308, ptr %2309, align 1
  %2310 = icmp slt i32 %2290, 0
  %2311 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2310, i32 noundef %2288, i32 noundef 8, i32 noundef %2290) #3
  %2312 = zext i1 %2311 to i8
  %2313 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2312, ptr %2313, align 1
  %2314 = lshr i32 %2300, 31
  %2315 = xor i32 %2290, 8
  %2316 = lshr i32 %2315, 31
  %2317 = add nuw nsw i32 %2314, %2316
  %2318 = icmp eq i32 %2317, 2
  %2319 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2318, i32 noundef %2288, i32 noundef 8, i32 noundef %2290) #3
  %2320 = zext i1 %2319 to i8
  %2321 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2320, ptr %2321, align 1
  store ptr %2289, ptr %MEMORY, align 4
  br label %2226

2322:                                             ; preds = %2226
  %2323 = load i32, ptr %NEXT_PC, align 4
  store i32 %2323, ptr %PC, align 4
  %2324 = add i32 %2323, 1
  store i32 %2324, ptr %NEXT_PC, align 4
  %2325 = load i32, ptr %EDI, align 4
  %2326 = load ptr, ptr %MEMORY, align 4
  %2327 = add i32 %2325, 1
  store i32 %2327, ptr %EDI, align 4
  %2328 = trunc i32 %2327 to i8
  %2329 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2328)
  %2330 = and i8 %2329, 1
  %2331 = xor i8 %2330, 1
  %2332 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2331, ptr %2332, align 1
  %2333 = xor i32 %2327, %2325
  %2334 = trunc i32 %2333 to i8
  %2335 = lshr i8 %2334, 4
  %2336 = and i8 %2335, 1
  %2337 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2336, ptr %2337, align 1
  %2338 = icmp eq i32 %2327, 0
  %2339 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2338, i32 noundef %2325, i32 noundef 1, i32 noundef %2327) #3
  %2340 = zext i1 %2339 to i8
  %2341 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2340, ptr %2341, align 1
  %2342 = icmp slt i32 %2327, 0
  %2343 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2342, i32 noundef %2325, i32 noundef 1, i32 noundef %2327) #3
  %2344 = zext i1 %2343 to i8
  %2345 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2344, ptr %2345, align 1
  %2346 = lshr i32 %2333, 31
  %2347 = lshr i32 %2327, 31
  %2348 = add nuw nsw i32 %2346, %2347
  %2349 = icmp eq i32 %2348, 2
  %2350 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2349, i32 noundef %2325, i32 noundef 1, i32 noundef %2327) #3
  %2351 = zext i1 %2350 to i8
  %2352 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2351, ptr %2352, align 1
  store ptr %2326, ptr %MEMORY, align 4
  br label %2353

2353:                                             ; preds = %2322
  %2354 = load i32, ptr %NEXT_PC, align 4
  store i32 %2354, ptr %PC, align 4
  %2355 = add i32 %2354, 3
  store i32 %2355, ptr %NEXT_PC, align 4
  %2356 = load i32, ptr %EAX, align 4
  %2357 = load i32, ptr %ECX, align 4
  %2358 = load i32, ptr %DSBASE, align 4
  %2359 = mul i32 %2357, 4
  %2360 = add i32 %2356, %2359
  %2361 = add i32 %2360, %2358
  %2362 = load i32, ptr %ESI, align 4
  %2363 = load ptr, ptr %MEMORY, align 4
  %2364 = call noundef ptr @__remill_write_memory_32(ptr noundef %2363, i32 noundef %2361, i32 noundef %2362) #3
  store ptr %2364, ptr %MEMORY, align 4
  br label %2365

2365:                                             ; preds = %2353
  %2366 = load i32, ptr %NEXT_PC, align 4
  store i32 %2366, ptr %PC, align 4
  %2367 = add i32 %2366, 6
  store i32 %2367, ptr %NEXT_PC, align 4
  %2368 = load i32, ptr %DSBASE, align 4
  %2369 = add i32 13215224, %2368
  %2370 = load ptr, ptr %MEMORY, align 4
  %2371 = call noundef i32 @__remill_read_memory_32(ptr noundef %2370, i32 noundef %2369) #3
  store i32 %2371, ptr %ESI, align 4
  store ptr %2370, ptr %MEMORY, align 4
  br label %2372

2372:                                             ; preds = %2365
  %2373 = load i32, ptr %NEXT_PC, align 4
  store i32 %2373, ptr %PC, align 4
  %2374 = add i32 %2373, 3
  store i32 %2374, ptr %NEXT_PC, align 4
  %2375 = load i32, ptr %EBX, align 4
  %2376 = load i32, ptr %DSBASE, align 4
  %2377 = add i32 %2375, 124
  %2378 = add i32 %2377, %2376
  %2379 = load i32, ptr %EBX, align 4
  %2380 = load i32, ptr %DSBASE, align 4
  %2381 = add i32 %2379, 124
  %2382 = add i32 %2381, %2380
  %2383 = load ptr, ptr %MEMORY, align 4
  %2384 = call noundef i32 @__remill_read_memory_32(ptr noundef %2383, i32 noundef %2382) #3
  %2385 = add i32 %2384, 1
  %2386 = call noundef ptr @__remill_write_memory_32(ptr noundef %2383, i32 noundef %2378, i32 noundef %2385) #3
  %2387 = trunc i32 %2385 to i8
  %2388 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2387)
  %2389 = and i8 %2388, 1
  %2390 = xor i8 %2389, 1
  %2391 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2390, ptr %2391, align 1
  %2392 = xor i32 %2385, %2384
  %2393 = trunc i32 %2392 to i8
  %2394 = lshr i8 %2393, 4
  %2395 = and i8 %2394, 1
  %2396 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2395, ptr %2396, align 1
  %2397 = icmp eq i32 %2385, 0
  %2398 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2397, i32 noundef %2384, i32 noundef 1, i32 noundef %2385) #3
  %2399 = zext i1 %2398 to i8
  %2400 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2399, ptr %2400, align 1
  %2401 = icmp slt i32 %2385, 0
  %2402 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2401, i32 noundef %2384, i32 noundef 1, i32 noundef %2385) #3
  %2403 = zext i1 %2402 to i8
  %2404 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2403, ptr %2404, align 1
  %2405 = lshr i32 %2392, 31
  %2406 = lshr i32 %2385, 31
  %2407 = add nuw nsw i32 %2405, %2406
  %2408 = icmp eq i32 %2407, 2
  %2409 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2408, i32 noundef %2384, i32 noundef 1, i32 noundef %2385) #3
  %2410 = zext i1 %2409 to i8
  %2411 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2410, ptr %2411, align 1
  store ptr %2386, ptr %MEMORY, align 4
  br label %2412

2412:                                             ; preds = %2372
  %2413 = load i32, ptr %NEXT_PC, align 4
  store i32 %2413, ptr %PC, align 4
  %2414 = add i32 %2413, 6
  store i32 %2414, ptr %NEXT_PC, align 4
  %2415 = load i32, ptr %ESI, align 4
  %2416 = load ptr, ptr %MEMORY, align 4
  %2417 = add i32 113320, %2415
  store i32 %2417, ptr %ESI, align 4
  %2418 = icmp ult i32 %2417, %2415
  %2419 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2418, i32 noundef %2415, i32 noundef 113320, i32 noundef %2417) #3
  %2420 = zext i1 %2419 to i8
  %2421 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2420, ptr %2421, align 1
  %2422 = trunc i32 %2417 to i8
  %2423 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2422)
  %2424 = and i8 %2423, 1
  %2425 = xor i8 %2424, 1
  %2426 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2425, ptr %2426, align 1
  %2427 = xor i32 %2417, %2415
  %2428 = xor i32 %2427, 113320
  %2429 = trunc i32 %2428 to i8
  %2430 = lshr i8 %2429, 4
  %2431 = and i8 %2430, 1
  %2432 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2431, ptr %2432, align 1
  %2433 = icmp eq i32 %2417, 0
  %2434 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2433, i32 noundef %2415, i32 noundef 113320, i32 noundef %2417) #3
  %2435 = zext i1 %2434 to i8
  %2436 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2435, ptr %2436, align 1
  %2437 = icmp slt i32 %2417, 0
  %2438 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2437, i32 noundef %2415, i32 noundef 113320, i32 noundef %2417) #3
  %2439 = zext i1 %2438 to i8
  %2440 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2439, ptr %2440, align 1
  %2441 = lshr i32 %2427, 31
  %2442 = xor i32 %2417, 113320
  %2443 = lshr i32 %2442, 31
  %2444 = add nuw nsw i32 %2441, %2443
  %2445 = icmp eq i32 %2444, 2
  %2446 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2445, i32 noundef %2415, i32 noundef 113320, i32 noundef %2417) #3
  %2447 = zext i1 %2446 to i8
  %2448 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2447, ptr %2448, align 1
  store ptr %2416, ptr %MEMORY, align 4
  br label %2449

2449:                                             ; preds = %2412
  %2450 = load i32, ptr %NEXT_PC, align 4
  store i32 %2450, ptr %PC, align 4
  %2451 = add i32 %2450, 3
  store i32 %2451, ptr %NEXT_PC, align 4
  %2452 = load i32, ptr %ESI, align 4
  %2453 = load i32, ptr %DSBASE, align 4
  %2454 = add i32 %2452, 4
  %2455 = add i32 %2454, %2453
  %2456 = load ptr, ptr %MEMORY, align 4
  %2457 = call noundef i32 @__remill_read_memory_32(ptr noundef %2456, i32 noundef %2455) #3
  store i32 %2457, ptr %EAX, align 4
  store ptr %2456, ptr %MEMORY, align 4
  br label %2458

2458:                                             ; preds = %2449
  %2459 = load i32, ptr %NEXT_PC, align 4
  store i32 %2459, ptr %PC, align 4
  %2460 = add i32 %2459, 2
  store i32 %2460, ptr %NEXT_PC, align 4
  %2461 = load i32, ptr %EAX, align 4
  %2462 = load i32, ptr %ESI, align 4
  %2463 = load i32, ptr %DSBASE, align 4
  %2464 = add i32 %2462, %2463
  %2465 = load ptr, ptr %MEMORY, align 4
  %2466 = call noundef i32 @__remill_read_memory_32(ptr noundef %2465, i32 noundef %2464) #3
  %2467 = sub i32 %2461, %2466
  store i32 %2467, ptr %EAX, align 4
  %2468 = icmp ult i32 %2461, %2466
  %2469 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2468, i32 noundef %2461, i32 noundef %2466, i32 noundef %2467) #3
  %2470 = zext i1 %2469 to i8
  %2471 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2470, ptr %2471, align 1
  %2472 = trunc i32 %2467 to i8
  %2473 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2472)
  %2474 = and i8 %2473, 1
  %2475 = xor i8 %2474, 1
  %2476 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2475, ptr %2476, align 1
  %2477 = xor i32 %2467, %2461
  %2478 = xor i32 %2477, %2466
  %2479 = trunc i32 %2478 to i8
  %2480 = lshr i8 %2479, 4
  %2481 = and i8 %2480, 1
  %2482 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2481, ptr %2482, align 1
  %2483 = icmp eq i32 %2461, %2466
  %2484 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2483, i32 noundef %2461, i32 noundef %2466, i32 noundef %2467) #3
  %2485 = zext i1 %2484 to i8
  %2486 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2485, ptr %2486, align 1
  %2487 = icmp slt i32 %2467, 0
  %2488 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2487, i32 noundef %2461, i32 noundef %2466, i32 noundef %2467) #3
  %2489 = zext i1 %2488 to i8
  %2490 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2489, ptr %2490, align 1
  %2491 = xor i32 %2466, %2461
  %2492 = lshr i32 %2491, 31
  %2493 = lshr i32 %2477, 31
  %2494 = add nuw nsw i32 %2493, %2492
  %2495 = icmp eq i32 %2494, 2
  %2496 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2495, i32 noundef %2461, i32 noundef %2466, i32 noundef %2467) #3
  %2497 = zext i1 %2496 to i8
  %2498 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2497, ptr %2498, align 1
  store ptr %2465, ptr %MEMORY, align 4
  br label %2499

2499:                                             ; preds = %2458
  %2500 = load i32, ptr %NEXT_PC, align 4
  store i32 %2500, ptr %PC, align 4
  %2501 = add i32 %2500, 3
  store i32 %2501, ptr %NEXT_PC, align 4
  %2502 = load i32, ptr %EAX, align 4
  %2503 = load ptr, ptr %MEMORY, align 4
  %2504 = ashr i32 %2502, 1
  %2505 = call zeroext i8 @__remill_undefined_8() #4
  %2506 = icmp ne i8 %2505, 0
  %2507 = zext i1 %2506 to i8
  %2508 = ashr i32 %2504, 1
  store i32 %2508, ptr %EAX, align 4
  %2509 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2510 = trunc i32 %2504 to i8
  %2511 = and i8 %2510, 1
  store i8 %2511, ptr %2509, align 1
  %2512 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %2513 = trunc i32 %2508 to i8
  %2514 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2513)
  %2515 = and i8 %2514, 1
  %2516 = xor i8 %2515, 1
  store i8 %2516, ptr %2512, align 1
  %2517 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %2518 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2518, ptr %2517, align 1
  %2519 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2520 = icmp eq i32 %2508, 0
  %2521 = zext i1 %2520 to i8
  store i8 %2521, ptr %2519, align 1
  %2522 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %2523 = lshr i32 %2508, 31
  %2524 = trunc nuw nsw i32 %2523 to i8
  store i8 %2524, ptr %2522, align 1
  %2525 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2507, ptr %2525, align 1
  store ptr %2503, ptr %MEMORY, align 4
  br label %2526

2526:                                             ; preds = %2499
  %2527 = load i32, ptr %NEXT_PC, align 4
  store i32 %2527, ptr %PC, align 4
  %2528 = add i32 %2527, 2
  store i32 %2528, ptr %NEXT_PC, align 4
  %2529 = load i32, ptr %EDI, align 4
  %2530 = load i32, ptr %EAX, align 4
  %2531 = load ptr, ptr %MEMORY, align 4
  %2532 = sub i32 %2529, %2530
  %2533 = icmp ult i32 %2529, %2530
  %2534 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2533, i32 noundef %2529, i32 noundef %2530, i32 noundef %2532) #3
  %2535 = zext i1 %2534 to i8
  %2536 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2535, ptr %2536, align 1
  %2537 = trunc i32 %2532 to i8
  %2538 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2537)
  %2539 = and i8 %2538, 1
  %2540 = xor i8 %2539, 1
  %2541 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2540, ptr %2541, align 1
  %2542 = xor i32 %2532, %2529
  %2543 = xor i32 %2542, %2530
  %2544 = trunc i32 %2543 to i8
  %2545 = lshr i8 %2544, 4
  %2546 = and i8 %2545, 1
  %2547 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2546, ptr %2547, align 1
  %2548 = icmp eq i32 %2529, %2530
  %2549 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2548, i32 noundef %2529, i32 noundef %2530, i32 noundef %2532) #3
  %2550 = zext i1 %2549 to i8
  %2551 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2550, ptr %2551, align 1
  %2552 = icmp slt i32 %2532, 0
  %2553 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2552, i32 noundef %2529, i32 noundef %2530, i32 noundef %2532) #3
  %2554 = zext i1 %2553 to i8
  %2555 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2554, ptr %2555, align 1
  %2556 = xor i32 %2530, %2529
  %2557 = lshr i32 %2556, 31
  %2558 = lshr i32 %2542, 31
  %2559 = add nuw nsw i32 %2558, %2557
  %2560 = icmp eq i32 %2559, 2
  %2561 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2560, i32 noundef %2529, i32 noundef %2530, i32 noundef %2532) #3
  %2562 = zext i1 %2561 to i8
  %2563 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2562, ptr %2563, align 1
  store ptr %2531, ptr %MEMORY, align 4
  br label %2564

2564:                                             ; preds = %2526
  %2565 = load i32, ptr %NEXT_PC, align 4
  store i32 %2565, ptr %PC, align 4
  %2566 = add i32 %2565, 2
  store i32 %2566, ptr %NEXT_PC, align 4
  %2567 = load i32, ptr %NEXT_PC, align 4
  %2568 = sub i32 %2567, 111
  %2569 = load i32, ptr %NEXT_PC, align 4
  %2570 = load ptr, ptr %MEMORY, align 4
  %2571 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2572 = load i8, ptr %2571, align 1
  %2573 = icmp ne i8 %2572, 0
  %2574 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %2573) #4
  %2575 = zext i1 %2574 to i8
  store i8 %2575, ptr %BRANCH_TAKEN, align 1
  %2576 = select i1 %2574, i32 %2568, i32 %2569
  store i32 %2576, ptr %NEXT_PC, align 4
  store ptr %2570, ptr %MEMORY, align 4
  %2577 = load i8, ptr %BRANCH_TAKEN, align 1
  %2578 = icmp eq i8 %2577, 1
  br i1 %2578, label %1801, label %1601

2579:                                             ; preds = %1601
  %2580 = load i32, ptr %NEXT_PC, align 4
  store i32 %2580, ptr %PC, align 4
  %2581 = add i32 %2580, 2
  store i32 %2581, ptr %NEXT_PC, align 4
  %2582 = load i32, ptr %ESI, align 4
  %2583 = load i32, ptr %ESI, align 4
  %2584 = load ptr, ptr %MEMORY, align 4
  %2585 = xor i32 %2583, %2582
  store i32 %2585, ptr %ESI, align 4
  %2586 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2586, align 1
  %2587 = trunc i32 %2585 to i8
  %2588 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2587)
  %2589 = and i8 %2588, 1
  %2590 = xor i8 %2589, 1
  %2591 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2590, ptr %2591, align 1
  %2592 = icmp eq i32 %2582, %2583
  %2593 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2592, i32 noundef %2582, i32 noundef %2583, i32 noundef %2585) #3
  %2594 = zext i1 %2593 to i8
  %2595 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2594, ptr %2595, align 1
  %2596 = icmp slt i32 %2585, 0
  %2597 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2596, i32 noundef %2582, i32 noundef %2583, i32 noundef %2585) #3
  %2598 = zext i1 %2597 to i8
  %2599 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2598, ptr %2599, align 1
  %2600 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2600, align 1
  %2601 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2601, align 1
  %2602 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2602, ptr %2601, align 1
  store ptr %2584, ptr %MEMORY, align 4
  br label %2603

2603:                                             ; preds = %2579
  %2604 = load i32, ptr %NEXT_PC, align 4
  store i32 %2604, ptr %PC, align 4
  %2605 = add i32 %2604, 2
  store i32 %2605, ptr %NEXT_PC, align 4
  %2606 = load i32, ptr %EDI, align 4
  %2607 = load i32, ptr %EDI, align 4
  %2608 = load ptr, ptr %MEMORY, align 4
  %2609 = xor i32 %2607, %2606
  store i32 %2609, ptr %EDI, align 4
  %2610 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2610, align 1
  %2611 = trunc i32 %2609 to i8
  %2612 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2611)
  %2613 = and i8 %2612, 1
  %2614 = xor i8 %2613, 1
  %2615 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2614, ptr %2615, align 1
  %2616 = icmp eq i32 %2606, %2607
  %2617 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2616, i32 noundef %2606, i32 noundef %2607, i32 noundef %2609) #3
  %2618 = zext i1 %2617 to i8
  %2619 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2618, ptr %2619, align 1
  %2620 = icmp slt i32 %2609, 0
  %2621 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2620, i32 noundef %2606, i32 noundef %2607, i32 noundef %2609) #3
  %2622 = zext i1 %2621 to i8
  %2623 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2622, ptr %2623, align 1
  %2624 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2624, align 1
  %2625 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2625, align 1
  %2626 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2626, ptr %2625, align 1
  store ptr %2608, ptr %MEMORY, align 4
  br label %2627

2627:                                             ; preds = %2603
  %2628 = load i32, ptr %NEXT_PC, align 4
  store i32 %2628, ptr %PC, align 4
  %2629 = add i32 %2628, 3
  store i32 %2629, ptr %NEXT_PC, align 4
  %2630 = load i32, ptr %EBX, align 4
  %2631 = load i32, ptr %DSBASE, align 4
  %2632 = add i32 %2630, 124
  %2633 = add i32 %2632, %2631
  %2634 = load i32, ptr %ESI, align 4
  %2635 = load ptr, ptr %MEMORY, align 4
  %2636 = call noundef i32 @__remill_read_memory_32(ptr noundef %2635, i32 noundef %2633) #3
  %2637 = sub i32 %2636, %2634
  %2638 = icmp ult i32 %2636, %2634
  %2639 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2638, i32 noundef %2636, i32 noundef %2634, i32 noundef %2637) #3
  %2640 = zext i1 %2639 to i8
  %2641 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2640, ptr %2641, align 1
  %2642 = trunc i32 %2637 to i8
  %2643 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2642)
  %2644 = and i8 %2643, 1
  %2645 = xor i8 %2644, 1
  %2646 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2645, ptr %2646, align 1
  %2647 = xor i32 %2637, %2636
  %2648 = xor i32 %2647, %2634
  %2649 = trunc i32 %2648 to i8
  %2650 = lshr i8 %2649, 4
  %2651 = and i8 %2650, 1
  %2652 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2651, ptr %2652, align 1
  %2653 = icmp eq i32 %2636, %2634
  %2654 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2653, i32 noundef %2636, i32 noundef %2634, i32 noundef %2637) #3
  %2655 = zext i1 %2654 to i8
  %2656 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2655, ptr %2656, align 1
  %2657 = icmp slt i32 %2637, 0
  %2658 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2657, i32 noundef %2636, i32 noundef %2634, i32 noundef %2637) #3
  %2659 = zext i1 %2658 to i8
  %2660 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2659, ptr %2660, align 1
  %2661 = xor i32 %2636, %2634
  %2662 = lshr i32 %2661, 31
  %2663 = lshr i32 %2647, 31
  %2664 = add nuw nsw i32 %2663, %2662
  %2665 = icmp eq i32 %2664, 2
  %2666 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2665, i32 noundef %2636, i32 noundef %2634, i32 noundef %2637) #3
  %2667 = zext i1 %2666 to i8
  %2668 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2667, ptr %2668, align 1
  store ptr %2635, ptr %MEMORY, align 4
  br label %2669

2669:                                             ; preds = %2627
  %2670 = load i32, ptr %NEXT_PC, align 4
  store i32 %2670, ptr %PC, align 4
  %2671 = add i32 %2670, 2
  store i32 %2671, ptr %NEXT_PC, align 4
  %2672 = load i32, ptr %NEXT_PC, align 4
  %2673 = add i32 %2672, 100
  %2674 = load i32, ptr %NEXT_PC, align 4
  %2675 = load ptr, ptr %MEMORY, align 4
  %2676 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %2677 = load i8, ptr %2676, align 1
  %2678 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2679 = load i8, ptr %2678, align 1
  %2680 = or i8 %2679, %2677
  %2681 = icmp ne i8 %2680, 0
  %2682 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %2681) #4
  %2683 = zext i1 %2682 to i8
  store i8 %2683, ptr %BRANCH_TAKEN, align 1
  %2684 = select i1 %2682, i32 %2673, i32 %2674
  store i32 %2684, ptr %NEXT_PC, align 4
  store ptr %2675, ptr %MEMORY, align 4
  %2685 = load i8, ptr %BRANCH_TAKEN, align 1
  %2686 = icmp eq i8 %2685, 1
  br i1 %2686, label %2687, label %2714

2687:                                             ; preds = %3183, %2669
  %2688 = load i32, ptr %NEXT_PC, align 4
  store i32 %2688, ptr %PC, align 4
  %2689 = add i32 %2688, 4
  store i32 %2689, ptr %NEXT_PC, align 4
  %2690 = load i32, ptr %EBP, align 4
  %2691 = load i32, ptr %SSBASE, align 4
  %2692 = add i32 %2690, 16
  %2693 = add i32 %2692, %2691
  %2694 = load ptr, ptr %MEMORY, align 4
  %2695 = call noundef zeroext i8 @__remill_read_memory_8(ptr noundef %2694, i32 noundef %2693) #3
  %2696 = and i8 %2695, 64
  %2697 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2697, align 1
  %2698 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2696)
  %2699 = and i8 %2698, 1
  %2700 = xor i8 %2699, 1
  %2701 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2700, ptr %2701, align 1
  %2702 = zext i8 %2696 to i32
  %2703 = icmp eq i8 %2696, 0
  %2704 = zext i8 %2695 to i32
  %2705 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2703, i32 noundef %2704, i32 noundef 64, i32 noundef %2702) #3
  %2706 = zext i1 %2705 to i8
  %2707 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2706, ptr %2707, align 1
  %2708 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %2704, i32 noundef 64, i32 noundef %2702) #3
  %2709 = zext i1 %2708 to i8
  %2710 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2709, ptr %2710, align 1
  %2711 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2711, align 1
  %2712 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2712, align 1
  %2713 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2713, ptr %2712, align 1
  store ptr %2694, ptr %MEMORY, align 4
  br label %3198

2714:                                             ; preds = %2669
  %2715 = load i32, ptr %NEXT_PC, align 4
  store i32 %2715, ptr %PC, align 4
  %2716 = add i32 %2715, 3
  store i32 %2716, ptr %NEXT_PC, align 4
  %2717 = load i32, ptr %EAX, align 4
  %2718 = load i32, ptr %DSBASE, align 4
  %2719 = add i32 %2717, %2718
  %2720 = load ptr, ptr %MEMORY, align 4
  store ptr %2720, ptr %MEMORY, align 4
  br label %2721

2721:                                             ; preds = %3183, %2714
  %2722 = load i32, ptr %NEXT_PC, align 4
  store i32 %2722, ptr %PC, align 4
  %2723 = add i32 %2722, 3
  store i32 %2723, ptr %NEXT_PC, align 4
  %2724 = load i32, ptr %EBX, align 4
  %2725 = load i32, ptr %DSBASE, align 4
  %2726 = add i32 %2724, 116
  %2727 = add i32 %2726, %2725
  %2728 = load ptr, ptr %MEMORY, align 4
  %2729 = call noundef i32 @__remill_read_memory_32(ptr noundef %2728, i32 noundef %2727) #3
  store i32 %2729, ptr %EAX, align 4
  store ptr %2728, ptr %MEMORY, align 4
  br label %2730

2730:                                             ; preds = %2721
  %2731 = load i32, ptr %NEXT_PC, align 4
  store i32 %2731, ptr %PC, align 4
  %2732 = add i32 %2731, 3
  store i32 %2732, ptr %NEXT_PC, align 4
  %2733 = load ptr, ptr %MEMORY, align 4
  %2734 = load float, ptr %XMM3, align 1
  %2735 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %2736 = load float, ptr %2735, align 1
  %2737 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %2738 = load float, ptr %2737, align 1
  %2739 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %2740 = load float, ptr %2739, align 1
  store float %2734, ptr %XMM2, align 1
  %2741 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %2736, ptr %2741, align 1
  %2742 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %2738, ptr %2742, align 1
  %2743 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %2740, ptr %2743, align 1
  store ptr %2733, ptr %MEMORY, align 4
  br label %2744

2744:                                             ; preds = %2730
  %2745 = load i32, ptr %NEXT_PC, align 4
  store i32 %2745, ptr %PC, align 4
  %2746 = add i32 %2745, 3
  store i32 %2746, ptr %NEXT_PC, align 4
  %2747 = load i32, ptr %EAX, align 4
  %2748 = load i32, ptr %EDI, align 4
  %2749 = load i32, ptr %DSBASE, align 4
  %2750 = mul i32 %2748, 4
  %2751 = add i32 %2747, %2750
  %2752 = add i32 %2751, %2749
  %2753 = load ptr, ptr %MEMORY, align 4
  %2754 = call noundef i32 @__remill_read_memory_32(ptr noundef %2753, i32 noundef %2752) #3
  store i32 %2754, ptr %EDX, align 4
  store ptr %2753, ptr %MEMORY, align 4
  br label %2755

2755:                                             ; preds = %2744
  %2756 = load i32, ptr %NEXT_PC, align 4
  store i32 %2756, ptr %PC, align 4
  %2757 = add i32 %2756, 2
  store i32 %2757, ptr %NEXT_PC, align 4
  %2758 = load i32, ptr %EAX, align 4
  %2759 = load i32, ptr %EAX, align 4
  %2760 = load ptr, ptr %MEMORY, align 4
  %2761 = xor i32 %2759, %2758
  store i32 %2761, ptr %EAX, align 4
  %2762 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2762, align 1
  %2763 = trunc i32 %2761 to i8
  %2764 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2763)
  %2765 = and i8 %2764, 1
  %2766 = xor i8 %2765, 1
  %2767 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2766, ptr %2767, align 1
  %2768 = icmp eq i32 %2758, %2759
  %2769 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2768, i32 noundef %2758, i32 noundef %2759, i32 noundef %2761) #3
  %2770 = zext i1 %2769 to i8
  %2771 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2770, ptr %2771, align 1
  %2772 = icmp slt i32 %2761, 0
  %2773 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2772, i32 noundef %2758, i32 noundef %2759, i32 noundef %2761) #3
  %2774 = zext i1 %2773 to i8
  %2775 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2774, ptr %2775, align 1
  %2776 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2776, align 1
  %2777 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2777, align 1
  %2778 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2778, ptr %2777, align 1
  store ptr %2760, ptr %MEMORY, align 4
  br label %2779

2779:                                             ; preds = %2755
  %2780 = load i32, ptr %NEXT_PC, align 4
  store i32 %2780, ptr %PC, align 4
  %2781 = add i32 %2780, 6
  store i32 %2781, ptr %NEXT_PC, align 4
  %2782 = load i32, ptr %EDX, align 4
  %2783 = load i32, ptr %DSBASE, align 4
  %2784 = add i32 %2782, 364
  %2785 = add i32 %2784, %2783
  %2786 = load ptr, ptr %MEMORY, align 4
  %2787 = call noundef i32 @__remill_read_memory_32(ptr noundef %2786, i32 noundef %2785) #3
  store i32 %2787, ptr %ECX, align 4
  store ptr %2786, ptr %MEMORY, align 4
  br label %2788

2788:                                             ; preds = %2779
  %2789 = load i32, ptr %NEXT_PC, align 4
  store i32 %2789, ptr %PC, align 4
  %2790 = add i32 %2789, 8
  store i32 %2790, ptr %NEXT_PC, align 4
  %2791 = load i32, ptr %EDX, align 4
  %2792 = load i32, ptr %DSBASE, align 4
  %2793 = add i32 %2791, 880
  %2794 = add i32 %2793, %2792
  %2795 = load ptr, ptr %MEMORY, align 4
  %2796 = load float, ptr %XMM2, align 1
  %2797 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %2798 = load float, ptr %2797, align 1
  %2799 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %2800 = load float, ptr %2799, align 1
  %2801 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %2802 = load float, ptr %2801, align 1
  %2803 = call float @__remill_read_memory_f32(ptr noundef %2795, i32 noundef %2794) #3
  %2804 = fadd float %2796, %2803
  store float %2804, ptr %XMM2, align 1
  %2805 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %2798, ptr %2805, align 1
  %2806 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %2800, ptr %2806, align 1
  %2807 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %2802, ptr %2807, align 1
  store ptr %2795, ptr %MEMORY, align 4
  br label %2808

2808:                                             ; preds = %2788
  %2809 = load i32, ptr %NEXT_PC, align 4
  store i32 %2809, ptr %PC, align 4
  %2810 = add i32 %2809, 6
  store i32 %2810, ptr %NEXT_PC, align 4
  %2811 = load i32, ptr %ECX, align 4
  %2812 = load ptr, ptr %MEMORY, align 4
  %2813 = and i32 16384, %2811
  store i32 %2813, ptr %ECX, align 4
  %2814 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2814, align 1
  %2815 = trunc i32 %2813 to i8
  %2816 = and i8 %2815, 1
  %2817 = xor i8 %2816, 1
  %2818 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2817, ptr %2818, align 1
  %2819 = icmp eq i32 %2813, 0
  %2820 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2819, i32 noundef %2811, i32 noundef 16384, i32 noundef %2813) #3
  %2821 = zext i1 %2820 to i8
  %2822 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2821, ptr %2822, align 1
  %2823 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %2811, i32 noundef 16384, i32 noundef %2813) #3
  %2824 = zext i1 %2823 to i8
  %2825 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2824, ptr %2825, align 1
  %2826 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2826, align 1
  %2827 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2827, align 1
  store ptr %2812, ptr %MEMORY, align 4
  br label %2828

2828:                                             ; preds = %2808
  %2829 = load i32, ptr %NEXT_PC, align 4
  store i32 %2829, ptr %PC, align 4
  %2830 = add i32 %2829, 2
  store i32 %2830, ptr %NEXT_PC, align 4
  %2831 = load i32, ptr %EAX, align 4
  %2832 = load i32, ptr %ECX, align 4
  %2833 = load ptr, ptr %MEMORY, align 4
  %2834 = or i32 %2832, %2831
  store i32 %2834, ptr %EAX, align 4
  %2835 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2835, align 1
  %2836 = trunc i32 %2834 to i8
  %2837 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2836)
  %2838 = and i8 %2837, 1
  %2839 = xor i8 %2838, 1
  %2840 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2839, ptr %2840, align 1
  %2841 = icmp eq i32 %2834, 0
  %2842 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2841, i32 noundef %2831, i32 noundef %2832, i32 noundef %2834) #3
  %2843 = zext i1 %2842 to i8
  %2844 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2843, ptr %2844, align 1
  %2845 = icmp slt i32 %2834, 0
  %2846 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2845, i32 noundef %2831, i32 noundef %2832, i32 noundef %2834) #3
  %2847 = zext i1 %2846 to i8
  %2848 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2847, ptr %2848, align 1
  %2849 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2849, align 1
  %2850 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2850, align 1
  %2851 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2851, ptr %2850, align 1
  store ptr %2833, ptr %MEMORY, align 4
  br label %2852

2852:                                             ; preds = %2828
  %2853 = load i32, ptr %NEXT_PC, align 4
  store i32 %2853, ptr %PC, align 4
  %2854 = add i32 %2853, 2
  store i32 %2854, ptr %NEXT_PC, align 4
  %2855 = load i32, ptr %NEXT_PC, align 4
  %2856 = add i32 %2855, 56
  %2857 = load i32, ptr %NEXT_PC, align 4
  %2858 = load ptr, ptr %MEMORY, align 4
  %2859 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2860 = load i8, ptr %2859, align 1
  %2861 = icmp eq i8 %2860, 0
  %2862 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %2861) #4
  %2863 = zext i1 %2862 to i8
  store i8 %2863, ptr %BRANCH_TAKEN, align 1
  %2864 = select i1 %2862, i32 %2856, i32 %2857
  store i32 %2864, ptr %NEXT_PC, align 4
  store ptr %2858, ptr %MEMORY, align 4
  %2865 = load i8, ptr %BRANCH_TAKEN, align 1
  %2866 = icmp eq i8 %2865, 1
  br i1 %2866, label %2867, label %2898

2867:                                             ; preds = %3110, %3071, %2852
  %2868 = load i32, ptr %NEXT_PC, align 4
  store i32 %2868, ptr %PC, align 4
  %2869 = add i32 %2868, 1
  store i32 %2869, ptr %NEXT_PC, align 4
  %2870 = load i32, ptr %EDI, align 4
  %2871 = load ptr, ptr %MEMORY, align 4
  %2872 = add i32 %2870, 1
  store i32 %2872, ptr %EDI, align 4
  %2873 = trunc i32 %2872 to i8
  %2874 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2873)
  %2875 = and i8 %2874, 1
  %2876 = xor i8 %2875, 1
  %2877 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2876, ptr %2877, align 1
  %2878 = xor i32 %2872, %2870
  %2879 = trunc i32 %2878 to i8
  %2880 = lshr i8 %2879, 4
  %2881 = and i8 %2880, 1
  %2882 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2881, ptr %2882, align 1
  %2883 = icmp eq i32 %2872, 0
  %2884 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2883, i32 noundef %2870, i32 noundef 1, i32 noundef %2872) #3
  %2885 = zext i1 %2884 to i8
  %2886 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2885, ptr %2886, align 1
  %2887 = icmp slt i32 %2872, 0
  %2888 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2887, i32 noundef %2870, i32 noundef 1, i32 noundef %2872) #3
  %2889 = zext i1 %2888 to i8
  %2890 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2889, ptr %2890, align 1
  %2891 = lshr i32 %2878, 31
  %2892 = lshr i32 %2872, 31
  %2893 = add nuw nsw i32 %2891, %2892
  %2894 = icmp eq i32 %2893, 2
  %2895 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2894, i32 noundef %2870, i32 noundef 1, i32 noundef %2872) #3
  %2896 = zext i1 %2895 to i8
  %2897 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2896, ptr %2897, align 1
  store ptr %2871, ptr %MEMORY, align 4
  br label %3141

2898:                                             ; preds = %2852
  %2899 = load i32, ptr %NEXT_PC, align 4
  store i32 %2899, ptr %PC, align 4
  %2900 = add i32 %2899, 3
  store i32 %2900, ptr %NEXT_PC, align 4
  %2901 = load i32, ptr %EBP, align 4
  %2902 = load i32, ptr %SSBASE, align 4
  %2903 = add i32 %2901, 12
  %2904 = add i32 %2903, %2902
  %2905 = load ptr, ptr %MEMORY, align 4
  %2906 = call noundef i32 @__remill_read_memory_32(ptr noundef %2905, i32 noundef %2904) #3
  store i32 %2906, ptr %EAX, align 4
  store ptr %2905, ptr %MEMORY, align 4
  br label %2907

2907:                                             ; preds = %2898
  %2908 = load i32, ptr %NEXT_PC, align 4
  store i32 %2908, ptr %PC, align 4
  %2909 = add i32 %2908, 8
  store i32 %2909, ptr %NEXT_PC, align 4
  %2910 = load i32, ptr %EDX, align 4
  %2911 = load i32, ptr %DSBASE, align 4
  %2912 = add i32 %2910, 828
  %2913 = add i32 %2912, %2911
  %2914 = load ptr, ptr %MEMORY, align 4
  %2915 = call float @__remill_read_memory_f32(ptr noundef %2914, i32 noundef %2913) #3
  store float %2915, ptr %XMM0, align 1
  %2916 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %2916, align 1
  %2917 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %2917, align 1
  %2918 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %2918, align 1
  store ptr %2914, ptr %MEMORY, align 4
  br label %2919

2919:                                             ; preds = %2907
  %2920 = load i32, ptr %NEXT_PC, align 4
  store i32 %2920, ptr %PC, align 4
  %2921 = add i32 %2920, 8
  store i32 %2921, ptr %NEXT_PC, align 4
  %2922 = load i32, ptr %EDX, align 4
  %2923 = load i32, ptr %DSBASE, align 4
  %2924 = add i32 %2922, 832
  %2925 = add i32 %2924, %2923
  %2926 = load ptr, ptr %MEMORY, align 4
  %2927 = call float @__remill_read_memory_f32(ptr noundef %2926, i32 noundef %2925) #3
  store float %2927, ptr %XMM1, align 1
  %2928 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %2928, align 1
  %2929 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %2929, align 1
  %2930 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %2930, align 1
  store ptr %2926, ptr %MEMORY, align 4
  br label %2931

2931:                                             ; preds = %2919
  %2932 = load i32, ptr %NEXT_PC, align 4
  store i32 %2932, ptr %PC, align 4
  %2933 = add i32 %2932, 4
  store i32 %2933, ptr %NEXT_PC, align 4
  %2934 = load ptr, ptr %MEMORY, align 4
  %2935 = load float, ptr %XMM2, align 1
  %2936 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %2937 = load float, ptr %2936, align 1
  %2938 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %2939 = load float, ptr %2938, align 1
  %2940 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %2941 = load float, ptr %2940, align 1
  %2942 = load float, ptr %XMM2, align 1
  %2943 = fmul float %2935, %2942
  store float %2943, ptr %XMM2, align 1
  %2944 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %2937, ptr %2944, align 1
  %2945 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %2939, ptr %2945, align 1
  %2946 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %2941, ptr %2946, align 1
  store ptr %2934, ptr %MEMORY, align 4
  br label %2947

2947:                                             ; preds = %2931
  %2948 = load i32, ptr %NEXT_PC, align 4
  store i32 %2948, ptr %PC, align 4
  %2949 = add i32 %2948, 5
  store i32 %2949, ptr %NEXT_PC, align 4
  %2950 = load i32, ptr %EAX, align 4
  %2951 = load i32, ptr %DSBASE, align 4
  %2952 = add i32 %2950, 4
  %2953 = add i32 %2952, %2951
  %2954 = load ptr, ptr %MEMORY, align 4
  %2955 = load float, ptr %XMM1, align 1
  %2956 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2957 = load float, ptr %2956, align 1
  %2958 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2959 = load float, ptr %2958, align 1
  %2960 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2961 = load float, ptr %2960, align 1
  %2962 = call float @__remill_read_memory_f32(ptr noundef %2954, i32 noundef %2953) #3
  %2963 = fsub float %2955, %2962
  store float %2963, ptr %XMM1, align 1
  %2964 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2957, ptr %2964, align 1
  %2965 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2959, ptr %2965, align 1
  %2966 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2961, ptr %2966, align 1
  store ptr %2954, ptr %MEMORY, align 4
  br label %2967

2967:                                             ; preds = %2947
  %2968 = load i32, ptr %NEXT_PC, align 4
  store i32 %2968, ptr %PC, align 4
  %2969 = add i32 %2968, 4
  store i32 %2969, ptr %NEXT_PC, align 4
  %2970 = load i32, ptr %EAX, align 4
  %2971 = load i32, ptr %DSBASE, align 4
  %2972 = add i32 %2970, %2971
  %2973 = load ptr, ptr %MEMORY, align 4
  %2974 = load float, ptr %XMM0, align 1
  %2975 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %2976 = load float, ptr %2975, align 1
  %2977 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %2978 = load float, ptr %2977, align 1
  %2979 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %2980 = load float, ptr %2979, align 1
  %2981 = call float @__remill_read_memory_f32(ptr noundef %2973, i32 noundef %2972) #3
  %2982 = fsub float %2974, %2981
  store float %2982, ptr %XMM0, align 1
  %2983 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %2976, ptr %2983, align 1
  %2984 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %2978, ptr %2984, align 1
  %2985 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %2980, ptr %2985, align 1
  store ptr %2973, ptr %MEMORY, align 4
  br label %2986

2986:                                             ; preds = %2967
  %2987 = load i32, ptr %NEXT_PC, align 4
  store i32 %2987, ptr %PC, align 4
  %2988 = add i32 %2987, 4
  store i32 %2988, ptr %NEXT_PC, align 4
  %2989 = load ptr, ptr %MEMORY, align 4
  %2990 = load float, ptr %XMM1, align 1
  %2991 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %2992 = load float, ptr %2991, align 1
  %2993 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %2994 = load float, ptr %2993, align 1
  %2995 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %2996 = load float, ptr %2995, align 1
  %2997 = load float, ptr %XMM1, align 1
  %2998 = fmul float %2990, %2997
  store float %2998, ptr %XMM1, align 1
  %2999 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %2992, ptr %2999, align 1
  %3000 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %2994, ptr %3000, align 1
  %3001 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %2996, ptr %3001, align 1
  store ptr %2989, ptr %MEMORY, align 4
  br label %3002

3002:                                             ; preds = %2986
  %3003 = load i32, ptr %NEXT_PC, align 4
  store i32 %3003, ptr %PC, align 4
  %3004 = add i32 %3003, 4
  store i32 %3004, ptr %NEXT_PC, align 4
  %3005 = load ptr, ptr %MEMORY, align 4
  %3006 = load float, ptr %XMM0, align 1
  %3007 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %3008 = load float, ptr %3007, align 1
  %3009 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %3010 = load float, ptr %3009, align 1
  %3011 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %3012 = load float, ptr %3011, align 1
  %3013 = load float, ptr %XMM0, align 1
  %3014 = fmul float %3006, %3013
  store float %3014, ptr %XMM0, align 1
  %3015 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %3008, ptr %3015, align 1
  %3016 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %3010, ptr %3016, align 1
  %3017 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %3012, ptr %3017, align 1
  store ptr %3005, ptr %MEMORY, align 4
  br label %3018

3018:                                             ; preds = %3002
  %3019 = load i32, ptr %NEXT_PC, align 4
  store i32 %3019, ptr %PC, align 4
  %3020 = add i32 %3019, 4
  store i32 %3020, ptr %NEXT_PC, align 4
  %3021 = load ptr, ptr %MEMORY, align 4
  %3022 = load float, ptr %XMM1, align 1
  %3023 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %3024 = load float, ptr %3023, align 1
  %3025 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %3026 = load float, ptr %3025, align 1
  %3027 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %3028 = load float, ptr %3027, align 1
  %3029 = load float, ptr %XMM0, align 1
  %3030 = fadd float %3022, %3029
  store float %3030, ptr %XMM1, align 1
  %3031 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %3024, ptr %3031, align 1
  %3032 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %3026, ptr %3032, align 1
  %3033 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %3028, ptr %3033, align 1
  store ptr %3021, ptr %MEMORY, align 4
  br label %3034

3034:                                             ; preds = %3018
  %3035 = load i32, ptr %NEXT_PC, align 4
  store i32 %3035, ptr %PC, align 4
  %3036 = add i32 %3035, 3
  store i32 %3036, ptr %NEXT_PC, align 4
  %3037 = load ptr, ptr %MEMORY, align 4
  %3038 = load float, ptr %XMM2, align 1
  %3039 = load float, ptr %XMM1, align 1
  %3040 = fcmp uno float %3038, %3039
  br i1 %3040, label %3041, label %3053

3041:                                             ; preds = %3034
  %3042 = fadd float %3038, %3039
  %3043 = bitcast float %3042 to i32
  %3044 = and i32 %3043, 2143289344
  %3045 = icmp eq i32 %3044, 2139095040
  %3046 = and i32 %3043, 4194303
  %3047 = icmp ne i32 %3046, 0
  %3048 = and i1 %3045, %3047
  br i1 %3048, label %3049, label %3059

3049:                                             ; preds = %3041
  %3050 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %3051 = load i32, ptr %3050, align 8
  %3052 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %3051, ptr noundef %3037) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

3053:                                             ; preds = %3034
  %3054 = fcmp ogt float %3038, %3039
  br i1 %3054, label %3059, label %3055

3055:                                             ; preds = %3053
  %3056 = fcmp olt float %3038, %3039
  br i1 %3056, label %3059, label %3057

3057:                                             ; preds = %3055
  %3058 = fcmp oeq float %3038, %3039
  br i1 %3058, label %3059, label %3066

3059:                                             ; preds = %3057, %3055, %3053, %3041
  %3060 = phi i8 [ 1, %3041 ], [ 0, %3053 ], [ 0, %3055 ], [ 1, %3057 ]
  %3061 = phi i8 [ 1, %3041 ], [ 0, %3053 ], [ 0, %3055 ], [ 0, %3057 ]
  %3062 = phi i8 [ 1, %3041 ], [ 0, %3053 ], [ 1, %3055 ], [ 0, %3057 ]
  %3063 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3060, ptr %3063, align 1
  %3064 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3061, ptr %3064, align 1
  %3065 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3062, ptr %3065, align 1
  br label %3066

3066:                                             ; preds = %3059, %3057
  %3067 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3067, align 1
  %3068 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %3068, align 1
  %3069 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3069, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit: ; preds = %3066, %3049
  %3070 = phi ptr [ %3052, %3049 ], [ %3037, %3066 ]
  store ptr %3070, ptr %MEMORY, align 4
  br label %3071

3071:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit
  %3072 = load i32, ptr %NEXT_PC, align 4
  store i32 %3072, ptr %PC, align 4
  %3073 = add i32 %3072, 2
  store i32 %3073, ptr %NEXT_PC, align 4
  %3074 = load i32, ptr %NEXT_PC, align 4
  %3075 = add i32 %3074, 7
  %3076 = load i32, ptr %NEXT_PC, align 4
  %3077 = load ptr, ptr %MEMORY, align 4
  %3078 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %3079 = load i8, ptr %3078, align 1
  %3080 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3081 = load i8, ptr %3080, align 1
  %3082 = or i8 %3081, %3079
  %3083 = icmp ne i8 %3082, 0
  %3084 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %3083) #4
  %3085 = zext i1 %3084 to i8
  store i8 %3085, ptr %BRANCH_TAKEN, align 1
  %3086 = select i1 %3084, i32 %3075, i32 %3076
  store i32 %3086, ptr %NEXT_PC, align 4
  store ptr %3077, ptr %MEMORY, align 4
  %3087 = load i8, ptr %BRANCH_TAKEN, align 1
  %3088 = icmp eq i8 %3087, 1
  br i1 %3088, label %2867, label %3089

3089:                                             ; preds = %3071
  %3090 = load i32, ptr %NEXT_PC, align 4
  store i32 %3090, ptr %PC, align 4
  %3091 = add i32 %3090, 3
  store i32 %3091, ptr %NEXT_PC, align 4
  %3092 = load i32, ptr %EBX, align 4
  %3093 = load i32, ptr %DSBASE, align 4
  %3094 = add i32 %3092, 116
  %3095 = add i32 %3094, %3093
  %3096 = load ptr, ptr %MEMORY, align 4
  %3097 = call noundef i32 @__remill_read_memory_32(ptr noundef %3096, i32 noundef %3095) #3
  store i32 %3097, ptr %EAX, align 4
  store ptr %3096, ptr %MEMORY, align 4
  br label %3098

3098:                                             ; preds = %3089
  %3099 = load i32, ptr %NEXT_PC, align 4
  store i32 %3099, ptr %PC, align 4
  %3100 = add i32 %3099, 3
  store i32 %3100, ptr %NEXT_PC, align 4
  %3101 = load i32, ptr %EAX, align 4
  %3102 = load i32, ptr %ESI, align 4
  %3103 = load i32, ptr %DSBASE, align 4
  %3104 = mul i32 %3102, 4
  %3105 = add i32 %3101, %3104
  %3106 = add i32 %3105, %3103
  %3107 = load i32, ptr %EDX, align 4
  %3108 = load ptr, ptr %MEMORY, align 4
  %3109 = call noundef ptr @__remill_write_memory_32(ptr noundef %3108, i32 noundef %3106, i32 noundef %3107) #3
  store ptr %3109, ptr %MEMORY, align 4
  br label %3110

3110:                                             ; preds = %3098
  %3111 = load i32, ptr %NEXT_PC, align 4
  store i32 %3111, ptr %PC, align 4
  %3112 = add i32 %3111, 1
  store i32 %3112, ptr %NEXT_PC, align 4
  %3113 = load i32, ptr %ESI, align 4
  %3114 = load ptr, ptr %MEMORY, align 4
  %3115 = add i32 %3113, 1
  store i32 %3115, ptr %ESI, align 4
  %3116 = trunc i32 %3115 to i8
  %3117 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3116)
  %3118 = and i8 %3117, 1
  %3119 = xor i8 %3118, 1
  %3120 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3119, ptr %3120, align 1
  %3121 = xor i32 %3115, %3113
  %3122 = trunc i32 %3121 to i8
  %3123 = lshr i8 %3122, 4
  %3124 = and i8 %3123, 1
  %3125 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3124, ptr %3125, align 1
  %3126 = icmp eq i32 %3115, 0
  %3127 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3126, i32 noundef %3113, i32 noundef 1, i32 noundef %3115) #3
  %3128 = zext i1 %3127 to i8
  %3129 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3128, ptr %3129, align 1
  %3130 = icmp slt i32 %3115, 0
  %3131 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3130, i32 noundef %3113, i32 noundef 1, i32 noundef %3115) #3
  %3132 = zext i1 %3131 to i8
  %3133 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3132, ptr %3133, align 1
  %3134 = lshr i32 %3121, 31
  %3135 = lshr i32 %3115, 31
  %3136 = add nuw nsw i32 %3134, %3135
  %3137 = icmp eq i32 %3136, 2
  %3138 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3137, i32 noundef %3113, i32 noundef 1, i32 noundef %3115) #3
  %3139 = zext i1 %3138 to i8
  %3140 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3139, ptr %3140, align 1
  store ptr %3114, ptr %MEMORY, align 4
  br label %2867

3141:                                             ; preds = %2867
  %3142 = load i32, ptr %NEXT_PC, align 4
  store i32 %3142, ptr %PC, align 4
  %3143 = add i32 %3142, 3
  store i32 %3143, ptr %NEXT_PC, align 4
  %3144 = load i32, ptr %EDI, align 4
  %3145 = load i32, ptr %EBX, align 4
  %3146 = load i32, ptr %DSBASE, align 4
  %3147 = add i32 %3145, 124
  %3148 = add i32 %3147, %3146
  %3149 = load ptr, ptr %MEMORY, align 4
  %3150 = call noundef i32 @__remill_read_memory_32(ptr noundef %3149, i32 noundef %3148) #3
  %3151 = sub i32 %3144, %3150
  %3152 = icmp ult i32 %3144, %3150
  %3153 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3152, i32 noundef %3144, i32 noundef %3150, i32 noundef %3151) #3
  %3154 = zext i1 %3153 to i8
  %3155 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3154, ptr %3155, align 1
  %3156 = trunc i32 %3151 to i8
  %3157 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3156)
  %3158 = and i8 %3157, 1
  %3159 = xor i8 %3158, 1
  %3160 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3159, ptr %3160, align 1
  %3161 = xor i32 %3151, %3144
  %3162 = xor i32 %3161, %3150
  %3163 = trunc i32 %3162 to i8
  %3164 = lshr i8 %3163, 4
  %3165 = and i8 %3164, 1
  %3166 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3165, ptr %3166, align 1
  %3167 = icmp eq i32 %3144, %3150
  %3168 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3167, i32 noundef %3144, i32 noundef %3150, i32 noundef %3151) #3
  %3169 = zext i1 %3168 to i8
  %3170 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3169, ptr %3170, align 1
  %3171 = icmp slt i32 %3151, 0
  %3172 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3171, i32 noundef %3144, i32 noundef %3150, i32 noundef %3151) #3
  %3173 = zext i1 %3172 to i8
  %3174 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3173, ptr %3174, align 1
  %3175 = xor i32 %3150, %3144
  %3176 = lshr i32 %3175, 31
  %3177 = lshr i32 %3161, 31
  %3178 = add nuw nsw i32 %3177, %3176
  %3179 = icmp eq i32 %3178, 2
  %3180 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3179, i32 noundef %3144, i32 noundef %3150, i32 noundef %3151) #3
  %3181 = zext i1 %3180 to i8
  %3182 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3181, ptr %3182, align 1
  store ptr %3149, ptr %MEMORY, align 4
  br label %3183

3183:                                             ; preds = %3141
  %3184 = load i32, ptr %NEXT_PC, align 4
  store i32 %3184, ptr %PC, align 4
  %3185 = add i32 %3184, 2
  store i32 %3185, ptr %NEXT_PC, align 4
  %3186 = load i32, ptr %NEXT_PC, align 4
  %3187 = sub i32 %3186, 97
  %3188 = load i32, ptr %NEXT_PC, align 4
  %3189 = load ptr, ptr %MEMORY, align 4
  %3190 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %3191 = load i8, ptr %3190, align 1
  %3192 = icmp ne i8 %3191, 0
  %3193 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %3192) #4
  %3194 = zext i1 %3193 to i8
  store i8 %3194, ptr %BRANCH_TAKEN, align 1
  %3195 = select i1 %3193, i32 %3187, i32 %3188
  store i32 %3195, ptr %NEXT_PC, align 4
  store ptr %3189, ptr %MEMORY, align 4
  %3196 = load i8, ptr %BRANCH_TAKEN, align 1
  %3197 = icmp eq i8 %3196, 1
  br i1 %3197, label %2721, label %2687

3198:                                             ; preds = %2687
  %3199 = load i32, ptr %NEXT_PC, align 4
  store i32 %3199, ptr %PC, align 4
  %3200 = add i32 %3199, 3
  store i32 %3200, ptr %NEXT_PC, align 4
  %3201 = load i32, ptr %EBX, align 4
  %3202 = load i32, ptr %DSBASE, align 4
  %3203 = add i32 %3201, 124
  %3204 = add i32 %3203, %3202
  %3205 = load i32, ptr %ESI, align 4
  %3206 = load ptr, ptr %MEMORY, align 4
  %3207 = call noundef ptr @__remill_write_memory_32(ptr noundef %3206, i32 noundef %3204, i32 noundef %3205) #3
  store ptr %3207, ptr %MEMORY, align 4
  br label %3208

3208:                                             ; preds = %3198
  %3209 = load i32, ptr %NEXT_PC, align 4
  store i32 %3209, ptr %PC, align 4
  %3210 = add i32 %3209, 6
  store i32 %3210, ptr %NEXT_PC, align 4
  %3211 = load i32, ptr %NEXT_PC, align 4
  %3212 = add i32 %3211, 158
  %3213 = load i32, ptr %NEXT_PC, align 4
  %3214 = load ptr, ptr %MEMORY, align 4
  %3215 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3216 = load i8, ptr %3215, align 1
  %3217 = icmp ne i8 %3216, 0
  %3218 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %3217) #4
  %3219 = zext i1 %3218 to i8
  store i8 %3219, ptr %BRANCH_TAKEN, align 1
  %3220 = select i1 %3218, i32 %3212, i32 %3213
  store i32 %3220, ptr %NEXT_PC, align 4
  store ptr %3214, ptr %MEMORY, align 4
  %3221 = load i8, ptr %BRANCH_TAKEN, align 1
  %3222 = icmp eq i8 %3221, 1
  br i1 %3222, label %3223, label %3235

3223:                                             ; preds = %3986, %3301, %3208
  %3224 = load i32, ptr %NEXT_PC, align 4
  store i32 %3224, ptr %PC, align 4
  %3225 = add i32 %3224, 1
  store i32 %3225, ptr %NEXT_PC, align 4
  %3226 = load i32, ptr %ESI, align 4
  %3227 = load ptr, ptr %MEMORY, align 4
  %3228 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3229 = load i32, ptr %3228, align 8
  %3230 = add i32 %3229, -4
  %3231 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3232 = load i32, ptr %3231, align 8
  %3233 = add i32 %3230, %3232
  %3234 = call noundef ptr @__remill_write_memory_32(ptr noundef %3227, i32 noundef %3233, i32 noundef %3226) #3
  store i32 %3230, ptr %3228, align 8
  store ptr %3234, ptr %MEMORY, align 4
  br label %3995

3235:                                             ; preds = %3208
  %3236 = load i32, ptr %NEXT_PC, align 4
  store i32 %3236, ptr %PC, align 4
  %3237 = add i32 %3236, 2
  store i32 %3237, ptr %NEXT_PC, align 4
  %3238 = load i32, ptr %EDI, align 4
  %3239 = load i32, ptr %EDI, align 4
  %3240 = load ptr, ptr %MEMORY, align 4
  %3241 = xor i32 %3239, %3238
  store i32 %3241, ptr %EDI, align 4
  %3242 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3242, align 1
  %3243 = trunc i32 %3241 to i8
  %3244 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3243)
  %3245 = and i8 %3244, 1
  %3246 = xor i8 %3245, 1
  %3247 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3246, ptr %3247, align 1
  %3248 = icmp eq i32 %3238, %3239
  %3249 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3248, i32 noundef %3238, i32 noundef %3239, i32 noundef %3241) #3
  %3250 = zext i1 %3249 to i8
  %3251 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3250, ptr %3251, align 1
  %3252 = icmp slt i32 %3241, 0
  %3253 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3252, i32 noundef %3238, i32 noundef %3239, i32 noundef %3241) #3
  %3254 = zext i1 %3253 to i8
  %3255 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3254, ptr %3255, align 1
  %3256 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3256, align 1
  %3257 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3257, align 1
  %3258 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3258, ptr %3257, align 1
  store ptr %3240, ptr %MEMORY, align 4
  br label %3259

3259:                                             ; preds = %3235
  %3260 = load i32, ptr %NEXT_PC, align 4
  store i32 %3260, ptr %PC, align 4
  %3261 = add i32 %3260, 3
  store i32 %3261, ptr %NEXT_PC, align 4
  %3262 = load i32, ptr %EBX, align 4
  %3263 = load i32, ptr %DSBASE, align 4
  %3264 = add i32 %3262, 108
  %3265 = add i32 %3264, %3263
  %3266 = load i32, ptr %EDI, align 4
  %3267 = load ptr, ptr %MEMORY, align 4
  %3268 = call noundef i32 @__remill_read_memory_32(ptr noundef %3267, i32 noundef %3265) #3
  %3269 = sub i32 %3268, %3266
  %3270 = icmp ult i32 %3268, %3266
  %3271 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3270, i32 noundef %3268, i32 noundef %3266, i32 noundef %3269) #3
  %3272 = zext i1 %3271 to i8
  %3273 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3272, ptr %3273, align 1
  %3274 = trunc i32 %3269 to i8
  %3275 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3274)
  %3276 = and i8 %3275, 1
  %3277 = xor i8 %3276, 1
  %3278 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3277, ptr %3278, align 1
  %3279 = xor i32 %3269, %3268
  %3280 = xor i32 %3279, %3266
  %3281 = trunc i32 %3280 to i8
  %3282 = lshr i8 %3281, 4
  %3283 = and i8 %3282, 1
  %3284 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3283, ptr %3284, align 1
  %3285 = icmp eq i32 %3268, %3266
  %3286 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3285, i32 noundef %3268, i32 noundef %3266, i32 noundef %3269) #3
  %3287 = zext i1 %3286 to i8
  %3288 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3287, ptr %3288, align 1
  %3289 = icmp slt i32 %3269, 0
  %3290 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3289, i32 noundef %3268, i32 noundef %3266, i32 noundef %3269) #3
  %3291 = zext i1 %3290 to i8
  %3292 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3291, ptr %3292, align 1
  %3293 = xor i32 %3268, %3266
  %3294 = lshr i32 %3293, 31
  %3295 = lshr i32 %3279, 31
  %3296 = add nuw nsw i32 %3295, %3294
  %3297 = icmp eq i32 %3296, 2
  %3298 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3297, i32 noundef %3268, i32 noundef %3266, i32 noundef %3269) #3
  %3299 = zext i1 %3298 to i8
  %3300 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3299, ptr %3300, align 1
  store ptr %3267, ptr %MEMORY, align 4
  br label %3301

3301:                                             ; preds = %3259
  %3302 = load i32, ptr %NEXT_PC, align 4
  store i32 %3302, ptr %PC, align 4
  %3303 = add i32 %3302, 6
  store i32 %3303, ptr %NEXT_PC, align 4
  %3304 = load i32, ptr %NEXT_PC, align 4
  %3305 = add i32 %3304, 147
  %3306 = load i32, ptr %NEXT_PC, align 4
  %3307 = load ptr, ptr %MEMORY, align 4
  %3308 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %3309 = load i8, ptr %3308, align 1
  %3310 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3311 = load i8, ptr %3310, align 1
  %3312 = or i8 %3311, %3309
  %3313 = icmp ne i8 %3312, 0
  %3314 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %3313) #4
  %3315 = zext i1 %3314 to i8
  store i8 %3315, ptr %BRANCH_TAKEN, align 1
  %3316 = select i1 %3314, i32 %3305, i32 %3306
  store i32 %3316, ptr %NEXT_PC, align 4
  store ptr %3307, ptr %MEMORY, align 4
  %3317 = load i8, ptr %BRANCH_TAKEN, align 1
  %3318 = icmp eq i8 %3317, 1
  br i1 %3318, label %3223, label %3319

3319:                                             ; preds = %3301
  %3320 = load i32, ptr %NEXT_PC, align 4
  store i32 %3320, ptr %PC, align 4
  %3321 = add i32 %3320, 7
  store i32 %3321, ptr %NEXT_PC, align 4
  %3322 = load i32, ptr %EAX, align 4
  %3323 = load i32, ptr %DSBASE, align 4
  %3324 = add i32 %3322, %3323
  %3325 = load ptr, ptr %MEMORY, align 4
  store ptr %3325, ptr %MEMORY, align 4
  br label %3326

3326:                                             ; preds = %3971, %3319
  %3327 = load i32, ptr %NEXT_PC, align 4
  store i32 %3327, ptr %PC, align 4
  %3328 = add i32 %3327, 3
  store i32 %3328, ptr %NEXT_PC, align 4
  %3329 = load i32, ptr %EBX, align 4
  %3330 = load i32, ptr %DSBASE, align 4
  %3331 = add i32 %3329, 100
  %3332 = add i32 %3331, %3330
  %3333 = load ptr, ptr %MEMORY, align 4
  %3334 = call noundef i32 @__remill_read_memory_32(ptr noundef %3333, i32 noundef %3332) #3
  store i32 %3334, ptr %EAX, align 4
  store ptr %3333, ptr %MEMORY, align 4
  br label %3335

3335:                                             ; preds = %3326
  %3336 = load i32, ptr %NEXT_PC, align 4
  store i32 %3336, ptr %PC, align 4
  %3337 = add i32 %3336, 3
  store i32 %3337, ptr %NEXT_PC, align 4
  %3338 = load ptr, ptr %MEMORY, align 4
  %3339 = load float, ptr %XMM3, align 1
  %3340 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  %3341 = load float, ptr %3340, align 1
  %3342 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  %3343 = load float, ptr %3342, align 1
  %3344 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  %3345 = load float, ptr %3344, align 1
  store float %3339, ptr %XMM2, align 1
  %3346 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %3341, ptr %3346, align 1
  %3347 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %3343, ptr %3347, align 1
  %3348 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %3345, ptr %3348, align 1
  store ptr %3338, ptr %MEMORY, align 4
  br label %3349

3349:                                             ; preds = %3335
  %3350 = load i32, ptr %NEXT_PC, align 4
  store i32 %3350, ptr %PC, align 4
  %3351 = add i32 %3350, 3
  store i32 %3351, ptr %NEXT_PC, align 4
  %3352 = load i32, ptr %EAX, align 4
  %3353 = load i32, ptr %EDI, align 4
  %3354 = load i32, ptr %DSBASE, align 4
  %3355 = mul i32 %3353, 4
  %3356 = add i32 %3352, %3355
  %3357 = add i32 %3356, %3354
  %3358 = load ptr, ptr %MEMORY, align 4
  %3359 = call noundef i32 @__remill_read_memory_32(ptr noundef %3358, i32 noundef %3357) #3
  store i32 %3359, ptr %ESI, align 4
  store ptr %3358, ptr %MEMORY, align 4
  br label %3360

3360:                                             ; preds = %3349
  %3361 = load i32, ptr %NEXT_PC, align 4
  store i32 %3361, ptr %PC, align 4
  %3362 = add i32 %3361, 2
  store i32 %3362, ptr %NEXT_PC, align 4
  %3363 = load i32, ptr %EAX, align 4
  %3364 = load i32, ptr %EAX, align 4
  %3365 = load ptr, ptr %MEMORY, align 4
  %3366 = xor i32 %3364, %3363
  store i32 %3366, ptr %EAX, align 4
  %3367 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3367, align 1
  %3368 = trunc i32 %3366 to i8
  %3369 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3368)
  %3370 = and i8 %3369, 1
  %3371 = xor i8 %3370, 1
  %3372 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3371, ptr %3372, align 1
  %3373 = icmp eq i32 %3363, %3364
  %3374 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3373, i32 noundef %3363, i32 noundef %3364, i32 noundef %3366) #3
  %3375 = zext i1 %3374 to i8
  %3376 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3375, ptr %3376, align 1
  %3377 = icmp slt i32 %3366, 0
  %3378 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3377, i32 noundef %3363, i32 noundef %3364, i32 noundef %3366) #3
  %3379 = zext i1 %3378 to i8
  %3380 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3379, ptr %3380, align 1
  %3381 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3381, align 1
  %3382 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3382, align 1
  %3383 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3383, ptr %3382, align 1
  store ptr %3365, ptr %MEMORY, align 4
  br label %3384

3384:                                             ; preds = %3360
  %3385 = load i32, ptr %NEXT_PC, align 4
  store i32 %3385, ptr %PC, align 4
  %3386 = add i32 %3385, 6
  store i32 %3386, ptr %NEXT_PC, align 4
  %3387 = load i32, ptr %ESI, align 4
  %3388 = load i32, ptr %DSBASE, align 4
  %3389 = add i32 %3387, 364
  %3390 = add i32 %3389, %3388
  %3391 = load ptr, ptr %MEMORY, align 4
  %3392 = call noundef i32 @__remill_read_memory_32(ptr noundef %3391, i32 noundef %3390) #3
  store i32 %3392, ptr %ECX, align 4
  store ptr %3391, ptr %MEMORY, align 4
  br label %3393

3393:                                             ; preds = %3384
  %3394 = load i32, ptr %NEXT_PC, align 4
  store i32 %3394, ptr %PC, align 4
  %3395 = add i32 %3394, 8
  store i32 %3395, ptr %NEXT_PC, align 4
  %3396 = load i32, ptr %ESI, align 4
  %3397 = load i32, ptr %DSBASE, align 4
  %3398 = add i32 %3396, 880
  %3399 = add i32 %3398, %3397
  %3400 = load ptr, ptr %MEMORY, align 4
  %3401 = load float, ptr %XMM2, align 1
  %3402 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %3403 = load float, ptr %3402, align 1
  %3404 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %3405 = load float, ptr %3404, align 1
  %3406 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %3407 = load float, ptr %3406, align 1
  %3408 = call float @__remill_read_memory_f32(ptr noundef %3400, i32 noundef %3399) #3
  %3409 = fadd float %3401, %3408
  store float %3409, ptr %XMM2, align 1
  %3410 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %3403, ptr %3410, align 1
  %3411 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %3405, ptr %3411, align 1
  %3412 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %3407, ptr %3412, align 1
  store ptr %3400, ptr %MEMORY, align 4
  br label %3413

3413:                                             ; preds = %3393
  %3414 = load i32, ptr %NEXT_PC, align 4
  store i32 %3414, ptr %PC, align 4
  %3415 = add i32 %3414, 6
  store i32 %3415, ptr %NEXT_PC, align 4
  %3416 = load i32, ptr %ECX, align 4
  %3417 = load ptr, ptr %MEMORY, align 4
  %3418 = and i32 16384, %3416
  store i32 %3418, ptr %ECX, align 4
  %3419 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3419, align 1
  %3420 = trunc i32 %3418 to i8
  %3421 = and i8 %3420, 1
  %3422 = xor i8 %3421, 1
  %3423 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3422, ptr %3423, align 1
  %3424 = icmp eq i32 %3418, 0
  %3425 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3424, i32 noundef %3416, i32 noundef 16384, i32 noundef %3418) #3
  %3426 = zext i1 %3425 to i8
  %3427 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3426, ptr %3427, align 1
  %3428 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext false, i32 noundef %3416, i32 noundef 16384, i32 noundef %3418) #3
  %3429 = zext i1 %3428 to i8
  %3430 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3429, ptr %3430, align 1
  %3431 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3431, align 1
  %3432 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3432, align 1
  store ptr %3417, ptr %MEMORY, align 4
  br label %3433

3433:                                             ; preds = %3413
  %3434 = load i32, ptr %NEXT_PC, align 4
  store i32 %3434, ptr %PC, align 4
  %3435 = add i32 %3434, 2
  store i32 %3435, ptr %NEXT_PC, align 4
  %3436 = load i32, ptr %EAX, align 4
  %3437 = load i32, ptr %ECX, align 4
  %3438 = load ptr, ptr %MEMORY, align 4
  %3439 = or i32 %3437, %3436
  store i32 %3439, ptr %EAX, align 4
  %3440 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %3440, align 1
  %3441 = trunc i32 %3439 to i8
  %3442 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3441)
  %3443 = and i8 %3442, 1
  %3444 = xor i8 %3443, 1
  %3445 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3444, ptr %3445, align 1
  %3446 = icmp eq i32 %3439, 0
  %3447 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3446, i32 noundef %3436, i32 noundef %3437, i32 noundef %3439) #3
  %3448 = zext i1 %3447 to i8
  %3449 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3448, ptr %3449, align 1
  %3450 = icmp slt i32 %3439, 0
  %3451 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3450, i32 noundef %3436, i32 noundef %3437, i32 noundef %3439) #3
  %3452 = zext i1 %3451 to i8
  %3453 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3452, ptr %3453, align 1
  %3454 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3454, align 1
  %3455 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3455, align 1
  %3456 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %3456, ptr %3455, align 1
  store ptr %3438, ptr %MEMORY, align 4
  br label %3457

3457:                                             ; preds = %3433
  %3458 = load i32, ptr %NEXT_PC, align 4
  store i32 %3458, ptr %PC, align 4
  %3459 = add i32 %3458, 2
  store i32 %3459, ptr %NEXT_PC, align 4
  %3460 = load i32, ptr %NEXT_PC, align 4
  %3461 = add i32 %3460, 92
  %3462 = load i32, ptr %NEXT_PC, align 4
  %3463 = load ptr, ptr %MEMORY, align 4
  %3464 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3465 = load i8, ptr %3464, align 1
  %3466 = icmp eq i8 %3465, 0
  %3467 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %3466) #4
  %3468 = zext i1 %3467 to i8
  store i8 %3468, ptr %BRANCH_TAKEN, align 1
  %3469 = select i1 %3467, i32 %3461, i32 %3462
  store i32 %3469, ptr %NEXT_PC, align 4
  store ptr %3463, ptr %MEMORY, align 4
  %3470 = load i8, ptr %BRANCH_TAKEN, align 1
  %3471 = icmp eq i8 %3470, 1
  br i1 %3471, label %3472, label %3503

3472:                                             ; preds = %3889, %3676, %3457
  %3473 = load i32, ptr %NEXT_PC, align 4
  store i32 %3473, ptr %PC, align 4
  %3474 = add i32 %3473, 1
  store i32 %3474, ptr %NEXT_PC, align 4
  %3475 = load i32, ptr %EDI, align 4
  %3476 = load ptr, ptr %MEMORY, align 4
  %3477 = add i32 %3475, 1
  store i32 %3477, ptr %EDI, align 4
  %3478 = trunc i32 %3477 to i8
  %3479 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3478)
  %3480 = and i8 %3479, 1
  %3481 = xor i8 %3480, 1
  %3482 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3481, ptr %3482, align 1
  %3483 = xor i32 %3477, %3475
  %3484 = trunc i32 %3483 to i8
  %3485 = lshr i8 %3484, 4
  %3486 = and i8 %3485, 1
  %3487 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3486, ptr %3487, align 1
  %3488 = icmp eq i32 %3477, 0
  %3489 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3488, i32 noundef %3475, i32 noundef 1, i32 noundef %3477) #3
  %3490 = zext i1 %3489 to i8
  %3491 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3490, ptr %3491, align 1
  %3492 = icmp slt i32 %3477, 0
  %3493 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3492, i32 noundef %3475, i32 noundef 1, i32 noundef %3477) #3
  %3494 = zext i1 %3493 to i8
  %3495 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3494, ptr %3495, align 1
  %3496 = lshr i32 %3483, 31
  %3497 = lshr i32 %3477, 31
  %3498 = add nuw nsw i32 %3496, %3497
  %3499 = icmp eq i32 %3498, 2
  %3500 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3499, i32 noundef %3475, i32 noundef 1, i32 noundef %3477) #3
  %3501 = zext i1 %3500 to i8
  %3502 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3501, ptr %3502, align 1
  store ptr %3476, ptr %MEMORY, align 4
  br label %3929

3503:                                             ; preds = %3457
  %3504 = load i32, ptr %NEXT_PC, align 4
  store i32 %3504, ptr %PC, align 4
  %3505 = add i32 %3504, 3
  store i32 %3505, ptr %NEXT_PC, align 4
  %3506 = load i32, ptr %EBP, align 4
  %3507 = load i32, ptr %SSBASE, align 4
  %3508 = add i32 %3506, 12
  %3509 = add i32 %3508, %3507
  %3510 = load ptr, ptr %MEMORY, align 4
  %3511 = call noundef i32 @__remill_read_memory_32(ptr noundef %3510, i32 noundef %3509) #3
  store i32 %3511, ptr %EAX, align 4
  store ptr %3510, ptr %MEMORY, align 4
  br label %3512

3512:                                             ; preds = %3503
  %3513 = load i32, ptr %NEXT_PC, align 4
  store i32 %3513, ptr %PC, align 4
  %3514 = add i32 %3513, 8
  store i32 %3514, ptr %NEXT_PC, align 4
  %3515 = load i32, ptr %ESI, align 4
  %3516 = load i32, ptr %DSBASE, align 4
  %3517 = add i32 %3515, 828
  %3518 = add i32 %3517, %3516
  %3519 = load ptr, ptr %MEMORY, align 4
  %3520 = call float @__remill_read_memory_f32(ptr noundef %3519, i32 noundef %3518) #3
  store float %3520, ptr %XMM0, align 1
  %3521 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %3521, align 1
  %3522 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %3522, align 1
  %3523 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %3523, align 1
  store ptr %3519, ptr %MEMORY, align 4
  br label %3524

3524:                                             ; preds = %3512
  %3525 = load i32, ptr %NEXT_PC, align 4
  store i32 %3525, ptr %PC, align 4
  %3526 = add i32 %3525, 8
  store i32 %3526, ptr %NEXT_PC, align 4
  %3527 = load i32, ptr %ESI, align 4
  %3528 = load i32, ptr %DSBASE, align 4
  %3529 = add i32 %3527, 832
  %3530 = add i32 %3529, %3528
  %3531 = load ptr, ptr %MEMORY, align 4
  %3532 = call float @__remill_read_memory_f32(ptr noundef %3531, i32 noundef %3530) #3
  store float %3532, ptr %XMM1, align 1
  %3533 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float 0.000000e+00, ptr %3533, align 1
  %3534 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float 0.000000e+00, ptr %3534, align 1
  %3535 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float 0.000000e+00, ptr %3535, align 1
  store ptr %3531, ptr %MEMORY, align 4
  br label %3536

3536:                                             ; preds = %3524
  %3537 = load i32, ptr %NEXT_PC, align 4
  store i32 %3537, ptr %PC, align 4
  %3538 = add i32 %3537, 4
  store i32 %3538, ptr %NEXT_PC, align 4
  %3539 = load ptr, ptr %MEMORY, align 4
  %3540 = load float, ptr %XMM2, align 1
  %3541 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  %3542 = load float, ptr %3541, align 1
  %3543 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  %3544 = load float, ptr %3543, align 1
  %3545 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  %3546 = load float, ptr %3545, align 1
  %3547 = load float, ptr %XMM2, align 1
  %3548 = fmul float %3540, %3547
  store float %3548, ptr %XMM2, align 1
  %3549 = getelementptr inbounds nuw i8, ptr %XMM2, i32 4
  store float %3542, ptr %3549, align 1
  %3550 = getelementptr inbounds nuw i8, ptr %XMM2, i32 8
  store float %3544, ptr %3550, align 1
  %3551 = getelementptr inbounds nuw i8, ptr %XMM2, i32 12
  store float %3546, ptr %3551, align 1
  store ptr %3539, ptr %MEMORY, align 4
  br label %3552

3552:                                             ; preds = %3536
  %3553 = load i32, ptr %NEXT_PC, align 4
  store i32 %3553, ptr %PC, align 4
  %3554 = add i32 %3553, 5
  store i32 %3554, ptr %NEXT_PC, align 4
  %3555 = load i32, ptr %EAX, align 4
  %3556 = load i32, ptr %DSBASE, align 4
  %3557 = add i32 %3555, 4
  %3558 = add i32 %3557, %3556
  %3559 = load ptr, ptr %MEMORY, align 4
  %3560 = load float, ptr %XMM1, align 1
  %3561 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %3562 = load float, ptr %3561, align 1
  %3563 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %3564 = load float, ptr %3563, align 1
  %3565 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %3566 = load float, ptr %3565, align 1
  %3567 = call float @__remill_read_memory_f32(ptr noundef %3559, i32 noundef %3558) #3
  %3568 = fsub float %3560, %3567
  store float %3568, ptr %XMM1, align 1
  %3569 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %3562, ptr %3569, align 1
  %3570 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %3564, ptr %3570, align 1
  %3571 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %3566, ptr %3571, align 1
  store ptr %3559, ptr %MEMORY, align 4
  br label %3572

3572:                                             ; preds = %3552
  %3573 = load i32, ptr %NEXT_PC, align 4
  store i32 %3573, ptr %PC, align 4
  %3574 = add i32 %3573, 4
  store i32 %3574, ptr %NEXT_PC, align 4
  %3575 = load i32, ptr %EAX, align 4
  %3576 = load i32, ptr %DSBASE, align 4
  %3577 = add i32 %3575, %3576
  %3578 = load ptr, ptr %MEMORY, align 4
  %3579 = load float, ptr %XMM0, align 1
  %3580 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %3581 = load float, ptr %3580, align 1
  %3582 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %3583 = load float, ptr %3582, align 1
  %3584 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %3585 = load float, ptr %3584, align 1
  %3586 = call float @__remill_read_memory_f32(ptr noundef %3578, i32 noundef %3577) #3
  %3587 = fsub float %3579, %3586
  store float %3587, ptr %XMM0, align 1
  %3588 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %3581, ptr %3588, align 1
  %3589 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %3583, ptr %3589, align 1
  %3590 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %3585, ptr %3590, align 1
  store ptr %3578, ptr %MEMORY, align 4
  br label %3591

3591:                                             ; preds = %3572
  %3592 = load i32, ptr %NEXT_PC, align 4
  store i32 %3592, ptr %PC, align 4
  %3593 = add i32 %3592, 4
  store i32 %3593, ptr %NEXT_PC, align 4
  %3594 = load ptr, ptr %MEMORY, align 4
  %3595 = load float, ptr %XMM1, align 1
  %3596 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %3597 = load float, ptr %3596, align 1
  %3598 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %3599 = load float, ptr %3598, align 1
  %3600 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %3601 = load float, ptr %3600, align 1
  %3602 = load float, ptr %XMM1, align 1
  %3603 = fmul float %3595, %3602
  store float %3603, ptr %XMM1, align 1
  %3604 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %3597, ptr %3604, align 1
  %3605 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %3599, ptr %3605, align 1
  %3606 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %3601, ptr %3606, align 1
  store ptr %3594, ptr %MEMORY, align 4
  br label %3607

3607:                                             ; preds = %3591
  %3608 = load i32, ptr %NEXT_PC, align 4
  store i32 %3608, ptr %PC, align 4
  %3609 = add i32 %3608, 4
  store i32 %3609, ptr %NEXT_PC, align 4
  %3610 = load ptr, ptr %MEMORY, align 4
  %3611 = load float, ptr %XMM0, align 1
  %3612 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  %3613 = load float, ptr %3612, align 1
  %3614 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  %3615 = load float, ptr %3614, align 1
  %3616 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  %3617 = load float, ptr %3616, align 1
  %3618 = load float, ptr %XMM0, align 1
  %3619 = fmul float %3611, %3618
  store float %3619, ptr %XMM0, align 1
  %3620 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float %3613, ptr %3620, align 1
  %3621 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float %3615, ptr %3621, align 1
  %3622 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float %3617, ptr %3622, align 1
  store ptr %3610, ptr %MEMORY, align 4
  br label %3623

3623:                                             ; preds = %3607
  %3624 = load i32, ptr %NEXT_PC, align 4
  store i32 %3624, ptr %PC, align 4
  %3625 = add i32 %3624, 4
  store i32 %3625, ptr %NEXT_PC, align 4
  %3626 = load ptr, ptr %MEMORY, align 4
  %3627 = load float, ptr %XMM1, align 1
  %3628 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  %3629 = load float, ptr %3628, align 1
  %3630 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  %3631 = load float, ptr %3630, align 1
  %3632 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  %3633 = load float, ptr %3632, align 1
  %3634 = load float, ptr %XMM0, align 1
  %3635 = fadd float %3627, %3634
  store float %3635, ptr %XMM1, align 1
  %3636 = getelementptr inbounds nuw i8, ptr %XMM1, i32 4
  store float %3629, ptr %3636, align 1
  %3637 = getelementptr inbounds nuw i8, ptr %XMM1, i32 8
  store float %3631, ptr %3637, align 1
  %3638 = getelementptr inbounds nuw i8, ptr %XMM1, i32 12
  store float %3633, ptr %3638, align 1
  store ptr %3626, ptr %MEMORY, align 4
  br label %3639

3639:                                             ; preds = %3623
  %3640 = load i32, ptr %NEXT_PC, align 4
  store i32 %3640, ptr %PC, align 4
  %3641 = add i32 %3640, 3
  store i32 %3641, ptr %NEXT_PC, align 4
  %3642 = load ptr, ptr %MEMORY, align 4
  %3643 = load float, ptr %XMM2, align 1
  %3644 = load float, ptr %XMM1, align 1
  %3645 = fcmp uno float %3643, %3644
  br i1 %3645, label %3646, label %3658

3646:                                             ; preds = %3639
  %3647 = fadd float %3643, %3644
  %3648 = bitcast float %3647 to i32
  %3649 = and i32 %3648, 2143289344
  %3650 = icmp eq i32 %3649, 2139095040
  %3651 = and i32 %3648, 4194303
  %3652 = icmp ne i32 %3651, 0
  %3653 = and i1 %3650, %3652
  br i1 %3653, label %3654, label %3664

3654:                                             ; preds = %3646
  %3655 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  %3656 = load i32, ptr %3655, align 8
  %3657 = call ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504) %state, i32 noundef %3656, ptr noundef %3642) #4
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit1

3658:                                             ; preds = %3639
  %3659 = fcmp ogt float %3643, %3644
  br i1 %3659, label %3664, label %3660

3660:                                             ; preds = %3658
  %3661 = fcmp olt float %3643, %3644
  br i1 %3661, label %3664, label %3662

3662:                                             ; preds = %3660
  %3663 = fcmp oeq float %3643, %3644
  br i1 %3663, label %3664, label %3671

3664:                                             ; preds = %3662, %3660, %3658, %3646
  %3665 = phi i8 [ 1, %3646 ], [ 0, %3658 ], [ 0, %3660 ], [ 1, %3662 ]
  %3666 = phi i8 [ 1, %3646 ], [ 0, %3658 ], [ 0, %3660 ], [ 0, %3662 ]
  %3667 = phi i8 [ 1, %3646 ], [ 0, %3658 ], [ 1, %3660 ], [ 0, %3662 ]
  %3668 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3665, ptr %3668, align 1
  %3669 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3666, ptr %3669, align 1
  %3670 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3667, ptr %3670, align 1
  br label %3671

3671:                                             ; preds = %3664, %3662
  %3672 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %3672, align 1
  %3673 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %3673, align 1
  %3674 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %3674, align 1
  br label %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit1

_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit1: ; preds = %3671, %3654
  %3675 = phi ptr [ %3657, %3654 ], [ %3642, %3671 ]
  store ptr %3675, ptr %MEMORY, align 4
  br label %3676

3676:                                             ; preds = %_ZN12_GLOBAL__N_16COMISSI2VnI8vec128_tES3_EEP6MemoryS5_R5StateT_T0_.exit1
  %3677 = load i32, ptr %NEXT_PC, align 4
  store i32 %3677, ptr %PC, align 4
  %3678 = add i32 %3677, 2
  store i32 %3678, ptr %NEXT_PC, align 4
  %3679 = load i32, ptr %NEXT_PC, align 4
  %3680 = add i32 %3679, 43
  %3681 = load i32, ptr %NEXT_PC, align 4
  %3682 = load ptr, ptr %MEMORY, align 4
  %3683 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %3684 = load i8, ptr %3683, align 1
  %3685 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3686 = load i8, ptr %3685, align 1
  %3687 = or i8 %3686, %3684
  %3688 = icmp ne i8 %3687, 0
  %3689 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %3688) #4
  %3690 = zext i1 %3689 to i8
  store i8 %3690, ptr %BRANCH_TAKEN, align 1
  %3691 = select i1 %3689, i32 %3680, i32 %3681
  store i32 %3691, ptr %NEXT_PC, align 4
  store ptr %3682, ptr %MEMORY, align 4
  %3692 = load i8, ptr %BRANCH_TAKEN, align 1
  %3693 = icmp eq i8 %3692, 1
  br i1 %3693, label %3472, label %3694

3694:                                             ; preds = %3676
  %3695 = load i32, ptr %NEXT_PC, align 4
  store i32 %3695, ptr %PC, align 4
  %3696 = add i32 %3695, 3
  store i32 %3696, ptr %NEXT_PC, align 4
  %3697 = load i32, ptr %EBX, align 4
  %3698 = load i32, ptr %DSBASE, align 4
  %3699 = add i32 %3697, 124
  %3700 = add i32 %3699, %3698
  %3701 = load ptr, ptr %MEMORY, align 4
  %3702 = call noundef i32 @__remill_read_memory_32(ptr noundef %3701, i32 noundef %3700) #3
  store i32 %3702, ptr %ECX, align 4
  store ptr %3701, ptr %MEMORY, align 4
  br label %3703

3703:                                             ; preds = %3694
  %3704 = load i32, ptr %NEXT_PC, align 4
  store i32 %3704, ptr %PC, align 4
  %3705 = add i32 %3704, 3
  store i32 %3705, ptr %NEXT_PC, align 4
  %3706 = load i32, ptr %ECX, align 4
  %3707 = add i32 %3706, 1
  %3708 = load ptr, ptr %MEMORY, align 4
  store i32 %3707, ptr %EAX, align 4
  store ptr %3708, ptr %MEMORY, align 4
  br label %3709

3709:                                             ; preds = %3703
  %3710 = load i32, ptr %NEXT_PC, align 4
  store i32 %3710, ptr %PC, align 4
  %3711 = add i32 %3710, 3
  store i32 %3711, ptr %NEXT_PC, align 4
  %3712 = load i32, ptr %EAX, align 4
  %3713 = load i32, ptr %EBX, align 4
  %3714 = load i32, ptr %DSBASE, align 4
  %3715 = add i32 %3713, 120
  %3716 = add i32 %3715, %3714
  %3717 = load ptr, ptr %MEMORY, align 4
  %3718 = call noundef i32 @__remill_read_memory_32(ptr noundef %3717, i32 noundef %3716) #3
  %3719 = sub i32 %3712, %3718
  %3720 = icmp ult i32 %3712, %3718
  %3721 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3720, i32 noundef %3712, i32 noundef %3718, i32 noundef %3719) #3
  %3722 = zext i1 %3721 to i8
  %3723 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3722, ptr %3723, align 1
  %3724 = trunc i32 %3719 to i8
  %3725 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3724)
  %3726 = and i8 %3725, 1
  %3727 = xor i8 %3726, 1
  %3728 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3727, ptr %3728, align 1
  %3729 = xor i32 %3719, %3712
  %3730 = xor i32 %3729, %3718
  %3731 = trunc i32 %3730 to i8
  %3732 = lshr i8 %3731, 4
  %3733 = and i8 %3732, 1
  %3734 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3733, ptr %3734, align 1
  %3735 = icmp eq i32 %3712, %3718
  %3736 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3735, i32 noundef %3712, i32 noundef %3718, i32 noundef %3719) #3
  %3737 = zext i1 %3736 to i8
  %3738 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3737, ptr %3738, align 1
  %3739 = icmp slt i32 %3719, 0
  %3740 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3739, i32 noundef %3712, i32 noundef %3718, i32 noundef %3719) #3
  %3741 = zext i1 %3740 to i8
  %3742 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3741, ptr %3742, align 1
  %3743 = xor i32 %3718, %3712
  %3744 = lshr i32 %3743, 31
  %3745 = lshr i32 %3729, 31
  %3746 = add nuw nsw i32 %3745, %3744
  %3747 = icmp eq i32 %3746, 2
  %3748 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3747, i32 noundef %3712, i32 noundef %3718, i32 noundef %3719) #3
  %3749 = zext i1 %3748 to i8
  %3750 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3749, ptr %3750, align 1
  store ptr %3717, ptr %MEMORY, align 4
  br label %3751

3751:                                             ; preds = %3709
  %3752 = load i32, ptr %NEXT_PC, align 4
  store i32 %3752, ptr %PC, align 4
  %3753 = add i32 %3752, 2
  store i32 %3753, ptr %NEXT_PC, align 4
  %3754 = load i32, ptr %NEXT_PC, align 4
  %3755 = add i32 %3754, 23
  %3756 = load i32, ptr %NEXT_PC, align 4
  %3757 = load ptr, ptr %MEMORY, align 4
  %3758 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %3759 = load i8, ptr %3758, align 1
  %3760 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %3761 = load i8, ptr %3760, align 1
  %3762 = or i8 %3761, %3759
  %3763 = icmp ne i8 %3762, 0
  %3764 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %3763) #4
  %3765 = zext i1 %3764 to i8
  store i8 %3765, ptr %BRANCH_TAKEN, align 1
  %3766 = select i1 %3764, i32 %3755, i32 %3756
  store i32 %3766, ptr %NEXT_PC, align 4
  store ptr %3757, ptr %MEMORY, align 4
  %3767 = load i8, ptr %BRANCH_TAKEN, align 1
  %3768 = icmp eq i8 %3767, 1
  br i1 %3768, label %3769, label %3778

3769:                                             ; preds = %3865, %3751
  %3770 = load i32, ptr %NEXT_PC, align 4
  store i32 %3770, ptr %PC, align 4
  %3771 = add i32 %3770, 3
  store i32 %3771, ptr %NEXT_PC, align 4
  %3772 = load i32, ptr %EBX, align 4
  %3773 = load i32, ptr %DSBASE, align 4
  %3774 = add i32 %3772, 116
  %3775 = add i32 %3774, %3773
  %3776 = load ptr, ptr %MEMORY, align 4
  %3777 = call noundef i32 @__remill_read_memory_32(ptr noundef %3776, i32 noundef %3775) #3
  store i32 %3777, ptr %EAX, align 4
  store ptr %3776, ptr %MEMORY, align 4
  br label %3877

3778:                                             ; preds = %3751
  %3779 = load i32, ptr %NEXT_PC, align 4
  store i32 %3779, ptr %PC, align 4
  %3780 = add i32 %3779, 5
  store i32 %3780, ptr %NEXT_PC, align 4
  %3781 = load ptr, ptr %MEMORY, align 4
  %3782 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3783 = load i32, ptr %3782, align 8
  %3784 = add i32 %3783, -4
  %3785 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3786 = load i32, ptr %3785, align 8
  %3787 = add i32 %3784, %3786
  %3788 = call noundef ptr @__remill_write_memory_32(ptr noundef %3781, i32 noundef %3787, i32 noundef 11790320) #3
  store i32 %3784, ptr %3782, align 8
  store ptr %3788, ptr %MEMORY, align 4
  br label %3789

3789:                                             ; preds = %3778
  %3790 = load i32, ptr %NEXT_PC, align 4
  store i32 %3790, ptr %PC, align 4
  %3791 = add i32 %3790, 2
  store i32 %3791, ptr %NEXT_PC, align 4
  %3792 = load ptr, ptr %MEMORY, align 4
  %3793 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3794 = load i32, ptr %3793, align 8
  %3795 = add i32 %3794, -4
  %3796 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3797 = load i32, ptr %3796, align 8
  %3798 = add i32 %3795, %3797
  %3799 = call noundef ptr @__remill_write_memory_32(ptr noundef %3792, i32 noundef %3798, i32 noundef 16) #3
  store i32 %3795, ptr %3793, align 8
  store ptr %3799, ptr %MEMORY, align 4
  br label %3800

3800:                                             ; preds = %3789
  %3801 = load i32, ptr %NEXT_PC, align 4
  store i32 %3801, ptr %PC, align 4
  %3802 = add i32 %3801, 5
  store i32 %3802, ptr %NEXT_PC, align 4
  %3803 = load i32, ptr %NEXT_PC, align 4
  %3804 = add i32 %3803, 6352197
  %3805 = load i32, ptr %NEXT_PC, align 4
  %3806 = load ptr, ptr %MEMORY, align 4
  %3807 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %3808 = load i32, ptr %3807, align 8
  %3809 = add i32 %3808, -4
  %3810 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %3811 = load i32, ptr %3810, align 8
  %3812 = add i32 %3809, %3811
  %3813 = call noundef ptr @__remill_write_memory_32(ptr noundef %3806, i32 noundef %3812, i32 noundef %3805) #3
  store i32 %3809, ptr %3807, align 8
  %3814 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %3804, ptr %3814, align 8
  store i32 %3804, ptr %NEXT_PC, align 4
  store i32 %3805, ptr %RETURN_PC, align 4
  store ptr %3813, ptr %MEMORY, align 4
  %3815 = load ptr, ptr %MEMORY, align 4
  %3816 = load i32, ptr %PC, align 4
  %3817 = call ptr @sub_a2ac20(ptr %state, i32 %3816, ptr %3815)
  %3818 = load i32, ptr %RETURN_PC, align 4
  store i32 %3818, ptr %NEXT_PC, align 4
  br label %3819

3819:                                             ; preds = %3800
  %3820 = load i32, ptr %NEXT_PC, align 4
  store i32 %3820, ptr %PC, align 4
  %3821 = add i32 %3820, 3
  store i32 %3821, ptr %NEXT_PC, align 4
  %3822 = load i32, ptr %EBX, align 4
  %3823 = load i32, ptr %DSBASE, align 4
  %3824 = add i32 %3822, 124
  %3825 = add i32 %3824, %3823
  %3826 = load ptr, ptr %MEMORY, align 4
  %3827 = call noundef i32 @__remill_read_memory_32(ptr noundef %3826, i32 noundef %3825) #3
  store i32 %3827, ptr %ECX, align 4
  store ptr %3826, ptr %MEMORY, align 4
  br label %3828

3828:                                             ; preds = %3819
  %3829 = load i32, ptr %NEXT_PC, align 4
  store i32 %3829, ptr %PC, align 4
  %3830 = add i32 %3829, 3
  store i32 %3830, ptr %NEXT_PC, align 4
  %3831 = load i32, ptr %ESP, align 4
  %3832 = load ptr, ptr %MEMORY, align 4
  %3833 = add i32 8, %3831
  store i32 %3833, ptr %ESP, align 4
  %3834 = icmp ult i32 %3833, %3831
  %3835 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3834, i32 noundef %3831, i32 noundef 8, i32 noundef %3833) #3
  %3836 = zext i1 %3835 to i8
  %3837 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3836, ptr %3837, align 1
  %3838 = trunc i32 %3833 to i8
  %3839 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3838)
  %3840 = and i8 %3839, 1
  %3841 = xor i8 %3840, 1
  %3842 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3841, ptr %3842, align 1
  %3843 = xor i32 %3833, %3831
  %3844 = xor i32 %3843, 8
  %3845 = trunc i32 %3844 to i8
  %3846 = lshr i8 %3845, 4
  %3847 = and i8 %3846, 1
  %3848 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3847, ptr %3848, align 1
  %3849 = icmp eq i32 %3833, 0
  %3850 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3849, i32 noundef %3831, i32 noundef 8, i32 noundef %3833) #3
  %3851 = zext i1 %3850 to i8
  %3852 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3851, ptr %3852, align 1
  %3853 = icmp slt i32 %3833, 0
  %3854 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3853, i32 noundef %3831, i32 noundef 8, i32 noundef %3833) #3
  %3855 = zext i1 %3854 to i8
  %3856 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3855, ptr %3856, align 1
  %3857 = lshr i32 %3843, 31
  %3858 = xor i32 %3833, 8
  %3859 = lshr i32 %3858, 31
  %3860 = add nuw nsw i32 %3857, %3859
  %3861 = icmp eq i32 %3860, 2
  %3862 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3861, i32 noundef %3831, i32 noundef 8, i32 noundef %3833) #3
  %3863 = zext i1 %3862 to i8
  %3864 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3863, ptr %3864, align 1
  store ptr %3832, ptr %MEMORY, align 4
  br label %3865

3865:                                             ; preds = %3828
  %3866 = load i32, ptr %NEXT_PC, align 4
  store i32 %3866, ptr %PC, align 4
  %3867 = add i32 %3866, 5
  store i32 %3867, ptr %NEXT_PC, align 4
  %3868 = load i32, ptr %EBP, align 4
  %3869 = load i32, ptr %SSBASE, align 4
  %3870 = sub i32 %3868, 20
  %3871 = add i32 %3870, %3869
  %3872 = load ptr, ptr %MEMORY, align 4
  %3873 = call float @__remill_read_memory_f32(ptr noundef %3872, i32 noundef %3871) #3
  store float %3873, ptr %XMM3, align 1
  %3874 = getelementptr inbounds nuw i8, ptr %XMM3, i32 4
  store float 0.000000e+00, ptr %3874, align 1
  %3875 = getelementptr inbounds nuw i8, ptr %XMM3, i32 8
  store float 0.000000e+00, ptr %3875, align 1
  %3876 = getelementptr inbounds nuw i8, ptr %XMM3, i32 12
  store float 0.000000e+00, ptr %3876, align 1
  store ptr %3872, ptr %MEMORY, align 4
  br label %3769

3877:                                             ; preds = %3769
  %3878 = load i32, ptr %NEXT_PC, align 4
  store i32 %3878, ptr %PC, align 4
  %3879 = add i32 %3878, 3
  store i32 %3879, ptr %NEXT_PC, align 4
  %3880 = load i32, ptr %EAX, align 4
  %3881 = load i32, ptr %ECX, align 4
  %3882 = load i32, ptr %DSBASE, align 4
  %3883 = mul i32 %3881, 4
  %3884 = add i32 %3880, %3883
  %3885 = add i32 %3884, %3882
  %3886 = load i32, ptr %ESI, align 4
  %3887 = load ptr, ptr %MEMORY, align 4
  %3888 = call noundef ptr @__remill_write_memory_32(ptr noundef %3887, i32 noundef %3885, i32 noundef %3886) #3
  store ptr %3888, ptr %MEMORY, align 4
  br label %3889

3889:                                             ; preds = %3877
  %3890 = load i32, ptr %NEXT_PC, align 4
  store i32 %3890, ptr %PC, align 4
  %3891 = add i32 %3890, 3
  store i32 %3891, ptr %NEXT_PC, align 4
  %3892 = load i32, ptr %EBX, align 4
  %3893 = load i32, ptr %DSBASE, align 4
  %3894 = add i32 %3892, 124
  %3895 = add i32 %3894, %3893
  %3896 = load i32, ptr %EBX, align 4
  %3897 = load i32, ptr %DSBASE, align 4
  %3898 = add i32 %3896, 124
  %3899 = add i32 %3898, %3897
  %3900 = load ptr, ptr %MEMORY, align 4
  %3901 = call noundef i32 @__remill_read_memory_32(ptr noundef %3900, i32 noundef %3899) #3
  %3902 = add i32 %3901, 1
  %3903 = call noundef ptr @__remill_write_memory_32(ptr noundef %3900, i32 noundef %3895, i32 noundef %3902) #3
  %3904 = trunc i32 %3902 to i8
  %3905 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3904)
  %3906 = and i8 %3905, 1
  %3907 = xor i8 %3906, 1
  %3908 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3907, ptr %3908, align 1
  %3909 = xor i32 %3902, %3901
  %3910 = trunc i32 %3909 to i8
  %3911 = lshr i8 %3910, 4
  %3912 = and i8 %3911, 1
  %3913 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3912, ptr %3913, align 1
  %3914 = icmp eq i32 %3902, 0
  %3915 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3914, i32 noundef %3901, i32 noundef 1, i32 noundef %3902) #3
  %3916 = zext i1 %3915 to i8
  %3917 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3916, ptr %3917, align 1
  %3918 = icmp slt i32 %3902, 0
  %3919 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3918, i32 noundef %3901, i32 noundef 1, i32 noundef %3902) #3
  %3920 = zext i1 %3919 to i8
  %3921 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3920, ptr %3921, align 1
  %3922 = lshr i32 %3909, 31
  %3923 = lshr i32 %3902, 31
  %3924 = add nuw nsw i32 %3922, %3923
  %3925 = icmp eq i32 %3924, 2
  %3926 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3925, i32 noundef %3901, i32 noundef 1, i32 noundef %3902) #3
  %3927 = zext i1 %3926 to i8
  %3928 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3927, ptr %3928, align 1
  store ptr %3903, ptr %MEMORY, align 4
  br label %3472

3929:                                             ; preds = %3472
  %3930 = load i32, ptr %NEXT_PC, align 4
  store i32 %3930, ptr %PC, align 4
  %3931 = add i32 %3930, 3
  store i32 %3931, ptr %NEXT_PC, align 4
  %3932 = load i32, ptr %EDI, align 4
  %3933 = load i32, ptr %EBX, align 4
  %3934 = load i32, ptr %DSBASE, align 4
  %3935 = add i32 %3933, 108
  %3936 = add i32 %3935, %3934
  %3937 = load ptr, ptr %MEMORY, align 4
  %3938 = call noundef i32 @__remill_read_memory_32(ptr noundef %3937, i32 noundef %3936) #3
  %3939 = sub i32 %3932, %3938
  %3940 = icmp ult i32 %3932, %3938
  %3941 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %3940, i32 noundef %3932, i32 noundef %3938, i32 noundef %3939) #3
  %3942 = zext i1 %3941 to i8
  %3943 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %3942, ptr %3943, align 1
  %3944 = trunc i32 %3939 to i8
  %3945 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %3944)
  %3946 = and i8 %3945, 1
  %3947 = xor i8 %3946, 1
  %3948 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %3947, ptr %3948, align 1
  %3949 = xor i32 %3939, %3932
  %3950 = xor i32 %3949, %3938
  %3951 = trunc i32 %3950 to i8
  %3952 = lshr i8 %3951, 4
  %3953 = and i8 %3952, 1
  %3954 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %3953, ptr %3954, align 1
  %3955 = icmp eq i32 %3932, %3938
  %3956 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %3955, i32 noundef %3932, i32 noundef %3938, i32 noundef %3939) #3
  %3957 = zext i1 %3956 to i8
  %3958 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %3957, ptr %3958, align 1
  %3959 = icmp slt i32 %3939, 0
  %3960 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %3959, i32 noundef %3932, i32 noundef %3938, i32 noundef %3939) #3
  %3961 = zext i1 %3960 to i8
  %3962 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %3961, ptr %3962, align 1
  %3963 = xor i32 %3938, %3932
  %3964 = lshr i32 %3963, 31
  %3965 = lshr i32 %3949, 31
  %3966 = add nuw nsw i32 %3965, %3964
  %3967 = icmp eq i32 %3966, 2
  %3968 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %3967, i32 noundef %3932, i32 noundef %3938, i32 noundef %3939) #3
  %3969 = zext i1 %3968 to i8
  %3970 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %3969, ptr %3970, align 1
  store ptr %3937, ptr %MEMORY, align 4
  br label %3971

3971:                                             ; preds = %3929
  %3972 = load i32, ptr %NEXT_PC, align 4
  store i32 %3972, ptr %PC, align 4
  %3973 = add i32 %3972, 6
  store i32 %3973, ptr %NEXT_PC, align 4
  %3974 = load i32, ptr %NEXT_PC, align 4
  %3975 = sub i32 %3974, 137
  %3976 = load i32, ptr %NEXT_PC, align 4
  %3977 = load ptr, ptr %MEMORY, align 4
  %3978 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %3979 = load i8, ptr %3978, align 1
  %3980 = icmp ne i8 %3979, 0
  %3981 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %3980) #4
  %3982 = zext i1 %3981 to i8
  store i8 %3982, ptr %BRANCH_TAKEN, align 1
  %3983 = select i1 %3981, i32 %3975, i32 %3976
  store i32 %3983, ptr %NEXT_PC, align 4
  store ptr %3977, ptr %MEMORY, align 4
  %3984 = load i8, ptr %BRANCH_TAKEN, align 1
  %3985 = icmp eq i8 %3984, 1
  br i1 %3985, label %3326, label %3986

3986:                                             ; preds = %3971
  %3987 = load i32, ptr %NEXT_PC, align 4
  store i32 %3987, ptr %PC, align 4
  %3988 = add i32 %3987, 3
  store i32 %3988, ptr %NEXT_PC, align 4
  %3989 = load i32, ptr %EBX, align 4
  %3990 = load i32, ptr %DSBASE, align 4
  %3991 = add i32 %3989, 124
  %3992 = add i32 %3991, %3990
  %3993 = load ptr, ptr %MEMORY, align 4
  %3994 = call noundef i32 @__remill_read_memory_32(ptr noundef %3993, i32 noundef %3992) #3
  store i32 %3994, ptr %ESI, align 4
  store ptr %3993, ptr %MEMORY, align 4
  br label %3223

3995:                                             ; preds = %3223
  %3996 = load i32, ptr %NEXT_PC, align 4
  store i32 %3996, ptr %PC, align 4
  %3997 = add i32 %3996, 3
  store i32 %3997, ptr %NEXT_PC, align 4
  %3998 = load i32, ptr %EBP, align 4
  %3999 = load i32, ptr %SSBASE, align 4
  %4000 = add i32 %3998, 8
  %4001 = add i32 %4000, %3999
  %4002 = load ptr, ptr %MEMORY, align 4
  %4003 = call noundef i32 @__remill_read_memory_32(ptr noundef %4002, i32 noundef %4001) #3
  store i32 %4003, ptr %ESI, align 4
  store ptr %4002, ptr %MEMORY, align 4
  br label %4004

4004:                                             ; preds = %3995
  %4005 = load i32, ptr %NEXT_PC, align 4
  store i32 %4005, ptr %PC, align 4
  %4006 = add i32 %4005, 6
  store i32 %4006, ptr %NEXT_PC, align 4
  %4007 = load i32, ptr %EBX, align 4
  %4008 = add i32 %4007, 128
  %4009 = load ptr, ptr %MEMORY, align 4
  store i32 %4008, ptr %EAX, align 4
  store ptr %4009, ptr %MEMORY, align 4
  br label %4010

4010:                                             ; preds = %4004
  %4011 = load i32, ptr %NEXT_PC, align 4
  store i32 %4011, ptr %PC, align 4
  %4012 = add i32 %4011, 1
  store i32 %4012, ptr %NEXT_PC, align 4
  %4013 = load i32, ptr %EAX, align 4
  %4014 = load ptr, ptr %MEMORY, align 4
  %4015 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4016 = load i32, ptr %4015, align 8
  %4017 = add i32 %4016, -4
  %4018 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4019 = load i32, ptr %4018, align 8
  %4020 = add i32 %4017, %4019
  %4021 = call noundef ptr @__remill_write_memory_32(ptr noundef %4014, i32 noundef %4020, i32 noundef %4013) #3
  store i32 %4017, ptr %4015, align 8
  store ptr %4021, ptr %MEMORY, align 4
  br label %4022

4022:                                             ; preds = %4010
  %4023 = load i32, ptr %NEXT_PC, align 4
  store i32 %4023, ptr %PC, align 4
  %4024 = add i32 %4023, 2
  store i32 %4024, ptr %NEXT_PC, align 4
  %4025 = load i32, ptr %ESI, align 4
  %4026 = load ptr, ptr %MEMORY, align 4
  store i32 %4025, ptr %ECX, align 4
  store ptr %4026, ptr %MEMORY, align 4
  br label %4027

4027:                                             ; preds = %4022
  %4028 = load i32, ptr %NEXT_PC, align 4
  store i32 %4028, ptr %PC, align 4
  %4029 = add i32 %4028, 5
  store i32 %4029, ptr %NEXT_PC, align 4
  %4030 = load i32, ptr %NEXT_PC, align 4
  %4031 = sub i32 %4030, 13502
  %4032 = load i32, ptr %NEXT_PC, align 4
  %4033 = load ptr, ptr %MEMORY, align 4
  %4034 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4035 = load i32, ptr %4034, align 8
  %4036 = add i32 %4035, -4
  %4037 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4038 = load i32, ptr %4037, align 8
  %4039 = add i32 %4036, %4038
  %4040 = call noundef ptr @__remill_write_memory_32(ptr noundef %4033, i32 noundef %4039, i32 noundef %4032) #3
  store i32 %4036, ptr %4034, align 8
  %4041 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %4031, ptr %4041, align 8
  store i32 %4031, ptr %NEXT_PC, align 4
  store i32 %4032, ptr %RETURN_PC, align 4
  store ptr %4040, ptr %MEMORY, align 4
  %4042 = load ptr, ptr %MEMORY, align 4
  %4043 = load i32, ptr %PC, align 4
  %4044 = call ptr @sub_418a50(ptr %state, i32 %4043, ptr %4042)
  %4045 = load i32, ptr %RETURN_PC, align 4
  store i32 %4045, ptr %NEXT_PC, align 4
  br label %4046

4046:                                             ; preds = %4027
  %4047 = load i32, ptr %NEXT_PC, align 4
  store i32 %4047, ptr %PC, align 4
  %4048 = add i32 %4047, 7
  store i32 %4048, ptr %NEXT_PC, align 4
  %4049 = load i32, ptr %EBP, align 4
  %4050 = load i32, ptr %SSBASE, align 4
  %4051 = sub i32 %4049, 4
  %4052 = add i32 %4051, %4050
  %4053 = load ptr, ptr %MEMORY, align 4
  %4054 = call noundef ptr @__remill_write_memory_32(ptr noundef %4053, i32 noundef %4052, i32 noundef 0) #3
  store ptr %4054, ptr %MEMORY, align 4
  br label %4055

4055:                                             ; preds = %4046
  %4056 = load i32, ptr %NEXT_PC, align 4
  store i32 %4056, ptr %PC, align 4
  %4057 = add i32 %4056, 3
  store i32 %4057, ptr %NEXT_PC, align 4
  %4058 = load i32, ptr %EBX, align 4
  %4059 = load i32, ptr %DSBASE, align 4
  %4060 = add i32 %4058, 124
  %4061 = add i32 %4060, %4059
  %4062 = load ptr, ptr %MEMORY, align 4
  %4063 = call noundef i32 @__remill_read_memory_32(ptr noundef %4062, i32 noundef %4061) #3
  store i32 %4063, ptr %EAX, align 4
  store ptr %4062, ptr %MEMORY, align 4
  br label %4064

4064:                                             ; preds = %4055
  %4065 = load i32, ptr %NEXT_PC, align 4
  store i32 %4065, ptr %PC, align 4
  %4066 = add i32 %4065, 7
  store i32 %4066, ptr %NEXT_PC, align 4
  %4067 = load i32, ptr %EBP, align 4
  %4068 = load i32, ptr %SSBASE, align 4
  %4069 = sub i32 %4067, 48
  %4070 = add i32 %4069, %4068
  %4071 = load ptr, ptr %MEMORY, align 4
  %4072 = call noundef ptr @__remill_write_memory_32(ptr noundef %4071, i32 noundef %4070, i32 noundef 1) #3
  store ptr %4072, ptr %MEMORY, align 4
  br label %4073

4073:                                             ; preds = %4064
  %4074 = load i32, ptr %NEXT_PC, align 4
  store i32 %4074, ptr %PC, align 4
  %4075 = add i32 %4074, 3
  store i32 %4075, ptr %NEXT_PC, align 4
  %4076 = load i32, ptr %ESI, align 4
  %4077 = load i32, ptr %DSBASE, align 4
  %4078 = add i32 %4076, 8
  %4079 = add i32 %4078, %4077
  %4080 = load i32, ptr %EAX, align 4
  %4081 = load ptr, ptr %MEMORY, align 4
  %4082 = call noundef i32 @__remill_read_memory_32(ptr noundef %4081, i32 noundef %4079) #3
  %4083 = sub i32 %4082, %4080
  %4084 = icmp ult i32 %4082, %4080
  %4085 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4084, i32 noundef %4082, i32 noundef %4080, i32 noundef %4083) #3
  %4086 = zext i1 %4085 to i8
  %4087 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4086, ptr %4087, align 1
  %4088 = trunc i32 %4083 to i8
  %4089 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4088)
  %4090 = and i8 %4089, 1
  %4091 = xor i8 %4090, 1
  %4092 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4091, ptr %4092, align 1
  %4093 = xor i32 %4083, %4082
  %4094 = xor i32 %4093, %4080
  %4095 = trunc i32 %4094 to i8
  %4096 = lshr i8 %4095, 4
  %4097 = and i8 %4096, 1
  %4098 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4097, ptr %4098, align 1
  %4099 = icmp eq i32 %4082, %4080
  %4100 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4099, i32 noundef %4082, i32 noundef %4080, i32 noundef %4083) #3
  %4101 = zext i1 %4100 to i8
  %4102 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4101, ptr %4102, align 1
  %4103 = icmp slt i32 %4083, 0
  %4104 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4103, i32 noundef %4082, i32 noundef %4080, i32 noundef %4083) #3
  %4105 = zext i1 %4104 to i8
  %4106 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4105, ptr %4106, align 1
  %4107 = xor i32 %4082, %4080
  %4108 = lshr i32 %4107, 31
  %4109 = lshr i32 %4093, 31
  %4110 = add nuw nsw i32 %4109, %4108
  %4111 = icmp eq i32 %4110, 2
  %4112 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4111, i32 noundef %4082, i32 noundef %4080, i32 noundef %4083) #3
  %4113 = zext i1 %4112 to i8
  %4114 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4113, ptr %4114, align 1
  store ptr %4081, ptr %MEMORY, align 4
  br label %4115

4115:                                             ; preds = %4073
  %4116 = load i32, ptr %NEXT_PC, align 4
  store i32 %4116, ptr %PC, align 4
  %4117 = add i32 %4116, 2
  store i32 %4117, ptr %NEXT_PC, align 4
  %4118 = load i32, ptr %NEXT_PC, align 4
  %4119 = add i32 %4118, 18
  %4120 = load i32, ptr %NEXT_PC, align 4
  %4121 = load ptr, ptr %MEMORY, align 4
  %4122 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4123 = load i8, ptr %4122, align 1
  %4124 = icmp eq i8 %4123, 0
  %4125 = call zeroext i1 @__remill_compare_uge(i1 noundef zeroext %4124) #4
  %4126 = zext i1 %4125 to i8
  store i8 %4126, ptr %BRANCH_TAKEN, align 1
  %4127 = select i1 %4125, i32 %4119, i32 %4120
  store i32 %4127, ptr %NEXT_PC, align 4
  store ptr %4121, ptr %MEMORY, align 4
  %4128 = load i8, ptr %BRANCH_TAKEN, align 1
  %4129 = icmp eq i8 %4128, 1
  br i1 %4129, label %4130, label %4157

4130:                                             ; preds = %4207, %4115
  %4131 = load i32, ptr %NEXT_PC, align 4
  store i32 %4131, ptr %PC, align 4
  %4132 = add i32 %4131, 3
  store i32 %4132, ptr %NEXT_PC, align 4
  %4133 = load i32, ptr %EAX, align 4
  %4134 = load ptr, ptr %MEMORY, align 4
  %4135 = shl i32 %4133, 1
  %4136 = call zeroext i8 @__remill_undefined_8() #4
  %4137 = icmp ne i8 %4136, 0
  %4138 = shl i32 %4135, 1
  store i32 %4138, ptr %EAX, align 4
  %4139 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4140 = lshr i32 %4135, 31
  %4141 = trunc nuw nsw i32 %4140 to i8
  store i8 %4141, ptr %4139, align 1
  %4142 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %4143 = trunc i32 %4138 to i8
  %4144 = call range(i8 0, 8) i8 @llvm.ctpop.i8(i8 %4143)
  %4145 = and i8 %4144, 1
  %4146 = xor i8 %4145, 1
  store i8 %4146, ptr %4142, align 1
  %4147 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %4148 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4148, ptr %4147, align 1
  %4149 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4150 = icmp eq i32 %4138, 0
  %4151 = zext i1 %4150 to i8
  store i8 %4151, ptr %4149, align 1
  %4152 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %4153 = lshr i32 %4138, 31
  %4154 = trunc nuw nsw i32 %4153 to i8
  store i8 %4154, ptr %4152, align 1
  %4155 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %4156 = zext i1 %4137 to i8
  store i8 %4156, ptr %4155, align 1
  store ptr %4134, ptr %MEMORY, align 4
  br label %4244

4157:                                             ; preds = %4115
  %4158 = load i32, ptr %NEXT_PC, align 4
  store i32 %4158, ptr %PC, align 4
  %4159 = add i32 %4158, 5
  store i32 %4159, ptr %NEXT_PC, align 4
  %4160 = load ptr, ptr %MEMORY, align 4
  %4161 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4162 = load i32, ptr %4161, align 8
  %4163 = add i32 %4162, -4
  %4164 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4165 = load i32, ptr %4164, align 8
  %4166 = add i32 %4163, %4165
  %4167 = call noundef ptr @__remill_write_memory_32(ptr noundef %4160, i32 noundef %4166, i32 noundef 11790456) #3
  store i32 %4163, ptr %4161, align 8
  store ptr %4167, ptr %MEMORY, align 4
  br label %4168

4168:                                             ; preds = %4157
  %4169 = load i32, ptr %NEXT_PC, align 4
  store i32 %4169, ptr %PC, align 4
  %4170 = add i32 %4169, 2
  store i32 %4170, ptr %NEXT_PC, align 4
  %4171 = load ptr, ptr %MEMORY, align 4
  %4172 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4173 = load i32, ptr %4172, align 8
  %4174 = add i32 %4173, -4
  %4175 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4176 = load i32, ptr %4175, align 8
  %4177 = add i32 %4174, %4176
  %4178 = call noundef ptr @__remill_write_memory_32(ptr noundef %4171, i32 noundef %4177, i32 noundef 16) #3
  store i32 %4174, ptr %4172, align 8
  store ptr %4178, ptr %MEMORY, align 4
  br label %4179

4179:                                             ; preds = %4168
  %4180 = load i32, ptr %NEXT_PC, align 4
  store i32 %4180, ptr %PC, align 4
  %4181 = add i32 %4180, 5
  store i32 %4181, ptr %NEXT_PC, align 4
  %4182 = load i32, ptr %NEXT_PC, align 4
  %4183 = add i32 %4182, 6352112
  %4184 = load i32, ptr %NEXT_PC, align 4
  %4185 = load ptr, ptr %MEMORY, align 4
  %4186 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4187 = load i32, ptr %4186, align 8
  %4188 = add i32 %4187, -4
  %4189 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4190 = load i32, ptr %4189, align 8
  %4191 = add i32 %4188, %4190
  %4192 = call noundef ptr @__remill_write_memory_32(ptr noundef %4185, i32 noundef %4191, i32 noundef %4184) #3
  store i32 %4188, ptr %4186, align 8
  %4193 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %4183, ptr %4193, align 8
  store i32 %4183, ptr %NEXT_PC, align 4
  store i32 %4184, ptr %RETURN_PC, align 4
  store ptr %4192, ptr %MEMORY, align 4
  %4194 = load ptr, ptr %MEMORY, align 4
  %4195 = load i32, ptr %PC, align 4
  %4196 = call ptr @sub_a2ac20(ptr %state, i32 %4195, ptr %4194)
  %4197 = load i32, ptr %RETURN_PC, align 4
  store i32 %4197, ptr %NEXT_PC, align 4
  br label %4198

4198:                                             ; preds = %4179
  %4199 = load i32, ptr %NEXT_PC, align 4
  store i32 %4199, ptr %PC, align 4
  %4200 = add i32 %4199, 3
  store i32 %4200, ptr %NEXT_PC, align 4
  %4201 = load i32, ptr %EBX, align 4
  %4202 = load i32, ptr %DSBASE, align 4
  %4203 = add i32 %4201, 124
  %4204 = add i32 %4203, %4202
  %4205 = load ptr, ptr %MEMORY, align 4
  %4206 = call noundef i32 @__remill_read_memory_32(ptr noundef %4205, i32 noundef %4204) #3
  store i32 %4206, ptr %EAX, align 4
  store ptr %4205, ptr %MEMORY, align 4
  br label %4207

4207:                                             ; preds = %4198
  %4208 = load i32, ptr %NEXT_PC, align 4
  store i32 %4208, ptr %PC, align 4
  %4209 = add i32 %4208, 3
  store i32 %4209, ptr %NEXT_PC, align 4
  %4210 = load i32, ptr %ESP, align 4
  %4211 = load ptr, ptr %MEMORY, align 4
  %4212 = add i32 8, %4210
  store i32 %4212, ptr %ESP, align 4
  %4213 = icmp ult i32 %4212, %4210
  %4214 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4213, i32 noundef %4210, i32 noundef 8, i32 noundef %4212) #3
  %4215 = zext i1 %4214 to i8
  %4216 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4215, ptr %4216, align 1
  %4217 = trunc i32 %4212 to i8
  %4218 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4217)
  %4219 = and i8 %4218, 1
  %4220 = xor i8 %4219, 1
  %4221 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4220, ptr %4221, align 1
  %4222 = xor i32 %4212, %4210
  %4223 = xor i32 %4222, 8
  %4224 = trunc i32 %4223 to i8
  %4225 = lshr i8 %4224, 4
  %4226 = and i8 %4225, 1
  %4227 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4226, ptr %4227, align 1
  %4228 = icmp eq i32 %4212, 0
  %4229 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4228, i32 noundef %4210, i32 noundef 8, i32 noundef %4212) #3
  %4230 = zext i1 %4229 to i8
  %4231 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4230, ptr %4231, align 1
  %4232 = icmp slt i32 %4212, 0
  %4233 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4232, i32 noundef %4210, i32 noundef 8, i32 noundef %4212) #3
  %4234 = zext i1 %4233 to i8
  %4235 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4234, ptr %4235, align 1
  %4236 = lshr i32 %4222, 31
  %4237 = xor i32 %4212, 8
  %4238 = lshr i32 %4237, 31
  %4239 = add nuw nsw i32 %4236, %4238
  %4240 = icmp eq i32 %4239, 2
  %4241 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4240, i32 noundef %4210, i32 noundef 8, i32 noundef %4212) #3
  %4242 = zext i1 %4241 to i8
  %4243 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4242, ptr %4243, align 1
  store ptr %4211, ptr %MEMORY, align 4
  br label %4130

4244:                                             ; preds = %4130
  %4245 = load i32, ptr %NEXT_PC, align 4
  store i32 %4245, ptr %PC, align 4
  %4246 = add i32 %4245, 1
  store i32 %4246, ptr %NEXT_PC, align 4
  %4247 = load i32, ptr %EAX, align 4
  %4248 = load ptr, ptr %MEMORY, align 4
  %4249 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4250 = load i32, ptr %4249, align 8
  %4251 = add i32 %4250, -4
  %4252 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4253 = load i32, ptr %4252, align 8
  %4254 = add i32 %4251, %4253
  %4255 = call noundef ptr @__remill_write_memory_32(ptr noundef %4248, i32 noundef %4254, i32 noundef %4247) #3
  store i32 %4251, ptr %4249, align 8
  store ptr %4255, ptr %MEMORY, align 4
  br label %4256

4256:                                             ; preds = %4244
  %4257 = load i32, ptr %NEXT_PC, align 4
  store i32 %4257, ptr %PC, align 4
  %4258 = add i32 %4257, 3
  store i32 %4258, ptr %NEXT_PC, align 4
  %4259 = load i32, ptr %EBX, align 4
  %4260 = load i32, ptr %DSBASE, align 4
  %4261 = add i32 %4259, 116
  %4262 = add i32 %4261, %4260
  %4263 = load ptr, ptr %MEMORY, align 4
  %4264 = call noundef i32 @__remill_read_memory_32(ptr noundef %4263, i32 noundef %4262) #3
  %4265 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4266 = load i32, ptr %4265, align 8
  %4267 = add i32 %4266, -4
  %4268 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4269 = load i32, ptr %4268, align 8
  %4270 = add i32 %4267, %4269
  %4271 = call noundef ptr @__remill_write_memory_32(ptr noundef %4263, i32 noundef %4270, i32 noundef %4264) #3
  store i32 %4267, ptr %4265, align 8
  store ptr %4271, ptr %MEMORY, align 4
  br label %4272

4272:                                             ; preds = %4256
  %4273 = load i32, ptr %NEXT_PC, align 4
  store i32 %4273, ptr %PC, align 4
  %4274 = add i32 %4273, 3
  store i32 %4274, ptr %NEXT_PC, align 4
  %4275 = load i32, ptr %ESI, align 4
  %4276 = load i32, ptr %DSBASE, align 4
  %4277 = add i32 %4275, 4
  %4278 = add i32 %4277, %4276
  %4279 = load ptr, ptr %MEMORY, align 4
  %4280 = call noundef i32 @__remill_read_memory_32(ptr noundef %4279, i32 noundef %4278) #3
  %4281 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4282 = load i32, ptr %4281, align 8
  %4283 = add i32 %4282, -4
  %4284 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4285 = load i32, ptr %4284, align 8
  %4286 = add i32 %4283, %4285
  %4287 = call noundef ptr @__remill_write_memory_32(ptr noundef %4279, i32 noundef %4286, i32 noundef %4280) #3
  store i32 %4283, ptr %4281, align 8
  store ptr %4287, ptr %MEMORY, align 4
  br label %4288

4288:                                             ; preds = %4272
  %4289 = load i32, ptr %NEXT_PC, align 4
  store i32 %4289, ptr %PC, align 4
  %4290 = add i32 %4289, 5
  store i32 %4290, ptr %NEXT_PC, align 4
  %4291 = load i32, ptr %NEXT_PC, align 4
  %4292 = add i32 %4291, 7296394
  %4293 = load i32, ptr %NEXT_PC, align 4
  %4294 = load ptr, ptr %MEMORY, align 4
  %4295 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4296 = load i32, ptr %4295, align 8
  %4297 = add i32 %4296, -4
  %4298 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4299 = load i32, ptr %4298, align 8
  %4300 = add i32 %4297, %4299
  %4301 = call noundef ptr @__remill_write_memory_32(ptr noundef %4294, i32 noundef %4300, i32 noundef %4293) #3
  store i32 %4297, ptr %4295, align 8
  %4302 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %4292, ptr %4302, align 8
  store i32 %4292, ptr %NEXT_PC, align 4
  store i32 %4293, ptr %RETURN_PC, align 4
  store ptr %4301, ptr %MEMORY, align 4
  %4303 = load ptr, ptr %MEMORY, align 4
  %4304 = load i32, ptr %PC, align 4
  %4305 = call ptr @sub_b114cf(ptr %state, i32 %4304, ptr %4303)
  %4306 = load i32, ptr %RETURN_PC, align 4
  store i32 %4306, ptr %NEXT_PC, align 4
  br label %4307

4307:                                             ; preds = %4288
  %4308 = load i32, ptr %NEXT_PC, align 4
  store i32 %4308, ptr %PC, align 4
  %4309 = add i32 %4308, 3
  store i32 %4309, ptr %NEXT_PC, align 4
  %4310 = load i32, ptr %EBX, align 4
  %4311 = load i32, ptr %DSBASE, align 4
  %4312 = add i32 %4310, 124
  %4313 = add i32 %4312, %4311
  %4314 = load ptr, ptr %MEMORY, align 4
  %4315 = call noundef i32 @__remill_read_memory_32(ptr noundef %4314, i32 noundef %4313) #3
  store i32 %4315, ptr %EAX, align 4
  store ptr %4314, ptr %MEMORY, align 4
  br label %4316

4316:                                             ; preds = %4307
  %4317 = load i32, ptr %NEXT_PC, align 4
  store i32 %4317, ptr %PC, align 4
  %4318 = add i32 %4317, 3
  store i32 %4318, ptr %NEXT_PC, align 4
  %4319 = load i32, ptr %ESP, align 4
  %4320 = load ptr, ptr %MEMORY, align 4
  %4321 = add i32 12, %4319
  store i32 %4321, ptr %ESP, align 4
  %4322 = icmp ult i32 %4321, %4319
  %4323 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4322, i32 noundef %4319, i32 noundef 12, i32 noundef %4321) #3
  %4324 = zext i1 %4323 to i8
  %4325 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4324, ptr %4325, align 1
  %4326 = trunc i32 %4321 to i8
  %4327 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4326)
  %4328 = and i8 %4327, 1
  %4329 = xor i8 %4328, 1
  %4330 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4329, ptr %4330, align 1
  %4331 = xor i32 %4321, %4319
  %4332 = xor i32 %4331, 12
  %4333 = trunc i32 %4332 to i8
  %4334 = lshr i8 %4333, 4
  %4335 = and i8 %4334, 1
  %4336 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4335, ptr %4336, align 1
  %4337 = icmp eq i32 %4321, 0
  %4338 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4337, i32 noundef %4319, i32 noundef 12, i32 noundef %4321) #3
  %4339 = zext i1 %4338 to i8
  %4340 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4339, ptr %4340, align 1
  %4341 = icmp slt i32 %4321, 0
  %4342 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4341, i32 noundef %4319, i32 noundef 12, i32 noundef %4321) #3
  %4343 = zext i1 %4342 to i8
  %4344 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4343, ptr %4344, align 1
  %4345 = lshr i32 %4331, 31
  %4346 = xor i32 %4321, 12
  %4347 = lshr i32 %4346, 31
  %4348 = add nuw nsw i32 %4345, %4347
  %4349 = icmp eq i32 %4348, 2
  %4350 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4349, i32 noundef %4319, i32 noundef 12, i32 noundef %4321) #3
  %4351 = zext i1 %4350 to i8
  %4352 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4351, ptr %4352, align 1
  store ptr %4320, ptr %MEMORY, align 4
  br label %4353

4353:                                             ; preds = %4316
  %4354 = load i32, ptr %NEXT_PC, align 4
  store i32 %4354, ptr %PC, align 4
  %4355 = add i32 %4354, 3
  store i32 %4355, ptr %NEXT_PC, align 4
  %4356 = load i32, ptr %ESI, align 4
  %4357 = load i32, ptr %DSBASE, align 4
  %4358 = add i32 %4356, 12
  %4359 = add i32 %4358, %4357
  %4360 = load i32, ptr %EAX, align 4
  %4361 = load ptr, ptr %MEMORY, align 4
  %4362 = call noundef ptr @__remill_write_memory_32(ptr noundef %4361, i32 noundef %4359, i32 noundef %4360) #3
  store ptr %4362, ptr %MEMORY, align 4
  br label %4363

4363:                                             ; preds = %4353
  %4364 = load i32, ptr %NEXT_PC, align 4
  store i32 %4364, ptr %PC, align 4
  %4365 = add i32 %4364, 5
  store i32 %4365, ptr %NEXT_PC, align 4
  %4366 = load i32, ptr %NEXT_PC, align 4
  %4367 = add i32 %4366, 6735133
  %4368 = load i32, ptr %NEXT_PC, align 4
  %4369 = load ptr, ptr %MEMORY, align 4
  %4370 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %4371 = load i32, ptr %4370, align 8
  %4372 = add i32 %4371, -4
  %4373 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %4374 = load i32, ptr %4373, align 8
  %4375 = add i32 %4372, %4374
  %4376 = call noundef ptr @__remill_write_memory_32(ptr noundef %4369, i32 noundef %4375, i32 noundef %4368) #3
  store i32 %4372, ptr %4370, align 8
  %4377 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %4367, ptr %4377, align 8
  store i32 %4367, ptr %NEXT_PC, align 4
  store i32 %4368, ptr %RETURN_PC, align 4
  store ptr %4376, ptr %MEMORY, align 4
  %4378 = load ptr, ptr %MEMORY, align 4
  %4379 = load i32, ptr %PC, align 4
  %4380 = call ptr @sub_a88470(ptr %state, i32 %4379, ptr %4378)
  %4381 = load i32, ptr %RETURN_PC, align 4
  store i32 %4381, ptr %NEXT_PC, align 4
  br label %4382

4382:                                             ; preds = %4363
  %4383 = load i32, ptr %NEXT_PC, align 4
  store i32 %4383, ptr %PC, align 4
  %4384 = add i32 %4383, 2
  store i32 %4384, ptr %NEXT_PC, align 4
  %4385 = load i32, ptr %EDX, align 4
  %4386 = load ptr, ptr %MEMORY, align 4
  store i32 %4385, ptr %EBX, align 4
  store ptr %4386, ptr %MEMORY, align 4
  br label %4387

4387:                                             ; preds = %4382
  %4388 = load i32, ptr %NEXT_PC, align 4
  store i32 %4388, ptr %PC, align 4
  %4389 = add i32 %4388, 2
  store i32 %4389, ptr %NEXT_PC, align 4
  %4390 = load i32, ptr %EAX, align 4
  %4391 = load ptr, ptr %MEMORY, align 4
  store i32 %4390, ptr %ECX, align 4
  store ptr %4391, ptr %MEMORY, align 4
  br label %4392

4392:                                             ; preds = %4387
  %4393 = load i32, ptr %NEXT_PC, align 4
  store i32 %4393, ptr %PC, align 4
  %4394 = add i32 %4393, 5
  store i32 %4394, ptr %NEXT_PC, align 4
  %4395 = load ptr, ptr %MEMORY, align 4
  store i32 -675924773, ptr %EDX, align 4
  store ptr %4395, ptr %MEMORY, align 4
  br label %4396

4396:                                             ; preds = %4392
  %4397 = load i32, ptr %NEXT_PC, align 4
  store i32 %4397, ptr %PC, align 4
  %4398 = add i32 %4397, 3
  store i32 %4398, ptr %NEXT_PC, align 4
  %4399 = load i32, ptr %EBP, align 4
  %4400 = load i32, ptr %SSBASE, align 4
  %4401 = add i32 %4399, 16
  %4402 = add i32 %4401, %4400
  %4403 = load i32, ptr %EBX, align 4
  %4404 = load ptr, ptr %MEMORY, align 4
  %4405 = call noundef ptr @__remill_write_memory_32(ptr noundef %4404, i32 noundef %4402, i32 noundef %4403) #3
  store ptr %4405, ptr %MEMORY, align 4
  br label %4406

4406:                                             ; preds = %4396
  %4407 = load i32, ptr %NEXT_PC, align 4
  store i32 %4407, ptr %PC, align 4
  %4408 = add i32 %4407, 2
  store i32 %4408, ptr %NEXT_PC, align 4
  %4409 = load i32, ptr %EDX, align 4
  %4410 = load ptr, ptr %MEMORY, align 4
  %4411 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %4412 = load i32, ptr %4411, align 8
  %4413 = zext i32 %4412 to i64
  %4414 = zext i32 %4409 to i64
  %4415 = mul nuw i64 %4413, %4414
  %4416 = trunc i64 %4415 to i32
  store i32 %4416, ptr %4411, align 8
  %4417 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %4418 = lshr i64 %4415, 32
  %4419 = trunc nuw i64 %4418 to i32
  store i32 %4419, ptr %4417, align 8
  %4420 = icmp ugt i64 %4415, 4294967295
  %4421 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4420, i32 noundef %4412, i32 noundef %4409, i64 noundef range(i64 0, -8589934590) %4415) #3
  %4422 = zext i1 %4421 to i8
  %4423 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4422, ptr %4423, align 1
  %4424 = call zeroext i8 @__remill_undefined_8() #3
  %4425 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4424, ptr %4425, align 1
  %4426 = call zeroext i8 @__remill_undefined_8() #3
  %4427 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4426, ptr %4427, align 1
  %4428 = call zeroext i8 @__remill_undefined_8() #3
  %4429 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4428, ptr %4429, align 1
  %4430 = call zeroext i8 @__remill_undefined_8() #3
  %4431 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4430, ptr %4431, align 1
  %4432 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4422, ptr %4432, align 1
  store ptr %4410, ptr %MEMORY, align 4
  br label %4433

4433:                                             ; preds = %4406
  %4434 = load i32, ptr %NEXT_PC, align 4
  store i32 %4434, ptr %PC, align 4
  %4435 = add i32 %4434, 5
  store i32 %4435, ptr %NEXT_PC, align 4
  %4436 = load ptr, ptr %MEMORY, align 4
  store i32 1125899906, ptr %EDI, align 4
  store ptr %4436, ptr %MEMORY, align 4
  br label %4437

4437:                                             ; preds = %4433
  %4438 = load i32, ptr %NEXT_PC, align 4
  store i32 %4438, ptr %PC, align 4
  %4439 = add i32 %4438, 3
  store i32 %4439, ptr %NEXT_PC, align 4
  %4440 = load i32, ptr %EBP, align 4
  %4441 = load i32, ptr %SSBASE, align 4
  %4442 = sub i32 %4440, 60
  %4443 = add i32 %4442, %4441
  %4444 = load i32, ptr %EAX, align 4
  %4445 = load ptr, ptr %MEMORY, align 4
  %4446 = call noundef ptr @__remill_write_memory_32(ptr noundef %4445, i32 noundef %4443, i32 noundef %4444) #3
  store ptr %4446, ptr %MEMORY, align 4
  br label %4447

4447:                                             ; preds = %4437
  %4448 = load i32, ptr %NEXT_PC, align 4
  store i32 %4448, ptr %PC, align 4
  %4449 = add i32 %4448, 2
  store i32 %4449, ptr %NEXT_PC, align 4
  %4450 = load i32, ptr %EDX, align 4
  %4451 = load ptr, ptr %MEMORY, align 4
  store i32 %4450, ptr %ESI, align 4
  store ptr %4451, ptr %MEMORY, align 4
  br label %4452

4452:                                             ; preds = %4447
  %4453 = load i32, ptr %NEXT_PC, align 4
  store i32 %4453, ptr %PC, align 4
  %4454 = add i32 %4453, 2
  store i32 %4454, ptr %NEXT_PC, align 4
  %4455 = load i32, ptr %ECX, align 4
  %4456 = load ptr, ptr %MEMORY, align 4
  store i32 %4455, ptr %EAX, align 4
  store ptr %4456, ptr %MEMORY, align 4
  br label %4457

4457:                                             ; preds = %4452
  %4458 = load i32, ptr %NEXT_PC, align 4
  store i32 %4458, ptr %PC, align 4
  %4459 = add i32 %4458, 5
  store i32 %4459, ptr %NEXT_PC, align 4
  %4460 = load ptr, ptr %MEMORY, align 4
  store i32 -675924773, ptr %ECX, align 4
  store ptr %4460, ptr %MEMORY, align 4
  br label %4461

4461:                                             ; preds = %4457
  %4462 = load i32, ptr %NEXT_PC, align 4
  store i32 %4462, ptr %PC, align 4
  %4463 = add i32 %4462, 2
  store i32 %4463, ptr %NEXT_PC, align 4
  %4464 = load i32, ptr %EDI, align 4
  %4465 = load ptr, ptr %MEMORY, align 4
  %4466 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %4467 = load i32, ptr %4466, align 8
  %4468 = zext i32 %4467 to i64
  %4469 = zext i32 %4464 to i64
  %4470 = mul nuw i64 %4468, %4469
  %4471 = trunc i64 %4470 to i32
  store i32 %4471, ptr %4466, align 8
  %4472 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %4473 = lshr i64 %4470, 32
  %4474 = trunc nuw i64 %4473 to i32
  store i32 %4474, ptr %4472, align 8
  %4475 = icmp ugt i64 %4470, 4294967295
  %4476 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4475, i32 noundef %4467, i32 noundef %4464, i64 noundef range(i64 0, -8589934590) %4470) #3
  %4477 = zext i1 %4476 to i8
  %4478 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4477, ptr %4478, align 1
  %4479 = call zeroext i8 @__remill_undefined_8() #3
  %4480 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4479, ptr %4480, align 1
  %4481 = call zeroext i8 @__remill_undefined_8() #3
  %4482 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4481, ptr %4482, align 1
  %4483 = call zeroext i8 @__remill_undefined_8() #3
  %4484 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4483, ptr %4484, align 1
  %4485 = call zeroext i8 @__remill_undefined_8() #3
  %4486 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4485, ptr %4486, align 1
  %4487 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4477, ptr %4487, align 1
  store ptr %4465, ptr %MEMORY, align 4
  br label %4488

4488:                                             ; preds = %4461
  %4489 = load i32, ptr %NEXT_PC, align 4
  store i32 %4489, ptr %PC, align 4
  %4490 = add i32 %4489, 2
  store i32 %4490, ptr %NEXT_PC, align 4
  %4491 = load i32, ptr %EAX, align 4
  %4492 = load ptr, ptr %MEMORY, align 4
  store i32 %4491, ptr %EDI, align 4
  store ptr %4492, ptr %MEMORY, align 4
  br label %4493

4493:                                             ; preds = %4488
  %4494 = load i32, ptr %NEXT_PC, align 4
  store i32 %4494, ptr %PC, align 4
  %4495 = add i32 %4494, 3
  store i32 %4495, ptr %NEXT_PC, align 4
  %4496 = load i32, ptr %EBP, align 4
  %4497 = load i32, ptr %SSBASE, align 4
  %4498 = add i32 %4496, 12
  %4499 = add i32 %4498, %4497
  %4500 = load i32, ptr %EDX, align 4
  %4501 = load ptr, ptr %MEMORY, align 4
  %4502 = call noundef ptr @__remill_write_memory_32(ptr noundef %4501, i32 noundef %4499, i32 noundef %4500) #3
  store ptr %4502, ptr %MEMORY, align 4
  br label %4503

4503:                                             ; preds = %4493
  %4504 = load i32, ptr %NEXT_PC, align 4
  store i32 %4504, ptr %PC, align 4
  %4505 = add i32 %4504, 2
  store i32 %4505, ptr %NEXT_PC, align 4
  %4506 = load i32, ptr %EBX, align 4
  %4507 = load ptr, ptr %MEMORY, align 4
  store i32 %4506, ptr %EAX, align 4
  store ptr %4507, ptr %MEMORY, align 4
  br label %4508

4508:                                             ; preds = %4503
  %4509 = load i32, ptr %NEXT_PC, align 4
  store i32 %4509, ptr %PC, align 4
  %4510 = add i32 %4509, 2
  store i32 %4510, ptr %NEXT_PC, align 4
  %4511 = load i32, ptr %ECX, align 4
  %4512 = load ptr, ptr %MEMORY, align 4
  %4513 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %4514 = load i32, ptr %4513, align 8
  %4515 = zext i32 %4514 to i64
  %4516 = zext i32 %4511 to i64
  %4517 = mul nuw i64 %4515, %4516
  %4518 = trunc i64 %4517 to i32
  store i32 %4518, ptr %4513, align 8
  %4519 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %4520 = lshr i64 %4517, 32
  %4521 = trunc nuw i64 %4520 to i32
  store i32 %4521, ptr %4519, align 8
  %4522 = icmp ugt i64 %4517, 4294967295
  %4523 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4522, i32 noundef %4514, i32 noundef %4511, i64 noundef range(i64 0, -8589934590) %4517) #3
  %4524 = zext i1 %4523 to i8
  %4525 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4524, ptr %4525, align 1
  %4526 = call zeroext i8 @__remill_undefined_8() #3
  %4527 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4526, ptr %4527, align 1
  %4528 = call zeroext i8 @__remill_undefined_8() #3
  %4529 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4528, ptr %4529, align 1
  %4530 = call zeroext i8 @__remill_undefined_8() #3
  %4531 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4530, ptr %4531, align 1
  %4532 = call zeroext i8 @__remill_undefined_8() #3
  %4533 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4532, ptr %4533, align 1
  %4534 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4524, ptr %4534, align 1
  store ptr %4512, ptr %MEMORY, align 4
  br label %4535

4535:                                             ; preds = %4508
  %4536 = load i32, ptr %NEXT_PC, align 4
  store i32 %4536, ptr %PC, align 4
  %4537 = add i32 %4536, 2
  store i32 %4537, ptr %NEXT_PC, align 4
  %4538 = load i32, ptr %EDX, align 4
  %4539 = load ptr, ptr %MEMORY, align 4
  store i32 %4538, ptr %EBX, align 4
  store ptr %4539, ptr %MEMORY, align 4
  br label %4540

4540:                                             ; preds = %4535
  %4541 = load i32, ptr %NEXT_PC, align 4
  store i32 %4541, ptr %PC, align 4
  %4542 = add i32 %4541, 2
  store i32 %4542, ptr %NEXT_PC, align 4
  %4543 = load i32, ptr %EAX, align 4
  %4544 = load ptr, ptr %MEMORY, align 4
  store i32 %4543, ptr %ECX, align 4
  store ptr %4544, ptr %MEMORY, align 4
  br label %4545

4545:                                             ; preds = %4540
  %4546 = load i32, ptr %NEXT_PC, align 4
  store i32 %4546, ptr %PC, align 4
  %4547 = add i32 %4546, 3
  store i32 %4547, ptr %NEXT_PC, align 4
  %4548 = load i32, ptr %EBP, align 4
  %4549 = load i32, ptr %SSBASE, align 4
  %4550 = add i32 %4548, 16
  %4551 = add i32 %4550, %4549
  %4552 = load ptr, ptr %MEMORY, align 4
  %4553 = call noundef i32 @__remill_read_memory_32(ptr noundef %4552, i32 noundef %4551) #3
  store i32 %4553, ptr %EAX, align 4
  store ptr %4552, ptr %MEMORY, align 4
  br label %4554

4554:                                             ; preds = %4545
  %4555 = load i32, ptr %NEXT_PC, align 4
  store i32 %4555, ptr %PC, align 4
  %4556 = add i32 %4555, 5
  store i32 %4556, ptr %NEXT_PC, align 4
  %4557 = load ptr, ptr %MEMORY, align 4
  store i32 1125899906, ptr %EDX, align 4
  store ptr %4557, ptr %MEMORY, align 4
  br label %4558

4558:                                             ; preds = %4554
  %4559 = load i32, ptr %NEXT_PC, align 4
  store i32 %4559, ptr %PC, align 4
  %4560 = add i32 %4559, 2
  store i32 %4560, ptr %NEXT_PC, align 4
  %4561 = load i32, ptr %EDX, align 4
  %4562 = load ptr, ptr %MEMORY, align 4
  %4563 = getelementptr inbounds nuw i8, ptr %state, i32 2216
  %4564 = load i32, ptr %4563, align 8
  %4565 = zext i32 %4564 to i64
  %4566 = zext i32 %4561 to i64
  %4567 = mul nuw i64 %4565, %4566
  %4568 = trunc i64 %4567 to i32
  store i32 %4568, ptr %4563, align 8
  %4569 = getelementptr inbounds nuw i8, ptr %state, i32 2264
  %4570 = lshr i64 %4567, 32
  %4571 = trunc nuw i64 %4570 to i32
  store i32 %4571, ptr %4569, align 8
  %4572 = icmp ugt i64 %4567, 4294967295
  %4573 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4572, i32 noundef %4564, i32 noundef %4561, i64 noundef range(i64 0, -8589934590) %4567) #3
  %4574 = zext i1 %4573 to i8
  %4575 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4574, ptr %4575, align 1
  %4576 = call zeroext i8 @__remill_undefined_8() #3
  %4577 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4576, ptr %4577, align 1
  %4578 = call zeroext i8 @__remill_undefined_8() #3
  %4579 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4578, ptr %4579, align 1
  %4580 = call zeroext i8 @__remill_undefined_8() #3
  %4581 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4580, ptr %4581, align 1
  %4582 = call zeroext i8 @__remill_undefined_8() #3
  %4583 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4582, ptr %4583, align 1
  %4584 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4574, ptr %4584, align 1
  store ptr %4562, ptr %MEMORY, align 4
  br label %4585

4585:                                             ; preds = %4558
  %4586 = load i32, ptr %NEXT_PC, align 4
  store i32 %4586, ptr %PC, align 4
  %4587 = add i32 %4586, 2
  store i32 %4587, ptr %NEXT_PC, align 4
  %4588 = load i32, ptr %ECX, align 4
  %4589 = load i32, ptr %ESI, align 4
  %4590 = load ptr, ptr %MEMORY, align 4
  %4591 = add i32 %4589, %4588
  store i32 %4591, ptr %ECX, align 4
  %4592 = icmp ult i32 %4591, %4588
  %4593 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4592, i32 noundef %4588, i32 noundef %4589, i32 noundef %4591) #3
  %4594 = zext i1 %4593 to i8
  %4595 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4594, ptr %4595, align 1
  %4596 = trunc i32 %4591 to i8
  %4597 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4596)
  %4598 = and i8 %4597, 1
  %4599 = xor i8 %4598, 1
  %4600 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4599, ptr %4600, align 1
  %4601 = xor i32 %4591, %4588
  %4602 = xor i32 %4601, %4589
  %4603 = trunc i32 %4602 to i8
  %4604 = lshr i8 %4603, 4
  %4605 = and i8 %4604, 1
  %4606 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4605, ptr %4606, align 1
  %4607 = icmp eq i32 %4591, 0
  %4608 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4607, i32 noundef %4588, i32 noundef %4589, i32 noundef %4591) #3
  %4609 = zext i1 %4608 to i8
  %4610 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4609, ptr %4610, align 1
  %4611 = icmp slt i32 %4591, 0
  %4612 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4611, i32 noundef %4588, i32 noundef %4589, i32 noundef %4591) #3
  %4613 = zext i1 %4612 to i8
  %4614 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4613, ptr %4614, align 1
  %4615 = lshr i32 %4601, 31
  %4616 = xor i32 %4591, %4589
  %4617 = lshr i32 %4616, 31
  %4618 = add nuw nsw i32 %4615, %4617
  %4619 = icmp eq i32 %4618, 2
  %4620 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4619, i32 noundef %4588, i32 noundef %4589, i32 noundef %4591) #3
  %4621 = zext i1 %4620 to i8
  %4622 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4621, ptr %4622, align 1
  store ptr %4590, ptr %MEMORY, align 4
  br label %4623

4623:                                             ; preds = %4585
  %4624 = load i32, ptr %NEXT_PC, align 4
  store i32 %4624, ptr %PC, align 4
  %4625 = add i32 %4624, 3
  store i32 %4625, ptr %NEXT_PC, align 4
  %4626 = load i32, ptr %EBP, align 4
  %4627 = load i32, ptr %SSBASE, align 4
  %4628 = add i32 %4626, 16
  %4629 = add i32 %4628, %4627
  %4630 = load i32, ptr %EAX, align 4
  %4631 = load ptr, ptr %MEMORY, align 4
  %4632 = call noundef ptr @__remill_write_memory_32(ptr noundef %4631, i32 noundef %4629, i32 noundef %4630) #3
  store ptr %4632, ptr %MEMORY, align 4
  br label %4633

4633:                                             ; preds = %4623
  %4634 = load i32, ptr %NEXT_PC, align 4
  store i32 %4634, ptr %PC, align 4
  %4635 = add i32 %4634, 3
  store i32 %4635, ptr %NEXT_PC, align 4
  %4636 = load i32, ptr %EBX, align 4
  %4637 = load ptr, ptr %MEMORY, align 4
  %4638 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4639 = load i8, ptr %4638, align 1
  %4640 = zext i8 %4639 to i32
  %4641 = add i32 %4636, %4640
  store i32 %4641, ptr %EBX, align 4
  %4642 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %4636, i32 noundef 0, i32 noundef %4636) #3
  br i1 %4642, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit, label %4643

4643:                                             ; preds = %4633
  %4644 = icmp ult i32 %4641, %4636
  %4645 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4644, i32 noundef %4636, i32 noundef range(i32 0, 256) %4640, i32 noundef %4641) #3
  %4646 = zext i1 %4645 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit: ; preds = %4643, %4633
  %4647 = phi i8 [ 1, %4633 ], [ %4646, %4643 ]
  store i8 %4647, ptr %4638, align 1
  %4648 = trunc i32 %4641 to i8
  %4649 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4648)
  %4650 = and i8 %4649, 1
  %4651 = xor i8 %4650, 1
  %4652 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4651, ptr %4652, align 1
  %4653 = xor i32 %4641, %4636
  %4654 = trunc i32 %4653 to i8
  %4655 = lshr i8 %4654, 4
  %4656 = and i8 %4655, 1
  %4657 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4656, ptr %4657, align 1
  %4658 = icmp eq i32 %4641, 0
  %4659 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4658, i32 noundef %4636, i32 noundef 0, i32 noundef %4641) #3
  %4660 = zext i1 %4659 to i8
  %4661 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4660, ptr %4661, align 1
  %4662 = icmp slt i32 %4641, 0
  %4663 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4662, i32 noundef %4636, i32 noundef 0, i32 noundef %4641) #3
  %4664 = zext i1 %4663 to i8
  %4665 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4664, ptr %4665, align 1
  %4666 = lshr i32 %4653, 31
  %4667 = lshr i32 %4641, 31
  %4668 = add nuw nsw i32 %4666, %4667
  %4669 = icmp eq i32 %4668, 2
  %4670 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4669, i32 noundef %4636, i32 noundef 0, i32 noundef %4641) #3
  %4671 = zext i1 %4670 to i8
  %4672 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4671, ptr %4672, align 1
  store ptr %4637, ptr %MEMORY, align 4
  br label %4673

4673:                                             ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit
  %4674 = load i32, ptr %NEXT_PC, align 4
  store i32 %4674, ptr %PC, align 4
  %4675 = add i32 %4674, 2
  store i32 %4675, ptr %NEXT_PC, align 4
  %4676 = load i32, ptr %EDI, align 4
  %4677 = load i32, ptr %ECX, align 4
  %4678 = load ptr, ptr %MEMORY, align 4
  %4679 = add i32 %4677, %4676
  store i32 %4679, ptr %EDI, align 4
  %4680 = icmp ult i32 %4679, %4676
  %4681 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4680, i32 noundef %4676, i32 noundef %4677, i32 noundef %4679) #3
  %4682 = zext i1 %4681 to i8
  %4683 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4682, ptr %4683, align 1
  %4684 = trunc i32 %4679 to i8
  %4685 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4684)
  %4686 = and i8 %4685, 1
  %4687 = xor i8 %4686, 1
  %4688 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4687, ptr %4688, align 1
  %4689 = xor i32 %4679, %4676
  %4690 = xor i32 %4689, %4677
  %4691 = trunc i32 %4690 to i8
  %4692 = lshr i8 %4691, 4
  %4693 = and i8 %4692, 1
  %4694 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4693, ptr %4694, align 1
  %4695 = icmp eq i32 %4679, 0
  %4696 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4695, i32 noundef %4676, i32 noundef %4677, i32 noundef %4679) #3
  %4697 = zext i1 %4696 to i8
  %4698 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4697, ptr %4698, align 1
  %4699 = icmp slt i32 %4679, 0
  %4700 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4699, i32 noundef %4676, i32 noundef %4677, i32 noundef %4679) #3
  %4701 = zext i1 %4700 to i8
  %4702 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4701, ptr %4702, align 1
  %4703 = lshr i32 %4689, 31
  %4704 = xor i32 %4679, %4677
  %4705 = lshr i32 %4704, 31
  %4706 = add nuw nsw i32 %4703, %4705
  %4707 = icmp eq i32 %4706, 2
  %4708 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4707, i32 noundef %4676, i32 noundef %4677, i32 noundef %4679) #3
  %4709 = zext i1 %4708 to i8
  %4710 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4709, ptr %4710, align 1
  store ptr %4678, ptr %MEMORY, align 4
  br label %4711

4711:                                             ; preds = %4673
  %4712 = load i32, ptr %NEXT_PC, align 4
  store i32 %4712, ptr %PC, align 4
  %4713 = add i32 %4712, 3
  store i32 %4713, ptr %NEXT_PC, align 4
  %4714 = load i32, ptr %EBP, align 4
  %4715 = load i32, ptr %SSBASE, align 4
  %4716 = add i32 %4714, 12
  %4717 = add i32 %4716, %4715
  %4718 = load ptr, ptr %MEMORY, align 4
  %4719 = call noundef i32 @__remill_read_memory_32(ptr noundef %4718, i32 noundef %4717) #3
  store i32 %4719, ptr %ECX, align 4
  store ptr %4718, ptr %MEMORY, align 4
  br label %4720

4720:                                             ; preds = %4711
  %4721 = load i32, ptr %NEXT_PC, align 4
  store i32 %4721, ptr %PC, align 4
  %4722 = add i32 %4721, 3
  store i32 %4722, ptr %NEXT_PC, align 4
  %4723 = load i32, ptr %ECX, align 4
  %4724 = load ptr, ptr %MEMORY, align 4
  %4725 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4726 = load i8, ptr %4725, align 1
  %4727 = zext i8 %4726 to i32
  %4728 = add i32 %4723, %4727
  store i32 %4728, ptr %ECX, align 4
  %4729 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %4723, i32 noundef 0, i32 noundef %4723) #3
  br i1 %4729, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit3, label %4730

4730:                                             ; preds = %4720
  %4731 = icmp ult i32 %4728, %4723
  %4732 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4731, i32 noundef %4723, i32 noundef range(i32 0, 256) %4727, i32 noundef %4728) #3
  %4733 = zext i1 %4732 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit3

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit3: ; preds = %4730, %4720
  %4734 = phi i8 [ 1, %4720 ], [ %4733, %4730 ]
  store i8 %4734, ptr %4725, align 1
  %4735 = trunc i32 %4728 to i8
  %4736 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4735)
  %4737 = and i8 %4736, 1
  %4738 = xor i8 %4737, 1
  %4739 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4738, ptr %4739, align 1
  %4740 = xor i32 %4728, %4723
  %4741 = trunc i32 %4740 to i8
  %4742 = lshr i8 %4741, 4
  %4743 = and i8 %4742, 1
  %4744 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4743, ptr %4744, align 1
  %4745 = icmp eq i32 %4728, 0
  %4746 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4745, i32 noundef %4723, i32 noundef 0, i32 noundef %4728) #3
  %4747 = zext i1 %4746 to i8
  %4748 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4747, ptr %4748, align 1
  %4749 = icmp slt i32 %4728, 0
  %4750 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4749, i32 noundef %4723, i32 noundef 0, i32 noundef %4728) #3
  %4751 = zext i1 %4750 to i8
  %4752 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4751, ptr %4752, align 1
  %4753 = lshr i32 %4740, 31
  %4754 = lshr i32 %4728, 31
  %4755 = add nuw nsw i32 %4753, %4754
  %4756 = icmp eq i32 %4755, 2
  %4757 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4756, i32 noundef %4723, i32 noundef 0, i32 noundef %4728) #3
  %4758 = zext i1 %4757 to i8
  %4759 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4758, ptr %4759, align 1
  store ptr %4724, ptr %MEMORY, align 4
  br label %4760

4760:                                             ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EE2InIjEEEP6MemoryS8_R5StateT_T0_T1_.exit3
  %4761 = load i32, ptr %NEXT_PC, align 4
  store i32 %4761, ptr %PC, align 4
  %4762 = add i32 %4761, 3
  store i32 %4762, ptr %NEXT_PC, align 4
  %4763 = load i32, ptr %EBP, align 4
  %4764 = load i32, ptr %SSBASE, align 4
  %4765 = sub i32 %4763, 60
  %4766 = add i32 %4765, %4764
  %4767 = load i32, ptr %EDI, align 4
  %4768 = load ptr, ptr %MEMORY, align 4
  %4769 = call noundef ptr @__remill_write_memory_32(ptr noundef %4768, i32 noundef %4766, i32 noundef %4767) #3
  store ptr %4769, ptr %MEMORY, align 4
  br label %4770

4770:                                             ; preds = %4760
  %4771 = load i32, ptr %NEXT_PC, align 4
  store i32 %4771, ptr %PC, align 4
  %4772 = add i32 %4771, 2
  store i32 %4772, ptr %NEXT_PC, align 4
  %4773 = load i32, ptr %EAX, align 4
  %4774 = load i32, ptr %EAX, align 4
  %4775 = load ptr, ptr %MEMORY, align 4
  %4776 = xor i32 %4774, %4773
  store i32 %4776, ptr %EAX, align 4
  %4777 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %4777, align 1
  %4778 = trunc i32 %4776 to i8
  %4779 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4778)
  %4780 = and i8 %4779, 1
  %4781 = xor i8 %4780, 1
  %4782 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4781, ptr %4782, align 1
  %4783 = icmp eq i32 %4773, %4774
  %4784 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4783, i32 noundef %4773, i32 noundef %4774, i32 noundef %4776) #3
  %4785 = zext i1 %4784 to i8
  %4786 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4785, ptr %4786, align 1
  %4787 = icmp slt i32 %4776, 0
  %4788 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4787, i32 noundef %4773, i32 noundef %4774, i32 noundef %4776) #3
  %4789 = zext i1 %4788 to i8
  %4790 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4789, ptr %4790, align 1
  %4791 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %4791, align 1
  %4792 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %4792, align 1
  %4793 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4793, ptr %4792, align 1
  store ptr %4775, ptr %MEMORY, align 4
  br label %4794

4794:                                             ; preds = %4770
  %4795 = load i32, ptr %NEXT_PC, align 4
  store i32 %4795, ptr %PC, align 4
  %4796 = add i32 %4795, 2
  store i32 %4796, ptr %NEXT_PC, align 4
  %4797 = load i32, ptr %EBX, align 4
  %4798 = load i32, ptr %ECX, align 4
  %4799 = load ptr, ptr %MEMORY, align 4
  %4800 = add i32 %4798, %4797
  store i32 %4800, ptr %EBX, align 4
  %4801 = icmp ult i32 %4800, %4797
  %4802 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4801, i32 noundef %4797, i32 noundef %4798, i32 noundef %4800) #3
  %4803 = zext i1 %4802 to i8
  %4804 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4803, ptr %4804, align 1
  %4805 = trunc i32 %4800 to i8
  %4806 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4805)
  %4807 = and i8 %4806, 1
  %4808 = xor i8 %4807, 1
  %4809 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4808, ptr %4809, align 1
  %4810 = xor i32 %4800, %4797
  %4811 = xor i32 %4810, %4798
  %4812 = trunc i32 %4811 to i8
  %4813 = lshr i8 %4812, 4
  %4814 = and i8 %4813, 1
  %4815 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4814, ptr %4815, align 1
  %4816 = icmp eq i32 %4800, 0
  %4817 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4816, i32 noundef %4797, i32 noundef %4798, i32 noundef %4800) #3
  %4818 = zext i1 %4817 to i8
  %4819 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4818, ptr %4819, align 1
  %4820 = icmp slt i32 %4800, 0
  %4821 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4820, i32 noundef %4797, i32 noundef %4798, i32 noundef %4800) #3
  %4822 = zext i1 %4821 to i8
  %4823 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4822, ptr %4823, align 1
  %4824 = lshr i32 %4810, 31
  %4825 = xor i32 %4800, %4798
  %4826 = lshr i32 %4825, 31
  %4827 = add nuw nsw i32 %4824, %4826
  %4828 = icmp eq i32 %4827, 2
  %4829 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4828, i32 noundef %4797, i32 noundef %4798, i32 noundef %4800) #3
  %4830 = zext i1 %4829 to i8
  %4831 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4830, ptr %4831, align 1
  store ptr %4799, ptr %MEMORY, align 4
  br label %4832

4832:                                             ; preds = %4794
  %4833 = load i32, ptr %NEXT_PC, align 4
  store i32 %4833, ptr %PC, align 4
  %4834 = add i32 %4833, 3
  store i32 %4834, ptr %NEXT_PC, align 4
  %4835 = load i32, ptr %EBP, align 4
  %4836 = load i32, ptr %SSBASE, align 4
  %4837 = add i32 %4835, 16
  %4838 = add i32 %4837, %4836
  %4839 = load ptr, ptr %MEMORY, align 4
  %4840 = call noundef i32 @__remill_read_memory_32(ptr noundef %4839, i32 noundef %4838) #3
  store i32 %4840, ptr %ECX, align 4
  store ptr %4839, ptr %MEMORY, align 4
  br label %4841

4841:                                             ; preds = %4832
  %4842 = load i32, ptr %NEXT_PC, align 4
  store i32 %4842, ptr %PC, align 4
  %4843 = add i32 %4842, 2
  store i32 %4843, ptr %NEXT_PC, align 4
  %4844 = load i32, ptr %EAX, align 4
  %4845 = load i32, ptr %EAX, align 4
  %4846 = load ptr, ptr %MEMORY, align 4
  %4847 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4848 = load i8, ptr %4847, align 1
  %4849 = zext i8 %4848 to i32
  %4850 = add i32 %4845, %4844
  %4851 = add i32 %4850, %4849
  store i32 %4851, ptr %EAX, align 4
  %4852 = icmp ult i32 %4850, %4844
  %4853 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4852, i32 noundef %4844, i32 noundef %4845, i32 noundef %4850) #3
  br i1 %4853, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit2, label %4854

4854:                                             ; preds = %4841
  %4855 = icmp ult i32 %4851, %4850
  %4856 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4855, i32 noundef %4850, i32 noundef range(i32 0, 256) %4849, i32 noundef %4851) #3
  %4857 = zext i1 %4856 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit2

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit2: ; preds = %4854, %4841
  %4858 = phi i8 [ 1, %4841 ], [ %4857, %4854 ]
  store i8 %4858, ptr %4847, align 1
  %4859 = trunc i32 %4851 to i8
  %4860 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4859)
  %4861 = and i8 %4860, 1
  %4862 = xor i8 %4861, 1
  %4863 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4862, ptr %4863, align 1
  %4864 = xor i32 %4851, %4844
  %4865 = xor i32 %4864, %4845
  %4866 = trunc i32 %4865 to i8
  %4867 = lshr i8 %4866, 4
  %4868 = and i8 %4867, 1
  %4869 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4868, ptr %4869, align 1
  %4870 = icmp eq i32 %4851, 0
  %4871 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4870, i32 noundef %4844, i32 noundef %4845, i32 noundef %4851) #3
  %4872 = zext i1 %4871 to i8
  %4873 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4872, ptr %4873, align 1
  %4874 = icmp slt i32 %4851, 0
  %4875 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4874, i32 noundef %4844, i32 noundef %4845, i32 noundef %4851) #3
  %4876 = zext i1 %4875 to i8
  %4877 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4876, ptr %4877, align 1
  %4878 = lshr i32 %4864, 31
  %4879 = xor i32 %4851, %4845
  %4880 = lshr i32 %4879, 31
  %4881 = add nuw nsw i32 %4878, %4880
  %4882 = icmp eq i32 %4881, 2
  %4883 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4882, i32 noundef %4844, i32 noundef %4845, i32 noundef %4851) #3
  %4884 = zext i1 %4883 to i8
  %4885 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4884, ptr %4885, align 1
  store ptr %4846, ptr %MEMORY, align 4
  br label %4886

4886:                                             ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit2
  %4887 = load i32, ptr %NEXT_PC, align 4
  store i32 %4887, ptr %PC, align 4
  %4888 = add i32 %4887, 2
  store i32 %4888, ptr %NEXT_PC, align 4
  %4889 = load i32, ptr %ECX, align 4
  %4890 = load i32, ptr %EBX, align 4
  %4891 = load ptr, ptr %MEMORY, align 4
  %4892 = add i32 %4890, %4889
  store i32 %4892, ptr %ECX, align 4
  %4893 = icmp ult i32 %4892, %4889
  %4894 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4893, i32 noundef %4889, i32 noundef %4890, i32 noundef %4892) #3
  %4895 = zext i1 %4894 to i8
  %4896 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %4895, ptr %4896, align 1
  %4897 = trunc i32 %4892 to i8
  %4898 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4897)
  %4899 = and i8 %4898, 1
  %4900 = xor i8 %4899, 1
  %4901 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4900, ptr %4901, align 1
  %4902 = xor i32 %4892, %4889
  %4903 = xor i32 %4902, %4890
  %4904 = trunc i32 %4903 to i8
  %4905 = lshr i8 %4904, 4
  %4906 = and i8 %4905, 1
  %4907 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4906, ptr %4907, align 1
  %4908 = icmp eq i32 %4892, 0
  %4909 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4908, i32 noundef %4889, i32 noundef %4890, i32 noundef %4892) #3
  %4910 = zext i1 %4909 to i8
  %4911 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4910, ptr %4911, align 1
  %4912 = icmp slt i32 %4892, 0
  %4913 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4912, i32 noundef %4889, i32 noundef %4890, i32 noundef %4892) #3
  %4914 = zext i1 %4913 to i8
  %4915 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4914, ptr %4915, align 1
  %4916 = lshr i32 %4902, 31
  %4917 = xor i32 %4892, %4890
  %4918 = lshr i32 %4917, 31
  %4919 = add nuw nsw i32 %4916, %4918
  %4920 = icmp eq i32 %4919, 2
  %4921 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4920, i32 noundef %4889, i32 noundef %4890, i32 noundef %4892) #3
  %4922 = zext i1 %4921 to i8
  %4923 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4922, ptr %4923, align 1
  store ptr %4891, ptr %MEMORY, align 4
  br label %4924

4924:                                             ; preds = %4886
  %4925 = load i32, ptr %NEXT_PC, align 4
  store i32 %4925, ptr %PC, align 4
  %4926 = add i32 %4925, 2
  store i32 %4926, ptr %NEXT_PC, align 4
  %4927 = load i32, ptr %EDX, align 4
  %4928 = load i32, ptr %EAX, align 4
  %4929 = load ptr, ptr %MEMORY, align 4
  %4930 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4931 = load i8, ptr %4930, align 1
  %4932 = zext i8 %4931 to i32
  %4933 = add i32 %4928, %4927
  %4934 = add i32 %4933, %4932
  store i32 %4934, ptr %EDX, align 4
  %4935 = icmp ult i32 %4933, %4927
  %4936 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4935, i32 noundef %4927, i32 noundef %4928, i32 noundef %4933) #3
  br i1 %4936, label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit, label %4937

4937:                                             ; preds = %4924
  %4938 = icmp ult i32 %4934, %4933
  %4939 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %4938, i32 noundef %4933, i32 noundef range(i32 0, 256) %4932, i32 noundef %4934) #3
  %4940 = zext i1 %4939 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit: ; preds = %4937, %4924
  %4941 = phi i8 [ 1, %4924 ], [ %4940, %4937 ]
  store i8 %4941, ptr %4930, align 1
  %4942 = trunc i32 %4934 to i8
  %4943 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4942)
  %4944 = and i8 %4943, 1
  %4945 = xor i8 %4944, 1
  %4946 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %4945, ptr %4946, align 1
  %4947 = xor i32 %4934, %4927
  %4948 = xor i32 %4947, %4928
  %4949 = trunc i32 %4948 to i8
  %4950 = lshr i8 %4949, 4
  %4951 = and i8 %4950, 1
  %4952 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %4951, ptr %4952, align 1
  %4953 = icmp eq i32 %4934, 0
  %4954 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %4953, i32 noundef %4927, i32 noundef %4928, i32 noundef %4934) #3
  %4955 = zext i1 %4954 to i8
  %4956 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %4955, ptr %4956, align 1
  %4957 = icmp slt i32 %4934, 0
  %4958 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %4957, i32 noundef %4927, i32 noundef %4928, i32 noundef %4934) #3
  %4959 = zext i1 %4958 to i8
  %4960 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %4959, ptr %4960, align 1
  %4961 = lshr i32 %4947, 31
  %4962 = xor i32 %4934, %4928
  %4963 = lshr i32 %4962, 31
  %4964 = add nuw nsw i32 %4961, %4963
  %4965 = icmp eq i32 %4964, 2
  %4966 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %4965, i32 noundef %4927, i32 noundef %4928, i32 noundef %4934) #3
  %4967 = zext i1 %4966 to i8
  %4968 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %4967, ptr %4968, align 1
  store ptr %4929, ptr %MEMORY, align 4
  br label %4969

4969:                                             ; preds = %_ZN12_GLOBAL__N_13ADCI3RnWIjE2RnIjLb1EES4_EEP6MemoryS6_R5StateT_T0_T1_.exit
  %4970 = load i32, ptr %NEXT_PC, align 4
  store i32 %4970, ptr %PC, align 4
  %4971 = add i32 %4970, 3
  store i32 %4971, ptr %NEXT_PC, align 4
  %4972 = load i32, ptr %EBP, align 4
  %4973 = load i32, ptr %SSBASE, align 4
  %4974 = add i32 %4972, 8
  %4975 = add i32 %4974, %4973
  %4976 = load ptr, ptr %MEMORY, align 4
  %4977 = call noundef i32 @__remill_read_memory_32(ptr noundef %4976, i32 noundef %4975) #3
  store i32 %4977, ptr %EAX, align 4
  store ptr %4976, ptr %MEMORY, align 4
  br label %4978

4978:                                             ; preds = %4969
  %4979 = load i32, ptr %NEXT_PC, align 4
  store i32 %4979, ptr %PC, align 4
  %4980 = add i32 %4979, 4
  store i32 %4980, ptr %NEXT_PC, align 4
  %4981 = load i32, ptr %ECX, align 4
  %4982 = load i32, ptr %EDX, align 4
  %4983 = load ptr, ptr %MEMORY, align 4
  %4984 = call i32 @llvm.fshr.i32(i32 %4982, i32 %4981, i32 18)
  store i32 %4984, ptr %ECX, align 4
  %4985 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %4986 = lshr i32 %4981, 17
  %4987 = trunc i32 %4986 to i8
  %4988 = and i8 %4987, 1
  store i8 %4988, ptr %4985, align 1
  %4989 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %4990 = trunc i32 %4984 to i8
  %4991 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %4990)
  %4992 = and i8 %4991, 1
  %4993 = xor i8 %4992, 1
  store i8 %4993, ptr %4989, align 1
  %4994 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %4995 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %4995, ptr %4994, align 1
  %4996 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %4997 = icmp eq i32 %4984, 0
  %4998 = zext i1 %4997 to i8
  store i8 %4998, ptr %4996, align 1
  %4999 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %5000 = lshr i32 %4984, 31
  %5001 = trunc nuw nsw i32 %5000 to i8
  store i8 %5001, ptr %4999, align 1
  %5002 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %5003 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %5003, ptr %5002, align 1
  store ptr %4983, ptr %MEMORY, align 4
  br label %5004

5004:                                             ; preds = %4978
  %5005 = load i32, ptr %NEXT_PC, align 4
  store i32 %5005, ptr %PC, align 4
  %5006 = add i32 %5005, 3
  store i32 %5006, ptr %NEXT_PC, align 4
  %5007 = load i32, ptr %EDX, align 4
  %5008 = load ptr, ptr %MEMORY, align 4
  %5009 = lshr i32 %5007, 17
  %5010 = call zeroext i8 @__remill_undefined_8() #4
  %5011 = icmp ne i8 %5010, 0
  %5012 = lshr i32 %5009, 1
  store i32 %5012, ptr %EDX, align 4
  %5013 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %5014 = trunc i32 %5009 to i8
  %5015 = and i8 %5014, 1
  store i8 %5015, ptr %5013, align 1
  %5016 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %5017 = trunc i32 %5012 to i8
  %5018 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5017)
  %5019 = and i8 %5018, 1
  %5020 = xor i8 %5019, 1
  store i8 %5020, ptr %5016, align 1
  %5021 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %5022 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %5022, ptr %5021, align 1
  %5023 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %5024 = icmp eq i32 %5012, 0
  %5025 = zext i1 %5024 to i8
  store i8 %5025, ptr %5023, align 1
  %5026 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %5026, align 1
  %5027 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %5028 = zext i1 %5011 to i8
  store i8 %5028, ptr %5027, align 1
  store ptr %5008, ptr %MEMORY, align 4
  br label %5029

5029:                                             ; preds = %5004
  %5030 = load i32, ptr %NEXT_PC, align 4
  store i32 %5030, ptr %PC, align 4
  %5031 = add i32 %5030, 3
  store i32 %5031, ptr %NEXT_PC, align 4
  %5032 = load i32, ptr %ECX, align 4
  %5033 = load i32, ptr %EBP, align 4
  %5034 = load i32, ptr %SSBASE, align 4
  %5035 = sub i32 %5033, 24
  %5036 = add i32 %5035, %5034
  %5037 = load ptr, ptr %MEMORY, align 4
  %5038 = call noundef i32 @__remill_read_memory_32(ptr noundef %5037, i32 noundef %5036) #3
  %5039 = sub i32 %5032, %5038
  store i32 %5039, ptr %ECX, align 4
  %5040 = icmp ult i32 %5032, %5038
  %5041 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %5040, i32 noundef %5032, i32 noundef %5038, i32 noundef %5039) #3
  %5042 = zext i1 %5041 to i8
  %5043 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %5042, ptr %5043, align 1
  %5044 = trunc i32 %5039 to i8
  %5045 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5044)
  %5046 = and i8 %5045, 1
  %5047 = xor i8 %5046, 1
  %5048 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %5047, ptr %5048, align 1
  %5049 = xor i32 %5039, %5032
  %5050 = xor i32 %5049, %5038
  %5051 = trunc i32 %5050 to i8
  %5052 = lshr i8 %5051, 4
  %5053 = and i8 %5052, 1
  %5054 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %5053, ptr %5054, align 1
  %5055 = icmp eq i32 %5032, %5038
  %5056 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %5055, i32 noundef %5032, i32 noundef %5038, i32 noundef %5039) #3
  %5057 = zext i1 %5056 to i8
  %5058 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %5057, ptr %5058, align 1
  %5059 = icmp slt i32 %5039, 0
  %5060 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %5059, i32 noundef %5032, i32 noundef %5038, i32 noundef %5039) #3
  %5061 = zext i1 %5060 to i8
  %5062 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %5061, ptr %5062, align 1
  %5063 = xor i32 %5038, %5032
  %5064 = lshr i32 %5063, 31
  %5065 = lshr i32 %5049, 31
  %5066 = add nuw nsw i32 %5065, %5064
  %5067 = icmp eq i32 %5066, 2
  %5068 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %5067, i32 noundef %5032, i32 noundef %5038, i32 noundef %5039) #3
  %5069 = zext i1 %5068 to i8
  %5070 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %5069, ptr %5070, align 1
  store ptr %5037, ptr %MEMORY, align 4
  br label %5071

5071:                                             ; preds = %5029
  %5072 = load i32, ptr %NEXT_PC, align 4
  store i32 %5072, ptr %PC, align 4
  %5073 = add i32 %5072, 3
  store i32 %5073, ptr %NEXT_PC, align 4
  %5074 = load i32, ptr %EDX, align 4
  %5075 = load i32, ptr %EBP, align 4
  %5076 = load i32, ptr %SSBASE, align 4
  %5077 = sub i32 %5075, 32
  %5078 = add i32 %5077, %5076
  %5079 = load ptr, ptr %MEMORY, align 4
  %5080 = call noundef i32 @__remill_read_memory_32(ptr noundef %5079, i32 noundef %5078) #3
  %5081 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %5082 = load i8, ptr %5081, align 1
  %5083 = zext i8 %5082 to i32
  %5084 = sub i32 %5074, %5080
  %5085 = sub i32 %5084, %5083
  store i32 %5085, ptr %EDX, align 4
  %5086 = icmp ult i32 %5074, %5080
  %5087 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %5086, i32 noundef %5074, i32 noundef %5080, i32 noundef %5084) #3
  br i1 %5087, label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EE2MnIjEEEP6MemoryS8_R5StateT_T0_T1_.exit, label %5088

5088:                                             ; preds = %5071
  %5089 = icmp ult i32 %5084, %5083
  %5090 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %5089, i32 noundef %5084, i32 noundef range(i32 0, 256) %5083, i32 noundef %5085) #3
  %5091 = zext i1 %5090 to i8
  br label %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EE2MnIjEEEP6MemoryS8_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EE2MnIjEEEP6MemoryS8_R5StateT_T0_T1_.exit: ; preds = %5088, %5071
  %5092 = phi i8 [ 1, %5071 ], [ %5091, %5088 ]
  store i8 %5092, ptr %5081, align 1
  %5093 = trunc i32 %5085 to i8
  %5094 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5093)
  %5095 = and i8 %5094, 1
  %5096 = xor i8 %5095, 1
  %5097 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %5096, ptr %5097, align 1
  %5098 = xor i32 %5085, %5074
  %5099 = xor i32 %5098, %5080
  %5100 = trunc i32 %5099 to i8
  %5101 = lshr i8 %5100, 4
  %5102 = and i8 %5101, 1
  %5103 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %5102, ptr %5103, align 1
  %5104 = icmp eq i32 %5084, %5083
  %5105 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %5104, i32 noundef %5074, i32 noundef %5080, i32 noundef %5085) #3
  %5106 = zext i1 %5105 to i8
  %5107 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %5106, ptr %5107, align 1
  %5108 = icmp slt i32 %5085, 0
  %5109 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %5108, i32 noundef %5074, i32 noundef %5080, i32 noundef %5085) #3
  %5110 = zext i1 %5109 to i8
  %5111 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %5110, ptr %5111, align 1
  %5112 = xor i32 %5080, %5074
  %5113 = lshr i32 %5112, 31
  %5114 = lshr i32 %5098, 31
  %5115 = add nuw nsw i32 %5114, %5113
  %5116 = icmp eq i32 %5115, 2
  %5117 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %5116, i32 noundef %5074, i32 noundef %5080, i32 noundef %5085) #3
  %5118 = zext i1 %5117 to i8
  %5119 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %5118, ptr %5119, align 1
  store ptr %5079, ptr %MEMORY, align 4
  br label %5120

5120:                                             ; preds = %_ZN12_GLOBAL__N_13SBBI3RnWIjE2RnIjLb1EE2MnIjEEEP6MemoryS8_R5StateT_T0_T1_.exit
  %5121 = load i32, ptr %NEXT_PC, align 4
  store i32 %5121, ptr %PC, align 4
  %5122 = add i32 %5121, 6
  store i32 %5122, ptr %NEXT_PC, align 4
  %5123 = load i32, ptr %DSBASE, align 4
  %5124 = add i32 13237504, %5123
  %5125 = load i32, ptr %DSBASE, align 4
  %5126 = add i32 13237504, %5125
  %5127 = load i32, ptr %ECX, align 4
  %5128 = load ptr, ptr %MEMORY, align 4
  %5129 = call noundef i32 @__remill_read_memory_32(ptr noundef %5128, i32 noundef %5126) #3
  %5130 = add i32 %5129, %5127
  %5131 = call noundef ptr @__remill_write_memory_32(ptr noundef %5128, i32 noundef %5124, i32 noundef %5130) #3
  %5132 = icmp ult i32 %5130, %5129
  %5133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %5132, i32 noundef %5129, i32 noundef %5127, i32 noundef %5130) #3
  %5134 = zext i1 %5133 to i8
  %5135 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %5134, ptr %5135, align 1
  %5136 = trunc i32 %5130 to i8
  %5137 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5136)
  %5138 = and i8 %5137, 1
  %5139 = xor i8 %5138, 1
  %5140 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %5139, ptr %5140, align 1
  %5141 = xor i32 %5130, %5129
  %5142 = xor i32 %5141, %5127
  %5143 = trunc i32 %5142 to i8
  %5144 = lshr i8 %5143, 4
  %5145 = and i8 %5144, 1
  %5146 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %5145, ptr %5146, align 1
  %5147 = icmp eq i32 %5130, 0
  %5148 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %5147, i32 noundef %5129, i32 noundef %5127, i32 noundef %5130) #3
  %5149 = zext i1 %5148 to i8
  %5150 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %5149, ptr %5150, align 1
  %5151 = icmp slt i32 %5130, 0
  %5152 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %5151, i32 noundef %5129, i32 noundef %5127, i32 noundef %5130) #3
  %5153 = zext i1 %5152 to i8
  %5154 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %5153, ptr %5154, align 1
  %5155 = lshr i32 %5141, 31
  %5156 = xor i32 %5130, %5127
  %5157 = lshr i32 %5156, 31
  %5158 = add nuw nsw i32 %5155, %5157
  %5159 = icmp eq i32 %5158, 2
  %5160 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %5159, i32 noundef %5129, i32 noundef %5127, i32 noundef %5130) #3
  %5161 = zext i1 %5160 to i8
  %5162 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %5161, ptr %5162, align 1
  store ptr %5131, ptr %MEMORY, align 4
  br label %5163

5163:                                             ; preds = %5120
  %5164 = load i32, ptr %NEXT_PC, align 4
  store i32 %5164, ptr %PC, align 4
  %5165 = add i32 %5164, 6
  store i32 %5165, ptr %NEXT_PC, align 4
  %5166 = load i32, ptr %DSBASE, align 4
  %5167 = add i32 13237508, %5166
  %5168 = load i32, ptr %DSBASE, align 4
  %5169 = add i32 13237508, %5168
  %5170 = load i32, ptr %EDX, align 4
  %5171 = load ptr, ptr %MEMORY, align 4
  %5172 = call noundef i32 @__remill_read_memory_32(ptr noundef %5171, i32 noundef %5169) #3
  %5173 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %5174 = load i8, ptr %5173, align 1
  %5175 = zext i8 %5174 to i32
  %5176 = add i32 %5172, %5170
  %5177 = add i32 %5176, %5175
  %5178 = call noundef ptr @__remill_write_memory_32(ptr noundef %5171, i32 noundef %5167, i32 noundef %5177) #3
  %5179 = icmp ult i32 %5176, %5172
  %5180 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %5179, i32 noundef %5172, i32 noundef %5170, i32 noundef %5176) #3
  br i1 %5180, label %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit, label %5181

5181:                                             ; preds = %5163
  %5182 = icmp ult i32 %5177, %5176
  %5183 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %5182, i32 noundef %5176, i32 noundef range(i32 0, 256) %5175, i32 noundef %5177) #3
  %5184 = zext i1 %5183 to i8
  br label %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit

_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit: ; preds = %5181, %5163
  %5185 = phi i8 [ 1, %5163 ], [ %5184, %5181 ]
  store i8 %5185, ptr %5173, align 1
  %5186 = trunc i32 %5177 to i8
  %5187 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %5186)
  %5188 = and i8 %5187, 1
  %5189 = xor i8 %5188, 1
  %5190 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %5189, ptr %5190, align 1
  %5191 = xor i32 %5177, %5172
  %5192 = xor i32 %5191, %5170
  %5193 = trunc i32 %5192 to i8
  %5194 = lshr i8 %5193, 4
  %5195 = and i8 %5194, 1
  %5196 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %5195, ptr %5196, align 1
  %5197 = icmp eq i32 %5177, 0
  %5198 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %5197, i32 noundef %5172, i32 noundef %5170, i32 noundef %5177) #3
  %5199 = zext i1 %5198 to i8
  %5200 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %5199, ptr %5200, align 1
  %5201 = icmp slt i32 %5177, 0
  %5202 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %5201, i32 noundef %5172, i32 noundef %5170, i32 noundef %5177) #3
  %5203 = zext i1 %5202 to i8
  %5204 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %5203, ptr %5204, align 1
  %5205 = lshr i32 %5191, 31
  %5206 = xor i32 %5177, %5170
  %5207 = lshr i32 %5206, 31
  %5208 = add nuw nsw i32 %5205, %5207
  %5209 = icmp eq i32 %5208, 2
  %5210 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %5209, i32 noundef %5172, i32 noundef %5170, i32 noundef %5177) #3
  %5211 = zext i1 %5210 to i8
  %5212 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %5211, ptr %5212, align 1
  store ptr %5178, ptr %MEMORY, align 4
  br label %5213

5213:                                             ; preds = %_ZN12_GLOBAL__N_13ADCI3MnWIjE2MnIjE2RnIjLb1EEEEP6MemoryS8_R5StateT_T0_T1_.exit
  %5214 = load i32, ptr %NEXT_PC, align 4
  store i32 %5214, ptr %PC, align 4
  %5215 = add i32 %5214, 3
  store i32 %5215, ptr %NEXT_PC, align 4
  %5216 = load i32, ptr %EBP, align 4
  %5217 = load i32, ptr %SSBASE, align 4
  %5218 = sub i32 %5216, 12
  %5219 = add i32 %5218, %5217
  %5220 = load ptr, ptr %MEMORY, align 4
  %5221 = call noundef i32 @__remill_read_memory_32(ptr noundef %5220, i32 noundef %5219) #3
  store i32 %5221, ptr %ECX, align 4
  store ptr %5220, ptr %MEMORY, align 4
  br label %5222

5222:                                             ; preds = %5213
  %5223 = load i32, ptr %NEXT_PC, align 4
  store i32 %5223, ptr %PC, align 4
  %5224 = add i32 %5223, 7
  store i32 %5224, ptr %NEXT_PC, align 4
  %5225 = load i32, ptr %FSBASE, align 4
  %5226 = add i32 0, %5225
  %5227 = load i32, ptr %ECX, align 4
  %5228 = load ptr, ptr %MEMORY, align 4
  %5229 = call noundef ptr @__remill_write_memory_32(ptr noundef %5228, i32 noundef %5226, i32 noundef %5227) #3
  store ptr %5229, ptr %MEMORY, align 4
  br label %5230

5230:                                             ; preds = %5222
  %5231 = load i32, ptr %NEXT_PC, align 4
  store i32 %5231, ptr %PC, align 4
  %5232 = add i32 %5231, 1
  store i32 %5232, ptr %NEXT_PC, align 4
  %5233 = load ptr, ptr %MEMORY, align 4
  %5234 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5235 = load i32, ptr %5234, align 8
  %5236 = add i32 %5235, 4
  store i32 %5236, ptr %5234, align 8
  %5237 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5238 = load i32, ptr %5237, align 8
  %5239 = add i32 %5238, %5235
  %5240 = call noundef i32 @__remill_read_memory_32(ptr noundef %5233, i32 noundef %5239) #3
  store i32 %5240, ptr %ECX, align 4
  store ptr %5233, ptr %MEMORY, align 4
  br label %5241

5241:                                             ; preds = %5230
  %5242 = load i32, ptr %NEXT_PC, align 4
  store i32 %5242, ptr %PC, align 4
  %5243 = add i32 %5242, 1
  store i32 %5243, ptr %NEXT_PC, align 4
  %5244 = load ptr, ptr %MEMORY, align 4
  %5245 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5246 = load i32, ptr %5245, align 8
  %5247 = add i32 %5246, 4
  store i32 %5247, ptr %5245, align 8
  %5248 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5249 = load i32, ptr %5248, align 8
  %5250 = add i32 %5249, %5246
  %5251 = call noundef i32 @__remill_read_memory_32(ptr noundef %5244, i32 noundef %5250) #3
  store i32 %5251, ptr %EDI, align 4
  store ptr %5244, ptr %MEMORY, align 4
  br label %5252

5252:                                             ; preds = %5241
  %5253 = load i32, ptr %NEXT_PC, align 4
  store i32 %5253, ptr %PC, align 4
  %5254 = add i32 %5253, 1
  store i32 %5254, ptr %NEXT_PC, align 4
  %5255 = load ptr, ptr %MEMORY, align 4
  %5256 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5257 = load i32, ptr %5256, align 8
  %5258 = add i32 %5257, 4
  store i32 %5258, ptr %5256, align 8
  %5259 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5260 = load i32, ptr %5259, align 8
  %5261 = add i32 %5260, %5257
  %5262 = call noundef i32 @__remill_read_memory_32(ptr noundef %5255, i32 noundef %5261) #3
  store i32 %5262, ptr %ESI, align 4
  store ptr %5255, ptr %MEMORY, align 4
  br label %5263

5263:                                             ; preds = %5252
  %5264 = load i32, ptr %NEXT_PC, align 4
  store i32 %5264, ptr %PC, align 4
  %5265 = add i32 %5264, 1
  store i32 %5265, ptr %NEXT_PC, align 4
  %5266 = load ptr, ptr %MEMORY, align 4
  %5267 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5268 = load i32, ptr %5267, align 8
  %5269 = add i32 %5268, 4
  store i32 %5269, ptr %5267, align 8
  %5270 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5271 = load i32, ptr %5270, align 8
  %5272 = add i32 %5271, %5268
  %5273 = call noundef i32 @__remill_read_memory_32(ptr noundef %5266, i32 noundef %5272) #3
  store i32 %5273, ptr %EBX, align 4
  store ptr %5266, ptr %MEMORY, align 4
  br label %5274

5274:                                             ; preds = %5263
  %5275 = load i32, ptr %NEXT_PC, align 4
  store i32 %5275, ptr %PC, align 4
  %5276 = add i32 %5275, 2
  store i32 %5276, ptr %NEXT_PC, align 4
  %5277 = load i32, ptr %EBP, align 4
  %5278 = load ptr, ptr %MEMORY, align 4
  store i32 %5277, ptr %ESP, align 4
  store ptr %5278, ptr %MEMORY, align 4
  br label %5279

5279:                                             ; preds = %5274
  %5280 = load i32, ptr %NEXT_PC, align 4
  store i32 %5280, ptr %PC, align 4
  %5281 = add i32 %5280, 1
  store i32 %5281, ptr %NEXT_PC, align 4
  %5282 = load ptr, ptr %MEMORY, align 4
  %5283 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5284 = load i32, ptr %5283, align 8
  %5285 = add i32 %5284, 4
  store i32 %5285, ptr %5283, align 8
  %5286 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5287 = load i32, ptr %5286, align 8
  %5288 = add i32 %5287, %5284
  %5289 = call noundef i32 @__remill_read_memory_32(ptr noundef %5282, i32 noundef %5288) #3
  store i32 %5289, ptr %EBP, align 4
  store ptr %5282, ptr %MEMORY, align 4
  br label %5290

5290:                                             ; preds = %5279
  %5291 = load i32, ptr %NEXT_PC, align 4
  store i32 %5291, ptr %PC, align 4
  %5292 = add i32 %5291, 3
  store i32 %5292, ptr %NEXT_PC, align 4
  %5293 = load ptr, ptr %MEMORY, align 4
  %5294 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %5295 = load i32, ptr %5294, align 8
  %5296 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %5297 = load i32, ptr %5296, align 8
  %5298 = add i32 %5297, %5295
  %5299 = call noundef i32 @__remill_read_memory_32(ptr noundef %5293, i32 noundef %5298) #3
  %5300 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %5299, ptr %5300, align 8
  store i32 %5299, ptr %NEXT_PC, align 4
  %5301 = load i32, ptr %5294, align 8
  %5302 = add i32 16, %5301
  store i32 %5302, ptr %5294, align 8
  store ptr %5293, ptr %MEMORY, align 4
  %5303 = load i32, ptr %NEXT_PC, align 4
  store i32 %5303, ptr %PC, align 4
  %5304 = load ptr, ptr %MEMORY, align 4
  %5305 = load i32, ptr %PC, align 4
  %5306 = tail call ptr @__remill_function_return(ptr %state, i32 %5305, ptr %5304)
  ret ptr %5306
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
declare dso_local zeroext i8 @__remill_undefined_8() #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

declare ptr @sub_a88470(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshr.i32(i32, i32, i32) #1

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare ptr @sub_41d920(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_uge(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_read_memory_8(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_error(ptr noundef nonnull align 16 dereferenceable(3504), i32 noundef, ptr noundef) #0

declare ptr @sub_418a50(ptr noalias, i32, ptr noalias)

declare ptr @sub_b114cf(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
