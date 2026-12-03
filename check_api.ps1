$ErrorActionPreference = 'Continue'
foreach ($t in @('v.3.9.1','v.3.9','v.3.8.7','v.3.8.6.1','v.3.8.6')) {
    $helper = & git show "${t}:src/helper.c" 2>$null
    $editor = & git show "${t}:src/editor.c" 2>$null
    $wfp    = & git show "${t}:src/wfp.h" 2>$null

    $oldConfig = ($helper -match 'IsOCSPEnabled", FALSE\)').Count -gt 0
    $oldTheme  = ($editor -match '_r_theme_initialize \(hwnd, ').Count -gt 0
    $pcr       = ($wfp -match 'PCR_STRINGREF').Count -gt 0

    "{0,-12} oldConfigAPI={1,-5} oldThemeAPI={2,-5} usesPCR_STRINGREF={3}" -f $t, $oldConfig, $oldTheme, $pcr
}
