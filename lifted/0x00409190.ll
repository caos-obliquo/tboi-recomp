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

define ptr @sub_409190(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %XMM0 = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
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
  %39 = call noundef ptr @__remill_write_memory_32(ptr noundef %32, i32 noundef %38, i32 noundef 11606416) #3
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
  store i32 %143, ptr %EDI, align 4
  store ptr %144, ptr %MEMORY, align 4
  br label %145

145:                                              ; preds = %140
  %146 = load i32, ptr %NEXT_PC, align 4
  store i32 %146, ptr %PC, align 4
  %147 = add i32 %146, 4
  store i32 %147, ptr %NEXT_PC, align 4
  %148 = load i32, ptr %EDI, align 4
  %149 = load i32, ptr %DSBASE, align 4
  %150 = add i32 %148, 16
  %151 = add i32 %150, %149
  %152 = load ptr, ptr %MEMORY, align 4
  %153 = call noundef i32 @__remill_read_memory_32(ptr noundef %152, i32 noundef %151) #3
  %154 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext false, i32 noundef %153, i32 noundef 0, i32 noundef %153) #3
  %155 = zext i1 %154 to i8
  %156 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %155, ptr %156, align 1
  %157 = trunc i32 %153 to i8
  %158 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %157)
  %159 = and i8 %158, 1
  %160 = xor i8 %159, 1
  %161 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %160, ptr %161, align 1
  %162 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %162, align 1
  %163 = icmp eq i32 %153, 0
  %164 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %163, i32 noundef %153, i32 noundef 0, i32 noundef %153) #3
  %165 = zext i1 %164 to i8
  %166 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %165, ptr %166, align 1
  %167 = icmp slt i32 %153, 0
  %168 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %167, i32 noundef %153, i32 noundef 0, i32 noundef %153) #3
  %169 = zext i1 %168 to i8
  %170 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %169, ptr %170, align 1
  %171 = lshr i32 %153, 31
  %172 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext false, i32 noundef %153, i32 noundef 0, i32 noundef %153) #3
  %173 = zext i1 %172 to i8
  %174 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %173, ptr %174, align 1
  store ptr %152, ptr %MEMORY, align 4
  br label %175

175:                                              ; preds = %145
  %176 = load i32, ptr %NEXT_PC, align 4
  store i32 %176, ptr %PC, align 4
  %177 = add i32 %176, 2
  store i32 %177, ptr %NEXT_PC, align 4
  %178 = load i32, ptr %NEXT_PC, align 4
  %179 = add i32 %178, 6
  %180 = load i32, ptr %NEXT_PC, align 4
  %181 = load ptr, ptr %MEMORY, align 4
  %182 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %183 = load i8, ptr %182, align 1
  %184 = icmp ne i8 %183, 0
  %185 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %184) #4
  %186 = zext i1 %185 to i8
  store i8 %186, ptr %BRANCH_TAKEN, align 1
  %187 = select i1 %185, i32 %179, i32 %180
  store i32 %187, ptr %NEXT_PC, align 4
  store ptr %181, ptr %MEMORY, align 4
  %188 = load i8, ptr %BRANCH_TAKEN, align 1
  %189 = icmp eq i8 %188, 1
  br i1 %189, label %190, label %231

190:                                              ; preds = %243, %175
  %191 = load i32, ptr %NEXT_PC, align 4
  store i32 %191, ptr %PC, align 4
  %192 = add i32 %191, 4
  store i32 %192, ptr %NEXT_PC, align 4
  %193 = load i32, ptr %EDI, align 4
  %194 = load i32, ptr %DSBASE, align 4
  %195 = add i32 %193, 20
  %196 = add i32 %195, %194
  %197 = load ptr, ptr %MEMORY, align 4
  %198 = call noundef i32 @__remill_read_memory_32(ptr noundef %197, i32 noundef %196) #3
  %199 = sub i32 %198, 16
  %200 = icmp ult i32 %198, 16
  %201 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %200, i32 noundef %198, i32 noundef 16, i32 noundef %199) #3
  %202 = zext i1 %201 to i8
  %203 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %202, ptr %203, align 1
  %204 = trunc i32 %199 to i8
  %205 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %204)
  %206 = and i8 %205, 1
  %207 = xor i8 %206, 1
  %208 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %207, ptr %208, align 1
  %209 = xor i32 %199, %198
  %210 = xor i32 %209, 16
  %211 = trunc i32 %210 to i8
  %212 = lshr i8 %211, 4
  %213 = and i8 %212, 1
  %214 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %213, ptr %214, align 1
  %215 = icmp eq i32 %198, 16
  %216 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %215, i32 noundef %198, i32 noundef 16, i32 noundef %199) #3
  %217 = zext i1 %216 to i8
  %218 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %217, ptr %218, align 1
  %219 = icmp slt i32 %199, 0
  %220 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %219, i32 noundef %198, i32 noundef 16, i32 noundef %199) #3
  %221 = zext i1 %220 to i8
  %222 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %221, ptr %222, align 1
  %223 = xor i32 %198, 16
  %224 = lshr i32 %223, 31
  %225 = lshr i32 %209, 31
  %226 = add nuw nsw i32 %225, %224
  %227 = icmp eq i32 %226, 2
  %228 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %227, i32 noundef %198, i32 noundef 16, i32 noundef %199) #3
  %229 = zext i1 %228 to i8
  %230 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %229, ptr %230, align 1
  store ptr %197, ptr %MEMORY, align 4
  br label %262

231:                                              ; preds = %175
  %232 = load i32, ptr %NEXT_PC, align 4
  store i32 %232, ptr %PC, align 4
  %233 = add i32 %232, 1
  store i32 %233, ptr %NEXT_PC, align 4
  %234 = load i32, ptr %EDI, align 4
  %235 = load ptr, ptr %MEMORY, align 4
  %236 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %237 = load i32, ptr %236, align 8
  %238 = add i32 %237, -4
  %239 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %240 = load i32, ptr %239, align 8
  %241 = add i32 %238, %240
  %242 = call noundef ptr @__remill_write_memory_32(ptr noundef %235, i32 noundef %241, i32 noundef %234) #3
  store i32 %238, ptr %236, align 8
  store ptr %242, ptr %MEMORY, align 4
  br label %243

243:                                              ; preds = %231
  %244 = load i32, ptr %NEXT_PC, align 4
  store i32 %244, ptr %PC, align 4
  %245 = add i32 %244, 5
  store i32 %245, ptr %NEXT_PC, align 4
  %246 = load i32, ptr %NEXT_PC, align 4
  %247 = add i32 %246, 25198
  %248 = load i32, ptr %NEXT_PC, align 4
  %249 = load ptr, ptr %MEMORY, align 4
  %250 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %251 = load i32, ptr %250, align 8
  %252 = add i32 %251, -4
  %253 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %254 = load i32, ptr %253, align 8
  %255 = add i32 %252, %254
  %256 = call noundef ptr @__remill_write_memory_32(ptr noundef %249, i32 noundef %255, i32 noundef %248) #3
  store i32 %252, ptr %250, align 8
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %247, ptr %257, align 8
  store i32 %247, ptr %NEXT_PC, align 4
  store i32 %248, ptr %RETURN_PC, align 4
  store ptr %256, ptr %MEMORY, align 4
  %258 = load ptr, ptr %MEMORY, align 4
  %259 = load i32, ptr %PC, align 4
  %260 = call ptr @sub_40f430(ptr %state, i32 %259, ptr %258)
  %261 = load i32, ptr %RETURN_PC, align 4
  store i32 %261, ptr %NEXT_PC, align 4
  br label %190

262:                                              ; preds = %190
  %263 = load i32, ptr %NEXT_PC, align 4
  store i32 %263, ptr %PC, align 4
  %264 = add i32 %263, 2
  store i32 %264, ptr %NEXT_PC, align 4
  %265 = load i32, ptr %EDI, align 4
  %266 = load ptr, ptr %MEMORY, align 4
  store i32 %265, ptr %EAX, align 4
  store ptr %266, ptr %MEMORY, align 4
  br label %267

267:                                              ; preds = %262
  %268 = load i32, ptr %NEXT_PC, align 4
  store i32 %268, ptr %PC, align 4
  %269 = add i32 %268, 2
  store i32 %269, ptr %NEXT_PC, align 4
  %270 = load i32, ptr %NEXT_PC, align 4
  %271 = add i32 %270, 2
  %272 = load i32, ptr %NEXT_PC, align 4
  %273 = load ptr, ptr %MEMORY, align 4
  %274 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %275 = load i8, ptr %274, align 1
  %276 = icmp ne i8 %275, 0
  %277 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %276) #4
  %278 = zext i1 %277 to i8
  store i8 %278, ptr %BRANCH_TAKEN, align 1
  %279 = select i1 %277, i32 %271, i32 %272
  store i32 %279, ptr %NEXT_PC, align 4
  store ptr %273, ptr %MEMORY, align 4
  %280 = load i8, ptr %BRANCH_TAKEN, align 1
  %281 = icmp eq i8 %280, 1
  br i1 %281, label %282, label %291

282:                                              ; preds = %291, %267
  %283 = load i32, ptr %NEXT_PC, align 4
  store i32 %283, ptr %PC, align 4
  %284 = add i32 %283, 7
  store i32 %284, ptr %NEXT_PC, align 4
  %285 = load i32, ptr %EDI, align 4
  %286 = load i32, ptr %DSBASE, align 4
  %287 = add i32 %285, 16
  %288 = add i32 %287, %286
  %289 = load ptr, ptr %MEMORY, align 4
  %290 = call noundef ptr @__remill_write_memory_32(ptr noundef %289, i32 noundef %288, i32 noundef 0) #3
  store ptr %290, ptr %MEMORY, align 4
  br label %299

