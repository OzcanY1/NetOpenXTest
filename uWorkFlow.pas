unit uWorkFlow;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, NetopenX50_TLB;

type
  TForm2 = class(TForm)
    edtSirket: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtUser: TEdit;
    Label3: TLabel;
    edtPass: TEdit;
    btnbaglan: TButton;
    btnOnay: TButton;
    LabelSirket: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    Edit10: TEdit;
    procedure btnbaglanClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnOnayClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  Kernel: IKernel;
  Sirket: ISirket;

implementation

{$R *.dfm}

procedure TForm2.btnbaglanClick(Sender: TObject);
Begin
///Sirket := Kernel.yeniSirket(vtMSSQL,'RODA2012', 'TEMELSET', '', 'Netsis','1', 0);
  {
    . Yeni nesnelerin hepsi bu nesneden t�retilebilir
    ! Bu nesne her bir Application i�in bir kere yarat�lmal�d�r
    ! Bu nesnenin FreeNetsisLibrary yordam� uygulama ��k���nda �apr�lmal�d�r
  }
  // NetOpenX uygulamalar�nda kullan�lacak �rnek �irket ba�lant�s�
  Kernel := CoKernel.Create;
  LabelSirket.Caption:='';
  try
    Sirket := Kernel.yeniSirket(vtMSSQL,edtSirket.Text, 'TEMELSET', '', edtUser.Text,edtPass.Text,0);
    // GUVENLIK:=kernel.yeniNetGuvenlik;
    // Sirket.Kernel.yeniNetsisCore(.)
  except
    on E: Exception do
       Begin
        ShowMessage(E.Message+' : Login Hata');
        Exit;
       End;
  end;
  LabelSirket.Caption:=edtSirket.Text + ' Şirket Bağlı';
end;

procedure TForm2.btnOnayClick(Sender: TObject);
Var
  FWFTObj : WFTObject;
begin
    Try
        ShowMessage('Oany Başladı -1 ');
        FWFTObj := Kernel.yeniIsAkis(Sirket);
        FWFTObj.TransactSupport := False;
        Try
            //FWFTObj.NetsisTransaction(ttBaslat);
            FWFTObj.PATHKODU :='Siparis1';
            FWFTObj.ONAYNUMARASI :=1060;
            FWFTObj.ModulNo :=1;
            FWFTObj.ProgramNo :=8;
            FWFTObj.IncKeyNo := 1163;
            FWFTObj.DURUMU := wfdOnaylanmis;
            FWFTObj.Aciklama := 'OK';
            FWFTObj.KULLANICINO := 1;
            FWFTObj.DBOPTYPE :=wfproOnay ;// wfproInsert;
            FWFTObj.ILKACIKLAMA :='[Düzeltme] [Satýcý Sipariþleri] [Risk Onay:Hayýr] Cari Kodu:320011408 / Cari Ýsim:145 NOLU SINIRLI SORUMLU GEMLÝK TREYLER MOTORLU TAÞIYICILAR KOOPERATÝFÝ / Belge No:Z00000000000001 / Tutar:62917.72 TL / ';
            FWFTObj.WFONTABLES := 'TblSipamas,TblSipatra,TblSSatirAc';
            FWFTObj.WFPROCESSTYPE := wfproOnay;
            ShowMessage('Calistir');
            FWFTObj.Calistir;
            ShowMessage('Guncelle');
            FWFTObj.CIKISZAMANI := Date+Time;
            FWFTObj.KAPKULLANICINO := 1;
            ShowMessage('kayitDuzelt');
            FWFTObj.kayitDuzelt;

        Except
            On E:Exception Do
            Begin
                //FWFTObj.NetsisTransaction(ttGeriAl);
                ShowMessage(E.Message +#13#10+'D nen Hata1: '+Kernel.SonNetsisHata.Hata+#13#10 + ' Detay : ' + Kernel.SonNetsisHata.Detay);
                Exit;
            End;
        End;
        //FWFTObj.NetsisTransaction(ttBitir);
    Finally
        FWFTObj := nil;
        ShowMessage('OK1');
    End;
    {

    Try
        ShowMessage('Oany Başladı -2 ');
        FWFTObj := Kernel.yeniIsAkis(Sirket);
        FWFTObj.TransactSupport := False;
        Try
            //FWFTObj.NetsisTransaction(ttBaslat);
            FWFTObj.PATHKODU :='Siparis1';
            FWFTObj.ONAYNUMARASI :=1056;
            FWFTObj.ModulNo :=1;
            FWFTObj.ProgramNo :=8;
            FWFTObj.IncKeyNo := 1165;
            FWFTObj.DURUMU := wfdOnaylanmis;
            FWFTObj.Aciklama := 'OK';
            FWFTObj.KULLANICINO := 1;
            FWFTObj.DBOPTYPE :=wfproOnay ;// wfproInsert;
            FWFTObj.ILKACIKLAMA :='[Düzeltme] [Satýcý Sipariþleri] [Risk Onay:Hayýr] Cari Kodu:320011408 / Cari Ýsim:145 NOLU SINIRLI SORUMLU GEMLÝK TREYLER MOTORLU TAÞIYICILAR KOOPERATÝFÝ / Belge No:Z00000000000001 / Tutar:62917.72 TL / ';
            FWFTObj.WFONTABLES := 'TblSipamas,TblSipatra,TblSSatirAc';
            FWFTObj.WFPROCESSTYPE := wfproOnay;
            ShowMessage('Calistir');
            FWFTObj.Calistir;
            FWFTObj.CIKISZAMANI := Date+Time;
            FWFTObj.KAPKULLANICINO := 1;
            ShowMessage('kayitDuzelt');
            FWFTObj.kayitDuzelt;
        Except
            On E:Exception Do
            Begin
                //FWFTObj.NetsisTransaction(ttGeriAl);
                ShowMessage(E.Message +#13#10+'D nen Hata 2: '+Kernel.SonNetsisHata.Hata+#13#10 + ' Detay : ' + Kernel.SonNetsisHata.Detay);
                Exit;
            End;
        End;
        //FWFTObj.NetsisTransaction(ttBitir);
    Finally
        FWFTObj := nil;
        ShowMessage('OK 2');
    End;   }
end;

procedure TForm2.FormDestroy(Sender: TObject);
begin
 if Assigned(Kernel) then
  begin
    try
      Kernel.FreeNetsisLibrary;
    except
      on E: Exception do
        ShowMessage(E.Message+ 'Kernel.FreeNetsisLibrary'); // sadece dosya
    end;
  end;

  Kernel := nil;
end;

end.
