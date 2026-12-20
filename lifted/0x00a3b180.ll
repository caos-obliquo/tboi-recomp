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

define ptr @sub_a3b180(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %AL = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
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
  %39 = call noundef ptr @__remill_write_memory_32(ptr noundef %32, i32 noundef %38, i32 noundef 11746517) #3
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
  %64 = sub i32 %62, 16
  store i32 %64, ptr %ESP, align 4
  %65 = icmp ult i32 %62, 16
  %66 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %65, i32 noundef %62, i32 noundef 16, i32 noundef %64) #3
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
  %75 = xor i32 %74, 16
  %76 = trunc i32 %75 to i8
  %77 = lshr i8 %76, 4
  %78 = and i8 %77, 1
  %79 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %78, ptr %79, align 1
  %80 = icmp eq i32 %62, 16
  %81 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %80, i32 noundef %62, i32 noundef 16, i32 noundef %64) #3
  %82 = zext i1 %81 to i8
  %83 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %82, ptr %83, align 1
  %84 = icmp slt i32 %64, 0
  %85 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %84, i32 noundef %62, i32 noundef 16, i32 noundef %64) #3
  %86 = zext i1 %85 to i8
  %87 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %86, ptr %87, align 1
  %88 = xor i32 16, %62
  %89 = lshr i32 %88, 31
  %90 = lshr i32 %74, 31
  %91 = add nuw nsw i32 %90, %89
  %92 = icmp eq i32 %91, 2
  %93 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %92, i32 noundef %62, i32 noundef 16, i32 noundef %64) #3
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
  %191 = add i32 %190, 2
  store i32 %191, ptr %NEXT_PC, align 4
  %192 = load i32, ptr %ECX, align 4
  %193 = load ptr, ptr %MEMORY, align 4
  store i32 %192, ptr %EBX, align 4
  store ptr %193, ptr %MEMORY, align 4
  br label %194

194:                                              ; preds = %189
  %195 = load i32, ptr %NEXT_PC, align 4
  store i32 %195, ptr %PC, align 4
  %196 = add i32 %195, 3
  store i32 %196, ptr %NEXT_PC, align 4
  %197 = load i32, ptr %EBP, align 4
  %198 = load i32, ptr %SSBASE, align 4
  %199 = add i32 %197, 8
  %200 = add i32 %199, %198
  %201 = load ptr, ptr %MEMORY, align 4
  %202 = call noundef i32 @__remill_read_memory_32(ptr noundef %201, i32 noundef %200) #3
  store i32 %202, ptr %ECX, align 4
  store ptr %201, ptr %MEMORY, align 4
  br label %203

203:                                              ; preds = %194
  %204 = load i32, ptr %NEXT_PC, align 4
  store i32 %204, ptr %PC, align 4
  %205 = add i32 %204, 3
  store i32 %205, ptr %NEXT_PC, align 4
  %206 = load i32, ptr %ECX, align 4
  %207 = load ptr, ptr %MEMORY, align 4
  %208 = sub i32 %206, -1
  %209 = icmp ult i32 %206, -1
  %210 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %209, i32 noundef %206, i32 noundef -1, i32 noundef %208) #3
  %211 = zext i1 %210 to i8
  %212 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %211, ptr %212, align 1
  %213 = trunc i32 %208 to i8
  %214 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %213)
  %215 = and i8 %214, 1
  %216 = xor i8 %215, 1
  %217 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %216, ptr %217, align 1
  %218 = xor i32 %208, %206
  %219 = xor i32 %218, -1
  %220 = trunc i32 %219 to i8
  %221 = lshr i8 %220, 4
  %222 = and i8 %221, 1
  %223 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %222, ptr %223, align 1
  %224 = icmp eq i32 %206, -1
  %225 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %224, i32 noundef %206, i32 noundef -1, i32 noundef %208) #3
  %226 = zext i1 %225 to i8
  %227 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %226, ptr %227, align 1
  %228 = icmp slt i32 %208, 0
  %229 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %228, i32 noundef %206, i32 noundef -1, i32 noundef %208) #3
  %230 = zext i1 %229 to i8
  %231 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %230, ptr %231, align 1
  %232 = xor i32 -1, %206
  %233 = lshr i32 %232, 31
  %234 = lshr i32 %218, 31
  %235 = add nuw nsw i32 %234, %233
  %236 = icmp eq i32 %235, 2
  %237 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %236, i32 noundef %206, i32 noundef -1, i32 noundef %208) #3
  %238 = zext i1 %237 to i8
  %239 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %238, ptr %239, align 1
  store ptr %207, ptr %MEMORY, align 4
  br label %240

240:                                              ; preds = %203
  %241 = load i32, ptr %NEXT_PC, align 4
  store i32 %241, ptr %PC, align 4
  %242 = add i32 %241, 6
  store i32 %242, ptr %NEXT_PC, align 4
  %243 = load i32, ptr %NEXT_PC, align 4
  %244 = add i32 %243, 285
  %245 = load i32, ptr %NEXT_PC, align 4
  %246 = load ptr, ptr %MEMORY, align 4
  %247 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %248 = load i8, ptr %247, align 1
  %249 = icmp eq i8 %248, 0
  %250 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %249) #4
  %251 = zext i1 %250 to i8
  store i8 %251, ptr %BRANCH_TAKEN, align 1
  %252 = select i1 %250, i32 %244, i32 %245
  store i32 %252, ptr %NEXT_PC, align 4
  store ptr %246, ptr %MEMORY, align 4
  %253 = load i8, ptr %BRANCH_TAKEN, align 1
  %254 = icmp eq i8 %253, 1
  br i1 %254, label %255, label %263

255:                                              ; preds = %240
  %256 = load i32, ptr %NEXT_PC, align 4
  store i32 %256, ptr %PC, align 4
  %257 = add i32 %256, 2
  store i32 %257, ptr %NEXT_PC, align 4
  %258 = load i32, ptr %EBX, align 4
  %259 = load i32, ptr %DSBASE, align 4
  %260 = add i32 %258, %259
  %261 = load ptr, ptr %MEMORY, align 4
  %262 = call noundef i32 @__remill_read_memory_32(ptr noundef %261, i32 noundef %260) #3
  store i32 %262, ptr %EAX, align 4
  store ptr %261, ptr %MEMORY, align 4
  br label %1771

263:                                              ; preds = %240
  %264 = load i32, ptr %NEXT_PC, align 4
  store i32 %264, ptr %PC, align 4
  %265 = add i32 %264, 3
  store i32 %265, ptr %NEXT_PC, align 4
  %266 = load i32, ptr %EBX, align 4
  %267 = add i32 %266, 20
  %268 = load ptr, ptr %MEMORY, align 4
  store i32 %267, ptr %ESI, align 4
  store ptr %268, ptr %MEMORY, align 4
  br label %269

269:                                              ; preds = %263
  %270 = load i32, ptr %NEXT_PC, align 4
  store i32 %270, ptr %PC, align 4
  %271 = add i32 %270, 3
  store i32 %271, ptr %NEXT_PC, align 4
  %272 = load i32, ptr %EBP, align 4
  %273 = load i32, ptr %SSBASE, align 4
  %274 = sub i32 %272, 24
  %275 = add i32 %274, %273
  %276 = load i32, ptr %ESI, align 4
  %277 = load ptr, ptr %MEMORY, align 4
  %278 = call noundef ptr @__remill_write_memory_32(ptr noundef %277, i32 noundef %275, i32 noundef %276) #3
  store ptr %278, ptr %MEMORY, align 4
  br label %279

279:                                              ; preds = %269
  %280 = load i32, ptr %NEXT_PC, align 4
  store i32 %280, ptr %PC, align 4
  %281 = add i32 %280, 2
  store i32 %281, ptr %NEXT_PC, align 4
  %282 = load i32, ptr %ESI, align 4
  %283 = load i32, ptr %ESI, align 4
  %284 = load ptr, ptr %MEMORY, align 4
  %285 = and i32 %283, %282
  %286 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %286, align 1
  %287 = trunc i32 %285 to i8
  %288 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %287)
  %289 = and i8 %288, 1
  %290 = xor i8 %289, 1
  %291 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %290, ptr %291, align 1
  %292 = icmp eq i32 %285, 0
  %293 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %292, i32 noundef %282, i32 noundef %283, i32 noundef %285) #3
  %294 = zext i1 %293 to i8
  %295 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %294, ptr %295, align 1
  %296 = icmp slt i32 %285, 0
  %297 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %296, i32 noundef %282, i32 noundef %283, i32 noundef %285) #3
  %298 = zext i1 %297 to i8
  %299 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %298, ptr %299, align 1
  %300 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %300, align 1
  %301 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %301, align 1
  %302 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %302, ptr %301, align 1
  store ptr %284, ptr %MEMORY, align 4
  br label %303

303:                                              ; preds = %279
  %304 = load i32, ptr %NEXT_PC, align 4
  store i32 %304, ptr %PC, align 4
  %305 = add i32 %304, 2
  store i32 %305, ptr %NEXT_PC, align 4
  %306 = load i32, ptr %NEXT_PC, align 4
  %307 = add i32 %306, 17
  %308 = load i32, ptr %NEXT_PC, align 4
  %309 = load ptr, ptr %MEMORY, align 4
  %310 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %311 = load i8, ptr %310, align 1
  %312 = icmp eq i8 %311, 0
  %313 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %312) #4
  %314 = zext i1 %313 to i8
  store i8 %314, ptr %BRANCH_TAKEN, align 1
  %315 = select i1 %313, i32 %307, i32 %308
  store i32 %315, ptr %NEXT_PC, align 4
  store ptr %309, ptr %MEMORY, align 4
  %316 = load i8, ptr %BRANCH_TAKEN, align 1
  %317 = icmp eq i8 %316, 1
  br i1 %317, label %318, label %326

318:                                              ; preds = %303
  %319 = load i32, ptr %NEXT_PC, align 4
  store i32 %319, ptr %PC, align 4
  %320 = add i32 %319, 2
  store i32 %320, ptr %NEXT_PC, align 4
  %321 = load i32, ptr %ESI, align 4
  %322 = load i32, ptr %DSBASE, align 4
  %323 = add i32 %321, %322
  %324 = load ptr, ptr %MEMORY, align 4
  %325 = call noundef i32 @__remill_read_memory_32(ptr noundef %324, i32 noundef %323) #3
  store i32 %325, ptr %EAX, align 4
  store ptr %324, ptr %MEMORY, align 4
  br label %420

326:                                              ; preds = %303
  %327 = load i32, ptr %NEXT_PC, align 4
  store i32 %327, ptr %PC, align 4
  %328 = add i32 %327, 5
  store i32 %328, ptr %NEXT_PC, align 4
  %329 = load ptr, ptr %MEMORY, align 4
  %330 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %331 = load i32, ptr %330, align 8
  %332 = add i32 %331, -4
  %333 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %334 = load i32, ptr %333, align 8
  %335 = add i32 %332, %334
  %336 = call noundef ptr @__remill_write_memory_32(ptr noundef %329, i32 noundef %335, i32 noundef 12341676) #3
  store i32 %332, ptr %330, align 8
  store ptr %336, ptr %MEMORY, align 4
  br label %337

337:                                              ; preds = %326
  %338 = load i32, ptr %NEXT_PC, align 4
  store i32 %338, ptr %PC, align 4
  %339 = add i32 %338, 2
  store i32 %339, ptr %NEXT_PC, align 4
  %340 = load ptr, ptr %MEMORY, align 4
  %341 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %342 = load i32, ptr %341, align 8
  %343 = add i32 %342, -4
  %344 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %345 = load i32, ptr %344, align 8
  %346 = add i32 %343, %345
  %347 = call noundef ptr @__remill_write_memory_32(ptr noundef %340, i32 noundef %346, i32 noundef 16) #3
  store i32 %343, ptr %341, align 8
  store ptr %347, ptr %MEMORY, align 4
  br label %348

348:                                              ; preds = %337
  %349 = load i32, ptr %NEXT_PC, align 4
  store i32 %349, ptr %PC, align 4
  %350 = add i32 %349, 5
  store i32 %350, ptr %NEXT_PC, align 4
  %351 = load i32, ptr %NEXT_PC, align 4
  %352 = sub i32 %351, 66988
  %353 = load i32, ptr %NEXT_PC, align 4
  %354 = load ptr, ptr %MEMORY, align 4
  %355 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %356 = load i32, ptr %355, align 8
  %357 = add i32 %356, -4
  %358 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %359 = load i32, ptr %358, align 8
  %360 = add i32 %357, %359
  %361 = call noundef ptr @__remill_write_memory_32(ptr noundef %354, i32 noundef %360, i32 noundef %353) #3
  store i32 %357, ptr %355, align 8
  %362 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %352, ptr %362, align 8
  store i32 %352, ptr %NEXT_PC, align 4
  store i32 %353, ptr %RETURN_PC, align 4
  store ptr %361, ptr %MEMORY, align 4
  %363 = load ptr, ptr %MEMORY, align 4
  %364 = load i32, ptr %PC, align 4
  %365 = call ptr @sub_a2ac20(ptr %state, i32 %364, ptr %363)
  %366 = load i32, ptr %RETURN_PC, align 4
  store i32 %366, ptr %NEXT_PC, align 4
  br label %367

367:                                              ; preds = %348
  %368 = load i32, ptr %NEXT_PC, align 4
  store i32 %368, ptr %PC, align 4
  %369 = add i32 %368, 3
  store i32 %369, ptr %NEXT_PC, align 4
  %370 = load i32, ptr %ESP, align 4
  %371 = load ptr, ptr %MEMORY, align 4
  %372 = add i32 8, %370
  store i32 %372, ptr %ESP, align 4
  %373 = icmp ult i32 %372, %370
  %374 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %373, i32 noundef %370, i32 noundef 8, i32 noundef %372) #3
  %375 = zext i1 %374 to i8
  %376 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %375, ptr %376, align 1
  %377 = trunc i32 %372 to i8
  %378 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %377)
  %379 = and i8 %378, 1
  %380 = xor i8 %379, 1
  %381 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %380, ptr %381, align 1
  %382 = xor i32 %372, %370
  %383 = xor i32 %382, 8
  %384 = trunc i32 %383 to i8
  %385 = lshr i8 %384, 4
  %386 = and i8 %385, 1
  %387 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %386, ptr %387, align 1
  %388 = icmp eq i32 %372, 0
  %389 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %388, i32 noundef %370, i32 noundef 8, i32 noundef %372) #3
  %390 = zext i1 %389 to i8
  %391 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %390, ptr %391, align 1
  %392 = icmp slt i32 %372, 0
  %393 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %392, i32 noundef %370, i32 noundef 8, i32 noundef %372) #3
  %394 = zext i1 %393 to i8
  %395 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %394, ptr %395, align 1
  %396 = lshr i32 %382, 31
  %397 = xor i32 %372, 8
  %398 = lshr i32 %397, 31
  %399 = add nuw nsw i32 %396, %398
  %400 = icmp eq i32 %399, 2
  %401 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %400, i32 noundef %370, i32 noundef 8, i32 noundef %372) #3
  %402 = zext i1 %401 to i8
  %403 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %402, ptr %403, align 1
  store ptr %371, ptr %MEMORY, align 4
  br label %404

404:                                              ; preds = %367
  %405 = load i32, ptr %NEXT_PC, align 4
  store i32 %405, ptr %PC, align 4
  %406 = add i32 %405, 2
  store i32 %406, ptr %NEXT_PC, align 4
  %407 = load i32, ptr %NEXT_PC, align 4
  %408 = add i32 %407, 9
  %409 = load ptr, ptr %MEMORY, align 4
  %410 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %408, ptr %410, align 8
  store i32 %408, ptr %NEXT_PC, align 4
  store ptr %409, ptr %MEMORY, align 4
  br label %411

411:                                              ; preds = %457, %404
  %412 = load i32, ptr %NEXT_PC, align 4
  store i32 %412, ptr %PC, align 4
  %413 = add i32 %412, 7
  store i32 %413, ptr %NEXT_PC, align 4
  %414 = load i32, ptr %EBP, align 4
  %415 = load i32, ptr %SSBASE, align 4
  %416 = sub i32 %414, 4
  %417 = add i32 %416, %415
  %418 = load ptr, ptr %MEMORY, align 4
  %419 = call noundef ptr @__remill_write_memory_32(ptr noundef %418, i32 noundef %417, i32 noundef 0) #3
  store ptr %419, ptr %MEMORY, align 4
  br label %459

420:                                              ; preds = %318
  %421 = load i32, ptr %NEXT_PC, align 4
  store i32 %421, ptr %PC, align 4
  %422 = add i32 %421, 2
  store i32 %422, ptr %NEXT_PC, align 4
  %423 = load i32, ptr %ESI, align 4
  %424 = load ptr, ptr %MEMORY, align 4
  store i32 %423, ptr %ECX, align 4
  store ptr %424, ptr %MEMORY, align 4
  br label %425

425:                                              ; preds = %420
  %426 = load i32, ptr %NEXT_PC, align 4
  store i32 %426, ptr %PC, align 4
  %427 = add i32 %426, 2
  store i32 %427, ptr %NEXT_PC, align 4
  %428 = load ptr, ptr %MEMORY, align 4
  %429 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %430 = load i32, ptr %429, align 8
  %431 = add i32 %430, -4
  %432 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %433 = load i32, ptr %432, align 8
  %434 = add i32 %431, %433
  %435 = call noundef ptr @__remill_write_memory_32(ptr noundef %428, i32 noundef %434, i32 noundef -1) #3
  store i32 %431, ptr %429, align 8
  store ptr %435, ptr %MEMORY, align 4
  br label %436

436:                                              ; preds = %425
  %437 = load i32, ptr %NEXT_PC, align 4
  store i32 %437, ptr %PC, align 4
  %438 = add i32 %437, 3
  store i32 %438, ptr %NEXT_PC, align 4
  %439 = load i32, ptr %EAX, align 4
  %440 = load i32, ptr %DSBASE, align 4
  %441 = add i32 %439, 12
  %442 = add i32 %441, %440
  %443 = load i32, ptr %NEXT_PC, align 4
  %444 = load ptr, ptr %MEMORY, align 4
  %445 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %446 = load i32, ptr %445, align 8
  %447 = add i32 %446, -4
  %448 = call noundef i32 @__remill_read_memory_32(ptr noundef %444, i32 noundef %442) #3
  %449 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %450 = load i32, ptr %449, align 8
  %451 = add i32 %450, %447
  %452 = call noundef ptr @__remill_write_memory_32(ptr noundef %444, i32 noundef %451, i32 noundef %443) #3
  store i32 %447, ptr %445, align 8
  %453 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %448, ptr %453, align 8
  store i32 %448, ptr %NEXT_PC, align 4
  store i32 %443, ptr %RETURN_PC, align 4
  store ptr %452, ptr %MEMORY, align 4
  %454 = load ptr, ptr %MEMORY, align 4
  %455 = load i32, ptr %PC, align 4
  %456 = call ptr @__remill_function_call(ptr %state, i32 %455, ptr %454)
  br label %457

457:                                              ; preds = %436
  %458 = load i32, ptr %RETURN_PC, align 4
  store i32 %458, ptr %NEXT_PC, align 4
  br label %411

459:                                              ; preds = %411
  %460 = load i32, ptr %NEXT_PC, align 4
  store i32 %460, ptr %PC, align 4
  %461 = add i32 %460, 2
  store i32 %461, ptr %NEXT_PC, align 4
  %462 = load i32, ptr %EDX, align 4
  %463 = load i32, ptr %EDX, align 4
  %464 = load ptr, ptr %MEMORY, align 4
  %465 = xor i32 %463, %462
  store i32 %465, ptr %EDX, align 4
  %466 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %466, align 1
  %467 = trunc i32 %465 to i8
  %468 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %467)
  %469 = and i8 %468, 1
  %470 = xor i8 %469, 1
  %471 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %470, ptr %471, align 1
  %472 = icmp eq i32 %462, %463
  %473 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %472, i32 noundef %462, i32 noundef %463, i32 noundef %465) #3
  %474 = zext i1 %473 to i8
  %475 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %474, ptr %475, align 1
  %476 = icmp slt i32 %465, 0
  %477 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %476, i32 noundef %462, i32 noundef %463, i32 noundef %465) #3
  %478 = zext i1 %477 to i8
  %479 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %478, ptr %479, align 1
  %480 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %480, align 1
  %481 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %481, align 1
  %482 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %482, ptr %481, align 1
  store ptr %464, ptr %MEMORY, align 4
  br label %483

483:                                              ; preds = %459
  %484 = load i32, ptr %NEXT_PC, align 4
  store i32 %484, ptr %PC, align 4
  %485 = add i32 %484, 3
  store i32 %485, ptr %NEXT_PC, align 4
  %486 = load i32, ptr %EBX, align 4
  %487 = load i32, ptr %DSBASE, align 4
  %488 = add i32 %486, 12
  %489 = add i32 %488, %487
  %490 = load ptr, ptr %MEMORY, align 4
  %491 = call noundef i32 @__remill_read_memory_32(ptr noundef %490, i32 noundef %489) #3
  store i32 %491, ptr %EAX, align 4
  store ptr %490, ptr %MEMORY, align 4
  br label %492

492:                                              ; preds = %483
  %493 = load i32, ptr %NEXT_PC, align 4
  store i32 %493, ptr %PC, align 4
  %494 = add i32 %493, 3
  store i32 %494, ptr %NEXT_PC, align 4
  %495 = load i32, ptr %EBX, align 4
  %496 = load i32, ptr %DSBASE, align 4
  %497 = add i32 %495, 8
  %498 = add i32 %497, %496
  %499 = load ptr, ptr %MEMORY, align 4
  %500 = call noundef i32 @__remill_read_memory_32(ptr noundef %499, i32 noundef %498) #3
  store i32 %500, ptr %ECX, align 4
  store ptr %499, ptr %MEMORY, align 4
  br label %501

501:                                              ; preds = %492
  %502 = load i32, ptr %NEXT_PC, align 4
  store i32 %502, ptr %PC, align 4
  %503 = add i32 %502, 2
  store i32 %503, ptr %NEXT_PC, align 4
  %504 = load i32, ptr %EAX, align 4
  %505 = load i32, ptr %ECX, align 4
  %506 = load ptr, ptr %MEMORY, align 4
  %507 = sub i32 %504, %505
  store i32 %507, ptr %EAX, align 4
  %508 = icmp ult i32 %504, %505
  %509 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %508, i32 noundef %504, i32 noundef %505, i32 noundef %507) #3
  %510 = zext i1 %509 to i8
  %511 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %510, ptr %511, align 1
  %512 = trunc i32 %507 to i8
  %513 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %512)
  %514 = and i8 %513, 1
  %515 = xor i8 %514, 1
  %516 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %515, ptr %516, align 1
  %517 = xor i32 %507, %504
  %518 = xor i32 %517, %505
  %519 = trunc i32 %518 to i8
  %520 = lshr i8 %519, 4
  %521 = and i8 %520, 1
  %522 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %521, ptr %522, align 1
  %523 = icmp eq i32 %504, %505
  %524 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %523, i32 noundef %504, i32 noundef %505, i32 noundef %507) #3
  %525 = zext i1 %524 to i8
  %526 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %525, ptr %526, align 1
  %527 = icmp slt i32 %507, 0
  %528 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %527, i32 noundef %504, i32 noundef %505, i32 noundef %507) #3
  %529 = zext i1 %528 to i8
  %530 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %529, ptr %530, align 1
  %531 = xor i32 %505, %504
  %532 = lshr i32 %531, 31
  %533 = lshr i32 %517, 31
  %534 = add nuw nsw i32 %533, %532
  %535 = icmp eq i32 %534, 2
  %536 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %535, i32 noundef %504, i32 noundef %505, i32 noundef %507) #3
  %537 = zext i1 %536 to i8
  %538 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %537, ptr %538, align 1
  store ptr %506, ptr %MEMORY, align 4
  br label %539