291:                                              ; preds = %267
  %292 = load i32, ptr %NEXT_PC, align 4
  store i32 %292, ptr %PC, align 4
  %293 = add i32 %292, 2
  store i32 %293, ptr %NEXT_PC, align 4
  %294 = load i32, ptr %EDI, align 4
  %295 = load i32, ptr %DSBASE, align 4
  %296 = add i32 %294, %295
  %297 = load ptr, ptr %MEMORY, align 4
  %298 = call noundef i32 @__remill_read_memory_32(ptr noundef %297, i32 noundef %296) #3
  store i32 %298, ptr %EAX, align 4
  store ptr %297, ptr %MEMORY, align 4
  br label %282

299:                                              ; preds = %282
  %300 = load i32, ptr %NEXT_PC, align 4
  store i32 %300, ptr %PC, align 4
  %301 = add i32 %300, 3
  store i32 %301, ptr %NEXT_PC, align 4
  %302 = load i32, ptr %EDI, align 4
  %303 = add i32 %302, 48
  %304 = load ptr, ptr %MEMORY, align 4
  store i32 %303, ptr %ECX, align 4
  store ptr %304, ptr %MEMORY, align 4
  br label %305

305:                                              ; preds = %299
  %306 = load i32, ptr %NEXT_PC, align 4
  store i32 %306, ptr %PC, align 4
  %307 = add i32 %306, 2
  store i32 %307, ptr %NEXT_PC, align 4
  %308 = load ptr, ptr %MEMORY, align 4
  %309 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %310 = load i32, ptr %309, align 8
  %311 = add i32 %310, -4
  %312 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %313 = load i32, ptr %312, align 8
  %314 = add i32 %311, %313
  %315 = call noundef ptr @__remill_write_memory_32(ptr noundef %308, i32 noundef %314, i32 noundef 0) #3
  store i32 %311, ptr %309, align 8
  store ptr %315, ptr %MEMORY, align 4
  br label %316

316:                                              ; preds = %305
  %317 = load i32, ptr %NEXT_PC, align 4
  store i32 %317, ptr %PC, align 4
  %318 = add i32 %317, 3
  store i32 %318, ptr %NEXT_PC, align 4
  %319 = load i32, ptr %EAX, align 4
  %320 = load i32, ptr %DSBASE, align 4
  %321 = add i32 %319, %320
  %322 = load ptr, ptr %MEMORY, align 4
  %323 = call noundef ptr @__remill_write_memory_8(ptr noundef %322, i32 noundef %321, i8 noundef zeroext 0) #3
  store ptr %323, ptr %MEMORY, align 4
  br label %324

324:                                              ; preds = %316
  %325 = load i32, ptr %NEXT_PC, align 4
  store i32 %325, ptr %PC, align 4
  %326 = add i32 %325, 5
  store i32 %326, ptr %NEXT_PC, align 4
  %327 = load i32, ptr %NEXT_PC, align 4
  %328 = add i32 %327, 2304
  %329 = load i32, ptr %NEXT_PC, align 4
  %330 = load ptr, ptr %MEMORY, align 4
  %331 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %332 = load i32, ptr %331, align 8
  %333 = add i32 %332, -4
  %334 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %335 = load i32, ptr %334, align 8
  %336 = add i32 %333, %335
  %337 = call noundef ptr @__remill_write_memory_32(ptr noundef %330, i32 noundef %336, i32 noundef %329) #3
  store i32 %333, ptr %331, align 8
  %338 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %328, ptr %338, align 8
  store i32 %328, ptr %NEXT_PC, align 4
  store i32 %329, ptr %RETURN_PC, align 4
  store ptr %337, ptr %MEMORY, align 4
  %339 = load ptr, ptr %MEMORY, align 4
  %340 = load i32, ptr %PC, align 4
  %341 = call ptr @sub_409ae0(ptr %state, i32 %340, ptr %339)
  %342 = load i32, ptr %RETURN_PC, align 4
  store i32 %342, ptr %NEXT_PC, align 4
  br label %343

343:                                              ; preds = %324
  %344 = load i32, ptr %NEXT_PC, align 4
  store i32 %344, ptr %PC, align 4
  %345 = add i32 %344, 3
  store i32 %345, ptr %NEXT_PC, align 4
  %346 = load i32, ptr %EDI, align 4
  %347 = add i32 %346, 80
  %348 = load ptr, ptr %MEMORY, align 4
  store i32 %347, ptr %ECX, align 4
  store ptr %348, ptr %MEMORY, align 4
  br label %349

349:                                              ; preds = %343
  %350 = load i32, ptr %NEXT_PC, align 4
  store i32 %350, ptr %PC, align 4
  %351 = add i32 %350, 2
  store i32 %351, ptr %NEXT_PC, align 4
  %352 = load ptr, ptr %MEMORY, align 4
  %353 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %354 = load i32, ptr %353, align 8
  %355 = add i32 %354, -4
  %356 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %357 = load i32, ptr %356, align 8
  %358 = add i32 %355, %357
  %359 = call noundef ptr @__remill_write_memory_32(ptr noundef %352, i32 noundef %358, i32 noundef 0) #3
  store i32 %355, ptr %353, align 8
  store ptr %359, ptr %MEMORY, align 4
  br label %360

360:                                              ; preds = %349
  %361 = load i32, ptr %NEXT_PC, align 4
  store i32 %361, ptr %PC, align 4
  %362 = add i32 %361, 5
  store i32 %362, ptr %NEXT_PC, align 4
  %363 = load i32, ptr %NEXT_PC, align 4
  %364 = add i32 %363, 2294
  %365 = load i32, ptr %NEXT_PC, align 4
  %366 = load ptr, ptr %MEMORY, align 4
  %367 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %368 = load i32, ptr %367, align 8
  %369 = add i32 %368, -4
  %370 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %371 = load i32, ptr %370, align 8
  %372 = add i32 %369, %371
  %373 = call noundef ptr @__remill_write_memory_32(ptr noundef %366, i32 noundef %372, i32 noundef %365) #3
  store i32 %369, ptr %367, align 8
  %374 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %364, ptr %374, align 8
  store i32 %364, ptr %NEXT_PC, align 4
  store i32 %365, ptr %RETURN_PC, align 4
  store ptr %373, ptr %MEMORY, align 4
  %375 = load ptr, ptr %MEMORY, align 4
  %376 = load i32, ptr %PC, align 4
  %377 = call ptr @sub_409ae0(ptr %state, i32 %376, ptr %375)
  %378 = load i32, ptr %RETURN_PC, align 4
  store i32 %378, ptr %NEXT_PC, align 4
  br label %379

379:                                              ; preds = %360
  %380 = load i32, ptr %NEXT_PC, align 4
  store i32 %380, ptr %PC, align 4
  %381 = add i32 %380, 4
  store i32 %381, ptr %NEXT_PC, align 4
  %382 = load i32, ptr %EDI, align 4
  %383 = load i32, ptr %DSBASE, align 4
  %384 = add i32 %382, 44
  %385 = add i32 %384, %383
  %386 = load ptr, ptr %MEMORY, align 4
  %387 = call noundef i32 @__remill_read_memory_32(ptr noundef %386, i32 noundef %385) #3
  %388 = sub i32 %387, 16
  %389 = icmp ult i32 %387, 16
  %390 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %389, i32 noundef %387, i32 noundef 16, i32 noundef %388) #3
  %391 = zext i1 %390 to i8
  %392 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %391, ptr %392, align 1
  %393 = trunc i32 %388 to i8
  %394 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %393)
  %395 = and i8 %394, 1
  %396 = xor i8 %395, 1
  %397 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %396, ptr %397, align 1
  %398 = xor i32 %388, %387
  %399 = xor i32 %398, 16
  %400 = trunc i32 %399 to i8
  %401 = lshr i8 %400, 4
  %402 = and i8 %401, 1
  %403 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %402, ptr %403, align 1
  %404 = icmp eq i32 %387, 16
  %405 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %404, i32 noundef %387, i32 noundef 16, i32 noundef %388) #3
  %406 = zext i1 %405 to i8
  %407 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %406, ptr %407, align 1
  %408 = icmp slt i32 %388, 0
  %409 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %408, i32 noundef %387, i32 noundef 16, i32 noundef %388) #3
  %410 = zext i1 %409 to i8
  %411 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %410, ptr %411, align 1
  %412 = xor i32 %387, 16
  %413 = lshr i32 %412, 31
  %414 = lshr i32 %398, 31
  %415 = add nuw nsw i32 %414, %413
  %416 = icmp eq i32 %415, 2
  %417 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %416, i32 noundef %387, i32 noundef 16, i32 noundef %388) #3
  %418 = zext i1 %417 to i8
  %419 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %418, ptr %419, align 1
  store ptr %386, ptr %MEMORY, align 4
  br label %420

420:                                              ; preds = %379
  %421 = load i32, ptr %NEXT_PC, align 4
  store i32 %421, ptr %PC, align 4
  %422 = add i32 %421, 3
  store i32 %422, ptr %NEXT_PC, align 4
  %423 = load i32, ptr %EDI, align 4
  %424 = add i32 %423, 24
  %425 = load ptr, ptr %MEMORY, align 4
  store i32 %424, ptr %ECX, align 4
  store ptr %425, ptr %MEMORY, align 4
  br label %426

426:                                              ; preds = %420
  %427 = load i32, ptr %NEXT_PC, align 4
  store i32 %427, ptr %PC, align 4
  %428 = add i32 %427, 2
  store i32 %428, ptr %NEXT_PC, align 4
  %429 = load i32, ptr %NEXT_PC, align 4
  %430 = add i32 %429, 3
  %431 = load i32, ptr %NEXT_PC, align 4
  %432 = load ptr, ptr %MEMORY, align 4
  %433 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %434 = load i8, ptr %433, align 1
  %435 = icmp ne i8 %434, 0
  %436 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %435) #4
  %437 = zext i1 %436 to i8
  store i8 %437, ptr %BRANCH_TAKEN, align 1
  %438 = select i1 %436, i32 %430, i32 %431
  store i32 %438, ptr %NEXT_PC, align 4
  store ptr %432, ptr %MEMORY, align 4
  %439 = load i8, ptr %BRANCH_TAKEN, align 1
  %440 = icmp eq i8 %439, 1
  br i1 %440, label %441, label %450

