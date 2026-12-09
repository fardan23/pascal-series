program SelectionSort;
uses crt;
var
  data: array[1..100] of integer;
  n, i, j, indeksMin, sementara: integer;

begin
  clrscr;
  Write('Berapa jumlah data (1-100)? ');
  ReadLn(n);

  if (n < 1) or (n > 100) then
  begin
    Writeln('Jumlah data harus antara 1 dan 100.');
    Halt;
  end;

  for i := 1 to n do
  begin
    Write('Masukkan data ke-', i, ': ');
    ReadLn(data[i]);
  end;

  for i := 1 to n - 1 do
  begin
    indeksMin := i;
    for j := i + 1 to n do
      if data[j] < data[indeksMin] then
        indeksMin := j;

    sementara := data[i];
    data[i] := data[indeksMin];
    data[indeksMin] := sementara;
  end;

  Writeln;
  Writeln('Data setelah diurutkan (Selection Sort):');
  for i := 1 to n do
    Writeln('Elemen ke-', i, ' = ', data[i]);
  readln;
end.