539:                                              ; preds = %501
  %540 = load i32, ptr %NEXT_PC, align 4
  store i32 %540, ptr %PC, align 4
  %541 = add i32 %540, 3
  store i32 %541, ptr %NEXT_PC, align 4
  %542 = load i32, ptr %EAX, align 4
  %543 = load ptr, ptr %MEMORY, align 4
  %544 = ashr i32 %542, 2
  %545 = call zeroext i8 @__remill_undefined_8() #4
  %546 = icmp ne i8 %545, 0
  %547 = zext i1 %546 to i8
  %548 = ashr i32 %544, 1
  store i32 %548, ptr %EAX, align 4
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %550 = trunc i32 %544 to i8
  %551 = and i8 %550, 1
  store i8 %551, ptr %549, align 1
  %552 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %553 = trunc i32 %548 to i8
  %554 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %553)
  %555 = and i8 %554, 1
  %556 = xor i8 %555, 1
  store i8 %556, ptr %552, align 1
  %557 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %558 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %558, ptr %557, align 1
  %559 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %560 = icmp eq i32 %548, 0
  %561 = zext i1 %560 to i8
  store i8 %561, ptr %559, align 1
  %562 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %563 = lshr i32 %548, 31
  %564 = trunc nuw nsw i32 %563 to i8
  store i8 %564, ptr %562, align 1
  %565 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %547, ptr %565, align 1
  store ptr %543, ptr %MEMORY, align 4
  br label %566

566:                                              ; preds = %539
  %567 = load i32, ptr %NEXT_PC, align 4
  store i32 %567, ptr %PC, align 4
  %568 = add i32 %567, 3
  store i32 %568, ptr %NEXT_PC, align 4
  %569 = load i32, ptr %EBP, align 4
  %570 = load i32, ptr %SSBASE, align 4
  %571 = add i32 %569, 8
  %572 = add i32 %571, %570
  %573 = load i32, ptr %EDX, align 4
  %574 = load ptr, ptr %MEMORY, align 4
  %575 = call noundef ptr @__remill_write_memory_32(ptr noundef %574, i32 noundef %572, i32 noundef %573) #3
  store ptr %575, ptr %MEMORY, align 4
  br label %576

576:                                              ; preds = %566
  %577 = load i32, ptr %NEXT_PC, align 4
  store i32 %577, ptr %PC, align 4
  %578 = add i32 %577, 2
  store i32 %578, ptr %NEXT_PC, align 4
  %579 = load i32, ptr %EAX, align 4
  %580 = load i32, ptr %EAX, align 4
  %581 = load ptr, ptr %MEMORY, align 4
  %582 = and i32 %580, %579
  %583 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %583, align 1
  %584 = trunc i32 %582 to i8
  %585 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %584)
  %586 = and i8 %585, 1
  %587 = xor i8 %586, 1
  %588 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %587, ptr %588, align 1
  %589 = icmp eq i32 %582, 0
  %590 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %589, i32 noundef %579, i32 noundef %580, i32 noundef %582) #3
  %591 = zext i1 %590 to i8
  %592 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %591, ptr %592, align 1
  %593 = icmp slt i32 %582, 0
  %594 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %593, i32 noundef %579, i32 noundef %580, i32 noundef %582) #3
  %595 = zext i1 %594 to i8
  %596 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %595, ptr %596, align 1
  %597 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %597, align 1
  %598 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %598, align 1
  %599 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %599, ptr %598, align 1
  store ptr %581, ptr %MEMORY, align 4
  br label %600

600:                                              ; preds = %576
  %601 = load i32, ptr %NEXT_PC, align 4
  store i32 %601, ptr %PC, align 4
  %602 = add i32 %601, 6
  store i32 %602, ptr %NEXT_PC, align 4
  %603 = load i32, ptr %NEXT_PC, align 4
  %604 = add i32 %603, 142
  %605 = load i32, ptr %NEXT_PC, align 4
  %606 = load ptr, ptr %MEMORY, align 4
  %607 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %608 = load i8, ptr %607, align 1
  %609 = icmp ne i8 %608, 0
  %610 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %609) #4
  %611 = zext i1 %610 to i8
  store i8 %611, ptr %BRANCH_TAKEN, align 1
  %612 = select i1 %610, i32 %604, i32 %605
  store i32 %612, ptr %NEXT_PC, align 4
  store ptr %606, ptr %MEMORY, align 4
  %613 = load i8, ptr %BRANCH_TAKEN, align 1
  %614 = icmp eq i8 %613, 1
  br i1 %614, label %615, label %624

615:                                              ; preds = %1456, %600
  %616 = load i32, ptr %NEXT_PC, align 4
  store i32 %616, ptr %PC, align 4
  %617 = add i32 %616, 7
  store i32 %617, ptr %NEXT_PC, align 4
  %618 = load i32, ptr %EBP, align 4
  %619 = load i32, ptr %SSBASE, align 4
  %620 = sub i32 %618, 4
  %621 = add i32 %620, %619
  %622 = load ptr, ptr %MEMORY, align 4
  %623 = call noundef ptr @__remill_write_memory_32(ptr noundef %622, i32 noundef %621, i32 noundef 2) #3
  store ptr %623, ptr %MEMORY, align 4
  br label %1471

624:                                              ; preds = %600
  %625 = load i32, ptr %NEXT_PC, align 4
  store i32 %625, ptr %PC, align 4
  %626 = add i32 %625, 7
  store i32 %626, ptr %NEXT_PC, align 4
  %627 = load i32, ptr %EAX, align 4
  %628 = load i32, ptr %DSBASE, align 4
  %629 = add i32 %627, %628
  %630 = load ptr, ptr %MEMORY, align 4
  store ptr %630, ptr %MEMORY, align 4
  br label %631

631:                                              ; preds = %1456, %624
  %632 = load i32, ptr %NEXT_PC, align 4
  store i32 %632, ptr %PC, align 4
  %633 = add i32 %632, 3
  store i32 %633, ptr %NEXT_PC, align 4
  %634 = load i32, ptr %EBP, align 4
  %635 = load i32, ptr %SSBASE, align 4
  %636 = add i32 %634, 20
  %637 = add i32 %636, %635
  %638 = load ptr, ptr %MEMORY, align 4
  %639 = call noundef i32 @__remill_read_memory_32(ptr noundef %638, i32 noundef %637) #3
  %640 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %641 = load i32, ptr %640, align 8
  %642 = add i32 %641, -4
  %643 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %644 = load i32, ptr %643, align 8
  %645 = add i32 %642, %644
  %646 = call noundef ptr @__remill_write_memory_32(ptr noundef %638, i32 noundef %645, i32 noundef %639) #3
  store i32 %642, ptr %640, align 8
  store ptr %646, ptr %MEMORY, align 4
  br label %647

647:                                              ; preds = %631
  %648 = load i32, ptr %NEXT_PC, align 4
  store i32 %648, ptr %PC, align 4
  %649 = add i32 %648, 3
  store i32 %649, ptr %NEXT_PC, align 4
  %650 = load i32, ptr %EBP, align 4
  %651 = load i32, ptr %SSBASE, align 4
  %652 = add i32 %650, 16
  %653 = add i32 %652, %651
  %654 = load ptr, ptr %MEMORY, align 4
  %655 = call noundef i32 @__remill_read_memory_32(ptr noundef %654, i32 noundef %653) #3
  %656 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %657 = load i32, ptr %656, align 8
  %658 = add i32 %657, -4
  %659 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %660 = load i32, ptr %659, align 8
  %661 = add i32 %658, %660
  %662 = call noundef ptr @__remill_write_memory_32(ptr noundef %654, i32 noundef %661, i32 noundef %655) #3
  store i32 %658, ptr %656, align 8
  store ptr %662, ptr %MEMORY, align 4
  br label %663

663:                                              ; preds = %647
  %664 = load i32, ptr %NEXT_PC, align 4
  store i32 %664, ptr %PC, align 4
  %665 = add i32 %664, 3
  store i32 %665, ptr %NEXT_PC, align 4
  %666 = load i32, ptr %ESP, align 4
  %667 = load ptr, ptr %MEMORY, align 4
  %668 = sub i32 %666, 8
  store i32 %668, ptr %ESP, align 4
  %669 = icmp ult i32 %666, 8
  %670 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %669, i32 noundef %666, i32 noundef 8, i32 noundef %668) #3
  %671 = zext i1 %670 to i8
  %672 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %671, ptr %672, align 1
  %673 = trunc i32 %668 to i8
  %674 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %673)
  %675 = and i8 %674, 1
  %676 = xor i8 %675, 1
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %676, ptr %677, align 1
  %678 = xor i32 %668, %666
  %679 = xor i32 %678, 8
  %680 = trunc i32 %679 to i8
  %681 = lshr i8 %680, 4
  %682 = and i8 %681, 1
  %683 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %682, ptr %683, align 1
  %684 = icmp eq i32 %666, 8
  %685 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %684, i32 noundef %666, i32 noundef 8, i32 noundef %668) #3
  %686 = zext i1 %685 to i8
  %687 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %686, ptr %687, align 1
  %688 = icmp slt i32 %668, 0
  %689 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %688, i32 noundef %666, i32 noundef 8, i32 noundef %668) #3
  %690 = zext i1 %689 to i8
  %691 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %690, ptr %691, align 1
  %692 = xor i32 8, %666
  %693 = lshr i32 %692, 31
  %694 = lshr i32 %678, 31
  %695 = add nuw nsw i32 %694, %693
  %696 = icmp eq i32 %695, 2
  %697 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %696, i32 noundef %666, i32 noundef 8, i32 noundef %668) #3
  %698 = zext i1 %697 to i8
  %699 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %698, ptr %699, align 1
  store ptr %667, ptr %MEMORY, align 4
  br label %700

700:                                              ; preds = %663
  %701 = load i32, ptr %NEXT_PC, align 4
  store i32 %701, ptr %PC, align 4
  %702 = add i32 %701, 2
  store i32 %702, ptr %NEXT_PC, align 4
  %703 = load i32, ptr %ESP, align 4
  %704 = load ptr, ptr %MEMORY, align 4
  store i32 %703, ptr %EDI, align 4
  store ptr %704, ptr %MEMORY, align 4
  br label %705

705:                                              ; preds = %700
  %706 = load i32, ptr %NEXT_PC, align 4
  store i32 %706, ptr %PC, align 4
  %707 = add i32 %706, 6
  store i32 %707, ptr %NEXT_PC, align 4
  %708 = load i32, ptr %EDI, align 4
  %709 = load i32, ptr %DSBASE, align 4
  %710 = add i32 %708, %709
  %711 = load ptr, ptr %MEMORY, align 4
  %712 = call noundef ptr @__remill_write_memory_32(ptr noundef %711, i32 noundef %710, i32 noundef 0) #3
  store ptr %712, ptr %MEMORY, align 4
  br label %713

713:                                              ; preds = %705
  %714 = load i32, ptr %NEXT_PC, align 4
  store i32 %714, ptr %PC, align 4
  %715 = add i32 %714, 7
  store i32 %715, ptr %NEXT_PC, align 4
  %716 = load i32, ptr %EDI, align 4
  %717 = load i32, ptr %DSBASE, align 4
  %718 = add i32 %716, 4
  %719 = add i32 %718, %717
  %720 = load ptr, ptr %MEMORY, align 4
  %721 = call noundef ptr @__remill_write_memory_32(ptr noundef %720, i32 noundef %719, i32 noundef 0) #3
  store ptr %721, ptr %MEMORY, align 4
  br label %722

722:                                              ; preds = %713
  %723 = load i32, ptr %NEXT_PC, align 4
  store i32 %723, ptr %PC, align 4
  %724 = add i32 %723, 4
  store i32 %724, ptr %NEXT_PC, align 4
  %725 = load i32, ptr %ECX, align 4
  %726 = load i32, ptr %EDX, align 4
  %727 = load i32, ptr %DSBASE, align 4
  %728 = mul i32 %726, 8
  %729 = add i32 %725, %728
  %730 = add i32 %729, 4
  %731 = add i32 %730, %727
  %732 = load ptr, ptr %MEMORY, align 4
  %733 = call noundef i32 @__remill_read_memory_32(ptr noundef %732, i32 noundef %731) #3
  store i32 %733, ptr %EAX, align 4
  store ptr %732, ptr %MEMORY, align 4
  br label %734

734:                                              ; preds = %722
  %735 = load i32, ptr %NEXT_PC, align 4
  store i32 %735, ptr %PC, align 4
  %736 = add i32 %735, 3
  store i32 %736, ptr %NEXT_PC, align 4
  %737 = load i32, ptr %ECX, align 4
  %738 = load i32, ptr %EDX, align 4
  %739 = load i32, ptr %DSBASE, align 4
  %740 = mul i32 %738, 8
  %741 = add i32 %737, %740
  %742 = add i32 %741, %739
  %743 = load ptr, ptr %MEMORY, align 4
  %744 = call noundef i32 @__remill_read_memory_32(ptr noundef %743, i32 noundef %742) #3
  store i32 %744, ptr %ECX, align 4
  store ptr %743, ptr %MEMORY, align 4
  br label %745

745:                                              ; preds = %734
  %746 = load i32, ptr %NEXT_PC, align 4
  store i32 %746, ptr %PC, align 4
  %747 = add i32 %746, 3
  store i32 %747, ptr %NEXT_PC, align 4
  %748 = load i32, ptr %EBP, align 4
  %749 = load i32, ptr %SSBASE, align 4
  %750 = sub i32 %748, 16
  %751 = add i32 %750, %749
  %752 = load i32, ptr %EAX, align 4
  %753 = load ptr, ptr %MEMORY, align 4
  %754 = call noundef ptr @__remill_write_memory_32(ptr noundef %753, i32 noundef %751, i32 noundef %752) #3
  store ptr %754, ptr %MEMORY, align 4
  br label %755

755:                                              ; preds = %745
  %756 = load i32, ptr %NEXT_PC, align 4
  store i32 %756, ptr %PC, align 4
  %757 = add i32 %756, 3
  store i32 %757, ptr %NEXT_PC, align 4
  %758 = load i32, ptr %EBP, align 4
  %759 = load i32, ptr %SSBASE, align 4
  %760 = sub i32 %758, 20
  %761 = add i32 %760, %759
  %762 = load i32, ptr %ECX, align 4
  %763 = load ptr, ptr %MEMORY, align 4
  %764 = call noundef ptr @__remill_write_memory_32(ptr noundef %763, i32 noundef %761, i32 noundef %762) #3
  store ptr %764, ptr %MEMORY, align 4
  br label %765

765:                                              ; preds = %755
  %766 = load i32, ptr %NEXT_PC, align 4
  store i32 %766, ptr %PC, align 4
  %767 = add i32 %766, 2
  store i32 %767, ptr %NEXT_PC, align 4
  %768 = load i32, ptr %EAX, align 4
  %769 = load i32, ptr %EAX, align 4
  %770 = load ptr, ptr %MEMORY, align 4
  %771 = and i32 %769, %768
  %772 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %772, align 1
  %773 = trunc i32 %771 to i8
  %774 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %773)
  %775 = and i8 %774, 1
  %776 = xor i8 %775, 1
  %777 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %776, ptr %777, align 1
  %778 = icmp eq i32 %771, 0
  %779 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %778, i32 noundef %768, i32 noundef %769, i32 noundef %771) #3
  %780 = zext i1 %779 to i8
  %781 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %780, ptr %781, align 1
  %782 = icmp slt i32 %771, 0
  %783 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %782, i32 noundef %768, i32 noundef %769, i32 noundef %771) #3
  %784 = zext i1 %783 to i8
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %784, ptr %785, align 1
  %786 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %786, align 1
  %787 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %787, align 1
  %788 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %788, ptr %787, align 1
  store ptr %770, ptr %MEMORY, align 4
  br label %789

789:                                              ; preds = %765
  %790 = load i32, ptr %NEXT_PC, align 4
  store i32 %790, ptr %PC, align 4
  %791 = add i32 %790, 2
  store i32 %791, ptr %NEXT_PC, align 4
  %792 = load i32, ptr %NEXT_PC, align 4
  %793 = add i32 %792, 58
  %794 = load i32, ptr %NEXT_PC, align 4
  %795 = load ptr, ptr %MEMORY, align 4
  %796 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %797 = load i8, ptr %796, align 1
  %798 = icmp ne i8 %797, 0
  %799 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %798) #4
  %800 = zext i1 %799 to i8
  store i8 %800, ptr %BRANCH_TAKEN, align 1
  %801 = select i1 %799, i32 %793, i32 %794
  store i32 %801, ptr %NEXT_PC, align 4
  store ptr %795, ptr %MEMORY, align 4
  %802 = load i8, ptr %BRANCH_TAKEN, align 1
  %803 = icmp eq i8 %802, 1
  br i1 %803, label %804, label %825

804:                                              ; preds = %1184, %899, %789
  %805 = load i32, ptr %NEXT_PC, align 4
  store i32 %805, ptr %PC, align 4
  %806 = add i32 %805, 3
  store i32 %806, ptr %NEXT_PC, align 4
  %807 = load i32, ptr %EBP, align 4
  %808 = load i32, ptr %SSBASE, align 4
  %809 = add i32 %807, 12
  %810 = add i32 %809, %808
  %811 = load i32, ptr %NEXT_PC, align 4
  %812 = load ptr, ptr %MEMORY, align 4
  %813 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %814 = load i32, ptr %813, align 8
  %815 = add i32 %814, -4
  %816 = call noundef i32 @__remill_read_memory_32(ptr noundef %812, i32 noundef %810) #3
  %817 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %818 = load i32, ptr %817, align 8
  %819 = add i32 %818, %815
  %820 = call noundef ptr @__remill_write_memory_32(ptr noundef %812, i32 noundef %819, i32 noundef %811) #3
  store i32 %815, ptr %813, align 8
  %821 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %816, ptr %821, align 8
  store i32 %816, ptr %NEXT_PC, align 4
  store i32 %811, ptr %RETURN_PC, align 4
  store ptr %820, ptr %MEMORY, align 4
  %822 = load ptr, ptr %MEMORY, align 4
  %823 = load i32, ptr %PC, align 4
  %824 = call ptr @__remill_function_call(ptr %state, i32 %823, ptr %822)
  br label %1193

825:                                              ; preds = %789
  %826 = load i32, ptr %NEXT_PC, align 4
  store i32 %826, ptr %PC, align 4
  %827 = add i32 %826, 2
  store i32 %827, ptr %NEXT_PC, align 4
  %828 = load i32, ptr %EAX, align 4
  %829 = load i32, ptr %DSBASE, align 4
  %830 = add i32 %828, %829
  %831 = load ptr, ptr %MEMORY, align 4
  %832 = call noundef i32 @__remill_read_memory_32(ptr noundef %831, i32 noundef %830) #3
  store i32 %832, ptr %EAX, align 4
  store ptr %831, ptr %MEMORY, align 4
  br label %833

833:                                              ; preds = %825
  %834 = load i32, ptr %NEXT_PC, align 4
  store i32 %834, ptr %PC, align 4
  %835 = add i32 %834, 3
  store i32 %835, ptr %NEXT_PC, align 4
  %836 = load i32, ptr %EBP, align 4
  %837 = load i32, ptr %SSBASE, align 4
  %838 = sub i32 %836, 16
  %839 = add i32 %838, %837
  %840 = load ptr, ptr %MEMORY, align 4
  %841 = call noundef i32 @__remill_read_memory_32(ptr noundef %840, i32 noundef %839) #3
  store i32 %841, ptr %ECX, align 4
  store ptr %840, ptr %MEMORY, align 4
  br label %842

842:                                              ; preds = %833
  %843 = load i32, ptr %NEXT_PC, align 4
  store i32 %843, ptr %PC, align 4
  %844 = add i32 %843, 3
  store i32 %844, ptr %NEXT_PC, align 4
  %845 = load i32, ptr %EAX, align 4
  %846 = load i32, ptr %DSBASE, align 4
  %847 = add i32 %845, 4
  %848 = add i32 %847, %846
  %849 = load ptr, ptr %MEMORY, align 4
  %850 = call noundef i32 @__remill_read_memory_32(ptr noundef %849, i32 noundef %848) #3
  store i32 %850, ptr %EAX, align 4
  store ptr %849, ptr %MEMORY, align 4
  br label %851

851:                                              ; preds = %842
  %852 = load i32, ptr %NEXT_PC, align 4
  store i32 %852, ptr %PC, align 4
  %853 = add i32 %852, 2
  store i32 %853, ptr %NEXT_PC, align 4
  %854 = load i32, ptr %EAX, align 4
  %855 = load i32, ptr %NEXT_PC, align 4
  %856 = load ptr, ptr %MEMORY, align 4
  %857 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %858 = load i32, ptr %857, align 8
  %859 = add i32 %858, -4
  %860 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %861 = load i32, ptr %860, align 8
  %862 = add i32 %859, %861
  %863 = call noundef ptr @__remill_write_memory_32(ptr noundef %856, i32 noundef %862, i32 noundef %855) #3
  store i32 %859, ptr %857, align 8
  %864 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %854, ptr %864, align 8
  store i32 %854, ptr %NEXT_PC, align 4
  store i32 %855, ptr %RETURN_PC, align 4
  store ptr %863, ptr %MEMORY, align 4
  %865 = load ptr, ptr %MEMORY, align 4
  %866 = load i32, ptr %PC, align 4
  %867 = call ptr @__remill_function_call(ptr %state, i32 %866, ptr %865)
  br label %868

868:                                              ; preds = %851
  %869 = load i32, ptr %RETURN_PC, align 4
  store i32 %869, ptr %NEXT_PC, align 4
  br label %870

870:                                              ; preds = %868
  %871 = load i32, ptr %NEXT_PC, align 4
  store i32 %871, ptr %PC, align 4
  %872 = add i32 %871, 2
  store i32 %872, ptr %NEXT_PC, align 4
  %873 = load i8, ptr %AL, align 1
  %874 = zext i8 %873 to i32
  %875 = load i8, ptr %AL, align 1
  %876 = zext i8 %875 to i32
  %877 = load ptr, ptr %MEMORY, align 4
  %878 = and i32 %876, %874
  %879 = trunc i32 %878 to i8
  %880 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %880, align 1
  %881 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %879)
  %882 = and i8 %881, 1
  %883 = xor i8 %882, 1
  %884 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %883, ptr %884, align 1
  %885 = and i32 %878, 255
  %886 = icmp eq i8 %879, 0
  %887 = and i32 %874, 255
  %888 = and i32 %876, 255
  %889 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %886, i32 noundef %887, i32 noundef %888, i32 noundef %885) #3
  %890 = zext i1 %889 to i8
  %891 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %890, ptr %891, align 1
  %892 = icmp slt i8 %879, 0
  %893 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %892, i32 noundef %887, i32 noundef %888, i32 noundef %885) #3
  %894 = zext i1 %893 to i8
  %895 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %894, ptr %895, align 1
  %896 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %896, align 1
  %897 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %897, align 1
  %898 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %898, ptr %897, align 1
  store ptr %877, ptr %MEMORY, align 4
  br label %899

