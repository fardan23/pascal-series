program BubbleSort;
uses crt;
var
  data: array[1..100] of integer;
  n, i, j, sementara: integer;

begin
  clrscr;
  Write('Berapa jumlah elemen array (1-100)? ');
  ReadLn(n);

  if (n < 1) or (n > 100) then
  begin
    Writeln('Jumlah elemen harus antara 1 dan 100.');
    Halt;
  end;

  for i := 1 to n do
  begin
    Write('Data ke-', i, ': ');
    ReadLn(data[i]);
  end;

  Writeln;
  Write('Sebelum diurutkan: ');
  for i := 1 to n do Write(data[i], ' ');
  Writeln;

  for i := 1 to n - 1 do
  begin
    for j := n downto i + 1 do
      if data[j] < data[j - 1] then
      begin
        sementara := data[j];
        data[j] := data[j - 1];
        data[j - 1] := sementara;
      end;

    Write('Hasil langkah ke-', i, ': ');
    for j := 1 to n do Write(data[j], ' ');
    Writeln;
  end;

  Write('Hasil akhir Bubble Sort: ');
  for i := 1 to n do Write(data[i], ' ');
  Writeln;
  readln;
end.
