unit classtrib;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MODELO_CAD, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, Menus, DBClient, ActnList, dxBar, dxPSCore,
  dxPScxCommon, ExtCtrls, dxBarExtItems, dxStatusBar, DBCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, cxContainer,
  cxTextEdit, cxDBEdit, cxCheckBox, cxButtons, StdCtrls, dxmdaset,
  dxBarExtDBItems, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkinOffice2007Blue, dxSkinOffice2007Silver, dxSkinscxPCPainter,
  dxSkinsdxStatusBarPainter, dxSkinsdxBarPainter, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxPageControlProducer, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxPSPrVwAdv, dxPSPrVwRibbon, cxPCdxBarPopupMenu,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, StrUtils;

type
  TClassTribRec = record
    cClassTrib: string;
    CST: string;
    Descricao: string;
    RedIBS: Double;
    RedCBS: Double;
    IndGIBSCBS: string;
    IndGRed: string;
    IndGDif: string;
    IndGTribRegular: string;
    IndGCredPres: string;
    IndMono: string;
    IndNFe: string;
    TpRBSN: string;
    DIniVig: TDateTime;
    HasDIniVig: Boolean;
    DFimVig: TDateTime;
    HasDFimVig: Boolean;
    Ativo: string;
  end;

  TformClassTrib = class(TformCadModelo)
    cdsDadosSEL: TStringField;
    cdsDadosCCLASSTRIB: TStringField;
    cdsDadosCST: TStringField;
    cdsDadosDESCRICAO: TStringField;
    cdsDadosRED_IBS: TFloatField;
    cdsDadosRED_CBS: TFloatField;
    cdsDadosIND_GIBSCBS: TStringField;
    cdsDadosIND_GRED: TStringField;
    cdsDadosIND_GDIF: TStringField;
    cdsDadosIND_GTRIBREGULAR: TStringField;
    cdsDadosIND_GCREDPRES: TStringField;
    cdsDadosIND_MONO: TStringField;
    cdsDadosIND_NFE: TStringField;
    cdsDadosTP_RBSN: TStringField;
    cdsDadosDINI_VIG: TDateField;
    cdsDadosDFIM_VIG: TDateField;
    cdsDadosATIVO: TStringField;
    cxGrid1DBTableView1SEL: TcxGridDBColumn;
    cxGrid1DBTableView1CCLASSTRIB: TcxGridDBColumn;
    cxGrid1DBTableView1CST: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1RED_IBS: TcxGridDBColumn;
    cxGrid1DBTableView1RED_CBS: TcxGridDBColumn;
    cxGrid1DBTableView1IND_GIBSCBS: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
    pnlImportar: TPanel;
    btnImportarSVRS: TcxButton;
    lblFonteSVRS: TLabel;
    dlgImportar: TOpenDialog;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dedCCLASSTRIB: TcxDBTextEdit;
    dedCST: TcxDBTextEdit;
    dedDESCRICAO: TcxDBTextEdit;
    dedRED_IBS: TcxDBTextEdit;
    dedRED_CBS: TcxDBTextEdit;
    dedTP_RBSN: TcxDBTextEdit;
    chkIND_GIBSCBS: TcxDBCheckBox;
    chkIND_GRED: TcxDBCheckBox;
    chkIND_GDIF: TcxDBCheckBox;
    chkIND_GTRIBREGULAR: TcxDBCheckBox;
    chkIND_GCREDPRES: TcxDBCheckBox;
    chkIND_MONO: TcxDBCheckBox;
    chkIND_NFE: TcxDBCheckBox;
    chkATIVO: TcxDBCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure cdsDadosNewRecord(DataSet: TDataSet); override;
    procedure btnImportarSVRSClick(Sender: TObject);
  private
    { Private declarations }
    function NormalizarHeader(const S: string): string;
    function ParseBoolSN(const S: string; const DefaultVal: string = 'N'): string;
    function ParseFloatBR(const S: string): Double;
    function TryParseDateFlex(const S: string; out Dt: TDateTime): Boolean;
    procedure SplitCSVLine(const Line: string; Delim: Char; Dest: TStrings);
    function CarregarArquivoTexto(const FileName: string): string;
    procedure GravarRegistro(const Rec: TClassTribRec; var Inseridos, Atualizados: Integer);
    procedure ImportarCSV(const Conteudo: string; var Inseridos, Atualizados: Integer);
    procedure ImportarJSON(const Conteudo: string; var Inseridos, Atualizados: Integer);
  public
    { Public declarations }
  end;

