!macro customInstall
  DeleteRegKey HKCR "app${APP_FILENAME}"
  WriteRegStr HKCR "app${APP_FILENAME}" "" "URL:app${APP_FILENAME}"
  WriteRegStr HKCR "app${APP_FILENAME}" "URL Protocol" ""
  WriteRegStr HKCR "app${APP_FILENAME}\shell" "" ""
  WriteRegStr HKCR "app${APP_FILENAME}\shell\Open" "" ""
  WriteRegStr HKCR "app${APP_FILENAME}\shell\Open\command" "" "$INSTDIR\{APP_EXECUTABLE_FILENAME} %1"
!macroend

!macro customUnInstall
  DeleteRegKey HKCR "app${APP_FILENAME}"
!macroend

# Fix Can not find Squairrel error
# https://github.com/electron-userland/electron-builder/issues/837#issuecomment-355698368
!macro customInit
  nsExec::Exec '"$LOCALAPPDATA\${APP_FILENAME}\Update.exe" --uninstall -s'
!macroend
