@echo off
setlocal enabledelayedexpansion

set alphabet=abcdefghijklmnopqrstuvwxyz
set ALPHABET=ABCDEFGHIJKLMNOPQRSTUVWXYZ
set special_characters=!@#$%^&*()_+=-
set digits=0123456789

set password=
for /L %%i in (1,1,12) do (
  set /a r=!random! %% 4
  if !r! equ 0 (
    set /a r=!random! %% 26
    set password=!password!!alphabet:~%r%,1!
  ) else if !r! equ 1 (
    set /a r=!random! %% 26
    set password=!password!!ALPHABET:~%r%,1!
  ) else if !r! equ 2 (
    set /a r=!random! %% 14
    set password=!password!!special_characters:~%r%,1!
  ) else (
    set /a r=!random! %% 10
    set password=!password!!digits:~%r%,1!
  )
)

if not exist "C:\users\nicol\Desktop\PASSWORDS\" mkdir "C:\users\nicol\Desktop\PASSWORDS\"
set /p file_name=Inserisci il nome del file: 
echo !password! > "C:\users\nicol\Desktop\PASSWORDS\%file_name%.txt"

endlocal
