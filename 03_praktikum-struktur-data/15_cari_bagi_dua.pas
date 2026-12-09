program CariBagiDua;
uses crt;
const
  A: array[1..14] of integer =
    (10, 12, 14, 15, 16, 18, 19, 20, 22, 24, 25, 26, 28, 29);

var
  awal, akhir, tengah, x: integer;
  ketemu: boolean;

begin
  clrscr;
  Write('Masukkan nilai yang akan dicari: ');
  ReadLn(x);

  awal := Low(A);
  akhir := High(A);
  ketemu := False;
  tengah := 0;

  while (awal <= akhir) and (not ketemu) do
  begin
    tengah := (awal + akhir) div 2;

    if A[tengah] = x then
      ketemu := True
    else if A[tengah] < x then
      awal := tengah + 1
    else
      akhir := tengah - 1;
  end;

  if ketemu then
    Writeln(x, ' ditemukan pada indeks ke-', tengah)
  else
    Writeln(x, ' tidak ditemukan.');
  readln;
end.
