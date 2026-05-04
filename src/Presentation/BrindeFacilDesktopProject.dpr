program BrindeFacilDesktopProject;
uses
  Vcl.Forms,
  frmPrincipal in 'frmPrincipal.pas' {Form3},
  uFuncionario in '..\Domain\Entities\uFuncionario.pas',
  iRepository in '..\Infra\Repository\iRepository.pas',
  uConexao in '..\Infra\Database\uConexao.pas',
  uValidadorCPF in '..\Infra\Validators\uValidadorCPF.pas',
  uValidadorUniforme in '..\Infra\Validators\uValidadorUniforme.pas',
  uEnumTamanhos in '..\Domain\Enums\uEnumTamanhos.pas',
  uFuncionarioService in '..\Application\Services\uFuncionarioService.pas',
  uFuncionarioController in 'Controllers\uFuncionarioController.pas',
  uBaseRepository in '..\Infra\Repository\uBaseRepository.pas',
  uFuncionarioRepository in '..\Infra\Repository\uFuncionarioRepository.pas',
  uUniformeRepository in '..\Infra\Repository\uUniformeRepository.pas',
  uUniforme in '..\Domain\Entities\uUniforme.pas',
  uHistoricoRepository in '..\Infra\Repository\uHistoricoRepository.pas';
{$R *.res}
begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm3, Form3);
  Application.Run;
end.