441:                                              ; preds = %450, %426
  %442 = load i32, ptr %NEXT_PC, align 4
  store i32 %442, ptr %PC, align 4
  %443 = add i32 %442, 7
  store i32 %443, ptr %NEXT_PC, align 4
  %444 = load i32, ptr %EDI, align 4
  %445 = load i32, ptr %DSBASE, align 4
  %446 = add i32 %444, 40
  %447 = add i32 %446, %445
  %448 = load ptr, ptr %MEMORY, align 4
  %449 = call noundef ptr @__remill_write_memory_32(ptr noundef %448, i32 noundef %447, i32 noundef 0) #3
  store ptr %449, ptr %MEMORY, align 4
  br label %459

450:                                              ; preds = %426
  %451 = load i32, ptr %NEXT_PC, align 4
  store i32 %451, ptr %PC, align 4
  %452 = add i32 %451, 3
  store i32 %452, ptr %NEXT_PC, align 4
  %453 = load i32, ptr %EDI, align 4
  %454 = load i32, ptr %DSBASE, align 4
  %455 = add i32 %453, 24
  %456 = add i32 %455, %454
  %457 = load ptr, ptr %MEMORY, align 4
  %458 = call noundef i32 @__remill_read_memory_32(ptr noundef %457, i32 noundef %456) #3
  store i32 %458, ptr %ECX, align 4
  store ptr %457, ptr %MEMORY, align 4
  br label %441

459:                                              ; preds = %441
  %460 = load i32, ptr %NEXT_PC, align 4
  store i32 %460, ptr %PC, align 4
  %461 = add i32 %460, 3
  store i32 %461, ptr %NEXT_PC, align 4
  %462 = load i32, ptr %ECX, align 4
  %463 = load i32, ptr %DSBASE, align 4
  %464 = add i32 %462, %463
  %465 = load ptr, ptr %MEMORY, align 4
  %466 = call noundef ptr @__remill_write_memory_8(ptr noundef %465, i32 noundef %464, i8 noundef zeroext 0) #3
  store ptr %466, ptr %MEMORY, align 4
  br label %467

467:                                              ; preds = %459
  %468 = load i32, ptr %NEXT_PC, align 4
  store i32 %468, ptr %PC, align 4
  %469 = add i32 %468, 3
  store i32 %469, ptr %NEXT_PC, align 4
  %470 = load i32, ptr %EDI, align 4
  %471 = load i32, ptr %DSBASE, align 4
  %472 = add i32 %470, 124
  %473 = add i32 %472, %471
  %474 = load ptr, ptr %MEMORY, align 4
  %475 = call noundef i32 @__remill_read_memory_32(ptr noundef %474, i32 noundef %473) #3
  store i32 %475, ptr %EAX, align 4
  store ptr %474, ptr %MEMORY, align 4
  br label %476

476:                                              ; preds = %467
  %477 = load i32, ptr %NEXT_PC, align 4
  store i32 %477, ptr %PC, align 4
  %478 = add i32 %477, 7
  store i32 %478, ptr %NEXT_PC, align 4
  %479 = load i32, ptr %EDI, align 4
  %480 = load i32, ptr %DSBASE, align 4
  %481 = add i32 %479, 116
  %482 = add i32 %481, %480
  %483 = load ptr, ptr %MEMORY, align 4
  %484 = call noundef ptr @__remill_write_memory_32(ptr noundef %483, i32 noundef %482, i32 noundef 0) #3
  store ptr %484, ptr %MEMORY, align 4
  br label %485

485:                                              ; preds = %476
  %486 = load i32, ptr %NEXT_PC, align 4
  store i32 %486, ptr %PC, align 4
  %487 = add i32 %486, 7
  store i32 %487, ptr %NEXT_PC, align 4
  %488 = load i32, ptr %EDI, align 4
  %489 = load i32, ptr %DSBASE, align 4
  %490 = add i32 %488, 120
  %491 = add i32 %490, %489
  %492 = load ptr, ptr %MEMORY, align 4
  %493 = call noundef ptr @__remill_write_memory_32(ptr noundef %492, i32 noundef %491, i32 noundef 0) #3
  store ptr %493, ptr %MEMORY, align 4
  br label %494

494:                                              ; preds = %485
  %495 = load i32, ptr %NEXT_PC, align 4
  store i32 %495, ptr %PC, align 4
  %496 = add i32 %495, 2
  store i32 %496, ptr %NEXT_PC, align 4
  %497 = load i32, ptr %EAX, align 4
  %498 = load i32, ptr %EAX, align 4
  %499 = load ptr, ptr %MEMORY, align 4
  %500 = and i32 %498, %497
  %501 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %501, align 1
  %502 = trunc i32 %500 to i8
  %503 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %502)
  %504 = and i8 %503, 1
  %505 = xor i8 %504, 1
  %506 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %505, ptr %506, align 1
  %507 = icmp eq i32 %500, 0
  %508 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %507, i32 noundef %497, i32 noundef %498, i32 noundef %500) #3
  %509 = zext i1 %508 to i8
  %510 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %509, ptr %510, align 1
  %511 = icmp slt i32 %500, 0
  %512 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %511, i32 noundef %497, i32 noundef %498, i32 noundef %500) #3
  %513 = zext i1 %512 to i8
  %514 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %513, ptr %514, align 1
  %515 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %515, align 1
  %516 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %516, align 1
  %517 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %517, ptr %516, align 1
  store ptr %499, ptr %MEMORY, align 4
  br label %518

518:                                              ; preds = %494
  %519 = load i32, ptr %NEXT_PC, align 4
  store i32 %519, ptr %PC, align 4
  %520 = add i32 %519, 2
  store i32 %520, ptr %NEXT_PC, align 4
  %521 = load i32, ptr %NEXT_PC, align 4
  %522 = add i32 %521, 49
  %523 = load i32, ptr %NEXT_PC, align 4
  %524 = load ptr, ptr %MEMORY, align 4
  %525 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %526 = load i8, ptr %525, align 1
  %527 = icmp ne i8 %526, 0
  %528 = call zeroext i1 @__remill_compare_eq(i1 noundef zeroext %527) #4
  %529 = zext i1 %528 to i8
  store i8 %529, ptr %BRANCH_TAKEN, align 1
  %530 = select i1 %528, i32 %522, i32 %523
  store i32 %530, ptr %NEXT_PC, align 4
  store ptr %524, ptr %MEMORY, align 4
  %531 = load i8, ptr %BRANCH_TAKEN, align 1
  %532 = icmp eq i8 %531, 1
  br i1 %532, label %533, label %542

533:                                              ; preds = %748, %518
  %534 = load i32, ptr %NEXT_PC, align 4
  store i32 %534, ptr %PC, align 4
  %535 = add i32 %534, 7
  store i32 %535, ptr %NEXT_PC, align 4
  %536 = load i32, ptr %EDI, align 4
  %537 = load i32, ptr %DSBASE, align 4
  %538 = add i32 %536, 124
  %539 = add i32 %538, %537
  %540 = load ptr, ptr %MEMORY, align 4
  %541 = call noundef ptr @__remill_write_memory_32(ptr noundef %540, i32 noundef %539, i32 noundef 0) #3
  store ptr %541, ptr %MEMORY, align 4
  br label %785

542:                                              ; preds = %518
  %543 = load i32, ptr %NEXT_PC, align 4
  store i32 %543, ptr %PC, align 4
  %544 = add i32 %543, 5
  store i32 %544, ptr %NEXT_PC, align 4
  %545 = load ptr, ptr %MEMORY, align 4
  %546 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %547 = load i32, ptr %546, align 8
  %548 = add i32 %547, -4
  %549 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %550 = load i32, ptr %549, align 8
  %551 = add i32 %548, %550
  %552 = call noundef ptr @__remill_write_memory_32(ptr noundef %545, i32 noundef %551, i32 noundef 4230368) #3
  store i32 %548, ptr %546, align 8
  store ptr %552, ptr %MEMORY, align 4
  br label %553

553:                                              ; preds = %542
  %554 = load i32, ptr %NEXT_PC, align 4
  store i32 %554, ptr %PC, align 4
  %555 = add i32 %554, 3
  store i32 %555, ptr %NEXT_PC, align 4
  %556 = load i32, ptr %EAX, align 4
  %557 = sub i32 %556, 4
  %558 = load ptr, ptr %MEMORY, align 4
  store i32 %557, ptr %ESI, align 4
  store ptr %558, ptr %MEMORY, align 4
  br label %559

559:                                              ; preds = %553
  %560 = load i32, ptr %NEXT_PC, align 4
  store i32 %560, ptr %PC, align 4
  %561 = add i32 %560, 7
  store i32 %561, ptr %NEXT_PC, align 4
  %562 = load i32, ptr %EBP, align 4
  %563 = load i32, ptr %SSBASE, align 4
  %564 = sub i32 %562, 4
  %565 = add i32 %564, %563
  %566 = load ptr, ptr %MEMORY, align 4
  %567 = call noundef ptr @__remill_write_memory_32(ptr noundef %566, i32 noundef %565, i32 noundef 0) #3
  store ptr %567, ptr %MEMORY, align 4
  br label %568

568:                                              ; preds = %559
  %569 = load i32, ptr %NEXT_PC, align 4
  store i32 %569, ptr %PC, align 4
  %570 = add i32 %569, 2
  store i32 %570, ptr %NEXT_PC, align 4
  %571 = load i32, ptr %ESI, align 4
  %572 = load i32, ptr %DSBASE, align 4
  %573 = add i32 %571, %572
  %574 = load ptr, ptr %MEMORY, align 4
  %575 = call noundef i32 @__remill_read_memory_32(ptr noundef %574, i32 noundef %573) #3
  %576 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %577 = load i32, ptr %576, align 8
  %578 = add i32 %577, -4
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %580 = load i32, ptr %579, align 8
  %581 = add i32 %578, %580
  %582 = call noundef ptr @__remill_write_memory_32(ptr noundef %574, i32 noundef %581, i32 noundef %575) #3
  store i32 %578, ptr %576, align 8
  store ptr %582, ptr %MEMORY, align 4
  br label %583

