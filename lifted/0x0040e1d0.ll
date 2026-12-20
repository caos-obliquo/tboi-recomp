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

define ptr @sub_40e1d0(ptr noalias %state, i32 %program_counter, ptr noalias %memory) {
  %EDX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 7, i32 0, i32 0
  %EAX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 1, i32 0, i32 0
  %DSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 9, i32 0, i32 0
  %SSBASE = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 5, i32 1, i32 0, i32 0
  %EDI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 11, i32 0, i32 0
  %ESI = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 9, i32 0, i32 0
  %EBX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 3, i32 0, i32 0
  %ECX = getelementptr inbounds %struct.State, ptr %state, i32 0, i32 0, i32 6, i32 5, i32 0, i32 0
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
  %20 = add i32 %19, 1
  store i32 %20, ptr %NEXT_PC, align 4
  %21 = load i32, ptr %ECX, align 4
  %22 = load ptr, ptr %MEMORY, align 4
  %23 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %24 = load i32, ptr %23, align 8
  %25 = add i32 %24, -4
  %26 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %27 = load i32, ptr %26, align 8
  %28 = add i32 %25, %27
  %29 = call noundef ptr @__remill_write_memory_32(ptr noundef %22, i32 noundef %28, i32 noundef %21) #3
  store i32 %25, ptr %23, align 8
  store ptr %29, ptr %MEMORY, align 4
  br label %30

30:                                               ; preds = %18
  %31 = load i32, ptr %NEXT_PC, align 4
  store i32 %31, ptr %PC, align 4
  %32 = add i32 %31, 1
  store i32 %32, ptr %NEXT_PC, align 4
  %33 = load i32, ptr %EBX, align 4
  %34 = load ptr, ptr %MEMORY, align 4
  %35 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %36 = load i32, ptr %35, align 8
  %37 = add i32 %36, -4
  %38 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %39 = load i32, ptr %38, align 8
  %40 = add i32 %37, %39
  %41 = call noundef ptr @__remill_write_memory_32(ptr noundef %34, i32 noundef %40, i32 noundef %33) #3
  store i32 %37, ptr %35, align 8
  store ptr %41, ptr %MEMORY, align 4
  br label %42

42:                                               ; preds = %30
  %43 = load i32, ptr %NEXT_PC, align 4
  store i32 %43, ptr %PC, align 4
  %44 = add i32 %43, 1
  store i32 %44, ptr %NEXT_PC, align 4
  %45 = load i32, ptr %ESI, align 4
  %46 = load ptr, ptr %MEMORY, align 4
  %47 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %48 = load i32, ptr %47, align 8
  %49 = add i32 %48, -4
  %50 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %51 = load i32, ptr %50, align 8
  %52 = add i32 %49, %51
  %53 = call noundef ptr @__remill_write_memory_32(ptr noundef %46, i32 noundef %52, i32 noundef %45) #3
  store i32 %49, ptr %47, align 8
  store ptr %53, ptr %MEMORY, align 4
  br label %54

54:                                               ; preds = %42
  %55 = load i32, ptr %NEXT_PC, align 4
  store i32 %55, ptr %PC, align 4
  %56 = add i32 %55, 2
  store i32 %56, ptr %NEXT_PC, align 4
  %57 = load i32, ptr %ECX, align 4
  %58 = load ptr, ptr %MEMORY, align 4
  store i32 %57, ptr %ESI, align 4
  store ptr %58, ptr %MEMORY, align 4
  br label %59

59:                                               ; preds = %54
  %60 = load i32, ptr %NEXT_PC, align 4
  store i32 %60, ptr %PC, align 4
  %61 = add i32 %60, 1
  store i32 %61, ptr %NEXT_PC, align 4
  %62 = load i32, ptr %EDI, align 4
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
  %73 = add i32 %72, 3
  store i32 %73, ptr %NEXT_PC, align 4
  %74 = load i32, ptr %EBP, align 4
  %75 = load i32, ptr %SSBASE, align 4
  %76 = add i32 %74, 12
  %77 = add i32 %76, %75
  %78 = load ptr, ptr %MEMORY, align 4
  %79 = call noundef i32 @__remill_read_memory_32(ptr noundef %78, i32 noundef %77) #3
  store i32 %79, ptr %EDI, align 4
  store ptr %78, ptr %MEMORY, align 4
  br label %80

80:                                               ; preds = %71
  %81 = load i32, ptr %NEXT_PC, align 4
  store i32 %81, ptr %PC, align 4
  %82 = add i32 %81, 3
  store i32 %82, ptr %NEXT_PC, align 4
  %83 = load i32, ptr %ESI, align 4
  %84 = load i32, ptr %DSBASE, align 4
  %85 = add i32 %83, 20
  %86 = add i32 %85, %84
  %87 = load ptr, ptr %MEMORY, align 4
  %88 = call noundef i32 @__remill_read_memory_32(ptr noundef %87, i32 noundef %86) #3
  store i32 %88, ptr %ECX, align 4
  store ptr %87, ptr %MEMORY, align 4
  br label %89

89:                                               ; preds = %80
  %90 = load i32, ptr %NEXT_PC, align 4
  store i32 %90, ptr %PC, align 4
  %91 = add i32 %90, 3
  store i32 %91, ptr %NEXT_PC, align 4
  %92 = load i32, ptr %EBP, align 4
  %93 = load i32, ptr %SSBASE, align 4
  %94 = sub i32 %92, 4
  %95 = add i32 %94, %93
  %96 = load i32, ptr %ECX, align 4
  %97 = load ptr, ptr %MEMORY, align 4
  %98 = call noundef ptr @__remill_write_memory_32(ptr noundef %97, i32 noundef %95, i32 noundef %96) #3
  store ptr %98, ptr %MEMORY, align 4
  br label %99

99:                                               ; preds = %89
  %100 = load i32, ptr %NEXT_PC, align 4
  store i32 %100, ptr %PC, align 4
  %101 = add i32 %100, 2
  store i32 %101, ptr %NEXT_PC, align 4
  %102 = load i32, ptr %EDI, align 4
  %103 = load i32, ptr %ECX, align 4
  %104 = load ptr, ptr %MEMORY, align 4
  %105 = sub i32 %102, %103
  %106 = icmp ult i32 %102, %103
  %107 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %106, i32 noundef %102, i32 noundef %103, i32 noundef %105) #3
  %108 = zext i1 %107 to i8
  %109 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %108, ptr %109, align 1
  %110 = trunc i32 %105 to i8
  %111 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %110)
  %112 = and i8 %111, 1
  %113 = xor i8 %112, 1
  %114 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %113, ptr %114, align 1
  %115 = xor i32 %105, %102
  %116 = xor i32 %115, %103
  %117 = trunc i32 %116 to i8
  %118 = lshr i8 %117, 4
  %119 = and i8 %118, 1
  %120 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %119, ptr %120, align 1
  %121 = icmp eq i32 %102, %103
  %122 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %121, i32 noundef %102, i32 noundef %103, i32 noundef %105) #3
  %123 = zext i1 %122 to i8
  %124 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %123, ptr %124, align 1
  %125 = icmp slt i32 %105, 0
  %126 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %125, i32 noundef %102, i32 noundef %103, i32 noundef %105) #3
  %127 = zext i1 %126 to i8
  %128 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %127, ptr %128, align 1
  %129 = xor i32 %103, %102
  %130 = lshr i32 %129, 31
  %131 = lshr i32 %115, 31
  %132 = add nuw nsw i32 %131, %130
  %133 = icmp eq i32 %132, 2
  %134 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %133, i32 noundef %102, i32 noundef %103, i32 noundef %105) #3
  %135 = zext i1 %134 to i8
  %136 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %135, ptr %136, align 1
  store ptr %104, ptr %MEMORY, align 4
  br label %137

137:                                              ; preds = %99
  %138 = load i32, ptr %NEXT_PC, align 4
  store i32 %138, ptr %PC, align 4
  %139 = add i32 %138, 2
  store i32 %139, ptr %NEXT_PC, align 4
  %140 = load i32, ptr %NEXT_PC, align 4
  %141 = add i32 %140, 40
  %142 = load i32, ptr %NEXT_PC, align 4
  %143 = load ptr, ptr %MEMORY, align 4
  %144 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %145 = load i8, ptr %144, align 1
  %146 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %147 = load i8, ptr %146, align 1
  %148 = or i8 %147, %145
  %149 = icmp eq i8 %148, 0
  %150 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %149) #4
  %151 = zext i1 %150 to i8
  store i8 %151, ptr %BRANCH_TAKEN, align 1
  %152 = select i1 %150, i32 %141, i32 %142
  store i32 %152, ptr %NEXT_PC, align 4
  store ptr %143, ptr %MEMORY, align 4
  %153 = load i8, ptr %BRANCH_TAKEN, align 1
  %154 = icmp eq i8 %153, 1
  br i1 %154, label %155, label %192

155:                                              ; preds = %137
  %156 = load i32, ptr %NEXT_PC, align 4
  store i32 %156, ptr %PC, align 4
  %157 = add i32 %156, 6
  store i32 %157, ptr %NEXT_PC, align 4
  %158 = load i32, ptr %EDI, align 4
  %159 = load ptr, ptr %MEMORY, align 4
  %160 = sub i32 %158, 2147483647
  %161 = icmp ult i32 %158, 2147483647
  %162 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %161, i32 noundef %158, i32 noundef 2147483647, i32 noundef %160) #3
  %163 = zext i1 %162 to i8
  %164 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %163, ptr %164, align 1
  %165 = trunc i32 %160 to i8
  %166 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %165)
  %167 = and i8 %166, 1
  %168 = xor i8 %167, 1
  %169 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %168, ptr %169, align 1
  %170 = xor i32 %160, %158
  %171 = xor i32 %170, 2147483647
  %172 = trunc i32 %171 to i8
  %173 = lshr i8 %172, 4
  %174 = and i8 %173, 1
  %175 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %174, ptr %175, align 1
  %176 = icmp eq i32 %158, 2147483647
  %177 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %176, i32 noundef %158, i32 noundef 2147483647, i32 noundef %160) #3
  %178 = zext i1 %177 to i8
  %179 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %178, ptr %179, align 1
  %180 = icmp slt i32 %160, 0
  %181 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %180, i32 noundef %158, i32 noundef 2147483647, i32 noundef %160) #3
  %182 = zext i1 %181 to i8
  %183 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %182, ptr %183, align 1
  %184 = xor i32 2147483647, %158
  %185 = lshr i32 %184, 31
  %186 = lshr i32 %170, 31
  %187 = add nuw nsw i32 %186, %185
  %188 = icmp eq i32 %187, 2
  %189 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %188, i32 noundef %158, i32 noundef 2147483647, i32 noundef %160) #3
  %190 = zext i1 %189 to i8
  %191 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %190, ptr %191, align 1
  store ptr %159, ptr %MEMORY, align 4
  br label %445

192:                                              ; preds = %137
  %193 = load i32, ptr %NEXT_PC, align 4
  store i32 %193, ptr %PC, align 4
  %194 = add i32 %193, 2
  store i32 %194, ptr %NEXT_PC, align 4
  %195 = load i32, ptr %ESI, align 4
  %196 = load ptr, ptr %MEMORY, align 4
  store i32 %195, ptr %EBX, align 4
  store ptr %196, ptr %MEMORY, align 4
  br label %197

