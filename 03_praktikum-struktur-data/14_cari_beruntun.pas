program CariBeruntun;
uses crt;
const
  A: array[1..5] of integer = (75, 73, 78, 81, 80);

var
  i, x, indeks: integer;

begin
  clrscr;
  Write('Masukkan nilai yang akan dicari: ');
  ReadLn(x);

  indeks := 0;
  for i := 1 to Length(A) do
    if A[i] = x then
    begin
      indeks := i;
      Break;
    end;

  if indeks <> 0 then
    Writeln(x, ' ditemukan pada indeks ke-', indeks)
  else
    Writeln(x, ' tidak ditemukan dalam array.');
  readln;
end.
