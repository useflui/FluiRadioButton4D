unit FluiRadioButton4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.ExtCtrls,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ;

const
  FLUI_ZINC_900    = $001B1818; // #18181B
  FLUI_ZINC_500    = $007A7171; // #71717A
  FLUI_ZINC_400    = $00AAA1A1; // #A1A1AA
  FLUI_ZINC_300    = $00D8D4D4; // #D4D4D8
  FLUI_ZINC_200    = $00E7E4E4; // #E4E4E7
  FLUI_ZINC_100    = $00F5F4F4; // #F4F4F5
  FLUI_ZINC_50     = $00FAFAFA; // #FAFAFA
  FLUI_BLUE_600    = $00EB6325; // #2563EB
  FLUI_BLUE_50     = $00FFF6EF; // #EFF6FF
  FLUI_EMERALD_600 = $00699605; // #059669

type
  TFluiRadioStyle = (rsDefault, rsCard, rsPill);
  TFluiRadioSize = (rzSmall, rzMedium, rzLarge);
  TFluiRadioLabelPosition = (rlpRight, rlpLeft);
  TFluiRadioOrientation = (roVertical, roHorizontal);
  TFluiRadioDensity = (rdCompact, rdDefault, rdComfortable);

  TFluiRadioGroup = class;

  TFluiRadioButton = class(TCustomControl)
  private
    FChecked: Boolean;
    FValue: string;
    FDescription: string;
    FDescriptionFont: TFont;
    FGroupIndex: Integer;
    FRadioStyle: TFluiRadioStyle;
    FRadioSize: TFluiRadioSize;
    FLabelPosition: TFluiRadioLabelPosition;
    FFilledWhenChecked: Boolean;
    FAnimate: Boolean;

    FAccentColor: TColor;
    FBorderColor: TColor;
    FHoverBorderColor: TColor;
    FFocusRingColor: TColor;
    FDotColor: TColor;

    FCardRounding: Integer;
    FCardColor: TColor;
    FCardSelectedColor: TColor;
    FCardHoverColor: TColor;
    FCardBorderColor: TColor;
    FCardSelectedBorderColor: TColor;
    FCardPadding: Integer;
    FCardBoldCaption: Boolean;

    FHovered: Boolean;
    FPressed: Boolean;
    FAnimTimer: TTimer;
    FDotProgress: Single;
    FAnimStartProgress: Single;
    FTargetProgress: Single;
    FAnimStartTick: Cardinal;
    FInternalNotify: TNotifyEvent;

    FOnChange: TNotifyEvent;
    FOnCheckedChanged: TNotifyEvent;

    procedure SetChecked(const AValue: Boolean);
    procedure SetValue(const AValue: string);
    procedure SetDescription(const AValue: string);
    procedure SetDescriptionFont(const AValue: TFont);
    procedure SetGroupIndex(const AValue: Integer);
    procedure SetRadioStyle(const AValue: TFluiRadioStyle);
    procedure SetRadioSize(const AValue: TFluiRadioSize);
    procedure SetLabelPosition(const AValue: TFluiRadioLabelPosition);
    procedure SetFilledWhenChecked(const AValue: Boolean);
    procedure SetAnimate(const AValue: Boolean);

    procedure SetAccentColor(const AValue: TColor);
    procedure SetBorderColor(const AValue: TColor);
    procedure SetHoverBorderColor(const AValue: TColor);
    procedure SetFocusRingColor(const AValue: TColor);
    procedure SetDotColor(const AValue: TColor);

    procedure SetCardRounding(const AValue: Integer);
    procedure SetCardColor(const AValue: TColor);
    procedure SetCardSelectedColor(const AValue: TColor);
    procedure SetCardHoverColor(const AValue: TColor);
    procedure SetCardBorderColor(const AValue: TColor);
    procedure SetCardSelectedBorderColor(const AValue: TColor);
    procedure SetCardPadding(const AValue: Integer);
    procedure SetCardBoldCaption(const AValue: Boolean);

    procedure DescriptionFontChanged(Sender: TObject);
    procedure AnimTimerTick(Sender: TObject);
    procedure StartDotAnimation(ATarget: Single);
    procedure UncheckSiblings;
    procedure SetCheckedInternal(AValue: Boolean; AFireEvents: Boolean);
    procedure SelectSibling(ADelta: Integer; AIsVertical: Boolean);
    function GetIndicatorDiameter: Single;
    function GetIndicatorGap: Single;
    function GetEffectiveCardPadding: Single;
    procedure DrawIndicator(AGraphics: TGPGraphics; const ARect: TGPRectF;
      ADrawFocusRing: Boolean);
    procedure PaintDefaultStyle(AGraphics: TGPGraphics);
    procedure PaintCardStyle(AGraphics: TGPGraphics);
    procedure PaintPillStyle(AGraphics: TGPGraphics);
  protected
    procedure Paint; override;
    procedure Click; override;
    procedure Resize; override;
    procedure Loaded; override;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;

    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure CMColorChanged(var Message: TMessage); message CM_COLORCHANGED;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property AccentColor: TColor read FAccentColor write SetAccentColor default FLUI_BLUE_600;
    property Animate: Boolean read FAnimate write SetAnimate default True;
    property BorderColor: TColor read FBorderColor write SetBorderColor default FLUI_ZINC_300;
    property Caption;
    property CardBoldCaption: Boolean read FCardBoldCaption write SetCardBoldCaption default True;
    property CardBorderColor: TColor read FCardBorderColor write SetCardBorderColor default FLUI_ZINC_200;
    property CardColor: TColor read FCardColor write SetCardColor default clWhite;
    property CardHoverColor: TColor read FCardHoverColor write SetCardHoverColor default FLUI_ZINC_50;
    property CardPadding: Integer read FCardPadding write SetCardPadding default 14;
    property CardRounding: Integer read FCardRounding write SetCardRounding default 10;
    property CardSelectedBorderColor: TColor read FCardSelectedBorderColor write SetCardSelectedBorderColor default FLUI_BLUE_600;
    property CardSelectedColor: TColor read FCardSelectedColor write SetCardSelectedColor default FLUI_BLUE_50;
    property Checked: Boolean read FChecked write SetChecked default False;
    property Description: string read FDescription write SetDescription;
    property DescriptionFont: TFont read FDescriptionFont write SetDescriptionFont;
    property DotColor: TColor read FDotColor write SetDotColor default clWhite;
    property FilledWhenChecked: Boolean read FFilledWhenChecked write SetFilledWhenChecked default True;
    property FocusRingColor: TColor read FFocusRingColor write SetFocusRingColor default FLUI_BLUE_600;
    property GroupIndex: Integer read FGroupIndex write SetGroupIndex default 0;
    property HoverBorderColor: TColor read FHoverBorderColor write SetHoverBorderColor default FLUI_BLUE_600;
    property LabelPosition: TFluiRadioLabelPosition read FLabelPosition write SetLabelPosition default rlpRight;
    property RadioSize: TFluiRadioSize read FRadioSize write SetRadioSize default rzMedium;
    property RadioStyle: TFluiRadioStyle read FRadioStyle write SetRadioStyle default rsDefault;
    property Value: string read FValue write SetValue;

    property Align;
    property Anchors;
    property Color;
    property Constraints;
    property Cursor default crHandPoint;
    property Enabled;
    property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Visible;

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnCheckedChanged: TNotifyEvent read FOnCheckedChanged write FOnCheckedChanged;
    property OnClick;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnResize;
  end;

  TFluiRadioGroup = class(TCustomControl)
  private
    FItems: TStringList;
    FDescriptions: TStringList;
    FValues: TStringList;
    FButtons: TList;
    FItemIndex: Integer;
    FOrientation: TFluiRadioOrientation;
    FDensity: TFluiRadioDensity;
    FRadioStyle: TFluiRadioStyle;
    FRadioSize: TFluiRadioSize;
    FLabelPosition: TFluiRadioLabelPosition;
    FColumns: Integer;
    FItemSpacing: Integer;
    FItemHeight: Integer;

    FCaptionFont: TFont;
    FDescriptionFont: TFont;
    FAccentColor: TColor;
    FBorderColor: TColor;
    FHoverBorderColor: TColor;
    FFocusRingColor: TColor;
    FDotColor: TColor;
    FFilledWhenChecked: Boolean;
    FAnimate: Boolean;

    FCardRounding: Integer;
    FCardColor: TColor;
    FCardSelectedColor: TColor;
    FCardHoverColor: TColor;
    FCardBorderColor: TColor;
    FCardSelectedBorderColor: TColor;
    FCardPadding: Integer;
    FCardBoldCaption: Boolean;

    FShowFrame: Boolean;
    FFrameColor: TColor;
    FFrameRounding: Integer;

    FUpdating: Integer;
    FOnChange: TNotifyEvent;

    function GetItems: TStrings;
    procedure SetItems(const AValue: TStrings);
    function GetDescriptions: TStrings;
    procedure SetDescriptions(const AValue: TStrings);
    function GetValues: TStrings;
    procedure SetValues(const AValue: TStrings);
    procedure SetItemIndex(const AValue: Integer);
    function GetSelectedValue: string;
    procedure SetSelectedValue(const AValue: string);
    procedure SetOrientation(const AValue: TFluiRadioOrientation);
    procedure SetDensity(const AValue: TFluiRadioDensity);
    procedure SetRadioStyle(const AValue: TFluiRadioStyle);
    procedure SetRadioSize(const AValue: TFluiRadioSize);
    procedure SetLabelPosition(const AValue: TFluiRadioLabelPosition);
    procedure SetColumns(const AValue: Integer);
    procedure SetItemSpacing(const AValue: Integer);
    procedure SetItemHeight(const AValue: Integer);

    procedure SetCaptionFont(const AValue: TFont);
    procedure SetDescriptionFont(const AValue: TFont);
    procedure SetAccentColor(const AValue: TColor);
    procedure SetBorderColor(const AValue: TColor);
    procedure SetHoverBorderColor(const AValue: TColor);
    procedure SetFocusRingColor(const AValue: TColor);
    procedure SetDotColor(const AValue: TColor);
    procedure SetFilledWhenChecked(const AValue: Boolean);
    procedure SetAnimate(const AValue: Boolean);

    procedure SetCardRounding(const AValue: Integer);
    procedure SetCardColor(const AValue: TColor);
    procedure SetCardSelectedColor(const AValue: TColor);
    procedure SetCardHoverColor(const AValue: TColor);
    procedure SetCardBorderColor(const AValue: TColor);
    procedure SetCardSelectedBorderColor(const AValue: TColor);
    procedure SetCardPadding(const AValue: Integer);
    procedure SetCardBoldCaption(const AValue: Boolean);

    procedure SetShowFrame(const AValue: Boolean);
    procedure SetFrameColor(const AValue: TColor);
    procedure SetFrameRounding(const AValue: Integer);

    function GetButton(Index: Integer): TFluiRadioButton;
    function GetButtonCount: Integer;
    function GetEffectiveSpacing: Integer;
    function GetEffectiveCardPadding: Integer;
    function GetEffectiveItemHeight: Integer;
    function GetCaptionHeaderHeight: Integer;
    function GetEffectiveColumns: Integer;

    procedure StringsChanged(Sender: TObject);
    procedure FontOptionChanged(Sender: TObject);
    procedure ButtonSelected(Sender: TObject);
    procedure RebuildButtons;
    procedure SyncButtonProperties;
    procedure ArrangeButtons;
  protected
    procedure Paint; override;
    procedure Resize; override;
    procedure Loaded; override;
    procedure WMSetFocus(var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure CMColorChanged(var Message: TMessage); message CM_COLORCHANGED;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure BeginUpdate;
    procedure EndUpdate;

    property Buttons[Index: Integer]: TFluiRadioButton read GetButton;
    property ButtonCount: Integer read GetButtonCount;
  published
    property AccentColor: TColor read FAccentColor write SetAccentColor default FLUI_BLUE_600;
    property Animate: Boolean read FAnimate write SetAnimate default True;
    property BorderColor: TColor read FBorderColor write SetBorderColor default FLUI_ZINC_300;
    property Caption;
    property CaptionFont: TFont read FCaptionFont write SetCaptionFont;
    property CardBoldCaption: Boolean read FCardBoldCaption write SetCardBoldCaption default True;
    property CardBorderColor: TColor read FCardBorderColor write SetCardBorderColor default FLUI_ZINC_200;
    property CardColor: TColor read FCardColor write SetCardColor default clWhite;
    property CardHoverColor: TColor read FCardHoverColor write SetCardHoverColor default FLUI_ZINC_50;
    property CardPadding: Integer read FCardPadding write SetCardPadding default -1;
    property CardRounding: Integer read FCardRounding write SetCardRounding default 10;
    property CardSelectedBorderColor: TColor read FCardSelectedBorderColor write SetCardSelectedBorderColor default FLUI_BLUE_600;
    property CardSelectedColor: TColor read FCardSelectedColor write SetCardSelectedColor default FLUI_BLUE_50;
    property Columns: Integer read FColumns write SetColumns default 1;
    property Density: TFluiRadioDensity read FDensity write SetDensity default rdDefault;
    property DescriptionFont: TFont read FDescriptionFont write SetDescriptionFont;
    property Descriptions: TStrings read GetDescriptions write SetDescriptions;
    property DotColor: TColor read FDotColor write SetDotColor default clWhite;
    property FilledWhenChecked: Boolean read FFilledWhenChecked write SetFilledWhenChecked default True;
    property FocusRingColor: TColor read FFocusRingColor write SetFocusRingColor default FLUI_BLUE_600;
    property FrameColor: TColor read FFrameColor write SetFrameColor default FLUI_ZINC_200;
    property FrameRounding: Integer read FFrameRounding write SetFrameRounding default 10;
    property HoverBorderColor: TColor read FHoverBorderColor write SetHoverBorderColor default FLUI_BLUE_600;
    property ItemHeight: Integer read FItemHeight write SetItemHeight default 0;
    property ItemIndex: Integer read FItemIndex write SetItemIndex default -1;
    property Items: TStrings read GetItems write SetItems;
    property ItemSpacing: Integer read FItemSpacing write SetItemSpacing default -1;
    property LabelPosition: TFluiRadioLabelPosition read FLabelPosition write SetLabelPosition default rlpRight;
    property Orientation: TFluiRadioOrientation read FOrientation write SetOrientation default roVertical;
    property RadioSize: TFluiRadioSize read FRadioSize write SetRadioSize default rzMedium;
    property RadioStyle: TFluiRadioStyle read FRadioStyle write SetRadioStyle default rsDefault;
    property SelectedValue: string read GetSelectedValue write SetSelectedValue stored False;
    property ShowFrame: Boolean read FShowFrame write SetShowFrame default False;
    property Values: TStrings read GetValues write SetValues;

    property Align;
    property Anchors;
    property Color;
    property Constraints;
    property Enabled;
    property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default False;
    property Visible;

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnClick;
    property OnEnter;
    property OnExit;
    property OnResize;
  end;

procedure Register;
function FluiRegisterPrivateFontFile(const AFileName: string): Boolean;

implementation

const
  ANIM_DURATION_MS = 160;
  ANIM_INTERVAL_MS = 16;

var
  GPrivateFontCollection: TGPPrivateFontCollection = nil;

function FluiRegisterPrivateFontFile(const AFileName: string): Boolean;
begin
  Result := False;
  if not FileExists(AFileName) then
    Exit;
  if not Assigned(GPrivateFontCollection) then
    GPrivateFontCollection := TGPPrivateFontCollection.Create;
  Result := GPrivateFontCollection.AddFontFile(AFileName) = Ok;
end;

function ColorToGPColor(AColor: TColor; AAlpha: Byte = 255): TGPColor;
var
  LRGB: LongInt;
begin
  LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function CreateRoundedRectPath(const ARect: TGPRectF;
  ARadius: Single): TGPGraphicsPath;
var
  LRadius: Single;
  LDiameter: Single;
begin
  Result := TGPGraphicsPath.Create;
  LRadius := ARadius;
  if LRadius < 0.0 then
    LRadius := 0.0;
  if LRadius > ARect.Width * 0.5 then
    LRadius := ARect.Width * 0.5;
  if LRadius > ARect.Height * 0.5 then
    LRadius := ARect.Height * 0.5;

  if LRadius <= 0.5 then
  begin
    Result.AddRectangle(ARect);
    Result.CloseFigure;
    Exit;
  end;

  LDiameter := LRadius * 2.0;
  Result.AddArc(ARect.X, ARect.Y, LDiameter, LDiameter, 180.0, 90.0);
  Result.AddArc(ARect.X + ARect.Width - LDiameter, ARect.Y, LDiameter, LDiameter, 270.0, 90.0);
  Result.AddArc(ARect.X + ARect.Width - LDiameter, ARect.Y + ARect.Height - LDiameter,
    LDiameter, LDiameter, 0.0, 90.0);
  Result.AddArc(ARect.X, ARect.Y + ARect.Height - LDiameter, LDiameter, LDiameter, 90.0, 90.0);
  Result.CloseFigure;
end;

function FontStyleToGDIPlus(AStyle: TFontStyles; AForceBold: Boolean = False): Integer;
begin
  Result := FontStyleRegular;
  if AForceBold or (fsBold in AStyle) then
    Result := Result or FontStyleBold;
  if fsItalic in AStyle then
    Result := Result or FontStyleItalic;
  if fsUnderline in AStyle then
    Result := Result or FontStyleUnderline;
  if fsStrikeOut in AStyle then
    Result := Result or FontStyleStrikeout;
end;

procedure CreateSafeGdipFont(AFont: TFont; AForceBold: Boolean;
  out AFamily: TGPFontFamily; out AGdipFont: TGPFont);
var
  LSize: Single;
  LStyle: Integer;
begin
  LSize := Abs(AFont.Size);
  if LSize < 6.0 then
    LSize := 9.0;
  LStyle := FontStyleToGDIPlus(AFont.Style, AForceBold);

  AFamily := nil;
  if Assigned(GPrivateFontCollection) then
  begin
    AFamily := TGPFontFamily.Create(AFont.Name, GPrivateFontCollection);
    if AFamily.GetLastStatus <> Ok then
      FreeAndNil(AFamily);
  end;

  if not Assigned(AFamily) then
  begin
    AFamily := TGPFontFamily.Create(AFont.Name);
    if AFamily.GetLastStatus <> Ok then
    begin
      AFamily.Free;
      AFamily := TGPFontFamily.Create('Segoe UI');
      if AFamily.GetLastStatus <> Ok then
      begin
        AFamily.Free;
        AFamily := TGPFontFamily.Create('Arial');
      end;
    end;
  end;

  AGdipFont := TGPFont.Create(AFamily, LSize, LStyle, UnitPoint);
  if AGdipFont.GetLastStatus <> Ok then
  begin
    AGdipFont.Free;
    AGdipFont := TGPFont.Create(AFamily, LSize, FontStyleRegular, UnitPoint);
  end;
end;

function EaseOutCubic(T: Single): Single;
var
  LInv: Single;
begin
  if T <= 0.0 then
    Exit(0.0);
  if T >= 1.0 then
    Exit(1.0);
  LInv := 1.0 - T;
  Result := 1.0 - (LInv * LInv * LInv);
end;

function CompareRadioSiblings(Item1, Item2: Pointer): Integer;
var
  R1, R2: TFluiRadioButton;
begin
  R1 := TFluiRadioButton(Item1);
  R2 := TFluiRadioButton(Item2);
  Result := R1.TabOrder - R2.TabOrder;
  if Result = 0 then
    Result := R1.Top - R2.Top;
  if Result = 0 then
    Result := R1.Left - R2.Left;
end;

{ TFluiRadioButton }

constructor TFluiRadioButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csClickEvents, csCaptureMouse, csSetCaption];
  DoubleBuffered := True;
  TabStop := True;
  Cursor := crHandPoint;

  Width := 200;
  Height := 34;

  Font.Name := 'Google Sans';
  Font.Size := 10;
  Font.Color := FLUI_ZINC_900;

  FDescriptionFont := TFont.Create;
  FDescriptionFont.Name := 'Google Sans';
  FDescriptionFont.Size := 9;
  FDescriptionFont.Color := FLUI_ZINC_500;
  FDescriptionFont.OnChange := DescriptionFontChanged;

  FChecked := False;
  FValue := '';
  FDescription := '';
  FGroupIndex := 0;
  FRadioStyle := rsDefault;
  FRadioSize := rzMedium;
  FLabelPosition := rlpRight;
  FFilledWhenChecked := True;
  FAnimate := True;

  FAccentColor := FLUI_BLUE_600;
  FBorderColor := FLUI_ZINC_300;
  FHoverBorderColor := FLUI_BLUE_600;
  FFocusRingColor := FLUI_BLUE_600;
  FDotColor := clWhite;

  FCardRounding := 10;
  FCardColor := clWhite;
  FCardSelectedColor := FLUI_BLUE_50;
  FCardHoverColor := FLUI_ZINC_50;
  FCardBorderColor := FLUI_ZINC_200;
  FCardSelectedBorderColor := FLUI_BLUE_600;
  FCardPadding := 14;
  FCardBoldCaption := True;

  FHovered := False;
  FPressed := False;
  FDotProgress := 0.0;
  FAnimStartProgress := 0.0;
  FTargetProgress := 0.0;
  FAnimStartTick := 0;
  FAnimTimer := nil;