899:                                              ; preds = %870
  %900 = load i32, ptr %NEXT_PC, align 4
  store i32 %900, ptr %PC, align 4
  %901 = add i32 %900, 2
  store i32 %901, ptr %NEXT_PC, align 4
  %902 = load i32, ptr %NEXT_PC, align 4
  %903 = add i32 %902, 44
  %904 = load i32, ptr %NEXT_PC, align 4
  %905 = load ptr, ptr %MEMORY, align 4
  %906 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %907 = load i8, ptr %906, align 1
  %908 = icmp ne i8 %907, 0
  %909 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %908) #4
  %910 = zext i1 %909 to i8
  store i8 %910, ptr %BRANCH_TAKEN, align 1
  %911 = select i1 %909, i32 %903, i32 %904
  store i32 %911, ptr %NEXT_PC, align 4
  store ptr %905, ptr %MEMORY, align 4
  %912 = load i8, ptr %BRANCH_TAKEN, align 1
  %913 = icmp eq i8 %912, 1
  br i1 %913, label %804, label %914

914:                                              ; preds = %899
  %915 = load i32, ptr %NEXT_PC, align 4
  store i32 %915, ptr %PC, align 4
  %916 = add i32 %915, 3
  store i32 %916, ptr %NEXT_PC, align 4
  %917 = load i32, ptr %EDI, align 4
  %918 = load i32, ptr %DSBASE, align 4
  %919 = add i32 %917, 4
  %920 = add i32 %919, %918
  %921 = load ptr, ptr %MEMORY, align 4
  %922 = call noundef i32 @__remill_read_memory_32(ptr noundef %921, i32 noundef %920) #3
  store i32 %922, ptr %ECX, align 4
  store ptr %921, ptr %MEMORY, align 4
  br label %923

923:                                              ; preds = %914
  %924 = load i32, ptr %NEXT_PC, align 4
  store i32 %924, ptr %PC, align 4
  %925 = add i32 %924, 2
  store i32 %925, ptr %NEXT_PC, align 4
  %926 = load i32, ptr %ECX, align 4
  %927 = load i32, ptr %ECX, align 4
  %928 = load ptr, ptr %MEMORY, align 4
  %929 = and i32 %927, %926
  %930 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %930, align 1
  %931 = trunc i32 %929 to i8
  %932 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %931)
  %933 = and i8 %932, 1
  %934 = xor i8 %933, 1
  %935 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %934, ptr %935, align 1
  %936 = icmp eq i32 %929, 0
  %937 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %936, i32 noundef %926, i32 noundef %927, i32 noundef %929) #3
  %938 = zext i1 %937 to i8
  %939 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %938, ptr %939, align 1
  %940 = icmp slt i32 %929, 0
  %941 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %940, i32 noundef %926, i32 noundef %927, i32 noundef %929) #3
  %942 = zext i1 %941 to i8
  %943 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %942, ptr %943, align 1
  %944 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %944, align 1
  %945 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %945, align 1
  %946 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %946, ptr %945, align 1
  store ptr %928, ptr %MEMORY, align 4
  br label %947

947:                                              ; preds = %923
  %948 = load i32, ptr %NEXT_PC, align 4
  store i32 %948, ptr %PC, align 4
  %949 = add i32 %948, 2
  store i32 %949, ptr %NEXT_PC, align 4
  %950 = load i32, ptr %NEXT_PC, align 4
  %951 = add i32 %950, 26
  %952 = load i32, ptr %NEXT_PC, align 4
  %953 = load ptr, ptr %MEMORY, align 4
  %954 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %955 = load i8, ptr %954, align 1
  %956 = icmp ne i8 %955, 0
  %957 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %956) #4
  %958 = zext i1 %957 to i8
  store i8 %958, ptr %BRANCH_TAKEN, align 1
  %959 = select i1 %957, i32 %951, i32 %952
  store i32 %959, ptr %NEXT_PC, align 4
  store ptr %953, ptr %MEMORY, align 4
  %960 = load i8, ptr %BRANCH_TAKEN, align 1
  %961 = icmp eq i8 %960, 1
  br i1 %961, label %962, label %971

962:                                              ; preds = %1128, %1082, %1036, %947
  %963 = load i32, ptr %NEXT_PC, align 4
  store i32 %963, ptr %PC, align 4
  %964 = add i32 %963, 3
  store i32 %964, ptr %NEXT_PC, align 4
  %965 = load i32, ptr %EBP, align 4
  %966 = load i32, ptr %SSBASE, align 4
  %967 = sub i32 %965, 16
  %968 = add i32 %967, %966
  %969 = load ptr, ptr %MEMORY, align 4
  %970 = call noundef i32 @__remill_read_memory_32(ptr noundef %969, i32 noundef %968) #3
  store i32 %970, ptr %EAX, align 4
  store ptr %969, ptr %MEMORY, align 4
  br label %1165

971:                                              ; preds = %947
  %972 = load i32, ptr %NEXT_PC, align 4
  store i32 %972, ptr %PC, align 4
  %973 = add i32 %972, 2
  store i32 %973, ptr %NEXT_PC, align 4
  %974 = load i32, ptr %ECX, align 4
  %975 = load i32, ptr %DSBASE, align 4
  %976 = add i32 %974, %975
  %977 = load ptr, ptr %MEMORY, align 4
  %978 = call noundef i32 @__remill_read_memory_32(ptr noundef %977, i32 noundef %976) #3
  store i32 %978, ptr %EAX, align 4
  store ptr %977, ptr %MEMORY, align 4
  br label %979

979:                                              ; preds = %971
  %980 = load i32, ptr %NEXT_PC, align 4
  store i32 %980, ptr %PC, align 4
  %981 = add i32 %980, 3
  store i32 %981, ptr %NEXT_PC, align 4
  %982 = load i32, ptr %EAX, align 4
  %983 = load i32, ptr %DSBASE, align 4
  %984 = add i32 %982, 12
  %985 = add i32 %984, %983
  %986 = load ptr, ptr %MEMORY, align 4
  %987 = call noundef i32 @__remill_read_memory_32(ptr noundef %986, i32 noundef %985) #3
  store i32 %987, ptr %EAX, align 4
  store ptr %986, ptr %MEMORY, align 4
  br label %988

988:                                              ; preds = %979
  %989 = load i32, ptr %NEXT_PC, align 4
  store i32 %989, ptr %PC, align 4
  %990 = add i32 %989, 2
  store i32 %990, ptr %NEXT_PC, align 4
  %991 = load i32, ptr %EAX, align 4
  %992 = load i32, ptr %NEXT_PC, align 4
  %993 = load ptr, ptr %MEMORY, align 4
  %994 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %995 = load i32, ptr %994, align 8
  %996 = add i32 %995, -4
  %997 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %998 = load i32, ptr %997, align 8
  %999 = add i32 %996, %998
  %1000 = call noundef ptr @__remill_write_memory_32(ptr noundef %993, i32 noundef %999, i32 noundef %992) #3
  store i32 %996, ptr %994, align 8
  %1001 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %991, ptr %1001, align 8
  store i32 %991, ptr %NEXT_PC, align 4
  store i32 %992, ptr %RETURN_PC, align 4
  store ptr %1000, ptr %MEMORY, align 4
  %1002 = load ptr, ptr %MEMORY, align 4
  %1003 = load i32, ptr %PC, align 4
  %1004 = call ptr @__remill_function_call(ptr %state, i32 %1003, ptr %1002)
  br label %1005

1005:                                             ; preds = %988
  %1006 = load i32, ptr %RETURN_PC, align 4
  store i32 %1006, ptr %NEXT_PC, align 4
  br label %1007

1007:                                             ; preds = %1005
  %1008 = load i32, ptr %NEXT_PC, align 4
  store i32 %1008, ptr %PC, align 4
  %1009 = add i32 %1008, 2
  store i32 %1009, ptr %NEXT_PC, align 4
  %1010 = load i8, ptr %AL, align 1
  %1011 = zext i8 %1010 to i32
  %1012 = load i8, ptr %AL, align 1
  %1013 = zext i8 %1012 to i32
  %1014 = load ptr, ptr %MEMORY, align 4
  %1015 = and i32 %1013, %1011
  %1016 = trunc i32 %1015 to i8
  %1017 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1017, align 1
  %1018 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1016)
  %1019 = and i8 %1018, 1
  %1020 = xor i8 %1019, 1
  %1021 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1020, ptr %1021, align 1
  %1022 = and i32 %1015, 255
  %1023 = icmp eq i8 %1016, 0
  %1024 = and i32 %1011, 255
  %1025 = and i32 %1013, 255
  %1026 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1023, i32 noundef %1024, i32 noundef %1025, i32 noundef %1022) #3
  %1027 = zext i1 %1026 to i8
  %1028 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1027, ptr %1028, align 1
  %1029 = icmp slt i8 %1016, 0
  %1030 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1029, i32 noundef %1024, i32 noundef %1025, i32 noundef %1022) #3
  %1031 = zext i1 %1030 to i8
  %1032 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1031, ptr %1032, align 1
  %1033 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1033, align 1
  %1034 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1034, align 1
  %1035 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1035, ptr %1034, align 1
  store ptr %1014, ptr %MEMORY, align 4
  br label %1036

1036:                                             ; preds = %1007
  %1037 = load i32, ptr %NEXT_PC, align 4
  store i32 %1037, ptr %PC, align 4
  %1038 = add i32 %1037, 2
  store i32 %1038, ptr %NEXT_PC, align 4
  %1039 = load i32, ptr %NEXT_PC, align 4
  %1040 = add i32 %1039, 15
  %1041 = load i32, ptr %NEXT_PC, align 4
  %1042 = load ptr, ptr %MEMORY, align 4
  %1043 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1044 = load i8, ptr %1043, align 1
  %1045 = icmp ne i8 %1044, 0
  %1046 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1045) #4
  %1047 = zext i1 %1046 to i8
  store i8 %1047, ptr %BRANCH_TAKEN, align 1
  %1048 = select i1 %1046, i32 %1040, i32 %1041
  store i32 %1048, ptr %NEXT_PC, align 4
  store ptr %1042, ptr %MEMORY, align 4
  %1049 = load i8, ptr %BRANCH_TAKEN, align 1
  %1050 = icmp eq i8 %1049, 1
  br i1 %1050, label %962, label %1051

1051:                                             ; preds = %1036
  %1052 = load i32, ptr %NEXT_PC, align 4
  store i32 %1052, ptr %PC, align 4
  %1053 = add i32 %1052, 5
  store i32 %1053, ptr %NEXT_PC, align 4
  %1054 = load i32, ptr %DSBASE, align 4
  %1055 = add i32 13256916, %1054
  %1056 = load ptr, ptr %MEMORY, align 4
  %1057 = call noundef i32 @__remill_read_memory_32(ptr noundef %1056, i32 noundef %1055) #3
  store i32 %1057, ptr %EAX, align 4
  store ptr %1056, ptr %MEMORY, align 4
  br label %1058

1058:                                             ; preds = %1051
  %1059 = load i32, ptr %NEXT_PC, align 4
  store i32 %1059, ptr %PC, align 4
  %1060 = add i32 %1059, 2
  store i32 %1060, ptr %NEXT_PC, align 4
  %1061 = load i32, ptr %EAX, align 4
  %1062 = load i32, ptr %EAX, align 4
  %1063 = load ptr, ptr %MEMORY, align 4
  %1064 = and i32 %1062, %1061
  %1065 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1065, align 1
  %1066 = trunc i32 %1064 to i8
  %1067 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1066)
  %1068 = and i8 %1067, 1
  %1069 = xor i8 %1068, 1
  %1070 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1069, ptr %1070, align 1
  %1071 = icmp eq i32 %1064, 0
  %1072 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1071, i32 noundef %1061, i32 noundef %1062, i32 noundef %1064) #3
  %1073 = zext i1 %1072 to i8
  %1074 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1073, ptr %1074, align 1
  %1075 = icmp slt i32 %1064, 0
  %1076 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1075, i32 noundef %1061, i32 noundef %1062, i32 noundef %1064) #3
  %1077 = zext i1 %1076 to i8
  %1078 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1077, ptr %1078, align 1
  %1079 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1079, align 1
  %1080 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1080, align 1
  %1081 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1081, ptr %1080, align 1
  store ptr %1063, ptr %MEMORY, align 4
  br label %1082

1082:                                             ; preds = %1058
  %1083 = load i32, ptr %NEXT_PC, align 4
  store i32 %1083, ptr %PC, align 4
  %1084 = add i32 %1083, 2
  store i32 %1084, ptr %NEXT_PC, align 4
  %1085 = load i32, ptr %NEXT_PC, align 4
  %1086 = add i32 %1085, 6
  %1087 = load i32, ptr %NEXT_PC, align 4
  %1088 = load ptr, ptr %MEMORY, align 4
  %1089 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1090 = load i8, ptr %1089, align 1
  %1091 = icmp ne i8 %1090, 0
  %1092 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1091) #4
  %1093 = zext i1 %1092 to i8
  store i8 %1093, ptr %BRANCH_TAKEN, align 1
  %1094 = select i1 %1092, i32 %1086, i32 %1087
  store i32 %1094, ptr %NEXT_PC, align 4
  store ptr %1088, ptr %MEMORY, align 4
  %1095 = load i8, ptr %BRANCH_TAKEN, align 1
  %1096 = icmp eq i8 %1095, 1
  br i1 %1096, label %962, label %1097

1097:                                             ; preds = %1082
  %1098 = load i32, ptr %NEXT_PC, align 4
  store i32 %1098, ptr %PC, align 4
  %1099 = add i32 %1098, 1
  store i32 %1099, ptr %NEXT_PC, align 4
  %1100 = load i32, ptr %EDI, align 4
  %1101 = load ptr, ptr %MEMORY, align 4
  %1102 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1103 = load i32, ptr %1102, align 8
  %1104 = add i32 %1103, -4
  %1105 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1106 = load i32, ptr %1105, align 8
  %1107 = add i32 %1104, %1106
  %1108 = call noundef ptr @__remill_write_memory_32(ptr noundef %1101, i32 noundef %1107, i32 noundef %1100) #3
  store i32 %1104, ptr %1102, align 8
  store ptr %1108, ptr %MEMORY, align 4
  br label %1109

1109:                                             ; preds = %1097
  %1110 = load i32, ptr %NEXT_PC, align 4
  store i32 %1110, ptr %PC, align 4
  %1111 = add i32 %1110, 2
  store i32 %1111, ptr %NEXT_PC, align 4
  %1112 = load i32, ptr %EAX, align 4
  %1113 = load i32, ptr %NEXT_PC, align 4
  %1114 = load ptr, ptr %MEMORY, align 4
  %1115 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1116 = load i32, ptr %1115, align 8
  %1117 = add i32 %1116, -4
  %1118 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1119 = load i32, ptr %1118, align 8
  %1120 = add i32 %1117, %1119
  %1121 = call noundef ptr @__remill_write_memory_32(ptr noundef %1114, i32 noundef %1120, i32 noundef %1113) #3
  store i32 %1117, ptr %1115, align 8
  %1122 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1112, ptr %1122, align 8
  store i32 %1112, ptr %NEXT_PC, align 4
  store i32 %1113, ptr %RETURN_PC, align 4
  store ptr %1121, ptr %MEMORY, align 4
  %1123 = load ptr, ptr %MEMORY, align 4
  %1124 = load i32, ptr %PC, align 4
  %1125 = call ptr @__remill_function_call(ptr %state, i32 %1124, ptr %1123)
  br label %1126

1126:                                             ; preds = %1109
  %1127 = load i32, ptr %RETURN_PC, align 4
  store i32 %1127, ptr %NEXT_PC, align 4
  br label %1128

1128:                                             ; preds = %1126
  %1129 = load i32, ptr %NEXT_PC, align 4
  store i32 %1129, ptr %PC, align 4
  %1130 = add i32 %1129, 3
  store i32 %1130, ptr %NEXT_PC, align 4
  %1131 = load i32, ptr %ESP, align 4
  %1132 = load ptr, ptr %MEMORY, align 4
  %1133 = add i32 4, %1131
  store i32 %1133, ptr %ESP, align 4
  %1134 = icmp ult i32 %1133, %1131
  %1135 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1134, i32 noundef %1131, i32 noundef 4, i32 noundef %1133) #3
  %1136 = zext i1 %1135 to i8
  %1137 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1136, ptr %1137, align 1
  %1138 = trunc i32 %1133 to i8
  %1139 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1138)
  %1140 = and i8 %1139, 1
  %1141 = xor i8 %1140, 1
  %1142 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1141, ptr %1142, align 1
  %1143 = xor i32 %1133, %1131
  %1144 = xor i32 %1143, 4
  %1145 = trunc i32 %1144 to i8
  %1146 = lshr i8 %1145, 4
  %1147 = and i8 %1146, 1
  %1148 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1147, ptr %1148, align 1
  %1149 = icmp eq i32 %1133, 0
  %1150 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1149, i32 noundef %1131, i32 noundef 4, i32 noundef %1133) #3
  %1151 = zext i1 %1150 to i8
  %1152 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1151, ptr %1152, align 1
  %1153 = icmp slt i32 %1133, 0
  %1154 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1153, i32 noundef %1131, i32 noundef 4, i32 noundef %1133) #3
  %1155 = zext i1 %1154 to i8
  %1156 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1155, ptr %1156, align 1
  %1157 = lshr i32 %1143, 31
  %1158 = xor i32 %1133, 4
  %1159 = lshr i32 %1158, 31
  %1160 = add nuw nsw i32 %1157, %1159
  %1161 = icmp eq i32 %1160, 2
  %1162 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1161, i32 noundef %1131, i32 noundef 4, i32 noundef %1133) #3
  %1163 = zext i1 %1162 to i8
  %1164 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1163, ptr %1164, align 1
  store ptr %1132, ptr %MEMORY, align 4
  br label %962

1165:                                             ; preds = %962
  %1166 = load i32, ptr %NEXT_PC, align 4
  store i32 %1166, ptr %PC, align 4
  %1167 = add i32 %1166, 3
  store i32 %1167, ptr %NEXT_PC, align 4
  %1168 = load i32, ptr %EDI, align 4
  %1169 = load i32, ptr %DSBASE, align 4
  %1170 = add i32 %1168, 4
  %1171 = add i32 %1170, %1169
  %1172 = load i32, ptr %EAX, align 4
  %1173 = load ptr, ptr %MEMORY, align 4
  %1174 = call noundef ptr @__remill_write_memory_32(ptr noundef %1173, i32 noundef %1171, i32 noundef %1172) #3
  store ptr %1174, ptr %MEMORY, align 4
  br label %1175

1175:                                             ; preds = %1165
  %1176 = load i32, ptr %NEXT_PC, align 4
  store i32 %1176, ptr %PC, align 4
  %1177 = add i32 %1176, 3
  store i32 %1177, ptr %NEXT_PC, align 4
  %1178 = load i32, ptr %EBP, align 4
  %1179 = load i32, ptr %SSBASE, align 4
  %1180 = sub i32 %1178, 20
  %1181 = add i32 %1180, %1179
  %1182 = load ptr, ptr %MEMORY, align 4
  %1183 = call noundef i32 @__remill_read_memory_32(ptr noundef %1182, i32 noundef %1181) #3
  store i32 %1183, ptr %EAX, align 4
  store ptr %1182, ptr %MEMORY, align 4
  br label %1184

1184:                                             ; preds = %1175
  %1185 = load i32, ptr %NEXT_PC, align 4
  store i32 %1185, ptr %PC, align 4
  %1186 = add i32 %1185, 2
  store i32 %1186, ptr %NEXT_PC, align 4
  %1187 = load i32, ptr %EDI, align 4
  %1188 = load i32, ptr %DSBASE, align 4
  %1189 = add i32 %1187, %1188
  %1190 = load i32, ptr %EAX, align 4
  %1191 = load ptr, ptr %MEMORY, align 4
  %1192 = call noundef ptr @__remill_write_memory_32(ptr noundef %1191, i32 noundef %1189, i32 noundef %1190) #3
  store ptr %1192, ptr %MEMORY, align 4
  br label %804

1193:                                             ; preds = %804
  %1194 = load i32, ptr %RETURN_PC, align 4
  store i32 %1194, ptr %NEXT_PC, align 4
  br label %1195

1195:                                             ; preds = %1193
  %1196 = load i32, ptr %NEXT_PC, align 4
  store i32 %1196, ptr %PC, align 4
  %1197 = add i32 %1196, 3
  store i32 %1197, ptr %NEXT_PC, align 4
  %1198 = load i32, ptr %ESP, align 4
  %1199 = load ptr, ptr %MEMORY, align 4
  %1200 = add i32 16, %1198
  store i32 %1200, ptr %ESP, align 4
  %1201 = icmp ult i32 %1200, %1198
  %1202 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1201, i32 noundef %1198, i32 noundef 16, i32 noundef %1200) #3
  %1203 = zext i1 %1202 to i8
  %1204 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1203, ptr %1204, align 1
  %1205 = trunc i32 %1200 to i8
  %1206 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1205)
  %1207 = and i8 %1206, 1
  %1208 = xor i8 %1207, 1
  %1209 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1208, ptr %1209, align 1
  %1210 = xor i32 %1200, %1198
  %1211 = xor i32 %1210, 16
  %1212 = trunc i32 %1211 to i8
  %1213 = lshr i8 %1212, 4
  %1214 = and i8 %1213, 1
  %1215 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1214, ptr %1215, align 1
  %1216 = icmp eq i32 %1200, 0
  %1217 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1216, i32 noundef %1198, i32 noundef 16, i32 noundef %1200) #3
  %1218 = zext i1 %1217 to i8
  %1219 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1218, ptr %1219, align 1
  %1220 = icmp slt i32 %1200, 0
  %1221 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1220, i32 noundef %1198, i32 noundef 16, i32 noundef %1200) #3
  %1222 = zext i1 %1221 to i8
  %1223 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1222, ptr %1223, align 1
  %1224 = lshr i32 %1210, 31
  %1225 = xor i32 %1200, 16
  %1226 = lshr i32 %1225, 31
  %1227 = add nuw nsw i32 %1224, %1226
  %1228 = icmp eq i32 %1227, 2
  %1229 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1228, i32 noundef %1198, i32 noundef 16, i32 noundef %1200) #3
  %1230 = zext i1 %1229 to i8
  %1231 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1230, ptr %1231, align 1
  store ptr %1199, ptr %MEMORY, align 4
  br label %1232

