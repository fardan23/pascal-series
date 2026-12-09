program GraphTempat;
const
  n = 4;
var
  graph: array[1..n, 1..n] of integer;
  i, j: integer;
begin
  { Semua jarak awal = 0 }
  for i := 1 to n do
    for j := 1 to n do
      graph[i,j] := 0;

  { 1 = Rumah, 2 = Sekolah, 3 = Pasar, 4 = Kampus }
  graph[1,2] := 5;  { Rumah - Sekolah }
  graph[1,3] := 3;  { Rumah - Pasar }
  graph[1,4] := 7;  { Rumah - Kampus }
  graph[3,4] := 2;  { Pasar - Kampus }
  graph[2,4] := 4;  { Sekolah - Kampus }

  { Karena jalannya dua arah }
  graph[2,1] := 5;
  graph[3,1] := 3;
  graph[4,1] := 7;
  graph[4,3] := 2;
  graph[4,2] := 4;

  writeln('Matriks Graph Jarak:');
  writeln;

  for i := 1 to n do
  begin
    for j := 1 to n do
      write(graph[i,j]:3);
    writeln;
  end;

  readln;
end.