unit ContaBancaria;
interface 
    uses SysUtils;

type
  TConta = class
  private
    FSaldo: Currency;
    
    function GetSaldo():Currency;

  public
    property Saldo: Currency read GetSaldo;
    constructor Create(const saldoInicial: Currency);
    procedure Sacar(const valorParaSacar:Currency);
    procedure Depositar(const valorParaDepositar:Currency);
  end;

implementation

constructor TConta.Create(const saldoInicial: Currency);
begin
  inherited Create;  // chama o construtor da classe base
  FSaldo := saldoInicial;
end;

function TConta.GetSaldo:Currency;
begin
    Result := FSaldo
end;

procedure TConta.Sacar(const valorParaSacar:Currency);
begin 
    if valorParaSacar > FSaldo then
        begin
        raise Exception.Create('Saldo insuficiente!');
    end;
    FSaldo := FSaldo -valorParaSacar;
end;

procedure TConta.Depositar(const valorParaDepositar:Currency);
begin 
    if valorParaDepositar <= 0 then
    begin
        raise Exception.Create('Valor negativo!');
    end;
    FSaldo := FSaldo +valorParaDepositar;
end;

end.
