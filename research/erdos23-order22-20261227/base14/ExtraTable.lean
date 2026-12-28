import Extra14B0000
import Extra14B0001
import Extra14B0002
import Extra14B0003
import Extra14B0004
import Extra14B0005
import Extra14B0006
import Extra14B0007
import Extra14B0008
import Extra14B0009
import Extra14B0010
import Extra14B0011
import Extra14B0012
import Extra14B0013
import Extra14B0014
import Extra14B0015
import Extra14B0016
import Extra14B0017
import Extra14B0018
import Extra14B0019
import Extra14B0020
import Extra14B0021
import Extra14B0022
import Extra14B0023
import Extra14B0024
import Extra14B0025
import Extra14B0026
import Extra14B0027
import Extra14B0028
namespace Core14.Extra
set_option maxRecDepth 120000
set_option maxHeartbeats 500000000
def blockLLLR := Extra14B0001 ++ Extra14B0002
theorem blockLLLR_ok : blockLLLR.all Quick14.good = true := by
  rw [blockLLLR, List.all_append, Extra14B0001_ok, Extra14B0002_ok]; rfl
def blockLLL := Extra14B0000 ++ blockLLLR
theorem blockLLL_ok : blockLLL.all Quick14.good = true := by
  rw [blockLLL, List.all_append, Extra14B0000_ok, blockLLLR_ok]; rfl
def blockLLRL := Extra14B0003 ++ Extra14B0004
theorem blockLLRL_ok : blockLLRL.all Quick14.good = true := by
  rw [blockLLRL, List.all_append, Extra14B0003_ok, Extra14B0004_ok]; rfl
def blockLLRR := Extra14B0005 ++ Extra14B0006
theorem blockLLRR_ok : blockLLRR.all Quick14.good = true := by
  rw [blockLLRR, List.all_append, Extra14B0005_ok, Extra14B0006_ok]; rfl
def blockLLR := blockLLRL ++ blockLLRR
theorem blockLLR_ok : blockLLR.all Quick14.good = true := by
  rw [blockLLR, List.all_append, blockLLRL_ok, blockLLRR_ok]; rfl
def blockLL := blockLLL ++ blockLLR
theorem blockLL_ok : blockLL.all Quick14.good = true := by
  rw [blockLL, List.all_append, blockLLL_ok, blockLLR_ok]; rfl
def blockLRLR := Extra14B0008 ++ Extra14B0009
theorem blockLRLR_ok : blockLRLR.all Quick14.good = true := by
  rw [blockLRLR, List.all_append, Extra14B0008_ok, Extra14B0009_ok]; rfl
def blockLRL := Extra14B0007 ++ blockLRLR
theorem blockLRL_ok : blockLRL.all Quick14.good = true := by
  rw [blockLRL, List.all_append, Extra14B0007_ok, blockLRLR_ok]; rfl
def blockLRRL := Extra14B0010 ++ Extra14B0011
theorem blockLRRL_ok : blockLRRL.all Quick14.good = true := by
  rw [blockLRRL, List.all_append, Extra14B0010_ok, Extra14B0011_ok]; rfl
def blockLRRR := Extra14B0012 ++ Extra14B0013
theorem blockLRRR_ok : blockLRRR.all Quick14.good = true := by
  rw [blockLRRR, List.all_append, Extra14B0012_ok, Extra14B0013_ok]; rfl
def blockLRR := blockLRRL ++ blockLRRR
theorem blockLRR_ok : blockLRR.all Quick14.good = true := by
  rw [blockLRR, List.all_append, blockLRRL_ok, blockLRRR_ok]; rfl
def blockLR := blockLRL ++ blockLRR
theorem blockLR_ok : blockLR.all Quick14.good = true := by
  rw [blockLR, List.all_append, blockLRL_ok, blockLRR_ok]; rfl
def blockL := blockLL ++ blockLR
theorem blockL_ok : blockL.all Quick14.good = true := by
  rw [blockL, List.all_append, blockLL_ok, blockLR_ok]; rfl
def blockRLLR := Extra14B0015 ++ Extra14B0016
theorem blockRLLR_ok : blockRLLR.all Quick14.good = true := by
  rw [blockRLLR, List.all_append, Extra14B0015_ok, Extra14B0016_ok]; rfl
def blockRLL := Extra14B0014 ++ blockRLLR
theorem blockRLL_ok : blockRLL.all Quick14.good = true := by
  rw [blockRLL, List.all_append, Extra14B0014_ok, blockRLLR_ok]; rfl
def blockRLRL := Extra14B0017 ++ Extra14B0018
theorem blockRLRL_ok : blockRLRL.all Quick14.good = true := by
  rw [blockRLRL, List.all_append, Extra14B0017_ok, Extra14B0018_ok]; rfl
def blockRLRR := Extra14B0019 ++ Extra14B0020
theorem blockRLRR_ok : blockRLRR.all Quick14.good = true := by
  rw [blockRLRR, List.all_append, Extra14B0019_ok, Extra14B0020_ok]; rfl
def blockRLR := blockRLRL ++ blockRLRR
theorem blockRLR_ok : blockRLR.all Quick14.good = true := by
  rw [blockRLR, List.all_append, blockRLRL_ok, blockRLRR_ok]; rfl
def blockRL := blockRLL ++ blockRLR
theorem blockRL_ok : blockRL.all Quick14.good = true := by
  rw [blockRL, List.all_append, blockRLL_ok, blockRLR_ok]; rfl
def blockRRLL := Extra14B0021 ++ Extra14B0022
theorem blockRRLL_ok : blockRRLL.all Quick14.good = true := by
  rw [blockRRLL, List.all_append, Extra14B0021_ok, Extra14B0022_ok]; rfl
def blockRRLR := Extra14B0023 ++ Extra14B0024
theorem blockRRLR_ok : blockRRLR.all Quick14.good = true := by
  rw [blockRRLR, List.all_append, Extra14B0023_ok, Extra14B0024_ok]; rfl
def blockRRL := blockRRLL ++ blockRRLR
theorem blockRRL_ok : blockRRL.all Quick14.good = true := by
  rw [blockRRL, List.all_append, blockRRLL_ok, blockRRLR_ok]; rfl
def blockRRRL := Extra14B0025 ++ Extra14B0026
theorem blockRRRL_ok : blockRRRL.all Quick14.good = true := by
  rw [blockRRRL, List.all_append, Extra14B0025_ok, Extra14B0026_ok]; rfl
def blockRRRR := Extra14B0027 ++ Extra14B0028
theorem blockRRRR_ok : blockRRRR.all Quick14.good = true := by
  rw [blockRRRR, List.all_append, Extra14B0027_ok, Extra14B0028_ok]; rfl
def blockRRR := blockRRRL ++ blockRRRR
theorem blockRRR_ok : blockRRR.all Quick14.good = true := by
  rw [blockRRR, List.all_append, blockRRRL_ok, blockRRRR_ok]; rfl
def blockRR := blockRRL ++ blockRRR
theorem blockRR_ok : blockRR.all Quick14.good = true := by
  rw [blockRR, List.all_append, blockRRL_ok, blockRRR_ok]; rfl
def blockR := blockRL ++ blockRR
theorem blockR_ok : blockR.all Quick14.good = true := by
  rw [blockR, List.all_append, blockRL_ok, blockRR_ok]; rfl
def block := blockL ++ blockR
theorem block_ok : block.all Quick14.good = true := by
  rw [block, List.all_append, blockL_ok, blockR_ok]; rfl
def table := block
theorem table_ok : table.all Quick14.good = true := block_ok
theorem count : table.length = 2744 := by decide +kernel
end Core14.Extra