end;

destructor TFluiRadioButton.Destroy;
begin
  if Assigned(FAnimTimer) then
  begin
    FAnimTimer.Enabled := False;
    FreeAndNil(FAnimTimer);
  end;
  FreeAndNil(FDescriptionFont);
  inherited Destroy;
end;

procedure TFluiRadioButton.Loaded;
begin
  inherited Loaded;
  if FChecked then
  begin
    FDotProgress := 1.0;
    FTargetProgress := 1.0;
  end
  else
  begin
    FDotProgress := 0.0;
    FTargetProgress := 0.0;
  end;
  Invalidate;
end;

procedure TFluiRadioButton.DescriptionFontChanged(Sender: TObject);
begin
  Invalidate;
end;

procedure TFluiRadioButton.StartDotAnimation(ATarget: Single);
begin
  FTargetProgress := ATarget;

  if (not FAnimate) or (csDesigning in ComponentState) or
     (csLoading in ComponentState) or (csDestroying in ComponentState) then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    FDotProgress := ATarget;
    Invalidate;
    Exit;
  end;

  if Abs(FDotProgress - ATarget) < 0.005 then
  begin
    FDotProgress := ATarget;
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Invalidate;
    Exit;
  end;

  if not Assigned(FAnimTimer) then
  begin
    FAnimTimer := TTimer.Create(Self);
    FAnimTimer.Interval := ANIM_INTERVAL_MS;
    FAnimTimer.OnTimer := AnimTimerTick;
  end;

  FAnimStartProgress := FDotProgress;
  FAnimStartTick := GetTickCount;
  FAnimTimer.Enabled := True;
