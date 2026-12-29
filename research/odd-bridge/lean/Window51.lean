import Band51At1958
import Band51At1959
import Band51At1960
import Band51At1961
import Band51At1962
import Band51At1963
import Band51At1964
import Band51At1965
import Band51At1966
import Band51At1967
import Band51At1968
import Band51At1969
import Band51At1970
import Band51At1971
import Band51At1972
import Band51At1973
import Band51At1974
import Band51At1975
import Band51At1976
import Band51At1977
import Band51At1978
import Band51At1979
import Band51At1980
import Band51At1981
import Band51At1982
import Band51At1983
import Band51At1984
import Band51At1985
import Band51At1986
import Band51At1987
import Band51At1988
import Band51At1989
import Band51At1990
import Band51At1991
import Band51At1992
import Band51At1993
import Band51At1994
import Band51At1995
import Band51At1996
import Band51At1997
import Band51At1998

namespace NumberCube

set_option maxHeartbeats 8000000 in
theorem window51 (a : ℤ) (lo : 1958 ≤ endStart 51 a) (hi : endStart 51 a ≤ 1998) :
    IsLeast (fixedSupport 51 a)
      (if endStart 51 a ≤ 1971 then 3903 else if endStart 51 a ≤ 1985 then 3904 else 3905) := by
  have base : IsLeast (fixedSupport 51 a) (correctedFloor 51 a) := by
    have h : endStart 51 a ∈ ([1958, 1959, 1960, 1961, 1962, 1963, 1964, 1965, 1966, 1967, 1968, 1969, 1970, 1971, 1972, 1973, 1974, 1975, 1976, 1977, 1978, 1979, 1980, 1981, 1982, 1983, 1984, 1985, 1986, 1987, 1988, 1989, 1990, 1991, 1992, 1993, 1994, 1995, 1996, 1997, 1998] : List ℤ) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have reflected : IsLeast (fixedSupport 51 (endStart 51 a)) (correctedFloor 51 (endStart 51 a)) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with h1958 | h1959 | h1960 | h1961 | h1962 | h1963 | h1964 | h1965 | h1966 | h1967 | h1968 | h1969 | h1970 | h1971 | h1972 | h1973 | h1974 | h1975 | h1976 | h1977 | h1978 | h1979 | h1980 | h1981 | h1982 | h1983 | h1984 | h1985 | h1986 | h1987 | h1988 | h1989 | h1990 | h1991 | h1992 | h1993 | h1994 | h1995 | h1996 | h1997 | h1998
      · rw [h1958]
        exact Band51At1958.sharp
      · rw [h1959]
        exact Band51At1959.sharp
      · rw [h1960]
        exact Band51At1960.sharp
      · rw [h1961]
        exact Band51At1961.sharp
      · rw [h1962]
        exact Band51At1962.sharp
      · rw [h1963]
        exact Band51At1963.sharp
      · rw [h1964]
        exact Band51At1964.sharp
      · rw [h1965]
        exact Band51At1965.sharp
      · rw [h1966]
        exact Band51At1966.sharp
      · rw [h1967]
        exact Band51At1967.sharp
      · rw [h1968]
        exact Band51At1968.sharp
      · rw [h1969]
        exact Band51At1969.sharp
      · rw [h1970]
        exact Band51At1970.sharp
      · rw [h1971]
        exact Band51At1971.sharp
      · rw [h1972]
        exact Band51At1972.sharp
      · rw [h1973]
        exact Band51At1973.sharp
      · rw [h1974]
        exact Band51At1974.sharp
      · rw [h1975]
        exact Band51At1975.sharp
      · rw [h1976]
        exact Band51At1976.sharp
      · rw [h1977]
        exact Band51At1977.sharp
      · rw [h1978]
        exact Band51At1978.sharp
      · rw [h1979]
        exact Band51At1979.sharp
      · rw [h1980]
        exact Band51At1980.sharp
      · rw [h1981]
        exact Band51At1981.sharp
      · rw [h1982]
        exact Band51At1982.sharp
      · rw [h1983]
        exact Band51At1983.sharp
      · rw [h1984]
        exact Band51At1984.sharp
      · rw [h1985]
        exact Band51At1985.sharp
      · rw [h1986]
        exact Band51At1986.sharp
      · rw [h1987]
        exact Band51At1987.sharp
      · rw [h1988]
        exact Band51At1988.sharp
      · rw [h1989]
        exact Band51At1989.sharp
      · rw [h1990]
        exact Band51At1990.sharp
      · rw [h1991]
        exact Band51At1991.sharp
      · rw [h1992]
        exact Band51At1992.sharp
      · rw [h1993]
        exact Band51At1993.sharp
      · rw [h1994]
        exact Band51At1994.sharp
      · rw [h1995]
        exact Band51At1995.sharp
      · rw [h1996]
        exact Band51At1996.sharp
      · rw [h1997]
        exact Band51At1997.sharp
      · rw [h1998]
        exact Band51At1998.sharp
    rw [folded 51 a]
    have e : endStart 51 (endStart 51 a) = endStart 51 a := by
      unfold endStart
      omega
    unfold correctedFloor allowance at reflected ⊢
    rw [e] at reflected
    exact reflected
  have val : correctedFloor 51 a =
      (if endStart 51 a ≤ 1971 then 3903 else if endStart 51 a ≤ 1985 then 3904 else 3905) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

end NumberCube