1232:                                             ; preds = %1195
  %1233 = load i32, ptr %NEXT_PC, align 4
  store i32 %1233, ptr %PC, align 4
  %1234 = add i32 %1233, 2
  store i32 %1234, ptr %NEXT_PC, align 4
  %1235 = load i8, ptr %AL, align 1
  %1236 = zext i8 %1235 to i32
  %1237 = load i8, ptr %AL, align 1
  %1238 = zext i8 %1237 to i32
  %1239 = load ptr, ptr %MEMORY, align 4
  %1240 = and i32 %1238, %1236
  %1241 = trunc i32 %1240 to i8
  %1242 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1242, align 1
  %1243 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1241)
  %1244 = and i8 %1243, 1
  %1245 = xor i8 %1244, 1
  %1246 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1245, ptr %1246, align 1
  %1247 = and i32 %1240, 255
  %1248 = icmp eq i8 %1241, 0
  %1249 = and i32 %1236, 255
  %1250 = and i32 %1238, 255
  %1251 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1248, i32 noundef %1249, i32 noundef %1250, i32 noundef %1247) #3
  %1252 = zext i1 %1251 to i8
  %1253 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1252, ptr %1253, align 1
  %1254 = icmp slt i8 %1241, 0
  %1255 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1254, i32 noundef %1249, i32 noundef %1250, i32 noundef %1247) #3
  %1256 = zext i1 %1255 to i8
  %1257 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1256, ptr %1257, align 1
  %1258 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1258, align 1
  %1259 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1259, align 1
  %1260 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1260, ptr %1259, align 1
  store ptr %1239, ptr %MEMORY, align 4
  br label %1261

1261:                                             ; preds = %1232
  %1262 = load i32, ptr %NEXT_PC, align 4
  store i32 %1262, ptr %PC, align 4
  %1263 = add i32 %1262, 2
  store i32 %1263, ptr %NEXT_PC, align 4
  %1264 = load i32, ptr %NEXT_PC, align 4
  %1265 = add i32 %1264, 45
  %1266 = load i32, ptr %NEXT_PC, align 4
  %1267 = load ptr, ptr %MEMORY, align 4
  %1268 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1269 = load i8, ptr %1268, align 1
  %1270 = icmp eq i8 %1269, 0
  %1271 = call zeroext i1 @__remill_compare_neq(i1 noundef zeroext %1270) #4
  %1272 = zext i1 %1271 to i8
  store i8 %1272, ptr %BRANCH_TAKEN, align 1
  %1273 = select i1 %1271, i32 %1265, i32 %1266
  store i32 %1273, ptr %NEXT_PC, align 4
  store ptr %1267, ptr %MEMORY, align 4
  %1274 = load i8, ptr %BRANCH_TAKEN, align 1
  %1275 = icmp eq i8 %1274, 1
  br i1 %1275, label %1276, label %1285

1276:                                             ; preds = %1261
  %1277 = load i32, ptr %NEXT_PC, align 4
  store i32 %1277, ptr %PC, align 4
  %1278 = add i32 %1277, 3
  store i32 %1278, ptr %NEXT_PC, align 4
  %1279 = load i32, ptr %EBP, align 4
  %1280 = load i32, ptr %SSBASE, align 4
  %1281 = add i32 %1279, 24
  %1282 = add i32 %1281, %1280
  %1283 = load ptr, ptr %MEMORY, align 4
  %1284 = call noundef i32 @__remill_read_memory_32(ptr noundef %1283, i32 noundef %1282) #3
  store i32 %1284, ptr %EDX, align 4
  store ptr %1283, ptr %MEMORY, align 4
  br label %1542

1285:                                             ; preds = %1261
  %1286 = load i32, ptr %NEXT_PC, align 4
  store i32 %1286, ptr %PC, align 4
  %1287 = add i32 %1286, 3
  store i32 %1287, ptr %NEXT_PC, align 4
  %1288 = load i32, ptr %EBX, align 4
  %1289 = load i32, ptr %DSBASE, align 4
  %1290 = add i32 %1288, 12
  %1291 = add i32 %1290, %1289
  %1292 = load ptr, ptr %MEMORY, align 4
  %1293 = call noundef i32 @__remill_read_memory_32(ptr noundef %1292, i32 noundef %1291) #3
  store i32 %1293, ptr %EAX, align 4
  store ptr %1292, ptr %MEMORY, align 4
  br label %1294

1294:                                             ; preds = %1285
  %1295 = load i32, ptr %NEXT_PC, align 4
  store i32 %1295, ptr %PC, align 4
  %1296 = add i32 %1295, 3
  store i32 %1296, ptr %NEXT_PC, align 4
  %1297 = load i32, ptr %EBP, align 4
  %1298 = load i32, ptr %SSBASE, align 4
  %1299 = add i32 %1297, 8
  %1300 = add i32 %1299, %1298
  %1301 = load ptr, ptr %MEMORY, align 4
  %1302 = call noundef i32 @__remill_read_memory_32(ptr noundef %1301, i32 noundef %1300) #3
  store i32 %1302, ptr %EDX, align 4
  store ptr %1301, ptr %MEMORY, align 4
  br label %1303

1303:                                             ; preds = %1294
  %1304 = load i32, ptr %NEXT_PC, align 4
  store i32 %1304, ptr %PC, align 4
  %1305 = add i32 %1304, 3
  store i32 %1305, ptr %NEXT_PC, align 4
  %1306 = load i32, ptr %EBX, align 4
  %1307 = load i32, ptr %DSBASE, align 4
  %1308 = add i32 %1306, 8
  %1309 = add i32 %1308, %1307
  %1310 = load ptr, ptr %MEMORY, align 4
  %1311 = call noundef i32 @__remill_read_memory_32(ptr noundef %1310, i32 noundef %1309) #3
  store i32 %1311, ptr %ECX, align 4
  store ptr %1310, ptr %MEMORY, align 4
  br label %1312

1312:                                             ; preds = %1303
  %1313 = load i32, ptr %NEXT_PC, align 4
  store i32 %1313, ptr %PC, align 4
  %1314 = add i32 %1313, 1
  store i32 %1314, ptr %NEXT_PC, align 4
  %1315 = load i32, ptr %EDX, align 4
  %1316 = load ptr, ptr %MEMORY, align 4
  %1317 = add i32 %1315, 1
  store i32 %1317, ptr %EDX, align 4
  %1318 = trunc i32 %1317 to i8
  %1319 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1318)
  %1320 = and i8 %1319, 1
  %1321 = xor i8 %1320, 1
  %1322 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1321, ptr %1322, align 1
  %1323 = xor i32 %1317, %1315
  %1324 = trunc i32 %1323 to i8
  %1325 = lshr i8 %1324, 4
  %1326 = and i8 %1325, 1
  %1327 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1326, ptr %1327, align 1
  %1328 = icmp eq i32 %1317, 0
  %1329 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1328, i32 noundef %1315, i32 noundef 1, i32 noundef %1317) #3
  %1330 = zext i1 %1329 to i8
  %1331 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1330, ptr %1331, align 1
  %1332 = icmp slt i32 %1317, 0
  %1333 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1332, i32 noundef %1315, i32 noundef 1, i32 noundef %1317) #3
  %1334 = zext i1 %1333 to i8
  %1335 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1334, ptr %1335, align 1
  %1336 = lshr i32 %1323, 31
  %1337 = lshr i32 %1317, 31
  %1338 = add nuw nsw i32 %1336, %1337
  %1339 = icmp eq i32 %1338, 2
  %1340 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1339, i32 noundef %1315, i32 noundef 1, i32 noundef %1317) #3
  %1341 = zext i1 %1340 to i8
  %1342 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1341, ptr %1342, align 1
  store ptr %1316, ptr %MEMORY, align 4
  br label %1343

1343:                                             ; preds = %1312
  %1344 = load i32, ptr %NEXT_PC, align 4
  store i32 %1344, ptr %PC, align 4
  %1345 = add i32 %1344, 2
  store i32 %1345, ptr %NEXT_PC, align 4
  %1346 = load i32, ptr %EAX, align 4
  %1347 = load i32, ptr %ECX, align 4
  %1348 = load ptr, ptr %MEMORY, align 4
  %1349 = sub i32 %1346, %1347
  store i32 %1349, ptr %EAX, align 4
  %1350 = icmp ult i32 %1346, %1347
  %1351 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1350, i32 noundef %1346, i32 noundef %1347, i32 noundef %1349) #3
  %1352 = zext i1 %1351 to i8
  %1353 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1352, ptr %1353, align 1
  %1354 = trunc i32 %1349 to i8
  %1355 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1354)
  %1356 = and i8 %1355, 1
  %1357 = xor i8 %1356, 1
  %1358 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1357, ptr %1358, align 1
  %1359 = xor i32 %1349, %1346
  %1360 = xor i32 %1359, %1347
  %1361 = trunc i32 %1360 to i8
  %1362 = lshr i8 %1361, 4
  %1363 = and i8 %1362, 1
  %1364 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1363, ptr %1364, align 1
  %1365 = icmp eq i32 %1346, %1347
  %1366 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1365, i32 noundef %1346, i32 noundef %1347, i32 noundef %1349) #3
  %1367 = zext i1 %1366 to i8
  %1368 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1367, ptr %1368, align 1
  %1369 = icmp slt i32 %1349, 0
  %1370 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1369, i32 noundef %1346, i32 noundef %1347, i32 noundef %1349) #3
  %1371 = zext i1 %1370 to i8
  %1372 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1371, ptr %1372, align 1
  %1373 = xor i32 %1347, %1346
  %1374 = lshr i32 %1373, 31
  %1375 = lshr i32 %1359, 31
  %1376 = add nuw nsw i32 %1375, %1374
  %1377 = icmp eq i32 %1376, 2
  %1378 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1377, i32 noundef %1346, i32 noundef %1347, i32 noundef %1349) #3
  %1379 = zext i1 %1378 to i8
  %1380 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1379, ptr %1380, align 1
  store ptr %1348, ptr %MEMORY, align 4
  br label %1381

1381:                                             ; preds = %1343
  %1382 = load i32, ptr %NEXT_PC, align 4
  store i32 %1382, ptr %PC, align 4
  %1383 = add i32 %1382, 3
  store i32 %1383, ptr %NEXT_PC, align 4
  %1384 = load i32, ptr %EBP, align 4
  %1385 = load i32, ptr %SSBASE, align 4
  %1386 = add i32 %1384, 8
  %1387 = add i32 %1386, %1385
  %1388 = load i32, ptr %EDX, align 4
  %1389 = load ptr, ptr %MEMORY, align 4
  %1390 = call noundef ptr @__remill_write_memory_32(ptr noundef %1389, i32 noundef %1387, i32 noundef %1388) #3
  store ptr %1390, ptr %MEMORY, align 4
  br label %1391

1391:                                             ; preds = %1381
  %1392 = load i32, ptr %NEXT_PC, align 4
  store i32 %1392, ptr %PC, align 4
  %1393 = add i32 %1392, 3
  store i32 %1393, ptr %NEXT_PC, align 4
  %1394 = load i32, ptr %EAX, align 4
  %1395 = load ptr, ptr %MEMORY, align 4
  %1396 = ashr i32 %1394, 2
  %1397 = call zeroext i8 @__remill_undefined_8() #4
  %1398 = icmp ne i8 %1397, 0
  %1399 = zext i1 %1398 to i8
  %1400 = ashr i32 %1396, 1
  store i32 %1400, ptr %EAX, align 4
  %1401 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1402 = trunc i32 %1396 to i8
  %1403 = and i8 %1402, 1
  store i8 %1403, ptr %1401, align 1
  %1404 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %1405 = trunc i32 %1400 to i8
  %1406 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1405)
  %1407 = and i8 %1406, 1
  %1408 = xor i8 %1407, 1
  store i8 %1408, ptr %1404, align 1
  %1409 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %1410 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1410, ptr %1409, align 1
  %1411 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1412 = icmp eq i32 %1400, 0
  %1413 = zext i1 %1412 to i8
  store i8 %1413, ptr %1411, align 1
  %1414 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %1415 = lshr i32 %1400, 31
  %1416 = trunc nuw nsw i32 %1415 to i8
  store i8 %1416, ptr %1414, align 1
  %1417 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1399, ptr %1417, align 1
  store ptr %1395, ptr %MEMORY, align 4
  br label %1418

1418:                                             ; preds = %1391
  %1419 = load i32, ptr %NEXT_PC, align 4
  store i32 %1419, ptr %PC, align 4
  %1420 = add i32 %1419, 2
  store i32 %1420, ptr %NEXT_PC, align 4
  %1421 = load i32, ptr %EDX, align 4
  %1422 = load i32, ptr %EAX, align 4
  %1423 = load ptr, ptr %MEMORY, align 4
  %1424 = sub i32 %1421, %1422
  %1425 = icmp ult i32 %1421, %1422
  %1426 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1425, i32 noundef %1421, i32 noundef %1422, i32 noundef %1424) #3
  %1427 = zext i1 %1426 to i8
  %1428 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1427, ptr %1428, align 1
  %1429 = trunc i32 %1424 to i8
  %1430 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1429)
  %1431 = and i8 %1430, 1
  %1432 = xor i8 %1431, 1
  %1433 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1432, ptr %1433, align 1
  %1434 = xor i32 %1424, %1421
  %1435 = xor i32 %1434, %1422
  %1436 = trunc i32 %1435 to i8
  %1437 = lshr i8 %1436, 4
  %1438 = and i8 %1437, 1
  %1439 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1438, ptr %1439, align 1
  %1440 = icmp eq i32 %1421, %1422
  %1441 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1440, i32 noundef %1421, i32 noundef %1422, i32 noundef %1424) #3
  %1442 = zext i1 %1441 to i8
  %1443 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1442, ptr %1443, align 1
  %1444 = icmp slt i32 %1424, 0
  %1445 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1444, i32 noundef %1421, i32 noundef %1422, i32 noundef %1424) #3
  %1446 = zext i1 %1445 to i8
  %1447 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1446, ptr %1447, align 1
  %1448 = xor i32 %1422, %1421
  %1449 = lshr i32 %1448, 31
  %1450 = lshr i32 %1434, 31
  %1451 = add nuw nsw i32 %1450, %1449
  %1452 = icmp eq i32 %1451, 2
  %1453 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1452, i32 noundef %1421, i32 noundef %1422, i32 noundef %1424) #3
  %1454 = zext i1 %1453 to i8
  %1455 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1454, ptr %1455, align 1
  store ptr %1423, ptr %MEMORY, align 4
  br label %1456

1456:                                             ; preds = %1418
  %1457 = load i32, ptr %NEXT_PC, align 4
  store i32 %1457, ptr %PC, align 4
  %1458 = add i32 %1457, 6
  store i32 %1458, ptr %NEXT_PC, align 4
  %1459 = load i32, ptr %NEXT_PC, align 4
  %1460 = sub i32 %1459, 135
  %1461 = load i32, ptr %NEXT_PC, align 4
  %1462 = load ptr, ptr %MEMORY, align 4
  %1463 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1464 = load i8, ptr %1463, align 1
  %1465 = icmp ne i8 %1464, 0
  %1466 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1465) #4
  %1467 = zext i1 %1466 to i8
  store i8 %1467, ptr %BRANCH_TAKEN, align 1
  %1468 = select i1 %1466, i32 %1460, i32 %1461
  store i32 %1468, ptr %NEXT_PC, align 4
  store ptr %1462, ptr %MEMORY, align 4
  %1469 = load i8, ptr %BRANCH_TAKEN, align 1
  %1470 = icmp eq i8 %1469, 1
  br i1 %1470, label %631, label %615

1471:                                             ; preds = %615
  %1472 = load i32, ptr %NEXT_PC, align 4
  store i32 %1472, ptr %PC, align 4
  %1473 = add i32 %1472, 2
  store i32 %1473, ptr %NEXT_PC, align 4
  %1474 = load i32, ptr %ESI, align 4
  %1475 = load ptr, ptr %MEMORY, align 4
  store i32 %1474, ptr %ECX, align 4
  store ptr %1475, ptr %MEMORY, align 4
  br label %1476

1476:                                             ; preds = %1471
  %1477 = load i32, ptr %NEXT_PC, align 4
  store i32 %1477, ptr %PC, align 4
  %1478 = add i32 %1477, 2
  store i32 %1478, ptr %NEXT_PC, align 4
  %1479 = load i32, ptr %ESI, align 4
  %1480 = load i32, ptr %DSBASE, align 4
  %1481 = add i32 %1479, %1480
  %1482 = load ptr, ptr %MEMORY, align 4
  %1483 = call noundef i32 @__remill_read_memory_32(ptr noundef %1482, i32 noundef %1481) #3
  store i32 %1483, ptr %EAX, align 4
  store ptr %1482, ptr %MEMORY, align 4
  br label %1484

1484:                                             ; preds = %1476
  %1485 = load i32, ptr %NEXT_PC, align 4
  store i32 %1485, ptr %PC, align 4
  %1486 = add i32 %1485, 3
  store i32 %1486, ptr %NEXT_PC, align 4
  %1487 = load i32, ptr %EAX, align 4
  %1488 = load i32, ptr %DSBASE, align 4
  %1489 = add i32 %1487, 16
  %1490 = add i32 %1489, %1488
  %1491 = load i32, ptr %NEXT_PC, align 4
  %1492 = load ptr, ptr %MEMORY, align 4
  %1493 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1494 = load i32, ptr %1493, align 8
  %1495 = add i32 %1494, -4
  %1496 = call noundef i32 @__remill_read_memory_32(ptr noundef %1492, i32 noundef %1490) #3
  %1497 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1498 = load i32, ptr %1497, align 8
  %1499 = add i32 %1498, %1495
  %1500 = call noundef ptr @__remill_write_memory_32(ptr noundef %1492, i32 noundef %1499, i32 noundef %1491) #3
  store i32 %1495, ptr %1493, align 8
  %1501 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1496, ptr %1501, align 8
  store i32 %1496, ptr %NEXT_PC, align 4
  store i32 %1491, ptr %RETURN_PC, align 4
  store ptr %1500, ptr %MEMORY, align 4
  %1502 = load ptr, ptr %MEMORY, align 4
  %1503 = load i32, ptr %PC, align 4
  %1504 = call ptr @__remill_function_call(ptr %state, i32 %1503, ptr %1502)
  br label %1505

1505:                                             ; preds = %1484
  %1506 = load i32, ptr %RETURN_PC, align 4
  store i32 %1506, ptr %NEXT_PC, align 4
  br label %1507

1507:                                             ; preds = %1505
  %1508 = load i32, ptr %NEXT_PC, align 4
  store i32 %1508, ptr %PC, align 4
  %1509 = add i32 %1508, 5
  store i32 %1509, ptr %NEXT_PC, align 4
  %1510 = load i32, ptr %NEXT_PC, align 4
  %1511 = add i32 %1510, 235
  %1512 = load ptr, ptr %MEMORY, align 4
  %1513 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1511, ptr %1513, align 8
  store i32 %1511, ptr %NEXT_PC, align 4
  store ptr %1512, ptr %MEMORY, align 4
  br label %1514

1514:                                             ; preds = %2748, %2696, %2650, %2570, %1507
  %1515 = load i32, ptr %NEXT_PC, align 4
  store i32 %1515, ptr %PC, align 4
  %1516 = add i32 %1515, 2
  store i32 %1516, ptr %NEXT_PC, align 4
  %1517 = load i8, ptr %AL, align 1
  %1518 = zext i8 %1517 to i32
  %1519 = load i8, ptr %AL, align 1
  %1520 = zext i8 %1519 to i32
  %1521 = load ptr, ptr %MEMORY, align 4
  %1522 = xor i8 %1519, %1517
  store i8 %1522, ptr %AL, align 1
  %1523 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1523, align 1
  %1524 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1522)
  %1525 = and i8 %1524, 1
  %1526 = xor i8 %1525, 1
  %1527 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1526, ptr %1527, align 1
  %1528 = zext i8 %1522 to i32
  %1529 = icmp eq i8 %1517, %1519
  %1530 = and i32 %1518, 255
  %1531 = and i32 %1520, 255
  %1532 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1529, i32 noundef %1530, i32 noundef %1531, i32 noundef %1528) #3
  %1533 = zext i1 %1532 to i8
  %1534 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1533, ptr %1534, align 1
  %1535 = icmp slt i8 %1522, 0
  %1536 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1535, i32 noundef %1530, i32 noundef %1531, i32 noundef %1528) #3
  %1537 = zext i1 %1536 to i8
  %1538 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1537, ptr %1538, align 1
  %1539 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1539, align 1
  %1540 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1540, align 1
  %1541 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1541, ptr %1540, align 1
  store ptr %1521, ptr %MEMORY, align 4
  br label %2785

1542:                                             ; preds = %1276
  %1543 = load i32, ptr %NEXT_PC, align 4
  store i32 %1543, ptr %PC, align 4
  %1544 = add i32 %1543, 2
  store i32 %1544, ptr %NEXT_PC, align 4
  %1545 = load i32, ptr %EDX, align 4
  %1546 = load i32, ptr %EDX, align 4
  %1547 = load ptr, ptr %MEMORY, align 4
  %1548 = and i32 %1546, %1545
  %1549 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %1549, align 1
  %1550 = trunc i32 %1548 to i8
  %1551 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1550)
  %1552 = and i8 %1551, 1
  %1553 = xor i8 %1552, 1
  %1554 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1553, ptr %1554, align 1
  %1555 = icmp eq i32 %1548, 0
  %1556 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1555, i32 noundef %1545, i32 noundef %1546, i32 noundef %1548) #3
  %1557 = zext i1 %1556 to i8
  %1558 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1557, ptr %1558, align 1
  %1559 = icmp slt i32 %1548, 0
  %1560 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1559, i32 noundef %1545, i32 noundef %1546, i32 noundef %1548) #3
  %1561 = zext i1 %1560 to i8
  %1562 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1561, ptr %1562, align 1
  %1563 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %1563, align 1
  %1564 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1564, align 1
  %1565 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %1565, ptr %1564, align 1
  store ptr %1547, ptr %MEMORY, align 4
  br label %1566

1566:                                             ; preds = %1542
  %1567 = load i32, ptr %NEXT_PC, align 4
  store i32 %1567, ptr %PC, align 4
  %1568 = add i32 %1567, 2
  store i32 %1568, ptr %NEXT_PC, align 4
  %1569 = load i32, ptr %NEXT_PC, align 4
  %1570 = add i32 %1569, 14
  %1571 = load i32, ptr %NEXT_PC, align 4
  %1572 = load ptr, ptr %MEMORY, align 4
  %1573 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1574 = load i8, ptr %1573, align 1
  %1575 = icmp ne i8 %1574, 0
  %1576 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1575) #4
  %1577 = zext i1 %1576 to i8
  store i8 %1577, ptr %BRANCH_TAKEN, align 1
  %1578 = select i1 %1576, i32 %1570, i32 %1571
  store i32 %1578, ptr %NEXT_PC, align 4
  store ptr %1572, ptr %MEMORY, align 4
  %1579 = load i8, ptr %BRANCH_TAKEN, align 1
  %1580 = icmp eq i8 %1579, 1
  br i1 %1580, label %1581, label %1590

1581:                                             ; preds = %1628, %1566
  %1582 = load i32, ptr %NEXT_PC, align 4
  store i32 %1582, ptr %PC, align 4
  %1583 = add i32 %1582, 7
  store i32 %1583, ptr %NEXT_PC, align 4
  %1584 = load i32, ptr %EBP, align 4
  %1585 = load i32, ptr %SSBASE, align 4
  %1586 = sub i32 %1584, 4
  %1587 = add i32 %1586, %1585
  %1588 = load ptr, ptr %MEMORY, align 4
  %1589 = call noundef ptr @__remill_write_memory_32(ptr noundef %1588, i32 noundef %1587, i32 noundef 1) #3
  store ptr %1589, ptr %MEMORY, align 4
  br label %1637

