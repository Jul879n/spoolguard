# SpoolGuard - rescate: deja las impresoras de Windows como sin SpoolGuard, sin necesitar la app.
# Uso: clic derecho > "Ejecutar con PowerShell", o   powershell -ExecutionPolicy Bypass -File restaurar-impresoras.ps1
# Pide permiso de administrador (UAC). Hace lo mismo que "Restaurar impresoras" de Ajustes y que `control-impresion.exe --restore`:
#   1. cierra SpoolGuard (app y guardian), aunque este colgado;
#   2. devuelve cada cola a su procesador de impresion original (winprint) y retira el de SpoolGuard;
#   3. reanuda los trabajos y las colas en pausa.
# No toca la configuracion de la app (%APPDATA%): si se reinstala, el control de cada cola sigue como estaba.
# Solo ASCII a proposito: PowerShell 5.1 lee mal un .ps1 en UTF-8 sin BOM.
param([switch]$NoPausa)
$ErrorActionPreference = 'Continue'
$PP = 'spoolguardpp'
$RegQ = 'HKLM:\SOFTWARE\SpoolGuard\Queues'
$RegPP = 'HKLM:\SYSTEM\CurrentControlSet\Control\Print\Environments\Windows x64\Print Processors\' + $PP

if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    $p = Start-Process powershell -Verb RunAs -Wait -PassThru -ArgumentList ((@('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"") + $(if ($NoPausa) { '-NoPausa' })))
    exit $p.ExitCode
}

Add-Type -TypeDefinition @'
using System; using System.Runtime.InteropServices;
public static class SgRescue {
  [StructLayout(LayoutKind.Sequential)] struct PD { public IntPtr Datatype; public IntPtr DevMode; public uint Access; }
  [DllImport("winspool.drv", CharSet=CharSet.Unicode, SetLastError=true)] static extern bool OpenPrinter(string n, out IntPtr h, ref PD d);
  [DllImport("winspool.drv", SetLastError=true)] static extern bool SetPrinter(IntPtr h, int level, IntPtr p, int cmd);
  [DllImport("winspool.drv")] static extern bool ClosePrinter(IntPtr h);
  [DllImport("winspool.drv", EntryPoint="DeletePrintProcessorW", CharSet=CharSet.Unicode, SetLastError=true)] static extern bool Del(string s, string e, string n);
  // PRINTER_CONTROL_RESUME = 2. Devuelve 0 si salio bien, o el codigo de error de Windows.
  public static int Resume(string name) {
    PD d = new PD(); d.Access = 0x000F000C; IntPtr h;
    if (!OpenPrinter(name, out h, ref d)) return Marshal.GetLastWin32Error();
    bool ok = SetPrinter(h, 0, IntPtr.Zero, 2); int e = ok ? 0 : Marshal.GetLastWin32Error(); ClosePrinter(h); return e;
  }
  public static int DelPP(string name) { return Del(null, null, name) ? 0 : Marshal.GetLastWin32Error(); }
}
'@

$fallos = 0
function Say($m) { Write-Output $m }

# 1. Cerrar SpoolGuard (app y guardian).
Get-Process control-impresion -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Say 'SpoolGuard cerrado.'

# 2. Devolver cada cola a su procesador original.
foreach ($p in @(Get-Printer | Where-Object { $_.PrintProcessor -eq $PP })) {
    $orig = (Get-ItemProperty -Path $RegQ -Name $p.Name -ErrorAction SilentlyContinue).($p.Name)
    if (-not $orig) { $orig = 'winprint' }
    try { Set-Printer -Name $p.Name -PrintProcessor $orig -ErrorAction Stop; Say "$($p.Name): procesador $orig" }
    catch { $fallos++; Say "$($p.Name): no se pudo devolver el procesador ($($_.Exception.Message))" }
}
if (-not @(Get-Printer | Where-Object { $_.PrintProcessor -eq $PP }).Count) {
    if (Test-Path $RegPP) {
        $e = [SgRescue]::DelPP($PP)
        # 1798 = el spooler ya no lo conoce y solo queda la clave: se limpia.
        if ($e -eq 1798) { Remove-Item -Path $RegPP -Recurse -Force -ErrorAction SilentlyContinue }
        elseif ($e) { Say "Procesador de SpoolGuard no retirado (error $e); las colas ya no lo usan." }
        else { Say 'Procesador de SpoolGuard retirado.' }
    }
}

# 3. Reanudar trabajos y colas en pausa.
foreach ($p in @(Get-Printer)) {
    Get-PrintJob -PrinterName $p.Name -ErrorAction SilentlyContinue | Where-Object { $_.JobStatus -match 'Paus' } |
        ForEach-Object { try { Resume-PrintJob -InputObject $_ -ErrorAction Stop } catch { $fallos++; Say "$($p.Name): trabajo $($_.Id) no se pudo reanudar" } }
    if ($p.PrinterStatus -match 'Paus') {
        $e = [SgRescue]::Resume($p.Name)
        if ($e) { $fallos++; Say "$($p.Name): no se pudo reanudar (error $e)" } else { Say "$($p.Name): reanudada" }
    }
}

if ($fallos) { Say "Terminado con $fallos aviso(s)."; if (-not $NoPausa -and $Host.Name -eq 'ConsoleHost') { Read-Host 'Enter para cerrar' | Out-Null }; exit 1 }
Say 'Listo: las impresoras quedaron como sin SpoolGuard.'
if (-not $NoPausa -and $Host.Name -eq 'ConsoleHost') { Read-Host 'Enter para cerrar' | Out-Null }
exit 0