end;

procedure TFluiRadioButton.AnimTimerTick(Sender: TObject);
var
  LElapsed: Cardinal;
  LT: Single;
  LEased: Single;
begin
  if (csDesigning in ComponentState) or (csDestroying in ComponentState) then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Exit;
  end;

  LElapsed := Cardinal(GetTickCount - FAnimStartTick);
  if LElapsed >= ANIM_DURATION_MS then
  begin
    FDotProgress := FTargetProgress;
    FAnimTimer.Enabled := False;
  end
  else
  begin
    LT := LElapsed / ANIM_DURATION_MS;
    LEased := EaseOutCubic(LT);
    FDotProgress := FAnimStartProgress + (FTargetProgress - FAnimStartProgress) * LEased;
  end;
  Invalidate;
end;

procedure TFluiRadioButton.UncheckSiblings;
var
  I: Integer;
  LSibling: TFluiRadioButton;
begin
  if Parent = nil then
    Exit;

  for I := 0 to Parent.ControlCount - 1 do
  begin
    if (Parent.Controls[I] is TFluiRadioButton) and (Parent.Controls[I] <> Self) then
    begin
      LSibling := TFluiRadioButton(Parent.Controls[I]);
      if (LSibling.GroupIndex = FGroupIndex) and LSibling.Checked then
        LSibling.SetCheckedInternal(False, True);
    end;
  end;
end;

procedure TFluiRadioButton.SetCheckedInternal(AValue: Boolean; AFireEvents: Boolean);
var
  LTarget: Single;
begin
  if FChecked = AValue then
    Exit;

  if AValue then
    UncheckSiblings;

  FChecked := AValue;
  if FChecked then
    LTarget := 1.0
  else
    LTarget := 0.0;

  StartDotAnimation(LTarget);
  Invalidate;

  if AFireEvents and (not (csLoading in ComponentState)) and
     (not (csDestroying in ComponentState)) then
  begin
    if Assigned(FOnCheckedChanged) then
      FOnCheckedChanged(Self);
    if FChecked then
    begin
      if Assigned(FInternalNotify) then
        FInternalNotify(Self);
      if Assigned(FOnChange) then
        FOnChange(Self);
    end;
  end;
end;

procedure TFluiRadioButton.SetChecked(const AValue: Boolean);
begin
  SetCheckedInternal(AValue, True);
end;

procedure TFluiRadioButton.SelectSibling(ADelta: Integer; AIsVertical: Boolean);
var
  LSiblings: TList;
  I: Integer;
  LIdx: Integer;
  LNextIdx: Integer;
  LStep: Integer;
  LCtrl: TControl;
  LRadio: TFluiRadioButton;
  LGroup: TFluiRadioGroup;
begin
  if Parent = nil then
    Exit;

  LSiblings := TList.Create;
  try
    for I := 0 to Parent.ControlCount - 1 do
    begin
      LCtrl := Parent.Controls[I];
      if LCtrl is TFluiRadioButton then
      begin
        LRadio := TFluiRadioButton(LCtrl);
        if (LRadio.GroupIndex = FGroupIndex) and LRadio.Visible and LRadio.Enabled then
          LSiblings.Add(LRadio);
      end;
    end;

    if LSiblings.Count <= 1 then
      Exit;

    LSiblings.Sort(CompareRadioSiblings);
    LIdx := LSiblings.IndexOf(Self);
    if LIdx < 0 then
      Exit;

    LStep := ADelta;
    if AIsVertical and (Parent is TFluiRadioGroup) then
    begin
      LGroup := TFluiRadioGroup(Parent);
      if LGroup.GetEffectiveColumns > 1 then
        LStep := ADelta * LGroup.GetEffectiveColumns;
    end;

    LNextIdx := (LIdx + LStep) mod LSiblings.Count;
    if LNextIdx < 0 then
      LNextIdx := LNextIdx + LSiblings.Count;

    LRadio := TFluiRadioButton(LSiblings[LNextIdx]);
    if LRadio <> Self then
    begin
      LRadio.Checked := True;
      if LRadio.CanFocus then
        LRadio.SetFocus;
    end;
  finally
    LSiblings.Free;
  end;
end;

procedure TFluiRadioButton.Click;
begin
  if Enabled then
  begin
    if not FChecked then
      Checked := True;
  end;
  inherited Click;
end;

procedure TFluiRadioButton.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseDown(Button, Shift, X, Y);
  if Enabled and (Button = mbLeft) then
  begin
    if CanFocus and (not Focused) then
      SetFocus;
    FPressed := True;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseUp(Button, Shift, X, Y);
  if FPressed then
  begin
    FPressed := False;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if not Enabled then
    Exit;

  case Key of
    VK_SPACE, VK_RETURN:
      begin
        if not FChecked then
          Checked := True;
        Key := 0;
      end;
    VK_DOWN:
      begin
        SelectSibling(1, True);
        Key := 0;
      end;
    VK_UP:
      begin
        SelectSibling(-1, True);
        Key := 0;
      end;
    VK_RIGHT:
      begin
        SelectSibling(1, False);
        Key := 0;
      end;
    VK_LEFT:
      begin
        SelectSibling(-1, False);
        Key := 0;
      end;
  end;
end;

procedure TFluiRadioButton.DoEnter;
begin
  inherited DoEnter;
  Invalidate;
end;

procedure TFluiRadioButton.DoExit;
begin
  inherited DoExit;
  Invalidate;
end;

procedure TFluiRadioButton.Resize;
begin
  inherited Resize;
  Invalidate;
end;

procedure TFluiRadioButton.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiRadioButton.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result or DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

procedure TFluiRadioButton.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  if Enabled then
  begin
    FHovered := True;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  if FHovered or FPressed then
  begin
    FHovered := False;
    FPressed := False;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.CMFontChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiRadioButton.CMTextChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiRadioButton.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  if not Enabled then
  begin
    FHovered := False;
    FPressed := False;
  end;
  Invalidate;
end;

procedure TFluiRadioButton.CMColorChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

function TFluiRadioButton.GetIndicatorDiameter: Single;
begin
  case FRadioSize of
    rzSmall:  Result := 16.0;
    rzLarge:  Result := 24.0;
  else
    Result := 20.0;
  end;
end;

function TFluiRadioButton.GetIndicatorGap: Single;
begin
  case FRadioSize of
    rzSmall:  Result := 8.0;
    rzLarge:  Result := 12.0;
  else
    Result := 10.0;
  end;
