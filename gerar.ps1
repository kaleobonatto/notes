$monthsBack = 6

for ($m = 0; $m -lt $monthsBack; $m++) {

    # decide quantos commits no mês (0, 1 ou 2)
    $commitsThisMonth = Get-Random -Minimum 0 -Maximum 3

    for ($i = 0; $i -lt $commitsThisMonth; $i++) {

        # pega um dia aleatório dentro do mês
        $baseDate = (Get-Date).AddMonths(-$m)
        $daysInMonth = [DateTime]::DaysInMonth($baseDate.Year, $baseDate.Month)
        $randomDay = Get-Random -Minimum 1 -Maximum $daysInMonth

        # horário humano
        $hour = Get-Random -Minimum 10 -Maximum 21
        $min = Get-Random -Minimum 0 -Maximum 60

        $date = Get-Date -Year $baseDate.Year -Month $baseDate.Month -Day $randomDay -Hour $hour -Minute $min

        Add-Content -Path log.txt -Value "update $m-$i"

        $env:GIT_AUTHOR_DATE = $date.ToString("yyyy-MM-dd HH:mm:ss")
        $env:GIT_COMMITTER_DATE = $env:GIT_AUTHOR_DATE

        git add .
        git commit -m "chore: small update"
    }
}

git push