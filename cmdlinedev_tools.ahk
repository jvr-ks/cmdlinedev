; cmdlinedev_tools.ahk
; part of cmdlinedev

;---------------------------- clddirectoriesSort ----------------------------
clddirectoriesSort() {
  ; sort by names alphabetically
  
  file := "clddirectories.txt"

  FileRead, content, %file%
  if (ErrorLevel){
    msgbox, File not found: %file%
    restart(1)
  }

  rows := ""
  Loop, Parse, content, `n, `r
  {
    line := A_LoopField
    if (line = "")
      continue

    ; 1st CSV-column
    firstCol := StrSplit(line, ",")[1]

    ; Sorting key + original line
    rows .= firstCol "|" line "`n"
  }

  ; Sort by key
  Sort, rows, D`n

  ; Remove the key again
  sorted := ""
  Loop, Parse, rows, `n, `r
  {
    if (A_LoopField = "")
      continue
    parts := StrSplit(A_LoopField, "|")
    sorted .= parts[2] "`n"
  }

  ; overwrite
  FileDelete, %file%
  FileAppend, %sorted%, %file%

  restart(1)
}
;--------------------------- clddirectoriesSort2() ---------------------------
clddirectoriesSort2() {
  ; Latest, sort numerically
  
  file := "clddirectories.txt"

  FileRead, content, %file%
  if (ErrorLevel){
    msgbox, File not found: %file%
    restart(1)
  }

  rows := ""

  Loop, Parse, content, `n, `r
  {
    line := A_LoopField
    if (line = "")
      continue

    cols := StrSplit(line, ",")

    ; Check column 2
    num := cols[2]
    if (num = "") {
      num := 1
      cols[2] := 1
      ; Update row
      line := cols[1]
      Loop % cols.MaxIndex()-1
        line .= "," cols[A_Index+1]
    }

    ; generate a numeric sort key (Zero-Padding)
    key := Format("{:010}", num)

    rows .= key "|" line "`n"
  }

  ; sort numerically in descending order
  Sort, rows, D`n R

  ; remove key
  sorted := ""
  Loop, Parse, rows, `n, `r
  {
    if (A_LoopField = "")
      continue
    parts := StrSplit(A_LoopField, "|") ; separate key
    sorted .= parts[2] "`n"
  }

  FileDelete, %file%
  FileAppend, %sorted%, %file%

  restart(1)
}
;------------------------ clddirectoriesSort2Reverse ------------------------
clddirectoriesSort2Reverse() {
  ; Latest, sort numerically reverse
  
  file := "clddirectories.txt"

  FileRead, content, %file%
  if (ErrorLevel){
    msgbox, File not found: %file%
    restart(1)
  }

  rows := ""

  Loop, Parse, content, `n, `r
  {
    line := A_LoopField
    if (line = "")
      continue

    cols := StrSplit(line, ",")

    ; Check column 2
    num := cols[2]
    if (num = "") {
      num := 1
      cols[2] := 1
      ; Update row
      line := cols[1]
      Loop % cols.MaxIndex()-1
        line .= "," cols[A_Index+1]
    }

    ; generate a numeric sort key (Zero-Padding)
    key := Format("{:010}", num)

    rows .= key "|" line "`n"
  }

  ; sort numerically in ascending order
  Sort, rows, D`n

  ; remove key
  sorted := ""
  Loop, Parse, rows, `n, `r
  {
    if (A_LoopField = "")
      continue
    parts := StrSplit(A_LoopField, "|") ; separate key
    sorted .= parts[2] "`n"
  }

  FileDelete, %file%
  FileAppend, %sorted%, %file%

}
;------------------------- clddirectoriesRefreshKeys -------------------------
clddirectoriesRefreshKeys() {
  ; refresh the keys (column 2)
  
  clddirectoriesSort2Reverse()
  
  file := "clddirectories.txt"

  FileRead, content, %file%
  if (ErrorLevel){
    msgbox, File not found: %file%
    restart(1)
  }

  rows := ""

  Loop, Parse, content, `n, `r
  {
    line := A_LoopField
    if (line = "")
      continue

    cols := StrSplit(line, ",")

    ; Check column 2
    num := cols[2]
    if (num = "") {
      num := 1
      cols[2] := 1
      ; Update row
      line := cols[1]
      Loop % cols.MaxIndex()-1
        line .= "," cols[A_Index+1]
    }
    
    ; replace column 2
    cols[2] := A_Index * 100
    ; Update row
    line := cols[1]
    Loop % cols.MaxIndex()-1
      line .= "," cols[A_Index+1]

    rows .= line "`n"
  }

 
  FileDelete, %file%
  FileAppend, %rows%, %file%

  restart(1)
}

;----------------------------------------------------------------------------