1590:                                             ; preds = %1566
  %1591 = load i32, ptr %NEXT_PC, align 4
  store i32 %1591, ptr %PC, align 4
  %1592 = add i32 %1591, 3
  store i32 %1592, ptr %NEXT_PC, align 4
  %1593 = load i32, ptr %EBX, align 4
  %1594 = load i32, ptr %DSBASE, align 4
  %1595 = add i32 %1593, 8
  %1596 = add i32 %1595, %1594
  %1597 = load ptr, ptr %MEMORY, align 4
  %1598 = call noundef i32 @__remill_read_memory_32(ptr noundef %1597, i32 noundef %1596) #3
  store i32 %1598, ptr %EAX, align 4
  store ptr %1597, ptr %MEMORY, align 4
  br label %1599

1599:                                             ; preds = %1590
  %1600 = load i32, ptr %NEXT_PC, align 4
  store i32 %1600, ptr %PC, align 4
  %1601 = add i32 %1600, 3
  store i32 %1601, ptr %NEXT_PC, align 4
  %1602 = load i32, ptr %EBP, align 4
  %1603 = load i32, ptr %SSBASE, align 4
  %1604 = add i32 %1602, 8
  %1605 = add i32 %1604, %1603
  %1606 = load ptr, ptr %MEMORY, align 4
  %1607 = call noundef i32 @__remill_read_memory_32(ptr noundef %1606, i32 noundef %1605) #3
  store i32 %1607, ptr %ECX, align 4
  store ptr %1606, ptr %MEMORY, align 4
  br label %1608

1608:                                             ; preds = %1599
  %1609 = load i32, ptr %NEXT_PC, align 4
  store i32 %1609, ptr %PC, align 4
  %1610 = add i32 %1609, 3
  store i32 %1610, ptr %NEXT_PC, align 4
  %1611 = load i32, ptr %EAX, align 4
  %1612 = load i32, ptr %ECX, align 4
  %1613 = load i32, ptr %DSBASE, align 4
  %1614 = mul i32 %1612, 8
  %1615 = add i32 %1611, %1614
  %1616 = add i32 %1615, %1613
  %1617 = load ptr, ptr %MEMORY, align 4
  %1618 = call noundef i32 @__remill_read_memory_32(ptr noundef %1617, i32 noundef %1616) #3
  store i32 %1618, ptr %EAX, align 4
  store ptr %1617, ptr %MEMORY, align 4
  br label %1619

1619:                                             ; preds = %1608
  %1620 = load i32, ptr %NEXT_PC, align 4
  store i32 %1620, ptr %PC, align 4
  %1621 = add i32 %1620, 3
  store i32 %1621, ptr %NEXT_PC, align 4
  %1622 = load i32, ptr %EAX, align 4
  %1623 = load i32, ptr %DSBASE, align 4
  %1624 = add i32 %1622, 12
  %1625 = add i32 %1624, %1623
  %1626 = load ptr, ptr %MEMORY, align 4
  %1627 = call noundef i32 @__remill_read_memory_32(ptr noundef %1626, i32 noundef %1625) #3
  store i32 %1627, ptr %EAX, align 4
  store ptr %1626, ptr %MEMORY, align 4
  br label %1628

1628:                                             ; preds = %1619
  %1629 = load i32, ptr %NEXT_PC, align 4
  store i32 %1629, ptr %PC, align 4
  %1630 = add i32 %1629, 2
  store i32 %1630, ptr %NEXT_PC, align 4
  %1631 = load i32, ptr %EDX, align 4
  %1632 = load i32, ptr %DSBASE, align 4
  %1633 = add i32 %1631, %1632
  %1634 = load i32, ptr %EAX, align 4
  %1635 = load ptr, ptr %MEMORY, align 4
  %1636 = call noundef ptr @__remill_write_memory_32(ptr noundef %1635, i32 noundef %1633, i32 noundef %1634) #3
  store ptr %1636, ptr %MEMORY, align 4
  br label %1581

1637:                                             ; preds = %1581
  %1638 = load i32, ptr %NEXT_PC, align 4
  store i32 %1638, ptr %PC, align 4
  %1639 = add i32 %1638, 2
  store i32 %1639, ptr %NEXT_PC, align 4
  %1640 = load i32, ptr %ESI, align 4
  %1641 = load ptr, ptr %MEMORY, align 4
  store i32 %1640, ptr %ECX, align 4
  store ptr %1641, ptr %MEMORY, align 4
  br label %1642

1642:                                             ; preds = %1637
  %1643 = load i32, ptr %NEXT_PC, align 4
  store i32 %1643, ptr %PC, align 4
  %1644 = add i32 %1643, 2
  store i32 %1644, ptr %NEXT_PC, align 4
  %1645 = load i32, ptr %ESI, align 4
  %1646 = load i32, ptr %DSBASE, align 4
  %1647 = add i32 %1645, %1646
  %1648 = load ptr, ptr %MEMORY, align 4
  %1649 = call noundef i32 @__remill_read_memory_32(ptr noundef %1648, i32 noundef %1647) #3
  store i32 %1649, ptr %EAX, align 4
  store ptr %1648, ptr %MEMORY, align 4
  br label %1650

1650:                                             ; preds = %1642
  %1651 = load i32, ptr %NEXT_PC, align 4
  store i32 %1651, ptr %PC, align 4
  %1652 = add i32 %1651, 3
  store i32 %1652, ptr %NEXT_PC, align 4
  %1653 = load i32, ptr %EAX, align 4
  %1654 = load i32, ptr %DSBASE, align 4
  %1655 = add i32 %1653, 16
  %1656 = add i32 %1655, %1654
  %1657 = load i32, ptr %NEXT_PC, align 4
  %1658 = load ptr, ptr %MEMORY, align 4
  %1659 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1660 = load i32, ptr %1659, align 8
  %1661 = add i32 %1660, -4
  %1662 = call noundef i32 @__remill_read_memory_32(ptr noundef %1658, i32 noundef %1656) #3
  %1663 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1664 = load i32, ptr %1663, align 8
  %1665 = add i32 %1664, %1661
  %1666 = call noundef ptr @__remill_write_memory_32(ptr noundef %1658, i32 noundef %1665, i32 noundef %1657) #3
  store i32 %1661, ptr %1659, align 8
  %1667 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1662, ptr %1667, align 8
  store i32 %1662, ptr %NEXT_PC, align 4
  store i32 %1657, ptr %RETURN_PC, align 4
  store ptr %1666, ptr %MEMORY, align 4
  %1668 = load ptr, ptr %MEMORY, align 4
  %1669 = load i32, ptr %PC, align 4
  %1670 = call ptr @__remill_function_call(ptr %state, i32 %1669, ptr %1668)
  br label %1671

1671:                                             ; preds = %1650
  %1672 = load i32, ptr %RETURN_PC, align 4
  store i32 %1672, ptr %NEXT_PC, align 4
  br label %1673

1673:                                             ; preds = %1671
  %1674 = load i32, ptr %NEXT_PC, align 4
  store i32 %1674, ptr %PC, align 4
  %1675 = add i32 %1674, 2
  store i32 %1675, ptr %NEXT_PC, align 4
  %1676 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %AL, align 1
  store ptr %1676, ptr %MEMORY, align 4
  br label %1677

1677:                                             ; preds = %1673
  %1678 = load i32, ptr %NEXT_PC, align 4
  store i32 %1678, ptr %PC, align 4
  %1679 = add i32 %1678, 3
  store i32 %1679, ptr %NEXT_PC, align 4
  %1680 = load i32, ptr %EBP, align 4
  %1681 = load i32, ptr %SSBASE, align 4
  %1682 = sub i32 %1680, 12
  %1683 = add i32 %1682, %1681
  %1684 = load ptr, ptr %MEMORY, align 4
  %1685 = call noundef i32 @__remill_read_memory_32(ptr noundef %1684, i32 noundef %1683) #3
  store i32 %1685, ptr %ECX, align 4
  store ptr %1684, ptr %MEMORY, align 4
  br label %1686

1686:                                             ; preds = %1677
  %1687 = load i32, ptr %NEXT_PC, align 4
  store i32 %1687, ptr %PC, align 4
  %1688 = add i32 %1687, 7
  store i32 %1688, ptr %NEXT_PC, align 4
  %1689 = load i32, ptr %FSBASE, align 4
  %1690 = add i32 0, %1689
  %1691 = load i32, ptr %ECX, align 4
  %1692 = load ptr, ptr %MEMORY, align 4
  %1693 = call noundef ptr @__remill_write_memory_32(ptr noundef %1692, i32 noundef %1690, i32 noundef %1691) #3
  store ptr %1693, ptr %MEMORY, align 4
  br label %1694

1694:                                             ; preds = %1686
  %1695 = load i32, ptr %NEXT_PC, align 4
  store i32 %1695, ptr %PC, align 4
  %1696 = add i32 %1695, 1
  store i32 %1696, ptr %NEXT_PC, align 4
  %1697 = load ptr, ptr %MEMORY, align 4
  %1698 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1699 = load i32, ptr %1698, align 8
  %1700 = add i32 %1699, 4
  store i32 %1700, ptr %1698, align 8
  %1701 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1702 = load i32, ptr %1701, align 8
  %1703 = add i32 %1702, %1699
  %1704 = call noundef i32 @__remill_read_memory_32(ptr noundef %1697, i32 noundef %1703) #3
  store i32 %1704, ptr %ECX, align 4
  store ptr %1697, ptr %MEMORY, align 4
  br label %1705

1705:                                             ; preds = %1694
  %1706 = load i32, ptr %NEXT_PC, align 4
  store i32 %1706, ptr %PC, align 4
  %1707 = add i32 %1706, 1
  store i32 %1707, ptr %NEXT_PC, align 4
  %1708 = load ptr, ptr %MEMORY, align 4
  %1709 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1710 = load i32, ptr %1709, align 8
  %1711 = add i32 %1710, 4
  store i32 %1711, ptr %1709, align 8
  %1712 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1713 = load i32, ptr %1712, align 8
  %1714 = add i32 %1713, %1710
  %1715 = call noundef i32 @__remill_read_memory_32(ptr noundef %1708, i32 noundef %1714) #3
  store i32 %1715, ptr %EDI, align 4
  store ptr %1708, ptr %MEMORY, align 4
  br label %1716

1716:                                             ; preds = %1705
  %1717 = load i32, ptr %NEXT_PC, align 4
  store i32 %1717, ptr %PC, align 4
  %1718 = add i32 %1717, 1
  store i32 %1718, ptr %NEXT_PC, align 4
  %1719 = load ptr, ptr %MEMORY, align 4
  %1720 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1721 = load i32, ptr %1720, align 8
  %1722 = add i32 %1721, 4
  store i32 %1722, ptr %1720, align 8
  %1723 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1724 = load i32, ptr %1723, align 8
  %1725 = add i32 %1724, %1721
  %1726 = call noundef i32 @__remill_read_memory_32(ptr noundef %1719, i32 noundef %1725) #3
  store i32 %1726, ptr %ESI, align 4
  store ptr %1719, ptr %MEMORY, align 4
  br label %1727

1727:                                             ; preds = %1716
  %1728 = load i32, ptr %NEXT_PC, align 4
  store i32 %1728, ptr %PC, align 4
  %1729 = add i32 %1728, 1
  store i32 %1729, ptr %NEXT_PC, align 4
  %1730 = load ptr, ptr %MEMORY, align 4
  %1731 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1732 = load i32, ptr %1731, align 8
  %1733 = add i32 %1732, 4
  store i32 %1733, ptr %1731, align 8
  %1734 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1735 = load i32, ptr %1734, align 8
  %1736 = add i32 %1735, %1732
  %1737 = call noundef i32 @__remill_read_memory_32(ptr noundef %1730, i32 noundef %1736) #3
  store i32 %1737, ptr %EBX, align 4
  store ptr %1730, ptr %MEMORY, align 4
  br label %1738

1738:                                             ; preds = %1727
  %1739 = load i32, ptr %NEXT_PC, align 4
  store i32 %1739, ptr %PC, align 4
  %1740 = add i32 %1739, 2
  store i32 %1740, ptr %NEXT_PC, align 4
  %1741 = load i32, ptr %EBP, align 4
  %1742 = load ptr, ptr %MEMORY, align 4
  store i32 %1741, ptr %ESP, align 4
  store ptr %1742, ptr %MEMORY, align 4
  br label %1743

1743:                                             ; preds = %1738
  %1744 = load i32, ptr %NEXT_PC, align 4
  store i32 %1744, ptr %PC, align 4
  %1745 = add i32 %1744, 1
  store i32 %1745, ptr %NEXT_PC, align 4
  %1746 = load ptr, ptr %MEMORY, align 4
  %1747 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1748 = load i32, ptr %1747, align 8
  %1749 = add i32 %1748, 4
  store i32 %1749, ptr %1747, align 8
  %1750 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1751 = load i32, ptr %1750, align 8
  %1752 = add i32 %1751, %1748
  %1753 = call noundef i32 @__remill_read_memory_32(ptr noundef %1746, i32 noundef %1752) #3
  store i32 %1753, ptr %EBP, align 4
  store ptr %1746, ptr %MEMORY, align 4
  br label %1754

1754:                                             ; preds = %1743
  %1755 = load i32, ptr %NEXT_PC, align 4
  store i32 %1755, ptr %PC, align 4
  %1756 = add i32 %1755, 3
  store i32 %1756, ptr %NEXT_PC, align 4
  %1757 = load ptr, ptr %MEMORY, align 4
  %1758 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1759 = load i32, ptr %1758, align 8
  %1760 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1761 = load i32, ptr %1760, align 8
  %1762 = add i32 %1761, %1759
  %1763 = call noundef i32 @__remill_read_memory_32(ptr noundef %1757, i32 noundef %1762) #3
  %1764 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1763, ptr %1764, align 8
  store i32 %1763, ptr %NEXT_PC, align 4
  %1765 = load i32, ptr %1758, align 8
  %1766 = add i32 24, %1765
  store i32 %1766, ptr %1758, align 8
  store ptr %1757, ptr %MEMORY, align 4
  %1767 = load i32, ptr %NEXT_PC, align 4
  store i32 %1767, ptr %PC, align 4
  %1768 = load ptr, ptr %MEMORY, align 4
  %1769 = load i32, ptr %PC, align 4
  %1770 = tail call ptr @__remill_function_return(ptr %state, i32 %1769, ptr %1768)
  ret ptr %1770

1771:                                             ; preds = %255
  %1772 = load i32, ptr %NEXT_PC, align 4
  store i32 %1772, ptr %PC, align 4
  %1773 = add i32 %1772, 1
  store i32 %1773, ptr %NEXT_PC, align 4
  %1774 = load i32, ptr %ECX, align 4
  %1775 = load ptr, ptr %MEMORY, align 4
  %1776 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1777 = load i32, ptr %1776, align 8
  %1778 = add i32 %1777, -4
  %1779 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1780 = load i32, ptr %1779, align 8
  %1781 = add i32 %1778, %1780
  %1782 = call noundef ptr @__remill_write_memory_32(ptr noundef %1775, i32 noundef %1781, i32 noundef %1774) #3
  store i32 %1778, ptr %1776, align 8
  store ptr %1782, ptr %MEMORY, align 4
  br label %1783

1783:                                             ; preds = %1771
  %1784 = load i32, ptr %NEXT_PC, align 4
  store i32 %1784, ptr %PC, align 4
  %1785 = add i32 %1784, 3
  store i32 %1785, ptr %NEXT_PC, align 4
  %1786 = load i32, ptr %EBP, align 4
  %1787 = sub i32 %1786, 28
  %1788 = load ptr, ptr %MEMORY, align 4
  store i32 %1787, ptr %ECX, align 4
  store ptr %1788, ptr %MEMORY, align 4
  br label %1789

1789:                                             ; preds = %1783
  %1790 = load i32, ptr %NEXT_PC, align 4
  store i32 %1790, ptr %PC, align 4
  %1791 = add i32 %1790, 1
  store i32 %1791, ptr %NEXT_PC, align 4
  %1792 = load i32, ptr %ECX, align 4
  %1793 = load ptr, ptr %MEMORY, align 4
  %1794 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1795 = load i32, ptr %1794, align 8
  %1796 = add i32 %1795, -4
  %1797 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1798 = load i32, ptr %1797, align 8
  %1799 = add i32 %1796, %1798
  %1800 = call noundef ptr @__remill_write_memory_32(ptr noundef %1793, i32 noundef %1799, i32 noundef %1792) #3
  store i32 %1796, ptr %1794, align 8
  store ptr %1800, ptr %MEMORY, align 4
  br label %1801

1801:                                             ; preds = %1789
  %1802 = load i32, ptr %NEXT_PC, align 4
  store i32 %1802, ptr %PC, align 4
  %1803 = add i32 %1802, 2
  store i32 %1803, ptr %NEXT_PC, align 4
  %1804 = load i32, ptr %EBX, align 4
  %1805 = load ptr, ptr %MEMORY, align 4
  store i32 %1804, ptr %ECX, align 4
  store ptr %1805, ptr %MEMORY, align 4
  br label %1806

1806:                                             ; preds = %1801
  %1807 = load i32, ptr %NEXT_PC, align 4
  store i32 %1807, ptr %PC, align 4
  %1808 = add i32 %1807, 3
  store i32 %1808, ptr %NEXT_PC, align 4
  %1809 = load i32, ptr %EAX, align 4
  %1810 = load i32, ptr %DSBASE, align 4
  %1811 = add i32 %1809, 40
  %1812 = add i32 %1811, %1810
  %1813 = load i32, ptr %NEXT_PC, align 4
  %1814 = load ptr, ptr %MEMORY, align 4
  %1815 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1816 = load i32, ptr %1815, align 8
  %1817 = add i32 %1816, -4
  %1818 = call noundef i32 @__remill_read_memory_32(ptr noundef %1814, i32 noundef %1812) #3
  %1819 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1820 = load i32, ptr %1819, align 8
  %1821 = add i32 %1820, %1817
  %1822 = call noundef ptr @__remill_write_memory_32(ptr noundef %1814, i32 noundef %1821, i32 noundef %1813) #3
  store i32 %1817, ptr %1815, align 8
  %1823 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1818, ptr %1823, align 8
  store i32 %1818, ptr %NEXT_PC, align 4
  store i32 %1813, ptr %RETURN_PC, align 4
  store ptr %1822, ptr %MEMORY, align 4
  %1824 = load ptr, ptr %MEMORY, align 4
  %1825 = load i32, ptr %PC, align 4
  %1826 = call ptr @__remill_function_call(ptr %state, i32 %1825, ptr %1824)
  br label %1827

1827:                                             ; preds = %1806
  %1828 = load i32, ptr %RETURN_PC, align 4
  store i32 %1828, ptr %NEXT_PC, align 4
  br label %1829

1829:                                             ; preds = %1827
  %1830 = load i32, ptr %NEXT_PC, align 4
  store i32 %1830, ptr %PC, align 4
  %1831 = add i32 %1830, 7
  store i32 %1831, ptr %NEXT_PC, align 4
  %1832 = load i32, ptr %EBP, align 4
  %1833 = load i32, ptr %SSBASE, align 4
  %1834 = sub i32 %1832, 4
  %1835 = add i32 %1834, %1833
  %1836 = load ptr, ptr %MEMORY, align 4
  %1837 = call noundef ptr @__remill_write_memory_32(ptr noundef %1836, i32 noundef %1835, i32 noundef 3) #3
  store ptr %1837, ptr %MEMORY, align 4
  br label %1838

1838:                                             ; preds = %1829
  %1839 = load i32, ptr %NEXT_PC, align 4
  store i32 %1839, ptr %PC, align 4
  %1840 = add i32 %1839, 4
  store i32 %1840, ptr %NEXT_PC, align 4
  %1841 = load i32, ptr %EBP, align 4
  %1842 = load i32, ptr %SSBASE, align 4
  %1843 = sub i32 %1841, 28
  %1844 = add i32 %1843, %1842
  %1845 = load ptr, ptr %MEMORY, align 4
  %1846 = call noundef i32 @__remill_read_memory_32(ptr noundef %1845, i32 noundef %1844) #3
  %1847 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %1846, i32 noundef 0, i32 noundef %1846) #3
  %1848 = zext i1 %1847 to i8
  %1849 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1848, ptr %1849, align 1
  %1850 = trunc i32 %1846 to i8
  %1851 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1850)
  %1852 = and i8 %1851, 1
  %1853 = xor i8 %1852, 1
  %1854 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1853, ptr %1854, align 1
  %1855 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %1855, align 1
  %1856 = icmp eq i32 %1846, 0
  %1857 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1856, i32 noundef %1846, i32 noundef 0, i32 noundef %1846) #3
  %1858 = zext i1 %1857 to i8
  %1859 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1858, ptr %1859, align 1
  %1860 = icmp slt i32 %1846, 0
  %1861 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1860, i32 noundef %1846, i32 noundef 0, i32 noundef %1846) #3
  %1862 = zext i1 %1861 to i8
  %1863 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1862, ptr %1863, align 1
  %1864 = lshr i32 %1846, 31
  %1865 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %1846, i32 noundef 0, i32 noundef %1846) #3
  %1866 = zext i1 %1865 to i8
  %1867 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1866, ptr %1867, align 1
  store ptr %1845, ptr %MEMORY, align 4
  br label %1868

1868:                                             ; preds = %1838
  %1869 = load i32, ptr %NEXT_PC, align 4
  store i32 %1869, ptr %PC, align 4
  %1870 = add i32 %1869, 2
  store i32 %1870, ptr %NEXT_PC, align 4
  %1871 = load i32, ptr %NEXT_PC, align 4
  %1872 = add i32 %1871, 110
  %1873 = load i32, ptr %NEXT_PC, align 4
  %1874 = load ptr, ptr %MEMORY, align 4
  %1875 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1876 = load i8, ptr %1875, align 1
  %1877 = icmp ne i8 %1876, 0
  %1878 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %1877) #4
  %1879 = zext i1 %1878 to i8
  store i8 %1879, ptr %BRANCH_TAKEN, align 1
  %1880 = select i1 %1878, i32 %1872, i32 %1873
  store i32 %1880, ptr %NEXT_PC, align 4
  store ptr %1874, ptr %MEMORY, align 4
  %1881 = load i8, ptr %BRANCH_TAKEN, align 1
  %1882 = icmp eq i8 %1881, 1
  br i1 %1882, label %1883, label %1892

1883:                                             ; preds = %2092, %1868
  %1884 = load i32, ptr %NEXT_PC, align 4
  store i32 %1884, ptr %PC, align 4
  %1885 = add i32 %1884, 7
  store i32 %1885, ptr %NEXT_PC, align 4
  %1886 = load i32, ptr %EBP, align 4
  %1887 = load i32, ptr %SSBASE, align 4
  %1888 = sub i32 %1886, 4
  %1889 = add i32 %1888, %1887
  %1890 = load ptr, ptr %MEMORY, align 4
  %1891 = call noundef ptr @__remill_write_memory_32(ptr noundef %1890, i32 noundef %1889, i32 noundef 5) #3
  store ptr %1891, ptr %MEMORY, align 4
  br label %2537