var
  formClassTrib: TformClassTrib;

implementation

uses principal, funcoes;

{$R *.dfm}

procedure TformClassTrib.FormCreate(Sender: TObject);
begin
  inherited;
  AdicionarCampo('CCLASSTRIB', 'CT.CCLASSTRIB');
  AdicionarCampo('CST', 'CT.CST');
  AdicionarCampo('DESCRICAO', 'CT.DESCRICAO');
  SetOrderBy('CT.CCLASSTRIB');
end;

procedure TformClassTrib.cdsDadosNewRecord(DataSet: TDataSet);
begin
  inherited;
  cdsDados.FieldByName('RED_IBS').AsFloat := 0;
  cdsDados.FieldByName('RED_CBS').AsFloat := 0;
  cdsDados.FieldByName('IND_GIBSCBS').AsString := 'S';
  cdsDados.FieldByName('IND_GRED').AsString := 'N';
  cdsDados.FieldByName('IND_GDIF').AsString := 'N';
  cdsDados.FieldByName('IND_GTRIBREGULAR').AsString := 'N';
  cdsDados.FieldByName('IND_GCREDPRES').AsString := 'N';
  cdsDados.FieldByName('IND_MONO').AsString := 'N';
  cdsDados.FieldByName('IND_NFE').AsString := 'S';
  cdsDados.FieldByName('ATIVO').AsString := 'S';
end;

function TformClassTrib.NormalizarHeader(const S: string): string;
var
  I: Integer;
  Ch: Char;
begin
  Result := '';
  for I := 1 to Length(S) do
   begin
     Ch := UpCase(S[I]);
     if CharInSet(Ch, ['A'..'Z', '0'..'9']) then
       Result := Result + Ch;
   end;
end;

function TformClassTrib.ParseBoolSN(const S: string; const DefaultVal: string): string;
var
  V: string;
begin
  V := UpperCase(Trim(S));
  if V = '' then
    Result := DefaultVal
  else if (V = '1') or (V = 'S') or (V = 'SIM') or (V = 'TRUE') or (V = 'T') or (V = 'X') then
    Result := 'S'
  else
    Result := 'N';
end;

function TformClassTrib.ParseFloatBR(const S: string): Double;
var
  V: string;
  FS: TFormatSettings;
begin
  V := Trim(S);
  V := StringReplace(V, '%', '', [rfReplaceAll]);
  V := StringReplace(V, ' ', '', [rfReplaceAll]);
  if (Pos(',', V) > 0) and (Pos('.', V) > 0) then
    V := StringReplace(V, '.', '', [rfReplaceAll]);
  V := StringReplace(V, ',', '.', [rfReplaceAll]);
  FS := TFormatSettings.Create;
  FS.DecimalSeparator := '.';
  if not TryStrToFloat(V, Result, FS) then
    Result := 0;
end;

function TformClassTrib.TryParseDateFlex(const S: string; out Dt: TDateTime): Boolean;
var
  V: string;
  Y, M, D: Integer;
begin
  Result := False;
  Dt := 0;
  V := Trim(S);
  if Length(V) < 8 then
    Exit;
  if Length(V) >= 10 then
    V := Copy(V, 1, 10);

  { YYYY-MM-DD }
  if (Length(V) = 10) and (V[5] = '-') and (V[8] = '-') then
   begin
     Y := StrToIntDef(Copy(V, 1, 4), 0);
     M := StrToIntDef(Copy(V, 6, 2), 0);
     D := StrToIntDef(Copy(V, 9, 2), 0);
     Result := TryEncodeDate(Y, M, D, Dt);
     Exit;
   end;

  { DD/MM/YYYY }
  if (Length(V) = 10) and (V[3] = '/') and (V[6] = '/') then
   begin
     D := StrToIntDef(Copy(V, 1, 2), 0);
     M := StrToIntDef(Copy(V, 4, 2), 0);
     Y := StrToIntDef(Copy(V, 7, 4), 0);
     Result := TryEncodeDate(Y, M, D, Dt);
     Exit;
   end;
end;

