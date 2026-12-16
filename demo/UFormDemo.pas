unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  FluiRadioButton4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlStatus: TPanel;
    LabelStatus: TLabel;
    ScrollBoxPreview: TScrollBox;
    lbPreviewTitle: TLabel;
    pnlCardGroup: TPanel;
    lbGroupSection: TLabel;
    LabelGroupResult: TLabel;
    pnlCardPlans: TPanel;
    lbPlansSection: TLabel;
    LabelPlanResult: TLabel;
    pnlCardPillsSizes: TPanel;
    lbPillsSection: TLabel;
    lbSizesCaption: TLabel;
    lbDisabledCaption: TLabel;
    ScrollBox1: TScrollBox;
    gbBasic: TGroupBox;
    lbStyle: TLabel;
    lbSize: TLabel;
    lbLabelPos: TLabel;
    lbRounding: TLabel;
    lbPadding: TLabel;
    cbbRadioStyle: TComboBox;
    cbbRadioSize: TComboBox;
    cbbLabelPos: TComboBox;
    tbarRounding: TTrackBar;
    tbarPadding: TTrackBar;
    gbColors: TGroupBox;
    lbAccent: TLabel;
    lbBorder: TLabel;
    lbCardBg: TLabel;
    lbCardSelBg: TLabel;
    cbAccentColor: TColorBox;
    cbBorderColor: TColorBox;
    cbCardColor: TColorBox;
    cbCardSelectedColor: TColorBox;
    chkFilled: TCheckBox;
    chkAnimate: TCheckBox;
    chkCardBold: TCheckBox;
    gbGroup: TGroupBox;
    lbOrientation: TLabel;
    lbDensity: TLabel;
    lbColumns: TLabel;
    cbbOrientation: TComboBox;
    cbbDensity: TComboBox;
    cbbColumns: TComboBox;
    chkShowFrame: TCheckBox;
    chkEnabled: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure AnyPropChange(Sender: TObject);
  private
    FLoadedFontPath: string;
    FReady: Boolean;
    FRadioGroup: TFluiRadioGroup;
    FPlanCards: array[0..2] of TFluiRadioButton;
    FPillRadios: array[0..2] of TFluiRadioButton;
    FSizeRadios: array[0..2] of TFluiRadioButton;
    FDisabledUnchecked: TFluiRadioButton;
    FDisabledChecked: TFluiRadioButton;

    procedure LoadGoogleSansFont;
    procedure LoadFluiLogo;
    procedure BuildRadioGroup;
    procedure BuildChoiceCards;
    procedure BuildPillsAndSizes;
    procedure ApplySidebarProps;
    procedure OnGroupChange(Sender: TObject);
    procedure OnPlanChange(Sender: TObject);
    procedure OnPillChange(Sender: TObject);
    procedure OnSizeRadioChange(Sender: TObject);
  public
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  GOOGLE_SANS_FILENAME = 'GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  FReady := False;
  DoubleBuffered := True;
  LoadGoogleSansFont;
  LoadFluiLogo;

  cbAccentColor.Selected := FLUI_BLUE_600;
  cbBorderColor.Selected := FLUI_ZINC_300;
  cbCardColor.Selected := clWhite;
  cbCardSelectedColor.Selected := FLUI_BLUE_50;

  BuildRadioGroup;
  BuildChoiceCards;
  BuildPillsAndSizes;

  FReady := True;
  ApplySidebarProps;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadGoogleSansFont;
var
  LExeDir: string;
  LCandidates: array[0..4] of string;
  I: Integer;
  LPath: string;