end;

function TFluiRadioButton.GetEffectiveCardPadding: Single;
begin
  case FRadioSize of
    rzSmall:  Result := Max(6, FCardPadding - 2);
    rzLarge:  Result := FCardPadding + 2;
  else
    Result := Max(6, FCardPadding);
  end;
end;

procedure TFluiRadioButton.DrawIndicator(AGraphics: TGPGraphics;
  const ARect: TGPRectF; ADrawFocusRing: Boolean);
var
  LFillBrush: TGPSolidBrush;
  LBorderPen: TGPPen;
  LFocusPen: TGPPen;
  LDotBrush: TGPSolidBrush;
  LFocusRect: TGPRectF;
  LDotDiameter: Single;
  LDotRect: TGPRectF;
  LBorderColor: TColor;
  LFillColor: TColor;
  LDotColor: TColor;
  LPenWidth: Single;
  LShowCheckedStyle: Boolean;
begin
  // Focus halo ring around circular indicator (rsDefault)
  if ADrawFocusRing and Focused and Enabled then
  begin
    LFocusRect := MakeRect(ARect.X - 2.0, ARect.Y - 2.0,
      ARect.Width + 4.0, ARect.Height + 4.0);
    LFocusPen := TGPPen.Create(ColorToGPColor(FFocusRingColor, 85), 3.0);
    try
      AGraphics.DrawEllipse(LFocusPen, LFocusRect);
    finally
      LFocusPen.Free;
    end;
  end;

  LShowCheckedStyle := FChecked or (FDotProgress > 0.05);

  if not Enabled then
  begin
    if FChecked and FFilledWhenChecked then
    begin
      LFillColor := FLUI_ZINC_300;
      LBorderColor := FLUI_ZINC_300;
      LDotColor := clWhite;
      LPenWidth := 1.5;
    end
    else if FChecked then
    begin
      LFillColor := FLUI_ZINC_100;
      LBorderColor := FLUI_ZINC_300;
      LDotColor := FLUI_ZINC_400;
      LPenWidth := 2.0;
    end
    else
    begin
      LFillColor := FLUI_ZINC_100;
      LBorderColor := FLUI_ZINC_200;
      LDotColor := FLUI_ZINC_400;
      LPenWidth := 1.5;
    end;
  end
  else if LShowCheckedStyle then
  begin
    if FFilledWhenChecked then
    begin
      LFillColor := FAccentColor;
      LBorderColor := FAccentColor;
      LDotColor := FDotColor;
      LPenWidth := 1.5;
    end
    else
    begin
      LFillColor := clWhite;
      LBorderColor := FAccentColor;
      LDotColor := FAccentColor;
      LPenWidth := 2.0;
    end;
  end
  else
  begin
    LFillColor := clWhite;
    if FHovered or FPressed then
      LBorderColor := FHoverBorderColor
    else
      LBorderColor := FBorderColor;
    LDotColor := FDotColor;
    LPenWidth := 1.5;
  end;

  // Background circle fill
  LFillBrush := TGPSolidBrush.Create(ColorToGPColor(LFillColor));
  try
    AGraphics.FillEllipse(LFillBrush, ARect);
  finally
    LFillBrush.Free;
  end;

  // Outer ring stroke
  LBorderPen := TGPPen.Create(ColorToGPColor(LBorderColor), LPenWidth);
  try
    AGraphics.DrawEllipse(LBorderPen, ARect);
  finally
    LBorderPen.Free;
  end;

  // Animated inner dot
  if FDotProgress > 0.01 then
  begin
    if FFilledWhenChecked then
      LDotDiameter := ARect.Width * 0.42 * FDotProgress
    else
      LDotDiameter := ARect.Width * 0.48 * FDotProgress;

    if LDotDiameter > 0.5 then
    begin
      LDotRect := MakeRect(
        ARect.X + (ARect.Width - LDotDiameter) * 0.5,
        ARect.Y + (ARect.Height - LDotDiameter) * 0.5,
        LDotDiameter,
        LDotDiameter
      );
      LDotBrush := TGPSolidBrush.Create(ColorToGPColor(LDotColor));
      try
        AGraphics.FillEllipse(LDotBrush, LDotRect);
      finally
        LDotBrush.Free;
      end;
    end;
  end;
end;

procedure TFluiRadioButton.PaintDefaultStyle(AGraphics: TGPGraphics);
var
  LDiameter: Single;
  LGap: Single;
  LMargin: Single;
  LIndicatorRect: TGPRectF;
  LTextX, LTextW: Single;
  LCapFamily, LDescFamily: TGPFontFamily;
  LCapFont, LDescFont: TGPFont;
  LStrFormat: TGPStringFormat;
  LCapBrush, LDescBrush: TGPSolidBrush;
  LMeasureRect, LCapBounds, LDescBounds: TGPRectF;
  LCapRect, LDescRect: TGPRectF;
  LTotalTextH, LStartY, LDescGap: Single;
  LCapColor, LDescColor: TColor;
begin
  LDiameter := GetIndicatorDiameter;
  LGap := GetIndicatorGap;
  LMargin := 4.0;
  LDescGap := 2.0;

  if FLabelPosition = rlpRight then
  begin
    LTextX := LMargin + LDiameter + LGap;
    LTextW := Max(10.0, Width - LTextX - 2.0);
  end
  else
  begin
    LTextX := 2.0;
    LTextW := Max(10.0, Width - LDiameter - LGap - LMargin - 2.0);
  end;

  CreateSafeGdipFont(Font, False, LCapFamily, LCapFont);
  CreateSafeGdipFont(FDescriptionFont, False, LDescFamily, LDescFont);
  LStrFormat := TGPStringFormat.Create;
  try
    LStrFormat.SetAlignment(StringAlignmentNear);
    LStrFormat.SetLineAlignment(StringAlignmentNear);
    LStrFormat.SetTrimming(StringTrimmingEllipsisCharacter);

    LMeasureRect := MakeRect(0.0, 0.0, LTextW, 1000.0);
    if Caption <> '' then
      AGraphics.MeasureString(Caption, -1, LCapFont, LMeasureRect, LStrFormat, LCapBounds)
    else
      LCapBounds := MakeRect(0.0, 0.0, 0.0, LDiameter);

    if FDescription <> '' then
      AGraphics.MeasureString(FDescription, -1, LDescFont, LMeasureRect, LStrFormat, LDescBounds)
    else
      LDescBounds := MakeRect(0.0, 0.0, 0.0, 0.0);

    if FDescription <> '' then
    begin
      LTotalTextH := LCapBounds.Height + LDescGap + LDescBounds.Height;
      LStartY := Max(2.0, (Height - LTotalTextH) * 0.5);
      LIndicatorRect := MakeRect(
        0.0,
        Max(LMargin, LStartY + (LCapBounds.Height - LDiameter) * 0.5),
        LDiameter,
        LDiameter
      );
    end
    else
    begin
      LStartY := Max(0.0, (Height - LCapBounds.Height) * 0.5);
      LIndicatorRect := MakeRect(
        0.0,
        (Height - LDiameter) * 0.5,
        LDiameter,
        LDiameter
      );
    end;

    if FLabelPosition = rlpRight then
      LIndicatorRect.X := LMargin
    else
      LIndicatorRect.X := Width - LMargin - LDiameter;

    DrawIndicator(AGraphics, LIndicatorRect, True);

    if Enabled then
    begin
      LCapColor := Font.Color;
      LDescColor := FDescriptionFont.Color;
    end
    else
    begin
      LCapColor := FLUI_ZINC_400;
      LDescColor := FLUI_ZINC_400;
    end;

    if Caption <> '' then
    begin
      LCapRect := MakeRect(LTextX, LStartY, LTextW, LCapBounds.Height + 2.0);
      LCapBrush := TGPSolidBrush.Create(ColorToGPColor(LCapColor));
      try
        AGraphics.DrawString(Caption, -1, LCapFont, LCapRect, LStrFormat, LCapBrush);
      finally
        LCapBrush.Free;
      end;
    end;

    if FDescription <> '' then
    begin
      LDescRect := MakeRect(LTextX, LStartY + LCapBounds.Height + LDescGap,
        LTextW, Max(4.0, Height - (LStartY + LCapBounds.Height + LDescGap) - 2.0));
      LDescBrush := TGPSolidBrush.Create(ColorToGPColor(LDescColor));
      try
        AGraphics.DrawString(FDescription, -1, LDescFont, LDescRect, LStrFormat, LDescBrush);
      finally
        LDescBrush.Free;
      end;
    end;
  finally
    LStrFormat.Free;
    LDescFont.Free;
    LDescFamily.Free;
    LCapFont.Free;
    LCapFamily.Free;
  end;
end;

procedure TFluiRadioButton.PaintCardStyle(AGraphics: TGPGraphics);
var
  LInset: Single;
  LCardRect, LFocusRect: TGPRectF;
  LCardPath, LFocusPath: TGPGraphicsPath;
  LCardBrush: TGPSolidBrush;
  LCardPen, LFocusPen: TGPPen;
  LFillColor, LBorderColor: TColor;
  LBorderWidth: Single;
  LPad, LDiameter, LGap: Single;
  LIndicatorRect: TGPRectF;
  LTextX, LTextW: Single;
  LCapFamily, LDescFamily: TGPFontFamily;
  LCapFont, LDescFont: TGPFont;
  LStrFormat: TGPStringFormat;
  LCapBrush, LDescBrush: TGPSolidBrush;
  LMeasureRect, LCapBounds, LDescBounds: TGPRectF;
  LCapRect, LDescRect: TGPRectF;
  LTotalTextH, LStartY, LDescGap: Single;
  LCapColor, LDescColor: TColor;