583:                                              ; preds = %568
  %584 = load i32, ptr %NEXT_PC, align 4
  store i32 %584, ptr %PC, align 4
  %585 = add i32 %584, 5
  store i32 %585, ptr %NEXT_PC, align 4
  %586 = load ptr, ptr %MEMORY, align 4
  %587 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %588 = load i32, ptr %587, align 8
  %589 = add i32 %588, -4
  %590 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %591 = load i32, ptr %590, align 8
  %592 = add i32 %589, %591
  %593 = call noundef ptr @__remill_write_memory_32(ptr noundef %586, i32 noundef %592, i32 noundef 160) #3
  store i32 %589, ptr %587, align 8
  store ptr %593, ptr %MEMORY, align 4
  br label %594

594:                                              ; preds = %583
  %595 = load i32, ptr %NEXT_PC, align 4
  store i32 %595, ptr %PC, align 4
  %596 = add i32 %595, 1
  store i32 %596, ptr %NEXT_PC, align 4
  %597 = load i32, ptr %EAX, align 4
  %598 = load ptr, ptr %MEMORY, align 4
  %599 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %600 = load i32, ptr %599, align 8
  %601 = add i32 %600, -4
  %602 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %603 = load i32, ptr %602, align 8
  %604 = add i32 %601, %603
  %605 = call noundef ptr @__remill_write_memory_32(ptr noundef %598, i32 noundef %604, i32 noundef %597) #3
  store i32 %601, ptr %599, align 8
  store ptr %605, ptr %MEMORY, align 4
  br label %606

606:                                              ; preds = %594
  %607 = load i32, ptr %NEXT_PC, align 4
  store i32 %607, ptr %PC, align 4
  %608 = add i32 %607, 5
  store i32 %608, ptr %NEXT_PC, align 4
  %609 = load i32, ptr %NEXT_PC, align 4
  %610 = add i32 %609, 7369434
  %611 = load i32, ptr %NEXT_PC, align 4
  %612 = load ptr, ptr %MEMORY, align 4
  %613 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %614 = load i32, ptr %613, align 8
  %615 = add i32 %614, -4
  %616 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %617 = load i32, ptr %616, align 8
  %618 = add i32 %615, %617
  %619 = call noundef ptr @__remill_write_memory_32(ptr noundef %612, i32 noundef %618, i32 noundef %611) #3
  store i32 %615, ptr %613, align 8
  %620 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %610, ptr %620, align 8
  store i32 %610, ptr %NEXT_PC, align 4
  store i32 %611, ptr %RETURN_PC, align 4
  store ptr %619, ptr %MEMORY, align 4
  %621 = load ptr, ptr %MEMORY, align 4
  %622 = load i32, ptr %PC, align 4
  %623 = call ptr @sub_b1050b(ptr %state, i32 %622, ptr %621)
  %624 = load i32, ptr %RETURN_PC, align 4
  store i32 %624, ptr %NEXT_PC, align 4
  br label %625

625:                                              ; preds = %606
  %626 = load i32, ptr %NEXT_PC, align 4
  store i32 %626, ptr %PC, align 4
  %627 = add i32 %626, 2
  store i32 %627, ptr %NEXT_PC, align 4
  %628 = load i32, ptr %ESI, align 4
  %629 = load i32, ptr %DSBASE, align 4
  %630 = add i32 %628, %629
  %631 = load ptr, ptr %MEMORY, align 4
  %632 = call noundef i32 @__remill_read_memory_32(ptr noundef %631, i32 noundef %630) #3
  store i32 %632, ptr %EAX, align 4
  store ptr %631, ptr %MEMORY, align 4
  br label %633

633:                                              ; preds = %625
  %634 = load i32, ptr %NEXT_PC, align 4
  store i32 %634, ptr %PC, align 4
  %635 = add i32 %634, 3
  store i32 %635, ptr %NEXT_PC, align 4
  %636 = load i32, ptr %EAX, align 4
  %637 = load i32, ptr %EAX, align 4
  %638 = mul i32 %637, 4
  %639 = add i32 %636, %638
  %640 = load ptr, ptr %MEMORY, align 4
  store i32 %639, ptr %EAX, align 4
  store ptr %640, ptr %MEMORY, align 4
  br label %641

641:                                              ; preds = %633
  %642 = load i32, ptr %NEXT_PC, align 4
  store i32 %642, ptr %PC, align 4
  %643 = add i32 %642, 3
  store i32 %643, ptr %NEXT_PC, align 4
  %644 = load i32, ptr %EAX, align 4
  %645 = load ptr, ptr %MEMORY, align 4
  %646 = shl i32 %644, 4
  %647 = call zeroext i8 @__remill_undefined_8() #4
  %648 = icmp ne i8 %647, 0
  %649 = shl i32 %646, 1
  store i32 %649, ptr %EAX, align 4
  %650 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %651 = lshr i32 %646, 31
  %652 = trunc nuw nsw i32 %651 to i8
  store i8 %652, ptr %650, align 1
  %653 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %654 = trunc i32 %649 to i8
  %655 = call range(i8 0, 8) i8 @llvm.ctpop.i8(i8 %654)
  %656 = and i8 %655, 1
  %657 = xor i8 %656, 1
  store i8 %657, ptr %653, align 1
  %658 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %659 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %659, ptr %658, align 1
  %660 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %661 = icmp eq i32 %649, 0
  %662 = zext i1 %661 to i8
  store i8 %662, ptr %660, align 1
  %663 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  %664 = lshr i32 %649, 31
  %665 = trunc nuw nsw i32 %664 to i8
  store i8 %665, ptr %663, align 1
  %666 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %667 = zext i1 %648 to i8
  store i8 %667, ptr %666, align 1
  store ptr %645, ptr %MEMORY, align 4
  br label %668

668:                                              ; preds = %641
  %669 = load i32, ptr %NEXT_PC, align 4
  store i32 %669, ptr %PC, align 4
  %670 = add i32 %669, 3
  store i32 %670, ptr %NEXT_PC, align 4
  %671 = load i32, ptr %EAX, align 4
  %672 = load ptr, ptr %MEMORY, align 4
  %673 = add i32 4, %671
  store i32 %673, ptr %EAX, align 4
  %674 = icmp ult i32 %673, %671
  %675 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %674, i32 noundef %671, i32 noundef 4, i32 noundef %673) #3
  %676 = zext i1 %675 to i8
  %677 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %676, ptr %677, align 1
  %678 = trunc i32 %673 to i8
  %679 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %678)
  %680 = and i8 %679, 1
  %681 = xor i8 %680, 1
  %682 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %681, ptr %682, align 1
  %683 = xor i32 %673, %671
  %684 = xor i32 %683, 4
  %685 = trunc i32 %684 to i8
  %686 = lshr i8 %685, 4
  %687 = and i8 %686, 1
  %688 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %687, ptr %688, align 1
  %689 = icmp eq i32 %673, 0
  %690 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %689, i32 noundef %671, i32 noundef 4, i32 noundef %673) #3
  %691 = zext i1 %690 to i8
  %692 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %691, ptr %692, align 1
  %693 = icmp slt i32 %673, 0
  %694 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %693, i32 noundef %671, i32 noundef 4, i32 noundef %673) #3
  %695 = zext i1 %694 to i8
  %696 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %695, ptr %696, align 1
  %697 = lshr i32 %683, 31
  %698 = xor i32 %673, 4
  %699 = lshr i32 %698, 31
  %700 = add nuw nsw i32 %697, %699
  %701 = icmp eq i32 %700, 2
  %702 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %701, i32 noundef %671, i32 noundef 4, i32 noundef %673) #3
  %703 = zext i1 %702 to i8
  %704 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %703, ptr %704, align 1
  store ptr %672, ptr %MEMORY, align 4
  br label %705

705:                                              ; preds = %668
  %706 = load i32, ptr %NEXT_PC, align 4
  store i32 %706, ptr %PC, align 4
  %707 = add i32 %706, 1
  store i32 %707, ptr %NEXT_PC, align 4
  %708 = load i32, ptr %EAX, align 4
  %709 = load ptr, ptr %MEMORY, align 4
  %710 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %711 = load i32, ptr %710, align 8
  %712 = add i32 %711, -4
  %713 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %714 = load i32, ptr %713, align 8
  %715 = add i32 %712, %714
  %716 = call noundef ptr @__remill_write_memory_32(ptr noundef %709, i32 noundef %715, i32 noundef %708) #3
  store i32 %712, ptr %710, align 8
  store ptr %716, ptr %MEMORY, align 4
  br label %717

717:                                              ; preds = %705
  %718 = load i32, ptr %NEXT_PC, align 4
  store i32 %718, ptr %PC, align 4
  %719 = add i32 %718, 1
  store i32 %719, ptr %NEXT_PC, align 4
  %720 = load i32, ptr %ESI, align 4
  %721 = load ptr, ptr %MEMORY, align 4
  %722 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %723 = load i32, ptr %722, align 8
  %724 = add i32 %723, -4
  %725 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %726 = load i32, ptr %725, align 8
  %727 = add i32 %724, %726
  %728 = call noundef ptr @__remill_write_memory_32(ptr noundef %721, i32 noundef %727, i32 noundef %720) #3
  store i32 %724, ptr %722, align 8
  store ptr %728, ptr %MEMORY, align 4
  br label %729

