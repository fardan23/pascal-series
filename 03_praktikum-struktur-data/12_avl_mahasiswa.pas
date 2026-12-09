program AVLMahasiswa;

type
  PNode = ^TNode;
  TNode = record
    id: Integer;
    kiri, kanan: PNode;
  end;

var
  root, n1, n2, n3: PNode;

function RotasiKanan(y: PNode): PNode;
var
  x: PNode;
begin
  x := y^.kiri;
  y^.kiri := x^.kanan;
  x^.kanan := y;
  RotasiKanan := x;
end;

procedure Cetak(root: PNode);
begin
  if root <> nil then
  begin
    Cetak(root^.kiri);
    Write(root^.id, ' ');
    Cetak(root^.kanan);
  end;
end;

begin
  { Simulasi 3 node ID Mahasiswa miring ke kiri (30 -> 20 -> 10) }

  New(n1);
  n1^.id := 30;
  n1^.kiri := nil;
  n1^.kanan := nil;

  New(n2);
  n2^.id := 20;
  n2^.kiri := nil;
  n2^.kanan := nil;

  New(n3);
  n3^.id := 10;
  n3^.kiri := nil;
  n3^.kanan := nil;

  { Dihubungkan secara manual miring ke kiri }
  n1^.kiri := n2;
  n2^.kiri := n3;

  { Rotasi kanan pada AVL Tree }
  root := RotasiKanan(n1);

  writeln('=== KASUS NYATA: AVL TREE ID MAHASISWA ===');
  write('Hasil Setelah Rotasi (Terurut): ');
  Cetak(root);
  writeln;

  readln;
end.