begin
  LInset := 3.5;
  LCardRect := MakeRect(LInset, LInset,
    Max(10.0, Width - LInset * 2.0),
    Max(10.0, Height - LInset * 2.0));

  // Focus halo around card
  if Focused and Enabled then
  begin
    LFocusRect := MakeRect(LCardRect.X - 1.5, LCardRect.Y - 1.5,
      LCardRect.Width + 3.0, LCardRect.Height + 3.0);
    LFocusPath := CreateRoundedRectPath(LFocusRect, FCardRounding + 1.5);
    LFocusPen := TGPPen.Create(ColorToGPColor(FFocusRingColor, 75), 3.0);
    try
      AGraphics.DrawPath(LFocusPen, LFocusPath);
    finally
      LFocusPen.Free;
      LFocusPath.Free;
    end;
  end;

  if not Enabled then
  begin
    LFillColor := FLUI_ZINC_50;
    LBorderColor := FLUI_ZINC_200;
    LBorderWidth := 1.0;
  end
  else if FChecked then
  begin
    LFillColor := FCardSelectedColor;
    LBorderColor := FCardSelectedBorderColor;
    LBorderWidth := 1.75;
  end
  else if FHovered or FPressed then
  begin
    LFillColor := FCardHoverColor;
    LBorderColor := FLUI_ZINC_300;
    LBorderWidth := 1.25;
  end
  else
  begin
    LFillColor := FCardColor;
    LBorderColor := FCardBorderColor;
    LBorderWidth := 1.0;
  end;

  LCardPath := CreateRoundedRectPath(LCardRect, FCardRounding);
  try
    LCardBrush := TGPSolidBrush.Create(ColorToGPColor(LFillColor));
    try
      AGraphics.FillPath(LCardBrush, LCardPath);
    finally
      LCardBrush.Free;
    end;

    LCardPen := TGPPen.Create(ColorToGPColor(LBorderColor), LBorderWidth);
    try
      AGraphics.DrawPath(LCardPen, LCardPath);
    finally
      LCardPen.Free;
    end;
  finally
    LCardPath.Free;
  end;

  // Inner layout
  LPad := GetEffectiveCardPadding;
  LDiameter := GetIndicatorDiameter;
  LGap := GetIndicatorGap;
  LDescGap := 3.0;

  if FLabelPosition = rlpRight then
  begin
    LTextX := LCardRect.X + LPad + LDiameter + LGap;
    LTextW := Max(10.0, LCardRect.X + LCardRect.Width - LPad - LTextX);
  end
  else
  begin
    LTextX := LCardRect.X + LPad;
    LTextW := Max(10.0, LCardRect.Width - (LPad * 2.0) - LDiameter - LGap);
  end;

  CreateSafeGdipFont(Font, FCardBoldCaption, LCapFamily, LCapFont);
  CreateSafeGdipFont(FDescriptionFont, False, LDescFamily, LDescFont);
  LStrFormat := TGPStringFormat.Create;
  try
    LStrFormat.SetAlignment(StringAlignmentNear);
    LStrFormat.SetLineAlignment(StringAlignmentNear);
    LStrFormat.SetTrimming(StringTrimmingEllipsisCharacter);

    LMeasureRect := MakeRect(0.0, 0.0, LTextW, 1000.0);
    if Caption <> '' then
      AGraphics.MeasureString(Caption, -1, LCapFont, LMeasureRect, LStrFormat, LCapBounds)
    else
      LCapBounds := MakeRect(0.0, 0.0, 0.0, LDiameter);

    if FDescription <> '' then
      AGraphics.MeasureString(FDescription, -1, LDescFont, LMeasureRect, LStrFormat, LDescBounds)
    else
      LDescBounds := MakeRect(0.0, 0.0, 0.0, 0.0);

    if FDescription <> '' then
    begin
      LTotalTextH := LCapBounds.Height + LDescGap + LDescBounds.Height;
      LStartY := Max(LCardRect.Y + 6.0, LCardRect.Y + (LCardRect.Height - LTotalTextH) * 0.5);
      LIndicatorRect := MakeRect(
        0.0,
        Max(LCardRect.Y + 6.0, LStartY + (LCapBounds.Height - LDiameter) * 0.5),
        LDiameter,
        LDiameter
      );
    end
    else
    begin
      LStartY := LCardRect.Y + (LCardRect.Height - LCapBounds.Height) * 0.5;
      LIndicatorRect := MakeRect(
        0.0,
        LCardRect.Y + (LCardRect.Height - LDiameter) * 0.5,
        LDiameter,
        LDiameter
      );
    end;

    if FLabelPosition = rlpRight then
      LIndicatorRect.X := LCardRect.X + LPad
    else
      LIndicatorRect.X := LCardRect.X + LCardRect.Width - LPad - LDiameter;

    DrawIndicator(AGraphics, LIndicatorRect, False);

    if Enabled then
    begin
      LCapColor := Font.Color;
      LDescColor := FDescriptionFont.Color;
    end
    else
    begin
      LCapColor := FLUI_ZINC_400;
      LDescColor := FLUI_ZINC_400;
    end;

    if Caption <> '' then
    begin
      LCapRect := MakeRect(LTextX, LStartY, LTextW, LCapBounds.Height + 2.0);
      LCapBrush := TGPSolidBrush.Create(ColorToGPColor(LCapColor));
      try
        AGraphics.DrawString(Caption, -1, LCapFont, LCapRect, LStrFormat, LCapBrush);
      finally
        LCapBrush.Free;
      end;
    end;

    if FDescription <> '' then
    begin
      LDescRect := MakeRect(LTextX, LStartY + LCapBounds.Height + LDescGap,
        LTextW, Max(4.0, LCardRect.Y + LCardRect.Height - (LStartY + LCapBounds.Height + LDescGap) - 4.0));
      LDescBrush := TGPSolidBrush.Create(ColorToGPColor(LDescColor));
      try
        AGraphics.DrawString(FDescription, -1, LDescFont, LDescRect, LStrFormat, LDescBrush);
      finally
        LDescBrush.Free;
      end;
    end;
  finally
    LStrFormat.Free;
    LDescFont.Free;
    LDescFamily.Free;
    LCapFont.Free;
    LCapFamily.Free;
  end;
end;

procedure TFluiRadioButton.PaintPillStyle(AGraphics: TGPGraphics);
var
  LInset: Single;
  LPillRect, LFocusRect: TGPRectF;
  LPillRadius: Single;
  LPillPath, LFocusPath: TGPGraphicsPath;
  LPillBrush: TGPSolidBrush;
  LPillPen, LFocusPen: TGPPen;
  LFillColor, LBorderColor, LTextColor: TColor;
  LBorderWidth: Single;
  LDiameter, LGap, LPadX: Single;
  LIndicatorRect, LMeasureRect, LTextBounds, LTextRect: TGPRectF;
  LContentW, LStartX, LMaxTextW: Single;
  LCapFamily: TGPFontFamily;
  LCapFont: TGPFont;
  LStrFormat: TGPStringFormat;
  LTextBrush: TGPSolidBrush;
begin
  LInset := 3.5;
  LPillRect := MakeRect(LInset, LInset,
    Max(12.0, Width - LInset * 2.0),
    Max(12.0, Height - LInset * 2.0));
  LPillRadius := LPillRect.Height * 0.5;

  // Focus halo around pill
  if Focused and Enabled then
  begin
    LFocusRect := MakeRect(LPillRect.X - 1.5, LPillRect.Y - 1.5,
      LPillRect.Width + 3.0, LPillRect.Height + 3.0);
    LFocusPath := CreateRoundedRectPath(LFocusRect, LPillRadius + 1.5);
    LFocusPen := TGPPen.Create(ColorToGPColor(FFocusRingColor, 80), 3.0);
    try
      AGraphics.DrawPath(LFocusPen, LFocusPath);
    finally
      LFocusPen.Free;
      LFocusPath.Free;
    end;
  end;

  if not Enabled then
  begin
    LFillColor := FLUI_ZINC_100;
    LBorderColor := FLUI_ZINC_200;
    LTextColor := FLUI_ZINC_400;
    LBorderWidth := 1.0;
  end
  else if FChecked then
  begin
    LFillColor := FCardSelectedColor;
    LBorderColor := FCardSelectedBorderColor;
    LTextColor := FAccentColor;
    LBorderWidth := 1.5;
  end
  else if FHovered or FPressed then
  begin
    LFillColor := FCardHoverColor;
    LBorderColor := FLUI_ZINC_300;
    LTextColor := Font.Color;
    LBorderWidth := 1.25;
  end
  else
  begin
    LFillColor := FCardColor;
    LBorderColor := FCardBorderColor;
    LTextColor := Font.Color;
    LBorderWidth := 1.0;
  end;

  LPillPath := CreateRoundedRectPath(LPillRect, LPillRadius);
  try
    LPillBrush := TGPSolidBrush.Create(ColorToGPColor(LFillColor));
    try
      AGraphics.FillPath(LPillBrush, LPillPath);
    finally
      LPillBrush.Free;
    end;

    LPillPen := TGPPen.Create(ColorToGPColor(LBorderColor), LBorderWidth);
    try
      AGraphics.DrawPath(LPillPen, LPillPath);
    finally
      LPillPen.Free;
    end;
  finally
    LPillPath.Free;
  end;

  case FRadioSize of
    rzSmall:
      begin
        LDiameter := 14.0;
        LGap := 6.0;
        LPadX := 10.0;
      end;
    rzLarge:
      begin
        LDiameter := 20.0;
        LGap := 9.0;
        LPadX := 16.0;
      end;
  else
    begin
      LDiameter := 16.0;
      LGap := 8.0;
      LPadX := 13.0;
    end;
  end;

  CreateSafeGdipFont(Font, FChecked, LCapFamily, LCapFont);
  LStrFormat := TGPStringFormat.Create;
  try
    LStrFormat.SetAlignment(StringAlignmentNear);
    LStrFormat.SetLineAlignment(StringAlignmentCenter);
    LStrFormat.SetTrimming(StringTrimmingEllipsisCharacter);
    LStrFormat.SetFormatFlags(StringFormatFlagsNoWrap);

    LMaxTextW := Max(8.0, LPillRect.Width - (LPadX * 2.0) - LDiameter - LGap);
    LMeasureRect := MakeRect(0.0, 0.0, LMaxTextW, LPillRect.Height);

    if Caption <> '' then
      AGraphics.MeasureString(Caption, -1, LCapFont, LMeasureRect, LStrFormat, LTextBounds)
    else
      LTextBounds := MakeRect(0.0, 0.0, 0.0, 0.0);

    LContentW := LDiameter;
    if Caption <> '' then
      LContentW := LContentW + LGap + Min(LTextBounds.Width + 2.0, LMaxTextW);

    LStartX := LPillRect.X + Max(LPadX, (LPillRect.Width - LContentW) * 0.5);

    if FLabelPosition = rlpRight then
    begin
      LIndicatorRect := MakeRect(
        LStartX,
        LPillRect.Y + (LPillRect.Height - LDiameter) * 0.5,
        LDiameter,
        LDiameter
      );
      LTextRect := MakeRect(
        LIndicatorRect.X + LDiameter + LGap,
        LPillRect.Y,
        Max(4.0, LPillRect.X + LPillRect.Width - LPadX - (LIndicatorRect.X + LDiameter + LGap)),
        LPillRect.Height
      );
    end
    else
    begin
      LTextRect := MakeRect(
        LStartX,
        LPillRect.Y,
        Min(LTextBounds.Width + 2.0, LMaxTextW),
        LPillRect.Height
      );
      LIndicatorRect := MakeRect(
        LTextRect.X + LTextRect.Width + LGap,
        LPillRect.Y + (LPillRect.Height - LDiameter) * 0.5,
        LDiameter,
        LDiameter
      );
    end;

    DrawIndicator(AGraphics, LIndicatorRect, False);

    if Caption <> '' then
    begin
      LTextBrush := TGPSolidBrush.Create(ColorToGPColor(LTextColor));
      try
        AGraphics.DrawString(Caption, -1, LCapFont, LTextRect, LStrFormat, LTextBrush);
      finally
        LTextBrush.Free;
      end;
    end;
  finally
    LStrFormat.Free;
    LCapFont.Free;
    LCapFamily.Free;
  end;
