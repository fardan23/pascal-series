program BinarySearchTree;
uses crt;
type
  PNode = ^TNode;
  TNode = record
    data: integer;
    kiri, kanan: PNode;
  end;

var
  akar: PNode;
  nilai: integer;
  pilihan: integer;

procedure Sisipkan(var t: PNode; x: integer);
begin
  if t = nil then
  begin
    New(t);
    t^.data := x;
    t^.kiri := nil;
    t^.kanan := nil;
  end
  else if x < t^.data then
    Sisipkan(t^.kiri, x)
  else
    Sisipkan(t^.kanan, x);
end;

procedure Inorder(t: PNode);
begin
  if t <> nil then
  begin
    Inorder(t^.kiri);
    Write(t^.data, ' ');
    Inorder(t^.kanan);
  end;
end;

procedure Preorder(t: PNode);
begin
  if t <> nil then
  begin
    Write(t^.data, ' ');
    Preorder(t^.kiri);
    Preorder(t^.kanan);
  end;
end;

procedure Postorder(t: PNode);
begin
  if t <> nil then
  begin
    Postorder(t^.kiri);
    Postorder(t^.kanan);
    Write(t^.data, ' ');
  end;
end;

procedure HapusPohon(var t: PNode);
begin
  if t <> nil then
  begin
    HapusPohon(t^.kiri);
    HapusPohon(t^.kanan);
    Dispose(t);
    t := nil;
  end;
end;

begin
  clrscr;
  akar := nil;
  Writeln('Masukkan bilangan untuk membentuk Binary Search Tree.');
  Writeln('Masukkan 0 untuk mengakhiri input.');

  repeat
    Write('Data: ');
    ReadLn(nilai);
    if nilai <> 0 then Sisipkan(akar, nilai);
  until nilai = 0;

  repeat
    Writeln;
    Writeln('=== MENU TRAVERSAL ===');
    Writeln('1. Inorder');
    Writeln('2. Preorder');
    Writeln('3. Postorder');
    Writeln('4. Keluar');
    Write('Pilihan: ');
    ReadLn(pilihan);

    case pilihan of
      1: begin Write('Inorder   : '); Inorder(akar); Writeln; end;
      2: begin Write('Preorder  : '); Preorder(akar); Writeln; end;
      3: begin Write('Postorder : '); Postorder(akar); Writeln; end;
      4: Writeln('Program selesai.');
    else
      Writeln('Pilihan tidak valid.');
    end;
  until pilihan = 4;

  HapusPohon(akar);
  readln;
end.