729:                                              ; preds = %717
  %730 = load i32, ptr %NEXT_PC, align 4
  store i32 %730, ptr %PC, align 4
  %731 = add i32 %730, 5
  store i32 %731, ptr %NEXT_PC, align 4
  %732 = load i32, ptr %NEXT_PC, align 4
  %733 = add i32 %732, 7369693
  %734 = load i32, ptr %NEXT_PC, align 4
  %735 = load ptr, ptr %MEMORY, align 4
  %736 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %737 = load i32, ptr %736, align 8
  %738 = add i32 %737, -4
  %739 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %740 = load i32, ptr %739, align 8
  %741 = add i32 %738, %740
  %742 = call noundef ptr @__remill_write_memory_32(ptr noundef %735, i32 noundef %741, i32 noundef %734) #3
  store i32 %738, ptr %736, align 8
  %743 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %733, ptr %743, align 8
  store i32 %733, ptr %NEXT_PC, align 4
  store i32 %734, ptr %RETURN_PC, align 4
  store ptr %742, ptr %MEMORY, align 4
  %744 = load ptr, ptr %MEMORY, align 4
  %745 = load i32, ptr %PC, align 4
  %746 = call ptr @sub_b10620(ptr %state, i32 %745, ptr %744)
  %747 = load i32, ptr %RETURN_PC, align 4
  store i32 %747, ptr %NEXT_PC, align 4
  br label %748

748:                                              ; preds = %729
  %749 = load i32, ptr %NEXT_PC, align 4
  store i32 %749, ptr %PC, align 4
  %750 = add i32 %749, 3
  store i32 %750, ptr %NEXT_PC, align 4
  %751 = load i32, ptr %ESP, align 4
  %752 = load ptr, ptr %MEMORY, align 4
  %753 = add i32 8, %751
  store i32 %753, ptr %ESP, align 4
  %754 = icmp ult i32 %753, %751
  %755 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %754, i32 noundef %751, i32 noundef 8, i32 noundef %753) #3
  %756 = zext i1 %755 to i8
  %757 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %756, ptr %757, align 1
  %758 = trunc i32 %753 to i8
  %759 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %758)
  %760 = and i8 %759, 1
  %761 = xor i8 %760, 1
  %762 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %761, ptr %762, align 1
  %763 = xor i32 %753, %751
  %764 = xor i32 %763, 8
  %765 = trunc i32 %764 to i8
  %766 = lshr i8 %765, 4
  %767 = and i8 %766, 1
  %768 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %767, ptr %768, align 1
  %769 = icmp eq i32 %753, 0
  %770 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %769, i32 noundef %751, i32 noundef 8, i32 noundef %753) #3
  %771 = zext i1 %770 to i8
  %772 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %771, ptr %772, align 1
  %773 = icmp slt i32 %753, 0
  %774 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %773, i32 noundef %751, i32 noundef 8, i32 noundef %753) #3
  %775 = zext i1 %774 to i8
  %776 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %775, ptr %776, align 1
  %777 = lshr i32 %763, 31
  %778 = xor i32 %753, 8
  %779 = lshr i32 %778, 31
  %780 = add nuw nsw i32 %777, %779
  %781 = icmp eq i32 %780, 2
  %782 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %781, i32 noundef %751, i32 noundef 8, i32 noundef %753) #3
  %783 = zext i1 %782 to i8
  %784 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %783, ptr %784, align 1
  store ptr %752, ptr %MEMORY, align 4
  br label %533

785:                                              ; preds = %533
  %786 = load i32, ptr %NEXT_PC, align 4
  store i32 %786, ptr %PC, align 4
  %787 = add i32 %786, 10
  store i32 %787, ptr %NEXT_PC, align 4
  %788 = load i32, ptr %EDI, align 4
  %789 = load i32, ptr %DSBASE, align 4
  %790 = add i32 %788, 128
  %791 = add i32 %790, %789
  %792 = load ptr, ptr %MEMORY, align 4
  %793 = call noundef ptr @__remill_write_memory_32(ptr noundef %792, i32 noundef %791, i32 noundef 0) #3
  store ptr %793, ptr %MEMORY, align 4
  br label %794

794:                                              ; preds = %785
  %795 = load i32, ptr %NEXT_PC, align 4
  store i32 %795, ptr %PC, align 4
  %796 = add i32 %795, 10
  store i32 %796, ptr %NEXT_PC, align 4
  %797 = load i32, ptr %EDI, align 4
  %798 = load i32, ptr %DSBASE, align 4
  %799 = add i32 %797, 132
  %800 = add i32 %799, %798
  %801 = load ptr, ptr %MEMORY, align 4
  %802 = call noundef ptr @__remill_write_memory_32(ptr noundef %801, i32 noundef %800, i32 noundef 0) #3
  store ptr %802, ptr %MEMORY, align 4
  br label %803

803:                                              ; preds = %794
  %804 = load i32, ptr %NEXT_PC, align 4
  store i32 %804, ptr %PC, align 4
  %805 = add i32 %804, 10
  store i32 %805, ptr %NEXT_PC, align 4
  %806 = load i32, ptr %EDI, align 4
  %807 = load i32, ptr %DSBASE, align 4
  %808 = add i32 %806, 136
  %809 = add i32 %808, %807
  %810 = load ptr, ptr %MEMORY, align 4
  %811 = call noundef ptr @__remill_write_memory_32(ptr noundef %810, i32 noundef %809, i32 noundef 0) #3
  store ptr %811, ptr %MEMORY, align 4
  br label %812

812:                                              ; preds = %803
  %813 = load i32, ptr %NEXT_PC, align 4
  store i32 %813, ptr %PC, align 4
  %814 = add i32 %813, 10
  store i32 %814, ptr %NEXT_PC, align 4
  %815 = load i32, ptr %EDI, align 4
  %816 = load i32, ptr %DSBASE, align 4
  %817 = add i32 %815, 140
  %818 = add i32 %817, %816
  %819 = load ptr, ptr %MEMORY, align 4
  %820 = call noundef ptr @__remill_write_memory_32(ptr noundef %819, i32 noundef %818, i32 noundef 0) #3
  store ptr %820, ptr %MEMORY, align 4
  br label %821

821:                                              ; preds = %812
  %822 = load i32, ptr %NEXT_PC, align 4
  store i32 %822, ptr %PC, align 4
  %823 = add i32 %822, 10
  store i32 %823, ptr %NEXT_PC, align 4
  %824 = load i32, ptr %EDI, align 4
  %825 = load i32, ptr %DSBASE, align 4
  %826 = add i32 %824, 144
  %827 = add i32 %826, %825
  %828 = load ptr, ptr %MEMORY, align 4
  %829 = call noundef ptr @__remill_write_memory_32(ptr noundef %828, i32 noundef %827, i32 noundef 0) #3
  store ptr %829, ptr %MEMORY, align 4
  br label %830

830:                                              ; preds = %821
  %831 = load i32, ptr %NEXT_PC, align 4
  store i32 %831, ptr %PC, align 4
  %832 = add i32 %831, 8
  store i32 %832, ptr %NEXT_PC, align 4
  %833 = load i32, ptr %DSBASE, align 4
  %834 = add i32 13244152, %833
  %835 = load ptr, ptr %MEMORY, align 4
  %836 = call float @__remill_read_memory_f32(ptr noundef %835, i32 noundef %834) #3
  store float %836, ptr %XMM0, align 1
  %837 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %837, align 1
  %838 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %838, align 1
  %839 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %839, align 1
  store ptr %835, ptr %MEMORY, align 4
  br label %840

840:                                              ; preds = %830
  %841 = load i32, ptr %NEXT_PC, align 4
  store i32 %841, ptr %PC, align 4
  %842 = add i32 %841, 8
  store i32 %842, ptr %NEXT_PC, align 4
  %843 = load i32, ptr %EDI, align 4
  %844 = load i32, ptr %DSBASE, align 4
  %845 = add i32 %843, 148
  %846 = add i32 %845, %844
  %847 = load ptr, ptr %MEMORY, align 4
  %848 = load float, ptr %XMM0, align 1
  %849 = call noundef ptr @__remill_write_memory_f32(ptr noundef %847, i32 noundef %846, float noundef %848) #3
  store ptr %849, ptr %MEMORY, align 4
  br label %850

850:                                              ; preds = %840
  %851 = load i32, ptr %NEXT_PC, align 4
  store i32 %851, ptr %PC, align 4
  %852 = add i32 %851, 8
  store i32 %852, ptr %NEXT_PC, align 4
  %853 = load i32, ptr %DSBASE, align 4
  %854 = add i32 13244156, %853
  %855 = load ptr, ptr %MEMORY, align 4
  %856 = call float @__remill_read_memory_f32(ptr noundef %855, i32 noundef %854) #3
  store float %856, ptr %XMM0, align 1
  %857 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %857, align 1
  %858 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %858, align 1
  %859 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %859, align 1
  store ptr %855, ptr %MEMORY, align 4
  br label %860

860:                                              ; preds = %850
  %861 = load i32, ptr %NEXT_PC, align 4
  store i32 %861, ptr %PC, align 4
  %862 = add i32 %861, 8
  store i32 %862, ptr %NEXT_PC, align 4
  %863 = load i32, ptr %EDI, align 4
  %864 = load i32, ptr %DSBASE, align 4
  %865 = add i32 %863, 152
  %866 = add i32 %865, %864
  %867 = load ptr, ptr %MEMORY, align 4
  %868 = load float, ptr %XMM0, align 1
  %869 = call noundef ptr @__remill_write_memory_f32(ptr noundef %867, i32 noundef %866, float noundef %868) #3
  store ptr %869, ptr %MEMORY, align 4
  br label %870

870:                                              ; preds = %860
  %871 = load i32, ptr %NEXT_PC, align 4
  store i32 %871, ptr %PC, align 4
  %872 = add i32 %871, 8
  store i32 %872, ptr %NEXT_PC, align 4
  %873 = load i32, ptr %DSBASE, align 4
  %874 = add i32 12975756, %873
  %875 = load ptr, ptr %MEMORY, align 4
  %876 = call float @__remill_read_memory_f32(ptr noundef %875, i32 noundef %874) #3
  store float %876, ptr %XMM0, align 1
  %877 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %877, align 1
  %878 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %878, align 1
  %879 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %879, align 1
  store ptr %875, ptr %MEMORY, align 4
  br label %880