197:                                              ; preds = %192
  %198 = load i32, ptr %NEXT_PC, align 4
  store i32 %198, ptr %PC, align 4
  %199 = add i32 %198, 3
  store i32 %199, ptr %NEXT_PC, align 4
  %200 = load i32, ptr %ECX, align 4
  %201 = load ptr, ptr %MEMORY, align 4
  %202 = sub i32 %200, 16
  %203 = icmp ult i32 %200, 16
  %204 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %203, i32 noundef %200, i32 noundef 16, i32 noundef %202) #3
  %205 = zext i1 %204 to i8
  %206 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %205, ptr %206, align 1
  %207 = trunc i32 %202 to i8
  %208 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %207)
  %209 = and i8 %208, 1
  %210 = xor i8 %209, 1
  %211 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %210, ptr %211, align 1
  %212 = xor i32 %202, %200
  %213 = xor i32 %212, 16
  %214 = trunc i32 %213 to i8
  %215 = lshr i8 %214, 4
  %216 = and i8 %215, 1
  %217 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %216, ptr %217, align 1
  %218 = icmp eq i32 %200, 16
  %219 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %218, i32 noundef %200, i32 noundef 16, i32 noundef %202) #3
  %220 = zext i1 %219 to i8
  %221 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %220, ptr %221, align 1
  %222 = icmp slt i32 %202, 0
  %223 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %222, i32 noundef %200, i32 noundef 16, i32 noundef %202) #3
  %224 = zext i1 %223 to i8
  %225 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %224, ptr %225, align 1
  %226 = xor i32 16, %200
  %227 = lshr i32 %226, 31
  %228 = lshr i32 %212, 31
  %229 = add nuw nsw i32 %228, %227
  %230 = icmp eq i32 %229, 2
  %231 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %230, i32 noundef %200, i32 noundef 16, i32 noundef %202) #3
  %232 = zext i1 %231 to i8
  %233 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %232, ptr %233, align 1
  store ptr %201, ptr %MEMORY, align 4
  br label %234

234:                                              ; preds = %197
  %235 = load i32, ptr %NEXT_PC, align 4
  store i32 %235, ptr %PC, align 4
  %236 = add i32 %235, 2
  store i32 %236, ptr %NEXT_PC, align 4
  %237 = load i32, ptr %NEXT_PC, align 4
  %238 = add i32 %237, 2
  %239 = load i32, ptr %NEXT_PC, align 4
  %240 = load ptr, ptr %MEMORY, align 4
  %241 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %242 = load i8, ptr %241, align 1
  %243 = icmp ne i8 %242, 0
  %244 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %243) #4
  %245 = zext i1 %244 to i8
  store i8 %245, ptr %BRANCH_TAKEN, align 1
  %246 = select i1 %244, i32 %238, i32 %239
  store i32 %246, ptr %NEXT_PC, align 4
  store ptr %240, ptr %MEMORY, align 4
  %247 = load i8, ptr %BRANCH_TAKEN, align 1
  %248 = icmp eq i8 %247, 1
  br i1 %248, label %249, label %261

249:                                              ; preds = %261, %234
  %250 = load i32, ptr %NEXT_PC, align 4
  store i32 %250, ptr %PC, align 4
  %251 = add i32 %250, 1
  store i32 %251, ptr %NEXT_PC, align 4
  %252 = load i32, ptr %EDI, align 4
  %253 = load ptr, ptr %MEMORY, align 4
  %254 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %255 = load i32, ptr %254, align 8
  %256 = add i32 %255, -4
  %257 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %258 = load i32, ptr %257, align 8
  %259 = add i32 %256, %258
  %260 = call noundef ptr @__remill_write_memory_32(ptr noundef %253, i32 noundef %259, i32 noundef %252) #3
  store i32 %256, ptr %254, align 8
  store ptr %260, ptr %MEMORY, align 4
  br label %269

261:                                              ; preds = %234
  %262 = load i32, ptr %NEXT_PC, align 4
  store i32 %262, ptr %PC, align 4
  %263 = add i32 %262, 2
  store i32 %263, ptr %NEXT_PC, align 4
  %264 = load i32, ptr %ESI, align 4
  %265 = load i32, ptr %DSBASE, align 4
  %266 = add i32 %264, %265
  %267 = load ptr, ptr %MEMORY, align 4
  %268 = call noundef i32 @__remill_read_memory_32(ptr noundef %267, i32 noundef %266) #3
  store i32 %268, ptr %EBX, align 4
  store ptr %267, ptr %MEMORY, align 4
  br label %249

269:                                              ; preds = %249
  %270 = load i32, ptr %NEXT_PC, align 4
  store i32 %270, ptr %PC, align 4
  %271 = add i32 %270, 3
  store i32 %271, ptr %NEXT_PC, align 4
  %272 = load i32, ptr %EBP, align 4
  %273 = load i32, ptr %SSBASE, align 4
  %274 = add i32 %272, 8
  %275 = add i32 %274, %273
  %276 = load ptr, ptr %MEMORY, align 4
  %277 = call noundef i32 @__remill_read_memory_32(ptr noundef %276, i32 noundef %275) #3
  %278 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %279 = load i32, ptr %278, align 8
  %280 = add i32 %279, -4
  %281 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %282 = load i32, ptr %281, align 8
  %283 = add i32 %280, %282
  %284 = call noundef ptr @__remill_write_memory_32(ptr noundef %276, i32 noundef %283, i32 noundef %277) #3
  store i32 %280, ptr %278, align 8
  store ptr %284, ptr %MEMORY, align 4
  br label %285

285:                                              ; preds = %269
  %286 = load i32, ptr %NEXT_PC, align 4
  store i32 %286, ptr %PC, align 4
  %287 = add i32 %286, 3
  store i32 %287, ptr %NEXT_PC, align 4
  %288 = load i32, ptr %ESI, align 4
  %289 = load i32, ptr %DSBASE, align 4
  %290 = add i32 %288, 16
  %291 = add i32 %290, %289
  %292 = load i32, ptr %EDI, align 4
  %293 = load ptr, ptr %MEMORY, align 4
  %294 = call noundef ptr @__remill_write_memory_32(ptr noundef %293, i32 noundef %291, i32 noundef %292) #3
  store ptr %294, ptr %MEMORY, align 4
  br label %295

295:                                              ; preds = %285
  %296 = load i32, ptr %NEXT_PC, align 4
  store i32 %296, ptr %PC, align 4
  %297 = add i32 %296, 1
  store i32 %297, ptr %NEXT_PC, align 4
  %298 = load i32, ptr %EBX, align 4
  %299 = load ptr, ptr %MEMORY, align 4
  %300 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %301 = load i32, ptr %300, align 8
  %302 = add i32 %301, -4
  %303 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %304 = load i32, ptr %303, align 8
  %305 = add i32 %302, %304
  %306 = call noundef ptr @__remill_write_memory_32(ptr noundef %299, i32 noundef %305, i32 noundef %298) #3
  store i32 %302, ptr %300, align 8
  store ptr %306, ptr %MEMORY, align 4
  br label %307

307:                                              ; preds = %295
  %308 = load i32, ptr %NEXT_PC, align 4
  store i32 %308, ptr %PC, align 4
  %309 = add i32 %308, 5
  store i32 %309, ptr %NEXT_PC, align 4
  %310 = load i32, ptr %NEXT_PC, align 4
  %311 = add i32 %310, 7353889
  %312 = load i32, ptr %NEXT_PC, align 4
  %313 = load ptr, ptr %MEMORY, align 4
  %314 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %315 = load i32, ptr %314, align 8
  %316 = add i32 %315, -4
  %317 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %318 = load i32, ptr %317, align 8
  %319 = add i32 %316, %318
  %320 = call noundef ptr @__remill_write_memory_32(ptr noundef %313, i32 noundef %319, i32 noundef %312) #3
  store i32 %316, ptr %314, align 8
  %321 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %311, ptr %321, align 8
  store i32 %311, ptr %NEXT_PC, align 4
  store i32 %312, ptr %RETURN_PC, align 4
  store ptr %320, ptr %MEMORY, align 4
  %322 = load ptr, ptr %MEMORY, align 4
  %323 = load i32, ptr %PC, align 4
  %324 = call ptr @sub_b1181d(ptr %state, i32 %323, ptr %322)
  %325 = load i32, ptr %RETURN_PC, align 4
  store i32 %325, ptr %NEXT_PC, align 4
  br label %326

326:                                              ; preds = %307
  %327 = load i32, ptr %NEXT_PC, align 4
  store i32 %327, ptr %PC, align 4
  %328 = add i32 %327, 3
  store i32 %328, ptr %NEXT_PC, align 4
  %329 = load i32, ptr %ESP, align 4
  %330 = load ptr, ptr %MEMORY, align 4
  %331 = add i32 12, %329
  store i32 %331, ptr %ESP, align 4
  %332 = icmp ult i32 %331, %329
  %333 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %332, i32 noundef %329, i32 noundef 12, i32 noundef %331) #3
  %334 = zext i1 %333 to i8
  %335 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %334, ptr %335, align 1
  %336 = trunc i32 %331 to i8
  %337 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %336)
  %338 = and i8 %337, 1
  %339 = xor i8 %338, 1
  %340 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %339, ptr %340, align 1
  %341 = xor i32 %331, %329
  %342 = xor i32 %341, 12
  %343 = trunc i32 %342 to i8
  %344 = lshr i8 %343, 4
  %345 = and i8 %344, 1
  %346 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %345, ptr %346, align 1
  %347 = icmp eq i32 %331, 0
  %348 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %347, i32 noundef %329, i32 noundef 12, i32 noundef %331) #3
  %349 = zext i1 %348 to i8
  %350 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %349, ptr %350, align 1
  %351 = icmp slt i32 %331, 0
  %352 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %351, i32 noundef %329, i32 noundef 12, i32 noundef %331) #3
  %353 = zext i1 %352 to i8
  %354 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %353, ptr %354, align 1
  %355 = lshr i32 %341, 31
  %356 = xor i32 %331, 12
  %357 = lshr i32 %356, 31
  %358 = add nuw nsw i32 %355, %357
  %359 = icmp eq i32 %358, 2
  %360 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %359, i32 noundef %329, i32 noundef 12, i32 noundef %331) #3
  %361 = zext i1 %360 to i8
  %362 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %361, ptr %362, align 1
  store ptr %330, ptr %MEMORY, align 4
  br label %363

363:                                              ; preds = %326
  %364 = load i32, ptr %NEXT_PC, align 4
  store i32 %364, ptr %PC, align 4
  %365 = add i32 %364, 4
  store i32 %365, ptr %NEXT_PC, align 4
  %366 = load i32, ptr %EBX, align 4
  %367 = load i32, ptr %EDI, align 4
  %368 = load i32, ptr %DSBASE, align 4
  %369 = mul i32 %367, 1
  %370 = add i32 %366, %369
  %371 = add i32 %370, %368
  %372 = load ptr, ptr %MEMORY, align 4
  %373 = call noundef ptr @__remill_write_memory_8(ptr noundef %372, i32 noundef %371, i8 noundef zeroext 0) #3
  store ptr %373, ptr %MEMORY, align 4
  br label %374

374:                                              ; preds = %363
  %375 = load i32, ptr %NEXT_PC, align 4
  store i32 %375, ptr %PC, align 4
  %376 = add i32 %375, 2
  store i32 %376, ptr %NEXT_PC, align 4
  %377 = load i32, ptr %ESI, align 4
  %378 = load ptr, ptr %MEMORY, align 4
  store i32 %377, ptr %EAX, align 4
  store ptr %378, ptr %MEMORY, align 4
  br label %379

379:                                              ; preds = %374
  %380 = load i32, ptr %NEXT_PC, align 4
  store i32 %380, ptr %PC, align 4
  %381 = add i32 %380, 1
  store i32 %381, ptr %NEXT_PC, align 4
  %382 = load ptr, ptr %MEMORY, align 4
  %383 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %384 = load i32, ptr %383, align 8
  %385 = add i32 %384, 4
  store i32 %385, ptr %383, align 8
  %386 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %387 = load i32, ptr %386, align 8
  %388 = add i32 %387, %384
  %389 = call noundef i32 @__remill_read_memory_32(ptr noundef %382, i32 noundef %388) #3
  store i32 %389, ptr %EDI, align 4
  store ptr %382, ptr %MEMORY, align 4
  br label %390

