# Small utility to safely handle "git remote rename origin upstream" when 'upstream' already exists.

param (
    [string]$RepoPath = "."
)

Set-StrictMode -Version Latest

Push-Location -Path $RepoPath
try {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Error "git not found in PATH."
        exit 1
    }

    # list remotes
    Write-Host "Current remotes:"
    git remote -v

    # ensure origin exists
    $originExists = (git remote | Select-String -Pattern '^origin$' -Quiet)
    if (-not $originExists) {
        Write-Error "No 'origin' remote found. Aborting."
        exit 1
    }

    # capture origin URL
    $originUrl = git remote get-url origin
    Write-Host "Saved origin URL: $originUrl"

    # if upstream exists, back it up
    $upstreamExists = (git remote | Select-String -Pattern '^upstream$' -Quiet)
    if ($upstreamExists) {
        $timestamp = Get-Date -Format "yyyyMMddHHmmss"
        $backupName = "upstream_backup_$timestamp"
        Write-Host "'upstream' exists — renaming to $backupName"
        git remote rename upstream $backupName
        if ($LASTEXITCODE -ne 0) {
            Write-Error "Failed to rename existing 'upstream'. Aborting."
            exit 1
        }
    }

    # rename origin -> upstream
    Write-Host "Renaming 'origin' to 'upstream'..."
    git remote rename origin upstream
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to rename 'origin' to 'upstream'. Aborting."
        exit 1
    }

    # ask whether to recreate origin pointing to saved URL
    $answer = Read-Host "Do you want to re-create 'origin' pointing to the saved URL? (Y/n)"
    if ($answer -eq "" -or $answer -match '^[Yy]') {
        git remote add origin $originUrl
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "Failed to add 'origin'. You may add it manually: git remote add origin <url>"
        } else {
            Write-Host "'origin' re-created."
        }
    } else {
        Write-Host "Skipped re-creating 'origin'."
    }

    Write-Host "Final remotes:"
    git remote -v
}
finally {
    Pop-Location
}
