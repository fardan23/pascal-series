program BinarySearchDenganProcedure;
uses crt;

const
  A: array[1..14] of integer =
    (10, 12, 14, 15, 16, 18, 19, 20, 22, 24, 25, 26, 28, 29);

procedure CariBagiDua(const data: array of integer; x: integer;
  var indeks: integer);
var
  awal, akhir, tengah: integer;
begin
  clrscr;
  awal := Low(data);
  akhir := High(data);
  indeks := -1;

  while awal <= akhir do
  begin
    tengah := (awal + akhir) div 2;

    if data[tengah] = x then
    begin
      indeks := tengah;
      Exit;
    end
    else if data[tengah] < x then
      awal := tengah + 1
    else
      akhir := tengah - 1;
  end;
end;

var
  x, indeks: integer;

begin
  Write('Masukkan nilai yang akan dicari: ');
  ReadLn(x);

  CariBagiDua(A, x, indeks);

  if indeks >= 0 then
    Writeln(x, ' ditemukan pada indeks ke-', indeks + 1)
  else
    Writeln(x, ' tidak ditemukan.');
  readln;
end.