880:                                              ; preds = %870
  %881 = load i32, ptr %NEXT_PC, align 4
  store i32 %881, ptr %PC, align 4
  %882 = add i32 %881, 8
  store i32 %882, ptr %NEXT_PC, align 4
  %883 = load i32, ptr %EDI, align 4
  %884 = load i32, ptr %DSBASE, align 4
  %885 = add i32 %883, 156
  %886 = add i32 %885, %884
  %887 = load ptr, ptr %MEMORY, align 4
  %888 = load float, ptr %XMM0, align 1
  %889 = call noundef ptr @__remill_write_memory_f32(ptr noundef %887, i32 noundef %886, float noundef %888) #3
  store ptr %889, ptr %MEMORY, align 4
  br label %890

890:                                              ; preds = %880
  %891 = load i32, ptr %NEXT_PC, align 4
  store i32 %891, ptr %PC, align 4
  %892 = add i32 %891, 8
  store i32 %892, ptr %NEXT_PC, align 4
  %893 = load i32, ptr %DSBASE, align 4
  %894 = add i32 12975760, %893
  %895 = load ptr, ptr %MEMORY, align 4
  %896 = call float @__remill_read_memory_f32(ptr noundef %895, i32 noundef %894) #3
  store float %896, ptr %XMM0, align 1
  %897 = getelementptr inbounds nuw i8, ptr %XMM0, i32 4
  store float 0.000000e+00, ptr %897, align 1
  %898 = getelementptr inbounds nuw i8, ptr %XMM0, i32 8
  store float 0.000000e+00, ptr %898, align 1
  %899 = getelementptr inbounds nuw i8, ptr %XMM0, i32 12
  store float 0.000000e+00, ptr %899, align 1
  store ptr %895, ptr %MEMORY, align 4
  br label %900

900:                                              ; preds = %890
  %901 = load i32, ptr %NEXT_PC, align 4
  store i32 %901, ptr %PC, align 4
  %902 = add i32 %901, 8
  store i32 %902, ptr %NEXT_PC, align 4
  %903 = load i32, ptr %EDI, align 4
  %904 = load i32, ptr %DSBASE, align 4
  %905 = add i32 %903, 160
  %906 = add i32 %905, %904
  %907 = load ptr, ptr %MEMORY, align 4
  %908 = load float, ptr %XMM0, align 1
  %909 = call noundef ptr @__remill_write_memory_f32(ptr noundef %907, i32 noundef %906, float noundef %908) #3
  store ptr %909, ptr %MEMORY, align 4
  br label %910

910:                                              ; preds = %900
  %911 = load i32, ptr %NEXT_PC, align 4
  store i32 %911, ptr %PC, align 4
  %912 = add i32 %911, 10
  store i32 %912, ptr %NEXT_PC, align 4
  %913 = load i32, ptr %EDI, align 4
  %914 = load i32, ptr %DSBASE, align 4
  %915 = add i32 %913, 164
  %916 = add i32 %915, %914
  %917 = load ptr, ptr %MEMORY, align 4
  %918 = call noundef ptr @__remill_write_memory_32(ptr noundef %917, i32 noundef %916, i32 noundef 0) #3
  store ptr %918, ptr %MEMORY, align 4
  br label %919

919:                                              ; preds = %910
  %920 = load i32, ptr %NEXT_PC, align 4
  store i32 %920, ptr %PC, align 4
  %921 = add i32 %920, 10
  store i32 %921, ptr %NEXT_PC, align 4
  %922 = load i32, ptr %EDI, align 4
  %923 = load i32, ptr %DSBASE, align 4
  %924 = add i32 %922, 168
  %925 = add i32 %924, %923
  %926 = load ptr, ptr %MEMORY, align 4
  %927 = call noundef ptr @__remill_write_memory_32(ptr noundef %926, i32 noundef %925, i32 noundef 1065353216) #3
  store ptr %927, ptr %MEMORY, align 4
  br label %928

928:                                              ; preds = %919
  %929 = load i32, ptr %NEXT_PC, align 4
  store i32 %929, ptr %PC, align 4
  %930 = add i32 %929, 10
  store i32 %930, ptr %NEXT_PC, align 4
  %931 = load i32, ptr %EDI, align 4
  %932 = load i32, ptr %DSBASE, align 4
  %933 = add i32 %931, 172
  %934 = add i32 %933, %932
  %935 = load ptr, ptr %MEMORY, align 4
  %936 = call noundef ptr @__remill_write_memory_32(ptr noundef %935, i32 noundef %934, i32 noundef 1065353216) #3
  store ptr %936, ptr %MEMORY, align 4
  br label %937

937:                                              ; preds = %928
  %938 = load i32, ptr %NEXT_PC, align 4
  store i32 %938, ptr %PC, align 4
  %939 = add i32 %938, 10
  store i32 %939, ptr %NEXT_PC, align 4
  %940 = load i32, ptr %EDI, align 4
  %941 = load i32, ptr %DSBASE, align 4
  %942 = add i32 %940, 176
  %943 = add i32 %942, %941
  %944 = load ptr, ptr %MEMORY, align 4
  %945 = call noundef ptr @__remill_write_memory_32(ptr noundef %944, i32 noundef %943, i32 noundef 1065353216) #3
  store ptr %945, ptr %MEMORY, align 4
  br label %946

946:                                              ; preds = %937
  %947 = load i32, ptr %NEXT_PC, align 4
  store i32 %947, ptr %PC, align 4
  %948 = add i32 %947, 10
  store i32 %948, ptr %NEXT_PC, align 4
  %949 = load i32, ptr %EDI, align 4
  %950 = load i32, ptr %DSBASE, align 4
  %951 = add i32 %949, 180
  %952 = add i32 %951, %950
  %953 = load ptr, ptr %MEMORY, align 4
  %954 = call noundef ptr @__remill_write_memory_32(ptr noundef %953, i32 noundef %952, i32 noundef 1065353216) #3
  store ptr %954, ptr %MEMORY, align 4
  br label %955

955:                                              ; preds = %946
  %956 = load i32, ptr %NEXT_PC, align 4
  store i32 %956, ptr %PC, align 4
  %957 = add i32 %956, 10
  store i32 %957, ptr %NEXT_PC, align 4
  %958 = load i32, ptr %EDI, align 4
  %959 = load i32, ptr %DSBASE, align 4
  %960 = add i32 %958, 184
  %961 = add i32 %960, %959
  %962 = load ptr, ptr %MEMORY, align 4
  %963 = call noundef ptr @__remill_write_memory_32(ptr noundef %962, i32 noundef %961, i32 noundef 0) #3
  store ptr %963, ptr %MEMORY, align 4
  br label %964

964:                                              ; preds = %955
  %965 = load i32, ptr %NEXT_PC, align 4
  store i32 %965, ptr %PC, align 4
  %966 = add i32 %965, 10
  store i32 %966, ptr %NEXT_PC, align 4
  %967 = load i32, ptr %EDI, align 4
  %968 = load i32, ptr %DSBASE, align 4
  %969 = add i32 %967, 188
  %970 = add i32 %969, %968
  %971 = load ptr, ptr %MEMORY, align 4
  %972 = call noundef ptr @__remill_write_memory_32(ptr noundef %971, i32 noundef %970, i32 noundef 0) #3
  store ptr %972, ptr %MEMORY, align 4
  br label %973

973:                                              ; preds = %964
  %974 = load i32, ptr %NEXT_PC, align 4
  store i32 %974, ptr %PC, align 4
  %975 = add i32 %974, 10
  store i32 %975, ptr %NEXT_PC, align 4
  %976 = load i32, ptr %EDI, align 4
  %977 = load i32, ptr %DSBASE, align 4
  %978 = add i32 %976, 192
  %979 = add i32 %978, %977
  %980 = load ptr, ptr %MEMORY, align 4
  %981 = call noundef ptr @__remill_write_memory_32(ptr noundef %980, i32 noundef %979, i32 noundef 0) #3
  store ptr %981, ptr %MEMORY, align 4
  br label %982

982:                                              ; preds = %973
  %983 = load i32, ptr %NEXT_PC, align 4
  store i32 %983, ptr %PC, align 4
  %984 = add i32 %983, 10
  store i32 %984, ptr %NEXT_PC, align 4
  %985 = load i32, ptr %EDI, align 4
  %986 = load i32, ptr %DSBASE, align 4
  %987 = add i32 %985, 196
  %988 = add i32 %987, %986
  %989 = load ptr, ptr %MEMORY, align 4
  %990 = call noundef ptr @__remill_write_memory_32(ptr noundef %989, i32 noundef %988, i32 noundef 0) #3
  store ptr %990, ptr %MEMORY, align 4
  br label %991

991:                                              ; preds = %982
  %992 = load i32, ptr %NEXT_PC, align 4
  store i32 %992, ptr %PC, align 4
  %993 = add i32 %992, 10
  store i32 %993, ptr %NEXT_PC, align 4
  %994 = load i32, ptr %EDI, align 4
  %995 = load i32, ptr %DSBASE, align 4
  %996 = add i32 %994, 200
  %997 = add i32 %996, %995
  %998 = load ptr, ptr %MEMORY, align 4
  %999 = call noundef ptr @__remill_write_memory_32(ptr noundef %998, i32 noundef %997, i32 noundef 0) #3
  store ptr %999, ptr %MEMORY, align 4
  br label %1000

1000:                                             ; preds = %991
  %1001 = load i32, ptr %NEXT_PC, align 4
  store i32 %1001, ptr %PC, align 4
  %1002 = add i32 %1001, 10
  store i32 %1002, ptr %NEXT_PC, align 4
  %1003 = load i32, ptr %EDI, align 4
  %1004 = load i32, ptr %DSBASE, align 4
  %1005 = add i32 %1003, 204
  %1006 = add i32 %1005, %1004
  %1007 = load ptr, ptr %MEMORY, align 4
  %1008 = call noundef ptr @__remill_write_memory_32(ptr noundef %1007, i32 noundef %1006, i32 noundef 0) #3
  store ptr %1008, ptr %MEMORY, align 4
  br label %1009

