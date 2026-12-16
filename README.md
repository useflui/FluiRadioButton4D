<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI RadioButton 4D Logo" width="280">
</p>

<h1 align="center">FluiRadioButton4D</h1>

<p align="center">
  <strong>Componentes modernos de seleção exclusiva (<code>TFluiRadioButton</code> e <code>TFluiRadioGroup</code>) para Delphi VCL com renderização GDI+, Choice Cards inspirados no UIAble Radio, animação 60fps e navegação completa por teclado.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="FLUI Palette">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 🌟 Destaques e Recursos

- 🎨 **3 Estilos Visuais Modernos (`RadioStyle`):**
  - `rsDefault`: indicador circular com antialiasing GDI+, título (`Caption`) e subtítulo descritivo opcional (`Description`).
  - `rsCard`: **Choice Card** completo estilo UIAble com borda arredondada, preenchimento de destaque ao selecionar, título em negrito, descrição e área totalmente clicável.
  - `rsPill`: botão compacto em formato cápsula arredondada ideal para filtros, planos e seletores rápidos.
- 📐 **Escalas de Tamanho (`RadioSize`):** Suporte nativo a `rzSmall`, `rzMedium` e `rzLarge`, ajustando proporcionalmente o indicador e os espaçamentos.
- ✨ **Renderização GDI+ e Animação 60fps:** Indicador circular suave com opção `FilledWhenChecked` (círculo preenchido com ponto branco ou anel vazado com ponto colorido), animação fluida do ponto interno (`Animate`) segura em design-time, anel de foco por teclado, estado hover e estado desabilitado suave.
- ⌨️ **Exclusão Mútua e Navegação por Teclado:** `GroupIndex` desmarca automaticamente irmãos no mesmo `Parent`; teclas de seta (`↑`, `↓`, `←`, `→`) navegam e selecionam opções do grupo; `Space` e `Enter` confirmam seleção.
- 📦 **Gerenciador Completo (`TFluiRadioGroup`):** Gerencia coleções de `Items`, `Descriptions` e `Values` com suporte a `Orientation` (`roVertical`, `roHorizontal`), `Density` (`rdCompact`, `rdDefault`, `rdComfortable`), `Columns`, `ItemIndex`, `SelectedValue`, cabeçalho `Caption` e moldura opcional (`ShowFrame`).
- 🧩 **Zero Dependências Externas:** Pure VCL + GDI+ nativo do Windows (`Winapi.GDIPAPI`, `Winapi.GDIPOBJ`), compatível de Delphi XE até Delphi 12 Athens.

---

## 📦 Instalação

1. Abra o Delphi IDE.
2. Abra o pacote `FluiRadioButton4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiRadioButton4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. Os componentes `TFluiRadioButton` e `TFluiRadioGroup` serão registrados na paleta sob a categoria **FLUI**.
5. Adicione o caminho da pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (`Win32` / `Win64`), adicione `...\FluiRadioButton4D\src` ao **Library Path**.

---

## 📋 Propriedades de `TFluiRadioButton`

### 🎨 Estilo, Tamanho e Indicador

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `RadioStyle` | `TFluiRadioStyle` | `rsDefault` | Estilo visual do componente (`rsDefault`, `rsCard`, `rsPill`). |
| `RadioSize` | `TFluiRadioSize` | `rzMedium` | Tamanho do indicador e espaçamentos (`rzSmall`, `rzMedium`, `rzLarge`). |
| `LabelPosition` | `TFluiRadioLabelPosition` | `rlpRight` | Posição do rótulo em relação ao indicador (`rlpRight`, `rlpLeft`). |
| `FilledWhenChecked` | `Boolean` | `True` | Quando `True`, preenche o círculo com `AccentColor` e ponto `DotColor`; quando `False`, desenha anel vazado com ponto colorido. |
| `Animate` | `Boolean` | `True` | Habilita animação suave em 60fps na escala do ponto interno (desativada automaticamente em design-time). |
| `AccentColor` | `TColor` | `$00EB6325` | Cor principal de destaque quando selecionado (Blue-600 `#2563EB`). |
| `BorderColor` | `TColor` | `$00D8D4D4` | Cor da borda do indicador em repouso (Zinc-300). |
| `HoverBorderColor` | `TColor` | `$00EB6325` | Cor da borda ao passar o mouse sobre o componente. |
| `FocusRingColor` | `TColor` | `$00EB6325` | Cor do halo translúcido de foco por teclado. |
| `DotColor` | `TColor` | `clWhite` | Cor do ponto interno quando `FilledWhenChecked = True`. |