1892:                                             ; preds = %1868
  %1893 = load i32, ptr %NEXT_PC, align 4
  store i32 %1893, ptr %PC, align 4
  %1894 = add i32 %1893, 3
  store i32 %1894, ptr %NEXT_PC, align 4
  %1895 = load i32, ptr %EBP, align 4
  %1896 = load i32, ptr %SSBASE, align 4
  %1897 = add i32 %1895, 20
  %1898 = add i32 %1897, %1896
  %1899 = load ptr, ptr %MEMORY, align 4
  %1900 = call noundef i32 @__remill_read_memory_32(ptr noundef %1899, i32 noundef %1898) #3
  %1901 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1902 = load i32, ptr %1901, align 8
  %1903 = add i32 %1902, -4
  %1904 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1905 = load i32, ptr %1904, align 8
  %1906 = add i32 %1903, %1905
  %1907 = call noundef ptr @__remill_write_memory_32(ptr noundef %1899, i32 noundef %1906, i32 noundef %1900) #3
  store i32 %1903, ptr %1901, align 8
  store ptr %1907, ptr %MEMORY, align 4
  br label %1908

1908:                                             ; preds = %1892
  %1909 = load i32, ptr %NEXT_PC, align 4
  store i32 %1909, ptr %PC, align 4
  %1910 = add i32 %1909, 3
  store i32 %1910, ptr %NEXT_PC, align 4
  %1911 = load i32, ptr %EBP, align 4
  %1912 = sub i32 %1911, 28
  %1913 = load ptr, ptr %MEMORY, align 4
  store i32 %1912, ptr %EAX, align 4
  store ptr %1913, ptr %MEMORY, align 4
  br label %1914

1914:                                             ; preds = %1908
  %1915 = load i32, ptr %NEXT_PC, align 4
  store i32 %1915, ptr %PC, align 4
  %1916 = add i32 %1915, 3
  store i32 %1916, ptr %NEXT_PC, align 4
  %1917 = load i32, ptr %EBP, align 4
  %1918 = load i32, ptr %SSBASE, align 4
  %1919 = add i32 %1917, 16
  %1920 = add i32 %1919, %1918
  %1921 = load ptr, ptr %MEMORY, align 4
  %1922 = call noundef i32 @__remill_read_memory_32(ptr noundef %1921, i32 noundef %1920) #3
  %1923 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1924 = load i32, ptr %1923, align 8
  %1925 = add i32 %1924, -4
  %1926 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1927 = load i32, ptr %1926, align 8
  %1928 = add i32 %1925, %1927
  %1929 = call noundef ptr @__remill_write_memory_32(ptr noundef %1921, i32 noundef %1928, i32 noundef %1922) #3
  store i32 %1925, ptr %1923, align 8
  store ptr %1929, ptr %MEMORY, align 4
  br label %1930

1930:                                             ; preds = %1914
  %1931 = load i32, ptr %NEXT_PC, align 4
  store i32 %1931, ptr %PC, align 4
  %1932 = add i32 %1931, 3
  store i32 %1932, ptr %NEXT_PC, align 4
  %1933 = load i32, ptr %ESP, align 4
  %1934 = load ptr, ptr %MEMORY, align 4
  %1935 = sub i32 %1933, 8
  store i32 %1935, ptr %ESP, align 4
  %1936 = icmp ult i32 %1933, 8
  %1937 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1936, i32 noundef %1933, i32 noundef 8, i32 noundef %1935) #3
  %1938 = zext i1 %1937 to i8
  %1939 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1938, ptr %1939, align 1
  %1940 = trunc i32 %1935 to i8
  %1941 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1940)
  %1942 = and i8 %1941, 1
  %1943 = xor i8 %1942, 1
  %1944 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1943, ptr %1944, align 1
  %1945 = xor i32 %1935, %1933
  %1946 = xor i32 %1945, 8
  %1947 = trunc i32 %1946 to i8
  %1948 = lshr i8 %1947, 4
  %1949 = and i8 %1948, 1
  %1950 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1949, ptr %1950, align 1
  %1951 = icmp eq i32 %1933, 8
  %1952 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1951, i32 noundef %1933, i32 noundef 8, i32 noundef %1935) #3
  %1953 = zext i1 %1952 to i8
  %1954 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1953, ptr %1954, align 1
  %1955 = icmp slt i32 %1935, 0
  %1956 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1955, i32 noundef %1933, i32 noundef 8, i32 noundef %1935) #3
  %1957 = zext i1 %1956 to i8
  %1958 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1957, ptr %1958, align 1
  %1959 = xor i32 8, %1933
  %1960 = lshr i32 %1959, 31
  %1961 = lshr i32 %1945, 31
  %1962 = add nuw nsw i32 %1961, %1960
  %1963 = icmp eq i32 %1962, 2
  %1964 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1963, i32 noundef %1933, i32 noundef 8, i32 noundef %1935) #3
  %1965 = zext i1 %1964 to i8
  %1966 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1965, ptr %1966, align 1
  store ptr %1934, ptr %MEMORY, align 4
  br label %1967

1967:                                             ; preds = %1930
  %1968 = load i32, ptr %NEXT_PC, align 4
  store i32 %1968, ptr %PC, align 4
  %1969 = add i32 %1968, 2
  store i32 %1969, ptr %NEXT_PC, align 4
  %1970 = load i32, ptr %ESP, align 4
  %1971 = load ptr, ptr %MEMORY, align 4
  store i32 %1970, ptr %ECX, align 4
  store ptr %1971, ptr %MEMORY, align 4
  br label %1972

1972:                                             ; preds = %1967
  %1973 = load i32, ptr %NEXT_PC, align 4
  store i32 %1973, ptr %PC, align 4
  %1974 = add i32 %1973, 1
  store i32 %1974, ptr %NEXT_PC, align 4
  %1975 = load i32, ptr %EAX, align 4
  %1976 = load ptr, ptr %MEMORY, align 4
  %1977 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1978 = load i32, ptr %1977, align 8
  %1979 = add i32 %1978, -4
  %1980 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1981 = load i32, ptr %1980, align 8
  %1982 = add i32 %1979, %1981
  %1983 = call noundef ptr @__remill_write_memory_32(ptr noundef %1976, i32 noundef %1982, i32 noundef %1975) #3
  store i32 %1979, ptr %1977, align 8
  store ptr %1983, ptr %MEMORY, align 4
  br label %1984

1984:                                             ; preds = %1972
  %1985 = load i32, ptr %NEXT_PC, align 4
  store i32 %1985, ptr %PC, align 4
  %1986 = add i32 %1985, 5
  store i32 %1986, ptr %NEXT_PC, align 4
  %1987 = load i32, ptr %NEXT_PC, align 4
  %1988 = sub i32 %1987, 1220288
  %1989 = load i32, ptr %NEXT_PC, align 4
  %1990 = load ptr, ptr %MEMORY, align 4
  %1991 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1992 = load i32, ptr %1991, align 8
  %1993 = add i32 %1992, -4
  %1994 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1995 = load i32, ptr %1994, align 8
  %1996 = add i32 %1993, %1995
  %1997 = call noundef ptr @__remill_write_memory_32(ptr noundef %1990, i32 noundef %1996, i32 noundef %1989) #3
  store i32 %1993, ptr %1991, align 8
  %1998 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1988, ptr %1998, align 8
  store i32 %1988, ptr %NEXT_PC, align 4
  store i32 %1989, ptr %RETURN_PC, align 4
  store ptr %1997, ptr %MEMORY, align 4
  %1999 = load ptr, ptr %MEMORY, align 4
  %2000 = load i32, ptr %PC, align 4
  %2001 = call ptr @sub_911440(ptr %state, i32 %2000, ptr %1999)
  %2002 = load i32, ptr %RETURN_PC, align 4
  store i32 %2002, ptr %NEXT_PC, align 4
  br label %2003

2003:                                             ; preds = %1984
  %2004 = load i32, ptr %NEXT_PC, align 4
  store i32 %2004, ptr %PC, align 4
  %2005 = add i32 %2004, 3
  store i32 %2005, ptr %NEXT_PC, align 4
  %2006 = load i32, ptr %EBP, align 4
  %2007 = load i32, ptr %SSBASE, align 4
  %2008 = add i32 %2006, 12
  %2009 = add i32 %2008, %2007
  %2010 = load i32, ptr %NEXT_PC, align 4
  %2011 = load ptr, ptr %MEMORY, align 4
  %2012 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2013 = load i32, ptr %2012, align 8
  %2014 = add i32 %2013, -4
  %2015 = call noundef i32 @__remill_read_memory_32(ptr noundef %2011, i32 noundef %2009) #3
  %2016 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2017 = load i32, ptr %2016, align 8
  %2018 = add i32 %2017, %2014
  %2019 = call noundef ptr @__remill_write_memory_32(ptr noundef %2011, i32 noundef %2018, i32 noundef %2010) #3
  store i32 %2014, ptr %2012, align 8
  %2020 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2015, ptr %2020, align 8
  store i32 %2015, ptr %NEXT_PC, align 4
  store i32 %2010, ptr %RETURN_PC, align 4
  store ptr %2019, ptr %MEMORY, align 4
  %2021 = load ptr, ptr %MEMORY, align 4
  %2022 = load i32, ptr %PC, align 4
  %2023 = call ptr @__remill_function_call(ptr %state, i32 %2022, ptr %2021)
  br label %2024

2024:                                             ; preds = %2003
  %2025 = load i32, ptr %RETURN_PC, align 4
  store i32 %2025, ptr %NEXT_PC, align 4
  br label %2026

2026:                                             ; preds = %2024
  %2027 = load i32, ptr %NEXT_PC, align 4
  store i32 %2027, ptr %PC, align 4
  %2028 = add i32 %2027, 3
  store i32 %2028, ptr %NEXT_PC, align 4
  %2029 = load i32, ptr %ESP, align 4
  %2030 = load ptr, ptr %MEMORY, align 4
  %2031 = add i32 16, %2029
  store i32 %2031, ptr %ESP, align 4
  %2032 = icmp ult i32 %2031, %2029
  %2033 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2032, i32 noundef %2029, i32 noundef 16, i32 noundef %2031) #3
  %2034 = zext i1 %2033 to i8
  %2035 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2034, ptr %2035, align 1
  %2036 = trunc i32 %2031 to i8
  %2037 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2036)
  %2038 = and i8 %2037, 1
  %2039 = xor i8 %2038, 1
  %2040 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2039, ptr %2040, align 1
  %2041 = xor i32 %2031, %2029
  %2042 = xor i32 %2041, 16
  %2043 = trunc i32 %2042 to i8
  %2044 = lshr i8 %2043, 4
  %2045 = and i8 %2044, 1
  %2046 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2045, ptr %2046, align 1
  %2047 = icmp eq i32 %2031, 0
  %2048 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2047, i32 noundef %2029, i32 noundef 16, i32 noundef %2031) #3
  %2049 = zext i1 %2048 to i8
  %2050 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2049, ptr %2050, align 1
  %2051 = icmp slt i32 %2031, 0
  %2052 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2051, i32 noundef %2029, i32 noundef 16, i32 noundef %2031) #3
  %2053 = zext i1 %2052 to i8
  %2054 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2053, ptr %2054, align 1
  %2055 = lshr i32 %2041, 31
  %2056 = xor i32 %2031, 16
  %2057 = lshr i32 %2056, 31
  %2058 = add nuw nsw i32 %2055, %2057
  %2059 = icmp eq i32 %2058, 2
  %2060 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2059, i32 noundef %2029, i32 noundef 16, i32 noundef %2031) #3
  %2061 = zext i1 %2060 to i8
  %2062 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2061, ptr %2062, align 1
  store ptr %2030, ptr %MEMORY, align 4
  br label %2063

2063:                                             ; preds = %2026
  %2064 = load i32, ptr %NEXT_PC, align 4
  store i32 %2064, ptr %PC, align 4
  %2065 = add i32 %2064, 2
  store i32 %2065, ptr %NEXT_PC, align 4
  %2066 = load i8, ptr %AL, align 1
  %2067 = zext i8 %2066 to i32
  %2068 = load i8, ptr %AL, align 1
  %2069 = zext i8 %2068 to i32
  %2070 = load ptr, ptr %MEMORY, align 4
  %2071 = and i32 %2069, %2067
  %2072 = trunc i32 %2071 to i8
  %2073 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2073, align 1
  %2074 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2072)
  %2075 = and i8 %2074, 1
  %2076 = xor i8 %2075, 1
  %2077 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2076, ptr %2077, align 1
  %2078 = and i32 %2071, 255
  %2079 = icmp eq i8 %2072, 0
  %2080 = and i32 %2067, 255
  %2081 = and i32 %2069, 255
  %2082 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2079, i32 noundef %2080, i32 noundef %2081, i32 noundef %2078) #3
  %2083 = zext i1 %2082 to i8
  %2084 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2083, ptr %2084, align 1
  %2085 = icmp slt i8 %2072, 0
  %2086 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2085, i32 noundef %2080, i32 noundef %2081, i32 noundef %2078) #3
  %2087 = zext i1 %2086 to i8
  %2088 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2087, ptr %2088, align 1
  %2089 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2089, align 1
  %2090 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2090, align 1
  %2091 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2091, ptr %2090, align 1
  store ptr %2070, ptr %MEMORY, align 4
  br label %2092

2092:                                             ; preds = %2063
  %2093 = load i32, ptr %NEXT_PC, align 4
  store i32 %2093, ptr %PC, align 4
  %2094 = add i32 %2093, 2
  store i32 %2094, ptr %NEXT_PC, align 4
  %2095 = load i32, ptr %NEXT_PC, align 4
  %2096 = add i32 %2095, 80
  %2097 = load i32, ptr %NEXT_PC, align 4
  %2098 = load ptr, ptr %MEMORY, align 4
  %2099 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2100 = load i8, ptr %2099, align 1
  %2101 = icmp ne i8 %2100, 0
  %2102 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2101) #4
  %2103 = zext i1 %2102 to i8
  store i8 %2103, ptr %BRANCH_TAKEN, align 1
  %2104 = select i1 %2102, i32 %2096, i32 %2097
  store i32 %2104, ptr %NEXT_PC, align 4
  store ptr %2098, ptr %MEMORY, align 4
  %2105 = load i8, ptr %BRANCH_TAKEN, align 1
  %2106 = icmp eq i8 %2105, 1
  br i1 %2106, label %1883, label %2107

2107:                                             ; preds = %2092
  %2108 = load i32, ptr %NEXT_PC, align 4
  store i32 %2108, ptr %PC, align 4
  %2109 = add i32 %2108, 3
  store i32 %2109, ptr %NEXT_PC, align 4
  %2110 = load i32, ptr %EBP, align 4
  %2111 = load i32, ptr %SSBASE, align 4
  %2112 = add i32 %2110, 24
  %2113 = add i32 %2112, %2111
  %2114 = load ptr, ptr %MEMORY, align 4
  %2115 = call noundef i32 @__remill_read_memory_32(ptr noundef %2114, i32 noundef %2113) #3
  store i32 %2115, ptr %ECX, align 4
  store ptr %2114, ptr %MEMORY, align 4
  br label %2116

2116:                                             ; preds = %2107
  %2117 = load i32, ptr %NEXT_PC, align 4
  store i32 %2117, ptr %PC, align 4
  %2118 = add i32 %2117, 2
  store i32 %2118, ptr %NEXT_PC, align 4
  %2119 = load i32, ptr %ECX, align 4
  %2120 = load i32, ptr %ECX, align 4
  %2121 = load ptr, ptr %MEMORY, align 4
  %2122 = and i32 %2120, %2119
  %2123 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2123, align 1
  %2124 = trunc i32 %2122 to i8
  %2125 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2124)
  %2126 = and i8 %2125, 1
  %2127 = xor i8 %2126, 1
  %2128 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2127, ptr %2128, align 1
  %2129 = icmp eq i32 %2122, 0
  %2130 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2129, i32 noundef %2119, i32 noundef %2120, i32 noundef %2122) #3
  %2131 = zext i1 %2130 to i8
  %2132 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2131, ptr %2132, align 1
  %2133 = icmp slt i32 %2122, 0
  %2134 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2133, i32 noundef %2119, i32 noundef %2120, i32 noundef %2122) #3
  %2135 = zext i1 %2134 to i8
  %2136 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2135, ptr %2136, align 1
  %2137 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2137, align 1
  %2138 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2138, align 1
  %2139 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2139, ptr %2138, align 1
  store ptr %2121, ptr %MEMORY, align 4
  br label %2140

2140:                                             ; preds = %2116
  %2141 = load i32, ptr %NEXT_PC, align 4
  store i32 %2141, ptr %PC, align 4
  %2142 = add i32 %2141, 2
  store i32 %2142, ptr %NEXT_PC, align 4
  %2143 = load i32, ptr %NEXT_PC, align 4
  %2144 = add i32 %2143, 8
  %2145 = load i32, ptr %NEXT_PC, align 4
  %2146 = load ptr, ptr %MEMORY, align 4
  %2147 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2148 = load i8, ptr %2147, align 1
  %2149 = icmp ne i8 %2148, 0
  %2150 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2149) #4
  %2151 = zext i1 %2150 to i8
  store i8 %2151, ptr %BRANCH_TAKEN, align 1
  %2152 = select i1 %2150, i32 %2144, i32 %2145
  store i32 %2152, ptr %NEXT_PC, align 4
  store ptr %2146, ptr %MEMORY, align 4
  %2153 = load i8, ptr %BRANCH_TAKEN, align 1
  %2154 = icmp eq i8 %2153, 1
  br i1 %2154, label %2155, label %2164

2155:                                             ; preds = %2182, %2140
  %2156 = load i32, ptr %NEXT_PC, align 4
  store i32 %2156, ptr %PC, align 4
  %2157 = add i32 %2156, 7
  store i32 %2157, ptr %NEXT_PC, align 4
  %2158 = load i32, ptr %EBP, align 4
  %2159 = load i32, ptr %SSBASE, align 4
  %2160 = sub i32 %2158, 4
  %2161 = add i32 %2160, %2159
  %2162 = load ptr, ptr %MEMORY, align 4
  %2163 = call noundef ptr @__remill_write_memory_32(ptr noundef %2162, i32 noundef %2161, i32 noundef 4) #3
  store ptr %2163, ptr %MEMORY, align 4
  br label %2191

2164:                                             ; preds = %2140
  %2165 = load i32, ptr %NEXT_PC, align 4
  store i32 %2165, ptr %PC, align 4
  %2166 = add i32 %2165, 3
  store i32 %2166, ptr %NEXT_PC, align 4
  %2167 = load i32, ptr %EBP, align 4
  %2168 = load i32, ptr %SSBASE, align 4
  %2169 = sub i32 %2167, 28
  %2170 = add i32 %2169, %2168
  %2171 = load ptr, ptr %MEMORY, align 4
  %2172 = call noundef i32 @__remill_read_memory_32(ptr noundef %2171, i32 noundef %2170) #3
  store i32 %2172, ptr %EAX, align 4
  store ptr %2171, ptr %MEMORY, align 4
  br label %2173

2173:                                             ; preds = %2164
  %2174 = load i32, ptr %NEXT_PC, align 4
  store i32 %2174, ptr %PC, align 4
  %2175 = add i32 %2174, 3
  store i32 %2175, ptr %NEXT_PC, align 4
  %2176 = load i32, ptr %EAX, align 4
  %2177 = load i32, ptr %DSBASE, align 4
  %2178 = add i32 %2176, 12
  %2179 = add i32 %2178, %2177
  %2180 = load ptr, ptr %MEMORY, align 4
  %2181 = call noundef i32 @__remill_read_memory_32(ptr noundef %2180, i32 noundef %2179) #3
  store i32 %2181, ptr %EAX, align 4
  store ptr %2180, ptr %MEMORY, align 4
  br label %2182

2182:                                             ; preds = %2173
  %2183 = load i32, ptr %NEXT_PC, align 4
  store i32 %2183, ptr %PC, align 4
  %2184 = add i32 %2183, 2
  store i32 %2184, ptr %NEXT_PC, align 4
  %2185 = load i32, ptr %ECX, align 4
  %2186 = load i32, ptr %DSBASE, align 4
  %2187 = add i32 %2185, %2186
  %2188 = load i32, ptr %EAX, align 4
  %2189 = load ptr, ptr %MEMORY, align 4
  %2190 = call noundef ptr @__remill_write_memory_32(ptr noundef %2189, i32 noundef %2187, i32 noundef %2188) #3
  store ptr %2190, ptr %MEMORY, align 4
  br label %2155

2191:                                             ; preds = %2155
  %2192 = load i32, ptr %NEXT_PC, align 4
  store i32 %2192, ptr %PC, align 4
  %2193 = add i32 %2192, 3
  store i32 %2193, ptr %NEXT_PC, align 4
  %2194 = load i32, ptr %EBP, align 4
  %2195 = load i32, ptr %SSBASE, align 4
  %2196 = sub i32 %2194, 24
  %2197 = add i32 %2196, %2195
  %2198 = load ptr, ptr %MEMORY, align 4
  %2199 = call noundef i32 @__remill_read_memory_32(ptr noundef %2198, i32 noundef %2197) #3
  store i32 %2199, ptr %ECX, align 4
  store ptr %2198, ptr %MEMORY, align 4
  br label %2200

2200:                                             ; preds = %2191
  %2201 = load i32, ptr %NEXT_PC, align 4
  store i32 %2201, ptr %PC, align 4
  %2202 = add i32 %2201, 2
  store i32 %2202, ptr %NEXT_PC, align 4
  %2203 = load i32, ptr %ECX, align 4
  %2204 = load i32, ptr %ECX, align 4
  %2205 = load ptr, ptr %MEMORY, align 4
  %2206 = and i32 %2204, %2203
  %2207 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2207, align 1
  %2208 = trunc i32 %2206 to i8
  %2209 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2208)
  %2210 = and i8 %2209, 1
  %2211 = xor i8 %2210, 1
  %2212 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2211, ptr %2212, align 1
  %2213 = icmp eq i32 %2206, 0
  %2214 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2213, i32 noundef %2203, i32 noundef %2204, i32 noundef %2206) #3
  %2215 = zext i1 %2214 to i8
  %2216 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2215, ptr %2216, align 1
  %2217 = icmp slt i32 %2206, 0
  %2218 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2217, i32 noundef %2203, i32 noundef %2204, i32 noundef %2206) #3
  %2219 = zext i1 %2218 to i8
  %2220 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2219, ptr %2220, align 1
  %2221 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2221, align 1
  %2222 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2222, align 1
  %2223 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2223, ptr %2222, align 1
  store ptr %2205, ptr %MEMORY, align 4
  br label %2224