end;

procedure TFluiRadioButton.Paint;
var
  LGraphics: TGPGraphics;
  LBgBrush: TGPSolidBrush;
begin
  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);
    LGraphics.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

    // Clear control surface cleanly with background color (no flicker)
    LBgBrush := TGPSolidBrush.Create(ColorToGPColor(Color));
    try
      LGraphics.FillRectangle(LBgBrush, 0, 0, Width, Height);
    finally
      LBgBrush.Free;
    end;

    case FRadioStyle of
      rsDefault: PaintDefaultStyle(LGraphics);
      rsCard:    PaintCardStyle(LGraphics);
      rsPill:    PaintPillStyle(LGraphics);
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiRadioButton.SetValue(const AValue: string);
begin
  FValue := AValue;
end;

procedure TFluiRadioButton.SetDescription(const AValue: string);
begin
  if FDescription <> AValue then
  begin
    FDescription := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetDescriptionFont(const AValue: TFont);
begin
  FDescriptionFont.Assign(AValue);
end;

procedure TFluiRadioButton.SetGroupIndex(const AValue: Integer);
begin
  if FGroupIndex <> AValue then
  begin
    FGroupIndex := AValue;
    if FChecked then
      UncheckSiblings;
  end;
end;

procedure TFluiRadioButton.SetRadioStyle(const AValue: TFluiRadioStyle);
begin
  if FRadioStyle <> AValue then
  begin
    FRadioStyle := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetRadioSize(const AValue: TFluiRadioSize);
begin
  if FRadioSize <> AValue then
  begin
    FRadioSize := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetLabelPosition(const AValue: TFluiRadioLabelPosition);
begin
  if FLabelPosition <> AValue then
  begin
    FLabelPosition := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetFilledWhenChecked(const AValue: Boolean);
begin
  if FFilledWhenChecked <> AValue then
  begin
    FFilledWhenChecked := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetAnimate(const AValue: Boolean);
begin
  FAnimate := AValue;
  if not FAnimate then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    if FChecked then
      FDotProgress := 1.0
    else
      FDotProgress := 0.0;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetAccentColor(const AValue: TColor);
begin
  if FAccentColor <> AValue then
  begin
    FAccentColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetBorderColor(const AValue: TColor);
begin
  if FBorderColor <> AValue then
  begin
    FBorderColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetHoverBorderColor(const AValue: TColor);
begin
  if FHoverBorderColor <> AValue then
  begin
    FHoverBorderColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetFocusRingColor(const AValue: TColor);
begin
  if FFocusRingColor <> AValue then
  begin
    FFocusRingColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetDotColor(const AValue: TColor);
begin
  if FDotColor <> AValue then
  begin
    FDotColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardRounding(const AValue: Integer);
begin
  if FCardRounding <> AValue then
  begin
    FCardRounding := Max(0, AValue);
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardColor(const AValue: TColor);
begin
  if FCardColor <> AValue then
  begin
    FCardColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardSelectedColor(const AValue: TColor);
begin
  if FCardSelectedColor <> AValue then
  begin
    FCardSelectedColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardHoverColor(const AValue: TColor);
begin
  if FCardHoverColor <> AValue then
  begin
    FCardHoverColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardBorderColor(const AValue: TColor);
begin
  if FCardBorderColor <> AValue then
  begin
    FCardBorderColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardSelectedBorderColor(const AValue: TColor);
begin
  if FCardSelectedBorderColor <> AValue then
  begin
    FCardSelectedBorderColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardPadding(const AValue: Integer);
begin
  if FCardPadding <> AValue then
  begin
    FCardPadding := Max(4, AValue);
    Invalidate;
  end;
end;

procedure TFluiRadioButton.SetCardBoldCaption(const AValue: Boolean);
begin
  if FCardBoldCaption <> AValue then
  begin
    FCardBoldCaption := AValue;
    Invalidate;
  end;
end;

{ TFluiRadioGroup }

constructor TFluiRadioGroup.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Inc(FUpdating);
  try
    ControlStyle := ControlStyle + [csOpaque, csSetCaption] - [csAcceptsControls];
    DoubleBuffered := True;
    TabStop := False;

    FButtons := TList.Create;

    FItems := TStringList.Create;
    FItems.OnChange := StringsChanged;

    FDescriptions := TStringList.Create;
    FDescriptions.OnChange := StringsChanged;

    FValues := TStringList.Create;
    FValues.OnChange := StringsChanged;

    FCaptionFont := TFont.Create;
    FCaptionFont.Name := 'Google Sans';
    FCaptionFont.Size := 10;
    FCaptionFont.Style := [fsBold];
    FCaptionFont.Color := FLUI_ZINC_900;
    FCaptionFont.OnChange := FontOptionChanged;

    FDescriptionFont := TFont.Create;
    FDescriptionFont.Name := 'Google Sans';
    FDescriptionFont.Size := 9;
    FDescriptionFont.Color := FLUI_ZINC_500;
    FDescriptionFont.OnChange := FontOptionChanged;

    Width := 280;
    Height := 160;

    Font.Name := 'Google Sans';
    Font.Size := 10;
    Font.Color := FLUI_ZINC_900;

    FItemIndex := -1;
    FOrientation := roVertical;
    FDensity := rdDefault;
    FRadioStyle := rsDefault;
    FRadioSize := rzMedium;
    FLabelPosition := rlpRight;
    FColumns := 1;
    FItemSpacing := -1;
    FItemHeight := 0;

    FAccentColor := FLUI_BLUE_600;
    FBorderColor := FLUI_ZINC_300;
    FHoverBorderColor := FLUI_BLUE_600;
    FFocusRingColor := FLUI_BLUE_600;
    FDotColor := clWhite;
    FFilledWhenChecked := True;
    FAnimate := True;

    FCardRounding := 10;
    FCardColor := clWhite;
    FCardSelectedColor := FLUI_BLUE_50;
    FCardHoverColor := FLUI_ZINC_50;
    FCardBorderColor := FLUI_ZINC_200;
    FCardSelectedBorderColor := FLUI_BLUE_600;
    FCardPadding := -1;
    FCardBoldCaption := True;

    FShowFrame := False;
    FFrameColor := FLUI_ZINC_200;
    FFrameRounding := 10;
  finally
    Dec(FUpdating);
  end;
end;

destructor TFluiRadioGroup.Destroy;
var
  I: Integer;
begin
  Inc(FUpdating);
  if Assigned(FItems) then
    FItems.OnChange := nil;
  if Assigned(FDescriptions) then
    FDescriptions.OnChange := nil;
  if Assigned(FValues) then
    FValues.OnChange := nil;

  if Assigned(FButtons) then
  begin
    for I := FButtons.Count - 1 downto 0 do
      TObject(FButtons[I]).Free;
    FreeAndNil(FButtons);
  end;

  FreeAndNil(FValues);
  FreeAndNil(FDescriptions);
  FreeAndNil(FItems);
  FreeAndNil(FDescriptionFont);
  FreeAndNil(FCaptionFont);
  inherited Destroy;
end;

procedure TFluiRadioGroup.Loaded;
begin
  inherited Loaded;
  RebuildButtons;
end;

procedure TFluiRadioGroup.BeginUpdate;
begin
  Inc(FUpdating);
end;

procedure TFluiRadioGroup.EndUpdate;
begin
  if FUpdating > 0 then
    Dec(FUpdating);
  if FUpdating = 0 then
  begin
    RebuildButtons;
    Invalidate;
  end;
