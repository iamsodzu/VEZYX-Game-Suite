param(
    [Parameter(Mandatory = $true)]
    [string]$SourceRoot
)

$overlayPath = Join-Path $SourceRoot 'VEZYX.GamingSuite\Views\OverlayWindow.cs'
if (-not (Test-Path -LiteralPath $overlayPath)) {
    throw "OverlayWindow.cs not found: $overlayPath"
}

$source = Get-Content -Raw -LiteralPath $overlayPath
$directWrites = [regex]::Matches($source, '(?m)^\s*_answer\.Text\s*=').Count
if ($directWrites -ne 1) {
    throw "Expected exactly one direct answer text assignment inside SetAnswer; found $directWrites. Route every response through SetAnswer()."
}

$requiredPatterns = @(
    '_answerScroll\.ScrollChanged\s*\+=',
    '_followAnswerTail\s*=\s*IsAnswerAtBottom\(\)',
    'private bool IsAnswerAtBottom\(\)',
    'private void SetAnswer\(string text\)',
    'DispatcherPriority\.Loaded',
    '_answerScroll\.ScrollToEnd\(\)'
)
foreach ($pattern in $requiredPatterns) {
    if (-not [regex]::IsMatch($source, $pattern)) {
        throw "Overlay answer auto-scroll regression check failed: missing $pattern"
    }
}

if ($source -match 'var\s+answerScroll\s*=\s*new\s+ScrollViewer') {
    throw 'The answer ScrollViewer must be the shared _answerScroll field so response updates can control it.'
}

Write-Host 'Overlay answer auto-scroll wiring verified.'
Write-Host 'All response updates use SetAnswer(); follow-tail state is preserved when the user scrolls upward.'
