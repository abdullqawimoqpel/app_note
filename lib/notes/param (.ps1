param (
    [string]$RepoUrl = "https://github.com/abdullqawimoqpel/app_note",
    [string]$RepoPath = "."
)

Set-StrictMode -Version Latest
Push-Location -Path $RepoPath
try {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Error "git not found in PATH."
        exit 1
    }

    # تأكد من وجود كوميت واحد على الأقل
    $hasCommit = (git rev-parse --verify HEAD 2>$null) -ne $null
    if (-not $hasCommit) {
        git add .
        git commit -m "initial"
    }

    # إضافة أو تحديث origin
    $originExists = (git remote | Select-String -Pattern '^origin$' -Quiet)
    if ($originExists) {
        Write-Host "تحديث origin إلى: $RepoUrl"
        git remote set-url origin $RepoUrl
    } else {
        Write-Host "إضافة origin -> $RepoUrl"
        git remote add origin $RepoUrl
    }

    # دفع الفرع الحالي مع تتبّع
    $branch = git rev-parse --abbrev-ref HEAD
    Write-Host "دفع الفرع الحالي: $branch"
    git push -u origin $branch
}
finally {
    Pop-Location
}