1009:                                             ; preds = %1000
  %1010 = load i32, ptr %NEXT_PC, align 4
  store i32 %1010, ptr %PC, align 4
  %1011 = add i32 %1010, 10
  store i32 %1011, ptr %NEXT_PC, align 4
  %1012 = load i32, ptr %EDI, align 4
  %1013 = load i32, ptr %DSBASE, align 4
  %1014 = add i32 %1012, 208
  %1015 = add i32 %1014, %1013
  %1016 = load ptr, ptr %MEMORY, align 4
  %1017 = call noundef ptr @__remill_write_memory_32(ptr noundef %1016, i32 noundef %1015, i32 noundef 0) #3
  store ptr %1017, ptr %MEMORY, align 4
  br label %1018

1018:                                             ; preds = %1009
  %1019 = load i32, ptr %NEXT_PC, align 4
  store i32 %1019, ptr %PC, align 4
  %1020 = add i32 %1019, 10
  store i32 %1020, ptr %NEXT_PC, align 4
  %1021 = load i32, ptr %EDI, align 4
  %1022 = load i32, ptr %DSBASE, align 4
  %1023 = add i32 %1021, 228
  %1024 = add i32 %1023, %1022
  %1025 = load ptr, ptr %MEMORY, align 4
  %1026 = call noundef ptr @__remill_write_memory_32(ptr noundef %1025, i32 noundef %1024, i32 noundef 0) #3
  store ptr %1026, ptr %MEMORY, align 4
  br label %1027

1027:                                             ; preds = %1018
  %1028 = load i32, ptr %NEXT_PC, align 4
  store i32 %1028, ptr %PC, align 4
  %1029 = add i32 %1028, 10
  store i32 %1029, ptr %NEXT_PC, align 4
  %1030 = load i32, ptr %EDI, align 4
  %1031 = load i32, ptr %DSBASE, align 4
  %1032 = add i32 %1030, 232
  %1033 = add i32 %1032, %1031
  %1034 = load ptr, ptr %MEMORY, align 4
  %1035 = call noundef ptr @__remill_write_memory_32(ptr noundef %1034, i32 noundef %1033, i32 noundef 0) #3
  store ptr %1035, ptr %MEMORY, align 4
  br label %1036

1036:                                             ; preds = %1027
  %1037 = load i32, ptr %NEXT_PC, align 4
  store i32 %1037, ptr %PC, align 4
  %1038 = add i32 %1037, 10
  store i32 %1038, ptr %NEXT_PC, align 4
  %1039 = load i32, ptr %EDI, align 4
  %1040 = load i32, ptr %DSBASE, align 4
  %1041 = add i32 %1039, 236
  %1042 = add i32 %1041, %1040
  %1043 = load ptr, ptr %MEMORY, align 4
  %1044 = call noundef ptr @__remill_write_memory_32(ptr noundef %1043, i32 noundef %1042, i32 noundef 0) #3
  store ptr %1044, ptr %MEMORY, align 4
  br label %1045

1045:                                             ; preds = %1036
  %1046 = load i32, ptr %NEXT_PC, align 4
  store i32 %1046, ptr %PC, align 4
  %1047 = add i32 %1046, 10
  store i32 %1047, ptr %NEXT_PC, align 4
  %1048 = load i32, ptr %EDI, align 4
  %1049 = load i32, ptr %DSBASE, align 4
  %1050 = add i32 %1048, 240
  %1051 = add i32 %1050, %1049
  %1052 = load ptr, ptr %MEMORY, align 4
  %1053 = call noundef ptr @__remill_write_memory_32(ptr noundef %1052, i32 noundef %1051, i32 noundef 0) #3
  store ptr %1053, ptr %MEMORY, align 4
  br label %1054

1054:                                             ; preds = %1045
  %1055 = load i32, ptr %NEXT_PC, align 4
  store i32 %1055, ptr %PC, align 4
  %1056 = add i32 %1055, 10
  store i32 %1056, ptr %NEXT_PC, align 4
  %1057 = load i32, ptr %EDI, align 4
  %1058 = load i32, ptr %DSBASE, align 4
  %1059 = add i32 %1057, 244
  %1060 = add i32 %1059, %1058
  %1061 = load ptr, ptr %MEMORY, align 4
  %1062 = call noundef ptr @__remill_write_memory_32(ptr noundef %1061, i32 noundef %1060, i32 noundef 0) #3
  store ptr %1062, ptr %MEMORY, align 4
  br label %1063

1063:                                             ; preds = %1054
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = add i32 %1064, 10
  store i32 %1065, ptr %NEXT_PC, align 4
  %1066 = load i32, ptr %EDI, align 4
  %1067 = load i32, ptr %DSBASE, align 4
  %1068 = add i32 %1066, 248
  %1069 = add i32 %1068, %1067
  %1070 = load ptr, ptr %MEMORY, align 4
  %1071 = call noundef ptr @__remill_write_memory_32(ptr noundef %1070, i32 noundef %1069, i32 noundef 0) #3
  store ptr %1071, ptr %MEMORY, align 4
  br label %1072

1072:                                             ; preds = %1063
  %1073 = load i32, ptr %NEXT_PC, align 4
  store i32 %1073, ptr %PC, align 4
  %1074 = add i32 %1073, 10
  store i32 %1074, ptr %NEXT_PC, align 4
  %1075 = load i32, ptr %EDI, align 4
  %1076 = load i32, ptr %DSBASE, align 4
  %1077 = add i32 %1075, 252
  %1078 = add i32 %1077, %1076
  %1079 = load ptr, ptr %MEMORY, align 4
  %1080 = call noundef ptr @__remill_write_memory_32(ptr noundef %1079, i32 noundef %1078, i32 noundef 0) #3
  store ptr %1080, ptr %MEMORY, align 4
  br label %1081

1081:                                             ; preds = %1072
  %1082 = load i32, ptr %NEXT_PC, align 4
  store i32 %1082, ptr %PC, align 4
  %1083 = add i32 %1082, 10
  store i32 %1083, ptr %NEXT_PC, align 4
  %1084 = load i32, ptr %EDI, align 4
  %1085 = load i32, ptr %DSBASE, align 4
  %1086 = add i32 %1084, 212
  %1087 = add i32 %1086, %1085
  %1088 = load ptr, ptr %MEMORY, align 4
  %1089 = call noundef ptr @__remill_write_memory_32(ptr noundef %1088, i32 noundef %1087, i32 noundef 1065353216) #3
  store ptr %1089, ptr %MEMORY, align 4
  br label %1090

1090:                                             ; preds = %1081
  %1091 = load i32, ptr %NEXT_PC, align 4
  store i32 %1091, ptr %PC, align 4
  %1092 = add i32 %1091, 10
  store i32 %1092, ptr %NEXT_PC, align 4
  %1093 = load i32, ptr %EDI, align 4
  %1094 = load i32, ptr %DSBASE, align 4
  %1095 = add i32 %1093, 216
  %1096 = add i32 %1095, %1094
  %1097 = load ptr, ptr %MEMORY, align 4
  %1098 = call noundef ptr @__remill_write_memory_32(ptr noundef %1097, i32 noundef %1096, i32 noundef 1065353216) #3
  store ptr %1098, ptr %MEMORY, align 4
  br label %1099

1099:                                             ; preds = %1090
  %1100 = load i32, ptr %NEXT_PC, align 4
  store i32 %1100, ptr %PC, align 4
  %1101 = add i32 %1100, 10
  store i32 %1101, ptr %NEXT_PC, align 4
  %1102 = load i32, ptr %EDI, align 4
  %1103 = load i32, ptr %DSBASE, align 4
  %1104 = add i32 %1102, 220
  %1105 = add i32 %1104, %1103
  %1106 = load ptr, ptr %MEMORY, align 4
  %1107 = call noundef ptr @__remill_write_memory_32(ptr noundef %1106, i32 noundef %1105, i32 noundef 1065353216) #3
  store ptr %1107, ptr %MEMORY, align 4
  br label %1108

1108:                                             ; preds = %1099
  %1109 = load i32, ptr %NEXT_PC, align 4
  store i32 %1109, ptr %PC, align 4
  %1110 = add i32 %1109, 10
  store i32 %1110, ptr %NEXT_PC, align 4
  %1111 = load i32, ptr %EDI, align 4
  %1112 = load i32, ptr %DSBASE, align 4
  %1113 = add i32 %1111, 224
  %1114 = add i32 %1113, %1112
  %1115 = load ptr, ptr %MEMORY, align 4
  %1116 = call noundef ptr @__remill_write_memory_32(ptr noundef %1115, i32 noundef %1114, i32 noundef 0) #3
  store ptr %1116, ptr %MEMORY, align 4
  br label %1117

1117:                                             ; preds = %1108
  %1118 = load i32, ptr %NEXT_PC, align 4
  store i32 %1118, ptr %PC, align 4
  %1119 = add i32 %1118, 9
  store i32 %1119, ptr %NEXT_PC, align 4
  %1120 = load i32, ptr %EDI, align 4
  %1121 = load i32, ptr %DSBASE, align 4
  %1122 = add i32 %1120, 256
  %1123 = add i32 %1122, %1121
  %1124 = load ptr, ptr %MEMORY, align 4
  %1125 = call noundef ptr @__remill_write_memory_16(ptr noundef %1124, i32 noundef %1123, i16 noundef zeroext 0) #3
  store ptr %1125, ptr %MEMORY, align 4
  br label %1126

1126:                                             ; preds = %1117
  %1127 = load i32, ptr %NEXT_PC, align 4
  store i32 %1127, ptr %PC, align 4
  %1128 = add i32 %1127, 10
  store i32 %1128, ptr %NEXT_PC, align 4
  %1129 = load i32, ptr %EDI, align 4
  %1130 = load i32, ptr %DSBASE, align 4
  %1131 = add i32 %1129, 260
  %1132 = add i32 %1131, %1130
  %1133 = load ptr, ptr %MEMORY, align 4
  %1134 = call noundef ptr @__remill_write_memory_32(ptr noundef %1133, i32 noundef %1132, i32 noundef 1065353216) #3
  store ptr %1134, ptr %MEMORY, align 4
  br label %1135