390:                                              ; preds = %379
  %391 = load i32, ptr %NEXT_PC, align 4
  store i32 %391, ptr %PC, align 4
  %392 = add i32 %391, 1
  store i32 %392, ptr %NEXT_PC, align 4
  %393 = load ptr, ptr %MEMORY, align 4
  %394 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %395 = load i32, ptr %394, align 8
  %396 = add i32 %395, 4
  store i32 %396, ptr %394, align 8
  %397 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %398 = load i32, ptr %397, align 8
  %399 = add i32 %398, %395
  %400 = call noundef i32 @__remill_read_memory_32(ptr noundef %393, i32 noundef %399) #3
  store i32 %400, ptr %ESI, align 4
  store ptr %393, ptr %MEMORY, align 4
  br label %401

401:                                              ; preds = %390
  %402 = load i32, ptr %NEXT_PC, align 4
  store i32 %402, ptr %PC, align 4
  %403 = add i32 %402, 1
  store i32 %403, ptr %NEXT_PC, align 4
  %404 = load ptr, ptr %MEMORY, align 4
  %405 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %406 = load i32, ptr %405, align 8
  %407 = add i32 %406, 4
  store i32 %407, ptr %405, align 8
  %408 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %409 = load i32, ptr %408, align 8
  %410 = add i32 %409, %406
  %411 = call noundef i32 @__remill_read_memory_32(ptr noundef %404, i32 noundef %410) #3
  store i32 %411, ptr %EBX, align 4
  store ptr %404, ptr %MEMORY, align 4
  br label %412

412:                                              ; preds = %401
  %413 = load i32, ptr %NEXT_PC, align 4
  store i32 %413, ptr %PC, align 4
  %414 = add i32 %413, 2
  store i32 %414, ptr %NEXT_PC, align 4
  %415 = load i32, ptr %EBP, align 4
  %416 = load ptr, ptr %MEMORY, align 4
  store i32 %415, ptr %ESP, align 4
  store ptr %416, ptr %MEMORY, align 4
  br label %417

417:                                              ; preds = %412
  %418 = load i32, ptr %NEXT_PC, align 4
  store i32 %418, ptr %PC, align 4
  %419 = add i32 %418, 1
  store i32 %419, ptr %NEXT_PC, align 4
  %420 = load ptr, ptr %MEMORY, align 4
  %421 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %422 = load i32, ptr %421, align 8
  %423 = add i32 %422, 4
  store i32 %423, ptr %421, align 8
  %424 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %425 = load i32, ptr %424, align 8
  %426 = add i32 %425, %422
  %427 = call noundef i32 @__remill_read_memory_32(ptr noundef %420, i32 noundef %426) #3
  store i32 %427, ptr %EBP, align 4
  store ptr %420, ptr %MEMORY, align 4
  br label %428

428:                                              ; preds = %417
  %429 = load i32, ptr %NEXT_PC, align 4
  store i32 %429, ptr %PC, align 4
  %430 = add i32 %429, 3
  store i32 %430, ptr %NEXT_PC, align 4
  %431 = load ptr, ptr %MEMORY, align 4
  %432 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %433 = load i32, ptr %432, align 8
  %434 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %435 = load i32, ptr %434, align 8
  %436 = add i32 %435, %433
  %437 = call noundef i32 @__remill_read_memory_32(ptr noundef %431, i32 noundef %436) #3
  %438 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %437, ptr %438, align 8
  store i32 %437, ptr %NEXT_PC, align 4
  %439 = load i32, ptr %432, align 8
  %440 = add i32 12, %439
  store i32 %440, ptr %432, align 8
  store ptr %431, ptr %MEMORY, align 4
  %441 = load i32, ptr %NEXT_PC, align 4
  store i32 %441, ptr %PC, align 4
  %442 = load ptr, ptr %MEMORY, align 4
  %443 = load i32, ptr %PC, align 4
  %444 = tail call ptr @__remill_function_return(ptr %state, i32 %443, ptr %442)
  ret ptr %444

445:                                              ; preds = %155
  %446 = load i32, ptr %NEXT_PC, align 4
  store i32 %446, ptr %PC, align 4
  %447 = add i32 %446, 6
  store i32 %447, ptr %NEXT_PC, align 4
  %448 = load i32, ptr %NEXT_PC, align 4
  %449 = add i32 %448, 155
  %450 = load i32, ptr %NEXT_PC, align 4
  %451 = load ptr, ptr %MEMORY, align 4
  %452 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %453 = load i8, ptr %452, align 1
  %454 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %455 = load i8, ptr %454, align 1
  %456 = or i8 %455, %453
  %457 = icmp eq i8 %456, 0
  %458 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %457) #4
  %459 = zext i1 %458 to i8
  store i8 %459, ptr %BRANCH_TAKEN, align 1
  %460 = select i1 %458, i32 %449, i32 %450
  store i32 %460, ptr %NEXT_PC, align 4
  store ptr %451, ptr %MEMORY, align 4
  %461 = load i8, ptr %BRANCH_TAKEN, align 1
  %462 = icmp eq i8 %461, 1
  br i1 %462, label %463, label %482

463:                                              ; preds = %1427, %445
  %464 = load i32, ptr %NEXT_PC, align 4
  store i32 %464, ptr %PC, align 4
  %465 = add i32 %464, 5
  store i32 %465, ptr %NEXT_PC, align 4
  %466 = load i32, ptr %NEXT_PC, align 4
  %467 = sub i32 %466, 714
  %468 = load i32, ptr %NEXT_PC, align 4
  %469 = load ptr, ptr %MEMORY, align 4
  %470 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %471 = load i32, ptr %470, align 8
  %472 = add i32 %471, -4
  %473 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %474 = load i32, ptr %473, align 8
  %475 = add i32 %472, %474
  %476 = call noundef ptr @__remill_write_memory_32(ptr noundef %469, i32 noundef %475, i32 noundef %468) #3
  store i32 %472, ptr %470, align 8
  %477 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %467, ptr %477, align 8
  store i32 %467, ptr %NEXT_PC, align 4
  store i32 %468, ptr %RETURN_PC, align 4
  store ptr %476, ptr %MEMORY, align 4
  %478 = load ptr, ptr %MEMORY, align 4
  %479 = load i32, ptr %PC, align 4
  %480 = call ptr @sub_40dff0(ptr %state, i32 %479, ptr %478)
  %481 = load i32, ptr %RETURN_PC, align 4
  store i32 %481, ptr %NEXT_PC, align 4
  br label %1429

482:                                              ; preds = %445
  %483 = load i32, ptr %NEXT_PC, align 4
  store i32 %483, ptr %PC, align 4
  %484 = add i32 %483, 2
  store i32 %484, ptr %NEXT_PC, align 4
  %485 = load i32, ptr %EDI, align 4
  %486 = load ptr, ptr %MEMORY, align 4
  store i32 %485, ptr %EBX, align 4
  store ptr %486, ptr %MEMORY, align 4
  br label %487

487:                                              ; preds = %482
  %488 = load i32, ptr %NEXT_PC, align 4
  store i32 %488, ptr %PC, align 4
  %489 = add i32 %488, 3
  store i32 %489, ptr %NEXT_PC, align 4
  %490 = load i32, ptr %EBX, align 4
  %491 = load ptr, ptr %MEMORY, align 4
  %492 = or i32 15, %490
  store i32 %492, ptr %EBX, align 4
  %493 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 0, ptr %493, align 1
  %494 = trunc i32 %492 to i8
  %495 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %494)
  %496 = and i8 %495, 1
  %497 = xor i8 %496, 1
  %498 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %497, ptr %498, align 1
  %499 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext false, i32 noundef %490, i32 noundef 15, i32 noundef %492) #3
  %500 = zext i1 %499 to i8
  %501 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %500, ptr %501, align 1
  %502 = icmp slt i32 %492, 0
  %503 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %502, i32 noundef %490, i32 noundef 15, i32 noundef %492) #3
  %504 = zext i1 %503 to i8
  %505 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %504, ptr %505, align 1
  %506 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 0, ptr %506, align 1
  %507 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 0, ptr %507, align 1
  %508 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %508, ptr %507, align 1
  store ptr %491, ptr %MEMORY, align 4
  br label %509

509:                                              ; preds = %487
  %510 = load i32, ptr %NEXT_PC, align 4
  store i32 %510, ptr %PC, align 4
  %511 = add i32 %510, 6
  store i32 %511, ptr %NEXT_PC, align 4
  %512 = load i32, ptr %EBX, align 4
  %513 = load ptr, ptr %MEMORY, align 4
  %514 = sub i32 %512, 2147483647
  %515 = icmp ult i32 %512, 2147483647
  %516 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %515, i32 noundef %512, i32 noundef 2147483647, i32 noundef %514) #3
  %517 = zext i1 %516 to i8
  %518 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %517, ptr %518, align 1
  %519 = trunc i32 %514 to i8
  %520 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %519)
  %521 = and i8 %520, 1
  %522 = xor i8 %521, 1
  %523 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %522, ptr %523, align 1
  %524 = xor i32 %514, %512
  %525 = xor i32 %524, 2147483647
  %526 = trunc i32 %525 to i8
  %527 = lshr i8 %526, 4
  %528 = and i8 %527, 1
  %529 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %528, ptr %529, align 1
  %530 = icmp eq i32 %512, 2147483647
  %531 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %530, i32 noundef %512, i32 noundef 2147483647, i32 noundef %514) #3
  %532 = zext i1 %531 to i8
  %533 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %532, ptr %533, align 1
  %534 = icmp slt i32 %514, 0
  %535 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %534, i32 noundef %512, i32 noundef 2147483647, i32 noundef %514) #3
  %536 = zext i1 %535 to i8
  %537 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %536, ptr %537, align 1
  %538 = xor i32 2147483647, %512
  %539 = lshr i32 %538, 31
  %540 = lshr i32 %524, 31
  %541 = add nuw nsw i32 %540, %539
  %542 = icmp eq i32 %541, 2
  %543 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %542, i32 noundef %512, i32 noundef 2147483647, i32 noundef %514) #3
  %544 = zext i1 %543 to i8
  %545 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %544, ptr %545, align 1
  store ptr %513, ptr %MEMORY, align 4
  br label %546

546:                                              ; preds = %509
  %547 = load i32, ptr %NEXT_PC, align 4
  store i32 %547, ptr %PC, align 4
  %548 = add i32 %547, 2
  store i32 %548, ptr %NEXT_PC, align 4
  %549 = load i32, ptr %NEXT_PC, align 4
  %550 = add i32 %549, 7
  %551 = load i32, ptr %NEXT_PC, align 4
  %552 = load ptr, ptr %MEMORY, align 4
  %553 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %554 = load i8, ptr %553, align 1
  %555 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %556 = load i8, ptr %555, align 1
  %557 = or i8 %556, %554
  %558 = icmp ne i8 %557, 0
  %559 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %558) #4
  %560 = zext i1 %559 to i8
  store i8 %560, ptr %BRANCH_TAKEN, align 1
  %561 = select i1 %559, i32 %550, i32 %551
  store i32 %561, ptr %NEXT_PC, align 4
  store ptr %552, ptr %MEMORY, align 4
  %562 = load i8, ptr %BRANCH_TAKEN, align 1
  %563 = icmp eq i8 %562, 1
  br i1 %563, label %564, label %569

564:                                              ; preds = %546
  %565 = load i32, ptr %NEXT_PC, align 4
  store i32 %565, ptr %PC, align 4
  %566 = add i32 %565, 2
  store i32 %566, ptr %NEXT_PC, align 4
  %567 = load i32, ptr %ECX, align 4
  %568 = load ptr, ptr %MEMORY, align 4
  store i32 %567, ptr %EDX, align 4
  store ptr %568, ptr %MEMORY, align 4
  br label %586

