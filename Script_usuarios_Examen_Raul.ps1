$domain = (Get-ADDomain).DistinguishedName
$password = ConvertTo-SecureString "P@ssw0rd" -AsPlainText -Force

# Crear OUs sin protección contra borrado accidental
New-ADOrganizationalUnit -Name "offi1" -Path $domain -ProtectedFromAccidentalDeletion $false
New-ADOrganizationalUnit -Name "offi2" -Path $domain -ProtectedFromAccidentalDeletion $false
New-ADOrganizationalUnit -Name "offi3" -Path $domain -ProtectedFromAccidentalDeletion $false

# Crear grupos dentro de cada OU
New-ADGroup -Name "offi1" -GroupScope Global -Path "OU=offi1,$domain"
New-ADGroup -Name "offi2" -GroupScope Global -Path "OU=offi2,$domain"
New-ADGroup -Name "offi3" -GroupScope Global -Path "OU=offi3,$domain"

# offi1user1
New-ADUser -Name "offi1user1" -SamAccountName "offi1user1" `
    -AccountPassword $password -Enabled $true `
    -PasswordNeverExpires $true `
    -Path "OU=offi1,$domain"
Add-ADGroupMember -Identity "offi1" -Members "offi1user1"

# offi2user1 ... offi2user50
foreach ($i in 1..50) {
    $user = "offi2user$i"
    New-ADUser -Name $user -SamAccountName $user `
        -AccountPassword $password -Enabled $true `
        -PasswordNeverExpires $true `
        -Path "OU=offi2,$domain"
    Add-ADGroupMember -Identity "offi2" -Members $user
}

# offi3user1 ... offi3user30
foreach ($i in 1..30) {
    $user = "offi3user$i"
    New-ADUser -Name $user -SamAccountName $user `
        -AccountPassword $password -Enabled $true `
        -PasswordNeverExpires $true `
        -Path "OU=offi3,$domain"
    Add-ADGroupMember -Identity "offi3" -Members $user
}