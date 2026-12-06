-- SPDX-License-Identifier: MIT
-- https://github.com/m-kru/vhdl-amba5
-- Copyright (c) 2026 Michał Kruszewski

-- The fstring package contains string types with fixed capacity.
-- The logical string ends at the first NUL, or at capacity if no NUL is present.
package fstring is

  --
  -- Fixed string types
  --

  type fstr32_t   is array (1 to   32) of character;
  type fstr64_t   is array (1 to   64) of character;
  type fstr128_t  is array (1 to  128) of character;
  type fstr256_t  is array (1 to  256) of character;
  type fstr512_t  is array (1 to  512) of character;
  type fstr1024_t is array (1 to 1024) of character;

  --
  -- Null fixed string constants
  --

  constant NULL_FSTR32   : fstr32_t   := (others => NUL);
  constant NULL_FSTR64   : fstr64_t   := (others => NUL);
  constant NULL_FSTR128  : fstr128_t  := (others => NUL);
  constant NULL_FSTR256  : fstr256_t  := (others => NUL);
  constant NULL_FSTR512  : fstr512_t  := (others => NUL);
  constant NULL_FSTR1024 : fstr1024_t := (others => NUL);

  --
  -- Functions for creating fixed strings from string type
  --

  function make (str : string) return fstr32_t;
  function make (str : string) return fstr64_t;
  function make (str : string) return fstr128_t;
  function make (str : string) return fstr256_t;
  function make (str : string) return fstr512_t;
  function make (str : string) return fstr1024_t;

  --
  -- Functions returning length of string hold in fixed strings
  --

  function len (str : fstr32_t)   return natural;
  function len (str : fstr64_t)   return natural;
  function len (str : fstr128_t)  return natural;
  function len (str : fstr256_t)  return natural;
  function len (str : fstr512_t)  return natural;
  function len (str : fstr1024_t) return natural;

  --
  -- Functions converting to standard string type
  --

  function to_string (str : fstr32_t)   return string;
  function to_string (str : fstr64_t)   return string;
  function to_string (str : fstr128_t)  return string;
  function to_string (str : fstr256_t)  return string;
  function to_string (str : fstr512_t)  return string;
  function to_string (str : fstr1024_t) return string;

  --
  -- Functions converting between string types
  --

  function to_fstr32 (str : fstr64_t)   return fstr32_t;
  function to_fstr32 (str : fstr128_t)  return fstr32_t;
  function to_fstr32 (str : fstr256_t)  return fstr32_t;
  function to_fstr32 (str : fstr512_t)  return fstr32_t;
  function to_fstr32 (str : fstr1024_t) return fstr32_t;

  function to_fstr64 (str : fstr32_t)   return fstr64_t;
  function to_fstr64 (str : fstr128_t)  return fstr64_t;
  function to_fstr64 (str : fstr256_t)  return fstr64_t;
  function to_fstr64 (str : fstr512_t)  return fstr64_t;
  function to_fstr64 (str : fstr1024_t) return fstr64_t;

  function to_fstr128 (str : fstr32_t)   return fstr128_t;
  function to_fstr128 (str : fstr64_t)   return fstr128_t;
  function to_fstr128 (str : fstr256_t)  return fstr128_t;
  function to_fstr128 (str : fstr512_t)  return fstr128_t;
  function to_fstr128 (str : fstr1024_t) return fstr128_t;

  function to_fstr256 (str : fstr32_t)   return fstr256_t;
  function to_fstr256 (str : fstr64_t)   return fstr256_t;
  function to_fstr256 (str : fstr128_t)  return fstr256_t;
  function to_fstr256 (str : fstr512_t)  return fstr256_t;
  function to_fstr256 (str : fstr1024_t) return fstr256_t;

  function to_fstr512 (str : fstr32_t)   return fstr512_t;
  function to_fstr512 (str : fstr64_t)   return fstr512_t;
  function to_fstr512 (str : fstr128_t)  return fstr512_t;
  function to_fstr512 (str : fstr256_t)  return fstr512_t;
  function to_fstr512 (str : fstr1024_t) return fstr512_t;

  function to_fstr1024 (str : fstr32_t)  return fstr1024_t;
  function to_fstr1024 (str : fstr64_t)  return fstr1024_t;
  function to_fstr1024 (str : fstr128_t) return fstr1024_t;
  function to_fstr1024 (str : fstr256_t) return fstr1024_t;
  function to_fstr1024 (str : fstr512_t) return fstr1024_t;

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


  function len_impl (str : string) return natural is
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


  function to_string_impl (str : string) return string is
    constant l : natural := len_impl(str);
    variable s : string(1 to l);
  begin
    for i in 1 to l loop
      s(i) := str(str'low + i - 1);
    end loop;
    return s;
  end function;


  function make (str : string) return fstr32_t is
  begin
    return fstr32_t(make_impl(str, fstr32_t'length));
  end function;


  function make (str : string) return fstr64_t is
  begin
    return fstr64_t(make_impl(str, fstr64_t'length));
  end function;


  function make (str : string) return fstr128_t is
  begin
    return fstr128_t(make_impl(str, fstr128_t'length));
  end function;


  function make (str : string) return fstr256_t is
  begin
    return fstr256_t(make_impl(str, fstr256_t'length));
  end function;


  function make (str : string) return fstr512_t is
  begin
    return fstr512_t(make_impl(str, fstr512_t'length));
  end function;


  function make (str : string) return fstr1024_t is
  begin
    return fstr1024_t(make_impl(str, fstr1024_t'length));
  end function;


  function len (str : fstr32_t) return natural is
  begin
    return len_impl(string(str));
  end function;


  function len (str : fstr64_t) return natural is
  begin
    return len_impl(string(str));
  end function;


  function len (str : fstr128_t) return natural is
  begin
    return len_impl(string(str));
  end function;


  function len (str : fstr256_t) return natural is
  begin
    return len_impl(string(str));
  end function;


  function len (str : fstr512_t) return natural is
  begin
    return len_impl(string(str));
  end function;


  function len (str : fstr1024_t) return natural is
  begin
    return len_impl(string(str));
  end function;


  function to_string (str : fstr32_t) return string is
  begin
    return to_string_impl(string(str));
  end function;


  function to_string (str : fstr64_t) return string is
  begin
    return to_string_impl(string(str));
  end function;


  function to_string (str : fstr128_t) return string is
  begin
    return to_string_impl(string(str));
  end function;


  function to_string (str : fstr256_t) return string is
  begin
    return to_string_impl(string(str));
  end function;


  function to_string (str : fstr512_t) return string is
  begin
    return to_string_impl(string(str));
  end function;


  function to_string (str : fstr1024_t) return string is
  begin
    return to_string_impl(string(str));
  end function;


  function to_fstr32 (str : fstr64_t) return fstr32_t is
  begin
    return fstr32_t(make_impl(string(str), fstr32_t'length));
  end function;


  function to_fstr32 (str : fstr128_t) return fstr32_t is
  begin
    return fstr32_t(make_impl(string(str), fstr32_t'length));
  end function;


  function to_fstr32 (str : fstr256_t) return fstr32_t is
  begin
    return fstr32_t(make_impl(string(str), fstr32_t'length));
  end function;


  function to_fstr32 (str : fstr512_t) return fstr32_t is
  begin
    return fstr32_t(make_impl(string(str), fstr32_t'length));
  end function;


  function to_fstr32 (str : fstr1024_t) return fstr32_t is
  begin
    return fstr32_t(make_impl(string(str), fstr32_t'length));
  end function;


  function to_fstr64 (str : fstr32_t) return fstr64_t is
  begin
    return fstr64_t(make_impl(string(str), fstr64_t'length));
  end function;


  function to_fstr64 (str : fstr128_t) return fstr64_t is
  begin
    return fstr64_t(make_impl(string(str), fstr64_t'length));
  end function;


  function to_fstr64 (str : fstr256_t) return fstr64_t is
  begin
    return fstr64_t(make_impl(string(str), fstr64_t'length));
  end function;


  function to_fstr64 (str : fstr512_t) return fstr64_t is
  begin
    return fstr64_t(make_impl(string(str), fstr64_t'length));
  end function;


  function to_fstr64 (str : fstr1024_t) return fstr64_t is
  begin
    return fstr64_t(make_impl(string(str), fstr64_t'length));
  end function;


  function to_fstr128 (str : fstr32_t) return fstr128_t is
  begin
    return fstr128_t(make_impl(string(str), fstr128_t'length));
  end function;


  function to_fstr128 (str : fstr64_t) return fstr128_t is
  begin
    return fstr128_t(make_impl(string(str), fstr128_t'length));
  end function;


  function to_fstr128 (str : fstr256_t) return fstr128_t is
  begin
    return fstr128_t(make_impl(string(str), fstr128_t'length));
  end function;


  function to_fstr128 (str : fstr512_t) return fstr128_t is
  begin
    return fstr128_t(make_impl(string(str), fstr128_t'length));
  end function;


  function to_fstr128 (str : fstr1024_t) return fstr128_t is
  begin
    return fstr128_t(make_impl(string(str), fstr128_t'length));
  end function;


  function to_fstr256 (str : fstr32_t) return fstr256_t is
  begin
    return fstr256_t(make_impl(string(str), fstr256_t'length));
  end function;


  function to_fstr256 (str : fstr64_t) return fstr256_t is
  begin
    return fstr256_t(make_impl(string(str), fstr256_t'length));
  end function;


  function to_fstr256 (str : fstr128_t) return fstr256_t is
  begin
    return fstr256_t(make_impl(string(str), fstr256_t'length));
  end function;


  function to_fstr256 (str : fstr512_t) return fstr256_t is
  begin
    return fstr256_t(make_impl(string(str), fstr256_t'length));
  end function;


  function to_fstr256 (str : fstr1024_t) return fstr256_t is
  begin
    return fstr256_t(make_impl(string(str), fstr256_t'length));
  end function;


  function to_fstr512 (str : fstr32_t) return fstr512_t is
  begin
    return fstr512_t(make_impl(string(str), fstr512_t'length));
  end function;


  function to_fstr512 (str : fstr64_t) return fstr512_t is
  begin
    return fstr512_t(make_impl(string(str), fstr512_t'length));
  end function;


  function to_fstr512 (str : fstr128_t) return fstr512_t is
  begin
    return fstr512_t(make_impl(string(str), fstr512_t'length));
  end function;


  function to_fstr512 (str : fstr256_t) return fstr512_t is
  begin
    return fstr512_t(make_impl(string(str), fstr512_t'length));
  end function;


  function to_fstr512 (str : fstr1024_t) return fstr512_t is
  begin
    return fstr512_t(make_impl(string(str), fstr512_t'length));
  end function;


  function to_fstr1024 (str : fstr32_t) return fstr1024_t is
  begin
    return fstr1024_t(make_impl(string(str), fstr1024_t'length));
  end function;


  function to_fstr1024 (str : fstr64_t) return fstr1024_t is
  begin
    return fstr1024_t(make_impl(string(str), fstr1024_t'length));
  end function;


  function to_fstr1024 (str : fstr128_t) return fstr1024_t is
  begin
    return fstr1024_t(make_impl(string(str), fstr1024_t'length));
  end function;


  function to_fstr1024 (str : fstr256_t) return fstr1024_t is
  begin
    return fstr1024_t(make_impl(string(str), fstr1024_t'length));
  end function;


  function to_fstr1024 (str : fstr512_t) return fstr1024_t is
  begin
    return fstr1024_t(make_impl(string(str), fstr1024_t'length));
  end function;


end package body;
