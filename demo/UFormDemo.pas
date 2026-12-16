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
  FluiRadioButton4D;

type
  TFormDemo = class(TForm)
    PanelHeader: TPanel;
    LabelTitle: TLabel;
    LabelSubtitle: TLabel;
    PanelStatus: TPanel;
    LabelStatus: TLabel;
    ScrollBoxMain: TScrollBox;
    PanelSectionCards: TPanel;
    LabelCardsTitle: TLabel;
    LabelPlanResult: TLabel;
    PanelSectionDefault: TPanel;
    LabelDefaultTitle: TLabel;
    CheckFilled: TCheckBox;
    CheckLabelLeft: TCheckBox;
    CheckAnimate: TCheckBox;
    PanelSectionPillsSizes: TPanel;
    LabelPillsTitle: TLabel;
    LabelSizesCaption: TLabel;
    LabelDisabledCaption: TLabel;
    PanelSectionGroup: TPanel;
    LabelGroupTitle: TLabel;
    LabelGroupStyle: TLabel;
    ComboGroupStyle: TComboBox;
    LabelGroupOrientation: TLabel;
    ComboGroupOrientation: TComboBox;
    LabelGroupDensity: TLabel;
    ComboGroupDensity: TComboBox;
    LabelGroupColumns: TLabel;
    ComboGroupColumns: TComboBox;
    CheckGroupEnabled: TCheckBox;
    LabelGroupResult: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure CheckDefaultOptionsClick(Sender: TObject);
    procedure ComboGroupOptionsChange(Sender: TObject);
  private
    FPlanCards: array[0..2] of TFluiRadioButton;
    FDefaultRadios: array[0..2] of TFluiRadioButton;
    FPillRadios: array[0..2] of TFluiRadioButton;
    FSizeRadios: array[0..2] of TFluiRadioButton;
    FDisabledUnchecked: TFluiRadioButton;
    FDisabledChecked: TFluiRadioButton;
    FRadioGroup: TFluiRadioGroup;

    procedure BuildChoiceCards;
    procedure BuildDefaultRadios;
    procedure BuildPillsAndSizes;
    procedure BuildRadioGroup;
    procedure OnPlanChange(Sender: TObject);
    procedure OnDefaultRadioChange(Sender: TObject);
    procedure OnPillChange(Sender: TObject);
    procedure OnSizeRadioChange(Sender: TObject);
    procedure OnGroupChange(Sender: TObject);
  public
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  DoubleBuffered := True;
  BuildChoiceCards;
  BuildDefaultRadios;
  BuildPillsAndSizes;
  BuildRadioGroup;
end;