end;

function TFluiRadioGroup.GetItems: TStrings;
begin
  Result := FItems;
end;

procedure TFluiRadioGroup.SetItems(const AValue: TStrings);
begin
  FItems.Assign(AValue);
end;

function TFluiRadioGroup.GetDescriptions: TStrings;
begin
  Result := FDescriptions;
end;

procedure TFluiRadioGroup.SetDescriptions(const AValue: TStrings);
begin
  FDescriptions.Assign(AValue);
end;

function TFluiRadioGroup.GetValues: TStrings;
begin
  Result := FValues;
end;

procedure TFluiRadioGroup.SetValues(const AValue: TStrings);
begin
  FValues.Assign(AValue);
end;

procedure TFluiRadioGroup.StringsChanged(Sender: TObject);
begin
  if FUpdating = 0 then
    RebuildButtons;
end;

procedure TFluiRadioGroup.FontOptionChanged(Sender: TObject);
begin
  if FUpdating = 0 then
  begin
    SyncButtonProperties;
    ArrangeButtons;
    Invalidate;
  end;
end;

function TFluiRadioGroup.GetButton(Index: Integer): TFluiRadioButton;
begin
  Result := TFluiRadioButton(FButtons[Index]);
end;

function TFluiRadioGroup.GetButtonCount: Integer;
begin
  Result := FButtons.Count;
end;

function TFluiRadioGroup.GetEffectiveSpacing: Integer;
begin
  if FItemSpacing >= 0 then
    Exit(FItemSpacing);

  if FRadioStyle = rsCard then
  begin
    case FDensity of
      rdCompact:     Result := 6;
      rdComfortable: Result := 14;
    else
      Result := 10;
    end;
  end
  else if FRadioStyle = rsPill then
  begin
    case FDensity of
      rdCompact:     Result := 6;
      rdComfortable: Result := 12;
    else
      Result := 8;
    end;
  end
  else
  begin
    case FDensity of
      rdCompact:     Result := 2;
      rdComfortable: Result := 12;
    else
      Result := 6;
    end;
  end;
end;

function TFluiRadioGroup.GetEffectiveCardPadding: Integer;
begin
  if FCardPadding >= 0 then
    Exit(FCardPadding);

  case FDensity of
    rdCompact:     Result := 10;
    rdComfortable: Result := 18;
  else
    Result := 14;
  end;
end;

function TFluiRadioGroup.GetEffectiveItemHeight: Integer;
var
  LHasDesc: Boolean;
  I: Integer;
begin
  if FItemHeight > 0 then
    Exit(FItemHeight);

  LHasDesc := False;
  for I := 0 to FDescriptions.Count - 1 do
  begin
    if Trim(FDescriptions[I]) <> '' then
    begin
      LHasDesc := True;
      Break;
    end;
  end;

  case FRadioStyle of
    rsCard:
      begin
        if LHasDesc then
        begin
          case FDensity of
            rdCompact:     Result := 58;
            rdComfortable: Result := 80;
          else
            Result := 68;
          end;
        end
        else
        begin
          case FDensity of
            rdCompact:     Result := 42;
            rdComfortable: Result := 58;
          else
            Result := 48;
          end;
        end;
      end;
    rsPill:
      begin
        case FDensity of
          rdCompact:     Result := 32;
          rdComfortable: Result := 44;
        else
          Result := 38;
        end;
      end;
  else
    begin
      if LHasDesc then
      begin
        case FDensity of
          rdCompact:     Result := 44;
          rdComfortable: Result := 60;
        else
          Result := 50;
        end;
      end
      else
      begin
        case FDensity of
          rdCompact:     Result := 26;
          rdComfortable: Result := 38;
        else
          Result := 32;
        end;
      end;
    end;
  end;

  if FRadioSize = rzLarge then
    Inc(Result, 4)
  else if FRadioSize = rzSmall then
    Dec(Result, 2);
end;

function TFluiRadioGroup.GetCaptionHeaderHeight: Integer;
begin
  if Trim(Caption) = '' then
    Result := 0
  else
    Result := Abs(FCaptionFont.Size) + 18;
end;

function TFluiRadioGroup.GetEffectiveColumns: Integer;
begin
  if FColumns > 1 then
    Result := FColumns
  else if FOrientation = roHorizontal then
    Result := Max(1, FButtons.Count)
  else
    Result := 1;
end;

procedure TFluiRadioGroup.ButtonSelected(Sender: TObject);
var
  LIdx: Integer;
begin
  if FUpdating > 0 then
    Exit;

  LIdx := FButtons.IndexOf(Sender);
  if (LIdx >= 0) and (LIdx <> FItemIndex) then
  begin
    FItemIndex := LIdx;
    if (not (csLoading in ComponentState)) and (not (csDestroying in ComponentState)) then
    begin
      if Assigned(FOnChange) then
        FOnChange(Self);
    end;
  end;
end;

procedure TFluiRadioGroup.RebuildButtons;
var
  I: Integer;
  LBtn: TFluiRadioButton;
begin
  if csDestroying in ComponentState then
    Exit;

  Inc(FUpdating);
  try
    // Remove excess buttons
    while FButtons.Count > FItems.Count do
    begin
      LBtn := TFluiRadioButton(FButtons[FButtons.Count - 1]);
      FButtons.Delete(FButtons.Count - 1);
      LBtn.Free;
    end;

    // Create needed buttons
    while FButtons.Count < FItems.Count do
    begin
      LBtn := TFluiRadioButton.Create(Self);
      LBtn.Name := '';
      LBtn.Parent := Self;
      LBtn.GroupIndex := 0;
      LBtn.FInternalNotify := ButtonSelected;
      FButtons.Add(LBtn);
    end;

    if FItemIndex >= FItems.Count then
      FItemIndex := FItems.Count - 1;

    SyncButtonProperties;

    for I := 0 to FButtons.Count - 1 do
    begin
      LBtn := TFluiRadioButton(FButtons[I]);
      LBtn.SetCheckedInternal(I = FItemIndex, False);
    end;
  finally
    Dec(FUpdating);
  end;

  ArrangeButtons;
  Invalidate;
end;

procedure TFluiRadioGroup.SyncButtonProperties;
var
  I: Integer;
  LBtn: TFluiRadioButton;
  LCardPad: Integer;
begin
  if not Assigned(FButtons) then
    Exit;
  LCardPad := GetEffectiveCardPadding;

  for I := 0 to FButtons.Count - 1 do
  begin
    LBtn := TFluiRadioButton(FButtons[I]);
    LBtn.Caption := FItems[I];
    if I < FDescriptions.Count then
      LBtn.Description := FDescriptions[I]
    else
      LBtn.Description := '';

    if (I < FValues.Count) and (FValues[I] <> '') then
      LBtn.Value := FValues[I]
    else
      LBtn.Value := FItems[I];

    LBtn.TabOrder := I;
    LBtn.Color := Color;
    LBtn.Enabled := Enabled;
    LBtn.Font.Assign(Font);
    LBtn.DescriptionFont.Assign(FDescriptionFont);
    LBtn.RadioStyle := FRadioStyle;
    LBtn.RadioSize := FRadioSize;
    LBtn.LabelPosition := FLabelPosition;
    LBtn.AccentColor := FAccentColor;
    LBtn.BorderColor := FBorderColor;
    LBtn.HoverBorderColor := FHoverBorderColor;
    LBtn.FocusRingColor := FFocusRingColor;
    LBtn.DotColor := FDotColor;
    LBtn.FilledWhenChecked := FFilledWhenChecked;
    LBtn.Animate := FAnimate;
    LBtn.CardRounding := FCardRounding;
    LBtn.CardColor := FCardColor;
    LBtn.CardSelectedColor := FCardSelectedColor;
    LBtn.CardHoverColor := FCardHoverColor;
    LBtn.CardBorderColor := FCardBorderColor;
    LBtn.CardSelectedBorderColor := FCardSelectedBorderColor;
    LBtn.CardPadding := LCardPad;
    LBtn.CardBoldCaption := FCardBoldCaption;
  end;
end;

procedure TFluiRadioGroup.ArrangeButtons;
var
  LCols, LRows: Integer;
  LSpacing: Integer;
  LFramePad: Integer;
  LTopOffset: Integer;
  LAvailW, LAvailH: Integer;
  LCellW, LCellH: Integer;
  I, LRow, LCol: Integer;
  LBtn: TFluiRadioButton;
begin
  if (not Assigned(FButtons)) or (FButtons.Count = 0) or (csDestroying in ComponentState) then
    Exit;

  LCols := GetEffectiveColumns;
  LRows := Ceil(FButtons.Count / LCols);
  LSpacing := GetEffectiveSpacing;

  if FShowFrame then
    LFramePad := 12
  else
    LFramePad := 2;

  LTopOffset := LFramePad + GetCaptionHeaderHeight;
  LAvailW := Max(20, Width - (LFramePad * 2));
  LAvailH := Max(20, Height - LTopOffset - LFramePad);

  LCellW := Max(20, (LAvailW - (LSpacing * (LCols - 1))) div LCols);

  if FItemHeight > 0 then
    LCellH := FItemHeight
  else if (LRows = 1) and (FOrientation = roHorizontal) then
    LCellH := Min(GetEffectiveItemHeight, LAvailH)
  else
  begin
    LCellH := GetEffectiveItemHeight;
    if (LCellH * LRows + LSpacing * (LRows - 1)) > LAvailH then
      LCellH := Max(24, (LAvailH - LSpacing * (LRows - 1)) div LRows);
  end;

  for I := 0 to FButtons.Count - 1 do
  begin
    LCol := I mod LCols;
    LRow := I div LCols;
    LBtn := TFluiRadioButton(FButtons[I]);
    LBtn.SetBounds(
      LFramePad + LCol * (LCellW + LSpacing),
      LTopOffset + LRow * (LCellH + LSpacing),
      LCellW,
      LCellH
    );
  end;
