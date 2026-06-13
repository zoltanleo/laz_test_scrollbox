unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    ScrollBox1: TScrollBox;
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  with ScrollBox1 do
  begin
    Color := clMoneyGreen;
    BorderStyle := bsNone;
  end;

  with Panel1 do
  begin
    Color := clCream;
    Constraints.MinHeight := 100;
    Constraints.MinWidth := 200;
  end;

  {$IF DEFINED(LCLGtk2)}
  Self.Caption := 'LCLGtk2';
  {$ENDIF}

  {$IF DEFINED(LCLGtk3)}
  Self.Caption := 'LCLGtk3';
  {$ENDIF}

end;

end.

