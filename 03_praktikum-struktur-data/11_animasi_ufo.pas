program AnimasiUFO;

uses crt;

var
  x, y, dx, dy: integer;
  lebar, tinggi: integer;
  tombol: char;

begin
  Randomize;
  lebar := 80;
  tinggi := 25;
  x := 2;
  y := 2;
  dx := 1;
  dy := 1;

  ClrScr;
  Writeln('Animasi UFO sederhana dalam mode teks.');
  Writeln('Tekan sembarang tombol untuk berhenti.');

  repeat
    GotoXY(x, y);
    Write('     ');
    x := x + dx;
    y := y + dy;

    if (x <= 1) or (x >= lebar - 5) then dx := -dx;
    if (y <= 3) or (y >= tinggi) then dy := -dy;

    GotoXY(x, y);
    TextColor(LightCyan);
    Write('<UFO>');
    TextColor(White);
    Delay(80);
  until KeyPressed;

  tombol := ReadKey;
  ClrScr;
  Writeln('Animasi dihentikan.');
end.