begin
  FLoadedFontPath := '';
  LExeDir := ExtractFilePath(ParamStr(0));

  LCandidates[0] := ExpandFileName(LExeDir + 'fonts-style\' + GOOGLE_SANS_FILENAME);
  LCandidates[1] := ExpandFileName(LExeDir + '..\fonts-style\' + GOOGLE_SANS_FILENAME);
  LCandidates[2] := ExpandFileName(LExeDir + '..\..\fonts-style\' + GOOGLE_SANS_FILENAME);
  LCandidates[3] := ExpandFileName(LExeDir + '..\..\..\fonts-style\' + GOOGLE_SANS_FILENAME);
  LCandidates[4] := ExpandFileName('fonts-style\' + GOOGLE_SANS_FILENAME);

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    LPath := LCandidates[I];
    if FileExists(LPath) then
    begin
      if AddFontResourceEx(PChar(LPath), FR_PRIVATE, nil) > 0 then
        FLoadedFontPath := LPath;
      FluiRegisterPrivateFontFile(LPath);
      Break;
    end;
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LExeDir: string;
  LCandidates: array[0..4] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    LPng := TPngImage.Create;
    try
      LPng.LoadFromStream(LStream);
      imgFlui.Picture.Assign(LPng);
      Exit;
    finally
      LPng.Free;
      LStream.Free;
    end;
  end;

  LExeDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := ExpandFileName(LExeDir + 'assets\FLUI-logo.png');
  LCandidates[1] := ExpandFileName(LExeDir + '..\assets\FLUI-logo.png');
  LCandidates[2] := ExpandFileName(LExeDir + '..\..\assets\FLUI-logo.png');
  LCandidates[3] := ExpandFileName(LExeDir + '..\..\..\assets\FLUI-logo.png');
  LCandidates[4] := ExpandFileName('assets\FLUI-logo.png');

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.BuildRadioGroup;
begin
  FRadioGroup := TFluiRadioGroup.Create(Self);
  FRadioGroup.Parent := pnlCardGroup;
  FRadioGroup.SetBounds(16, 44, 558, 228);
  FRadioGroup.Color := clWhite;
  FRadioGroup.Caption := 'Escolha o método de pagamento';
  FRadioGroup.Font.Name := 'Google Sans';
  FRadioGroup.CaptionFont.Name := 'Google Sans';
  FRadioGroup.DescriptionFont.Name := 'Google Sans';
  FRadioGroup.RadioStyle := rsCard;
  FRadioGroup.Orientation := roVertical;
  FRadioGroup.Density := rdDefault;
  FRadioGroup.Columns := 1;
  FRadioGroup.ShowFrame := True;

  FRadioGroup.BeginUpdate;
  try
    FRadioGroup.Items.Add('PIX Instantâneo');
    FRadioGroup.Items.Add('Cartão de Crédito');
    FRadioGroup.Items.Add('Boleto Bancário');

    FRadioGroup.Descriptions.Add('Aprovação imediata sem taxas adicionais.');
    FRadioGroup.Descriptions.Add('Parcele em até 12x com confirmação rápida.');
    FRadioGroup.Descriptions.Add('Compensação bancária em até 2 dias úteis.');

    FRadioGroup.Values.Add('pix');
    FRadioGroup.Values.Add('cartao_credito');
    FRadioGroup.Values.Add('boleto');
  finally
    FRadioGroup.EndUpdate;
  end;

  FRadioGroup.ItemIndex := 0;
  FRadioGroup.OnChange := OnGroupChange;
  LabelGroupResult.Caption := Format('ItemIndex: %d | Valor: %s',
    [FRadioGroup.ItemIndex, FRadioGroup.SelectedValue]);
end;

procedure TFormDemo.BuildChoiceCards;
const
  LCaptions: array[0..2] of string = (
    'Starter — Grátis',
    'Pro — R$ 49/mês',
    'Enterprise — Sob consulta'
  );
  LDescriptions: array[0..2] of string = (
    'Ideal para projetos pessoais, protótipos e estudos locais.',
    'Recursos completos para equipes, automação e suporte prioritário.',
    'SLA garantido, SSO corporativo e infraestrutura dedicada.'
  );
  LValues: array[0..2] of string = ('starter', 'pro', 'enterprise');
var
  I: Integer;
  LCard: TFluiRadioButton;
begin
  for I := 0 to 2 do
  begin
    LCard := TFluiRadioButton.Create(Self);
    LCard.Parent := pnlCardPlans;
    LCard.SetBounds(16, 44 + I * 62, 558, 56);
    LCard.Color := clWhite;
    LCard.Font.Name := 'Google Sans';
    LCard.DescriptionFont.Name := 'Google Sans';
    LCard.RadioStyle := rsCard;
    LCard.RadioSize := rzMedium;
    LCard.GroupIndex := 1;
    LCard.Caption := LCaptions[I];
    LCard.Description := LDescriptions[I];
    LCard.Value := LValues[I];
    LCard.CardRounding := 10;
    LCard.CardPadding := 14;
    LCard.Checked := (I = 1);
    LCard.OnChange := OnPlanChange;
    FPlanCards[I] := LCard;
  end;
  LabelPlanResult.Caption := 'Plano ativo: Pro (pro)';
end;

procedure TFormDemo.BuildPillsAndSizes;
const
  LPillCaptions: array[0..2] of string = ('Mensal', 'Trimestral', 'Anual (-20%)');
  LPillValues: array[0..2] of string = ('mensal', 'trimestral', 'anual');
  LSizeCaptions: array[0..2] of string = ('Pequeno', 'Médio', 'Grande');
  LSizeEnums: array[0..2] of TFluiRadioSize = (rzSmall, rzMedium, rzLarge);
var
  I: Integer;
  LRadio: TFluiRadioButton;
begin
  // Estilo Pill
  for I := 0 to 2 do
  begin
    LRadio := TFluiRadioButton.Create(Self);
    LRadio.Parent := pnlCardPillsSizes;
    LRadio.SetBounds(16 + I * 188, 44, 178, 38);
    LRadio.Color := clWhite;
    LRadio.Font.Name := 'Google Sans';
    LRadio.RadioStyle := rsPill;
    LRadio.RadioSize := rzMedium;
    LRadio.GroupIndex := 3;
    LRadio.AccentColor := FLUI_EMERALD_600;
    LRadio.HoverBorderColor := FLUI_EMERALD_600;
    LRadio.FocusRingColor := FLUI_EMERALD_600;
    LRadio.CardSelectedBorderColor := FLUI_EMERALD_600;
    LRadio.CardSelectedColor := $00F1FDEC;
    LRadio.Caption := LPillCaptions[I];
    LRadio.Value := LPillValues[I];
    LRadio.Checked := (I = 2);
    LRadio.OnChange := OnPillChange;
    FPillRadios[I] := LRadio;
  end;

  // Tamanhos
  for I := 0 to 2 do
  begin
    LRadio := TFluiRadioButton.Create(Self);
    LRadio.Parent := pnlCardPillsSizes;
    LRadio.SetBounds(16 + I * 188, 114, 178, 34);
    LRadio.Color := clWhite;
    LRadio.Font.Name := 'Google Sans';
    LRadio.RadioStyle := rsDefault;
    LRadio.RadioSize := LSizeEnums[I];
    LRadio.GroupIndex := 4;
    LRadio.Caption := LSizeCaptions[I];
    LRadio.Value := LowerCase(LSizeCaptions[I]);
    LRadio.Checked := (I = 1);
    LRadio.OnChange := OnSizeRadioChange;
    FSizeRadios[I] := LRadio;
  end;

  // Estado desabilitado
  FDisabledUnchecked := TFluiRadioButton.Create(Self);
  FDisabledUnchecked.Parent := pnlCardPillsSizes;
  FDisabledUnchecked.SetBounds(16, 178, 250, 32);
  FDisabledUnchecked.Color := clWhite;
  FDisabledUnchecked.Font.Name := 'Google Sans';
  FDisabledUnchecked.GroupIndex := 5;
  FDisabledUnchecked.Caption := 'Opção indisponível';
  FDisabledUnchecked.Checked := False;
  FDisabledUnchecked.Enabled := False;

  FDisabledChecked := TFluiRadioButton.Create(Self);
  FDisabledChecked.Parent := pnlCardPillsSizes;
  FDisabledChecked.SetBounds(284, 178, 280, 32);
  FDisabledChecked.Color := clWhite;
  FDisabledChecked.Font.Name := 'Google Sans';
  FDisabledChecked.GroupIndex := 5;
  FDisabledChecked.Caption := 'Selecionada e bloqueada';
  FDisabledChecked.Checked := True;
  FDisabledChecked.Enabled := False;
end;

procedure TFormDemo.AnyPropChange(Sender: TObject);
begin
  if FReady then
    ApplySidebarProps;
end;

procedure TFormDemo.ApplySidebarProps;
var
  I: Integer;
  LStyle: TFluiRadioStyle;
  LSize: TFluiRadioSize;
  LPos: TFluiRadioLabelPosition;
  LOrient: TFluiRadioOrientation;
  LDens: TFluiRadioDensity;
  LAccent, LBorder, LCardBg, LCardSelBg: TColor;
begin
  lbRounding.Caption := Format('Arredondamento: %d', [tbarRounding.Position]);
  lbPadding.Caption := Format('Padding do Card: %d', [tbarPadding.Position]);

  LStyle := TFluiRadioStyle(cbbRadioStyle.ItemIndex);
  LSize := TFluiRadioSize(cbbRadioSize.ItemIndex);
  LPos := TFluiRadioLabelPosition(cbbLabelPos.ItemIndex);
  LOrient := TFluiRadioOrientation(cbbOrientation.ItemIndex);
  LDens := TFluiRadioDensity(cbbDensity.ItemIndex);

  LAccent := cbAccentColor.Selected;
  LBorder := cbBorderColor.Selected;
  LCardBg := cbCardColor.Selected;
  LCardSelBg := cbCardSelectedColor.Selected;

  if Assigned(FRadioGroup) then
  begin
    FRadioGroup.BeginUpdate;
    try
      FRadioGroup.RadioStyle := LStyle;
      FRadioGroup.RadioSize := LSize;
      FRadioGroup.LabelPosition := LPos;
      FRadioGroup.Orientation := LOrient;
      FRadioGroup.Density := LDens;
      FRadioGroup.Columns := cbbColumns.ItemIndex + 1;
      FRadioGroup.AccentColor := LAccent;
      FRadioGroup.HoverBorderColor := LAccent;
      FRadioGroup.FocusRingColor := LAccent;
      FRadioGroup.CardSelectedBorderColor := LAccent;
      FRadioGroup.BorderColor := LBorder;
      FRadioGroup.CardColor := LCardBg;
      FRadioGroup.CardSelectedColor := LCardSelBg;
      FRadioGroup.CardRounding := tbarRounding.Position;
      FRadioGroup.CardPadding := tbarPadding.Position;
      FRadioGroup.FilledWhenChecked := chkFilled.Checked;
      FRadioGroup.Animate := chkAnimate.Checked;
      FRadioGroup.CardBoldCaption := chkCardBold.Checked;
      FRadioGroup.ShowFrame := chkShowFrame.Checked;
      FRadioGroup.Enabled := chkEnabled.Checked;
    finally
      FRadioGroup.EndUpdate;
    end;
  end;

  for I := 0 to 2 do
  begin
    if Assigned(FPlanCards[I]) then
    begin
      FPlanCards[I].RadioSize := LSize;
      FPlanCards[I].LabelPosition := LPos;
      FPlanCards[I].AccentColor := LAccent;
      FPlanCards[I].HoverBorderColor := LAccent;
      FPlanCards[I].FocusRingColor := LAccent;
      FPlanCards[I].CardSelectedBorderColor := LAccent;
      FPlanCards[I].BorderColor := LBorder;
      FPlanCards[I].CardColor := LCardBg;
      FPlanCards[I].CardSelectedColor := LCardSelBg;
      FPlanCards[I].CardRounding := tbarRounding.Position;
      FPlanCards[I].CardPadding := tbarPadding.Position;
      FPlanCards[I].FilledWhenChecked := chkFilled.Checked;
      FPlanCards[I].Animate := chkAnimate.Checked;
      FPlanCards[I].CardBoldCaption := chkCardBold.Checked;
    end;
  end;

  for I := 0 to 2 do
  begin
    if Assigned(FPillRadios[I]) then
    begin
      FPillRadios[I].LabelPosition := LPos;
      FPillRadios[I].FilledWhenChecked := chkFilled.Checked;
      FPillRadios[I].Animate := chkAnimate.Checked;
    end;
    if Assigned(FSizeRadios[I]) then
    begin
      FSizeRadios[I].AccentColor := LAccent;
      FSizeRadios[I].HoverBorderColor := LAccent;
      FSizeRadios[I].FocusRingColor := LAccent;
      FSizeRadios[I].FilledWhenChecked := chkFilled.Checked;
      FSizeRadios[I].Animate := chkAnimate.Checked;
    end;
  end;
end;

procedure TFormDemo.OnGroupChange(Sender: TObject);
begin
  LabelGroupResult.Caption := Format('ItemIndex: %d | Valor: %s',
    [FRadioGroup.ItemIndex, FRadioGroup.SelectedValue]);
  LabelStatus.Caption := Format('[TFluiRadioGroup] ItemIndex = %d | Valor = "%s"',
    [FRadioGroup.ItemIndex, FRadioGroup.SelectedValue]);
end;

procedure TFormDemo.OnPlanChange(Sender: TObject);
var
  LBtn: TFluiRadioButton;
begin
  if Sender is TFluiRadioButton then
  begin
    LBtn := TFluiRadioButton(Sender);
    LabelPlanResult.Caption := Format('Plano ativo: %s', [LBtn.Value]);
    LabelStatus.Caption := Format('[Choice Card] Selecionado: "%s" | Valor = "%s"',
      [LBtn.Caption, LBtn.Value]);
  end;
end;

procedure TFormDemo.OnPillChange(Sender: TObject);
var
  LBtn: TFluiRadioButton;
begin
  if Sender is TFluiRadioButton then
  begin
    LBtn := TFluiRadioButton(Sender);
    LabelStatus.Caption := Format('[Pill] Ciclo selecionado: "%s" | Valor = "%s"',
      [LBtn.Caption, LBtn.Value]);
  end;
end;

procedure TFormDemo.OnSizeRadioChange(Sender: TObject);
var
  LBtn: TFluiRadioButton;
begin
  if Sender is TFluiRadioButton then
  begin
    LBtn := TFluiRadioButton(Sender);
    LabelStatus.Caption := Format('[Tamanho] Opção "%s" selecionada.', [LBtn.Caption]);
  end;
end;

end.
