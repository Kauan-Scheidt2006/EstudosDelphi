program Project2;

{$APPTYPE CONSOLE}

uses
    SysUtils, ContaBancaria;

var
  conta: TConta;
  valor: Currency;
begin
  conta := TConta.Create(1000.00);
  
    Writeln('Você já começou com uma bomba de R$', conta.Saldo:0:2);

    Writeln('Digite o valor para depositar R$:');
    ReadLn(valor);

    conta.Depositar(valor);

    Writeln('Digite o valor para sacar R$:');
    ReadLn(valor);

    conta.Sacar(valor);
    Writeln('Saldo final R$:', conta.Saldo:0:2);
    
    conta.Free;
end.