end;

procedure TFluiRadioGroup.Paint;
var
  LGraphics: TGPGraphics;
  LBgBrush: TGPSolidBrush;
  LFrameRect: TGPRectF;
  LFramePath: TGPGraphicsPath;
  LFramePen: TGPPen;
  LCapFamily: TGPFontFamily;
  LCapFont: TGPFont;
  LStrFormat: TGPStringFormat;
  LCapBrush: TGPSolidBrush;
  LCapRect: TGPRectF;
  LPad: Single;
  LCapColor: TColor;
begin
  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);
    LGraphics.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

    LBgBrush := TGPSolidBrush.Create(ColorToGPColor(Color));
    try
      LGraphics.FillRectangle(LBgBrush, 0, 0, Width, Height);
    finally
      LBgBrush.Free;
    end;

    if FShowFrame then
    begin
      LFrameRect := MakeRect(1.0, 1.0, Max(4.0, Width - 2.0), Max(4.0, Height - 2.0));
      LFramePath := CreateRoundedRectPath(LFrameRect, FFrameRounding);
      LFramePen := TGPPen.Create(ColorToGPColor(FFrameColor), 1.0);
      try
        LGraphics.DrawPath(LFramePen, LFramePath);
      finally
        LFramePen.Free;
        LFramePath.Free;
      end;
      LPad := 12.0;
    end
    else
      LPad := 4.0;

    if Trim(Caption) <> '' then
    begin
      CreateSafeGdipFont(FCaptionFont, False, LCapFamily, LCapFont);
      LStrFormat := TGPStringFormat.Create;
      try
        LStrFormat.SetAlignment(StringAlignmentNear);
        LStrFormat.SetLineAlignment(StringAlignmentNear);
        LStrFormat.SetTrimming(StringTrimmingEllipsisCharacter);

        if Enabled then
          LCapColor := FCaptionFont.Color
        else
          LCapColor := FLUI_ZINC_400;

        LCapRect := MakeRect(LPad, LPad, Max(10.0, Width - LPad * 2.0),
          GetCaptionHeaderHeight);
        LCapBrush := TGPSolidBrush.Create(ColorToGPColor(LCapColor));
        try
          LGraphics.DrawString(Caption, -1, LCapFont, LCapRect, LStrFormat, LCapBrush);
        finally
          LCapBrush.Free;
        end;
      finally
        LStrFormat.Free;
        LCapFont.Free;
        LCapFamily.Free;
      end;
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiRadioGroup.Resize;
begin
  inherited Resize;
  ArrangeButtons;
  Invalidate;
end;

procedure TFluiRadioGroup.WMSetFocus(var Message: TWMSetFocus);
var
  LTarget: TFluiRadioButton;
begin
  inherited;
  if FButtons.Count > 0 then
  begin
    if (FItemIndex >= 0) and (FItemIndex < FButtons.Count) then
      LTarget := TFluiRadioButton(FButtons[FItemIndex])
    else
      LTarget := TFluiRadioButton(FButtons[0]);

    if LTarget.CanFocus then
      LTarget.SetFocus;
  end;
end;

procedure TFluiRadioGroup.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiRadioGroup.CMFontChanged(var Message: TMessage);
begin
  inherited;
  if FUpdating = 0 then
    SyncButtonProperties;
end;

procedure TFluiRadioGroup.CMTextChanged(var Message: TMessage);
begin
  inherited;
  ArrangeButtons;
  Invalidate;
end;

procedure TFluiRadioGroup.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  if FUpdating = 0 then
    SyncButtonProperties;
  Invalidate;
end;

procedure TFluiRadioGroup.CMColorChanged(var Message: TMessage);
begin
  inherited;
  if FUpdating = 0 then
    SyncButtonProperties;
  Invalidate;
end;

procedure TFluiRadioGroup.SetItemIndex(const AValue: Integer);
var
  LNewIndex: Integer;
  I: Integer;
begin
  if csLoading in ComponentState then
  begin
    FItemIndex := AValue;
    Exit;
  end;

  LNewIndex := AValue;
  if LNewIndex < -1 then
    LNewIndex := -1;
  if LNewIndex >= FButtons.Count then
    LNewIndex := FButtons.Count - 1;

  if FItemIndex <> LNewIndex then
  begin
    FItemIndex := LNewIndex;
    Inc(FUpdating);
    try
      for I := 0 to FButtons.Count - 1 do
        TFluiRadioButton(FButtons[I]).SetCheckedInternal(I = FItemIndex, False);
    finally
      Dec(FUpdating);
    end;

    if (not (csDestroying in ComponentState)) and Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

function TFluiRadioGroup.GetSelectedValue: string;
begin
  if (FItemIndex >= 0) and (FItemIndex < FItems.Count) then
  begin
    if (FItemIndex < FValues.Count) and (FValues[FItemIndex] <> '') then
      Result := FValues[FItemIndex]
    else
      Result := FItems[FItemIndex];
  end
  else
    Result := '';
end;

procedure TFluiRadioGroup.SetSelectedValue(const AValue: string);
var
  I: Integer;
  LCandidate: string;
begin
  for I := 0 to FItems.Count - 1 do
  begin
    if (I < FValues.Count) and (FValues[I] <> '') then
      LCandidate := FValues[I]
    else
      LCandidate := FItems[I];

    if SameText(LCandidate, AValue) then
    begin
      ItemIndex := I;
      Exit;
    end;
  end;
  ItemIndex := -1;
end;

procedure TFluiRadioGroup.SetOrientation(const AValue: TFluiRadioOrientation);
begin
  if FOrientation <> AValue then
  begin
    FOrientation := AValue;
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetDensity(const AValue: TFluiRadioDensity);
begin
  if FDensity <> AValue then
  begin
    FDensity := AValue;
    SyncButtonProperties;
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetRadioStyle(const AValue: TFluiRadioStyle);
begin
  if FRadioStyle <> AValue then
  begin
    FRadioStyle := AValue;
    SyncButtonProperties;
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetRadioSize(const AValue: TFluiRadioSize);
begin
  if FRadioSize <> AValue then
  begin
    FRadioSize := AValue;
    SyncButtonProperties;
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetLabelPosition(const AValue: TFluiRadioLabelPosition);
begin
  if FLabelPosition <> AValue then
  begin
    FLabelPosition := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetColumns(const AValue: Integer);
var
  LCols: Integer;
begin
  LCols := Max(1, AValue);
  if FColumns <> LCols then
  begin
    FColumns := LCols;
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetItemSpacing(const AValue: Integer);
begin
  if FItemSpacing <> AValue then
  begin
    FItemSpacing := AValue;
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetItemHeight(const AValue: Integer);
begin
  if FItemHeight <> AValue then
  begin
    FItemHeight := Max(0, AValue);
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetCaptionFont(const AValue: TFont);
begin
  FCaptionFont.Assign(AValue);
end;

procedure TFluiRadioGroup.SetDescriptionFont(const AValue: TFont);
begin
  FDescriptionFont.Assign(AValue);
end;

procedure TFluiRadioGroup.SetAccentColor(const AValue: TColor);
begin
  if FAccentColor <> AValue then
  begin
    FAccentColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetBorderColor(const AValue: TColor);
begin
  if FBorderColor <> AValue then
  begin
    FBorderColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetHoverBorderColor(const AValue: TColor);
begin
  if FHoverBorderColor <> AValue then
  begin
    FHoverBorderColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetFocusRingColor(const AValue: TColor);
begin
  if FFocusRingColor <> AValue then
  begin
    FFocusRingColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetDotColor(const AValue: TColor);
begin
  if FDotColor <> AValue then
  begin
    FDotColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetFilledWhenChecked(const AValue: Boolean);
begin
  if FFilledWhenChecked <> AValue then
  begin
    FFilledWhenChecked := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetAnimate(const AValue: Boolean);
begin
  if FAnimate <> AValue then
  begin
    FAnimate := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardRounding(const AValue: Integer);
begin
  if FCardRounding <> AValue then
  begin
    FCardRounding := Max(0, AValue);
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardColor(const AValue: TColor);
begin
  if FCardColor <> AValue then
  begin
    FCardColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardSelectedColor(const AValue: TColor);
begin
  if FCardSelectedColor <> AValue then
  begin
    FCardSelectedColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardHoverColor(const AValue: TColor);
begin
  if FCardHoverColor <> AValue then
  begin
    FCardHoverColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardBorderColor(const AValue: TColor);
begin
  if FCardBorderColor <> AValue then
  begin
    FCardBorderColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardSelectedBorderColor(const AValue: TColor);
begin
  if FCardSelectedBorderColor <> AValue then
  begin
    FCardSelectedBorderColor := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardPadding(const AValue: Integer);
begin
  if FCardPadding <> AValue then
  begin
    FCardPadding := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetCardBoldCaption(const AValue: Boolean);
begin
  if FCardBoldCaption <> AValue then
  begin
    FCardBoldCaption := AValue;
    SyncButtonProperties;
  end;
end;

procedure TFluiRadioGroup.SetShowFrame(const AValue: Boolean);
begin
  if FShowFrame <> AValue then
  begin
    FShowFrame := AValue;
    ArrangeButtons;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetFrameColor(const AValue: TColor);
begin
  if FFrameColor <> AValue then
  begin
    FFrameColor := AValue;
    Invalidate;
  end;
end;

procedure TFluiRadioGroup.SetFrameRounding(const AValue: Integer);
begin
  if FFrameRounding <> AValue then
  begin
    FFrameRounding := Max(0, AValue);
    Invalidate;
  end;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiRadioButton, TFluiRadioGroup]);
end;

initialization

finalization
  FreeAndNil(GPrivateFontCollection);

end.
