for ($i = 1; $i -le 6; $i++) {

    # até 6 meses atrás
    $daysAgo = Get-Random -Minimum 0 -Maximum 180

    # horário mais humano (9h às 22h)
    $hour = Get-Random -Minimum 9 -Maximum 22
    $min = Get-Random -Minimum 0 -Maximum 60
    $sec = Get-Random -Minimum 0 -Maximum 60

    $date = (Get-Date).AddDays(-$daysAgo).ToString("yyyy-MM-dd HH:mm:ss")

    Add-Content -Path log.txt -Value "update $i"

    $env:GIT_AUTHOR_DATE = $date
    $env:GIT_COMMITTER_DATE = $date

    git add .
    git commit -m "chore: small update"
}

git push