1135:                                             ; preds = %1126
  %1136 = load i32, ptr %NEXT_PC, align 4
  store i32 %1136, ptr %PC, align 4
  %1137 = add i32 %1136, 9
  store i32 %1137, ptr %NEXT_PC, align 4
  %1138 = load i32, ptr %EDI, align 4
  %1139 = load i32, ptr %DSBASE, align 4
  %1140 = add i32 %1138, 264
  %1141 = add i32 %1140, %1139
  %1142 = load ptr, ptr %MEMORY, align 4
  %1143 = call noundef ptr @__remill_write_memory_16(ptr noundef %1142, i32 noundef %1141, i16 noundef zeroext 0) #3
  store ptr %1143, ptr %MEMORY, align 4
  br label %1144

1144:                                             ; preds = %1135
  %1145 = load i32, ptr %NEXT_PC, align 4
  store i32 %1145, ptr %PC, align 4
  %1146 = add i32 %1145, 4
  store i32 %1146, ptr %NEXT_PC, align 4
  %1147 = load i32, ptr %EDI, align 4
  %1148 = load i32, ptr %DSBASE, align 4
  %1149 = add i32 %1147, 112
  %1150 = add i32 %1149, %1148
  %1151 = load ptr, ptr %MEMORY, align 4
  %1152 = call noundef ptr @__remill_write_memory_8(ptr noundef %1151, i32 noundef %1150, i8 noundef zeroext 0) #3
  store ptr %1152, ptr %MEMORY, align 4
  br label %1153

1153:                                             ; preds = %1144
  %1154 = load i32, ptr %NEXT_PC, align 4
  store i32 %1154, ptr %PC, align 4
  %1155 = add i32 %1154, 10
  store i32 %1155, ptr %NEXT_PC, align 4
  %1156 = load i32, ptr %EDI, align 4
  %1157 = load i32, ptr %DSBASE, align 4
  %1158 = add i32 %1156, 268
  %1159 = add i32 %1158, %1157
  %1160 = load ptr, ptr %MEMORY, align 4
  %1161 = call noundef ptr @__remill_write_memory_32(ptr noundef %1160, i32 noundef %1159, i32 noundef -1) #3
  store ptr %1161, ptr %MEMORY, align 4
  br label %1162

1162:                                             ; preds = %1153
  %1163 = load i32, ptr %NEXT_PC, align 4
  store i32 %1163, ptr %PC, align 4
  %1164 = add i32 %1163, 10
  store i32 %1164, ptr %NEXT_PC, align 4
  %1165 = load i32, ptr %EDI, align 4
  %1166 = load i32, ptr %DSBASE, align 4
  %1167 = add i32 %1165, 272
  %1168 = add i32 %1167, %1166
  %1169 = load ptr, ptr %MEMORY, align 4
  %1170 = call noundef ptr @__remill_write_memory_32(ptr noundef %1169, i32 noundef %1168, i32 noundef 0) #3
  store ptr %1170, ptr %MEMORY, align 4
  br label %1171

1171:                                             ; preds = %1162
  %1172 = load i32, ptr %NEXT_PC, align 4
  store i32 %1172, ptr %PC, align 4
  %1173 = add i32 %1172, 3
  store i32 %1173, ptr %NEXT_PC, align 4
  %1174 = load i32, ptr %EBP, align 4
  %1175 = load i32, ptr %SSBASE, align 4
  %1176 = sub i32 %1174, 12
  %1177 = add i32 %1176, %1175
  %1178 = load ptr, ptr %MEMORY, align 4
  %1179 = call noundef i32 @__remill_read_memory_32(ptr noundef %1178, i32 noundef %1177) #3
  store i32 %1179, ptr %ECX, align 4
  store ptr %1178, ptr %MEMORY, align 4
  br label %1180

1180:                                             ; preds = %1171
  %1181 = load i32, ptr %NEXT_PC, align 4
  store i32 %1181, ptr %PC, align 4
  %1182 = add i32 %1181, 7
  store i32 %1182, ptr %NEXT_PC, align 4
  %1183 = load i32, ptr %FSBASE, align 4
  %1184 = add i32 0, %1183
  %1185 = load i32, ptr %ECX, align 4
  %1186 = load ptr, ptr %MEMORY, align 4
  %1187 = call noundef ptr @__remill_write_memory_32(ptr noundef %1186, i32 noundef %1184, i32 noundef %1185) #3
  store ptr %1187, ptr %MEMORY, align 4
  br label %1188

1188:                                             ; preds = %1180
  %1189 = load i32, ptr %NEXT_PC, align 4
  store i32 %1189, ptr %PC, align 4
  %1190 = add i32 %1189, 1
  store i32 %1190, ptr %NEXT_PC, align 4
  %1191 = load ptr, ptr %MEMORY, align 4
  %1192 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1193 = load i32, ptr %1192, align 8
  %1194 = add i32 %1193, 4
  store i32 %1194, ptr %1192, align 8
  %1195 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1196 = load i32, ptr %1195, align 8
  %1197 = add i32 %1196, %1193
  %1198 = call noundef i32 @__remill_read_memory_32(ptr noundef %1191, i32 noundef %1197) #3
  store i32 %1198, ptr %ECX, align 4
  store ptr %1191, ptr %MEMORY, align 4
  br label %1199

1199:                                             ; preds = %1188
  %1200 = load i32, ptr %NEXT_PC, align 4
  store i32 %1200, ptr %PC, align 4
  %1201 = add i32 %1200, 1
  store i32 %1201, ptr %NEXT_PC, align 4
  %1202 = load ptr, ptr %MEMORY, align 4
  %1203 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1204 = load i32, ptr %1203, align 8
  %1205 = add i32 %1204, 4
  store i32 %1205, ptr %1203, align 8
  %1206 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1207 = load i32, ptr %1206, align 8
  %1208 = add i32 %1207, %1204
  %1209 = call noundef i32 @__remill_read_memory_32(ptr noundef %1202, i32 noundef %1208) #3
  store i32 %1209, ptr %EDI, align 4
  store ptr %1202, ptr %MEMORY, align 4
  br label %1210

1210:                                             ; preds = %1199
  %1211 = load i32, ptr %NEXT_PC, align 4
  store i32 %1211, ptr %PC, align 4
  %1212 = add i32 %1211, 1
  store i32 %1212, ptr %NEXT_PC, align 4
  %1213 = load ptr, ptr %MEMORY, align 4
  %1214 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1215 = load i32, ptr %1214, align 8
  %1216 = add i32 %1215, 4
  store i32 %1216, ptr %1214, align 8
  %1217 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1218 = load i32, ptr %1217, align 8
  %1219 = add i32 %1218, %1215
  %1220 = call noundef i32 @__remill_read_memory_32(ptr noundef %1213, i32 noundef %1219) #3
  store i32 %1220, ptr %ESI, align 4
  store ptr %1213, ptr %MEMORY, align 4
  br label %1221

1221:                                             ; preds = %1210
  %1222 = load i32, ptr %NEXT_PC, align 4
  store i32 %1222, ptr %PC, align 4
  %1223 = add i32 %1222, 2
  store i32 %1223, ptr %NEXT_PC, align 4
  %1224 = load i32, ptr %EBP, align 4
  %1225 = load ptr, ptr %MEMORY, align 4
  store i32 %1224, ptr %ESP, align 4
  store ptr %1225, ptr %MEMORY, align 4
  br label %1226

1226:                                             ; preds = %1221
  %1227 = load i32, ptr %NEXT_PC, align 4
  store i32 %1227, ptr %PC, align 4
  %1228 = add i32 %1227, 1
  store i32 %1228, ptr %NEXT_PC, align 4
  %1229 = load ptr, ptr %MEMORY, align 4
  %1230 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1231 = load i32, ptr %1230, align 8
  %1232 = add i32 %1231, 4
  store i32 %1232, ptr %1230, align 8
  %1233 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1234 = load i32, ptr %1233, align 8
  %1235 = add i32 %1234, %1231
  %1236 = call noundef i32 @__remill_read_memory_32(ptr noundef %1229, i32 noundef %1235) #3
  store i32 %1236, ptr %EBP, align 4
  store ptr %1229, ptr %MEMORY, align 4
  br label %1237

1237:                                             ; preds = %1226
  %1238 = load i32, ptr %NEXT_PC, align 4
  store i32 %1238, ptr %PC, align 4
  %1239 = add i32 %1238, 1
  store i32 %1239, ptr %NEXT_PC, align 4
  %1240 = load ptr, ptr %MEMORY, align 4
  %1241 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1242 = load i32, ptr %1241, align 8
  %1243 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1244 = load i32, ptr %1243, align 8
  %1245 = add i32 %1244, %1242
  %1246 = call noundef i32 @__remill_read_memory_32(ptr noundef %1240, i32 noundef %1245) #3
  %1247 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1246, ptr %1247, align 8
  store i32 %1246, ptr %NEXT_PC, align 4
  %1248 = load i32, ptr %1241, align 8
  %1249 = add i32 %1248, 4
  store i32 %1249, ptr %1241, align 8
  store ptr %1240, ptr %MEMORY, align 4
  %1250 = load i32, ptr %NEXT_PC, align 4
  store i32 %1250, ptr %PC, align 4
  %1251 = load ptr, ptr %MEMORY, align 4
  %1252 = load i32, ptr %PC, align 4
  %1253 = tail call ptr @__remill_function_return(ptr %state, i32 %1252, ptr %1251)
  ret ptr %1253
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
declare dso_local zeroext i1 @__remill_compare_eq(i1 noundef zeroext) #0

declare ptr @sub_40f430(ptr noalias, i32, ptr noalias)

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

declare ptr @sub_409ae0(ptr noalias, i32, ptr noalias)

declare ptr @sub_b1050b(ptr noalias, i32, ptr noalias)

declare ptr @sub_b10620(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local float @__remill_read_memory_f32(ptr noundef, i32 noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_f32(ptr noundef, i32 noundef, float noundef) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_16(ptr noundef, i32 noundef, i16 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