569:                                              ; preds = %546
  %570 = load i32, ptr %NEXT_PC, align 4
  store i32 %570, ptr %PC, align 4
  %571 = add i32 %570, 5
  store i32 %571, ptr %NEXT_PC, align 4
  %572 = load ptr, ptr %MEMORY, align 4
  store i32 2147483647, ptr %EBX, align 4
  store ptr %572, ptr %MEMORY, align 4
  br label %573

573:                                              ; preds = %569
  %574 = load i32, ptr %NEXT_PC, align 4
  store i32 %574, ptr %PC, align 4
  %575 = add i32 %574, 2
  store i32 %575, ptr %NEXT_PC, align 4
  %576 = load i32, ptr %NEXT_PC, align 4
  %577 = add i32 %576, 30
  %578 = load ptr, ptr %MEMORY, align 4
  %579 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %577, ptr %579, align 8
  store i32 %577, ptr %NEXT_PC, align 4
  store ptr %578, ptr %MEMORY, align 4
  br label %580

580:                                              ; preds = %764, %719, %573
  %581 = load i32, ptr %NEXT_PC, align 4
  store i32 %581, ptr %PC, align 4
  %582 = add i32 %581, 3
  store i32 %582, ptr %NEXT_PC, align 4
  %583 = load i32, ptr %EBX, align 4
  %584 = add i32 %583, 1
  %585 = load ptr, ptr %MEMORY, align 4
  store i32 %584, ptr %ECX, align 4
  store ptr %585, ptr %MEMORY, align 4
  br label %775

586:                                              ; preds = %564
  %587 = load i32, ptr %NEXT_PC, align 4
  store i32 %587, ptr %PC, align 4
  %588 = add i32 %587, 5
  store i32 %588, ptr %NEXT_PC, align 4
  %589 = load ptr, ptr %MEMORY, align 4
  store i32 2147483647, ptr %EAX, align 4
  store ptr %589, ptr %MEMORY, align 4
  br label %590

590:                                              ; preds = %586
  %591 = load i32, ptr %NEXT_PC, align 4
  store i32 %591, ptr %PC, align 4
  %592 = add i32 %591, 2
  store i32 %592, ptr %NEXT_PC, align 4
  %593 = load i32, ptr %EDX, align 4
  %594 = load ptr, ptr %MEMORY, align 4
  %595 = icmp slt i32 %593, 0
  %596 = lshr i32 %593, 1
  store i32 %596, ptr %EDX, align 4
  %597 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %598 = trunc i32 %593 to i8
  %599 = and i8 %598, 1
  store i8 %599, ptr %597, align 1
  %600 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  %601 = trunc i32 %596 to i8
  %602 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %601)
  %603 = and i8 %602, 1
  %604 = xor i8 %603, 1
  store i8 %604, ptr %600, align 1
  %605 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  %606 = call zeroext i8 @__remill_undefined_8() #4
  store i8 %606, ptr %605, align 1
  %607 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %608 = icmp eq i32 %596, 0
  %609 = zext i1 %608 to i8
  store i8 %609, ptr %607, align 1
  %610 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 0, ptr %610, align 1
  %611 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  %612 = zext i1 %595 to i8
  store i8 %612, ptr %611, align 1
  store ptr %594, ptr %MEMORY, align 4
  br label %613

613:                                              ; preds = %590
  %614 = load i32, ptr %NEXT_PC, align 4
  store i32 %614, ptr %PC, align 4
  %615 = add i32 %614, 2
  store i32 %615, ptr %NEXT_PC, align 4
  %616 = load i32, ptr %EAX, align 4
  %617 = load i32, ptr %EDX, align 4
  %618 = load ptr, ptr %MEMORY, align 4
  %619 = sub i32 %616, %617
  store i32 %619, ptr %EAX, align 4
  %620 = icmp ult i32 %616, %617
  %621 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %620, i32 noundef %616, i32 noundef %617, i32 noundef %619) #3
  %622 = zext i1 %621 to i8
  %623 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %622, ptr %623, align 1
  %624 = trunc i32 %619 to i8
  %625 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %624)
  %626 = and i8 %625, 1
  %627 = xor i8 %626, 1
  %628 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %627, ptr %628, align 1
  %629 = xor i32 %619, %616
  %630 = xor i32 %629, %617
  %631 = trunc i32 %630 to i8
  %632 = lshr i8 %631, 4
  %633 = and i8 %632, 1
  %634 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %633, ptr %634, align 1
  %635 = icmp eq i32 %616, %617
  %636 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %635, i32 noundef %616, i32 noundef %617, i32 noundef %619) #3
  %637 = zext i1 %636 to i8
  %638 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %637, ptr %638, align 1
  %639 = icmp slt i32 %619, 0
  %640 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %639, i32 noundef %616, i32 noundef %617, i32 noundef %619) #3
  %641 = zext i1 %640 to i8
  %642 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %641, ptr %642, align 1
  %643 = xor i32 %617, %616
  %644 = lshr i32 %643, 31
  %645 = lshr i32 %629, 31
  %646 = add nuw nsw i32 %645, %644
  %647 = icmp eq i32 %646, 2
  %648 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %647, i32 noundef %616, i32 noundef %617, i32 noundef %619) #3
  %649 = zext i1 %648 to i8
  %650 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %649, ptr %650, align 1
  store ptr %618, ptr %MEMORY, align 4
  br label %651

651:                                              ; preds = %613
  %652 = load i32, ptr %NEXT_PC, align 4
  store i32 %652, ptr %PC, align 4
  %653 = add i32 %652, 2
  store i32 %653, ptr %NEXT_PC, align 4
  %654 = load i32, ptr %ECX, align 4
  %655 = load i32, ptr %EAX, align 4
  %656 = load ptr, ptr %MEMORY, align 4
  %657 = sub i32 %654, %655
  %658 = icmp ult i32 %654, %655
  %659 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %658, i32 noundef %654, i32 noundef %655, i32 noundef %657) #3
  %660 = zext i1 %659 to i8
  %661 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %660, ptr %661, align 1
  %662 = trunc i32 %657 to i8
  %663 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %662)
  %664 = and i8 %663, 1
  %665 = xor i8 %664, 1
  %666 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %665, ptr %666, align 1
  %667 = xor i32 %657, %654
  %668 = xor i32 %667, %655
  %669 = trunc i32 %668 to i8
  %670 = lshr i8 %669, 4
  %671 = and i8 %670, 1
  %672 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %671, ptr %672, align 1
  %673 = icmp eq i32 %654, %655
  %674 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %673, i32 noundef %654, i32 noundef %655, i32 noundef %657) #3
  %675 = zext i1 %674 to i8
  %676 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %675, ptr %676, align 1
  %677 = icmp slt i32 %657, 0
  %678 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %677, i32 noundef %654, i32 noundef %655, i32 noundef %657) #3
  %679 = zext i1 %678 to i8
  %680 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %679, ptr %680, align 1
  %681 = xor i32 %655, %654
  %682 = lshr i32 %681, 31
  %683 = lshr i32 %667, 31
  %684 = add nuw nsw i32 %683, %682
  %685 = icmp eq i32 %684, 2
  %686 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %685, i32 noundef %654, i32 noundef %655, i32 noundef %657) #3
  %687 = zext i1 %686 to i8
  %688 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %687, ptr %688, align 1
  store ptr %656, ptr %MEMORY, align 4
  br label %689

689:                                              ; preds = %651
  %690 = load i32, ptr %NEXT_PC, align 4
  store i32 %690, ptr %PC, align 4
  %691 = add i32 %690, 2
  store i32 %691, ptr %NEXT_PC, align 4
  %692 = load i32, ptr %NEXT_PC, align 4
  %693 = add i32 %692, 7
  %694 = load i32, ptr %NEXT_PC, align 4
  %695 = load ptr, ptr %MEMORY, align 4
  %696 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %697 = load i8, ptr %696, align 1
  %698 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %699 = load i8, ptr %698, align 1
  %700 = or i8 %699, %697
  %701 = icmp ne i8 %700, 0
  %702 = call zeroext i1 @__remill_compare_ule(i1 noundef zeroext %701) #4
  %703 = zext i1 %702 to i8
  store i8 %703, ptr %BRANCH_TAKEN, align 1
  %704 = select i1 %702, i32 %693, i32 %694
  store i32 %704, ptr %NEXT_PC, align 4
  store ptr %695, ptr %MEMORY, align 4
  %705 = load i8, ptr %BRANCH_TAKEN, align 1
  %706 = icmp eq i8 %705, 1
  br i1 %706, label %707, label %715

707:                                              ; preds = %689
  %708 = load i32, ptr %NEXT_PC, align 4
  store i32 %708, ptr %PC, align 4
  %709 = add i32 %708, 3
  store i32 %709, ptr %NEXT_PC, align 4
  %710 = load i32, ptr %EDX, align 4
  %711 = load i32, ptr %ECX, align 4
  %712 = mul i32 %711, 1
  %713 = add i32 %710, %712
  %714 = load ptr, ptr %MEMORY, align 4
  store i32 %713, ptr %EAX, align 4
  store ptr %714, ptr %MEMORY, align 4
  br label %726

715:                                              ; preds = %689
  %716 = load i32, ptr %NEXT_PC, align 4
  store i32 %716, ptr %PC, align 4
  %717 = add i32 %716, 5
  store i32 %717, ptr %NEXT_PC, align 4
  %718 = load ptr, ptr %MEMORY, align 4
  store i32 2147483647, ptr %EBX, align 4
  store ptr %718, ptr %MEMORY, align 4
  br label %719

719:                                              ; preds = %715
  %720 = load i32, ptr %NEXT_PC, align 4
  store i32 %720, ptr %PC, align 4
  %721 = add i32 %720, 2
  store i32 %721, ptr %NEXT_PC, align 4
  %722 = load i32, ptr %NEXT_PC, align 4
  %723 = add i32 %722, 8
  %724 = load ptr, ptr %MEMORY, align 4
  %725 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %723, ptr %725, align 8
  store i32 %723, ptr %NEXT_PC, align 4
  store ptr %724, ptr %MEMORY, align 4
  br label %580

726:                                              ; preds = %707
  %727 = load i32, ptr %NEXT_PC, align 4
  store i32 %727, ptr %PC, align 4
  %728 = add i32 %727, 2
  store i32 %728, ptr %NEXT_PC, align 4
  %729 = load i32, ptr %EBX, align 4
  %730 = load i32, ptr %EAX, align 4
  %731 = load ptr, ptr %MEMORY, align 4
  %732 = sub i32 %729, %730
  %733 = icmp ult i32 %729, %730
  %734 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %733, i32 noundef %729, i32 noundef %730, i32 noundef %732) #3
  %735 = zext i1 %734 to i8
  %736 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %735, ptr %736, align 1
  %737 = trunc i32 %732 to i8
  %738 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %737)
  %739 = and i8 %738, 1
  %740 = xor i8 %739, 1
  %741 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %740, ptr %741, align 1
  %742 = xor i32 %732, %729
  %743 = xor i32 %742, %730
  %744 = trunc i32 %743 to i8
  %745 = lshr i8 %744, 4
  %746 = and i8 %745, 1
  %747 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %746, ptr %747, align 1
  %748 = icmp eq i32 %729, %730
  %749 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %748, i32 noundef %729, i32 noundef %730, i32 noundef %732) #3
  %750 = zext i1 %749 to i8
  %751 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %750, ptr %751, align 1
  %752 = icmp slt i32 %732, 0
  %753 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %752, i32 noundef %729, i32 noundef %730, i32 noundef %732) #3
  %754 = zext i1 %753 to i8
  %755 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %754, ptr %755, align 1
  %756 = xor i32 %730, %729
  %757 = lshr i32 %756, 31
  %758 = lshr i32 %742, 31
  %759 = add nuw nsw i32 %758, %757
  %760 = icmp eq i32 %759, 2
  %761 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %760, i32 noundef %729, i32 noundef %730, i32 noundef %732) #3
  %762 = zext i1 %761 to i8
  %763 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %762, ptr %763, align 1
  store ptr %731, ptr %MEMORY, align 4
  br label %764

