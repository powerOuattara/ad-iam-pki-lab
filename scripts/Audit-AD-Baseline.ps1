Import-Module ActiveDirectory

$DomainSID = (Get-ADDomain).DomainSID.Value

[PSCustomObject]@{
    Date                = (Get-Date).ToString("yyyy-MM-dd HH:mm")
    Domain              = (Get-ADDomain).DNSRoot
    DomainAdminsCount   = @(Get-ADGroupMember -Identity "$DomainSID-512").Count
    KerberoastableUsers = @(Get-ADUser -Filter { ServicePrincipalName -ne "$null" -and Enabled -eq $true }).Count
    TierOUs             = (Get-ADOrganizationalUnit -SearchBase "OU=_Admin,DC=lab,DC=local" -Filter * | Select-Object -ExpandProperty Name) -join ", "
} | Format-List