---

### 🃏 Personalização de Choice Card (`rsCard` e `rsPill`)

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `CardRounding` | `Integer` | `10` | Raio de arredondamento dos cantos do card. |
| `CardColor` | `TColor` | `clWhite` | Cor de fundo do card em repouso. |
| `CardSelectedColor` | `TColor` | `$00FFF6EF` | Cor de fundo do card quando selecionado (Blue-50 `#EFF6FF`). |
| `CardHoverColor` | `TColor` | `$00FAFAFA` | Cor de fundo do card em estado hover (Zinc-50). |
| `CardBorderColor` | `TColor` | `$00E7E4E4` | Cor da borda do card em repouso (Zinc-200). |
| `CardSelectedBorderColor` | `TColor` | `$00EB6325` | Cor da borda do card quando selecionado (Blue-600). |
| `CardPadding` | `Integer` | `14` | Espaçamento interno (padding) do Choice Card em pixels. |
| `CardBoldCaption` | `Boolean` | `True` | Renderiza o `Caption` em negrito automaticamente no estilo `rsCard`. |

---

### ⚙️ Estado, Conteúdo e Eventos

| Propriedade / Evento | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Checked` | `Boolean` | `False` | Indica se o radio button está selecionado. |
| `Value` | `string` | `''` | Valor lógico associado à opção (ex: `'pro'`, `'pix'`). |
| `Caption` | `TCaption` | `''` | Título principal exibido ao lado do indicador. |
| `Description` | `string` | `''` | Subtítulo descritivo exibido abaixo do título. |
| `DescriptionFont` | `TFont` | `Google Sans 9, Zinc-500` | Fonte do texto de descrição (com fallback automático para `Segoe UI`). |
| `GroupIndex` | `Integer` | `0` | Agrupamento lógico para exclusão mútua e navegação por setas entre irmãos no mesmo `Parent`. |
| `OnChange` | `TNotifyEvent` | `nil` | Disparado quando o radio button é selecionado. |
| `OnCheckedChanged` | `TNotifyEvent` | `nil` | Disparado sempre que o estado `Checked` muda (`True` ou `False`). |

---

## 📋 Propriedades de `TFluiRadioGroup`

| Propriedade / Evento | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Items` | `TStrings` | `[]` | Lista de títulos (`Caption`) das opções do grupo. |
| `Descriptions` | `TStrings` | `[]` | Lista opcional de subtítulos correspondentes a cada item pelo índice. |
| `Values` | `TStrings` | `[]` | Lista opcional de valores lógicos associados a cada item (fallback para `Items[i]`). |
| `ItemIndex` | `Integer` | `-1` | Índice do item atualmente selecionado (`-1` = nenhum). |
| `SelectedValue` | `string` | `''` | Lê ou seleciona a opção pelo seu valor lógico (`Values[i]` ou `Items[i]`). |
| `Orientation` | `TFluiRadioOrientation` | `roVertical` | Disposição dos itens: `roVertical` ou `roHorizontal`. |
| `Density` | `TFluiRadioDensity` | `rdDefault` | Densidade de espaçamento e altura: `rdCompact`, `rdDefault` ou `rdComfortable`. |
| `RadioStyle` | `TFluiRadioStyle` | `rsDefault` | Estilo aplicado a todos os botões internos (`rsDefault`, `rsCard`, `rsPill`). |
| `RadioSize` | `TFluiRadioSize` | `rzMedium` | Tamanho dos indicadores internos (`rzSmall`, `rzMedium`, `rzLarge`). |
| `Columns` | `Integer` | `1` | Número de colunas para layout em grade (`Columns > 1`). |
| `Caption` | `TCaption` | `''` | Título de cabeçalho exibido no topo do grupo. |
| `ShowFrame` | `Boolean` | `False` | Exibe borda arredondada ao redor do grupo. |
| `Buttons[Index]` | `TFluiRadioButton` | — | Propriedade pública somente leitura com acesso direto aos botões gerenciados. |
| `OnChange` | `TNotifyEvent` | `nil` | Disparado quando `ItemIndex` muda por clique, teclado ou código. |