764:                                              ; preds = %726
  %765 = load i32, ptr %NEXT_PC, align 4
  store i32 %765, ptr %PC, align 4
  %766 = add i32 %765, 3
  store i32 %766, ptr %NEXT_PC, align 4
  %767 = load i32, ptr %EAX, align 4
  %768 = load ptr, ptr %MEMORY, align 4
  %769 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %770 = load i8, ptr %769, align 1
  %771 = icmp ne i8 %770, 0
  %772 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %771) #4
  %773 = load i32, ptr %EBX, align 4
  %774 = select i1 %772, i32 %767, i32 %773
  store i32 %774, ptr %EBX, align 4
  store ptr %768, ptr %MEMORY, align 4
  br label %580

775:                                              ; preds = %580
  %776 = load i32, ptr %NEXT_PC, align 4
  store i32 %776, ptr %PC, align 4
  %777 = add i32 %776, 5
  store i32 %777, ptr %NEXT_PC, align 4
  %778 = load i32, ptr %NEXT_PC, align 4
  %779 = sub i32 %778, 212
  %780 = load i32, ptr %NEXT_PC, align 4
  %781 = load ptr, ptr %MEMORY, align 4
  %782 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %783 = load i32, ptr %782, align 8
  %784 = add i32 %783, -4
  %785 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %786 = load i32, ptr %785, align 8
  %787 = add i32 %784, %786
  %788 = call noundef ptr @__remill_write_memory_32(ptr noundef %781, i32 noundef %787, i32 noundef %780) #3
  store i32 %784, ptr %782, align 8
  %789 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %779, ptr %789, align 8
  store i32 %779, ptr %NEXT_PC, align 4
  store i32 %780, ptr %RETURN_PC, align 4
  store ptr %788, ptr %MEMORY, align 4
  %790 = load ptr, ptr %MEMORY, align 4
  %791 = load i32, ptr %PC, align 4
  %792 = call ptr @sub_40e180(ptr %state, i32 %791, ptr %790)
  %793 = load i32, ptr %RETURN_PC, align 4
  store i32 %793, ptr %NEXT_PC, align 4
  br label %794

794:                                              ; preds = %775
  %795 = load i32, ptr %NEXT_PC, align 4
  store i32 %795, ptr %PC, align 4
  %796 = add i32 %795, 1
  store i32 %796, ptr %NEXT_PC, align 4
  %797 = load i32, ptr %EDI, align 4
  %798 = load ptr, ptr %MEMORY, align 4
  %799 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %800 = load i32, ptr %799, align 8
  %801 = add i32 %800, -4
  %802 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %803 = load i32, ptr %802, align 8
  %804 = add i32 %801, %803
  %805 = call noundef ptr @__remill_write_memory_32(ptr noundef %798, i32 noundef %804, i32 noundef %797) #3
  store i32 %801, ptr %799, align 8
  store ptr %805, ptr %MEMORY, align 4
  br label %806

806:                                              ; preds = %794
  %807 = load i32, ptr %NEXT_PC, align 4
  store i32 %807, ptr %PC, align 4
  %808 = add i32 %807, 3
  store i32 %808, ptr %NEXT_PC, align 4
  %809 = load i32, ptr %EBP, align 4
  %810 = load i32, ptr %SSBASE, align 4
  %811 = add i32 %809, 8
  %812 = add i32 %811, %810
  %813 = load ptr, ptr %MEMORY, align 4
  %814 = call noundef i32 @__remill_read_memory_32(ptr noundef %813, i32 noundef %812) #3
  %815 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %816 = load i32, ptr %815, align 8
  %817 = add i32 %816, -4
  %818 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %819 = load i32, ptr %818, align 8
  %820 = add i32 %817, %819
  %821 = call noundef ptr @__remill_write_memory_32(ptr noundef %813, i32 noundef %820, i32 noundef %814) #3
  store i32 %817, ptr %815, align 8
  store ptr %821, ptr %MEMORY, align 4
  br label %822

822:                                              ; preds = %806
  %823 = load i32, ptr %NEXT_PC, align 4
  store i32 %823, ptr %PC, align 4
  %824 = add i32 %823, 3
  store i32 %824, ptr %NEXT_PC, align 4
  %825 = load i32, ptr %EBP, align 4
  %826 = load i32, ptr %SSBASE, align 4
  %827 = add i32 %825, 12
  %828 = add i32 %827, %826
  %829 = load i32, ptr %EAX, align 4
  %830 = load ptr, ptr %MEMORY, align 4
  %831 = call noundef ptr @__remill_write_memory_32(ptr noundef %830, i32 noundef %828, i32 noundef %829) #3
  store ptr %831, ptr %MEMORY, align 4
  br label %832

832:                                              ; preds = %822
  %833 = load i32, ptr %NEXT_PC, align 4
  store i32 %833, ptr %PC, align 4
  %834 = add i32 %833, 1
  store i32 %834, ptr %NEXT_PC, align 4
  %835 = load i32, ptr %EAX, align 4
  %836 = load ptr, ptr %MEMORY, align 4
  %837 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %838 = load i32, ptr %837, align 8
  %839 = add i32 %838, -4
  %840 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %841 = load i32, ptr %840, align 8
  %842 = add i32 %839, %841
  %843 = call noundef ptr @__remill_write_memory_32(ptr noundef %836, i32 noundef %842, i32 noundef %835) #3
  store i32 %839, ptr %837, align 8
  store ptr %843, ptr %MEMORY, align 4
  br label %844

844:                                              ; preds = %832
  %845 = load i32, ptr %NEXT_PC, align 4
  store i32 %845, ptr %PC, align 4
  %846 = add i32 %845, 3
  store i32 %846, ptr %NEXT_PC, align 4
  %847 = load i32, ptr %ESI, align 4
  %848 = load i32, ptr %DSBASE, align 4
  %849 = add i32 %847, 16
  %850 = add i32 %849, %848
  %851 = load i32, ptr %EDI, align 4
  %852 = load ptr, ptr %MEMORY, align 4
  %853 = call noundef ptr @__remill_write_memory_32(ptr noundef %852, i32 noundef %850, i32 noundef %851) #3
  store ptr %853, ptr %MEMORY, align 4
  br label %854

854:                                              ; preds = %844
  %855 = load i32, ptr %NEXT_PC, align 4
  store i32 %855, ptr %PC, align 4
  %856 = add i32 %855, 3
  store i32 %856, ptr %NEXT_PC, align 4
  %857 = load i32, ptr %ESI, align 4
  %858 = load i32, ptr %DSBASE, align 4
  %859 = add i32 %857, 20
  %860 = add i32 %859, %858
  %861 = load i32, ptr %EBX, align 4
  %862 = load ptr, ptr %MEMORY, align 4
  %863 = call noundef ptr @__remill_write_memory_32(ptr noundef %862, i32 noundef %860, i32 noundef %861) #3
  store ptr %863, ptr %MEMORY, align 4
  br label %864

864:                                              ; preds = %854
  %865 = load i32, ptr %NEXT_PC, align 4
  store i32 %865, ptr %PC, align 4
  %866 = add i32 %865, 5
  store i32 %866, ptr %NEXT_PC, align 4
  %867 = load i32, ptr %NEXT_PC, align 4
  %868 = add i32 %867, 7352936
  %869 = load i32, ptr %NEXT_PC, align 4
  %870 = load ptr, ptr %MEMORY, align 4
  %871 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %872 = load i32, ptr %871, align 8
  %873 = add i32 %872, -4
  %874 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %875 = load i32, ptr %874, align 8
  %876 = add i32 %873, %875
  %877 = call noundef ptr @__remill_write_memory_32(ptr noundef %870, i32 noundef %876, i32 noundef %869) #3
  store i32 %873, ptr %871, align 8
  %878 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %868, ptr %878, align 8
  store i32 %868, ptr %NEXT_PC, align 4
  store i32 %869, ptr %RETURN_PC, align 4
  store ptr %877, ptr %MEMORY, align 4
  %879 = load ptr, ptr %MEMORY, align 4
  %880 = load i32, ptr %PC, align 4
  %881 = call ptr @sub_b114cf(ptr %state, i32 %880, ptr %879)
  %882 = load i32, ptr %RETURN_PC, align 4
  store i32 %882, ptr %NEXT_PC, align 4
  br label %883

883:                                              ; preds = %864
  %884 = load i32, ptr %NEXT_PC, align 4
  store i32 %884, ptr %PC, align 4
  %885 = add i32 %884, 3
  store i32 %885, ptr %NEXT_PC, align 4
  %886 = load i32, ptr %EBP, align 4
  %887 = load i32, ptr %SSBASE, align 4
  %888 = add i32 %886, 12
  %889 = add i32 %888, %887
  %890 = load ptr, ptr %MEMORY, align 4
  %891 = call noundef i32 @__remill_read_memory_32(ptr noundef %890, i32 noundef %889) #3
  store i32 %891, ptr %EBX, align 4
  store ptr %890, ptr %MEMORY, align 4
  br label %892

892:                                              ; preds = %883
  %893 = load i32, ptr %NEXT_PC, align 4
  store i32 %893, ptr %PC, align 4
  %894 = add i32 %893, 3
  store i32 %894, ptr %NEXT_PC, align 4
  %895 = load i32, ptr %ESP, align 4
  %896 = load ptr, ptr %MEMORY, align 4
  %897 = add i32 12, %895
  store i32 %897, ptr %ESP, align 4
  %898 = icmp ult i32 %897, %895
  %899 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %898, i32 noundef %895, i32 noundef 12, i32 noundef %897) #3
  %900 = zext i1 %899 to i8
  %901 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %900, ptr %901, align 1
  %902 = trunc i32 %897 to i8
  %903 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %902)
  %904 = and i8 %903, 1
  %905 = xor i8 %904, 1
  %906 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %905, ptr %906, align 1
  %907 = xor i32 %897, %895
  %908 = xor i32 %907, 12
  %909 = trunc i32 %908 to i8
  %910 = lshr i8 %909, 4
  %911 = and i8 %910, 1
  %912 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %911, ptr %912, align 1
  %913 = icmp eq i32 %897, 0
  %914 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %913, i32 noundef %895, i32 noundef 12, i32 noundef %897) #3
  %915 = zext i1 %914 to i8
  %916 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %915, ptr %916, align 1
  %917 = icmp slt i32 %897, 0
  %918 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %917, i32 noundef %895, i32 noundef 12, i32 noundef %897) #3
  %919 = zext i1 %918 to i8
  %920 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %919, ptr %920, align 1
  %921 = lshr i32 %907, 31
  %922 = xor i32 %897, 12
  %923 = lshr i32 %922, 31
  %924 = add nuw nsw i32 %921, %923
  %925 = icmp eq i32 %924, 2
  %926 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %925, i32 noundef %895, i32 noundef 12, i32 noundef %897) #3
  %927 = zext i1 %926 to i8
  %928 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %927, ptr %928, align 1
  store ptr %896, ptr %MEMORY, align 4
  br label %929

929:                                              ; preds = %892
  %930 = load i32, ptr %NEXT_PC, align 4
  store i32 %930, ptr %PC, align 4
  %931 = add i32 %930, 3
  store i32 %931, ptr %NEXT_PC, align 4
  %932 = load i32, ptr %EBP, align 4
  %933 = load i32, ptr %SSBASE, align 4
  %934 = sub i32 %932, 4
  %935 = add i32 %934, %933
  %936 = load ptr, ptr %MEMORY, align 4
  %937 = call noundef i32 @__remill_read_memory_32(ptr noundef %936, i32 noundef %935) #3
  store i32 %937, ptr %EAX, align 4
  store ptr %936, ptr %MEMORY, align 4
  br label %938