2224:                                             ; preds = %2200
  %2225 = load i32, ptr %NEXT_PC, align 4
  store i32 %2225, ptr %PC, align 4
  %2226 = add i32 %2225, 2
  store i32 %2226, ptr %NEXT_PC, align 4
  %2227 = load i32, ptr %NEXT_PC, align 4
  %2228 = add i32 %2227, 29
  %2229 = load i32, ptr %NEXT_PC, align 4
  %2230 = load ptr, ptr %MEMORY, align 4
  %2231 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2232 = load i8, ptr %2231, align 1
  %2233 = icmp ne i8 %2232, 0
  %2234 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2233) #4
  %2235 = zext i1 %2234 to i8
  store i8 %2235, ptr %BRANCH_TAKEN, align 1
  %2236 = select i1 %2234, i32 %2228, i32 %2229
  store i32 %2236, ptr %NEXT_PC, align 4
  store ptr %2230, ptr %MEMORY, align 4
  %2237 = load i8, ptr %BRANCH_TAKEN, align 1
  %2238 = icmp eq i8 %2237, 1
  br i1 %2238, label %2239, label %2243

2239:                                             ; preds = %2406, %2354, %2308, %2224
  %2240 = load i32, ptr %NEXT_PC, align 4
  store i32 %2240, ptr %PC, align 4
  %2241 = add i32 %2240, 2
  store i32 %2241, ptr %NEXT_PC, align 4
  %2242 = load ptr, ptr %MEMORY, align 4
  store i8 1, ptr %AL, align 1
  store ptr %2242, ptr %MEMORY, align 4
  br label %2443

2243:                                             ; preds = %2224
  %2244 = load i32, ptr %NEXT_PC, align 4
  store i32 %2244, ptr %PC, align 4
  %2245 = add i32 %2244, 2
  store i32 %2245, ptr %NEXT_PC, align 4
  %2246 = load i32, ptr %ECX, align 4
  %2247 = load i32, ptr %DSBASE, align 4
  %2248 = add i32 %2246, %2247
  %2249 = load ptr, ptr %MEMORY, align 4
  %2250 = call noundef i32 @__remill_read_memory_32(ptr noundef %2249, i32 noundef %2248) #3
  store i32 %2250, ptr %EAX, align 4
  store ptr %2249, ptr %MEMORY, align 4
  br label %2251

2251:                                             ; preds = %2243
  %2252 = load i32, ptr %NEXT_PC, align 4
  store i32 %2252, ptr %PC, align 4
  %2253 = add i32 %2252, 3
  store i32 %2253, ptr %NEXT_PC, align 4
  %2254 = load i32, ptr %EAX, align 4
  %2255 = load i32, ptr %DSBASE, align 4
  %2256 = add i32 %2254, 12
  %2257 = add i32 %2256, %2255
  %2258 = load ptr, ptr %MEMORY, align 4
  %2259 = call noundef i32 @__remill_read_memory_32(ptr noundef %2258, i32 noundef %2257) #3
  store i32 %2259, ptr %EAX, align 4
  store ptr %2258, ptr %MEMORY, align 4
  br label %2260

2260:                                             ; preds = %2251
  %2261 = load i32, ptr %NEXT_PC, align 4
  store i32 %2261, ptr %PC, align 4
  %2262 = add i32 %2261, 2
  store i32 %2262, ptr %NEXT_PC, align 4
  %2263 = load i32, ptr %EAX, align 4
  %2264 = load i32, ptr %NEXT_PC, align 4
  %2265 = load ptr, ptr %MEMORY, align 4
  %2266 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2267 = load i32, ptr %2266, align 8
  %2268 = add i32 %2267, -4
  %2269 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2270 = load i32, ptr %2269, align 8
  %2271 = add i32 %2268, %2270
  %2272 = call noundef ptr @__remill_write_memory_32(ptr noundef %2265, i32 noundef %2271, i32 noundef %2264) #3
  store i32 %2268, ptr %2266, align 8
  %2273 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2263, ptr %2273, align 8
  store i32 %2263, ptr %NEXT_PC, align 4
  store i32 %2264, ptr %RETURN_PC, align 4
  store ptr %2272, ptr %MEMORY, align 4
  %2274 = load ptr, ptr %MEMORY, align 4
  %2275 = load i32, ptr %PC, align 4
  %2276 = call ptr @__remill_function_call(ptr %state, i32 %2275, ptr %2274)
  br label %2277

2277:                                             ; preds = %2260
  %2278 = load i32, ptr %RETURN_PC, align 4
  store i32 %2278, ptr %NEXT_PC, align 4
  br label %2279

2279:                                             ; preds = %2277
  %2280 = load i32, ptr %NEXT_PC, align 4
  store i32 %2280, ptr %PC, align 4
  %2281 = add i32 %2280, 2
  store i32 %2281, ptr %NEXT_PC, align 4
  %2282 = load i8, ptr %AL, align 1
  %2283 = zext i8 %2282 to i32
  %2284 = load i8, ptr %AL, align 1
  %2285 = zext i8 %2284 to i32
  %2286 = load ptr, ptr %MEMORY, align 4
  %2287 = and i32 %2285, %2283
  %2288 = trunc i32 %2287 to i8
  %2289 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2289, align 1
  %2290 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2288)
  %2291 = and i8 %2290, 1
  %2292 = xor i8 %2291, 1
  %2293 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2292, ptr %2293, align 1
  %2294 = and i32 %2287, 255
  %2295 = icmp eq i8 %2288, 0
  %2296 = and i32 %2283, 255
  %2297 = and i32 %2285, 255
  %2298 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2295, i32 noundef %2296, i32 noundef %2297, i32 noundef %2294) #3
  %2299 = zext i1 %2298 to i8
  %2300 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2299, ptr %2300, align 1
  %2301 = icmp slt i8 %2288, 0
  %2302 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2301, i32 noundef %2296, i32 noundef %2297, i32 noundef %2294) #3
  %2303 = zext i1 %2302 to i8
  %2304 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2303, ptr %2304, align 1
  %2305 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2305, align 1
  %2306 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2306, align 1
  %2307 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2307, ptr %2306, align 1
  store ptr %2286, ptr %MEMORY, align 4
  br label %2308

2308:                                             ; preds = %2279
  %2309 = load i32, ptr %NEXT_PC, align 4
  store i32 %2309, ptr %PC, align 4
  %2310 = add i32 %2309, 2
  store i32 %2310, ptr %NEXT_PC, align 4
  %2311 = load i32, ptr %NEXT_PC, align 4
  %2312 = add i32 %2311, 18
  %2313 = load i32, ptr %NEXT_PC, align 4
  %2314 = load ptr, ptr %MEMORY, align 4
  %2315 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2316 = load i8, ptr %2315, align 1
  %2317 = icmp ne i8 %2316, 0
  %2318 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2317) #4
  %2319 = zext i1 %2318 to i8
  store i8 %2319, ptr %BRANCH_TAKEN, align 1
  %2320 = select i1 %2318, i32 %2312, i32 %2313
  store i32 %2320, ptr %NEXT_PC, align 4
  store ptr %2314, ptr %MEMORY, align 4
  %2321 = load i8, ptr %BRANCH_TAKEN, align 1
  %2322 = icmp eq i8 %2321, 1
  br i1 %2322, label %2239, label %2323

2323:                                             ; preds = %2308
  %2324 = load i32, ptr %NEXT_PC, align 4
  store i32 %2324, ptr %PC, align 4
  %2325 = add i32 %2324, 5
  store i32 %2325, ptr %NEXT_PC, align 4
  %2326 = load i32, ptr %DSBASE, align 4
  %2327 = add i32 13256916, %2326
  %2328 = load ptr, ptr %MEMORY, align 4
  %2329 = call noundef i32 @__remill_read_memory_32(ptr noundef %2328, i32 noundef %2327) #3
  store i32 %2329, ptr %EAX, align 4
  store ptr %2328, ptr %MEMORY, align 4
  br label %2330

2330:                                             ; preds = %2323
  %2331 = load i32, ptr %NEXT_PC, align 4
  store i32 %2331, ptr %PC, align 4
  %2332 = add i32 %2331, 2
  store i32 %2332, ptr %NEXT_PC, align 4
  %2333 = load i32, ptr %EAX, align 4
  %2334 = load i32, ptr %EAX, align 4
  %2335 = load ptr, ptr %MEMORY, align 4
  %2336 = and i32 %2334, %2333
  %2337 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2337, align 1
  %2338 = trunc i32 %2336 to i8
  %2339 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2338)
  %2340 = and i8 %2339, 1
  %2341 = xor i8 %2340, 1
  %2342 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2341, ptr %2342, align 1
  %2343 = icmp eq i32 %2336, 0
  %2344 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2343, i32 noundef %2333, i32 noundef %2334, i32 noundef %2336) #3
  %2345 = zext i1 %2344 to i8
  %2346 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2345, ptr %2346, align 1
  %2347 = icmp slt i32 %2336, 0
  %2348 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2347, i32 noundef %2333, i32 noundef %2334, i32 noundef %2336) #3
  %2349 = zext i1 %2348 to i8
  %2350 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2349, ptr %2350, align 1
  %2351 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2351, align 1
  %2352 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2352, align 1
  %2353 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2353, ptr %2352, align 1
  store ptr %2335, ptr %MEMORY, align 4
  br label %2354

2354:                                             ; preds = %2330
  %2355 = load i32, ptr %NEXT_PC, align 4
  store i32 %2355, ptr %PC, align 4
  %2356 = add i32 %2355, 2
  store i32 %2356, ptr %NEXT_PC, align 4
  %2357 = load i32, ptr %NEXT_PC, align 4
  %2358 = add i32 %2357, 9
  %2359 = load i32, ptr %NEXT_PC, align 4
  %2360 = load ptr, ptr %MEMORY, align 4
  %2361 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2362 = load i8, ptr %2361, align 1
  %2363 = icmp ne i8 %2362, 0
  %2364 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2363) #4
  %2365 = zext i1 %2364 to i8
  store i8 %2365, ptr %BRANCH_TAKEN, align 1
  %2366 = select i1 %2364, i32 %2358, i32 %2359
  store i32 %2366, ptr %NEXT_PC, align 4
  store ptr %2360, ptr %MEMORY, align 4
  %2367 = load i8, ptr %BRANCH_TAKEN, align 1
  %2368 = icmp eq i8 %2367, 1
  br i1 %2368, label %2239, label %2369

2369:                                             ; preds = %2354
  %2370 = load i32, ptr %NEXT_PC, align 4
  store i32 %2370, ptr %PC, align 4
  %2371 = add i32 %2370, 3
  store i32 %2371, ptr %NEXT_PC, align 4
  %2372 = load i32, ptr %EBP, align 4
  %2373 = sub i32 %2372, 28
  %2374 = load ptr, ptr %MEMORY, align 4
  store i32 %2373, ptr %ECX, align 4
  store ptr %2374, ptr %MEMORY, align 4
  br label %2375

2375:                                             ; preds = %2369
  %2376 = load i32, ptr %NEXT_PC, align 4
  store i32 %2376, ptr %PC, align 4
  %2377 = add i32 %2376, 1
  store i32 %2377, ptr %NEXT_PC, align 4
  %2378 = load i32, ptr %ECX, align 4
  %2379 = load ptr, ptr %MEMORY, align 4
  %2380 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2381 = load i32, ptr %2380, align 8
  %2382 = add i32 %2381, -4
  %2383 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2384 = load i32, ptr %2383, align 8
  %2385 = add i32 %2382, %2384
  %2386 = call noundef ptr @__remill_write_memory_32(ptr noundef %2379, i32 noundef %2385, i32 noundef %2378) #3
  store i32 %2382, ptr %2380, align 8
  store ptr %2386, ptr %MEMORY, align 4
  br label %2387

2387:                                             ; preds = %2375
  %2388 = load i32, ptr %NEXT_PC, align 4
  store i32 %2388, ptr %PC, align 4
  %2389 = add i32 %2388, 2
  store i32 %2389, ptr %NEXT_PC, align 4
  %2390 = load i32, ptr %EAX, align 4
  %2391 = load i32, ptr %NEXT_PC, align 4
  %2392 = load ptr, ptr %MEMORY, align 4
  %2393 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2394 = load i32, ptr %2393, align 8
  %2395 = add i32 %2394, -4
  %2396 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2397 = load i32, ptr %2396, align 8
  %2398 = add i32 %2395, %2397
  %2399 = call noundef ptr @__remill_write_memory_32(ptr noundef %2392, i32 noundef %2398, i32 noundef %2391) #3
  store i32 %2395, ptr %2393, align 8
  %2400 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2390, ptr %2400, align 8
  store i32 %2390, ptr %NEXT_PC, align 4
  store i32 %2391, ptr %RETURN_PC, align 4
  store ptr %2399, ptr %MEMORY, align 4
  %2401 = load ptr, ptr %MEMORY, align 4
  %2402 = load i32, ptr %PC, align 4
  %2403 = call ptr @__remill_function_call(ptr %state, i32 %2402, ptr %2401)
  br label %2404

2404:                                             ; preds = %2387
  %2405 = load i32, ptr %RETURN_PC, align 4
  store i32 %2405, ptr %NEXT_PC, align 4
  br label %2406

2406:                                             ; preds = %2404
  %2407 = load i32, ptr %NEXT_PC, align 4
  store i32 %2407, ptr %PC, align 4
  %2408 = add i32 %2407, 3
  store i32 %2408, ptr %NEXT_PC, align 4
  %2409 = load i32, ptr %ESP, align 4
  %2410 = load ptr, ptr %MEMORY, align 4
  %2411 = add i32 4, %2409
  store i32 %2411, ptr %ESP, align 4
  %2412 = icmp ult i32 %2411, %2409
  %2413 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2412, i32 noundef %2409, i32 noundef 4, i32 noundef %2411) #3
  %2414 = zext i1 %2413 to i8
  %2415 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2414, ptr %2415, align 1
  %2416 = trunc i32 %2411 to i8
  %2417 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2416)
  %2418 = and i8 %2417, 1
  %2419 = xor i8 %2418, 1
  %2420 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2419, ptr %2420, align 1
  %2421 = xor i32 %2411, %2409
  %2422 = xor i32 %2421, 4
  %2423 = trunc i32 %2422 to i8
  %2424 = lshr i8 %2423, 4
  %2425 = and i8 %2424, 1
  %2426 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2425, ptr %2426, align 1
  %2427 = icmp eq i32 %2411, 0
  %2428 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2427, i32 noundef %2409, i32 noundef 4, i32 noundef %2411) #3
  %2429 = zext i1 %2428 to i8
  %2430 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2429, ptr %2430, align 1
  %2431 = icmp slt i32 %2411, 0
  %2432 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2431, i32 noundef %2409, i32 noundef 4, i32 noundef %2411) #3
  %2433 = zext i1 %2432 to i8
  %2434 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2433, ptr %2434, align 1
  %2435 = lshr i32 %2421, 31
  %2436 = xor i32 %2411, 4
  %2437 = lshr i32 %2436, 31
  %2438 = add nuw nsw i32 %2435, %2437
  %2439 = icmp eq i32 %2438, 2
  %2440 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2439, i32 noundef %2409, i32 noundef 4, i32 noundef %2411) #3
  %2441 = zext i1 %2440 to i8
  %2442 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2441, ptr %2442, align 1
  store ptr %2410, ptr %MEMORY, align 4
  br label %2239

2443:                                             ; preds = %2239
  %2444 = load i32, ptr %NEXT_PC, align 4
  store i32 %2444, ptr %PC, align 4
  %2445 = add i32 %2444, 3
  store i32 %2445, ptr %NEXT_PC, align 4
  %2446 = load i32, ptr %EBP, align 4
  %2447 = load i32, ptr %SSBASE, align 4
  %2448 = sub i32 %2446, 12
  %2449 = add i32 %2448, %2447
  %2450 = load ptr, ptr %MEMORY, align 4
  %2451 = call noundef i32 @__remill_read_memory_32(ptr noundef %2450, i32 noundef %2449) #3
  store i32 %2451, ptr %ECX, align 4
  store ptr %2450, ptr %MEMORY, align 4
  br label %2452

2452:                                             ; preds = %2443
  %2453 = load i32, ptr %NEXT_PC, align 4
  store i32 %2453, ptr %PC, align 4
  %2454 = add i32 %2453, 7
  store i32 %2454, ptr %NEXT_PC, align 4
  %2455 = load i32, ptr %FSBASE, align 4
  %2456 = add i32 0, %2455
  %2457 = load i32, ptr %ECX, align 4
  %2458 = load ptr, ptr %MEMORY, align 4
  %2459 = call noundef ptr @__remill_write_memory_32(ptr noundef %2458, i32 noundef %2456, i32 noundef %2457) #3
  store ptr %2459, ptr %MEMORY, align 4
  br label %2460

2460:                                             ; preds = %2452
  %2461 = load i32, ptr %NEXT_PC, align 4
  store i32 %2461, ptr %PC, align 4
  %2462 = add i32 %2461, 1
  store i32 %2462, ptr %NEXT_PC, align 4
  %2463 = load ptr, ptr %MEMORY, align 4
  %2464 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2465 = load i32, ptr %2464, align 8
  %2466 = add i32 %2465, 4
  store i32 %2466, ptr %2464, align 8
  %2467 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2468 = load i32, ptr %2467, align 8
  %2469 = add i32 %2468, %2465
  %2470 = call noundef i32 @__remill_read_memory_32(ptr noundef %2463, i32 noundef %2469) #3
  store i32 %2470, ptr %ECX, align 4
  store ptr %2463, ptr %MEMORY, align 4
  br label %2471

2471:                                             ; preds = %2460
  %2472 = load i32, ptr %NEXT_PC, align 4
  store i32 %2472, ptr %PC, align 4
  %2473 = add i32 %2472, 1
  store i32 %2473, ptr %NEXT_PC, align 4
  %2474 = load ptr, ptr %MEMORY, align 4
  %2475 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2476 = load i32, ptr %2475, align 8
  %2477 = add i32 %2476, 4
  store i32 %2477, ptr %2475, align 8
  %2478 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2479 = load i32, ptr %2478, align 8
  %2480 = add i32 %2479, %2476
  %2481 = call noundef i32 @__remill_read_memory_32(ptr noundef %2474, i32 noundef %2480) #3
  store i32 %2481, ptr %EDI, align 4
  store ptr %2474, ptr %MEMORY, align 4
  br label %2482

2482:                                             ; preds = %2471
  %2483 = load i32, ptr %NEXT_PC, align 4
  store i32 %2483, ptr %PC, align 4
  %2484 = add i32 %2483, 1
  store i32 %2484, ptr %NEXT_PC, align 4
  %2485 = load ptr, ptr %MEMORY, align 4
  %2486 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2487 = load i32, ptr %2486, align 8
  %2488 = add i32 %2487, 4
  store i32 %2488, ptr %2486, align 8
  %2489 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2490 = load i32, ptr %2489, align 8
  %2491 = add i32 %2490, %2487
  %2492 = call noundef i32 @__remill_read_memory_32(ptr noundef %2485, i32 noundef %2491) #3
  store i32 %2492, ptr %ESI, align 4
  store ptr %2485, ptr %MEMORY, align 4
  br label %2493

2493:                                             ; preds = %2482
  %2494 = load i32, ptr %NEXT_PC, align 4
  store i32 %2494, ptr %PC, align 4
  %2495 = add i32 %2494, 1
  store i32 %2495, ptr %NEXT_PC, align 4
  %2496 = load ptr, ptr %MEMORY, align 4
  %2497 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2498 = load i32, ptr %2497, align 8
  %2499 = add i32 %2498, 4
  store i32 %2499, ptr %2497, align 8
  %2500 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2501 = load i32, ptr %2500, align 8
  %2502 = add i32 %2501, %2498
  %2503 = call noundef i32 @__remill_read_memory_32(ptr noundef %2496, i32 noundef %2502) #3
  store i32 %2503, ptr %EBX, align 4
  store ptr %2496, ptr %MEMORY, align 4
  br label %2504

2504:                                             ; preds = %2493
  %2505 = load i32, ptr %NEXT_PC, align 4
  store i32 %2505, ptr %PC, align 4
  %2506 = add i32 %2505, 2
  store i32 %2506, ptr %NEXT_PC, align 4
  %2507 = load i32, ptr %EBP, align 4
  %2508 = load ptr, ptr %MEMORY, align 4
  store i32 %2507, ptr %ESP, align 4
  store ptr %2508, ptr %MEMORY, align 4
  br label %2509

2509:                                             ; preds = %2504
  %2510 = load i32, ptr %NEXT_PC, align 4
  store i32 %2510, ptr %PC, align 4
  %2511 = add i32 %2510, 1
  store i32 %2511, ptr %NEXT_PC, align 4
  %2512 = load ptr, ptr %MEMORY, align 4
  %2513 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2514 = load i32, ptr %2513, align 8
  %2515 = add i32 %2514, 4
  store i32 %2515, ptr %2513, align 8
  %2516 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2517 = load i32, ptr %2516, align 8
  %2518 = add i32 %2517, %2514
  %2519 = call noundef i32 @__remill_read_memory_32(ptr noundef %2512, i32 noundef %2518) #3
  store i32 %2519, ptr %EBP, align 4
  store ptr %2512, ptr %MEMORY, align 4
  br label %2520

2520:                                             ; preds = %2509
  %2521 = load i32, ptr %NEXT_PC, align 4
  store i32 %2521, ptr %PC, align 4
  %2522 = add i32 %2521, 3
  store i32 %2522, ptr %NEXT_PC, align 4
  %2523 = load ptr, ptr %MEMORY, align 4
  %2524 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2525 = load i32, ptr %2524, align 8
  %2526 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2527 = load i32, ptr %2526, align 8
  %2528 = add i32 %2527, %2525
  %2529 = call noundef i32 @__remill_read_memory_32(ptr noundef %2523, i32 noundef %2528) #3
  %2530 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2529, ptr %2530, align 8
  store i32 %2529, ptr %NEXT_PC, align 4
  %2531 = load i32, ptr %2524, align 8
  %2532 = add i32 24, %2531
  store i32 %2532, ptr %2524, align 8
  store ptr %2523, ptr %MEMORY, align 4
  %2533 = load i32, ptr %NEXT_PC, align 4
  store i32 %2533, ptr %PC, align 4
  %2534 = load ptr, ptr %MEMORY, align 4
  %2535 = load i32, ptr %PC, align 4
  %2536 = tail call ptr @__remill_function_return(ptr %state, i32 %2535, ptr %2534)
  ret ptr %2536

2537:                                             ; preds = %1883
  %2538 = load i32, ptr %NEXT_PC, align 4
  store i32 %2538, ptr %PC, align 4
  %2539 = add i32 %2538, 3
  store i32 %2539, ptr %NEXT_PC, align 4
  %2540 = load i32, ptr %EBP, align 4
  %2541 = load i32, ptr %SSBASE, align 4
  %2542 = sub i32 %2540, 24
  %2543 = add i32 %2542, %2541
  %2544 = load ptr, ptr %MEMORY, align 4
  %2545 = call noundef i32 @__remill_read_memory_32(ptr noundef %2544, i32 noundef %2543) #3
  store i32 %2545, ptr %ECX, align 4
  store ptr %2544, ptr %MEMORY, align 4
  br label %2546

