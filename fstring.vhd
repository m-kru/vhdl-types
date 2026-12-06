-- SPDX-License-Identifier: MIT
-- https://github.com/m-kru/vhdl-amba5
-- Copyright (c) 2026 Michał Kruszewski

-- The fstring package contains string subtypes with fixed capacity.
-- The logical string ends at the first NUL, or at capacity if no NUL is present.
package fstring is

  --
  -- Fixed string subtypes
  --

  subtype fstr32_t   is string(1 to   32);
  subtype fstr64_t   is string(1 to   64);
  subtype fstr128_t  is string(1 to  128);
  subtype fstr256_t  is string(1 to  256);
  subtype fstr512_t  is string(1 to  512);
  subtype fstr1024_t is string(1 to 1024);

  --
  -- Null fixed string constants
  --

  constant NULL_FSTR32   : fstr32_t   := (others => NUL);
  constant NULL_FSTR64   : fstr64_t   := (others => NUL);
  constant NULL_FSTR128  : fstr128_t  := (others => NUL);
  constant NULL_FSTR256  : fstr256_t  := (others => NUL);
  constant NULL_FSTR512  : fstr512_t  := (others => NUL);
  constant NULL_FSTR1024 : fstr1024_t := (others => NUL);

  -- Returns the number of characters before the first NUL.
  function len (str : string) return natural;

  -- Returns the characters before the first NUL as a 1-based string.
  function to_string (str : string) return string;

  -- Creates or resizes a fixed string, padding with NUL up to its capacity.
  -- A logical string longer than the target capacity results with failure.
  function to_fstr32   (str : string) return fstr32_t;
  function to_fstr64   (str : string) return fstr64_t;
  function to_fstr128  (str : string) return fstr128_t;
  function to_fstr256  (str : string) return fstr256_t;
  function to_fstr512  (str : string) return fstr512_t;
  function to_fstr1024 (str : string) return fstr1024_t;

end package;


package body fstring is

  function make_impl (str : string; cap : positive) return string is
    variable s : string(1 to cap) := (others => NUL);
    variable s_idx : positive := s'low;
  begin
    for i in str'range loop
      exit when str(i) = NUL;
      assert s_idx <= s'high
        report "fstring: string length exceeds capacity (" & integer'image(cap) & ")"
        severity failure;
      s(s_idx) := str(i);
      s_idx := s_idx + 1;
    end loop;
    return s;
  end function;


  function len (str : string) return natural is
    variable l : natural := 0;
  begin
    for i in str'range loop
      if str(i) = NUL then
        return l;
      end if;
      l := l + 1;
    end loop;
    return l;
  end function;


  function to_string (str : string) return string is
    alias normalized : string(1 to str'length) is str;
  begin
    return normalized(1 to len(str));
  end function;


  function to_fstr32 (str : string) return fstr32_t is
  begin
    return make_impl(str, fstr32_t'length);
  end function;


  function to_fstr64 (str : string) return fstr64_t is
  begin
    return make_impl(str, fstr64_t'length);
  end function;


  function to_fstr128 (str : string) return fstr128_t is
  begin
    return make_impl(str, fstr128_t'length);
  end function;


  function to_fstr256 (str : string) return fstr256_t is
  begin
    return make_impl(str, fstr256_t'length);
  end function;


  function to_fstr512 (str : string) return fstr512_t is
  begin
    return make_impl(str, fstr512_t'length);
  end function;


  function to_fstr1024 (str : string) return fstr1024_t is
  begin
    return make_impl(str, fstr1024_t'length);
  end function;


end package body;