procedure TFormDemo.BuildChoiceCards;
const
  LCaptions: array[0..2] of string = (
    'Starter — Gratis',
    'Pro — R$ 49/mes',
    'Enterprise — Sob consulta'
  );
  LDescriptions: array[0..2] of string = (
    'Ideal para projetos pessoais, prototipos e estudos locais.',
    'Recursos completos para equipes, CI/CD e suporte prioritario.',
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
    LCard.Parent := PanelSectionCards;
    LCard.SetBounds(18 + I * 320, 48, 308, 88);
    LCard.Color := clWhite;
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
end;

procedure TFormDemo.BuildDefaultRadios;
const
  LCaptions: array[0..2] of string = (
    'Notificacoes em tempo real',
    'Resumo diario por e-mail',
    'Somente alertas criticos'
  );
  LDescriptions: array[0..2] of string = (
    'Receba avisos instantaneos de cada evento no aplicativo.',
    'Consolidado enviado todo dia as 08:00.',
    'Silencia atualizacoes comuns e destaca apenas falhas.'
  );
  LValues: array[0..2] of string = ('realtime', 'daily', 'critical');
var
  I: Integer;
  LRadio: TFluiRadioButton;
begin
  for I := 0 to 2 do
  begin
    LRadio := TFluiRadioButton.Create(Self);
    LRadio.Parent := PanelSectionDefault;
    LRadio.SetBounds(18, 44 + I * 46, 446, 42);
    LRadio.Color := clWhite;
    LRadio.RadioStyle := rsDefault;
    LRadio.RadioSize := rzMedium;
    LRadio.GroupIndex := 2;
    LRadio.Caption := LCaptions[I];
    LRadio.Description := LDescriptions[I];
    LRadio.Value := LValues[I];
    LRadio.Checked := (I = 0);
    LRadio.OnChange := OnDefaultRadioChange;
    FDefaultRadios[I] := LRadio;
  end;
end;

procedure TFormDemo.BuildPillsAndSizes;
const
  LPillCaptions: array[0..2] of string = ('Mensal', 'Trimestral', 'Anual (-20%)');
  LPillValues: array[0..2] of string = ('monthly', 'quarterly', 'yearly');
  LSizeCaptions: array[0..2] of string = ('Small', 'Medium', 'Large');
  LSizeEnums: array[0..2] of TFluiRadioSize = (rzSmall, rzMedium, rzLarge);
var
  I: Integer;
  LRadio: TFluiRadioButton;
begin
  // Pill radios
  for I := 0 to 2 do
  begin
    LRadio := TFluiRadioButton.Create(Self);
    LRadio.Parent := PanelSectionPillsSizes;
    LRadio.SetBounds(18 + I * 150, 44, 142, 38);
    LRadio.Color := clWhite;
    LRadio.RadioStyle := rsPill;
    LRadio.RadioSize := rzMedium;
    LRadio.GroupIndex := 3;
    LRadio.AccentColor := FLUI_EMERALD_600;
    LRadio.HoverBorderColor := FLUI_EMERALD_600;
    LRadio.FocusRingColor := FLUI_EMERALD_600;
    LRadio.CardSelectedBorderColor := FLUI_EMERALD_600;
    LRadio.CardSelectedColor := $00F1FDEC; // Emerald-50 tint
    LRadio.Caption := LPillCaptions[I];
    LRadio.Value := LPillValues[I];
    LRadio.Checked := (I = 2);
    LRadio.OnChange := OnPillChange;
    FPillRadios[I] := LRadio;
  end;

  // Size showcase radios
  for I := 0 to 2 do
  begin
    LRadio := TFluiRadioButton.Create(Self);
    LRadio.Parent := PanelSectionPillsSizes;
    LRadio.SetBounds(18 + I * 148, 116, 140, 32);
    LRadio.Color := clWhite;
    LRadio.RadioStyle := rsDefault;
    LRadio.RadioSize := LSizeEnums[I];
    LRadio.GroupIndex := 4;
    LRadio.Caption := LSizeCaptions[I];
    LRadio.Value := LowerCase(LSizeCaptions[I]);
    LRadio.Checked := (I = 1);
    LRadio.OnChange := OnSizeRadioChange;
    FSizeRadios[I] := LRadio;
  end;

  // Disabled radios
  FDisabledUnchecked := TFluiRadioButton.Create(Self);
  FDisabledUnchecked.Parent := PanelSectionPillsSizes;
  FDisabledUnchecked.SetBounds(18, 180, 210, 30);
  FDisabledUnchecked.Color := clWhite;
  FDisabledUnchecked.GroupIndex := 5;
  FDisabledUnchecked.Caption := 'Opcao indisponivel';
  FDisabledUnchecked.Checked := False;
  FDisabledUnchecked.Enabled := False;

  FDisabledChecked := TFluiRadioButton.Create(Self);
  FDisabledChecked.Parent := PanelSectionPillsSizes;
  FDisabledChecked.SetBounds(240, 180, 220, 30);
  FDisabledChecked.Color := clWhite;
  FDisabledChecked.GroupIndex := 5;
  FDisabledChecked.Caption := 'Selecionada e travada';
  FDisabledChecked.Checked := True;
  FDisabledChecked.Enabled := False;
end;

procedure TFormDemo.BuildRadioGroup;
begin
  FRadioGroup := TFluiRadioGroup.Create(Self);
  FRadioGroup.Parent := PanelSectionGroup;
  FRadioGroup.SetBounds(18, 76, 948, 264);
  FRadioGroup.Color := clWhite;
  FRadioGroup.Caption := 'Forma de Pagamento';
  FRadioGroup.RadioStyle := rsCard;
  FRadioGroup.Orientation := roHorizontal;
  FRadioGroup.Density := rdDefault;
  FRadioGroup.Columns := 1;
  FRadioGroup.ShowFrame := True;

  FRadioGroup.BeginUpdate;
  try
    FRadioGroup.Items.Add('PIX Instantaneo');
    FRadioGroup.Items.Add('Cartao de Credito');
    FRadioGroup.Items.Add('Boleto Bancario');

    FRadioGroup.Descriptions.Add('Aprovacao imediata sem taxas extras.');
    FRadioGroup.Descriptions.Add('Parcele em ate 12x com confirmacao rapida.');
    FRadioGroup.Descriptions.Add('Compensacao em ate 2 dias uteis.');

    FRadioGroup.Values.Add('pix');
    FRadioGroup.Values.Add('credit_card');
    FRadioGroup.Values.Add('boleto');
  finally
    FRadioGroup.EndUpdate;
  end;

  FRadioGroup.ItemIndex := 0;
  FRadioGroup.OnChange := OnGroupChange;
  LabelGroupResult.Caption := Format('ItemIndex: %d | SelectedValue: %s',
    [FRadioGroup.ItemIndex, FRadioGroup.SelectedValue]);
end;

procedure TFormDemo.CheckDefaultOptionsClick(Sender: TObject);
var
  I: Integer;
  LPos: TFluiRadioLabelPosition;
begin
  if CheckLabelLeft.Checked then
    LPos := rlpLeft
  else
    LPos := rlpRight;

  for I := 0 to 2 do
  begin
    FDefaultRadios[I].FilledWhenChecked := CheckFilled.Checked;
    FDefaultRadios[I].LabelPosition := LPos;
    FDefaultRadios[I].Animate := CheckAnimate.Checked;
  end;

  for I := 0 to 2 do
  begin
    FPlanCards[I].FilledWhenChecked := CheckFilled.Checked;
    FPlanCards[I].Animate := CheckAnimate.Checked;
  end;

  if Assigned(FRadioGroup) then
  begin
    FRadioGroup.FilledWhenChecked := CheckFilled.Checked;
    FRadioGroup.Animate := CheckAnimate.Checked;
  end;
end;

procedure TFormDemo.ComboGroupOptionsChange(Sender: TObject);
begin
  if not Assigned(FRadioGroup) then
    Exit;

  FRadioGroup.BeginUpdate;
  try
    case ComboGroupStyle.ItemIndex of
      0: FRadioGroup.RadioStyle := rsDefault;
      1: FRadioGroup.RadioStyle := rsCard;
      2: FRadioGroup.RadioStyle := rsPill;
    end;

    case ComboGroupOrientation.ItemIndex of
      0: FRadioGroup.Orientation := roVertical;
      1: FRadioGroup.Orientation := roHorizontal;
    end;

    case ComboGroupDensity.ItemIndex of
      0: FRadioGroup.Density := rdCompact;
      1: FRadioGroup.Density := rdDefault;
      2: FRadioGroup.Density := rdComfortable;
    end;

    FRadioGroup.Columns := ComboGroupColumns.ItemIndex + 1;
    FRadioGroup.Enabled := CheckGroupEnabled.Checked;
  finally
    FRadioGroup.EndUpdate;
  end;
end;

procedure TFormDemo.OnPlanChange(Sender: TObject);
var
  LBtn: TFluiRadioButton;
begin
  if Sender is TFluiRadioButton then
  begin
    LBtn := TFluiRadioButton(Sender);
    LabelPlanResult.Caption := Format('Plano ativo: %s (%s)', [LBtn.Caption, LBtn.Value]);
    LabelStatus.Caption := Format('[Choice Card] Selecionado: "%s" | Value="%s"',
      [LBtn.Caption, LBtn.Value]);
  end;
end;

procedure TFormDemo.OnDefaultRadioChange(Sender: TObject);
var
  LBtn: TFluiRadioButton;
begin
  if Sender is TFluiRadioButton then
  begin
    LBtn := TFluiRadioButton(Sender);
    LabelStatus.Caption := Format('[Default] Selecionado: "%s" | Value="%s"',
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
    LabelStatus.Caption := Format('[Pill] Ciclo selecionado: "%s" | Value="%s"',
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
    LabelStatus.Caption := Format('[Tamanho] Radio "%s" selecionado.', [LBtn.Caption]);
  end;
end;

procedure TFormDemo.OnGroupChange(Sender: TObject);
begin
  LabelGroupResult.Caption := Format('ItemIndex: %d | SelectedValue: %s',
    [FRadioGroup.ItemIndex, FRadioGroup.SelectedValue]);
  LabelStatus.Caption := Format('[TFluiRadioGroup] ItemIndex=%d | SelectedValue="%s"',
    [FRadioGroup.ItemIndex, FRadioGroup.SelectedValue]);
end;

end.