938:                                              ; preds = %929
  %939 = load i32, ptr %NEXT_PC, align 4
  store i32 %939, ptr %PC, align 4
  %940 = add i32 %939, 4
  store i32 %940, ptr %NEXT_PC, align 4
  %941 = load i32, ptr %EBX, align 4
  %942 = load i32, ptr %EDI, align 4
  %943 = load i32, ptr %DSBASE, align 4
  %944 = mul i32 %942, 1
  %945 = add i32 %941, %944
  %946 = add i32 %945, %943
  %947 = load ptr, ptr %MEMORY, align 4
  %948 = call noundef ptr @__remill_write_memory_8(ptr noundef %947, i32 noundef %946, i8 noundef zeroext 0) #3
  store ptr %948, ptr %MEMORY, align 4
  br label %949

949:                                              ; preds = %938
  %950 = load i32, ptr %NEXT_PC, align 4
  store i32 %950, ptr %PC, align 4
  %951 = add i32 %950, 3
  store i32 %951, ptr %NEXT_PC, align 4
  %952 = load i32, ptr %EAX, align 4
  %953 = load ptr, ptr %MEMORY, align 4
  %954 = sub i32 %952, 16
  %955 = icmp ult i32 %952, 16
  %956 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %955, i32 noundef %952, i32 noundef 16, i32 noundef %954) #3
  %957 = zext i1 %956 to i8
  %958 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %957, ptr %958, align 1
  %959 = trunc i32 %954 to i8
  %960 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %959)
  %961 = and i8 %960, 1
  %962 = xor i8 %961, 1
  %963 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %962, ptr %963, align 1
  %964 = xor i32 %954, %952
  %965 = xor i32 %964, 16
  %966 = trunc i32 %965 to i8
  %967 = lshr i8 %966, 4
  %968 = and i8 %967, 1
  %969 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %968, ptr %969, align 1
  %970 = icmp eq i32 %952, 16
  %971 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %970, i32 noundef %952, i32 noundef 16, i32 noundef %954) #3
  %972 = zext i1 %971 to i8
  %973 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %972, ptr %973, align 1
  %974 = icmp slt i32 %954, 0
  %975 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %974, i32 noundef %952, i32 noundef 16, i32 noundef %954) #3
  %976 = zext i1 %975 to i8
  %977 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %976, ptr %977, align 1
  %978 = xor i32 16, %952
  %979 = lshr i32 %978, 31
  %980 = lshr i32 %964, 31
  %981 = add nuw nsw i32 %980, %979
  %982 = icmp eq i32 %981, 2
  %983 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %982, i32 noundef %952, i32 noundef 16, i32 noundef %954) #3
  %984 = zext i1 %983 to i8
  %985 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %984, ptr %985, align 1
  store ptr %953, ptr %MEMORY, align 4
  br label %986

986:                                              ; preds = %949
  %987 = load i32, ptr %NEXT_PC, align 4
  store i32 %987, ptr %PC, align 4
  %988 = add i32 %987, 2
  store i32 %988, ptr %NEXT_PC, align 4
  %989 = load i32, ptr %NEXT_PC, align 4
  %990 = add i32 %989, 41
  %991 = load i32, ptr %NEXT_PC, align 4
  %992 = load ptr, ptr %MEMORY, align 4
  %993 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %994 = load i8, ptr %993, align 1
  %995 = icmp ne i8 %994, 0
  %996 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %995) #4
  %997 = zext i1 %996 to i8
  store i8 %997, ptr %BRANCH_TAKEN, align 1
  %998 = select i1 %996, i32 %990, i32 %991
  store i32 %998, ptr %NEXT_PC, align 4
  store ptr %992, ptr %MEMORY, align 4
  %999 = load i8, ptr %BRANCH_TAKEN, align 1
  %1000 = icmp eq i8 %999, 1
  br i1 %1000, label %1001, label %1012

1001:                                             ; preds = %1321, %986
  %1002 = load i32, ptr %NEXT_PC, align 4
  store i32 %1002, ptr %PC, align 4
  %1003 = add i32 %1002, 1
  store i32 %1003, ptr %NEXT_PC, align 4
  %1004 = load ptr, ptr %MEMORY, align 4
  %1005 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1006 = load i32, ptr %1005, align 8
  %1007 = add i32 %1006, 4
  store i32 %1007, ptr %1005, align 8
  %1008 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1009 = load i32, ptr %1008, align 8
  %1010 = add i32 %1009, %1006
  %1011 = call noundef i32 @__remill_read_memory_32(ptr noundef %1004, i32 noundef %1010) #3
  store i32 %1011, ptr %EDI, align 4
  store ptr %1004, ptr %MEMORY, align 4
  br label %1358

1012:                                             ; preds = %986
  %1013 = load i32, ptr %NEXT_PC, align 4
  store i32 %1013, ptr %PC, align 4
  %1014 = add i32 %1013, 3
  store i32 %1014, ptr %NEXT_PC, align 4
  %1015 = load i32, ptr %EAX, align 4
  %1016 = add i32 %1015, 1
  %1017 = load ptr, ptr %MEMORY, align 4
  store i32 %1016, ptr %ECX, align 4
  store ptr %1017, ptr %MEMORY, align 4
  br label %1018

1018:                                             ; preds = %1012
  %1019 = load i32, ptr %NEXT_PC, align 4
  store i32 %1019, ptr %PC, align 4
  %1020 = add i32 %1019, 2
  store i32 %1020, ptr %NEXT_PC, align 4
  %1021 = load i32, ptr %ESI, align 4
  %1022 = load i32, ptr %DSBASE, align 4
  %1023 = add i32 %1021, %1022
  %1024 = load ptr, ptr %MEMORY, align 4
  %1025 = call noundef i32 @__remill_read_memory_32(ptr noundef %1024, i32 noundef %1023) #3
  store i32 %1025, ptr %EAX, align 4
  store ptr %1024, ptr %MEMORY, align 4
  br label %1026

1026:                                             ; preds = %1018
  %1027 = load i32, ptr %NEXT_PC, align 4
  store i32 %1027, ptr %PC, align 4
  %1028 = add i32 %1027, 6
  store i32 %1028, ptr %NEXT_PC, align 4
  %1029 = load i32, ptr %ECX, align 4
  %1030 = load ptr, ptr %MEMORY, align 4
  %1031 = sub i32 %1029, 4096
  %1032 = icmp ult i32 %1029, 4096
  %1033 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1032, i32 noundef %1029, i32 noundef 4096, i32 noundef %1031) #3
  %1034 = zext i1 %1033 to i8
  %1035 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1034, ptr %1035, align 1
  %1036 = trunc i32 %1031 to i8
  %1037 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1036)
  %1038 = and i8 %1037, 1
  %1039 = xor i8 %1038, 1
  %1040 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1039, ptr %1040, align 1
  %1041 = xor i32 %1031, %1029
  %1042 = xor i32 %1041, 4096
  %1043 = trunc i32 %1042 to i8
  %1044 = lshr i8 %1043, 4
  %1045 = and i8 %1044, 1
  %1046 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1045, ptr %1046, align 1
  %1047 = icmp eq i32 %1029, 4096
  %1048 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1047, i32 noundef %1029, i32 noundef 4096, i32 noundef %1031) #3
  %1049 = zext i1 %1048 to i8
  %1050 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1049, ptr %1050, align 1
  %1051 = icmp slt i32 %1031, 0
  %1052 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1051, i32 noundef %1029, i32 noundef 4096, i32 noundef %1031) #3
  %1053 = zext i1 %1052 to i8
  %1054 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1053, ptr %1054, align 1
  %1055 = xor i32 4096, %1029
  %1056 = lshr i32 %1055, 31
  %1057 = lshr i32 %1041, 31
  %1058 = add nuw nsw i32 %1057, %1056
  %1059 = icmp eq i32 %1058, 2
  %1060 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1059, i32 noundef %1029, i32 noundef 4096, i32 noundef %1031) #3
  %1061 = zext i1 %1060 to i8
  %1062 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1061, ptr %1062, align 1
  store ptr %1030, ptr %MEMORY, align 4
  br label %1063

1063:                                             ; preds = %1026
  %1064 = load i32, ptr %NEXT_PC, align 4
  store i32 %1064, ptr %PC, align 4
  %1065 = add i32 %1064, 2
  store i32 %1065, ptr %NEXT_PC, align 4
  %1066 = load i32, ptr %NEXT_PC, align 4
  %1067 = add i32 %1066, 18
  %1068 = load i32, ptr %NEXT_PC, align 4
  %1069 = load ptr, ptr %MEMORY, align 4
  %1070 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1071 = load i8, ptr %1070, align 1
  %1072 = icmp ne i8 %1071, 0
  %1073 = call zeroext i1 @__remill_compare_ult(i1 noundef zeroext %1072) #4
  %1074 = zext i1 %1073 to i8
  store i8 %1074, ptr %BRANCH_TAKEN, align 1
  %1075 = select i1 %1073, i32 %1067, i32 %1068
  store i32 %1075, ptr %NEXT_PC, align 4
  store ptr %1069, ptr %MEMORY, align 4
  %1076 = load i8, ptr %BRANCH_TAKEN, align 1
  %1077 = icmp eq i8 %1076, 1
  br i1 %1077, label %1078, label %1090

1078:                                             ; preds = %1285, %1063
  %1079 = load i32, ptr %NEXT_PC, align 4
  store i32 %1079, ptr %PC, align 4
  %1080 = add i32 %1079, 1
  store i32 %1080, ptr %NEXT_PC, align 4
  %1081 = load i32, ptr %ECX, align 4
  %1082 = load ptr, ptr %MEMORY, align 4
  %1083 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1084 = load i32, ptr %1083, align 8
  %1085 = add i32 %1084, -4
  %1086 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1087 = load i32, ptr %1086, align 8
  %1088 = add i32 %1085, %1087
  %1089 = call noundef ptr @__remill_write_memory_32(ptr noundef %1082, i32 noundef %1088, i32 noundef %1081) #3
  store i32 %1085, ptr %1083, align 8
  store ptr %1089, ptr %MEMORY, align 4
  br label %1290

1090:                                             ; preds = %1063
  %1091 = load i32, ptr %NEXT_PC, align 4
  store i32 %1091, ptr %PC, align 4
  %1092 = add i32 %1091, 3
  store i32 %1092, ptr %NEXT_PC, align 4
  %1093 = load i32, ptr %EAX, align 4
  %1094 = load i32, ptr %DSBASE, align 4
  %1095 = sub i32 %1093, 4
  %1096 = add i32 %1095, %1094
  %1097 = load ptr, ptr %MEMORY, align 4
  %1098 = call noundef i32 @__remill_read_memory_32(ptr noundef %1097, i32 noundef %1096) #3
  store i32 %1098, ptr %EDX, align 4
  store ptr %1097, ptr %MEMORY, align 4
  br label %1099

1099:                                             ; preds = %1090
  %1100 = load i32, ptr %NEXT_PC, align 4
  store i32 %1100, ptr %PC, align 4
  %1101 = add i32 %1100, 3
  store i32 %1101, ptr %NEXT_PC, align 4
  %1102 = load i32, ptr %ECX, align 4
  %1103 = load ptr, ptr %MEMORY, align 4
  %1104 = add i32 35, %1102
  store i32 %1104, ptr %ECX, align 4
  %1105 = icmp ult i32 %1104, %1102
  %1106 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1105, i32 noundef %1102, i32 noundef 35, i32 noundef %1104) #3
  %1107 = zext i1 %1106 to i8
  %1108 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1107, ptr %1108, align 1
  %1109 = trunc i32 %1104 to i8
  %1110 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1109)
  %1111 = and i8 %1110, 1
  %1112 = xor i8 %1111, 1
  %1113 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1112, ptr %1113, align 1
  %1114 = xor i32 %1104, %1102
  %1115 = xor i32 %1114, 35
  %1116 = trunc i32 %1115 to i8
  %1117 = lshr i8 %1116, 4
  %1118 = and i8 %1117, 1
  %1119 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1118, ptr %1119, align 1
  %1120 = icmp eq i32 %1104, 0
  %1121 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1120, i32 noundef %1102, i32 noundef 35, i32 noundef %1104) #3
  %1122 = zext i1 %1121 to i8
  %1123 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1122, ptr %1123, align 1
  %1124 = icmp slt i32 %1104, 0
  %1125 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1124, i32 noundef %1102, i32 noundef 35, i32 noundef %1104) #3
  %1126 = zext i1 %1125 to i8
  %1127 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1126, ptr %1127, align 1
  %1128 = lshr i32 %1114, 31
  %1129 = xor i32 %1104, 35
  %1130 = lshr i32 %1129, 31
  %1131 = add nuw nsw i32 %1128, %1130
  %1132 = icmp eq i32 %1131, 2
  %1133 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1132, i32 noundef %1102, i32 noundef 35, i32 noundef %1104) #3
  %1134 = zext i1 %1133 to i8
  %1135 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1134, ptr %1135, align 1
  store ptr %1103, ptr %MEMORY, align 4
  br label %1136

