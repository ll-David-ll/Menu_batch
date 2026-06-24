@echo off
for /f "delims=" %%a in ('powershell -command "$t = (Get-Date) - (gcim Win32_OperatingSystem).LastBootUpTime; '{0} heures, {1} minutes, {2} secondes' -f $t.Hours, $t.Minutes, $t.Seconds"') do set uptime=%%a
chcp 65001 >nul
setlocal enabledelayedexpansion
title Misc Dadaa
:menu
cls
echo =================================================
echo Uptime 	: %uptime%
echo Date 	: %date%, %time% 
echo   ___          _      _      __  __              
echo ^|   \ __ _ __^| ^|__ _( )___ ^|  \/  ^|___ _ _ _  _ 
echo ^| ^|) / _` / _` / _` ^|/(_-^< ^| ^|\/^| / -_) ' \ ^|^| ^|
echo ^|___/\__,_\__,_\__,_^| /__/ ^|_^|  ^|_\___^|_^|^|_\_,_^|
echo.
echo =================================================
echo 1. Vider la corbeille
echo 2. Lister les utilisateurs locaux
echo 3. Afficher les détails d’un utilisateur
echo 4. Jeux
echo 5. Sauvegarder
echo 6. Test Ping
echo 7. Tools
echo 8. Quitter
echo =================================================
set /p choix=Choisir une option : 

if "%choix%"=="1" goto corbeille
if "%choix%"=="2" goto liste-utilisateurs
if "%choix%"=="3" goto details-utilisateur
if "%choix%"=="4" goto jeux
if "%choix%"=="5" goto Sauvegarder
if "%choix%"=="6" goto test-ping
if "%choix%"=="7" goto Tools
if "%choix%"=="8" goto fermeture
goto erreur




:corbeille
	cls
	echo ==============================
	echo   Es-tu sûr de vouloir vider
	echo         la corbeille ?
	echo ==============================
	echo.
	echo Oui / Non
	echo.
	set /p choix= o / n :
	if "%choix%"=="o" goto oui-corbeille
	if "%choix%"=="n" goto non-corbeille
	goto erreur
	:oui-corbeille
		cls
		echo ==============================
		echo   VIDAGE DE LA CORBEILLE...
		echo ==============================
		PowerShell -NoProfile -Command "try { Clear-RecycleBin -Force -ErrorAction Stop } catch {}"
		echo.
		echo Corbeille vidée (ou déjà vide)
		echo.
		timeout /t 3 >nul
		cls
		goto menu
	:non-corbeille
		cls
		echo ==============================
		echo   Opération annulée
		echo ==============================
		timeout /t 3>nul
		goto menu
:erreur
	cls
	echo ==============================
	echo ERREUR commande non reconnue !
	echo ==============================
	echo.
	timeout /t 3 >nul
	goto menu
			
:liste-utilisateurs
	cls
	echo ==============================
	echo Liste des utilisateurs locaux
	echo ==============================
	net user
	echo.
	pause
	goto menu
		
:details-utilisateur
	cls
	set /p nom=Nom de l'utilisateur à afficher : 
	net user "%nom%"
	echo.
	pause
	goto menu


:cache-win
	cls
	echo Suppression des fichiers temporaires...
	del /s /q "%temp%\*" >nul 2>&1
	timeout /t 3 >nul
	echo Effacement terminé !
	timeout /t 3 >nul
	goto menu
		
:cache-gmod
	cls
	echo ==============================
	echo   Es-tu sûr de vouloir vider
	echo         le cache Gmod ?
	echo ==============================
	echo.
	echo Oui / Non
	echo.
	set /p choix= o / n :
	if "%choix%"=="o" goto oui-gmod-c
	if "%choix%"=="n" goto menu
	goto erreur
		:oui-gmod-c
		@echo on
		del /s /q "E:\Games\Steam\steamapps\common\GarrysMod\garrysmod\cache\lua\*.lua" >nul 2>&1
		del /s /q "E:\Games\Steam\steamapps\common\GarrysMod\garrysmod\cache\workshop\*.gma" >nul 2>&1
		del /s /q "E:\Games\Steam\steamapps\common\GarrysMod\garrysmod\cache\workshop\*.cache" >nul 2>&1
		@echo off
		cls
		echo Cache Effacé !
		timeout /t 3 >nul
		goto menu

:addons-gmod
	cls
		@echo on
		for /d %%a in ("E:\Games\Steam\steamapps\workshop\content\4000\*") do (
   		rmdir /s /q "%%a"
		)
		@echo off
		cls
		echo Addons Effacés !
		timeout /t 3 >nul
		goto menu


REM :test-ping
	REM cls
	REM echo ======================
	REM echo.
	REM echo Ping Google
	REM echo.
	REM ping 8.8.8.8
	REM echo ======================
	REM timeout /t 5 >nul
	REM echo ======================
	REM echo.
	REM echo Ping Bbox
	REM echo.
	REM ping 192.168.1.254
	REM echo ======================
	REM timeout /t 5 >nul
	REM echo ======================
	REM echo.
	REM echo Ping Cloudflare
	REM echo.
	REM ping 1.1.1.1
	REM echo ======================
	REM timeout /t 60 >nul
	REM goto menu
	
:test-ping
	cls
	echo ======================
	echo 	PING
	echo ======================
	echo.
	echo 1. Google
	echo 2. Cloudflare
	echo 3. Bbox
	echo 4. Retour
	echo.
	echo ======================

	set /p choix2= Choisir une option :

	if "%choix2%"=="1" goto ping-google
	if "%choix2%"=="2" goto ping-cloudflare
	if "%choix2%"=="3" goto ping-bbox
	if "%choix2%"=="4" goto menu
	goto erreur
	
	:ping-google
		cls
		echo ======================
		echo PING Google :
		echo ======================
		echo.
		ping 8.8.8.8
		echo.
		echo ======================
		timeout /t 5 >nul
		goto test-ping
		
	:ping-cloudflare
		cls
		echo ======================
		echo PING Cloudflare :
		echo ======================
		echo.
		ping 1.1.1.1
		echo.
		echo ======================
		timeout /t 5 >nul
		goto test-ping
		
	:ping-bbox
		cls
		echo ======================
		echo PING Bbox :
		echo ======================
		echo.
		ping 192.168.1.254
		echo.
		echo ======================
		timeout /t 5 >nul
		goto test-ping

:jeux
	cls
	echo =================================================
	echo Choisir le jeu souhaité :
	echo 1. Garry's mod
	echo 2. Microsoft Flight Simulator + Mobiflight
	echo 3. Minecraft
	echo =================================================
	set /p choixJx= Choisir une option :
	
	if "%choixJx%"=="1" goto Gmod
	if "%choixJx%"=="2" goto fsm
	if "%choixJx%"=="3" goto Minecraft

	goto erreur
	
	:Gmod
		cls
		echo =================================================
		echo Choisir l'option souhaité :
		echo 1. Vider Addons Garry's Mod
		echo 2. Vider Cache Garry's Mod
		echo 3. Quitter
		echo =================================================
		set /p choixG= Choisir une option :
	
		if "%choixG%"=="1" goto addons-gmod
		if "%choixG%"=="2" goto cache-gmod
		if "%choixG%"=="3" goto menu

	:fsm
		cls
		echo ======================
		echo.
		echo Démmarage de MFS et Mobiflight 
		echo.
		echo ======================
		start "F:\MSFS_2020\Microsoft Flight Simulator\Content\FlightSimulator.exe" REM A VERIFIER
		start "C:\PATH TO MOBIFLIGHT.EXE" REM A VERIFIER
		timeout /t 5 >nul
		goto menu

	:Minecraft
		cls
		echo =================================================
		echo Choisir l'option souhaité :
		echo 1. Consulter mods actifs
		echo 2. Ouvrir le dossier mods
		echo 3. Regrouper tout les mods dans un zip
		echo 4. Quitter
		echo =================================================
		set /p choixJ= Choisir une option :
		
		if "%choixJ%"=="1" goto list-mod-mc
		if "%choixJ%"=="2" goto open-mod-mc
		if "%choixJ%"=="3" goto group-zip-mc
		if "%choix4%"=="4" goto menu
	
			:list-mod-mc
			cls
			echo =================================================
			echo Affichage de la liste des mods installés :
			echo =================================================
			dir "%APPDATA%\.minecraft\mods"
			timeout /t 40 >nul
			goto Minecraft

			:open-mod-mc
			cls
			echo =================================================
			echo Ouverture de la liste des mods installés :
			echo =================================================
			start explorer.exe "%APPDATA%\.minecraft\mods"
			timeout /t 40 >nul
			goto Minecraft

			:group-zip-mc
				cls
				echo =================================================
				echo  Compilation des mods Minecraft dans un fichier ZIP
				echo =================================================
				echo.
				set "MODS_DIR=%APPDATA%\.minecraft\mods"
				set "DEST_DIR=%USERPROFILE%\Documents\Saves"
				set "ZIP_FILE=%DEST_DIR%\mods-mc.zip"

				if not exist "%MODS_DIR%" (
					echo ERREUR : Dossier mods introuvable !
					timeout /t 3 >nul
					goto menu
				)
				:: Vérifie la présence de mods (.jar)
				@REM dir "%MODS_DIR%\*.jar" >nul 2>&1
				@REM if errorlevel 1 (
				@REM 	echo ERREUR : Aucun mod .jar trouve dans le dossier !
				@REM 	timeout /t 3 >nul
				@REM 	goto menu
				@REM )
				
				if not exist "%DEST_DIR%" (
					mkdir "%DEST_DIR%"
				)
				powershell -NoProfile -Command "Compress-Archive -Path \"$env:APPDATA\.minecraft\mods\*.jar\" -DestinationPath \"%ZIP_FILE%\" -Force"
				echo.
				echo Compilation terminee !
				echo Archive creee :
				echo %ZIP_FILE%
				echo.
				timeout /t 3 >nul
				goto Minecraft
:Sauvegarder
	cls
	echo ======================
	echo Sauvegarder
	echo ======================
	echo.
	echo 1. advanced dupe 2
	echo 2. pdf
	echo 3. Map Melun
	echo 4. Objets 3D
	echo.
	echo ======================
	set /p choix3= Choisir une option :
	
	if "%choix3%"=="1" goto advdupe2
	if "%choix3%"=="2" goto pdf
	if "%choix3%"=="3" goto map-Melun
	if "%choix4%"=="4" goto objet3D
	
	goto erreur
	
	REM :advdupe2
		REM cls
		REM xcopy "E:\Games\Steam\steamapps\common\GarrysMod\garrysmod\data\advdupe2" "C:\Documents\Saves\save-advdupe2" /E /I /Y
		REM echo ======================
		REM echo Copie effectuée !
		REM echo ======================
		REM timeout /t 5 >nul
		REM goto Sauvegarder

	REM :pdf
		REM cls
		REM xcopy "C:\Documents\pdf" "C:\Documents\Saves\pdf" /E /I /Y
		REM echo ======================
		REM echo Copie effectuée !
		REM echo ======================
		REM timeout /t 5 >nul
		REM goto Sauvegarder
	
	REM :map-Melun 
		REM cls
		REM xcopy "E:\Games\Steam\steamapps\common\RailWorks\Content\Routes\4f6ae181-0806-4a43-b994-1fc3c5f94caf" "C:\Documents\Saves\save-map-melun" /E /I /Y
		REM echo ======================
		REM echo Copie effectuée !
		REM echo ======================
		REM timeout /t 5 >nul
		REM goto Sauvegarder
	:advdupe2
		cls
		for /f "tokens=1-3 delims=/ " %%a in ("%date%") do (
			set DD=%%a
			set MM=%%b
			set YYYY=%%c
		)
		for /f "tokens=1-3 delims=:,." %%a in ("%time%") do (
			set HH=%%a
			set Min=%%b
			set SS=%%c
		)
		set "DATETIME=!DD!-!MM!-!YYYY!_!HH!-!Min!-!SS!"
		set "DEST=%USERPROFILE%\Documents\Saves\save-advdupe2\!DATETIME!"
		mkdir "!DEST!" >nul 2>&1
		xcopy "E:\Games\Steam\steamapps\common\GarrysMod\garrysmod\data\advdupe2\*" "!DEST!\advdupe2" /E /I /Y
		echo Sauvegarde effectuée le %date% à %time% dans "!DEST!" >> "%USERPROFILE%\Saves\save-advdupe2\log.txt"
		echo ======================
		echo Copie effectuée !
		echo ======================
		timeout /t 5 >nul
		goto Sauvegarder
	:pdf
		cls
		for /f "tokens=1-3 delims=/ " %%a in ("%date%") do (
			set DD=%%a
			set MM=%%b
			set YYYY=%%c
		)
		for /f "tokens=1-3 delims=:,." %%a in ("%time%") do (
			set HH=%%a
			set Min=%%b
			set SS=%%c
		)
		set "DATETIME=!DD!-!MM!-!YYYY!_!HH!-!Min!-!SS!"
		set "DEST=%USERPROFILE%\Documents\Saves\save-pdf\!DATETIME!"
		mkdir "!DEST!" >nul 2>&1
		xcopy "%USERPROFILE%\Documents\pdf" "!DEST!\pdf" /E /I /Y
		echo Sauvegarde effectuée le %date% à %time% dans "!DEST!\pdf" >> "C:\Documents\Saves\pdf\log.txt"
		echo ======================
		echo Copie effectuée !
		echo ======================
		timeout /t 5 >nul
		goto Sauvegarder

	:map-Melun
		cls
		for /f "tokens=1-3 delims=/ " %%a in ("%date%") do (
			set DD=%%a
			set MM=%%b
			set YYYY=%%c
		)
		for /f "tokens=1-3 delims=:,." %%a in ("%time%") do (
			set HH=%%a
			set Min=%%b
			set SS=%%c
		)
		set "DATETIME=!DD!-!MM!-!YYYY!_!HH!-!Min!-!SS!"
		set "DEST=%USERPROFILE%\Documents\Saves\save-map-melun\!DATETIME!"
		mkdir "!DEST!" >nul 2>&1
		xcopy "E:\Games\Steam\steamapps\common\RailWorks\Content\Routes\4f6ae181-0806-4a43-b994-1fc3c5f94caf\*" "!DEST!\4f6ae181-0806-4a43-b994-1fc3c5f94caf" /E /I /Y
		echo Sauvegarde effectuée le %date% à %time% dans "!DEST!" >> "C:\Documents\Saves\save-map-melun\log.txt"
		echo ======================
		echo Copie effectuée !
		echo ======================
		timeout /t 5 >nul
		goto Sauvegarder

	:objet3D
		cls
		for /f "tokens=1-3 delims=/ " %%a in ("%date%") do (
			set DD=%%a
			set MM=%%b
			set YYYY=%%c
		)
		for /f "tokens=1-3 delims=:,." %%a in ("%time%") do (
			set HH=%%a
			set Min=%%b
			set SS=%%c
		)
		set "DATETIME=!DD!-!MM!-!YYYY!_!HH!-!Min!-!SS!"
		set "DEST=%USERPROFILE%\Documents\Saves\save-3d-objet\!DATETIME!"
		mkdir "!DEST!" >nul 2>&1
		xcopy "%USERPROFILE%\3D Objects" "!DEST!\3D-obj" /E /I /Y
		echo Sauvegarde effectuée le %date% à %time% dans "!DEST!\3D-obj" >> "C:\Documents\Saves\3D-obj\log.txt"
		echo ======================
		echo Copie effectuée !
		echo ======================
		timeout /t 5 >nul
		goto Sauvegarder


:Tools
cls
echo ======================
echo 		Tools
echo ======================
echo.
echo 1. Rufus
echo 2. Treesize
echo 3. Geek.exe
echo 4. Drivercloud
echo 5. Oculus debug Tool
echo 6. Quitter
echo.
echo ======================
set /p choix8= Choisir une option :

if "%choix8%"=="1" goto Rufus
if "%choix8%"=="2" goto Treesize
if "%choix8%"=="3" goto Geek
if "%choix8%"=="4" goto Drivercloud
if "%choix8%"=="5" goto Oculus
if "%choix8%"=="6" goto menu

goto erreur

	:Rufus
		cls
			start %USERPROFILE%\Downloads\rufus-4.4p.exe
		timeout /t 5 >nul
		goto menu

	:Treesize
		cls
		set "TSPATH="
		if exist "C:\Program Files\JAMSoftware\TreeSizeFree\TreeSizeFree.exe" set "TSPATH=C:\Program Files\JAMSoftware\TreeSizeFree\TreeSizeFree.exe"
		if exist "C:\Program Files (x86)\JAMSoftware\TreeSizeFree\TreeSizeFree.exe"	set "TSPATH=C:\Program Files (x86)\JAMSoftware\TreeSizeFree\TreeSizeFree.exe"
		if defined TSPATH (
			start "" "%TSPATH%"
			Echo TreeSizeFree lancé avec succès.
			timeout /t 5 >nul
			goto menu
		)
		echo TreeSizeFree n'est pas installé sur ce PC.
		echo tentative de recherche du fichier...
		for /f "delims=" %%F in ('where /r C:\ TreeSizeFree.exe 2^>nul') do (
			start "" "%%F"
			Echo TreeSizeFree lancé avec succès.
			timeout /t 5 >nul
			goto menu
			
	)
		echo Introuvable sur le disque. Telechargement en cours...
	curl -L -o "%USERPROFILE%\Downloads\TreeSizeFreeSetup.exe" "https://downloads.jam-software.de/treesize_free/TreeSizeFreeSetup.exe"

	if not exist "%USERPROFILE%\Downloads\TreeSizeFreeSetup.exe" (
		echo Echec du telechargement.
		pause
		goto menu
	)

	echo Installation en cours...
	"%USERPROFILE%\Downloads\TreeSizeFreeSetup.exe" /VERYSILENT /SUPPRESSMSGBOXES /NORESTART

	set "TSPATH="
	if exist "C:\Program Files\JAMSoftware\TreeSizeFree\TreeSizeFree.exe" set "TSPATH=C:\Program Files\JAMSoftware\TreeSizeFree\TreeSizeFree.exe"
	if exist "C:\Program Files (x86)\JAMSoftware\TreeSizeFree\TreeSizeFree.exe" set "TSPATH=C:\Program Files (x86)\JAMSoftware\TreeSizeFree\TreeSizeFree.exe"

	if defined TSPATH (
		start "" "%TSPATH%"
		echo TreeSizeFree lance avec succes.
	) else (
		echo Impossible de lancer TreeSizeFree apres installation.
		pause
	)
	timeout /t 5 >nul
	goto menu
	
	
	:Geek
    cls
    if exist "%USERPROFILE%\Downloads\geek.exe" (
        start "" "%USERPROFILE%\Downloads\geek.exe"
        echo Geek lancé avec succès.
        timeout /t 5 >nul
        goto menu
    )

    echo geek.exe introuvable dans Téléchargements.
    echo Téléchargement en cours...
    curl -L -o "%USERPROFILE%\Downloads\geek.zip" "https://geekuninstaller.com/geek.zip"

    if not exist "%USERPROFILE%\Downloads\geek.zip" (
        echo Erreur lors du téléchargement.
        timeout /t 5 >nul
        goto menu
    )

    powershell -Command "Expand-Archive -Path '%USERPROFILE%\Downloads\geek.zip' -DestinationPath '%USERPROFILE%\Downloads\' -Force"
    del "%USERPROFILE%\Downloads\geek.zip"

    if exist "%USERPROFILE%\Downloads\geek.exe" (
        start "" "%USERPROFILE%\Downloads\geek.exe"
        echo Geek lancé avec succès.
    ) else (
        echo geek.exe introuvable après extraction.
    )
    timeout /t 5 >nul
    goto menu

	:Drivercloud
	cls

	:Oculus
	cls


:fermeture
	echo Fermeture dans :
	for /l %%i in (5,-1,1) do (
		<nul set /p "=%%i... "
		timeout /t 1 >nul
)
echo.
exit

