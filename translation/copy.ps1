# USER DEFINED
$outDir = "C:\Skyrim Mod Organizer\mods\True Directional Movement - Modernized Third Person Gameplay\Interface\Translations"

$strings = @('czech', 'english', 'french', 'german', 'italian', 'japanese', 'polish', 'russian', 'spanish')

ForEach ($string in $strings)
{
    $source = "TrueDirectionalMovement_$string.txt"
    if (-not (Test-Path -LiteralPath $source)) {
        $source = "TrueDirectionalMovement_english.txt"
    }
    Copy-Item -LiteralPath $source -Destination "$outDir\TrueDirectionalMovement_$string.txt"
}