1136:                                             ; preds = %1099
  %1137 = load i32, ptr %NEXT_PC, align 4
  store i32 %1137, ptr %PC, align 4
  %1138 = add i32 %1137, 2
  store i32 %1138, ptr %NEXT_PC, align 4
  %1139 = load i32, ptr %EAX, align 4
  %1140 = load i32, ptr %EDX, align 4
  %1141 = load ptr, ptr %MEMORY, align 4
  %1142 = sub i32 %1139, %1140
  store i32 %1142, ptr %EAX, align 4
  %1143 = icmp ult i32 %1139, %1140
  %1144 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1143, i32 noundef %1139, i32 noundef %1140, i32 noundef %1142) #3
  %1145 = zext i1 %1144 to i8
  %1146 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1145, ptr %1146, align 1
  %1147 = trunc i32 %1142 to i8
  %1148 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1147)
  %1149 = and i8 %1148, 1
  %1150 = xor i8 %1149, 1
  %1151 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1150, ptr %1151, align 1
  %1152 = xor i32 %1142, %1139
  %1153 = xor i32 %1152, %1140
  %1154 = trunc i32 %1153 to i8
  %1155 = lshr i8 %1154, 4
  %1156 = and i8 %1155, 1
  %1157 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1156, ptr %1157, align 1
  %1158 = icmp eq i32 %1139, %1140
  %1159 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1158, i32 noundef %1139, i32 noundef %1140, i32 noundef %1142) #3
  %1160 = zext i1 %1159 to i8
  %1161 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1160, ptr %1161, align 1
  %1162 = icmp slt i32 %1142, 0
  %1163 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1162, i32 noundef %1139, i32 noundef %1140, i32 noundef %1142) #3
  %1164 = zext i1 %1163 to i8
  %1165 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1164, ptr %1165, align 1
  %1166 = xor i32 %1140, %1139
  %1167 = lshr i32 %1166, 31
  %1168 = lshr i32 %1152, 31
  %1169 = add nuw nsw i32 %1168, %1167
  %1170 = icmp eq i32 %1169, 2
  %1171 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1170, i32 noundef %1139, i32 noundef %1140, i32 noundef %1142) #3
  %1172 = zext i1 %1171 to i8
  %1173 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1172, ptr %1173, align 1
  store ptr %1141, ptr %MEMORY, align 4
  br label %1174

1174:                                             ; preds = %1136
  %1175 = load i32, ptr %NEXT_PC, align 4
  store i32 %1175, ptr %PC, align 4
  %1176 = add i32 %1175, 3
  store i32 %1176, ptr %NEXT_PC, align 4
  %1177 = load i32, ptr %EAX, align 4
  %1178 = load ptr, ptr %MEMORY, align 4
  %1179 = add i32 -4, %1177
  store i32 %1179, ptr %EAX, align 4
  %1180 = icmp ult i32 %1179, %1177
  %1181 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1180, i32 noundef %1177, i32 noundef -4, i32 noundef %1179) #3
  %1182 = zext i1 %1181 to i8
  %1183 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1182, ptr %1183, align 1
  %1184 = trunc i32 %1179 to i8
  %1185 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1184)
  %1186 = and i8 %1185, 1
  %1187 = xor i8 %1186, 1
  %1188 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1187, ptr %1188, align 1
  %1189 = xor i32 %1179, %1177
  %1190 = xor i32 %1189, -4
  %1191 = trunc i32 %1190 to i8
  %1192 = lshr i8 %1191, 4
  %1193 = and i8 %1192, 1
  %1194 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1193, ptr %1194, align 1
  %1195 = icmp eq i32 %1179, 0
  %1196 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1195, i32 noundef %1177, i32 noundef -4, i32 noundef %1179) #3
  %1197 = zext i1 %1196 to i8
  %1198 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1197, ptr %1198, align 1
  %1199 = icmp slt i32 %1179, 0
  %1200 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1199, i32 noundef %1177, i32 noundef -4, i32 noundef %1179) #3
  %1201 = zext i1 %1200 to i8
  %1202 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1201, ptr %1202, align 1
  %1203 = lshr i32 %1189, 31
  %1204 = xor i32 %1179, -4
  %1205 = lshr i32 %1204, 31
  %1206 = add nuw nsw i32 %1203, %1205
  %1207 = icmp eq i32 %1206, 2
  %1208 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1207, i32 noundef %1177, i32 noundef -4, i32 noundef %1179) #3
  %1209 = zext i1 %1208 to i8
  %1210 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1209, ptr %1210, align 1
  store ptr %1178, ptr %MEMORY, align 4
  br label %1211

1211:                                             ; preds = %1174
  %1212 = load i32, ptr %NEXT_PC, align 4
  store i32 %1212, ptr %PC, align 4
  %1213 = add i32 %1212, 3
  store i32 %1213, ptr %NEXT_PC, align 4
  %1214 = load i32, ptr %EAX, align 4
  %1215 = load ptr, ptr %MEMORY, align 4
  %1216 = sub i32 %1214, 31
  %1217 = icmp ult i32 %1214, 31
  %1218 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1217, i32 noundef %1214, i32 noundef 31, i32 noundef %1216) #3
  %1219 = zext i1 %1218 to i8
  %1220 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1219, ptr %1220, align 1
  %1221 = trunc i32 %1216 to i8
  %1222 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1221)
  %1223 = and i8 %1222, 1
  %1224 = xor i8 %1223, 1
  %1225 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1224, ptr %1225, align 1
  %1226 = xor i32 %1216, %1214
  %1227 = xor i32 %1226, 31
  %1228 = trunc i32 %1227 to i8
  %1229 = lshr i8 %1228, 4
  %1230 = and i8 %1229, 1
  %1231 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1230, ptr %1231, align 1
  %1232 = icmp eq i32 %1214, 31
  %1233 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1232, i32 noundef %1214, i32 noundef 31, i32 noundef %1216) #3
  %1234 = zext i1 %1233 to i8
  %1235 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1234, ptr %1235, align 1
  %1236 = icmp slt i32 %1216, 0
  %1237 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1236, i32 noundef %1214, i32 noundef 31, i32 noundef %1216) #3
  %1238 = zext i1 %1237 to i8
  %1239 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1238, ptr %1239, align 1
  %1240 = xor i32 31, %1214
  %1241 = lshr i32 %1240, 31
  %1242 = lshr i32 %1226, 31
  %1243 = add nuw nsw i32 %1242, %1241
  %1244 = icmp eq i32 %1243, 2
  %1245 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1244, i32 noundef %1214, i32 noundef 31, i32 noundef %1216) #3
  %1246 = zext i1 %1245 to i8
  %1247 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1246, ptr %1247, align 1
  store ptr %1215, ptr %MEMORY, align 4
  br label %1248

1248:                                             ; preds = %1211
  %1249 = load i32, ptr %NEXT_PC, align 4
  store i32 %1249, ptr %PC, align 4
  %1250 = add i32 %1249, 2
  store i32 %1250, ptr %NEXT_PC, align 4
  %1251 = load i32, ptr %NEXT_PC, align 4
  %1252 = add i32 %1251, 25
  %1253 = load i32, ptr %NEXT_PC, align 4
  %1254 = load ptr, ptr %MEMORY, align 4
  %1255 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  %1256 = load i8, ptr %1255, align 1
  %1257 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  %1258 = load i8, ptr %1257, align 1
  %1259 = or i8 %1258, %1256
  %1260 = icmp eq i8 %1259, 0
  %1261 = call zeroext i1 @__remill_compare_ugt(i1 noundef zeroext %1260) #4
  %1262 = zext i1 %1261 to i8
  store i8 %1262, ptr %BRANCH_TAKEN, align 1
  %1263 = select i1 %1261, i32 %1252, i32 %1253
  store i32 %1263, ptr %NEXT_PC, align 4
  store ptr %1254, ptr %MEMORY, align 4
  %1264 = load i8, ptr %BRANCH_TAKEN, align 1
  %1265 = icmp eq i8 %1264, 1
  br i1 %1265, label %1266, label %1285

1266:                                             ; preds = %1248
  %1267 = load i32, ptr %NEXT_PC, align 4
  store i32 %1267, ptr %PC, align 4
  %1268 = add i32 %1267, 6
  store i32 %1268, ptr %NEXT_PC, align 4
  %1269 = load i32, ptr %DSBASE, align 4
  %1270 = add i32 11778320, %1269
  %1271 = load i32, ptr %NEXT_PC, align 4
  %1272 = load ptr, ptr %MEMORY, align 4
  %1273 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1274 = load i32, ptr %1273, align 8
  %1275 = add i32 %1274, -4
  %1276 = call noundef i32 @__remill_read_memory_32(ptr noundef %1272, i32 noundef %1270) #3
  %1277 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1278 = load i32, ptr %1277, align 8
  %1279 = add i32 %1278, %1275
  %1280 = call noundef ptr @__remill_write_memory_32(ptr noundef %1272, i32 noundef %1279, i32 noundef %1271) #3
  store i32 %1275, ptr %1273, align 8
  %1281 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1276, ptr %1281, align 8
  store i32 %1276, ptr %NEXT_PC, align 4
  store i32 %1271, ptr %RETURN_PC, align 4
  store ptr %1280, ptr %MEMORY, align 4
  %1282 = load ptr, ptr %MEMORY, align 4
  %1283 = load i32, ptr %PC, align 4
  %1284 = call ptr @__remill_function_call(ptr %state, i32 %1283, ptr %1282)
  br label %1427

1285:                                             ; preds = %1248
  %1286 = load i32, ptr %NEXT_PC, align 4
  store i32 %1286, ptr %PC, align 4
  %1287 = add i32 %1286, 2
  store i32 %1287, ptr %NEXT_PC, align 4
  %1288 = load i32, ptr %EDX, align 4
  %1289 = load ptr, ptr %MEMORY, align 4
  store i32 %1288, ptr %EAX, align 4
  store ptr %1289, ptr %MEMORY, align 4
  br label %1078

1290:                                             ; preds = %1078
  %1291 = load i32, ptr %NEXT_PC, align 4
  store i32 %1291, ptr %PC, align 4
  %1292 = add i32 %1291, 1
  store i32 %1292, ptr %NEXT_PC, align 4
  %1293 = load i32, ptr %EAX, align 4
  %1294 = load ptr, ptr %MEMORY, align 4
  %1295 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1296 = load i32, ptr %1295, align 8
  %1297 = add i32 %1296, -4
  %1298 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1299 = load i32, ptr %1298, align 8
  %1300 = add i32 %1297, %1299
  %1301 = call noundef ptr @__remill_write_memory_32(ptr noundef %1294, i32 noundef %1300, i32 noundef %1293) #3
  store i32 %1297, ptr %1295, align 8
  store ptr %1301, ptr %MEMORY, align 4
  br label %1302

