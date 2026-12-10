
<#
.SYNOPSIS
    Creation automatisee des utilisateurs Active Directory.

.DESCRIPTION
    Importation des utilisateurs depuis un fichier CSV,
    creation des comptes, affectation aux OU et aux groupes,
    detection des doublons et journalisation des operations.

.AUTHOR
    Emeric AGBOTON

.PROJECT
    NOVA-Infrastructure

.VERSION
    1.0 - Version adaptee pour GitHub, a valider en laboratoire.
#>

# ==========================================
# 1. Configuration generale
# ==========================================

$ErrorActionPreference = "Stop"

$CSV = Join-Path $PSScriptRoot "utilisateurs.csv"
$Log = Join-Path $PSScriptRoot "creation-utilisateurs.log"
$Domaine = "nova.local"

$Succes = 0
$Ignores = 0
$Erreurs = 0

# ==========================================
# 2. Fonction de journalisation
# ==========================================

function Write-Log {
    param (
        [string]$Niveau,
        [string]$Message
    )

    $Date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Ligne = "$Date - $Niveau - $Message"

    $Ligne | Out-File -FilePath $Log -Append -Encoding utf8

    switch ($Niveau) {
        "SUCCESS" {
            Write-Host $Ligne -ForegroundColor Green
        }
        "WARNING" {
            Write-Host $Ligne -ForegroundColor Yellow
        }
        "ERROR" {
            Write-Host $Ligne -ForegroundColor Red
        }
        default {
            Write-Host $Ligne
        }
    }
}

# ==========================================
# 3. Configuration des services
# ==========================================

$Config = @{
    "Direction" = @{
        OU = "OU=Direction,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_Direction"
    }

    "Informatique" = @{
        OU = "OU=Informatique,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_Informatique"
    }

    "Commercial" = @{
        OU = "OU=Commercial,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_Commercial"
    }

    "RH" = @{
        OU = "OU=RH,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_RH"
    }
}

# ==========================================
# 4. Initialisation du traitement
# ==========================================

try {
    Write-Log -Niveau "INFO" -Message "Debut du traitement"

    Import-Module ActiveDirectory -ErrorAction Stop

    if (-not (Test-Path -LiteralPath $CSV -PathType Leaf)) {
        throw "Fichier CSV introuvable : $CSV"
    }

    $Utilisateurs = @(Import-Csv -LiteralPath $CSV -ErrorAction Stop)

    if ($Utilisateurs.Count -eq 0) {
        throw "Le fichier CSV ne contient aucun utilisateur."
    }

    Write-Log -Niveau "INFO" -Message "$($Utilisateurs.Count) utilisateurs importes"
}
catch {
    Write-Log -Niveau "ERROR" -Message $_.Exception.Message
    return
}

# ==========================================
# 5. Traitement des utilisateurs
# ==========================================

foreach ($Utilisateur in $Utilisateurs) {

    $Prenom = ([string]$Utilisateur.Prenom).Trim()
    $Nom = ([string]$Utilisateur.Nom).Trim()
    $Login = ([string]$Utilisateur.Login).Trim()
    $Service = ([string]$Utilisateur.Service).Trim()

    $CompteCree = $false

    try {

        # Verification des informations obligatoires

        if (-not $Prenom -or -not $Nom -or -not $Login -or -not $Service) {
            throw "Informations utilisateur incompletes."
        }

        # Verification du service

        if (-not $Config.ContainsKey($Service)) {
            throw "Service inconnu : $Service"
        }

        $OU = $Config[$Service].OU
        $Groupe = $Config[$Service].Groupe

        # Verification des comptes existants

        $CompteExistant = Get-ADUser -Filter {
            SamAccountName -eq $Login
        } -ErrorAction Stop

        if ($CompteExistant) {
            Write-Log -Niveau "WARNING" -Message "Compte existant : $Login"
            $Ignores++
            continue
        }

        # Verification de l'OU et du groupe

        Get-ADOrganizationalUnit -Identity $OU -ErrorAction Stop |
            Out-Null

        Get-ADGroup -Identity $Groupe -ErrorAction Stop |
            Out-Null

        # Saisie securisee du mot de passe

        $MotDePasse = Read-Host "Mot de passe initial pour $Login" -AsSecureString

        # Parametres du compte Active Directory

        $Parametres = @{
            Name = "$Prenom $Nom"
            GivenName = $Prenom
            Surname = $Nom
            SamAccountName = $Login
            UserPrincipalName = "$Login@$Domaine"
            Path = $OU
            AccountPassword = $MotDePasse
            Enabled = $false
            ChangePasswordAtLogon = $true
        }

        # Creation du compte desactive

        New-ADUser @Parametres -ErrorAction Stop

        $CompteCree = $true

        # Affectation au groupe

        Add-ADGroupMember `
            -Identity $Groupe `
            -Members $Login `
            -ErrorAction Stop

        # Activation apres affectation au groupe

        Enable-ADAccount -Identity $Login -ErrorAction Stop

        Write-Log -Niveau "SUCCESS" -Message "Compte cree : $Login | Service : $Service | Groupe : $Groupe"

        $Succes++
    }
    catch {
        Write-Log -Niveau "ERROR" -Message "Utilisateur $Login : $($_.Exception.Message)"

        if ($CompteCree) {
            Write-Log -Niveau "WARNING" -Message "Creation partielle possible pour $Login. Verification manuelle necessaire."
        }

        $Erreurs++
    }
    finally {
        if ($MotDePasse) {
            $MotDePasse.Dispose()
            $MotDePasse = $null
        }
    }
}

# ==========================================
# 6. Bilan du traitement
# ==========================================

Write-Log -Niveau "INFO" -Message "Fin du traitement"

Write-Host ""
Write-Host "=========================================="
Write-Host "          BILAN DU TRAITEMENT"
Write-Host "=========================================="
Write-Host "Utilisateurs importes : $($Utilisateurs.Count)"
Write-Host "Comptes traites avec succes : $Succes" -ForegroundColor Green
Write-Host "Comptes ignores : $Ignores" -ForegroundColor Yellow
Write-Host "Erreurs rencontrees : $Erreurs" -ForegroundColor Red
Write-Host "Fichier journal : $Log"
Write-Host "=========================================="

Write-Log -Niveau "INFO" -Message "Bilan : Succes=$Succes | Ignores=$Ignores | Erreurs=$Erreurs"