2546:                                             ; preds = %2537
  %2547 = load i32, ptr %NEXT_PC, align 4
  store i32 %2547, ptr %PC, align 4
  %2548 = add i32 %2547, 2
  store i32 %2548, ptr %NEXT_PC, align 4
  %2549 = load i32, ptr %ECX, align 4
  %2550 = load i32, ptr %ECX, align 4
  %2551 = load ptr, ptr %MEMORY, align 4
  %2552 = and i32 %2550, %2549
  %2553 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2553, align 1
  %2554 = trunc i32 %2552 to i8
  %2555 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2554)
  %2556 = and i8 %2555, 1
  %2557 = xor i8 %2556, 1
  %2558 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2557, ptr %2558, align 1
  %2559 = icmp eq i32 %2552, 0
  %2560 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2559, i32 noundef %2549, i32 noundef %2550, i32 noundef %2552) #3
  %2561 = zext i1 %2560 to i8
  %2562 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2561, ptr %2562, align 1
  %2563 = icmp slt i32 %2552, 0
  %2564 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2563, i32 noundef %2549, i32 noundef %2550, i32 noundef %2552) #3
  %2565 = zext i1 %2564 to i8
  %2566 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2565, ptr %2566, align 1
  %2567 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2567, align 1
  %2568 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2568, align 1
  %2569 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2569, ptr %2568, align 1
  store ptr %2551, ptr %MEMORY, align 4
  br label %2570

2570:                                             ; preds = %2546
  %2571 = load i32, ptr %NEXT_PC, align 4
  store i32 %2571, ptr %PC, align 4
  %2572 = add i32 %2571, 2
  store i32 %2572, ptr %NEXT_PC, align 4
  %2573 = load i32, ptr %NEXT_PC, align 4
  %2574 = add i32 %2573, 29
  %2575 = load i32, ptr %NEXT_PC, align 4
  %2576 = load ptr, ptr %MEMORY, align 4
  %2577 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2578 = load i8, ptr %2577, align 1
  %2579 = icmp ne i8 %2578, 0
  %2580 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2579) #4
  %2581 = zext i1 %2580 to i8
  store i8 %2581, ptr %BRANCH_TAKEN, align 1
  %2582 = select i1 %2580, i32 %2574, i32 %2575
  store i32 %2582, ptr %NEXT_PC, align 4
  store ptr %2576, ptr %MEMORY, align 4
  %2583 = load i8, ptr %BRANCH_TAKEN, align 1
  %2584 = icmp eq i8 %2583, 1
  br i1 %2584, label %1514, label %2585

2585:                                             ; preds = %2570
  %2586 = load i32, ptr %NEXT_PC, align 4
  store i32 %2586, ptr %PC, align 4
  %2587 = add i32 %2586, 2
  store i32 %2587, ptr %NEXT_PC, align 4
  %2588 = load i32, ptr %ECX, align 4
  %2589 = load i32, ptr %DSBASE, align 4
  %2590 = add i32 %2588, %2589
  %2591 = load ptr, ptr %MEMORY, align 4
  %2592 = call noundef i32 @__remill_read_memory_32(ptr noundef %2591, i32 noundef %2590) #3
  store i32 %2592, ptr %EAX, align 4
  store ptr %2591, ptr %MEMORY, align 4
  br label %2593

2593:                                             ; preds = %2585
  %2594 = load i32, ptr %NEXT_PC, align 4
  store i32 %2594, ptr %PC, align 4
  %2595 = add i32 %2594, 3
  store i32 %2595, ptr %NEXT_PC, align 4
  %2596 = load i32, ptr %EAX, align 4
  %2597 = load i32, ptr %DSBASE, align 4
  %2598 = add i32 %2596, 12
  %2599 = add i32 %2598, %2597
  %2600 = load ptr, ptr %MEMORY, align 4
  %2601 = call noundef i32 @__remill_read_memory_32(ptr noundef %2600, i32 noundef %2599) #3
  store i32 %2601, ptr %EAX, align 4
  store ptr %2600, ptr %MEMORY, align 4
  br label %2602

2602:                                             ; preds = %2593
  %2603 = load i32, ptr %NEXT_PC, align 4
  store i32 %2603, ptr %PC, align 4
  %2604 = add i32 %2603, 2
  store i32 %2604, ptr %NEXT_PC, align 4
  %2605 = load i32, ptr %EAX, align 4
  %2606 = load i32, ptr %NEXT_PC, align 4
  %2607 = load ptr, ptr %MEMORY, align 4
  %2608 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2609 = load i32, ptr %2608, align 8
  %2610 = add i32 %2609, -4
  %2611 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2612 = load i32, ptr %2611, align 8
  %2613 = add i32 %2610, %2612
  %2614 = call noundef ptr @__remill_write_memory_32(ptr noundef %2607, i32 noundef %2613, i32 noundef %2606) #3
  store i32 %2610, ptr %2608, align 8
  %2615 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2605, ptr %2615, align 8
  store i32 %2605, ptr %NEXT_PC, align 4
  store i32 %2606, ptr %RETURN_PC, align 4
  store ptr %2614, ptr %MEMORY, align 4
  %2616 = load ptr, ptr %MEMORY, align 4
  %2617 = load i32, ptr %PC, align 4
  %2618 = call ptr @__remill_function_call(ptr %state, i32 %2617, ptr %2616)
  br label %2619

2619:                                             ; preds = %2602
  %2620 = load i32, ptr %RETURN_PC, align 4
  store i32 %2620, ptr %NEXT_PC, align 4
  br label %2621

2621:                                             ; preds = %2619
  %2622 = load i32, ptr %NEXT_PC, align 4
  store i32 %2622, ptr %PC, align 4
  %2623 = add i32 %2622, 2
  store i32 %2623, ptr %NEXT_PC, align 4
  %2624 = load i8, ptr %AL, align 1
  %2625 = zext i8 %2624 to i32
  %2626 = load i8, ptr %AL, align 1
  %2627 = zext i8 %2626 to i32
  %2628 = load ptr, ptr %MEMORY, align 4
  %2629 = and i32 %2627, %2625
  %2630 = trunc i32 %2629 to i8
  %2631 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2631, align 1
  %2632 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2630)
  %2633 = and i8 %2632, 1
  %2634 = xor i8 %2633, 1
  %2635 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2634, ptr %2635, align 1
  %2636 = and i32 %2629, 255
  %2637 = icmp eq i8 %2630, 0
  %2638 = and i32 %2625, 255
  %2639 = and i32 %2627, 255
  %2640 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2637, i32 noundef %2638, i32 noundef %2639, i32 noundef %2636) #3
  %2641 = zext i1 %2640 to i8
  %2642 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2641, ptr %2642, align 1
  %2643 = icmp slt i8 %2630, 0
  %2644 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2643, i32 noundef %2638, i32 noundef %2639, i32 noundef %2636) #3
  %2645 = zext i1 %2644 to i8
  %2646 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2645, ptr %2646, align 1
  %2647 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2647, align 1
  %2648 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2648, align 1
  %2649 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2649, ptr %2648, align 1
  store ptr %2628, ptr %MEMORY, align 4
  br label %2650

2650:                                             ; preds = %2621
  %2651 = load i32, ptr %NEXT_PC, align 4
  store i32 %2651, ptr %PC, align 4
  %2652 = add i32 %2651, 2
  store i32 %2652, ptr %NEXT_PC, align 4
  %2653 = load i32, ptr %NEXT_PC, align 4
  %2654 = add i32 %2653, 18
  %2655 = load i32, ptr %NEXT_PC, align 4
  %2656 = load ptr, ptr %MEMORY, align 4
  %2657 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2658 = load i8, ptr %2657, align 1
  %2659 = icmp ne i8 %2658, 0
  %2660 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2659) #4
  %2661 = zext i1 %2660 to i8
  store i8 %2661, ptr %BRANCH_TAKEN, align 1
  %2662 = select i1 %2660, i32 %2654, i32 %2655
  store i32 %2662, ptr %NEXT_PC, align 4
  store ptr %2656, ptr %MEMORY, align 4
  %2663 = load i8, ptr %BRANCH_TAKEN, align 1
  %2664 = icmp eq i8 %2663, 1
  br i1 %2664, label %1514, label %2665

2665:                                             ; preds = %2650
  %2666 = load i32, ptr %NEXT_PC, align 4
  store i32 %2666, ptr %PC, align 4
  %2667 = add i32 %2666, 5
  store i32 %2667, ptr %NEXT_PC, align 4
  %2668 = load i32, ptr %DSBASE, align 4
  %2669 = add i32 13256916, %2668
  %2670 = load ptr, ptr %MEMORY, align 4
  %2671 = call noundef i32 @__remill_read_memory_32(ptr noundef %2670, i32 noundef %2669) #3
  store i32 %2671, ptr %EAX, align 4
  store ptr %2670, ptr %MEMORY, align 4
  br label %2672

2672:                                             ; preds = %2665
  %2673 = load i32, ptr %NEXT_PC, align 4
  store i32 %2673, ptr %PC, align 4
  %2674 = add i32 %2673, 2
  store i32 %2674, ptr %NEXT_PC, align 4
  %2675 = load i32, ptr %EAX, align 4
  %2676 = load i32, ptr %EAX, align 4
  %2677 = load ptr, ptr %MEMORY, align 4
  %2678 = and i32 %2676, %2675
  %2679 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %2679, align 1
  %2680 = trunc i32 %2678 to i8
  %2681 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2680)
  %2682 = and i8 %2681, 1
  %2683 = xor i8 %2682, 1
  %2684 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2683, ptr %2684, align 1
  %2685 = icmp eq i32 %2678, 0
  %2686 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2685, i32 noundef %2675, i32 noundef %2676, i32 noundef %2678) #3
  %2687 = zext i1 %2686 to i8
  %2688 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2687, ptr %2688, align 1
  %2689 = icmp slt i32 %2678, 0
  %2690 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2689, i32 noundef %2675, i32 noundef %2676, i32 noundef %2678) #3
  %2691 = zext i1 %2690 to i8
  %2692 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2691, ptr %2692, align 1
  %2693 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %2693, align 1
  %2694 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %2694, align 1
  %2695 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %2695, ptr %2694, align 1
  store ptr %2677, ptr %MEMORY, align 4
  br label %2696

2696:                                             ; preds = %2672
  %2697 = load i32, ptr %NEXT_PC, align 4
  store i32 %2697, ptr %PC, align 4
  %2698 = add i32 %2697, 2
  store i32 %2698, ptr %NEXT_PC, align 4
  %2699 = load i32, ptr %NEXT_PC, align 4
  %2700 = add i32 %2699, 9
  %2701 = load i32, ptr %NEXT_PC, align 4
  %2702 = load ptr, ptr %MEMORY, align 4
  %2703 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %2704 = load i8, ptr %2703, align 1
  %2705 = icmp ne i8 %2704, 0
  %2706 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %2705) #4
  %2707 = zext i1 %2706 to i8
  store i8 %2707, ptr %BRANCH_TAKEN, align 1
  %2708 = select i1 %2706, i32 %2700, i32 %2701
  store i32 %2708, ptr %NEXT_PC, align 4
  store ptr %2702, ptr %MEMORY, align 4
  %2709 = load i8, ptr %BRANCH_TAKEN, align 1
  %2710 = icmp eq i8 %2709, 1
  br i1 %2710, label %1514, label %2711

2711:                                             ; preds = %2696
  %2712 = load i32, ptr %NEXT_PC, align 4
  store i32 %2712, ptr %PC, align 4
  %2713 = add i32 %2712, 3
  store i32 %2713, ptr %NEXT_PC, align 4
  %2714 = load i32, ptr %EBP, align 4
  %2715 = sub i32 %2714, 28
  %2716 = load ptr, ptr %MEMORY, align 4
  store i32 %2715, ptr %ECX, align 4
  store ptr %2716, ptr %MEMORY, align 4
  br label %2717

2717:                                             ; preds = %2711
  %2718 = load i32, ptr %NEXT_PC, align 4
  store i32 %2718, ptr %PC, align 4
  %2719 = add i32 %2718, 1
  store i32 %2719, ptr %NEXT_PC, align 4
  %2720 = load i32, ptr %ECX, align 4
  %2721 = load ptr, ptr %MEMORY, align 4
  %2722 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2723 = load i32, ptr %2722, align 8
  %2724 = add i32 %2723, -4
  %2725 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2726 = load i32, ptr %2725, align 8
  %2727 = add i32 %2724, %2726
  %2728 = call noundef ptr @__remill_write_memory_32(ptr noundef %2721, i32 noundef %2727, i32 noundef %2720) #3
  store i32 %2724, ptr %2722, align 8
  store ptr %2728, ptr %MEMORY, align 4
  br label %2729

2729:                                             ; preds = %2717
  %2730 = load i32, ptr %NEXT_PC, align 4
  store i32 %2730, ptr %PC, align 4
  %2731 = add i32 %2730, 2
  store i32 %2731, ptr %NEXT_PC, align 4
  %2732 = load i32, ptr %EAX, align 4
  %2733 = load i32, ptr %NEXT_PC, align 4
  %2734 = load ptr, ptr %MEMORY, align 4
  %2735 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2736 = load i32, ptr %2735, align 8
  %2737 = add i32 %2736, -4
  %2738 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2739 = load i32, ptr %2738, align 8
  %2740 = add i32 %2737, %2739
  %2741 = call noundef ptr @__remill_write_memory_32(ptr noundef %2734, i32 noundef %2740, i32 noundef %2733) #3
  store i32 %2737, ptr %2735, align 8
  %2742 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2732, ptr %2742, align 8
  store i32 %2732, ptr %NEXT_PC, align 4
  store i32 %2733, ptr %RETURN_PC, align 4
  store ptr %2741, ptr %MEMORY, align 4
  %2743 = load ptr, ptr %MEMORY, align 4
  %2744 = load i32, ptr %PC, align 4
  %2745 = call ptr @__remill_function_call(ptr %state, i32 %2744, ptr %2743)
  br label %2746

2746:                                             ; preds = %2729
  %2747 = load i32, ptr %RETURN_PC, align 4
  store i32 %2747, ptr %NEXT_PC, align 4
  br label %2748

2748:                                             ; preds = %2746
  %2749 = load i32, ptr %NEXT_PC, align 4
  store i32 %2749, ptr %PC, align 4
  %2750 = add i32 %2749, 3
  store i32 %2750, ptr %NEXT_PC, align 4
  %2751 = load i32, ptr %ESP, align 4
  %2752 = load ptr, ptr %MEMORY, align 4
  %2753 = add i32 4, %2751
  store i32 %2753, ptr %ESP, align 4
  %2754 = icmp ult i32 %2753, %2751
  %2755 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %2754, i32 noundef %2751, i32 noundef 4, i32 noundef %2753) #3
  %2756 = zext i1 %2755 to i8
  %2757 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %2756, ptr %2757, align 1
  %2758 = trunc i32 %2753 to i8
  %2759 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %2758)
  %2760 = and i8 %2759, 1
  %2761 = xor i8 %2760, 1
  %2762 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %2761, ptr %2762, align 1
  %2763 = xor i32 %2753, %2751
  %2764 = xor i32 %2763, 4
  %2765 = trunc i32 %2764 to i8
  %2766 = lshr i8 %2765, 4
  %2767 = and i8 %2766, 1
  %2768 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %2767, ptr %2768, align 1
  %2769 = icmp eq i32 %2753, 0
  %2770 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %2769, i32 noundef %2751, i32 noundef 4, i32 noundef %2753) #3
  %2771 = zext i1 %2770 to i8
  %2772 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %2771, ptr %2772, align 1
  %2773 = icmp slt i32 %2753, 0
  %2774 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %2773, i32 noundef %2751, i32 noundef 4, i32 noundef %2753) #3
  %2775 = zext i1 %2774 to i8
  %2776 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %2775, ptr %2776, align 1
  %2777 = lshr i32 %2763, 31
  %2778 = xor i32 %2753, 4
  %2779 = lshr i32 %2778, 31
  %2780 = add nuw nsw i32 %2777, %2779
  %2781 = icmp eq i32 %2780, 2
  %2782 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %2781, i32 noundef %2751, i32 noundef 4, i32 noundef %2753) #3
  %2783 = zext i1 %2782 to i8
  %2784 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %2783, ptr %2784, align 1
  store ptr %2752, ptr %MEMORY, align 4
  br label %1514

2785:                                             ; preds = %1514
  %2786 = load i32, ptr %NEXT_PC, align 4
  store i32 %2786, ptr %PC, align 4
  %2787 = add i32 %2786, 3
  store i32 %2787, ptr %NEXT_PC, align 4
  %2788 = load i32, ptr %EBP, align 4
  %2789 = load i32, ptr %SSBASE, align 4
  %2790 = sub i32 %2788, 12
  %2791 = add i32 %2790, %2789
  %2792 = load ptr, ptr %MEMORY, align 4
  %2793 = call noundef i32 @__remill_read_memory_32(ptr noundef %2792, i32 noundef %2791) #3
  store i32 %2793, ptr %ECX, align 4
  store ptr %2792, ptr %MEMORY, align 4
  br label %2794

2794:                                             ; preds = %2785
  %2795 = load i32, ptr %NEXT_PC, align 4
  store i32 %2795, ptr %PC, align 4
  %2796 = add i32 %2795, 7
  store i32 %2796, ptr %NEXT_PC, align 4
  %2797 = load i32, ptr %FSBASE, align 4
  %2798 = add i32 0, %2797
  %2799 = load i32, ptr %ECX, align 4
  %2800 = load ptr, ptr %MEMORY, align 4
  %2801 = call noundef ptr @__remill_write_memory_32(ptr noundef %2800, i32 noundef %2798, i32 noundef %2799) #3
  store ptr %2801, ptr %MEMORY, align 4
  br label %2802

2802:                                             ; preds = %2794
  %2803 = load i32, ptr %NEXT_PC, align 4
  store i32 %2803, ptr %PC, align 4
  %2804 = add i32 %2803, 1
  store i32 %2804, ptr %NEXT_PC, align 4
  %2805 = load ptr, ptr %MEMORY, align 4
  %2806 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2807 = load i32, ptr %2806, align 8
  %2808 = add i32 %2807, 4
  store i32 %2808, ptr %2806, align 8
  %2809 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2810 = load i32, ptr %2809, align 8
  %2811 = add i32 %2810, %2807
  %2812 = call noundef i32 @__remill_read_memory_32(ptr noundef %2805, i32 noundef %2811) #3
  store i32 %2812, ptr %ECX, align 4
  store ptr %2805, ptr %MEMORY, align 4
  br label %2813

2813:                                             ; preds = %2802
  %2814 = load i32, ptr %NEXT_PC, align 4
  store i32 %2814, ptr %PC, align 4
  %2815 = add i32 %2814, 1
  store i32 %2815, ptr %NEXT_PC, align 4
  %2816 = load ptr, ptr %MEMORY, align 4
  %2817 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2818 = load i32, ptr %2817, align 8
  %2819 = add i32 %2818, 4
  store i32 %2819, ptr %2817, align 8
  %2820 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2821 = load i32, ptr %2820, align 8
  %2822 = add i32 %2821, %2818
  %2823 = call noundef i32 @__remill_read_memory_32(ptr noundef %2816, i32 noundef %2822) #3
  store i32 %2823, ptr %EDI, align 4
  store ptr %2816, ptr %MEMORY, align 4
  br label %2824

2824:                                             ; preds = %2813
  %2825 = load i32, ptr %NEXT_PC, align 4
  store i32 %2825, ptr %PC, align 4
  %2826 = add i32 %2825, 1
  store i32 %2826, ptr %NEXT_PC, align 4
  %2827 = load ptr, ptr %MEMORY, align 4
  %2828 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2829 = load i32, ptr %2828, align 8
  %2830 = add i32 %2829, 4
  store i32 %2830, ptr %2828, align 8
  %2831 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2832 = load i32, ptr %2831, align 8
  %2833 = add i32 %2832, %2829
  %2834 = call noundef i32 @__remill_read_memory_32(ptr noundef %2827, i32 noundef %2833) #3
  store i32 %2834, ptr %ESI, align 4
  store ptr %2827, ptr %MEMORY, align 4
  br label %2835

2835:                                             ; preds = %2824
  %2836 = load i32, ptr %NEXT_PC, align 4
  store i32 %2836, ptr %PC, align 4
  %2837 = add i32 %2836, 1
  store i32 %2837, ptr %NEXT_PC, align 4
  %2838 = load ptr, ptr %MEMORY, align 4
  %2839 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2840 = load i32, ptr %2839, align 8
  %2841 = add i32 %2840, 4
  store i32 %2841, ptr %2839, align 8
  %2842 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2843 = load i32, ptr %2842, align 8
  %2844 = add i32 %2843, %2840
  %2845 = call noundef i32 @__remill_read_memory_32(ptr noundef %2838, i32 noundef %2844) #3
  store i32 %2845, ptr %EBX, align 4
  store ptr %2838, ptr %MEMORY, align 4
  br label %2846

2846:                                             ; preds = %2835
  %2847 = load i32, ptr %NEXT_PC, align 4
  store i32 %2847, ptr %PC, align 4
  %2848 = add i32 %2847, 2
  store i32 %2848, ptr %NEXT_PC, align 4
  %2849 = load i32, ptr %EBP, align 4
  %2850 = load ptr, ptr %MEMORY, align 4
  store i32 %2849, ptr %ESP, align 4
  store ptr %2850, ptr %MEMORY, align 4
  br label %2851

2851:                                             ; preds = %2846
  %2852 = load i32, ptr %NEXT_PC, align 4
  store i32 %2852, ptr %PC, align 4
  %2853 = add i32 %2852, 1
  store i32 %2853, ptr %NEXT_PC, align 4
  %2854 = load ptr, ptr %MEMORY, align 4
  %2855 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2856 = load i32, ptr %2855, align 8
  %2857 = add i32 %2856, 4
  store i32 %2857, ptr %2855, align 8
  %2858 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2859 = load i32, ptr %2858, align 8
  %2860 = add i32 %2859, %2856
  %2861 = call noundef i32 @__remill_read_memory_32(ptr noundef %2854, i32 noundef %2860) #3
  store i32 %2861, ptr %EBP, align 4
  store ptr %2854, ptr %MEMORY, align 4
  br label %2862

2862:                                             ; preds = %2851
  %2863 = load i32, ptr %NEXT_PC, align 4
  store i32 %2863, ptr %PC, align 4
  %2864 = add i32 %2863, 3
  store i32 %2864, ptr %NEXT_PC, align 4
  %2865 = load ptr, ptr %MEMORY, align 4
  %2866 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %2867 = load i32, ptr %2866, align 8
  %2868 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %2869 = load i32, ptr %2868, align 8
  %2870 = add i32 %2869, %2867
  %2871 = call noundef i32 @__remill_read_memory_32(ptr noundef %2865, i32 noundef %2870) #3
  %2872 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %2871, ptr %2872, align 8
  store i32 %2871, ptr %NEXT_PC, align 4
  %2873 = load i32, ptr %2866, align 8
  %2874 = add i32 24, %2873
  store i32 %2874, ptr %2866, align 8
  store ptr %2865, ptr %MEMORY, align 4
  %2875 = load i32, ptr %NEXT_PC, align 4
  store i32 %2875, ptr %PC, align 4
  %2876 = load ptr, ptr %MEMORY, align 4
  %2877 = load i32, ptr %PC, align 4
  %2878 = tail call ptr @__remill_function_return(ptr %state, i32 %2877, ptr %2876)
  ret ptr %2878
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
declare dso_local zeroext i1 @__remill_compare_neq(i1 noundef zeroext) #0

declare ptr @sub_a2ac20(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_911440(ptr noalias, i32, ptr noalias)

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
