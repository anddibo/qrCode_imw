unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    img1: TImage;
    btnGerar: TButton;
    btnSalvar: TButton;
    procedure btnGerarClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  FMXDelphiZXIngQRCode;

{$R *.dfm}

procedure TForm1.btnGerarClick(Sender: TObject);
var
  QR: TDelphiZXingQRCode;
  Scale, x, y: Integer;
  R: TRect;
begin
  QR := TDelphiZXingQRCode.Create;
  try
    QR.Data := 'https://www.instagram.com/imwchapadao/';
    QR.QuietZone := 4;

    Scale := 8;  // << aumento do tamanho

    img1.Picture.Bitmap.SetSize(QR.Rows * Scale, QR.Columns * Scale);
    img1.Picture.Bitmap.Canvas.Brush.Color := clWhite;
    img1.Picture.Bitmap.Canvas.FillRect(Rect(0, 0, img1.Width, img1.Height));

    img1.Picture.Bitmap.Canvas.Brush.Color := clBlack;

    for y := 0 to QR.Columns - 1 do
      for x := 0 to QR.Rows - 1 do
        if QR.IsBlack[x, y] then
        begin
          R := Rect(
            x * Scale,
            y * Scale,
            (x + 1) * Scale,
            (y + 1) * Scale
          );
          img1.Picture.Bitmap.Canvas.FillRect(R);
        end;

  finally
    QR.Free;
  end;
end;

procedure TForm1.btnSalvarClick(Sender: TObject);
begin
  img1.Picture.Bitmap.SaveToFile('C:\temp\QrCode.bmp');
  ShowMessage('Imagem salva.');
end;

end.