---

## 🧩 Tipos e Enumeradores

```pascal
type
  TFluiRadioStyle = (
    rsDefault,      // Indicador circular GDI+ com título e descrição opcional
    rsCard,         // Choice Card clicável estilo UIAble
    rsPill          // Botão compacto em formato cápsula arredondada
  );

  TFluiRadioSize = (
    rzSmall,        // Indicador 16px
    rzMedium,       // Indicador 20px
    rzLarge         // Indicador 24px
  );

  TFluiRadioLabelPosition = (
    rlpRight,       // Rótulo à direita do indicador
    rlpLeft         // Rótulo à esquerda do indicador
  );

  TFluiRadioOrientation = (
    roVertical,     // Empilhamento vertical
    roHorizontal    // Distribuição horizontal lado a lado
  );

  TFluiRadioDensity = (
    rdCompact,      // Espaçamento compacto
    rdDefault,      // Espaçamento padrão equilibrado
    rdComfortable   // Espaçamento amplo
  );
```

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiRadioButton4D, Vcl.Graphics;

procedure TFormPrincipal.ConfigurarRadioGroup;
begin
  FluiRadioGroup1.BeginUpdate;
  try
    FluiRadioGroup1.Caption := 'Forma de Pagamento';
    FluiRadioGroup1.RadioStyle := rsCard;
    FluiRadioGroup1.Orientation := roHorizontal;
    FluiRadioGroup1.Density := rdDefault;
    FluiRadioGroup1.ShowFrame := True;

    FluiRadioGroup1.Items.Add('PIX Instantâneo');
    FluiRadioGroup1.Items.Add('Cartão de Crédito');
    FluiRadioGroup1.Items.Add('Boleto Bancário');

    FluiRadioGroup1.Descriptions.Add('Aprovação imediata sem taxas.');
    FluiRadioGroup1.Descriptions.Add('Parcele em até 12x.');
    FluiRadioGroup1.Descriptions.Add('Compensação em até 2 dias úteis.');

    FluiRadioGroup1.Values.Add('pix');
    FluiRadioGroup1.Values.Add('credit_card');
    FluiRadioGroup1.Values.Add('boleto');
  finally
    FluiRadioGroup1.EndUpdate;
  end;

  FluiRadioGroup1.SelectedValue := 'pix';
end;
```

---

## 🖥️ Projeto Demo

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiRadioButton4D" width="820">
</p>

O repositório inclui um projeto de demonstração interativo no padrão visual FLUI dentro da pasta [`demo/`](demo/):

- **Painel lateral de propriedades ao vivo (`Configurações | Props`):** Logo oficial FLUI, fonte **Google Sans** carregada em tempo de execução e controles ao vivo (`TColorBox`, `TTrackBar`, `TComboBox`, `TCheckBox`) para `RadioStyle`, `RadioSize`, `LabelPosition`, `CardRounding`, `CardPadding`, cores, `FilledWhenChecked`, animação 60fps, `Orientation`, `Density`, `Columns`, `ShowFrame` e `Enabled`.
- **Pré-visualização ao vivo (`#F8F8F8`):** Demonstra `TFluiRadioGroup`, **Choice Cards (`rsCard`)** de planos de assinatura, estilo **Pill (`rsPill`)** com destaque Emerald, escalas `rzSmall`/`rzMedium`/`rzLarge` e estado desabilitado.

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível com Delphi XE até Delphi 12 Athens (verificado em Delphi 10.3 Rio `dcc32` com 0 erros e 0 warnings).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (GDI+ nativo do Windows).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em seus projetos pessoais e comerciais.