procedure TformClassTrib.SplitCSVLine(const Line: string; Delim: Char; Dest: TStrings);
var
  I, Len: Integer;
  InQuotes: Boolean;
  Field: string;
begin
  Dest.Clear;
  InQuotes := False;
  Field := '';
  I := 1;
  Len := Length(Line);
  while I <= Len do
   begin
     if Line[I] = '"' then
      begin
        if InQuotes and (I < Len) and (Line[I + 1] = '"') then
         begin
           Field := Field + '"';
           Inc(I);
         end else
           InQuotes := not InQuotes;
      end else if (Line[I] = Delim) and (not InQuotes) then
      begin
        Dest.Add(Field);
        Field := '';
      end else
        Field := Field + Line[I];
     Inc(I);
   end;
  Dest.Add(Field);
end;

function TformClassTrib.CarregarArquivoTexto(const FileName: string): string;
var
  SL: TStringList;
begin
  SL := TStringList.Create;
  try
    try
      SL.LoadFromFile(FileName, TEncoding.UTF8);
    except
      SL.LoadFromFile(FileName, TEncoding.Default);
    end;
    Result := SL.Text;
    { remove eventual BOM }
    if (Length(Result) > 0) and (Result[1] = #$FEFF) then
      Delete(Result, 1, 1);
  finally
    SL.Free;
  end;
end;

procedure TformClassTrib.GravarRegistro(const Rec: TClassTribRec;
  var Inseridos, Atualizados: Integer);
var
  Cod, CstCod, Desc: string;
begin
  Cod := LimpaNumStr(Rec.cClassTrib);
  if Length(Cod) = 0 then
    Exit;
  while Length(Cod) < 6 do
    Cod := '0' + Cod;
  if Length(Cod) > 6 then
    Cod := Copy(Cod, 1, 6);

  CstCod := LimpaNumStr(Rec.CST);
  if Length(CstCod) = 0 then
    CstCod := Copy(Cod, 1, 3);
  while Length(CstCod) < 3 do
    CstCod := '0' + CstCod;
  if Length(CstCod) > 3 then
    CstCod := Copy(CstCod, 1, 3);

  Desc := Trim(Rec.Descricao);
  if Desc = '' then
    Desc := 'Classificacao Tributaria ' + Cod;
  if Length(Desc) > 254 then
    Desc := Copy(Desc, 1, 254);

  if cdsDados.Locate('CCLASSTRIB', Cod, []) then
   begin
     cdsDados.Edit;
     Inc(Atualizados);
   end else
   begin
     cdsDados.Append;
     cdsDados.FieldByName('CCLASSTRIB').AsString := Cod;
     Inc(Inseridos);
   end;

  cdsDados.FieldByName('CST').AsString := CstCod;
  cdsDados.FieldByName('DESCRICAO').AsString := Desc;
  cdsDados.FieldByName('RED_IBS').AsFloat := Rec.RedIBS;
  cdsDados.FieldByName('RED_CBS').AsFloat := Rec.RedCBS;
  cdsDados.FieldByName('IND_GIBSCBS').AsString := Rec.IndGIBSCBS;
  if (Rec.RedIBS > 0) or (Rec.RedCBS > 0) then
    cdsDados.FieldByName('IND_GRED').AsString := 'S'
  else
    cdsDados.FieldByName('IND_GRED').AsString := Rec.IndGRed;
  cdsDados.FieldByName('IND_GDIF').AsString := Rec.IndGDif;
  cdsDados.FieldByName('IND_GTRIBREGULAR').AsString := Rec.IndGTribRegular;
  cdsDados.FieldByName('IND_GCREDPRES').AsString := Rec.IndGCredPres;
  cdsDados.FieldByName('IND_MONO').AsString := Rec.IndMono;
  cdsDados.FieldByName('IND_NFE').AsString := Rec.IndNFe;
  cdsDados.FieldByName('TP_RBSN').AsString := Copy(Trim(Rec.TpRBSN), 1, 20);
  if Rec.HasDIniVig then
    cdsDados.FieldByName('DINI_VIG').AsDateTime := Rec.DIniVig
  else
    cdsDados.FieldByName('DINI_VIG').Clear;
  if Rec.HasDFimVig then
    cdsDados.FieldByName('DFIM_VIG').AsDateTime := Rec.DFimVig
  else
    cdsDados.FieldByName('DFIM_VIG').Clear;
  cdsDados.FieldByName('ATIVO').AsString := Rec.Ativo;
  cdsDados.Post;
end;

procedure TformClassTrib.ImportarCSV(const Conteudo: string;
  var Inseridos, Atualizados: Integer);
var
  Linhas, Cols: TStringList;
  Delim: Char;
  I, J: Integer;
  IdxClass, IdxCST, IdxDesc, IdxRedIBS, IdxRedCBS: Integer;
  IdxGIBSCBS, IdxGRed, IdxGDif, IdxGTribReg, IdxGCredPres: Integer;
  IdxMono, IdxNFe, IdxTpRBSN, IdxDIni, IdxDFim: Integer;
  H: string;
  Rec: TClassTribRec;

  function GetCol(Idx: Integer): string;
  begin
    if (Idx >= 0) and (Idx < Cols.Count) then
      Result := Trim(Cols[Idx])
    else
      Result := '';
  end;

begin
  Linhas := TStringList.Create;
  Cols := TStringList.Create;
  try
    Linhas.Text := Conteudo;
    if Linhas.Count < 2 then
      Exit;

    { detecta delimitador (; ou ,) na linha de cabecalho }
    if Pos(';', Linhas[0]) >= Pos(',', Linhas[0]) then
      Delim := ';'
    else
      Delim := ',';

    SplitCSVLine(Linhas[0], Delim, Cols);

    IdxClass := -1; IdxCST := -1; IdxDesc := -1;
    IdxRedIBS := -1; IdxRedCBS := -1;
    IdxGIBSCBS := -1; IdxGRed := -1; IdxGDif := -1;
    IdxGTribReg := -1; IdxGCredPres := -1; IdxMono := -1;
    IdxNFe := -1; IdxTpRBSN := -1; IdxDIni := -1; IdxDFim := -1;

    for J := 0 to Cols.Count - 1 do
     begin
       H := NormalizarHeader(Cols[J]);
       if (H = 'CCLASSTRIB') or (H = 'CODIGOCLASSTRIB') or (H = 'CODIGO') then
         IdxClass := J
       else if (H = 'CST') or (H = 'CSTIBSCBS') or (H = 'CODIGOCST') then
         IdxCST := J
       else if (H = 'NOMECCLASSTRIB') or (H = 'DESCRICAOCCLASSTRIB') or
               (H = 'DESCRICAO') or (H = 'XCLASSTRIB') or (H = 'NOME') then
        begin
          if IdxDesc < 0 then
            IdxDesc := J;
        end
       else if (H = 'PREDIBS') or (H = 'REDIBS') or (H = 'REDUCAOIBS') then
         IdxRedIBS := J
       else if (H = 'PREDCBS') or (H = 'REDCBS') or (H = 'REDUCAOCBS') then
         IdxRedCBS := J
       else if (H = 'INDGIBSCBS') or (H = 'INDIBSCBS') or (H = 'GIBSCBS') then
         IdxGIBSCBS := J
       else if (H = 'INDGRED') or (H = 'INDREDALIQ') or (H = 'GRED') then
         IdxGRed := J
       else if (H = 'INDGDIF') or (H = 'INDDIF') or (H = 'GDIF') then
         IdxGDif := J
       else if (H = 'INDGTRIBREGULAR') or (H = 'INDTRIBREGULAR') then
         IdxGTribReg := J
       else if (H = 'INDGCREDPRES') or (H = 'INDCREDPRES') then
         IdxGCredPres := J
       else if (H = 'INDMONO') or (H = 'INDGIBSCBSMONO') or (H = 'INDMONOFASICA') then
         IdxMono := J
       else if (H = 'INDNFE') or (H = 'NFE') then
         IdxNFe := J
       else if (H = 'TPRBSN') or (H = 'RBSN') then
         IdxTpRBSN := J
       else if (H = 'DINIVIG') or (H = 'INICIOVIGENCIA') then
         IdxDIni := J
       else if (H = 'DFIMVIG') or (H = 'FIMVIGENCIA') then
         IdxDFim := J;
     end;

    if IdxClass < 0 then
      raise Exception.Create('Coluna cClassTrib nao encontrada no cabecalho do CSV.');

    for I := 1 to Linhas.Count - 1 do
     begin
       if Trim(Linhas[I]) = '' then
         Continue;
       SplitCSVLine(Linhas[I], Delim, Cols);

       FillChar(Rec, SizeOf(Rec), 0);
       Rec.cClassTrib := GetCol(IdxClass);
       if LimpaNumStr(Rec.cClassTrib) = '' then
         Continue;
       Rec.CST := GetCol(IdxCST);
       Rec.Descricao := GetCol(IdxDesc);
       Rec.RedIBS := ParseFloatBR(GetCol(IdxRedIBS));
       Rec.RedCBS := ParseFloatBR(GetCol(IdxRedCBS));
       if IdxGIBSCBS >= 0 then
         Rec.IndGIBSCBS := ParseBoolSN(GetCol(IdxGIBSCBS), 'S')
       else
        begin
          { fallback: CST 400/410/550 nao exigem grupo de calculo }
          if MatchStr(Copy(LimpaNumStr(Rec.cClassTrib), 1, 3), ['400', '410', '550']) then
            Rec.IndGIBSCBS := 'N'
          else
            Rec.IndGIBSCBS := 'S';
        end;
       Rec.IndGRed := ParseBoolSN(GetCol(IdxGRed), 'N');
       Rec.IndGDif := ParseBoolSN(GetCol(IdxGDif), 'N');
       Rec.IndGTribRegular := ParseBoolSN(GetCol(IdxGTribReg), 'N');
       Rec.IndGCredPres := ParseBoolSN(GetCol(IdxGCredPres), 'N');
       Rec.IndMono := ParseBoolSN(GetCol(IdxMono), 'N');
       Rec.IndNFe := ParseBoolSN(GetCol(IdxNFe), 'S');
       Rec.TpRBSN := GetCol(IdxTpRBSN);
       Rec.HasDIniVig := TryParseDateFlex(GetCol(IdxDIni), Rec.DIniVig);
       Rec.HasDFimVig := TryParseDateFlex(GetCol(IdxDFim), Rec.DFimVig);
       if Rec.HasDFimVig and (Rec.DFimVig < Date) then
         Rec.Ativo := 'N'
       else
         Rec.Ativo := 'S';

       GravarRegistro(Rec, Inseridos, Atualizados);
     end;
  finally
    Cols.Free;
    Linhas.Free;
  end;
end;

procedure TformClassTrib.ImportarJSON(const Conteudo: string;
  var Inseridos, Atualizados: Integer);
var
  PosAtual, Len: Integer;
  ParentCST, ParentIndGIBSCBS: string;

  procedure SkipWS;
  begin
    while (PosAtual <= Len) and CharInSet(Conteudo[PosAtual], [' ', #9, #10, #13]) do
      Inc(PosAtual);
  end;

  function ReadString: string;
  var
    Esc: Char;
    HexStr: string;
  begin
    Result := '';
    if (PosAtual > Len) or (Conteudo[PosAtual] <> '"') then
      Exit;
    Inc(PosAtual);
    while PosAtual <= Len do
     begin
       if Conteudo[PosAtual] = '\' then
        begin
          Inc(PosAtual);
          if PosAtual > Len then
            Break;
          Esc := Conteudo[PosAtual];
          case Esc of
            '"', '\', '/': Result := Result + Esc;
            'n': Result := Result + ' ';
            'r', 't': Result := Result + ' ';
            'u':
              begin
                HexStr := Copy(Conteudo, PosAtual + 1, 4);
                Result := Result + Chr(StrToIntDef('$' + HexStr, 32));
                Inc(PosAtual, 4);
              end;
          else
            Result := Result + Esc;
          end;
          Inc(PosAtual);
        end else if Conteudo[PosAtual] = '"' then
        begin
          Inc(PosAtual);
          Break;
        end else
        begin
          Result := Result + Conteudo[PosAtual];
          Inc(PosAtual);
        end;
     end;
  end;

  function ReadPrimitive: string;
  var
    StartPos: Integer;
  begin
    SkipWS;
    if (PosAtual <= Len) and (Conteudo[PosAtual] = '"') then
      Result := ReadString
    else
     begin
       StartPos := PosAtual;
       while (PosAtual <= Len) and
             (not CharInSet(Conteudo[PosAtual], [',', '}', ']', ' ', #9, #10, #13])) do
         Inc(PosAtual);
       Result := Copy(Conteudo, StartPos, PosAtual - StartPos);
       if SameText(Result, 'null') then
         Result := '';
     end;
  end;

  procedure ParseValue(const CtxCST, CtxIndG: string); forward;

  procedure ParseObject(const CtxCST, CtxIndG: string);
  var
    Key, NormKey, Val: string;
    LocalCST, LocalIndG: string;
    Rec: TClassTribRec;
    HasClassTrib, HasIndG: Boolean;
  begin
    if (PosAtual > Len) or (Conteudo[PosAtual] <> '{') then
      Exit;
    Inc(PosAtual);
    LocalCST := CtxCST;
    LocalIndG := CtxIndG;
    HasClassTrib := False;
    HasIndG := False;
    FillChar(Rec, SizeOf(Rec), 0);
    Rec.IndGIBSCBS := 'S';
    Rec.IndGRed := 'N';
    Rec.IndGDif := 'N';
    Rec.IndGTribRegular := 'N';
    Rec.IndGCredPres := 'N';
    Rec.IndMono := 'N';
    Rec.IndNFe := 'S';
    Rec.Ativo := 'S';

    SkipWS;
    while (PosAtual <= Len) and (Conteudo[PosAtual] <> '}') do
     begin
       SkipWS;
       if Conteudo[PosAtual] <> '"' then
         Break;
       Key := ReadString;
       NormKey := NormalizarHeader(Key);
       SkipWS;
       if (PosAtual <= Len) and (Conteudo[PosAtual] = ':') then
         Inc(PosAtual);
       SkipWS;
       if (PosAtual <= Len) and CharInSet(Conteudo[PosAtual], ['{', '[']) then
        begin
          ParseValue(LocalCST, LocalIndG);
        end else
        begin
          Val := ReadPrimitive;
          if (NormKey = 'CCLASSTRIB') or (NormKey = 'CODIGOCLASSTRIB') then
           begin
             Rec.cClassTrib := Val;
             HasClassTrib := True;
           end
          else if (NormKey = 'CST') or (NormKey = 'CSTIBSCBS') or (NormKey = 'CODIGOCST') then
           begin
             Rec.CST := Val;
             LocalCST := Val;
           end
          else if (NormKey = 'NOMECCLASSTRIB') or (NormKey = 'DESCRICAOCCLASSTRIB') or
                  (NormKey = 'DESCRICAO') or (NormKey = 'XCLASSTRIB') or (NormKey = 'NOME') then
           begin
             if Rec.Descricao = '' then
               Rec.Descricao := Val;
           end
          else if (NormKey = 'PREDIBS') or (NormKey = 'REDIBS') then
            Rec.RedIBS := ParseFloatBR(Val)
          else if (NormKey = 'PREDCBS') or (NormKey = 'REDCBS') then
            Rec.RedCBS := ParseFloatBR(Val)
          else if (NormKey = 'INDGIBSCBS') or (NormKey = 'INDIBSCBS') then
           begin
             Rec.IndGIBSCBS := ParseBoolSN(Val, 'S');
             LocalIndG := Rec.IndGIBSCBS;
             HasIndG := True;
           end
          else if (NormKey = 'INDGRED') or (NormKey = 'INDREDALIQ') then
            Rec.IndGRed := ParseBoolSN(Val, 'N')
          else if (NormKey = 'INDGDIF') or (NormKey = 'INDDIF') then
            Rec.IndGDif := ParseBoolSN(Val, 'N')
          else if (NormKey = 'INDGTRIBREGULAR') or (NormKey = 'INDTRIBREGULAR') then
            Rec.IndGTribRegular := ParseBoolSN(Val, 'N')
          else if (NormKey = 'INDGCREDPRES') or (NormKey = 'INDCREDPRES') then
            Rec.IndGCredPres := ParseBoolSN(Val, 'N')
          else if (NormKey = 'INDMONO') or (NormKey = 'INDGIBSCBSMONO') then
            Rec.IndMono := ParseBoolSN(Val, 'N')
          else if (NormKey = 'INDNFE') then
            Rec.IndNFe := ParseBoolSN(Val, 'S')
          else if (NormKey = 'TPRBSN') then
            Rec.TpRBSN := Val
          else if (NormKey = 'DINIVIG') then
            Rec.HasDIniVig := TryParseDateFlex(Val, Rec.DIniVig)
          else if (NormKey = 'DFIMVIG') then
            Rec.HasDFimVig := TryParseDateFlex(Val, Rec.DFimVig);
        end;
       SkipWS;
       if (PosAtual <= Len) and (Conteudo[PosAtual] = ',') then
         Inc(PosAtual);
       SkipWS;
     end;

    if (PosAtual <= Len) and (Conteudo[PosAtual] = '}') then
      Inc(PosAtual);

    if HasClassTrib and (LimpaNumStr(Rec.cClassTrib) <> '') then
     begin
       if Rec.CST = '' then
         Rec.CST := LocalCST;
       if (not HasIndG) then
        begin
          if LocalIndG <> '' then
            Rec.IndGIBSCBS := LocalIndG
          else if MatchStr(Copy(LimpaNumStr(Rec.cClassTrib), 1, 3), ['400', '410', '550']) then
            Rec.IndGIBSCBS := 'N'
          else
            Rec.IndGIBSCBS := 'S';
        end;
       if Rec.HasDFimVig and (Rec.DFimVig < Date) then
         Rec.Ativo := 'N'
       else
         Rec.Ativo := 'S';
       GravarRegistro(Rec, Inseridos, Atualizados);
     end;
  end;

  procedure ParseArray(const CtxCST, CtxIndG: string);
  begin
    if (PosAtual > Len) or (Conteudo[PosAtual] <> '[') then
      Exit;
    Inc(PosAtual);
    SkipWS;
    while (PosAtual <= Len) and (Conteudo[PosAtual] <> ']') do
     begin
       ParseValue(CtxCST, CtxIndG);
       SkipWS;
       if (PosAtual <= Len) and (Conteudo[PosAtual] = ',') then
         Inc(PosAtual);
       SkipWS;
     end;
    if (PosAtual <= Len) and (Conteudo[PosAtual] = ']') then
      Inc(PosAtual);
  end;

  procedure ParseValue(const CtxCST, CtxIndG: string);
  begin
    SkipWS;
    if PosAtual > Len then
      Exit;
    case Conteudo[PosAtual] of
      '{': ParseObject(CtxCST, CtxIndG);
      '[': ParseArray(CtxCST, CtxIndG);
    else
      ReadPrimitive;
    end;
  end;

begin
  PosAtual := 1;
  Len := Length(Conteudo);
  ParentCST := '';
  ParentIndGIBSCBS := '';
  ParseValue(ParentCST, ParentIndGIBSCBS);
end;

procedure TformClassTrib.btnImportarSVRSClick(Sender: TObject);
var
  Conteudo, Ext: string;
  Inseridos, Atualizados: Integer;
begin
  if not dlgImportar.Execute then
    Exit;

  Inseridos := 0;
  Atualizados := 0;

  try
    formPrincipal.ShowMsg('Importando tabela ClassTrib...');
    Screen.Cursor := crHourGlass;
    try
      { garante dataset completo aberto para Locate }
      cdsDados.Close;
      cdsDados.CommandText := 'SELECT ''N'' AS SEL, CT.* FROM CLASSTRIB CT ORDER BY CT.CCLASSTRIB';
      cdsDados.Open;
      cdsDados.DisableControls;
      try
        Conteudo := CarregarArquivoTexto(dlgImportar.FileName);
        Ext := LowerCase(ExtractFileExt(dlgImportar.FileName));
        if (Ext = '.json') or ((Length(TrimLeft(Conteudo)) > 0) and
           CharInSet(TrimLeft(Conteudo)[1], ['{', '['])) then
          ImportarJSON(Conteudo, Inseridos, Atualizados)
        else
          ImportarCSV(Conteudo, Inseridos, Atualizados);

        if cdsDados.ChangeCount > 0 then
          cdsDados.ApplyUpdates(0);
      finally
        cdsDados.EnableControls;
      end;
    finally
      Screen.Cursor := crDefault;
      formPrincipal.HideMsg;
    end;

    ShowMessage(Format(
      'Importacao concluida com sucesso!' + #13#10 +
      'Novos registros: %d' + #13#10 +
      'Registros atualizados: %d',
      [Inseridos, Atualizados]));
  except
    on E: Exception do
      formPrincipal.MsgError('Erro ao importar tabela ClassTrib:' + #13#10 + E.Message, 'ClassTrib');
  end;
end;

end.