1302:                                             ; preds = %1290
  %1303 = load i32, ptr %NEXT_PC, align 4
  store i32 %1303, ptr %PC, align 4
  %1304 = add i32 %1303, 5
  store i32 %1304, ptr %NEXT_PC, align 4
  %1305 = load i32, ptr %NEXT_PC, align 4
  %1306 = add i32 %1305, 7347565
  %1307 = load i32, ptr %NEXT_PC, align 4
  %1308 = load ptr, ptr %MEMORY, align 4
  %1309 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1310 = load i32, ptr %1309, align 8
  %1311 = add i32 %1310, -4
  %1312 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1313 = load i32, ptr %1312, align 8
  %1314 = add i32 %1311, %1313
  %1315 = call noundef ptr @__remill_write_memory_32(ptr noundef %1308, i32 noundef %1314, i32 noundef %1307) #3
  store i32 %1311, ptr %1309, align 8
  %1316 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1306, ptr %1316, align 8
  store i32 %1306, ptr %NEXT_PC, align 4
  store i32 %1307, ptr %RETURN_PC, align 4
  store ptr %1315, ptr %MEMORY, align 4
  %1317 = load ptr, ptr %MEMORY, align 4
  %1318 = load i32, ptr %PC, align 4
  %1319 = call ptr @sub_b1000c(ptr %state, i32 %1318, ptr %1317)
  %1320 = load i32, ptr %RETURN_PC, align 4
  store i32 %1320, ptr %NEXT_PC, align 4
  br label %1321

1321:                                             ; preds = %1302
  %1322 = load i32, ptr %NEXT_PC, align 4
  store i32 %1322, ptr %PC, align 4
  %1323 = add i32 %1322, 3
  store i32 %1323, ptr %NEXT_PC, align 4
  %1324 = load i32, ptr %ESP, align 4
  %1325 = load ptr, ptr %MEMORY, align 4
  %1326 = add i32 8, %1324
  store i32 %1326, ptr %ESP, align 4
  %1327 = icmp ult i32 %1326, %1324
  %1328 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_carry(i1 noundef zeroext %1327, i32 noundef %1324, i32 noundef 8, i32 noundef %1326) #3
  %1329 = zext i1 %1328 to i8
  %1330 = getelementptr inbounds nuw i8, ptr %state, i32 2065
  store i8 %1329, ptr %1330, align 1
  %1331 = trunc i32 %1326 to i8
  %1332 = call range(i8 0, 9) i8 @llvm.ctpop.i8(i8 %1331)
  %1333 = and i8 %1332, 1
  %1334 = xor i8 %1333, 1
  %1335 = getelementptr inbounds nuw i8, ptr %state, i32 2067
  store i8 %1334, ptr %1335, align 1
  %1336 = xor i32 %1326, %1324
  %1337 = xor i32 %1336, 8
  %1338 = trunc i32 %1337 to i8
  %1339 = lshr i8 %1338, 4
  %1340 = and i8 %1339, 1
  %1341 = getelementptr inbounds nuw i8, ptr %state, i32 2069
  store i8 %1340, ptr %1341, align 1
  %1342 = icmp eq i32 %1326, 0
  %1343 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_zero(i1 noundef zeroext %1342, i32 noundef %1324, i32 noundef 8, i32 noundef %1326) #3
  %1344 = zext i1 %1343 to i8
  %1345 = getelementptr inbounds nuw i8, ptr %state, i32 2071
  store i8 %1344, ptr %1345, align 1
  %1346 = icmp slt i32 %1326, 0
  %1347 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_sign(i1 noundef zeroext %1346, i32 noundef %1324, i32 noundef 8, i32 noundef %1326) #3
  %1348 = zext i1 %1347 to i8
  %1349 = getelementptr inbounds nuw i8, ptr %state, i32 2073
  store i8 %1348, ptr %1349, align 1
  %1350 = lshr i32 %1336, 31
  %1351 = xor i32 %1326, 8
  %1352 = lshr i32 %1351, 31
  %1353 = add nuw nsw i32 %1350, %1352
  %1354 = icmp eq i32 %1353, 2
  %1355 = call noundef zeroext i1 (i1, ...) @__remill_flag_computation_overflow(i1 noundef zeroext %1354, i32 noundef %1324, i32 noundef 8, i32 noundef %1326) #3
  %1356 = zext i1 %1355 to i8
  %1357 = getelementptr inbounds nuw i8, ptr %state, i32 2077
  store i8 %1356, ptr %1357, align 1
  store ptr %1325, ptr %MEMORY, align 4
  br label %1001

1358:                                             ; preds = %1001
  %1359 = load i32, ptr %NEXT_PC, align 4
  store i32 %1359, ptr %PC, align 4
  %1360 = add i32 %1359, 2
  store i32 %1360, ptr %NEXT_PC, align 4
  %1361 = load i32, ptr %ESI, align 4
  %1362 = load i32, ptr %DSBASE, align 4
  %1363 = add i32 %1361, %1362
  %1364 = load i32, ptr %EBX, align 4
  %1365 = load ptr, ptr %MEMORY, align 4
  %1366 = call noundef ptr @__remill_write_memory_32(ptr noundef %1365, i32 noundef %1363, i32 noundef %1364) #3
  store ptr %1366, ptr %MEMORY, align 4
  br label %1367

1367:                                             ; preds = %1358
  %1368 = load i32, ptr %NEXT_PC, align 4
  store i32 %1368, ptr %PC, align 4
  %1369 = add i32 %1368, 2
  store i32 %1369, ptr %NEXT_PC, align 4
  %1370 = load i32, ptr %ESI, align 4
  %1371 = load ptr, ptr %MEMORY, align 4
  store i32 %1370, ptr %EAX, align 4
  store ptr %1371, ptr %MEMORY, align 4
  br label %1372

1372:                                             ; preds = %1367
  %1373 = load i32, ptr %NEXT_PC, align 4
  store i32 %1373, ptr %PC, align 4
  %1374 = add i32 %1373, 1
  store i32 %1374, ptr %NEXT_PC, align 4
  %1375 = load ptr, ptr %MEMORY, align 4
  %1376 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1377 = load i32, ptr %1376, align 8
  %1378 = add i32 %1377, 4
  store i32 %1378, ptr %1376, align 8
  %1379 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1380 = load i32, ptr %1379, align 8
  %1381 = add i32 %1380, %1377
  %1382 = call noundef i32 @__remill_read_memory_32(ptr noundef %1375, i32 noundef %1381) #3
  store i32 %1382, ptr %ESI, align 4
  store ptr %1375, ptr %MEMORY, align 4
  br label %1383

1383:                                             ; preds = %1372
  %1384 = load i32, ptr %NEXT_PC, align 4
  store i32 %1384, ptr %PC, align 4
  %1385 = add i32 %1384, 1
  store i32 %1385, ptr %NEXT_PC, align 4
  %1386 = load ptr, ptr %MEMORY, align 4
  %1387 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1388 = load i32, ptr %1387, align 8
  %1389 = add i32 %1388, 4
  store i32 %1389, ptr %1387, align 8
  %1390 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1391 = load i32, ptr %1390, align 8
  %1392 = add i32 %1391, %1388
  %1393 = call noundef i32 @__remill_read_memory_32(ptr noundef %1386, i32 noundef %1392) #3
  store i32 %1393, ptr %EBX, align 4
  store ptr %1386, ptr %MEMORY, align 4
  br label %1394

1394:                                             ; preds = %1383
  %1395 = load i32, ptr %NEXT_PC, align 4
  store i32 %1395, ptr %PC, align 4
  %1396 = add i32 %1395, 2
  store i32 %1396, ptr %NEXT_PC, align 4
  %1397 = load i32, ptr %EBP, align 4
  %1398 = load ptr, ptr %MEMORY, align 4
  store i32 %1397, ptr %ESP, align 4
  store ptr %1398, ptr %MEMORY, align 4
  br label %1399

1399:                                             ; preds = %1394
  %1400 = load i32, ptr %NEXT_PC, align 4
  store i32 %1400, ptr %PC, align 4
  %1401 = add i32 %1400, 1
  store i32 %1401, ptr %NEXT_PC, align 4
  %1402 = load ptr, ptr %MEMORY, align 4
  %1403 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1404 = load i32, ptr %1403, align 8
  %1405 = add i32 %1404, 4
  store i32 %1405, ptr %1403, align 8
  %1406 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1407 = load i32, ptr %1406, align 8
  %1408 = add i32 %1407, %1404
  %1409 = call noundef i32 @__remill_read_memory_32(ptr noundef %1402, i32 noundef %1408) #3
  store i32 %1409, ptr %EBP, align 4
  store ptr %1402, ptr %MEMORY, align 4
  br label %1410

1410:                                             ; preds = %1399
  %1411 = load i32, ptr %NEXT_PC, align 4
  store i32 %1411, ptr %PC, align 4
  %1412 = add i32 %1411, 3
  store i32 %1412, ptr %NEXT_PC, align 4
  %1413 = load ptr, ptr %MEMORY, align 4
  %1414 = getelementptr inbounds nuw i8, ptr %state, i32 2312
  %1415 = load i32, ptr %1414, align 8
  %1416 = getelementptr inbounds nuw i8, ptr %state, i32 2120
  %1417 = load i32, ptr %1416, align 8
  %1418 = add i32 %1417, %1415
  %1419 = call noundef i32 @__remill_read_memory_32(ptr noundef %1413, i32 noundef %1418) #3
  %1420 = getelementptr inbounds nuw i8, ptr %state, i32 2472
  store i32 %1419, ptr %1420, align 8
  store i32 %1419, ptr %NEXT_PC, align 4
  %1421 = load i32, ptr %1414, align 8
  %1422 = add i32 12, %1421
  store i32 %1422, ptr %1414, align 8
  store ptr %1413, ptr %MEMORY, align 4
  %1423 = load i32, ptr %NEXT_PC, align 4
  store i32 %1423, ptr %PC, align 4
  %1424 = load ptr, ptr %MEMORY, align 4
  %1425 = load i32, ptr %PC, align 4
  %1426 = tail call ptr @__remill_function_return(ptr %state, i32 %1425, ptr %1424)
  ret ptr %1426

1427:                                             ; preds = %1266
  %1428 = load i32, ptr %RETURN_PC, align 4
  store i32 %1428, ptr %NEXT_PC, align 4
  br label %463

1429:                                             ; preds = %463
  %1430 = load i32, ptr %NEXT_PC, align 4
  store i32 %1430, ptr %PC, align 4
  %1431 = load ptr, ptr %MEMORY, align 4
  %1432 = load i32, ptr %PC, align 4
  %1433 = tail call ptr @__remill_missing_block(ptr %state, i32 %1432, ptr %1431)
  ret ptr %1433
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

declare dso_local zeroext i1 @__remill_compare_ugt(i1 noundef zeroext) #2

declare dso_local zeroext i1 @__remill_compare_ult(i1 noundef zeroext) #2

declare ptr @sub_b1181d(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_write_memory_8(ptr noundef, i32 noundef, i8 noundef zeroext) #0

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_return(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_40dff0(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local zeroext i8 @__remill_undefined_8() #0

declare dso_local zeroext i1 @__remill_compare_ule(i1 noundef zeroext) #2

declare ptr @sub_40e180(ptr noalias, i32, ptr noalias)

declare ptr @sub_b114cf(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_function_call(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

declare ptr @sub_b1000c(ptr noalias, i32, ptr noalias)

; Function Attrs: noduplicate noinline nounwind optnone
declare dso_local ptr @__remill_missing_block(ptr noundef nonnull align 1, i32 noundef, ptr noundef) #0

attributes #0 = { noduplicate noinline nounwind optnone "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "tune-cpu"="generic" }
attributes #3 = { nobuiltin nounwind "no-builtins" }
attributes #4 = { alwaysinline nobuiltin nounwind "no-builtins" }
