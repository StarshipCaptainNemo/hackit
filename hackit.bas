' HACKIT - A BASIC CODING DUDE'S EDITOR
' Copyright (C) 2026 StarshipCaptainNemo
'
' This file is part of HACKIT.
'
' HACKIT is free software: you can redistribute it and/or modify it under the terms of the GNU
' General Public License as published by the Free Software Foundation, either version 3 of the
' License, or (at your option) any later version.
'
' HACKIT is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without
' even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
' General Public License for more details.
'
' You should have received a copy of the GNU General Public License along with HACKIT. If not,
' see <https://www.gnu.org/licenses/>.
'
' SPDX-License-Identifier: GPL-3.0-or-later

'##################################################################################################
 #DEFINE         HACKIT          "HACKIT - A BASIC CODING DUDE'S EDITOR"
'##################################################################################################

#INCLUDE ONCE "WINDOWS.BI"
#INCLUDE ONCE "SNAPSHOTID.BI"

DIM SHARED DISPLAYTITLE AS STRING : DISPLAYTITLE = HACKIT & " (BUILD:" & SNAPSHOTID & ")"

'--------------------------------------------------------------------------------------------------
'                                                                        COMMAND LINE PRE-CHECK
'--------------------------------------------------------------------------------------------------
DIM ARGCOUNT AS INTEGER = 0
DO
    IF COMMAND(ARGCOUNT + 1) = "" THEN EXIT DO              ' NO ARGUMENT PASSED, STOP CHECKING
    ARGCOUNT += 1                                           ' COMMAND(0) IS THE APPLICATION ITSELF
    IF UCASE(COMMAND(1)) = "--VERSION" THEN
        PRINT DISPLAYTITLE
        PRINT "Copyright (C) 2026 StarshipCaptainNemo"
        PRINT "This program comes with ABSOLUTELY NO WARRANTY."
        PRINT "This is free software, and you are welcome to redistribute it"
        PRINT "under certain conditions; launch with --license for details."
        END
    END IF
LOOP

'--------------------------------------------------------------------------------------------------
'                                                                                 CONFIGURATION
'--------------------------------------------------------------------------------------------------

#DEFINE CP                      437                         ' CODEPAGE FOR THE EDITOR (OR 850)

#DEFINE TYPINGUNDOPAUSE           0.75                      ' PAUSE IN SEC TO SEPARATE UNDO STEPS
#DEFINE MAXUNDOSTEPS            100                         ' MAXIMUM UNDO STEPS (0 KEEPS ALL)

#DEFINE GUTTERWIDTH              12                         ' THE WIDTH OF THE LINE NUMBER GUTTER
#DEFINE TABWIDTH                  4                         ' THE WIDTH OF ONE TABULATOR IN SPACES
#DEFINE SCROLLWIDTH               3                         ' THE WIDTH OF A WHEEL SCROLL IN LINES
#DEFINE SCROLLSPEEDH             20                         ' HORIZONTAL MOUSE SCROLL SPEED
#DEFINE SCROLLSPEEDV             10                         ' VERTICAL MOUSE SCROLL SPEED
#DEFINE VALIDFILEEXTENSIONS ".BAS;.BI;.TXT;.PS1;.INI;.MD;.XML;.HTM;.HTML;.CSS;.JS;.PHP"

'--------------------------------------------------------------------------------------------------
'                                                                 CP 437 IBM-PC CHARACTER ICONS
'--------------------------------------------------------------------------------------------------

#DEFINE MLC                     CHR(218)                    ' MOUSE LEFT CORNER
#DEFINE MRC                     CHR(191)                    ' MOUSE RIGHT CORNER
#DEFINE MBU                     CHR(22)                     ' MOUSE BUTTON UP       (45 = "-")
#DEFINE MBD                     CHR(220)                    ' MOUSE BUTTON DOWN     (95 = "_")
#DEFINE MWU                     CHR(30)                     ' MOUSE WHEEL UP        (OR 24)
#DEFINE MWD                     CHR(31)                     ' MOUSE WHEEL DOWN      (OR 25)
#DEFINE SBB                     CHR(177)                    ' SCROLLBAR BACKGROUND  (50% GRAY)
#DEFINE SBK                     CHR(219)                    ' SCROLLBAR KNOB
#DEFINE SAU                     CHR(24)                     ' SCROLLARROW UP        (OR 30)
#DEFINE SAD                     CHR(25)                     ' SCROLLARROW DOWN      (OR 31)
#DEFINE SAL                     CHR(174)                    ' SCROLLARROW LEFT      (OR 17, 27)
#DEFINE SAR                     CHR(175)                    ' SCROLLARROW RIGHT     (OR 16, 26)
#DEFINE PCM                     CHR(20)                     ' PILCROWMARK           (CP 850 > 244)
#DEFINE IDM                     CHR(179)                    ' INDENT MARK           (OR 250)
#DEFINE BLA                     CHR(17)                     ' BUFFER LEFT ARROW
#DEFINE BRA                     CHR(16)                     ' BUFFER RIGHT ARROW
#DEFINE BAM                     CHR(254)                    ' BUFFER ACTIVE MARK

'--------------------------------------------------------------------------------------------------
'                                                                         CONSOLE COLOR PALETTE
'--------------------------------------------------------------------------------------------------

#DEFINE DOSBLACK                0                           ' DARK BLACK    / BLACK
#DEFINE DOSNAVY                 1                           ' DARK BLUE     / NAVY
#DEFINE DOSGREEN                2                           ' DARK GREEN    / GREEN
#DEFINE DOSTEAL                 3                           ' DARK CYAN     / TEAL
#DEFINE DOSCRIMSON              4                           ' DARK RED      / CRIMSON
#DEFINE DOSPURPLE               5                           ' DARK MAGENTA  / PURPLE
#DEFINE DOSBROWN                6                           ' DARK YELLOW   / BROWN
#DEFINE DOSLIGHTGRAY            7                           ' DARK WHITE    / LIGHT GRAY
#DEFINE DOSDARKGRAY             8                           ' LIGHT BLACK   / DARK GRAY
#DEFINE DOSBLUE                 9                           ' LIGHT BLUE    / BLUE
#DEFINE DOSLIME                10                           ' LIGHT GREEN   / LIME
#DEFINE DOSCYAN                11                           ' LIGHT CYAN    / CYAN
#DEFINE DOSRED                 12                           ' LIGHT RED     / RED
#DEFINE DOSMAGENTA             13                           ' LIGHT MAGENTA / MAGENTA
#DEFINE DOSYELLOW              14                           ' LIGHT YELLOW  / YELLOW
#DEFINE DOSWHITE               15                           ' LIGHT WHITE   / WHITE

'--------------------------------------------------------------------------------------------------
'                                                                                  EDITOR THEME
'--------------------------------------------------------------------------------------------------

#DEFINE NORMALFG                DOSLIGHTGRAY                ' DEFAULT EDITOR FOREGROUND
#DEFINE NORMALBG                DOSBLACK                    ' DEFAULT EDITOR BACKGROUND
#DEFINE TITLEBARFG              DOSWHITE                    ' TITLEBAR FOREGROUND
#DEFINE TITLEBARBG              DOSBLUE                     ' TITLEBAR BACKGROUND
#DEFINE STATUSBARFG             DOSWHITE                    ' STATUSBAR FOREGROUND
#DEFINE STATUSBARBG             DOSBLUE                     ' STATUSBAR BACKGROUND
#DEFINE GUTTERFG                DOSLIGHTGRAY                ' GUTTER FOREGROUND
#DEFINE GUTTERBG                DOSNAVY                     ' GUTTER BACKGROUND
#DEFINE SCROLLBARFG             DOSLIGHTGRAY                ' SCROLLBAR FOREGROUND
#DEFINE SCROLLBARBG             DOSNAVY                     ' SCROLLBAR BACKGROUND
#DEFINE SCROLLBOXFG             DOSLIGHTGRAY                ' SCROLLBOX FOREGROUND
#DEFINE SCROLLBOXBG             DOSNAVY                     ' SCROLLBOX BACKGROUND
#DEFINE SCROLLARROWFG           DOSLIME                     ' SCROLLARROW FOREGROUND
#DEFINE SCROLLARROWBG           DOSBLACK                    ' SCROLLARROW BACKGROUND
#DEFINE PILCROWMARKFG           DOSRED                      ' PILCROWMARK FOREGROUND
#DEFINE PILCROWMARKBG           DOSBLACK                    ' PILCROWMARK BACKGROUND
#DEFINE INDENTMARKFG            DOSDARKGRAY                 ' INDENTMARK FOREGROUND
#DEFINE INDENTMARKBG            DOSBLACK                    ' INDENTMARK BACKGROUND

#DEFINE PREPROCESSFG            DOSWHITE                    ' PREPROCESSOR COMMAND FOREGROUND
#DEFINE COMMENTSFG              DOSGREEN                    ' APOSTROPHE COMMENT FOREGROUND
#DEFINE TYPESFG                 DOSCYAN                     ' TYPE IDENTIFIER FOREGROUND
#DEFINE STRINGSFG               DOSMAGENTA                  ' QUOTED STRING FOREGROUND
#DEFINE NUMBERSFG               DOSMAGENTA                  ' NUMERIC LITERAL FOREGROUND
#DEFINE OPERATORSFG             DOSWHITE                    ' SYMBOLIC OPERATOR FOREGROUND
#DEFINE STRUCTURALSFG           DOSWHITE                    ' STRUCTURAL CHARACTER FOREGROUND
#DEFINE BRACKETSFG              DOSYELLOW                   ' NORMAL BRACKET FOREGROUND
#DEFINE BRACKETHIGHLIGHTFG      DOSLIME                     ' ACTIVE BRACKET PAIR FOREGROUND
#DEFINE BRACKETPAIRMISSINGFG    DOSRED                      ' UNMATCHED OPENING BRACKET FOREGROUND
#DEFINE KEYWORDSFG              DOSWHITE                    ' LANGUAGE KEYWORD FOREGROUND
#DEFINE NATIVEIDENTIFIERSFG     DOSYELLOW                   ' NATIVE IDENTIFIER FOREGROUND
#DEFINE USERIDENTIFIERSFG       DOSLIGHTGRAY                ' USER IDENTIFIER FOREGROUND

#DEFINE CURRENTLINEFG           DOSWHITE                    ' CURRENT LINE FOREGROUND
#DEFINE CURRENTLINEBG           DOSDARKGRAY                 ' CURRENT LINE BACKGROUND
#DEFINE SELECTIONFG             DOSWHITE                    ' SELECTION FOREGROUND
#DEFINE SELECTIONBG             DOSGREEN                    ' SELECTION BACKGROUND
#DEFINE PRESELECTIONFG          DOSWHITE                    ' PRESELECTION FOREGROUND
#DEFINE PRESELECTIONBG          DOSNAVY                     ' PRESELECTION BACKGROUND
#DEFINE REPSELECTIONFG          DOSWHITE                    ' REPLACEABLE MULTISELECTION FOREGROUND
#DEFINE REPSELECTIONBG          DOSBROWN                    ' REPLACEABLE MULTISELECTION BACKGROUND
#DEFINE MULSELECTIONFG          DOSWHITE                    ' SECONDARY MULTISELECTION FOREGROUND
#DEFINE MULSELECTIONBG          DOSCRIMSON                  ' SECONDARY MULTISELECTION BACKGROUND
#DEFINE PROMPTINPUTFG           DOSYELLOW                   ' PROMPT INPUT FOREGROUND
#DEFINE PROMPTINPUTBG           DOSNAVY                     ' PROMPT INPUT BACKGROUND
#DEFINE PROMPTFIELDFG           DOSYELLOW                   ' PROMPT FIELD FOREGROUND
#DEFINE PROMPTFIELDBG           DOSNAVY                     ' PROMPT FIELD BACKGROUND

'--------------------------------------------------------------------------------------------------
'                                                                            KEYBOARD SCANCODES
'--------------------------------------------------------------------------------------------------

#DEFINE SCESCAPE                &H01                        ' ESCAPE
#DEFINE SCBACKSPACE             &H0E                        ' BACKSPACE
#DEFINE SCTAB                   &H0F                        ' TAB
#DEFINE SCQ                     &H10                        ' Q               (CTRL+Q QUIT)
#DEFINE SCE                     &H12                        ' E               (CTRL+E EXECUTE)
#DEFINE SCR                     &H13                        ' R               (CTRL+R REPLACE)
#DEFINE SCY                     &H15                        ' Y               (CTRL+Y REDO)
#DEFINE SCI                     &H17                        ' I               (CTRL+I ICOMP)
#DEFINE SCO                     &H18                        ' O               (CTRL+O OPEN)
#DEFINE SCCONTROL               &H1D                        ' CONTROL L/R
#DEFINE SCA                     &H1E                        ' A               (CTRL+A SELECT ALL)
#DEFINE SCS                     &H1F                        ' S               (CTRL+S SAVE)
#DEFINE SCD                     &H20                        ' D               (CTRL+D DEFINITION)
#DEFINE SCF                     &H21                        ' F               (CTRL+F FIND)
#DEFINE SCG                     &H22                        ' G               (CTRL+G GOTO LINE)
#DEFINE SCLSHIFT                &H2A                        ' LEFT SHIFT
#DEFINE SCZ                     &H2C                        ' Z               (CTRL+Z UNDO)
#DEFINE SCX                     &H2D                        ' X               (CTRL+X CUT)
#DEFINE SCC                     &H2E                        ' C               (CTRL+C COPY)
#DEFINE SCV                     &H2F                        ' V               (CTRL+V PASTE)
#DEFINE SCB                     &H30                        ' B               (CTRL+B OPEN BUFFERS)
#DEFINE SCN                     &H31                        ' N               (CTRL+N NEW)
#DEFINE SCRSHIFT                &H36                        ' RIGHT SHIFT
#DEFINE SCALT                   &H38                        ' ALT             (CTRL+ALT ALT-GR)
#DEFINE SCCAPSLOCK              &H3A                        ' CAPSLOCK
#DEFINE SCF1                    &H3B                        ' F1              (OPEN HELP PAGE)
#DEFINE SCF10                   &H44                        ' F10             (OPEN LOG PAGE)
#DEFINE SCHOME                  &H47                        ' HOME
#DEFINE SCUP                    &H48                        ' UP
#DEFINE SCPAGEUP                &H49                        ' PAGE UP
#DEFINE SCLEFT                  &H4B                        ' LEFT
#DEFINE SCRIGHT                 &H4D                        ' RIGHT
#DEFINE SCEND                   &H4F                        ' END
#DEFINE SCDOWN                  &H50                        ' DOWN
#DEFINE SCPAGEDOWN              &H51                        ' PAGE DOWN
#DEFINE SCINSERT                &H52                        ' INSERT
#DEFINE SCDELETE                &H53                        ' DELETE

'--------------------------------------------------------------------------------------------------
'                                                                                ASCII KEYCODES
'--------------------------------------------------------------------------------------------------

#DEFINE ASBACKSPACE             8                           ' BACKSPACE
#DEFINE ASTAB                   9                           ' TAB
#DEFINE ASENTER                13                           ' ENTER
#DEFINE ASESCAPE               27                           ' ESCAPE
#DEFINE ASSPACE                32                           ' SPACE

'--------------------------------------------------------------------------------------------------
'                                                                      ATOMIC LANGUAGE ENTITIES
'--------------------------------------------------------------------------------------------------

#DEFINE IDENTIFIERCHARS         "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"
#DEFINE CHARACTERWORD           1                           ' LETTER, DIGIT, & UNDERSCORE
#DEFINE CHARACTERSPACE          2                           ' WHITESPACE CHARACTERS
#DEFINE CHARACTERSYMBOL         3                           ' ALL REMAINING CHARACTERS

'==================================================================================================
'                                                              WINDOWS CONSOLE API (SAVE STATE)
'==================================================================================================

DIM ORIGINALINPUTCP  AS UINT = GETCONSOLECP()               ' SAVE THE ORIGINAL INPUT  CODEPAGE
DIM ORIGINALOUTPUTCP AS UINT = GETCONSOLEOUTPUTCP()         ' SAVE THE ORIGINAL OUTPUT CODEPAGE

SETCONSOLECP(CP)                                            ' TEMP FIX FOR HANG WITH UMLAUT CHARS
SETCONSOLEOUTPUTCP(CP)                                      ' MATCH OUTPUT TO INPUT CODEPAGE

#DEFINE ENABLE_VIRTUAL_TERMINAL_PROCESSING &H0004
DIM SHARED CONSOLEOUTPUTHANDLE AS HANDLE : CONSOLEOUTPUTHANDLE = GETSTDHANDLE(STD_OUTPUT_HANDLE)
DIM ORIGINALOUTPUTMODE AS DWORD : GETCONSOLEMODE(CONSOLEOUTPUTHANDLE, @ORIGINALOUTPUTMODE)
DIM SHARED OUTPUTMODE AS DWORD : OUTPUTMODE = ORIGINALOUTPUTMODE
OUTPUTMODE = OUTPUTMODE AND NOT ENABLE_WRAP_AT_EOL_OUTPUT   ' NO WRAP AT END OF LINE
OUTPUTMODE = OUTPUTMODE AND NOT ENABLE_VIRTUAL_TERMINAL_PROCESSING ' ESC SEQUENCES OFF
OUTPUTMODE = OUTPUTMODE AND NOT ENABLE_PROCESSED_OUTPUT     ' NO PROCESSED OUTPUT
SETCONSOLEMODE(CONSOLEOUTPUTHANDLE, OUTPUTMODE)

DIM ORIGINALCURSORINFO AS CONSOLE_CURSOR_INFO
GETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @ORIGINALCURSORINFO)

DIM CONINFO AS CONSOLE_SCREEN_BUFFER_INFO
DIM AS INTEGER CONLEFT, CONTOP, CONROWS, CONCOLS, CONROW, CONCOL
GETCONSOLESCREENBUFFERINFO(CONSOLEOUTPUTHANDLE, @CONINFO)
CONLEFT = CONINFO.SRWINDOW.LEFT
CONTOP  = CONINFO.SRWINDOW.TOP
CONROWS = CONINFO.SRWINDOW.BOTTOM - CONINFO.SRWINDOW.TOP  + 1
CONCOLS = CONINFO.SRWINDOW.RIGHT  - CONINFO.SRWINDOW.LEFT + 1
CONROW  = CONINFO.DWCURSORPOSITION.Y
CONCOL  = CONINFO.DWCURSORPOSITION.X

DIM CONBUF() AS CHAR_INFO : REDIM CONBUF(CONROWS * CONCOLS)
DIM CONBUFSIZE  AS COORD = TYPE(CONCOLS, CONROWS)
DIM CONBUFCOORD AS COORD = TYPE(0,0)
DIM CONRECT AS SMALL_RECT
CONRECT.LEFT   = CONLEFT
CONRECT.TOP    = CONTOP
CONRECT.RIGHT  = CONLEFT + CONCOLS - 1
CONRECT.BOTTOM = CONTOP  + CONROWS - 1
READCONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @CONBUF(0), CONBUFSIZE, CONBUFCOORD, @CONRECT)

CLS                                                         ' IMPORTANT: INIT OUTPUT BEFORE INPUT

#DEFINE ENABLE_VIRTUAL_TERMINAL_INPUT           &H0200

DIM SHARED CONSOLEINPUTHANDLE AS HANDLE : CONSOLEINPUTHANDLE  = GETSTDHANDLE(STD_INPUT_HANDLE)
DIM ORIGINALINPUTMODE AS DWORD : GETCONSOLEMODE(CONSOLEINPUTHANDLE, @ORIGINALINPUTMODE)
DIM SHARED INPUTMODE AS DWORD : INPUTMODE = ORIGINALINPUTMODE
INPUTMODE = INPUTMODE OR ENABLE_MOUSE_INPUT                 ' ALLOW MOUSE INPUT
INPUTMODE = INPUTMODE OR ENABLE_EXTENDED_FLAGS              ' ALLOW MOUSE WHEEL INPUT
INPUTMODE = INPUTMODE AND NOT ENABLE_PROCESSED_INPUT        ' CONTROL KEYBOARD SELECTION AND CTRL-C
INPUTMODE = INPUTMODE AND NOT ENABLE_QUICK_EDIT_MODE        ' TURN OFF MOUSE SELECTION AND RMB MENU
INPUTMODE = INPUTMODE AND NOT ENABLE_VIRTUAL_TERMINAL_INPUT ' KEYS SHOULD NOT PRODUCE ESC SEQUENCES
SETCONSOLEMODE(CONSOLEINPUTHANDLE, INPUTMODE)

'--------------------------------------------------------------------------------------------------
'                                                                  RESTORE EDITOR CONSOLE MODES
'--------------------------------------------------------------------------------------------------
SUB RESTOREEDITORCONSOLEMODES()
    SETCONSOLECP(CP)
    SETCONSOLEOUTPUTCP(CP)
    SETCONSOLEMODE(CONSOLEOUTPUTHANDLE, OUTPUTMODE)
    SETCONSOLEMODE(CONSOLEINPUTHANDLE, INPUTMODE)
    FLUSHCONSOLEINPUTBUFFER(CONSOLEINPUTHANDLE)
END SUB

'==================================================================================================
'                                                                       VARIABLES AND CONSTANTS
'==================================================================================================

'--------------------------------------------------------------------------------------------------
'                                                                           CONSOLE BUFFER SIZE
'--------------------------------------------------------------------------------------------------

DIM SHARED CONSOLEROWS   AS INTEGER : CONSOLEROWS = CONINFO.DWSIZE.Y
DIM SHARED CONSOLECOLS   AS INTEGER : CONSOLECOLS = CONINFO.DWSIZE.X

'--------------------------------------------------------------------------------------------------
'                                                                       EDITOR BUFFER VARIABLES
'--------------------------------------------------------------------------------------------------

DIM SHARED BUFFERTEXT()  AS STRING  : BUFFERTEXT(0) = ""    ' THE COMPLETE TEXT IN ROWS
DIM SHARED BUFFERTOP     AS INTEGER : BUFFERTOP     = 0     ' FIRST VISIBLE ROW FOR SCROLLING
DIM SHARED BUFFERLEFT    AS INTEGER : BUFFERLEFT    = 0     ' FIRST VISIBLE COL FOR SCROLLING
DIM SHARED BUFFERROW     AS INTEGER : BUFFERROW     = 0     ' CURSOR ROW POSITION IN BUFFER
DIM SHARED BUFFERCOL     AS INTEGER : BUFFERCOL     = 0     ' CURSOR COL POSITION IN BUFFER

'--------------------------------------------------------------------------------------------------
'                                                                      EDITOR SCREEN DIMENSIONS
'--------------------------------------------------------------------------------------------------

DIM SHARED SCREENROWS    AS INTEGER : SCREENROWS    = HIWORD(WIDTH)
DIM SHARED SCREENCOLS    AS INTEGER : SCREENCOLS    = LOWORD(WIDTH)
DIM SHARED GUTTERCOLS    AS INTEGER : GUTTERCOLS    = GUTTERWIDTH
DIM SHARED VISIBLEROWS   AS INTEGER : VISIBLEROWS   = SCREENROWS - 2
DIM SHARED VISIBLECOLS   AS INTEGER : VISIBLECOLS   = SCREENCOLS - GUTTERCOLS - 1

'--------------------------------------------------------------------------------------------------
'                                                                    REVEAL CURSOR HORIZONTALLY
'--------------------------------------------------------------------------------------------------
SUB REVEALCURSORHORIZONTALLY()
    IF BUFFERCOL < BUFFERLEFT THEN
        IF BUFFERLEFT - BUFFERCOL > 1 THEN
            BUFFERLEFT = BUFFERCOL - (VISIBLECOLS \ 2)
        ELSE
            BUFFERLEFT = BUFFERCOL
        END IF
    END IF
    IF BUFFERCOL > BUFFERLEFT + VISIBLECOLS THEN BUFFERLEFT = BUFFERCOL - VISIBLECOLS
    IF BUFFERLEFT < 0 THEN BUFFERLEFT = 0
END SUB

'--------------------------------------------------------------------------------------------------
'                                                              MAXIMUM BUFFER TOP FOR SCROLLING
'--------------------------------------------------------------------------------------------------
FUNCTION MAXIMUMBUFFERTOP() AS INTEGER
    RETURN UBOUND(BUFFERTEXT)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         CLAMP BUFFER VIEWPORT
'--------------------------------------------------------------------------------------------------
SUB CLAMPBUFFERVIEWPORT()
    DIM MAXBUFFERTOP AS INTEGER = MAXIMUMBUFFERTOP()
    IF BUFFERTOP > MAXBUFFERTOP THEN BUFFERTOP = MAXBUFFERTOP
    IF BUFFERROW < BUFFERTOP THEN BUFFERTOP = BUFFERROW
    IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN _
        BUFFERTOP = BUFFERROW - VISIBLEROWS + 1
    IF BUFFERTOP < 0 THEN BUFFERTOP = 0
    IF BUFFERTOP > MAXBUFFERTOP THEN BUFFERTOP = MAXBUFFERTOP
    REVEALCURSORHORIZONTALLY()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                 EDITOR STATES
'--------------------------------------------------------------------------------------------------

DIM SHARED INSERTMODE    AS BOOLEAN : INSERTMODE    = TRUE
DIM SHARED TABSPACES     AS INTEGER : TABSPACES     = TABWIDTH
DIM SHARED FILEENCODING  AS STRING  : FILEENCODING  = "UTF-8"
DIM SHARED FILEPATH      AS STRING  : FILEPATH      = CURDIR ' USE CURRENT DIR IF NO FILEPATH GIVEN
DIM SHARED FILENAME      AS STRING  : FILENAME      = ""
DIM SHARED TARGETCOL     AS INTEGER : TARGETCOL     = 0     ' COLUMN THE CURSOR TRIES TO STICK TO

DIM SHARED FILECHANGED   AS BOOLEAN : FILECHANGED   = FALSE ' TRUE WHEN THERE ARE UNSAVED CHANGES

DIM SHARED BUFFERREADONLY AS BOOLEAN : BUFFERREADONLY = FALSE ' TRUE FOR NAVIGATION READONLY BUFFER

'--------------------------------------------------------------------------------------------------
'                                                                            EDIT HSTORY STATES
'--------------------------------------------------------------------------------------------------

TYPE EDITRECORDTYPE
    KIND              AS STRING                             ' IDENTIFIES HOW THIS EDIT IS APPLIED
    STARTROW          AS INTEGER                            ' STORES THE FIRST AFFECTED BUFFERROW
    STARTCOL          AS INTEGER                            ' STORES THE FIRST AFFECTED BUFFERCOL
    BEFORELINECOUNT   AS INTEGER                            ' STORES NUMBER OF ROWS FOR UNDO
    AFTERLINECOUNT    AS INTEGER                            ' STORES NUMBER OF ROWS FOR REDO
    BEFORELINES       AS STRING                             ' STORES ROWS BEFORE A MULTILINE EDIT
    AFTERLINES        AS STRING                             ' STORES ROWS AFTER A MULTILINE EDIT
    REMOVEDTEXT       AS STRING                             ' STORES REMOVED TEXT TO ADD IT BACK
    INSERTEDTEXT      AS STRING                             ' STORES INSERTED TEXT TO REMOVE IT
    BEFORECURSORROW   AS INTEGER                            ' STORES THE CURSOR ROW BEFORE UNDO
    BEFORECURSORCOL   AS INTEGER                            ' STORES THE CURSOR COL BEFORE UNDO
    BEFORETARGETCOL   AS INTEGER                            ' STORES THE HORIZONTAL CURSOR TARGET
    BEFOREBUFFERTOP   AS INTEGER                            ' STORES THE VERTICAL VIEWPORT POS
    BEFOREBUFFERLEFT  AS INTEGER                            ' STORES THE HORIZONTAL VIEWPORT POS
    BEFORESELECTING   AS BOOLEAN                            ' STORES THE SELECTION STATE FOR UNDO
    BEFORESELECTMODE  AS STRING                             ' STORES LIN OR BLK SELECTION MODE
    BEFORESELECTLINE  AS BOOLEAN                            ' STORES WHOLE-LINE SELECTION STATE
    BEFOREANCHORROW   AS INTEGER                            ' STORES THE SELECTION ANCHOR ROW
    BEFOREANCHORCOL   AS INTEGER                            ' STORES THE SELECTION ANCHOR COL
    BEFORESELECTTOP   AS INTEGER                            ' STORES BEFORE EDIT SELECTION TOP
    BEFORESELECTLEFT  AS INTEGER                            ' STORES BEFORE EDIT SELECTION LEFT
    BEFORESELECTBOTTOM AS INTEGER                           ' STORES BEFORE EDIT SELECTION BOTTOM
    BEFORESELECTRIGHT AS INTEGER                            ' STORES BEFORE EDIT SELECTION RIGHT
    AFTERCURSORROW    AS INTEGER                            ' STORES THE CURSOR ROW FOR REDO
    AFTERCURSORCOL    AS INTEGER                            ' STORES THE CURSOR COL FOR REDO
    AFTERTARGETCOL    AS INTEGER                            ' STORES THE HORIZONTAL CURSOR TARGET
    AFTERBUFFERTOP    AS INTEGER                            ' STORES THE VERTICAL VIEWPORT POS
    AFTERBUFFERLEFT   AS INTEGER                            ' STORES THE HORIZONTAL VIEWPORT POS
    AFTERSELECTING    AS BOOLEAN                            ' STORES THE SELECTION STATE FOR REDO
    AFTERSELECTMODE   AS STRING                             ' STORES LIN OR BLK SELECTION MODE
    AFTERSELECTLINE   AS BOOLEAN                            ' STORES WHOLE-LINE SELECTION STATE
    AFTERANCHORROW    AS INTEGER                            ' STORES THE SELECTION ANCHOR ROW
    AFTERANCHORCOL    AS INTEGER                            ' STORES THE SELECTION ANCHOR COL
    AFTERSELECTTOP    AS INTEGER                            ' STORES AFTER EDIT SELECTION TOP
    AFTERSELECTLEFT   AS INTEGER                            ' STORES AFTER EDIT SELECTION LEFT
    AFTERSELECTBOTTOM AS INTEGER                            ' STORES AFTER EDIT SELECTION BOTTOM
    AFTERSELECTRIGHT  AS INTEGER                            ' STORES AFTER EDIT SELECTION RIGHT
END TYPE

DIM SHARED EDITHISTORY()         AS EDITRECORDTYPE : REDIM EDITHISTORY(0) ' STORES THE EDIT RECORDS
DIM SHARED EDITHISTORYCOUNT      AS INTEGER                 ' COUNTS UNDO AND REDO RECORDS
DIM SHARED EDITHISTORYPOSITION   AS INTEGER                 ' POINTS AFTER THE LAST APPLIED RECORD
DIM SHARED SAVEDHISTORYPOSITION  AS INTEGER                 ' MARKS THE LAST SAVED HISTORY POSITION
DIM SHARED TYPINGTRANSACTIONOPEN AS BOOLEAN                 ' ALLOWS MORE TYPING TO SHARE A RECORD
DIM SHARED LASTTYPINGTIME        AS DOUBLE                  ' MEASURES THE PAUSE BETWEEN TYPED CHRS
DIM SHARED UNDOHANDLED           AS BOOLEAN                 ' DEBOUNCING CTRL+Z
DIM SHARED REDOHANDLED           AS BOOLEAN                 ' DEBOUNCING CTRL+Y
DIM SHARED EDITHISTORYLOADED     AS BOOLEAN = TRUE
DIM SHARED EDITHISTORYDIRTY      AS BOOLEAN = TRUE
DIM SHARED SERIALIZEDEDITHISTORY AS STRING
DIM SHARED SERIALIZEDEDITHISTORYCAPACITY AS INTEGER
DIM SHARED BUFFERTEXTDIRTY       AS BOOLEAN = TRUE

DIM SHARED EDITBEFOREBUFFER()    AS STRING : REDIM EDITBEFOREBUFFER(0) ' THE BUFFER WHILE CHANGING
DIM SHARED EDITBEFORESTARTROW    AS INTEGER                 ' THE FIRST ROW BEFORE THE EDIT
DIM SHARED EDITBEFORELINECOUNT   AS INTEGER                 ' THE NUMBER OF LINES BEFORE THE EDIT
DIM SHARED EDITAFTERLINECOUNT    AS INTEGER                 ' THE NUMBER OF LINES AFTER THE EDIT
DIM SHARED EDITBEFORECURSORROW   AS INTEGER                 ' THE CURSOR ROW BEFORE THE EDIT
DIM SHARED EDITBEFORECURSORCOL   AS INTEGER                 ' THE CURSOR COL BEFORE THE EDIT
DIM SHARED EDITBEFORETARGETCOL   AS INTEGER                 ' THE TARGET COL BEFORE THE EDIT
DIM SHARED EDITBEFOREBUFFERTOP   AS INTEGER                 ' THE VERTICAL VIEW BEFORE THE EDIT
DIM SHARED EDITBEFOREBUFFERLEFT  AS INTEGER                 ' THE HORIZONTAL VIEW BEFORE THE EDIT
DIM SHARED EDITBEFORESELECTING   AS BOOLEAN                 ' THE SELECTION STATE BEFORE THE EDIT
DIM SHARED EDITBEFORESELECTMODE  AS STRING                  ' LIN OR BLK MODE BEFORE THE EDIT
DIM SHARED EDITBEFORESELECTLINE  AS BOOLEAN                 ' WHOLE-LINE SELECTION BEFORE THE EDIT
DIM SHARED EDITBEFOREANCHORROW   AS INTEGER                 ' THE SEL ANCHOR ROW BEFORE THE EDIT
DIM SHARED EDITBEFOREANCHORCOL   AS INTEGER                 ' THE SEL ANCHOR COL BEFORE THE EDIT
DIM SHARED EDITBEFORESELECTTOP   AS INTEGER                 ' THE SELECTION TOP BEFORE THE EDIT
DIM SHARED EDITBEFORESELECTLEFT  AS INTEGER                 ' THE SELECTION LEFT BEFORE THE EDIT
DIM SHARED EDITBEFORESELECTBOTTOM AS INTEGER                ' THE SELECTION BOTTOM BEFORE THE EDIT
DIM SHARED EDITBEFORESELECTRIGHT AS INTEGER                 ' THE SELECTION RIGHT BEFORE THE EDIT

'--------------------------------------------------------------------------------------------------
'                                                                              SELECTION STATES
'--------------------------------------------------------------------------------------------------

DIM SHARED SELECTMODE    AS STRING  : SELECTMODE    = "LIN" ' "BLK" FOR BLOCK, "MUL" FOR MULTI

DIM SHARED SELECTTEXT()  AS STRING  : SELECTTEXT(0) = ""    ' THE SELECTED TEXT IN ROWS
DIM SHARED SELECTTOP     AS INTEGER : SELECTTOP     = 0     ' FIRST SELECTED ROW IN BUFFER
DIM SHARED SELECTLEFT    AS INTEGER : SELECTLEFT    = 0     ' FIRST SELECTED COL IN BUFFER
DIM SHARED SELECTBOTTOM  AS INTEGER : SELECTBOTTOM  = 0     ' LAST  SELECTED ROW IN BUFFER
DIM SHARED SELECTRIGHT   AS INTEGER : SELECTRIGHT   = 0     ' LAST  SELECTED COL IN BUFFER
DIM SHARED SELANCHORROW  AS INTEGER : SELANCHORROW  = 0     ' ROW WHERE THE SELECTION STARTED
DIM SHARED SELANCHORCOL  AS INTEGER : SELANCHORCOL  = 0     ' COL WHERE THE SELECTION STARTED

DIM SHARED SELECTING     AS BOOLEAN : SELECTING     = FALSE ' TRUE WHEN SHIFT OR SHIFT+ALT IS DOWN
DIM SHARED SELECTLINE    AS BOOLEAN : SELECTLINE    = FALSE ' TRUE WHEN TRIPPLE CLICK SELECTING
DIM SHARED SELECTCHANGED AS BOOLEAN : SELECTCHANGED = FALSE ' TRUE WHEN THE SELECTION WAS CHANGED

DIM SHARED SELECTCUT     AS BOOLEAN : SELECTCUT     = FALSE ' TRUE WHILE CTRL+X WAS HANDLED
DIM SHARED SELECTCOPIED  AS BOOLEAN : SELECTCOPIED  = FALSE ' TRUE WHILE CTRL+C WAS HANDLED
DIM SHARED SELECTPASTED  AS BOOLEAN : SELECTPASTED  = FALSE ' TRUE WHILE CTRL+V WAS HANDLED

TYPE MULTISELECTIONTYPE
    BUFFERROW AS INTEGER
    LEFTCOL AS INTEGER
    RIGHTCOL AS INTEGER
END TYPE

DIM SHARED MULTISELECTIONS() AS MULTISELECTIONTYPE : REDIM MULTISELECTIONS(0)
DIM SHARED MULTISELECTIONCOUNT AS INTEGER
DIM SHARED ACTIVEMULTISELECTION AS INTEGER = -1

DIM SHARED FINDMETHOD    AS STRING  : FINDMETHOD    = "PRT" ' "WRD" FOR COMPETE WORD MATCH
DIM SHARED REPLACEMETHOD AS STRING  : REPLACEMETHOD = "ALL" ' "ONE" FOR ONLY REPLACE ACTIVE MATCH
DIM SHARED REPLACEMODE   AS BOOLEAN : REPLACEMODE   = FALSE

DIM SHARED FINDCASESENSITIVE   AS BOOLEAN : FINDCASESENSITIVE = FALSE

DIM SHARED FINDREPLACEWORKFLOW AS BOOLEAN
DIM SHARED FINDRANGEACTIVE     AS BOOLEAN
DIM SHARED FINDRANGEMODE       AS STRING
DIM SHARED FINDRANGETOP        AS INTEGER
DIM SHARED FINDRANGELEFT       AS INTEGER
DIM SHARED FINDRANGEBOTTOM     AS INTEGER
DIM SHARED FINDRANGERIGHT      AS INTEGER
DIM SHARED FINDRANGELEFTS()    AS INTEGER : REDIM FINDRANGELEFTS(0)
DIM SHARED FINDRANGERIGHTS()   AS INTEGER : REDIM FINDRANGERIGHTS(0)

'--------------------------------------------------------------------------------------------------
'                                                                           MULTI BUFFER STATES
'--------------------------------------------------------------------------------------------------

TYPE BUFFERTYPE
    BUFFERID                            AS ULONGINT
    SERIALIZATIONVERSION                AS INTEGER
    TEXTROWS                            AS STRING
    TEXTROWCOUNT                        AS INTEGER
    FILEENCODING                        AS STRING
    FILEPATH                            AS STRING
    FILENAME                            AS STRING
    FILECHANGED                         AS BOOLEAN
    BUFFERREADONLY                      AS BOOLEAN
    IDENTIFIERCOMPLETIONENABLED         AS BOOLEAN
    INCLUDEIDENTIFIERCOLLECTIONPENDING  AS BOOLEAN
    SYNTAXSTYLES                        AS STRING
    SYNTAXSTYLECOUNT                    AS INTEGER
    CACHEDBRACKETPAIRS                  AS STRING
    CACHEDBRACKETPAIRCOUNT              AS INTEGER
    SYNTAXCACHEVALID                    AS BOOLEAN
    BUFFERTOP                           AS INTEGER
    BUFFERLEFT                          AS INTEGER
    BUFFERROW                           AS INTEGER
    BUFFERCOL                           AS INTEGER
    TARGETCOL                           AS INTEGER
    SELECTMODE                          AS STRING
    SELECTTEXT                          AS STRING
    SELECTTEXTCOUNT                     AS INTEGER
    SELECTTOP                           AS INTEGER
    SELECTLEFT                          AS INTEGER
    SELECTBOTTOM                        AS INTEGER
    SELECTRIGHT                         AS INTEGER
    SELANCHORROW                        AS INTEGER
    SELANCHORCOL                        AS INTEGER
    SELECTING                           AS BOOLEAN
    SELECTLINE                          AS BOOLEAN
    SELECTCHANGED                       AS BOOLEAN
    MULTISELECTIONS                     AS STRING
    MULTISELECTIONCOUNT                 AS INTEGER
    MULTISELECTIONCAPACITY              AS INTEGER
    ACTIVEMULTISELECTION                AS INTEGER
    FINDRANGEACTIVE                     AS BOOLEAN
    FINDRANGEMODE                       AS STRING
    FINDRANGETOP                        AS INTEGER
    FINDRANGELEFT                       AS INTEGER
    FINDRANGEBOTTOM                     AS INTEGER
    FINDRANGERIGHT                      AS INTEGER
    FINDRANGES                          AS STRING
    FINDRANGEROWCOUNT                   AS INTEGER
    EDITHISTORY                         AS STRING
    EDITHISTORYCOUNT                    AS INTEGER
    EDITHISTORYCAPACITY                 AS INTEGER
    EDITHISTORYPOSITION                 AS INTEGER
    SAVEDHISTORYPOSITION                AS INTEGER
    TYPINGTRANSACTIONOPEN               AS BOOLEAN
    LASTTYPINGTIME                      AS DOUBLE
    EDITBEFOREBUFFER                    AS STRING
    EDITBEFOREBUFFERCOUNT               AS INTEGER
    EDITBEFORESTARTROW                  AS INTEGER
    EDITBEFORELINECOUNT                 AS INTEGER
    EDITAFTERLINECOUNT                  AS INTEGER
    EDITBEFORECURSORROW                 AS INTEGER
    EDITBEFORECURSORCOL                 AS INTEGER
    EDITBEFORETARGETCOL                 AS INTEGER
    EDITBEFOREBUFFERTOP                 AS INTEGER
    EDITBEFOREBUFFERLEFT                AS INTEGER
    EDITBEFORESELECTING                 AS BOOLEAN
    EDITBEFORESELECTMODE                AS STRING
    EDITBEFORESELECTLINE                AS BOOLEAN
    EDITBEFOREANCHORROW                 AS INTEGER
    EDITBEFOREANCHORCOL                 AS INTEGER
    EDITBEFORESELECTTOP                 AS INTEGER
    EDITBEFORESELECTLEFT                AS INTEGER
    EDITBEFORESELECTBOTTOM              AS INTEGER
    EDITBEFORESELECTRIGHT               AS INTEGER
END TYPE

DIM SHARED OPENBUFFERS()                AS BUFFERTYPE : REDIM OPENBUFFERS(0)
DIM SHARED OPENBUFFERCOUNT              AS INTEGER
DIM SHARED ACTIVEBUFFERINDEX            AS INTEGER = -1
DIM SHARED NEXTBUFFERID                 AS ULONGINT = 1

'--------------------------------------------------------------------------------------------------
'                                                                  PROJECT NAVIGATION VARIABLES
'--------------------------------------------------------------------------------------------------

TYPE DEFINITIONRESULTTYPE
    FILEPATH AS STRING
    BUFFERROW AS INTEGER
    BUFFERCOL AS INTEGER
    DISPLAYTEXT AS STRING
END TYPE

TYPE MISSINGINCLUDETYPE
    INCLUDENAME AS STRING
    SOURCEDIRECTORY AS STRING
END TYPE

DIM SHARED PATHSEARCHDIRECTORIES() AS STRING : REDIM PATHSEARCHDIRECTORIES(0)
DIM SHARED PATHSEARCHDIRECTORYCOUNT AS INTEGER
DIM SHARED PATHSEARCHNEXTDIRECTORY AS INTEGER
DIM SHARED PATHSEARCHFALLBACKDIRECTORIES() AS STRING : REDIM PATHSEARCHFALLBACKDIRECTORIES(0)
DIM SHARED PATHSEARCHFALLBACKDIRECTORYCOUNT AS INTEGER
DIM SHARED PATHSEARCHWINDOWSDIRECTORY AS STRING
DIM SHARED PATHSEARCHCANCELLED AS BOOLEAN
DIM SHARED PATHSEARCHINITIALIZED AS BOOLEAN
DIM SHARED INCLUDECACHESTATUSITEM AS STRING
DIM SHARED INCLUDECACHEKEYS() AS STRING : REDIM INCLUDECACHEKEYS(0)
DIM SHARED INCLUDECACHEPATHS() AS STRING : REDIM INCLUDECACHEPATHS(0)
DIM SHARED INCLUDECACHECOUNT AS INTEGER

DIM SHARED FREEBASICCOMPILERLOCATIONATTEMPTED AS BOOLEAN
DIM SHARED FREEBASICCOMPILERPATH AS STRING
DIM SHARED LASTCOMPILEROUTPUT AS STRING
DIM SHARED COMPILERLOGBUFFERID AS ULONGINT

'--------------------------------------------------------------------------------------------------
'                                                                         SYNTAX RELATED STATES
'--------------------------------------------------------------------------------------------------

TYPE BRACKETPAIRTYPE
    OPENROW  AS INTEGER
    OPENCOL  AS INTEGER
    CLOSEROW AS INTEGER
    CLOSECOL AS INTEGER
END TYPE

DIM SHARED IDENTIFIERCOMPLETIONENABLED AS BOOLEAN
DIM SHARED IDENTIFIERCOMPLETIONACTIVE AS BOOLEAN
DIM SHARED IDENTIFIERCOMPLETIONDISMISSEDROW AS INTEGER = -1
DIM SHARED IDENTIFIERCOMPLETIONDISMISSEDCOL AS INTEGER = -1
DIM SHARED IDENTIFIERCOMPLETIONDISMISSEDBUFFERID AS ULONGINT
DIM SHARED COMPLETIONCOMMANDHANDLED AS BOOLEAN
DIM SHARED DISCARDCURRENTINPUTKEY AS BOOLEAN
DIM SHARED IDENTIFIERDECLARATIONEDITROW AS INTEGER = -1
DIM SHARED IDENTIFIERDECLARATIONEDITBUFFERID AS ULONGINT
DIM SHARED BRACKETCACHEVALID AS BOOLEAN
DIM SHARED BRACKETCACHEBUFFERID AS ULONGINT
DIM SHARED SYNTAXCACHEENABLED AS BOOLEAN
DIM SHARED SYNTAXROWREFRESHPENDING AS BOOLEAN
DIM SHARED SYNTAXROWREFRESHROW AS INTEGER = -1
DIM SHARED DECLAREDTYPENAMES AS STRING
DIM SHARED KNOWNIDENTIFIERS() AS STRING : REDIM KNOWNIDENTIFIERS(255)
DIM SHARED KNOWNIDENTIFIERKEYS() AS STRING : REDIM KNOWNIDENTIFIERKEYS(255)
DIM SHARED KNOWNIDENTIFIERSLOTS() AS INTEGER : REDIM KNOWNIDENTIFIERSLOTS(32767)
DIM SHARED KNOWNIDENTIFIERCOUNT AS INTEGER
DIM SHARED KNOWNIDENTIFIERCAPACITY AS INTEGER = 256
DIM SHARED KNOWNIDENTIFIERSBUFFERID AS ULONGINT
DIM SHARED KNOWNIDENTIFIERSINITIALIZED AS BOOLEAN
DIM SHARED KNOWNIDENTIFIERSLASTDECLARATIONROW AS INTEGER = -2
DIM SHARED INCLUDEDTYPENAMES AS STRING : INCLUDEDTYPENAMES = "|"
DIM SHARED INCLUDEDTYPENAMEKEYS() AS STRING : REDIM INCLUDEDTYPENAMEKEYS(255)
DIM SHARED INCLUDEDTYPENAMESLOTS() AS INTEGER : REDIM INCLUDEDTYPENAMESLOTS(1023)
DIM SHARED INCLUDEDTYPENAMECOUNT AS INTEGER
DIM SHARED INCLUDEDTYPENAMECAPACITY AS INTEGER = 256
DIM SHARED INCLUDEDIDENTIFIERS() AS STRING : REDIM INCLUDEDIDENTIFIERS(255)
DIM SHARED INCLUDEDIDENTIFIERKEYS() AS STRING : REDIM INCLUDEDIDENTIFIERKEYS(255)
DIM SHARED INCLUDEDIDENTIFIERSLOTS() AS INTEGER : REDIM INCLUDEDIDENTIFIERSLOTS(1023)
DIM SHARED INCLUDEDIDENTIFIERCOUNT AS INTEGER
DIM SHARED INCLUDEDIDENTIFIERCAPACITY AS INTEGER = 256
DIM SHARED IDENTIFIERCACHEFILEINDEXED AS BOOLEAN
DIM SHARED IDENTIFIERCACHESECTIONSIGNATURES() AS STRING : REDIM IDENTIFIERCACHESECTIONSIGNATURES(15)
DIM SHARED IDENTIFIERCACHESECTIONRECORDS() AS STRING : REDIM IDENTIFIERCACHESECTIONRECORDS(15)
DIM SHARED IDENTIFIERCACHESECTIONCOUNT AS INTEGER
DIM SHARED IDENTIFIERCACHESECTIONCAPACITY AS INTEGER = 16
DIM SHARED ACTIVEIDENTIFIERCACHESIGNATURE AS STRING
DIM SHARED SUSPENDEDIDENTIFIERCACHESIGNATURE AS STRING
DIM SHARED SUSPENDEDINCLUDEDTYPENAMES AS STRING
DIM SHARED SUSPENDEDINCLUDEDIDENTIFIERCOUNT AS INTEGER
DIM SHARED SUSPENDEDINCLUDEDTYPENAMECOUNT AS INTEGER
DIM SHARED SUSPENDEDINCLUDEDVARIABLETYPECOUNT AS INTEGER
DIM SHARED SUSPENDEDINCLUDEDTYPEMEMBERCOUNT AS INTEGER
DIM SHARED KNOWNIDENTIFIERINCLUDEPATHKEYS() AS STRING : REDIM KNOWNIDENTIFIERINCLUDEPATHKEYS(63)
DIM SHARED KNOWNIDENTIFIERINCLUDEPATHSLOTS() AS INTEGER : REDIM KNOWNIDENTIFIERINCLUDEPATHSLOTS(255)
DIM SHARED KNOWNIDENTIFIERINCLUDEPATHCOUNT AS INTEGER
DIM SHARED KNOWNIDENTIFIERINCLUDEPATHCAPACITY AS INTEGER = 64
DIM SHARED KNOWNIDENTIFIERFAILEDINCLUDEKEYS() AS STRING : REDIM KNOWNIDENTIFIERFAILEDINCLUDEKEYS(63)
DIM SHARED KNOWNIDENTIFIERFAILEDINCLUDESLOTS() AS INTEGER : REDIM KNOWNIDENTIFIERFAILEDINCLUDESLOTS(255)
DIM SHARED KNOWNIDENTIFIERFAILEDINCLUDECOUNT AS INTEGER
DIM SHARED KNOWNIDENTIFIERFAILEDINCLUDECAPACITY AS INTEGER = 64
DIM SHARED INCLUDEIDENTIFIERCOLLECTIONPENDING AS BOOLEAN
DIM SHARED ACTIVEVARIABLEIDENTIFIERS() AS STRING : REDIM ACTIVEVARIABLEIDENTIFIERS(63)
DIM SHARED ACTIVEVARIABLETYPES() AS STRING : REDIM ACTIVEVARIABLETYPES(63)
DIM SHARED ACTIVEVARIABLETYPECOUNT AS INTEGER
DIM SHARED INCLUDEDVARIABLEIDENTIFIERS() AS STRING : REDIM INCLUDEDVARIABLEIDENTIFIERS(63)
DIM SHARED INCLUDEDVARIABLETYPES() AS STRING : REDIM INCLUDEDVARIABLETYPES(63)
DIM SHARED INCLUDEDVARIABLETYPECOUNT AS INTEGER
DIM SHARED ACTIVETYPEMEMBEROWNERS() AS STRING : REDIM ACTIVETYPEMEMBEROWNERS(127)
DIM SHARED ACTIVETYPEMEMBERNAMES() AS STRING : REDIM ACTIVETYPEMEMBERNAMES(127)
DIM SHARED ACTIVETYPEMEMBERCOUNT AS INTEGER
DIM SHARED INCLUDEDTYPEMEMBEROWNERS() AS STRING : REDIM INCLUDEDTYPEMEMBEROWNERS(127)
DIM SHARED INCLUDEDTYPEMEMBERNAMES() AS STRING : REDIM INCLUDEDTYPEMEMBERNAMES(127)
DIM SHARED INCLUDEDTYPEMEMBERCOUNT AS INTEGER
DIM SHARED INCLUDEDTYPEMEMBERKEYS() AS STRING : REDIM INCLUDEDTYPEMEMBERKEYS(127)
DIM SHARED INCLUDEDTYPEMEMBERSLOTS() AS INTEGER : REDIM INCLUDEDTYPEMEMBERSLOTS(511)
DIM SHARED INCLUDEDTYPEMEMBERCAPACITY AS INTEGER = 128
DIM SHARED SYNTAXSTYLEROWS() AS STRING : REDIM SYNTAXSTYLEROWS(0)
DIM SHARED BRACKETPAIRS() AS BRACKETPAIRTYPE : REDIM BRACKETPAIRS(0)
DIM SHARED BRACKETPAIRCOUNT AS INTEGER
DIM SHARED IDENTIFIERCACHESYNCPENDING AS BOOLEAN
DIM SHARED SYNTAXCACHESTATECHANGED AS BOOLEAN = TRUE
DIM SHARED REPLACEPREVIEWSYNTAXACTIVE AS BOOLEAN
DIM SHARED ACTIVEBRACKETOPENROW AS INTEGER = -1
DIM SHARED ACTIVEBRACKETOPENCOL AS INTEGER = -1
DIM SHARED ACTIVEBRACKETCLOSEROW AS INTEGER = -1
DIM SHARED ACTIVEBRACKETCLOSECOL AS INTEGER = -1
DIM SHARED ACTIVEBRACKETCACHEROW AS INTEGER = -2
DIM SHARED ACTIVEBRACKETCACHECOL AS INTEGER = -2

CONST BUILTINTYPENAMES = _
    "|ANY|BOOLEAN|BYTE|DOUBLE|DWORD|INTEGER|LONG|LONGINT|SHORT|SINGLE|STRING|" & _
    "UBYTE|UINTEGER|UINT|ULONG|ULONGINT|USHORT|WSTRING|ZSTRING|"
CONST NATIVEIDENTIFIERNAMES = _
    "|ABS|ASC|ATN|CDBL|CHR|CINT|CLNG|CLNGINT|COMMAND|COS|CSHORT|CSIGN|CSNG|" & _
    "CUBYTE|CUINT|CULNG|CULNGINT|CUSHORT|DATE|DIR|ENVIRON|EOF|EXP|FIX|FORMAT|" & _
    "HEX|HIWORD|IIF|INKEY|INSTR|INSTRREV|INT|LBOUND|LCASE|LEFT|LEN|LOG|LOWORD|" & _
    "LTRIM|MID|MULTIKEY|OCT|PEEK|POS|RIGHT|RND|RTRIM|SCREEN|SGN|SIN|" & _
    "SPACE|SQR|STR|STRING|TAN|TIMER|TRIM|TYPE|UBOUND|UCASE|VAL|VALINT|VALLNG|" & _
    "VALULNG|WIDTH|"
CONST PREPROCESSORNAMES = _
    "|ASSERT|DEFINE|ELSE|ELSEIF|ENDIF|ENDMACRO|ERROR|IF|IFDEF|IFNDEF|INCLUDE|" & _
    "INCLIB|LANG|LIBPATH|LINE|MACRO|PRAGMA|UNDEF|WARNING|"
CONST KEYWORDNAMES = _
    "|ALIAS|AND|ANDALSO|AS|BYREF|BYVAL|CASE|CONST|CONTINUE|DECLARE|DIM|DO|ELSE|" & _
    "ELSEIF|END|ENUM|EQV|EXIT|EXPORT|EXTERN|FOR|FUNCTION|IF|IMP|IS|LIB|" & _
    "LOOP|MOD|NEXT|NOT|NULL|OR|ORELSE|PRINT|PRIVATE|PTR|PUBLIC|REDIM|RETURN|SELECT|" & _
    "SHARED|SHL|SHR|STATIC|STEP|SUB|THEN|TO|TYPE|USING|WEND|WHILE|WITH|XOR|"

'--------------------------------------------------------------------------------------------------
'                                                                                  MOUSE STATES
'--------------------------------------------------------------------------------------------------

DIM SHARED MOUSEX        AS INTEGER : MOUSEX        = 0     ' THE SCREEN COL OF THE MOUSE CURSOR
DIM SHARED MOUSEY        AS INTEGER : MOUSEY        = 0     ' THE SCREEN ROW OF THE MOUSE CURSOR
DIM SHARED MOUSELEFT     AS INTEGER : MOUSELEFT     = 0     ' LEFT MOUSE BUTTON PRESSED
DIM SHARED MOUSERIGHT    AS INTEGER : MOUSERIGHT    = 0     ' RIGHT MOUSE BUTTON PRESSED
DIM SHARED MOUSEMIDDLE   AS INTEGER : MOUSEMIDDLE   = 0     ' MIDDLE MOUSE BUTTON PRESSED
DIM SHARED MOUSEWHLUP    AS INTEGER : MOUSEWHLUP    = 0     ' MOUSE WHEEL SCROLLED UP
DIM SHARED MOUSEWHLDOWN  AS INTEGER : MOUSEWHLDOWN  = 0     ' MOUSE WHEEL SCROLLED DOWN
DIM SHARED MOUSEWHLMOVED AS BOOLEAN : MOUSEWHLMOVED = FALSE ' TRUE WHEN WHEEL SCROLLED UP OR DOWN
DIM SHARED MOUSEDRAGGING AS BOOLEAN : MOUSEDRAGGING = FALSE ' TRUE WHILE DRAGGING A SELECTION
DIM SHARED MOUSECHANGED  AS BOOLEAN : MOUSECHANGED  = TRUE  ' IF TRUE UPDATE MOUSE IN STATUS BAR

DIM SHARED MOUSECLICKS   AS INTEGER : MOUSECLICKS   = 0     ' CONSECUTIVE CLICKS AT SAME POSITION
DIM SHARED LASTCLICKX    AS INTEGER : LASTCLICKX    = -1
DIM SHARED LASTCLICKY    AS INTEGER : LASTCLICKY    = -1
DIM SHARED LASTCLICKTIME AS DWORD   : LASTCLICKTIME = 0

DIM SHARED SHOWMOUSESTATUS AS BOOLEAN : SHOWMOUSESTATUS = FALSE ' TRUE FOR DEBUG PURPOSES

DIM SHARED MOUSEDRAGANCHORCOL AS INTEGER                    ' STORES VIRTUAL BLOCK ANCHOR FOR MOUSE

DIM SHARED MOUSECTRLWHLMOVED AS BOOLEAN : MOUSECTRLWHLMOVED = FALSE ' FOR CONSOLE FONT ZOOMING

'--------------------------------------------------------------------------------------------------
'                                                                                     SCROLLBAR
'--------------------------------------------------------------------------------------------------

DIM SHARED SCROLLDRAGGING AS BOOLEAN : SCROLLDRAGGING = FALSE ' TRUE WHILE DRAGGING SCROLLBAR
DIM SHARED SCROLLGRABROW  AS INTEGER : SCROLLGRABROW  = 0     ' ROW OFFSET GRABBED WITHIN INDICATOR

'--------------------------------------------------------------------------------------------------
'                                                                                     SCROLLBOX
'--------------------------------------------------------------------------------------------------
DIM SHARED SCROLLBOXCONDITION AS BOOLEAN = FALSE
DIM SHARED SCROLLBOXENTITIES() AS STRING : SCROLLBOXENTITIES(0) = ""
DIM SHARED SCROLLBOXRESULT AS STRING : SCROLLBOXRESULT = ""

'==================================================================================================
'                                                           TYPE, SUB AND FUNCTION DECLARATIONS
'==================================================================================================

'--------------------------------------------------------------------------------------------------
'                                                                APPEND SERIALIZED STRING FIELD
'--------------------------------------------------------------------------------------------------
SUB APPENDSERIALIZEDFIELD(BYREF SERIALIZEDTEXT AS STRING, BYVAL VALUE AS STRING)
    SERIALIZEDTEXT &= LTRIM(STR(LEN(VALUE))) & ":" & VALUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               APPEND SERIALIZED INTEGER FIELD
'--------------------------------------------------------------------------------------------------
SUB APPENDSERIALIZEDINTEGER(BYREF SERIALIZEDTEXT AS STRING, BYVAL VALUE AS INTEGER)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT, LTRIM(STR(VALUE)))
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  READ SERIALIZED STRING FIELD
'--------------------------------------------------------------------------------------------------
FUNCTION READSERIALIZEDFIELD(BYVAL SERIALIZEDTEXT AS STRING, BYREF POSITION AS INTEGER, _
                        BYREF VALUE AS STRING) AS BOOLEAN
    IF POSITION < 1 OR POSITION > LEN(SERIALIZEDTEXT) THEN RETURN FALSE
    DIM SEPARATOR AS INTEGER = INSTR(POSITION, SERIALIZEDTEXT, ":")
    IF SEPARATOR = 0 OR SEPARATOR = POSITION THEN RETURN FALSE
    DIM LENGTHTEXT AS STRING = MID(SERIALIZEDTEXT, POSITION, SEPARATOR - POSITION)
    FOR INDEX AS INTEGER = 1 TO LEN(LENGTHTEXT)
        IF MID(LENGTHTEXT, INDEX, 1) < "0" OR _
           MID(LENGTHTEXT, INDEX, 1) > "9" THEN RETURN FALSE
    NEXT INDEX
    IF LEN(LENGTHTEXT) > 1 AND LEFT(LENGTHTEXT, 1) = "0" THEN RETURN FALSE
    DIM REMAININGTEXT AS STRING = LTRIM(STR(LEN(SERIALIZEDTEXT) - SEPARATOR))
    IF LEN(LENGTHTEXT) > LEN(REMAININGTEXT) THEN RETURN FALSE
    IF LEN(LENGTHTEXT) = LEN(REMAININGTEXT) AND _
        LENGTHTEXT > REMAININGTEXT THEN RETURN FALSE
    DIM FIELDLENGTH AS INTEGER = CLNGINT(LENGTHTEXT)
    VALUE = MID(SERIALIZEDTEXT, SEPARATOR + 1, FIELDLENGTH)
    POSITION = SEPARATOR + FIELDLENGTH + 1
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 READ SERIALIZED INTEGER FIELD
'--------------------------------------------------------------------------------------------------
FUNCTION READSERIALIZEDINTEGER(BYVAL SERIALIZEDTEXT AS STRING, BYREF POSITION AS INTEGER, _
                               BYREF VALUE AS INTEGER) AS BOOLEAN
    DIM FIELDTEXT AS STRING
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT, POSITION, FIELDTEXT) THEN RETURN FALSE
    IF FIELDTEXT = "" THEN RETURN FALSE
    DIM DIGITSTART AS INTEGER = 1
    IF LEFT(FIELDTEXT, 1) = "-" THEN
        IF LEN(FIELDTEXT) = 1 THEN RETURN FALSE
        DIGITSTART = 2
    END IF
    FOR INDEX AS INTEGER = DIGITSTART TO LEN(FIELDTEXT)
        IF MID(FIELDTEXT, INDEX, 1) < "0" OR _
           MID(FIELDTEXT, INDEX, 1) > "9" THEN RETURN FALSE
    NEXT INDEX
    DIM DIGITS AS STRING = MID(FIELDTEXT, DIGITSTART)
    IF LEN(DIGITS) > 1 AND LEFT(DIGITS, 1) = "0" THEN RETURN FALSE
    DIM LIMITTEXT AS STRING
    IF DIGITSTART = 2 THEN
        LIMITTEXT = "9223372036854775808"
    ELSE
        LIMITTEXT = "9223372036854775807"
    END IF
    IF LEN(DIGITS) > LEN(LIMITTEXT) THEN RETURN FALSE
    IF LEN(DIGITS) = LEN(LIMITTEXT) AND DIGITS > LIMITTEXT THEN RETURN FALSE
    VALUE = CLNGINT(FIELDTEXT)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        SERIALIZE STRING ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION SERIALIZESTRINGARRAY(TEXT() AS STRING) AS STRING
    DIM TOTALLENGTH AS INTEGER
    FOR INDEX AS INTEGER = 0 TO UBOUND(TEXT)
        DIM PREFIX AS STRING = LTRIM(STR(LEN(TEXT(INDEX)))) & ":"
        TOTALLENGTH += LEN(PREFIX) + LEN(TEXT(INDEX))
    NEXT INDEX
    DIM RESULT AS STRING = SPACE(TOTALLENGTH)
    DIM POSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO UBOUND(TEXT)
        DIM PREFIX AS STRING = LTRIM(STR(LEN(TEXT(INDEX)))) & ":"
        MID(RESULT, POSITION, LEN(PREFIX)) = PREFIX
        POSITION += LEN(PREFIX)
        MID(RESULT, POSITION, LEN(TEXT(INDEX))) = TEXT(INDEX)
        POSITION += LEN(TEXT(INDEX))
    NEXT INDEX
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      DESERIALIZE STRING ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION DESERIALIZESTRINGARRAY(BYVAL SERIALIZEDTEXT AS STRING, BYVAL ITEMCOUNT AS INTEGER, _
                                RESULT() AS STRING) AS BOOLEAN
    IF ITEMCOUNT < 1 THEN RETURN FALSE
    REDIM RESULT(ITEMCOUNT - 1)
    DIM POSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO ITEMCOUNT - 1
        IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT, POSITION, RESULT(INDEX)) THEN RETURN FALSE
    NEXT INDEX
    RETURN POSITION = LEN(SERIALIZEDTEXT) + 1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                               SERIALIZE MULTI-SELECTION ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION SERIALIZEMULTISELECTIONARRAY(MATCHES() AS MULTISELECTIONTYPE) AS STRING
    DIM RESULT AS STRING
    FOR INDEX AS INTEGER = 0 TO UBOUND(MATCHES)
        APPENDSERIALIZEDINTEGER(RESULT, MATCHES(INDEX).BUFFERROW)
        APPENDSERIALIZEDINTEGER(RESULT, MATCHES(INDEX).LEFTCOL)
        APPENDSERIALIZEDINTEGER(RESULT, MATCHES(INDEX).RIGHTCOL)
    NEXT INDEX
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             DESERIALIZE MULTI-SELECTION ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION DESERIALIZEMULTISELECTIONARRAY(BYVAL SERIALIZEDTEXT AS STRING, _
                                        BYVAL ITEMCOUNT AS INTEGER, _
                                        RESULT() AS MULTISELECTIONTYPE) AS BOOLEAN
    IF ITEMCOUNT < 1 THEN RETURN FALSE
    REDIM RESULT(ITEMCOUNT - 1)
    DIM POSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO ITEMCOUNT - 1
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, _
                                     RESULT(INDEX).BUFFERROW) THEN RETURN FALSE
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, _
                                     RESULT(INDEX).LEFTCOL) THEN RETURN FALSE
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, _
                                     RESULT(INDEX).RIGHTCOL) THEN RETURN FALSE
    NEXT INDEX
    RETURN POSITION = LEN(SERIALIZEDTEXT) + 1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  SERIALIZE BRACKET PAIR ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION SERIALIZEBRACKETPAIRARRAY(PAIRS() AS BRACKETPAIRTYPE, _
                                   BYVAL ITEMCOUNT AS INTEGER) AS STRING
    DIM RESULT AS STRING
    FOR INDEX AS INTEGER = 0 TO ITEMCOUNT - 1
        APPENDSERIALIZEDINTEGER(RESULT, PAIRS(INDEX).OPENROW)
        APPENDSERIALIZEDINTEGER(RESULT, PAIRS(INDEX).OPENCOL)
        APPENDSERIALIZEDINTEGER(RESULT, PAIRS(INDEX).CLOSEROW)
        APPENDSERIALIZEDINTEGER(RESULT, PAIRS(INDEX).CLOSECOL)
    NEXT INDEX
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                DESERIALIZE BRACKET PAIR ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION DESERIALIZEBRACKETPAIRARRAY(BYVAL SERIALIZEDTEXT AS STRING, _
                                     BYVAL ITEMCOUNT AS INTEGER, _
                                     RESULT() AS BRACKETPAIRTYPE) AS BOOLEAN
    IF ITEMCOUNT < 0 THEN RETURN FALSE
    IF ITEMCOUNT = 0 THEN
        REDIM RESULT(0)
        RETURN SERIALIZEDTEXT = ""
    END IF
    REDIM RESULT(ITEMCOUNT - 1)
    DIM POSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO ITEMCOUNT - 1
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, _
                                     RESULT(INDEX).OPENROW) THEN RETURN FALSE
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, _
                                     RESULT(INDEX).OPENCOL) THEN RETURN FALSE
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, _
                                     RESULT(INDEX).CLOSEROW) THEN RETURN FALSE
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, _
                                     RESULT(INDEX).CLOSECOL) THEN RETURN FALSE
    NEXT INDEX
    RETURN POSITION = LEN(SERIALIZEDTEXT) + 1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   SERIALIZE FIND RANGE ARRAYS
'--------------------------------------------------------------------------------------------------
FUNCTION SERIALIZEFINDRANGEARRAYS(LEFTS() AS INTEGER, RIGHTS() AS INTEGER, _
                                  BYREF RESULT AS STRING) AS BOOLEAN
    IF UBOUND(LEFTS) <> UBOUND(RIGHTS) THEN RETURN FALSE
    RESULT = ""
    FOR INDEX AS INTEGER = 0 TO UBOUND(LEFTS)
        APPENDSERIALIZEDINTEGER(RESULT, LEFTS(INDEX))
        APPENDSERIALIZEDINTEGER(RESULT, RIGHTS(INDEX))
    NEXT INDEX
    RETURN TRUE
END FUNCTION
'--------------------------------------------------------------------------------------------------
'                                                                 DESERIALIZE FIND RANGE ARRAYS
'--------------------------------------------------------------------------------------------------
FUNCTION DESERIALIZEFINDRANGEARRAYS(BYVAL SERIALIZEDTEXT AS STRING, BYVAL ITEMCOUNT AS INTEGER, _
                                    LEFTS() AS INTEGER, RIGHTS() AS INTEGER) AS BOOLEAN
    IF ITEMCOUNT < 1 THEN RETURN FALSE
    REDIM LEFTS(ITEMCOUNT - 1)
    REDIM RIGHTS(ITEMCOUNT - 1)
    DIM POSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO ITEMCOUNT - 1
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, LEFTS(INDEX)) THEN RETURN FALSE
        IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RIGHTS(INDEX)) THEN RETURN FALSE
    NEXT INDEX
    RETURN POSITION = LEN(SERIALIZEDTEXT) + 1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    APPEND EDIT HISTORY RECORD
'--------------------------------------------------------------------------------------------------
SUB APPENDEDITRECORD(BYREF SERIALIZEDTEXT AS STRING, BYREF RECORD AS EDITRECORDTYPE)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT,   RECORD.KIND)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.STARTROW)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.STARTCOL)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT,   RECORD.REMOVEDTEXT)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT,   RECORD.INSERTEDTEXT)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT,   RECORD.BEFORELINES)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT,   RECORD.AFTERLINES)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORELINECOUNT)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERLINECOUNT)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORECURSORROW)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORECURSORCOL)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORETARGETCOL)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFOREBUFFERTOP)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFOREBUFFERLEFT)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERCURSORROW)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERCURSORCOL)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERTARGETCOL)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERBUFFERTOP)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERBUFFERLEFT)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORESELECTING)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT,   RECORD.BEFORESELECTMODE)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORESELECTLINE)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFOREANCHORROW)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFOREANCHORCOL)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORESELECTTOP)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORESELECTLEFT)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORESELECTBOTTOM)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.BEFORESELECTRIGHT)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERSELECTING)
    APPENDSERIALIZEDFIELD(SERIALIZEDTEXT,   RECORD.AFTERSELECTMODE)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERSELECTLINE)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERANCHORROW)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERANCHORCOL)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERSELECTTOP)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERSELECTLEFT)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERSELECTBOTTOM)
    APPENDSERIALIZEDINTEGER(SERIALIZEDTEXT, RECORD.AFTERSELECTRIGHT)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      READ EDIT HISTORY RECORD
'--------------------------------------------------------------------------------------------------
FUNCTION READEDITRECORD(BYVAL SERIALIZEDTEXT AS STRING, BYREF POSITION AS INTEGER, _
                        BYREF RECORD AS EDITRECORDTYPE) AS BOOLEAN
    DIM INTEGERVALUE AS INTEGER
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT,   POSITION, RECORD.KIND) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.STARTROW) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.STARTCOL) THEN RETURN FALSE
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT,   POSITION, RECORD.REMOVEDTEXT) THEN RETURN FALSE
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT,   POSITION, RECORD.INSERTEDTEXT) THEN RETURN FALSE
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT,   POSITION, RECORD.BEFORELINES) THEN RETURN FALSE
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT,   POSITION, RECORD.AFTERLINES) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORELINECOUNT) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERLINECOUNT) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORECURSORROW) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORECURSORCOL) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORETARGETCOL) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFOREBUFFERTOP) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFOREBUFFERLEFT) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERCURSORROW) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERCURSORCOL) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERTARGETCOL) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERBUFFERTOP) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERBUFFERLEFT) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, INTEGERVALUE) THEN RETURN FALSE
    IF INTEGERVALUE <> 0 AND INTEGERVALUE <> -1 THEN RETURN FALSE
    RECORD.BEFORESELECTING = (INTEGERVALUE <> 0)
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT,   POSITION, RECORD.BEFORESELECTMODE) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, INTEGERVALUE) THEN RETURN FALSE
    IF INTEGERVALUE <> 0 AND INTEGERVALUE <> -1 THEN RETURN FALSE
    RECORD.BEFORESELECTLINE = (INTEGERVALUE <> 0)
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFOREANCHORROW) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFOREANCHORCOL) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORESELECTTOP) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORESELECTLEFT) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORESELECTBOTTOM) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.BEFORESELECTRIGHT) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, INTEGERVALUE) THEN RETURN FALSE
    IF INTEGERVALUE <> 0 AND INTEGERVALUE <> -1 THEN RETURN FALSE
    RECORD.AFTERSELECTING = (INTEGERVALUE <> 0)
    IF NOT READSERIALIZEDFIELD(SERIALIZEDTEXT,   POSITION, RECORD.AFTERSELECTMODE) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, INTEGERVALUE) THEN RETURN FALSE
    IF INTEGERVALUE <> 0 AND INTEGERVALUE <> -1 THEN RETURN FALSE
    RECORD.AFTERSELECTLINE = (INTEGERVALUE <> 0)
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERANCHORROW) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERANCHORCOL) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERSELECTTOP) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERSELECTLEFT) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERSELECTBOTTOM) THEN RETURN FALSE
    IF NOT READSERIALIZEDINTEGER(SERIALIZEDTEXT, POSITION, RECORD.AFTERSELECTRIGHT) THEN RETURN FALSE
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  SERIALIZE EDIT HISTORY ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION SERIALIZEEDITHISTORYARRAY(HISTORY() AS EDITRECORDTYPE) AS STRING
    DIM RECORDS() AS STRING : REDIM RECORDS(UBOUND(HISTORY))
    DIM TOTALLENGTH AS INTEGER
    FOR INDEX AS INTEGER = 0 TO UBOUND(HISTORY)
        APPENDEDITRECORD(RECORDS(INDEX), HISTORY(INDEX))
        TOTALLENGTH += LEN(RECORDS(INDEX))
    NEXT INDEX
    DIM RESULT AS STRING = SPACE(TOTALLENGTH)
    DIM POSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO UBOUND(RECORDS)
        MID(RESULT, POSITION, LEN(RECORDS(INDEX))) = RECORDS(INDEX)
        POSITION += LEN(RECORDS(INDEX))
    NEXT INDEX
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                DESERIALIZE EDIT HISTORY ARRAY
'--------------------------------------------------------------------------------------------------
FUNCTION DESERIALIZEEDITHISTORYARRAY(BYVAL SERIALIZEDTEXT AS STRING, _
                                     BYVAL ITEMCOUNT AS INTEGER, _
                                     RESULT() AS EDITRECORDTYPE) AS BOOLEAN
    IF ITEMCOUNT < 1 THEN RETURN FALSE
    REDIM RESULT(ITEMCOUNT - 1)
    DIM POSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO ITEMCOUNT - 1
        IF NOT READEDITRECORD(SERIALIZEDTEXT, POSITION, RESULT(INDEX)) THEN RETURN FALSE
    NEXT INDEX
    RETURN POSITION = LEN(SERIALIZEDTEXT) + 1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    LOAD DEFERRED EDIT HISTORY
'--------------------------------------------------------------------------------------------------
FUNCTION ENSUREEDITHISTORYLOADED() AS BOOLEAN
    IF EDITHISTORYLOADED THEN RETURN TRUE
    DIM NEWEDITHISTORY() AS EDITRECORDTYPE
    IF NOT DESERIALIZEEDITHISTORYARRAY(SERIALIZEDEDITHISTORY, _
                                       SERIALIZEDEDITHISTORYCAPACITY, _
                                       NEWEDITHISTORY()) THEN RETURN FALSE
    REDIM EDITHISTORY(UBOUND(NEWEDITHISTORY))
    FOR INDEX AS INTEGER = 0 TO UBOUND(EDITHISTORY)
        EDITHISTORY(INDEX) = NEWEDITHISTORY(INDEX)
    NEXT INDEX
    EDITHISTORYLOADED = TRUE
    SERIALIZEDEDITHISTORY = ""
    SERIALIZEDEDITHISTORYCAPACITY = 0
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   CAPTURE ACTIVE BUFFER STATE
'--------------------------------------------------------------------------------------------------
FUNCTION CAPTUREBUFFERSTATE(BYREF STATE AS BUFFERTYPE) AS BOOLEAN
    DIM INITIALCAPTURE AS BOOLEAN = (STATE.SERIALIZATIONVERSION <> 1)
    DIM SERIALIZEDRANGES AS STRING
    IF NOT SERIALIZEFINDRANGEARRAYS(FINDRANGELEFTS(), FINDRANGERIGHTS(), _
                                    SERIALIZEDRANGES) THEN RETURN FALSE
    STATE.SERIALIZATIONVERSION   = 1
    IF INITIALCAPTURE OR BUFFERTEXTDIRTY THEN
        STATE.TEXTROWS = SERIALIZESTRINGARRAY(BUFFERTEXT())
        BUFFERTEXTDIRTY = FALSE
    END IF
    STATE.TEXTROWCOUNT           = UBOUND(BUFFERTEXT) + 1
    IF INITIALCAPTURE OR SYNTAXCACHESTATECHANGED THEN
        STATE.SYNTAXCACHEVALID = SYNTAXCACHEENABLED ANDALSO BRACKETCACHEVALID ANDALSO _
                                 NOT SYNTAXROWREFRESHPENDING ANDALSO _
                                 BRACKETCACHEBUFFERID = STATE.BUFFERID ANDALSO _
                                 UBOUND(SYNTAXSTYLEROWS) = UBOUND(BUFFERTEXT)
        IF STATE.SYNTAXCACHEVALID THEN
            STATE.SYNTAXSTYLES = SERIALIZESTRINGARRAY(SYNTAXSTYLEROWS())
            STATE.SYNTAXSTYLECOUNT = UBOUND(SYNTAXSTYLEROWS) + 1
            STATE.CACHEDBRACKETPAIRS = _
                SERIALIZEBRACKETPAIRARRAY(BRACKETPAIRS(), BRACKETPAIRCOUNT)
            STATE.CACHEDBRACKETPAIRCOUNT = BRACKETPAIRCOUNT
        ELSE
            STATE.SYNTAXSTYLES = ""
            STATE.SYNTAXSTYLECOUNT = 0
            STATE.CACHEDBRACKETPAIRS = ""
            STATE.CACHEDBRACKETPAIRCOUNT = 0
        END IF
        SYNTAXCACHESTATECHANGED = FALSE
    END IF
    STATE.SELECTTEXT             = SERIALIZESTRINGARRAY(SELECTTEXT())
    STATE.SELECTTEXTCOUNT        = UBOUND(SELECTTEXT) + 1
    STATE.MULTISELECTIONS        = SERIALIZEMULTISELECTIONARRAY(MULTISELECTIONS())
    STATE.MULTISELECTIONCOUNT    = MULTISELECTIONCOUNT
    STATE.MULTISELECTIONCAPACITY = UBOUND(MULTISELECTIONS) + 1
    STATE.FINDRANGES             = SERIALIZEDRANGES
    STATE.FINDRANGEROWCOUNT      = UBOUND(FINDRANGELEFTS) + 1
    IF EDITHISTORYLOADED THEN
        IF INITIALCAPTURE OR EDITHISTORYDIRTY THEN
            STATE.EDITHISTORY = SERIALIZEEDITHISTORYARRAY(EDITHISTORY())
            EDITHISTORYDIRTY = FALSE
        END IF
        STATE.EDITHISTORYCAPACITY = UBOUND(EDITHISTORY) + 1
    ELSE
        STATE.EDITHISTORY = SERIALIZEDEDITHISTORY
        STATE.EDITHISTORYCAPACITY = SERIALIZEDEDITHISTORYCAPACITY
    END IF
    STATE.EDITHISTORYCOUNT       = EDITHISTORYCOUNT
    STATE.EDITBEFOREBUFFER       = SERIALIZESTRINGARRAY(EDITBEFOREBUFFER())
    STATE.EDITBEFOREBUFFERCOUNT  = UBOUND(EDITBEFOREBUFFER) + 1
    STATE.FILEENCODING           = FILEENCODING
    STATE.FILEPATH               = FILEPATH
    STATE.FILENAME               = FILENAME
    STATE.FILECHANGED            = FILECHANGED
    STATE.BUFFERREADONLY         = BUFFERREADONLY
    STATE.IDENTIFIERCOMPLETIONENABLED = IDENTIFIERCOMPLETIONENABLED
    STATE.INCLUDEIDENTIFIERCOLLECTIONPENDING = INCLUDEIDENTIFIERCOLLECTIONPENDING
    STATE.BUFFERTOP              = BUFFERTOP
    STATE.BUFFERLEFT             = BUFFERLEFT
    STATE.BUFFERROW              = BUFFERROW
    STATE.BUFFERCOL              = BUFFERCOL
    STATE.TARGETCOL              = TARGETCOL
    STATE.SELECTMODE             = SELECTMODE
    STATE.SELECTTOP              = SELECTTOP
    STATE.SELECTLEFT             = SELECTLEFT
    STATE.SELECTBOTTOM           = SELECTBOTTOM
    STATE.SELECTRIGHT            = SELECTRIGHT
    STATE.SELANCHORROW           = SELANCHORROW
    STATE.SELANCHORCOL           = SELANCHORCOL
    STATE.SELECTING              = SELECTING
    STATE.SELECTLINE             = SELECTLINE
    STATE.SELECTCHANGED          = SELECTCHANGED
    STATE.ACTIVEMULTISELECTION   = ACTIVEMULTISELECTION
    STATE.FINDRANGEACTIVE        = FINDRANGEACTIVE
    STATE.FINDRANGEMODE          = FINDRANGEMODE
    STATE.FINDRANGETOP           = FINDRANGETOP
    STATE.FINDRANGELEFT          = FINDRANGELEFT
    STATE.FINDRANGEBOTTOM        = FINDRANGEBOTTOM
    STATE.FINDRANGERIGHT         = FINDRANGERIGHT
    STATE.EDITHISTORYPOSITION    = EDITHISTORYPOSITION
    STATE.SAVEDHISTORYPOSITION   = SAVEDHISTORYPOSITION
    STATE.TYPINGTRANSACTIONOPEN  = TYPINGTRANSACTIONOPEN
    STATE.LASTTYPINGTIME         = LASTTYPINGTIME
    STATE.EDITBEFORESTARTROW     = EDITBEFORESTARTROW
    STATE.EDITBEFORELINECOUNT    = EDITBEFORELINECOUNT
    STATE.EDITAFTERLINECOUNT     = EDITAFTERLINECOUNT
    STATE.EDITBEFORECURSORROW    = EDITBEFORECURSORROW
    STATE.EDITBEFORECURSORCOL    = EDITBEFORECURSORCOL
    STATE.EDITBEFORETARGETCOL    = EDITBEFORETARGETCOL
    STATE.EDITBEFOREBUFFERTOP    = EDITBEFOREBUFFERTOP
    STATE.EDITBEFOREBUFFERLEFT   = EDITBEFOREBUFFERLEFT
    STATE.EDITBEFORESELECTING    = EDITBEFORESELECTING
    STATE.EDITBEFORESELECTMODE   = EDITBEFORESELECTMODE
    STATE.EDITBEFORESELECTLINE   = EDITBEFORESELECTLINE
    STATE.EDITBEFOREANCHORROW    = EDITBEFOREANCHORROW
    STATE.EDITBEFOREANCHORCOL    = EDITBEFOREANCHORCOL
    STATE.EDITBEFORESELECTTOP    = EDITBEFORESELECTTOP
    STATE.EDITBEFORESELECTLEFT   = EDITBEFORESELECTLEFT
    STATE.EDITBEFORESELECTBOTTOM = EDITBEFORESELECTBOTTOM
    STATE.EDITBEFORESELECTRIGHT  = EDITBEFORESELECTRIGHT
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   RESTORE ACTIVE BUFFER STATE
'--------------------------------------------------------------------------------------------------
FUNCTION RESTOREBUFFERSTATE(BYREF STATE AS BUFFERTYPE) AS BOOLEAN
    IF STATE.SERIALIZATIONVERSION <> 1 THEN RETURN FALSE
    DIM NEWBUFFERTEXT()          AS STRING
    DIM NEWSELECTTEXT()          AS STRING
    DIM NEWMULTISELECTIONS() AS MULTISELECTIONTYPE
    DIM NEWFINDRANGELEFTS()      AS INTEGER
    DIM NEWFINDRANGERIGHTS()     AS INTEGER
    DIM NEWEDITBEFOREBUFFER()    AS STRING
    DIM NEWSYNTAXSTYLES()        AS STRING
    DIM NEWBRACKETPAIRS()        AS BRACKETPAIRTYPE
    IF NOT DESERIALIZESTRINGARRAY(STATE.TEXTROWS, STATE.TEXTROWCOUNT, _
                                  NEWBUFFERTEXT()) THEN RETURN FALSE
    DIM RESTORESYNTAXCACHE AS BOOLEAN = STATE.SYNTAXCACHEVALID ANDALSO _
        STATE.SYNTAXSTYLECOUNT = STATE.TEXTROWCOUNT
    IF RESTORESYNTAXCACHE THEN
        RESTORESYNTAXCACHE = DESERIALIZESTRINGARRAY(STATE.SYNTAXSTYLES, _
                                                     STATE.SYNTAXSTYLECOUNT, _
                                                     NEWSYNTAXSTYLES())
    END IF
    IF RESTORESYNTAXCACHE THEN
        RESTORESYNTAXCACHE = DESERIALIZEBRACKETPAIRARRAY(STATE.CACHEDBRACKETPAIRS, _
                                                          STATE.CACHEDBRACKETPAIRCOUNT, _
                                                          NEWBRACKETPAIRS())
    END IF
    IF RESTORESYNTAXCACHE THEN
        FOR ROW AS INTEGER = 0 TO UBOUND(NEWBUFFERTEXT)
            IF LEN(NEWSYNTAXSTYLES(ROW)) <> LEN(NEWBUFFERTEXT(ROW)) THEN
                RESTORESYNTAXCACHE = FALSE
                EXIT FOR
            END IF
        NEXT ROW
    END IF
    IF NOT DESERIALIZESTRINGARRAY(STATE.SELECTTEXT, STATE.SELECTTEXTCOUNT, _
                                  NEWSELECTTEXT()) THEN RETURN FALSE
    IF NOT DESERIALIZEMULTISELECTIONARRAY(STATE.MULTISELECTIONS, _
                                          STATE.MULTISELECTIONCAPACITY, _
                                          NEWMULTISELECTIONS()) THEN RETURN FALSE
    IF NOT DESERIALIZEFINDRANGEARRAYS(STATE.FINDRANGES, _
                                      STATE.FINDRANGEROWCOUNT, _
                                      NEWFINDRANGELEFTS(), _
                                      NEWFINDRANGERIGHTS()) THEN RETURN FALSE
    IF NOT DESERIALIZESTRINGARRAY(STATE.EDITBEFOREBUFFER, _
                                  STATE.EDITBEFOREBUFFERCOUNT, _
                                  NEWEDITBEFOREBUFFER()) THEN RETURN FALSE
    IF STATE.MULTISELECTIONCOUNT < 0 OR _
       STATE.MULTISELECTIONCOUNT > STATE.MULTISELECTIONCAPACITY THEN RETURN FALSE
    IF STATE.ACTIVEMULTISELECTION < -1 OR _
       STATE.ACTIVEMULTISELECTION >= STATE.MULTISELECTIONCOUNT THEN RETURN FALSE
    IF STATE.EDITHISTORYCOUNT < 0 OR _
       STATE.EDITHISTORYCOUNT > STATE.EDITHISTORYCAPACITY THEN RETURN FALSE
    IF STATE.EDITHISTORYPOSITION < 0 OR _
       STATE.EDITHISTORYPOSITION > STATE.EDITHISTORYCOUNT THEN RETURN FALSE
    IF STATE.SAVEDHISTORYPOSITION < -1 OR _
       STATE.SAVEDHISTORYPOSITION > STATE.EDITHISTORYCOUNT THEN RETURN FALSE
    IF STATE.BUFFERROW < 0 OR STATE.BUFFERROW > UBOUND(NEWBUFFERTEXT) THEN RETURN FALSE
    IF STATE.BUFFERTOP < 0 OR STATE.BUFFERLEFT < 0 OR _
       STATE.BUFFERCOL < 0 OR STATE.TARGETCOL < 0 THEN RETURN FALSE
    IF STATE.SELECTMODE <> "LIN" AND STATE.SELECTMODE <> "BLK" AND _
       STATE.SELECTMODE <> "MUL" THEN RETURN FALSE
    IF STATE.FINDRANGEACTIVE THEN
        IF STATE.FINDRANGEMODE <> "LIN" AND _
           STATE.FINDRANGEMODE <> "BLK" THEN RETURN FALSE
        IF STATE.FINDRANGETOP < 0 OR _
           STATE.FINDRANGETOP > STATE.FINDRANGEBOTTOM OR _
           STATE.FINDRANGEBOTTOM > UBOUND(NEWBUFFERTEXT) THEN RETURN FALSE
    END IF
    IF STATE.EDITBEFORELINECOUNT < 0 OR _
       STATE.EDITAFTERLINECOUNT < 0 THEN RETURN FALSE
    REDIM BUFFERTEXT(UBOUND(NEWBUFFERTEXT))
    REDIM SELECTTEXT(UBOUND(NEWSELECTTEXT))
    REDIM MULTISELECTIONS(UBOUND(NEWMULTISELECTIONS))
    REDIM FINDRANGELEFTS(UBOUND(NEWFINDRANGELEFTS))
    REDIM FINDRANGERIGHTS(UBOUND(NEWFINDRANGERIGHTS))
    REDIM EDITHISTORY(0)
    REDIM EDITBEFOREBUFFER(UBOUND(NEWEDITBEFOREBUFFER))
    FOR INDEX AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
        BUFFERTEXT(INDEX) = NEWBUFFERTEXT(INDEX)
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO UBOUND(SELECTTEXT)
        SELECTTEXT(INDEX) = NEWSELECTTEXT(INDEX)
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO UBOUND(MULTISELECTIONS)
        MULTISELECTIONS(INDEX) = NEWMULTISELECTIONS(INDEX)
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO UBOUND(FINDRANGELEFTS)
        FINDRANGELEFTS(INDEX)  = NEWFINDRANGELEFTS(INDEX)
        FINDRANGERIGHTS(INDEX) = NEWFINDRANGERIGHTS(INDEX)
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO UBOUND(EDITBEFOREBUFFER)
        EDITBEFOREBUFFER(INDEX) = NEWEDITBEFOREBUFFER(INDEX)
    NEXT INDEX
    FILEENCODING          = STATE.FILEENCODING
    FILEPATH              = STATE.FILEPATH
    FILENAME              = STATE.FILENAME
    FILECHANGED           = STATE.FILECHANGED
    BUFFERREADONLY        = STATE.BUFFERREADONLY
    IDENTIFIERCOMPLETIONENABLED = STATE.IDENTIFIERCOMPLETIONENABLED
    INCLUDEIDENTIFIERCOLLECTIONPENDING = STATE.INCLUDEIDENTIFIERCOLLECTIONPENDING
    IDENTIFIERCOMPLETIONACTIVE = FALSE
    IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = 0
    IDENTIFIERCOMPLETIONDISMISSEDROW = -1
    IDENTIFIERCOMPLETIONDISMISSEDCOL = -1
    BUFFERTOP             = STATE.BUFFERTOP
    BUFFERLEFT            = STATE.BUFFERLEFT
    BUFFERROW             = STATE.BUFFERROW
    BUFFERCOL             = STATE.BUFFERCOL
    TARGETCOL             = STATE.TARGETCOL
    SELECTMODE            = STATE.SELECTMODE
    SELECTTOP             = STATE.SELECTTOP
    SELECTLEFT            = STATE.SELECTLEFT
    SELECTBOTTOM          = STATE.SELECTBOTTOM
    SELECTRIGHT           = STATE.SELECTRIGHT
    SELANCHORROW          = STATE.SELANCHORROW
    SELANCHORCOL          = STATE.SELANCHORCOL
    SELECTING             = STATE.SELECTING
    SELECTLINE            = STATE.SELECTLINE
    SELECTCHANGED         = STATE.SELECTCHANGED
    MULTISELECTIONCOUNT   = STATE.MULTISELECTIONCOUNT
    ACTIVEMULTISELECTION  = STATE.ACTIVEMULTISELECTION
    FINDRANGEACTIVE       = STATE.FINDRANGEACTIVE
    FINDRANGEMODE         = STATE.FINDRANGEMODE
    FINDRANGETOP          = STATE.FINDRANGETOP
    FINDRANGELEFT         = STATE.FINDRANGELEFT
    FINDRANGEBOTTOM       = STATE.FINDRANGEBOTTOM
    FINDRANGERIGHT        = STATE.FINDRANGERIGHT
    EDITHISTORYCOUNT      = STATE.EDITHISTORYCOUNT
    EDITHISTORYPOSITION   = STATE.EDITHISTORYPOSITION
    SAVEDHISTORYPOSITION  = STATE.SAVEDHISTORYPOSITION
    TYPINGTRANSACTIONOPEN = STATE.TYPINGTRANSACTIONOPEN
    LASTTYPINGTIME        = STATE.LASTTYPINGTIME
    EDITBEFORESTARTROW    = STATE.EDITBEFORESTARTROW
    EDITBEFORELINECOUNT   = STATE.EDITBEFORELINECOUNT
    EDITAFTERLINECOUNT    = STATE.EDITAFTERLINECOUNT
    EDITBEFORECURSORROW   = STATE.EDITBEFORECURSORROW
    EDITBEFORECURSORCOL   = STATE.EDITBEFORECURSORCOL
    EDITBEFORETARGETCOL   = STATE.EDITBEFORETARGETCOL
    EDITBEFOREBUFFERTOP   = STATE.EDITBEFOREBUFFERTOP
    EDITBEFOREBUFFERLEFT  = STATE.EDITBEFOREBUFFERLEFT
    EDITBEFORESELECTING   = STATE.EDITBEFORESELECTING
    EDITBEFORESELECTMODE  = STATE.EDITBEFORESELECTMODE
    EDITBEFORESELECTLINE  = STATE.EDITBEFORESELECTLINE
    EDITBEFOREANCHORROW   = STATE.EDITBEFOREANCHORROW
    EDITBEFOREANCHORCOL   = STATE.EDITBEFOREANCHORCOL
    EDITBEFORESELECTTOP   = STATE.EDITBEFORESELECTTOP
    EDITBEFORESELECTLEFT  = STATE.EDITBEFORESELECTLEFT
    EDITBEFORESELECTBOTTOM = STATE.EDITBEFORESELECTBOTTOM
    EDITBEFORESELECTRIGHT = STATE.EDITBEFORESELECTRIGHT
    SERIALIZEDEDITHISTORY = STATE.EDITHISTORY
    SERIALIZEDEDITHISTORYCAPACITY = STATE.EDITHISTORYCAPACITY
    EDITHISTORYLOADED = FALSE
    EDITHISTORYDIRTY = FALSE
    BUFFERTEXTDIRTY = FALSE
    IF RESTORESYNTAXCACHE THEN
        REDIM SYNTAXSTYLEROWS(UBOUND(NEWSYNTAXSTYLES))
        FOR ROW AS INTEGER = 0 TO UBOUND(SYNTAXSTYLEROWS)
            SYNTAXSTYLEROWS(ROW) = NEWSYNTAXSTYLES(ROW)
        NEXT ROW
        REDIM BRACKETPAIRS(UBOUND(NEWBRACKETPAIRS))
        FOR PAIRINDEX AS INTEGER = 0 TO STATE.CACHEDBRACKETPAIRCOUNT - 1
            BRACKETPAIRS(PAIRINDEX) = NEWBRACKETPAIRS(PAIRINDEX)
        NEXT PAIRINDEX
        BRACKETPAIRCOUNT = STATE.CACHEDBRACKETPAIRCOUNT
        SYNTAXCACHEENABLED = TRUE
        BRACKETCACHEVALID = TRUE
    ELSE
        REDIM SYNTAXSTYLEROWS(0) : SYNTAXSTYLEROWS(0) = ""
        REDIM BRACKETPAIRS(0)
        BRACKETPAIRCOUNT = 0
        SYNTAXCACHEENABLED = FALSE
        BRACKETCACHEVALID = FALSE
    END IF
    BRACKETCACHEBUFFERID = STATE.BUFFERID
    SYNTAXROWREFRESHPENDING = FALSE
    SYNTAXROWREFRESHROW = -1
    ACTIVEBRACKETOPENROW = -1 : ACTIVEBRACKETOPENCOL = -1
    ACTIVEBRACKETCLOSEROW = -1 : ACTIVEBRACKETCLOSECOL = -1
    ACTIVEBRACKETCACHEROW = -2 : ACTIVEBRACKETCACHECOL = -2
    KNOWNIDENTIFIERSINITIALIZED = FALSE
    KNOWNIDENTIFIERSBUFFERID = 0
    KNOWNIDENTIFIERSLASTDECLARATIONROW = -2
    IDENTIFIERCACHESYNCPENDING = TRUE
    SYNTAXCACHESTATECHANGED = FALSE
    CLAMPBUFFERVIEWPORT()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  INITIALIZE SERIALIZED BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION INITIALIZEBUFFERSTATE(BYREF STATE AS BUFFERTYPE) AS BOOLEAN
    DIM EMPTYSTATE AS BUFFERTYPE
    STATE = EMPTYSTATE
    STATE.BUFFERID = NEXTBUFFERID
    IF NOT CAPTUREBUFFERSTATE(STATE) THEN RETURN FALSE
    NEXTBUFFERID += 1
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                       CHECK LOCK TOGGLE STATE
'--------------------------------------------------------------------------------------------------
FUNCTION LOCKKEYACTIVE(BYVAL VIRTUALKEY AS INTEGER) AS BOOLEAN
    RETURN (GETKEYSTATE(VIRTUALKEY) AND 1) <> 0
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                              SET CURSOR SHAPE
'--------------------------------------------------------------------------------------------------
SUB SETCURSORSHAPE(VISIBLE AS INTEGER)
    DIM CURSORINFO AS CONSOLE_CURSOR_INFO                   ' USE WIN32 CONSOLE CURSOR INFO
    CURSORINFO.BVISIBLE = VISIBLE                           ' MAKE CURSOR VISIBLE
    CURSORINFO.DWSIZE   = IIF(INSERTMODE, 25, 100)          ' WIDTH 25% IN INS, 100% IN OVR MODE
    SETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @CURSORINFO)  ' USING WIN32 CONSOLE API CALL
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                  PLACE CURSOR
'--------------------------------------------------------------------------------------------------
SUB PLACECURSOR(VISIBLE AS INTEGER = -1)
    DIM SCREENROW AS INTEGER = BUFFERROW - BUFFERTOP + 2    ' FIRST IS TITLEBAR, BUFFER IS 0-BASED
    DIM SCREENCOL AS INTEGER = GUTTERCOLS + (BUFFERCOL - BUFFERLEFT) ' INTENDED CURSOR POSITION
    IF SCREENCOL < GUTTERCOLS THEN SCREENCOL = GUTTERCOLS  ' CLAMP OFF-LEFT CURSOR TO VIEWPORT
    IF SCREENROW < 2 OR SCREENROW >= SCREENROWS THEN
        SETCURSORSHAPE(0)
        EXIT SUB
    END IF
    LOCATE SCREENROW, SCREENCOL                             ' PLACE CURSOR (IGNORE VISIBLE HERE)
    IF BUFFERREADONLY THEN
        SETCURSORSHAPE(0)
    ELSEIF VISIBLE <> -1 THEN
        SETCURSORSHAPE(VISIBLE)                             ' WHEN VISIBLE IS PROVIDED
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                           SET CURSOR TO START
'--------------------------------------------------------------------------------------------------
SUB SETCURSORTOSTART(ROW AS INTEGER)
    DIM SCREENROW AS INTEGER = ROW - BUFFERTOP + 2          ' FIRST ROW IS TITLEBAR, ROW IS 0-BASED
    DIM SCREENCOL AS INTEGER = GUTTERCOLS - 1               ' ROOM FOR LEFTMARK BEFORE VISIBLE TEXT
    LOCATE SCREENROW, SCREENCOL, 0                          ' PLACE'N'HIDE CURSOR TO AVOID FLICKER
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          SET CURSOR TO GUTTER
'--------------------------------------------------------------------------------------------------
SUB SETCURSORTOGUTTER(ROW AS INTEGER)
    DIM SCREENROW AS INTEGER = ROW - BUFFERTOP + 2          ' FIRST ROW IS TITLEBAR, ROW IS 0-BASED
    DIM SCREENCOL AS INTEGER = 1                            ' SET TO FIRST COL TO ALLOW GUTTER DRAW
    LOCATE SCREENROW, SCREENCOL, 0                          ' PLACE'N'HIDE CURSOR TO AVOID FLICKER
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       SET CURSOR TO STATUSBAR
'--------------------------------------------------------------------------------------------------
SUB SETCURSORTOSTATUSBAR()
    DIM SCREENROW AS INTEGER = SCREENROWS                   ' THIS IS THE STATUSBAR ROW
    DIM SCREENCOL AS INTEGER = 1                            ' SET CURSOR TO ITS FIRST COL
    LOCATE SCREENROW, SCREENCOL, 0                          ' PLACE'N'HIDE CURSOR TO AVOID FLICKER
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     SHORTEN DISPLAY FILE PATH
'--------------------------------------------------------------------------------------------------
FUNCTION SHORTENDISPLAYPATH(PATHNAME AS STRING, MAXWIDTH AS INTEGER) AS STRING
    IF MAXWIDTH <= 0 THEN RETURN ""
    IF LEN(PATHNAME) <= MAXWIDTH THEN RETURN PATHNAME
    IF MAXWIDTH <= 3 THEN RETURN LEFT("...", MAXWIDTH)
    DIM LEADINGEND AS INTEGER
    IF LEN(PATHNAME) >= 3 AND MID(PATHNAME, 2, 2) = ":\" THEN
        LEADINGEND = INSTR(4, PATHNAME, "\")
    ELSEIF LEFT(PATHNAME, 2) = "\\" THEN
        DIM SERVERSLASH AS INTEGER = INSTR(3, PATHNAME, "\")
        IF SERVERSLASH > 0 THEN LEADINGEND = INSTR(SERVERSLASH + 1, PATHNAME, "\")
    END IF
    DIM PATHWITHOUTTRAIL AS STRING = PATHNAME
    IF RIGHT(PATHWITHOUTTRAIL, 1) = "\" THEN _
        PATHWITHOUTTRAIL = LEFT(PATHWITHOUTTRAIL, LEN(PATHWITHOUTTRAIL) - 1)
    DIM TRAILINGSTART AS INTEGER = INSTRREV(PATHWITHOUTTRAIL, "\")
    DIM SHORTPATH AS STRING = PATHNAME
    IF LEADINGEND > 0 AND TRAILINGSTART > LEADINGEND THEN _
        SHORTPATH = LEFT(PATHNAME, LEADINGEND) & "...\" & MID(PATHNAME, TRAILINGSTART + 1)
    IF LEN(SHORTPATH) <= MAXWIDTH THEN RETURN SHORTPATH
    DIM REMAININGWIDTH AS INTEGER = MAXWIDTH - 3
    DIM LEFTWIDTH AS INTEGER = (REMAININGWIDTH + 1) \ 2
    DIM RIGHTWIDTH AS INTEGER = REMAININGWIDTH - LEFTWIDTH
    RETURN LEFT(SHORTPATH, LEFTWIDTH) & "..." & RIGHT(SHORTPATH, RIGHTWIDTH)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                        SPECIAL READ-ONLY BUFFER DISPLAY NAME
'--------------------------------------------------------------------------------------------------
FUNCTION SPECIALREADONLYBUFFERDISPLAYNAME(BYVAL READONLYBUFFER AS BOOLEAN, _
                                          BYVAL BUFFERFILENAME AS STRING) AS STRING
    IF NOT READONLYBUFFER THEN RETURN ""
    SELECT CASE UCASE(BUFFERFILENAME)
        CASE "HACKIT-HELP.TXT" : RETURN "HELP"
        CASE "CHANGELOG.MD"    : RETURN "CHANGELOG"
        CASE "LOG PAGE"        : RETURN "LOG PAGE"
    END SELECT
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                 DRAW TITLEBAR
'--------------------------------------------------------------------------------------------------
SUB DRAWTITLEBAR()
    DIM TITLEBARTEXT       AS STRING = DISPLAYTITLE & " - "
    DIM DISPLAYFILENAME    AS STRING = FILENAME
    DIM SPECIALDISPLAYNAME AS STRING = _
        SPECIALREADONLYBUFFERDISPLAYNAME(BUFFERREADONLY, FILENAME)
    IF SPECIALDISPLAYNAME <> "" THEN DISPLAYFILENAME = SPECIALDISPLAYNAME
    IF DISPLAYFILENAME = "" THEN DISPLAYFILENAME = "UNNAMED"
    DIM DISPLAYFILEPATH    AS STRING = _
        IIF(DISPLAYFILENAME <> "UNNAMED" ANDALSO FILEPATH <> "" ANDALSO _
            SPECIALDISPLAYNAME = "", FILEPATH & "\", "")
    DIM DISPLAYFILECHANGED AS STRING = IIF(FILECHANGED, " - [UNSAVED]", "")
    DIM CONTENTWIDTH AS INTEGER = SCREENCOLS - 4
    IF CONTENTWIDTH < 0 THEN CONTENTWIDTH = 0
    DIM PATHWIDTH AS INTEGER
    PATHWIDTH = CONTENTWIDTH - LEN(TITLEBARTEXT) - LEN(DISPLAYFILENAME) - LEN(DISPLAYFILECHANGED)
    DISPLAYFILEPATH = SHORTENDISPLAYPATH(DISPLAYFILEPATH, PATHWIDTH)
    TITLEBARTEXT &= DISPLAYFILEPATH & DISPLAYFILENAME & DISPLAYFILECHANGED
    TITLEBARTEXT = LEFT(TITLEBARTEXT, CONTENTWIDTH)
    TITLEBARTEXT = SPACE((CONTENTWIDTH - LEN(TITLEBARTEXT)) \ 2) & TITLEBARTEXT
    TITLEBARTEXT = "  " & TITLEBARTEXT & SPACE(CONTENTWIDTH - LEN(TITLEBARTEXT)) & "  "
    LOCATE 1, 1, 0 : COLOR TITLEBARFG, TITLEBARBG
    PRINT TITLEBARTEXT;
    COLOR NORMALFG, NORMALBG : PLACECURSOR(1)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                   DRAW GUTTER
'--------------------------------------------------------------------------------------------------
SUB DRAWGUTTER()
    DIM LINES AS INTEGER = UBOUND(BUFFERTEXT)               ' GET TEXT LENGTH
    DIM SCROLLRANGE AS INTEGER = MAXIMUMBUFFERTOP()         ' LAST LINE MAY REACH VIEWPORT TOP
    DIM SCROLLCONTENTLINES AS INTEGER = SCROLLRANGE + VISIBLEROWS
    DIM SCROLLKNOBHEIGHT AS INTEGER = 0                     ' NO KNOB WHEN NOTHING CAN SCROLL
    DIM SCROLLKNOBROW AS INTEGER = 0                        ' AND THE ROW TO THE FIRST ONE
    IF SCROLLRANGE > 0 THEN                                 ' IF SCROLLING IS POSSIBLE
        SCROLLKNOBHEIGHT = (VISIBLEROWS * VISIBLEROWS) \ _  ' SHRINK THE SCROLLKNOB QUADRATICALLY
                            SCROLLCONTENTLINES              ' PROPORTIONAL TO THE VIRTUAL LENGTH
        IF SCROLLKNOBHEIGHT < 1 THEN SCROLLKNOBHEIGHT = 1   ' BUT DON'T SHRINK IT SMALLER THAN 1
        SCROLLKNOBROW = (BUFFERTOP * (VISIBLEROWS - _       ' SCROLL THE TEXT TO THE PROPORTIONALLY
                         SCROLLKNOBHEIGHT)) \ SCROLLRANGE   ' SCALED SCROLLRANGE
    END IF
    FOR ROW AS INTEGER = BUFFERTOP TO BUFFERTOP + VISIBLEROWS - 1
        SETCURSORTOGUTTER(ROW)                              ' SET CURSOR AND HIDE IT
        COLOR GUTTERFG, GUTTERBG : PRINT " ";               ' LEAVE A 1 CHAR MARGIN LEFT OF THE BAR
        COLOR SCROLLBARFG, SCROLLBARBG                      ' SWITCH TO SCROLLBAR COLORS
        IF ROW - BUFFERTOP >= SCROLLKNOBROW AND _           ' IN THE SCROLLPOSITON INDICATOR
           ROW - BUFFERTOP < SCROLLKNOBROW + SCROLLKNOBHEIGHT THEN
            PRINT SBK & SBK;                                ' DRAW SCROLLBAR KNOB
        ELSE                                                ' IN THE REMAINING SCROLLBAR
            PRINT SBB & SBB;                                ' DRAW SCROLLBAR BACKGROUND
        END IF
        IF ROW <= LINES THEN                                ' STILL LINES, DRAW LINE NUMBERS
            COLOR GUTTERFG, GUTTERBG : PRINT USING " ##### "; ROW + 1: COLOR NORMALFG, NORMALBG
        ELSE                                                ' NO MORE LINES, DRAW SPACE INSTEAD
            COLOR GUTTERFG, GUTTERBG : PRINT SPACE(GUTTERCOLS - 5); : COLOR NORMALFG, NORMALBG
        END IF
    NEXT ROW
    PLACECURSOR(1)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 GET FIND RANGE FOR BUFFER ROW
'--------------------------------------------------------------------------------------------------
FUNCTION GETFINDRANGEROW(ROW AS INTEGER, BYREF LEFTCOL AS INTEGER, _
                         BYREF RIGHTCOL AS INTEGER) AS BOOLEAN
    IF NOT FINDRANGEACTIVE OR ROW < FINDRANGETOP OR ROW > FINDRANGEBOTTOM THEN _
        RETURN FALSE
    LEFTCOL = FINDRANGELEFTS(ROW)
    RIGHTCOL = FINDRANGERIGHTS(ROW)
    IF LEFTCOL < 0 THEN LEFTCOL = 0
    IF RIGHTCOL < LEFTCOL THEN RIGHTCOL = LEFTCOL
    RETURN (RIGHTCOL > LEFTCOL)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 MATCH INSIDE SAVED FIND RANGE
'--------------------------------------------------------------------------------------------------
FUNCTION MATCHISINFINDRANGE(ROW AS INTEGER, LEFTCOL AS INTEGER, RIGHTCOL AS INTEGER) AS BOOLEAN
    DIM RANGEROWLEFT AS INTEGER
    DIM RANGEROWRIGHT AS INTEGER
    IF NOT GETFINDRANGEROW(ROW, RANGEROWLEFT, RANGEROWRIGHT) THEN RETURN FALSE
    RETURN LEFTCOL >= RANGEROWLEFT AND RIGHTCOL <= RANGEROWRIGHT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                          MATCH AVAILABLE TO ACTIVE NAVIGATION
'--------------------------------------------------------------------------------------------------
FUNCTION MATCHISNAVIGABLE(MATCHINDEX AS INTEGER) AS BOOLEAN
    IF MATCHINDEX < 0 OR MATCHINDEX >= MULTISELECTIONCOUNT THEN RETURN FALSE
    IF NOT REPLACEMODE OR REPLACEMETHOD <> "RNG" THEN RETURN TRUE
    RETURN MATCHISINFINDRANGE(MULTISELECTIONS(MATCHINDEX).BUFFERROW, _
                              MULTISELECTIONS(MATCHINDEX).LEFTCOL, _
                              MULTISELECTIONS(MATCHINDEX).RIGHTCOL)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     COUNT REPLACEABLE MATCHES
'--------------------------------------------------------------------------------------------------
FUNCTION REPLACEABLEMATCHCOUNT() AS INTEGER
    IF NOT FINDREPLACEWORKFLOW THEN RETURN MULTISELECTIONCOUNT
    IF REPLACEMETHOD = "ONE" THEN RETURN IIF(MULTISELECTIONCOUNT > 0, 1, 0)
    IF REPLACEMETHOD = "ALL" THEN RETURN MULTISELECTIONCOUNT
    DIM RESULT AS INTEGER
    FOR MATCHINDEX AS INTEGER = 0 TO MULTISELECTIONCOUNT - 1
        IF MATCHISINFINDRANGE(MULTISELECTIONS(MATCHINDEX).BUFFERROW, _
                              MULTISELECTIONS(MATCHINDEX).LEFTCOL, _
                              MULTISELECTIONS(MATCHINDEX).RIGHTCOL) THEN RESULT += 1
    NEXT MATCHINDEX
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 FOREGROUND INSIDE A SELECTION
'--------------------------------------------------------------------------------------------------
FUNCTION SELECTEDFOREGROUND(TEXTFG AS INTEGER, THEMEFG AS INTEGER) AS INTEGER
    IF TEXTFG <> NORMALFG THEN RETURN TEXTFG
    RETURN THEMEFG
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      NUMERIC TOKEN END COLUMN
'--------------------------------------------------------------------------------------------------
FUNCTION NUMERICTOKENEND(BYVAL ROWPTR AS UBYTE PTR, BYVAL ROWLENGTH AS INTEGER, _
                         BYVAL STARTCOL AS INTEGER) AS INTEGER
    DIM COL AS INTEGER = STARTCOL
    IF ROWPTR[COL] = 43 OR ROWPTR[COL] = 45 THEN COL += 1
    IF COL >= ROWLENGTH THEN RETURN STARTCOL
    IF ROWPTR[COL] = 38 AND COL + 1 < ROWLENGTH THEN
        DIM BASEMARKER AS UBYTE = ROWPTR[COL + 1]
        IF BASEMARKER >= 97 AND BASEMARKER <= 122 THEN BASEMARKER -= 32
        DIM DIGITSTART AS INTEGER = COL + 2
        COL = DIGITSTART
        DO WHILE COL < ROWLENGTH
            DIM VALIDBASEDIGIT AS BOOLEAN
            SELECT CASE BASEMARKER
                CASE 72
                    VALIDBASEDIGIT = (ROWPTR[COL] >= 48 AND ROWPTR[COL] <= 57) OR _
                                     (ROWPTR[COL] >= 65 AND ROWPTR[COL] <= 70) OR _
                                     (ROWPTR[COL] >= 97 AND ROWPTR[COL] <= 102)
                CASE 79
                    VALIDBASEDIGIT = ROWPTR[COL] >= 48 AND ROWPTR[COL] <= 55
                CASE 66
                    VALIDBASEDIGIT = ROWPTR[COL] = 48 OR ROWPTR[COL] = 49
                CASE ELSE
                    RETURN STARTCOL
            END SELECT
            IF NOT VALIDBASEDIGIT THEN EXIT DO
            COL += 1
        LOOP
        IF COL = DIGITSTART THEN RETURN STARTCOL
        RETURN COL
    END IF
    DIM DIGITCOUNT AS INTEGER
    DO WHILE COL < ROWLENGTH ANDALSO ROWPTR[COL] >= 48 AND ROWPTR[COL] <= 57
        COL += 1
        DIGITCOUNT += 1
    LOOP
    IF COL < ROWLENGTH ANDALSO ROWPTR[COL] = 46 THEN
        COL += 1
        DO WHILE COL < ROWLENGTH ANDALSO ROWPTR[COL] >= 48 AND ROWPTR[COL] <= 57
            COL += 1
            DIGITCOUNT += 1
        LOOP
    END IF
    IF DIGITCOUNT = 0 THEN RETURN STARTCOL
    IF COL < ROWLENGTH ANDALSO (ROWPTR[COL] = 69 OR ROWPTR[COL] = 101) THEN
        DIM EXPONENTSTART AS INTEGER = COL
        COL += 1
        IF COL < ROWLENGTH ANDALSO (ROWPTR[COL] = 43 OR ROWPTR[COL] = 45) THEN COL += 1
        DIM EXPONENTDIGITSTART AS INTEGER = COL
        DO WHILE COL < ROWLENGTH ANDALSO ROWPTR[COL] >= 48 AND ROWPTR[COL] <= 57
            COL += 1
        LOOP
        IF COL = EXPONENTDIGITSTART THEN COL = EXPONENTSTART
    END IF
    RETURN COL
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     NAME EXISTS IN TOKEN LIST
'--------------------------------------------------------------------------------------------------
FUNCTION TOKENINNAMELIST(BYREF TOKEN AS CONST STRING, _
                         BYREF NAMELIST AS CONST STRING) AS BOOLEAN
    RETURN INSTR(NAMELIST, "|" & TOKEN & "|") > 0
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                        SYNTAX HIGHLIGHTING ENABLED FOR BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION SYNTAXHIGHLIGHTINGENABLED() AS BOOLEAN
    IF FILENAME = "" THEN RETURN FALSE
    IF UBOUND(BUFFERTEXT) = 0 ANDALSO LEN(BUFFERTEXT(0)) = 0 THEN RETURN FALSE
    DIM LASTDOT AS INTEGER = INSTRREV(FILENAME, ".")
    IF LASTDOT = 0 THEN RETURN FALSE
    DIM EXTENSION AS STRING = UCASE(MID(FILENAME, LASTDOT))
    RETURN EXTENSION = ".BAS" ORELSE EXTENSION = ".BI"
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                            CLEAR SYNTAX CACHE
'--------------------------------------------------------------------------------------------------
SUB CLEARSYNTAXCACHE()
    REDIM SYNTAXSTYLEROWS(0) : SYNTAXSTYLEROWS(0) = ""
    REDIM BRACKETPAIRS(0)
    BRACKETPAIRCOUNT = 0
    ACTIVEBRACKETOPENROW = -1 : ACTIVEBRACKETOPENCOL = -1
    ACTIVEBRACKETCLOSEROW = -1 : ACTIVEBRACKETCLOSECOL = -1
    ACTIVEBRACKETCACHEROW = -2 : ACTIVEBRACKETCACHECOL = -2
    IF ACTIVEBUFFERINDEX >= 0 ANDALSO ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN _
        BRACKETCACHEBUFFERID = OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    SYNTAXCACHEENABLED = FALSE
    SYNTAXROWREFRESHPENDING = FALSE
    SYNTAXROWREFRESHROW = -1
    DECLAREDTYPENAMES = "|"
    BRACKETCACHEVALID = TRUE
    SYNTAXCACHESTATECHANGED = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                              INVALIDATE COMPLETE SYNTAX CACHE
'--------------------------------------------------------------------------------------------------
SUB INVALIDATESYNTAXCACHE()
    BRACKETCACHEVALID = FALSE
    SYNTAXROWREFRESHPENDING = FALSE
    SYNTAXROWREFRESHROW = -1
    SYNTAXCACHESTATECHANGED = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                             REQUEST SINGLE SYNTAX ROW REFRESH
'--------------------------------------------------------------------------------------------------
SUB REQUESTSYNTAXROWREFRESH(BYVAL ROW AS INTEGER)
    IF ROW < 0 OR ROW > UBOUND(BUFFERTEXT) THEN EXIT SUB
    SYNTAXROWREFRESHPENDING = TRUE
    SYNTAXROWREFRESHROW = ROW
    SYNTAXCACHESTATECHANGED = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 LINE STARTS WITH PREPROCESSOR
'--------------------------------------------------------------------------------------------------
FUNCTION ISPREPROCESSORROW(BYVAL ROWPTR AS UBYTE PTR, BYVAL ROWLENGTH AS INTEGER) AS BOOLEAN
    DIM COL AS INTEGER
    DO WHILE COL < ROWLENGTH ANDALSO (ROWPTR[COL] = 9 OR ROWPTR[COL] = 32)
        COL += 1
    LOOP
    RETURN COL < ROWLENGTH ANDALSO ROWPTR[COL] = 35
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    IDENTIFIER START CHARACTER
'--------------------------------------------------------------------------------------------------
FUNCTION ISIDENTIFIERSTART(BYVAL TEXTBYTE AS UBYTE) AS BOOLEAN
    SELECT CASE TEXTBYTE
        CASE 65 TO 90, 95, 97 TO 122
            RETURN TRUE
    END SELECT
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          IDENTIFIER CHARACTER
'--------------------------------------------------------------------------------------------------
FUNCTION ISIDENTIFIERCHAR(BYVAL TEXTBYTE AS UBYTE) AS BOOLEAN
    IF TEXTBYTE >= 48 ANDALSO TEXTBYTE <= 57 THEN RETURN TRUE
    RETURN ISIDENTIFIERSTART(TEXTBYTE)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   APPEND UNIQUE DECLARED NAME
'--------------------------------------------------------------------------------------------------
SUB APPENDUNIQUENAME(BYREF NAMELIST AS STRING, BYVAL TOKEN AS STRING)
    IF TOKEN = "" OR TOKENINNAMELIST(TOKEN, NAMELIST) THEN EXIT SUB
    NAMELIST &= TOKEN & "|"
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                         KNOWN IDENTIFIER HASH
'--------------------------------------------------------------------------------------------------
FUNCTION KNOWNIDENTIFIERHASH(BYREF TOKEN AS STRING) AS UINTEGER
    DIM HASHVALUE AS UINTEGER = 5381
    FOR TOKENINDEX AS INTEGER = 0 TO LEN(TOKEN) - 1
        HASHVALUE = (HASHVALUE * 33) XOR TOKEN[TOKENINDEX]
    NEXT TOKENINDEX
    RETURN HASHVALUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                RESIZE KNOWN IDENTIFIER HASH
'--------------------------------------------------------------------------------------------------
SUB RESIZEKNOWNIDENTIFIERSLOTS(BYVAL NEWSLOTCOUNT AS INTEGER)
    IF NEWSLOTCOUNT < 32768 THEN NEWSLOTCOUNT = 32768
    DIM SLOTCOUNT AS INTEGER = 32768
    DO WHILE SLOTCOUNT < NEWSLOTCOUNT
        SLOTCOUNT *= 2
    LOOP
    REDIM KNOWNIDENTIFIERSLOTS(SLOTCOUNT - 1)
    FOR IDENTIFIERINDEX AS INTEGER = 0 TO KNOWNIDENTIFIERCOUNT - 1
        DIM SLOT AS INTEGER = KNOWNIDENTIFIERHASH(KNOWNIDENTIFIERKEYS(IDENTIFIERINDEX)) AND _
                              UBOUND(KNOWNIDENTIFIERSLOTS)
        DO WHILE KNOWNIDENTIFIERSLOTS(SLOT) <> 0
            SLOT = (SLOT + 1) AND UBOUND(KNOWNIDENTIFIERSLOTS)
        LOOP
        KNOWNIDENTIFIERSLOTS(SLOT) = IDENTIFIERINDEX + 1
    NEXT IDENTIFIERINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       APPEND KNOWN IDENTIFIER
'--------------------------------------------------------------------------------------------------
SUB APPENDKNOWNIDENTIFIER(BYVAL IDENTIFIER AS STRING)
    IF IDENTIFIER = "" THEN EXIT SUB
    IF KNOWNIDENTIFIERCOUNT * 10 >= (UBOUND(KNOWNIDENTIFIERSLOTS) + 1) * 7 THEN _
        RESIZEKNOWNIDENTIFIERSLOTS((UBOUND(KNOWNIDENTIFIERSLOTS) + 1) * 2)
    DIM IDENTIFIERKEY AS STRING = UCASE(IDENTIFIER)
    DIM SLOT AS INTEGER = KNOWNIDENTIFIERHASH(IDENTIFIERKEY) AND _
                          UBOUND(KNOWNIDENTIFIERSLOTS)
    FOR PROBE AS INTEGER = 0 TO UBOUND(KNOWNIDENTIFIERSLOTS)
        DIM IDENTIFIERINDEX AS INTEGER = KNOWNIDENTIFIERSLOTS(SLOT) - 1
        IF IDENTIFIERINDEX < 0 THEN
            IF KNOWNIDENTIFIERCOUNT >= KNOWNIDENTIFIERCAPACITY THEN
                KNOWNIDENTIFIERCAPACITY *= 2
                REDIM PRESERVE KNOWNIDENTIFIERS(KNOWNIDENTIFIERCAPACITY - 1)
                REDIM PRESERVE KNOWNIDENTIFIERKEYS(KNOWNIDENTIFIERCAPACITY - 1)
            END IF
            KNOWNIDENTIFIERS(KNOWNIDENTIFIERCOUNT) = IDENTIFIER
            KNOWNIDENTIFIERKEYS(KNOWNIDENTIFIERCOUNT) = IDENTIFIERKEY
            KNOWNIDENTIFIERSLOTS(SLOT) = KNOWNIDENTIFIERCOUNT + 1
            KNOWNIDENTIFIERCOUNT += 1
            EXIT SUB
        END IF
        IF KNOWNIDENTIFIERKEYS(IDENTIFIERINDEX) = IDENTIFIERKEY THEN EXIT SUB
        SLOT = (SLOT + 1) AND UBOUND(KNOWNIDENTIFIERSLOTS)
    NEXT PROBE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                            APPEND KNOWN IDENTIFIER TOKEN LIST
'--------------------------------------------------------------------------------------------------
SUB APPENDKNOWNIDENTIFIERLIST(BYREF IDENTIFIERLIST AS CONST STRING)
    DIM NAMESTART AS INTEGER = 2
    DO WHILE NAMESTART <= LEN(IDENTIFIERLIST)
        DIM NAMEEND AS INTEGER = INSTR(NAMESTART, IDENTIFIERLIST, "|")
        IF NAMEEND = 0 THEN EXIT DO
        APPENDKNOWNIDENTIFIER(MID(IDENTIFIERLIST, NAMESTART, NAMEEND - NAMESTART))
        NAMESTART = NAMEEND + 1
    LOOP
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       CLEAR KNOWN IDENTIFIERS
'--------------------------------------------------------------------------------------------------
SUB CLEARKNOWNIDENTIFIERS()
    KNOWNIDENTIFIERCAPACITY = 256
    KNOWNIDENTIFIERCOUNT = 0
    REDIM KNOWNIDENTIFIERS(KNOWNIDENTIFIERCAPACITY - 1)
    REDIM KNOWNIDENTIFIERKEYS(KNOWNIDENTIFIERCAPACITY - 1)
    REDIM KNOWNIDENTIFIERSLOTS(32767)
    APPENDKNOWNIDENTIFIERLIST(NATIVEIDENTIFIERNAMES)
    APPENDKNOWNIDENTIFIERLIST(KEYWORDNAMES)
    APPENDKNOWNIDENTIFIERLIST(BUILTINTYPENAMES)
    APPENDKNOWNIDENTIFIERLIST(PREPROCESSORNAMES)
    APPENDKNOWNIDENTIFIER("TRUE")
    APPENDKNOWNIDENTIFIER("FALSE")
    FOR IDENTIFIERINDEX AS INTEGER = 0 TO INCLUDEDIDENTIFIERCOUNT - 1
        APPENDKNOWNIDENTIFIER(INCLUDEDIDENTIFIERS(IDENTIFIERINDEX))
    NEXT IDENTIFIERINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 IDENTIFIER KEY MATCHES PREFIX
'--------------------------------------------------------------------------------------------------
FUNCTION IDENTIFIERKEYMATCHESPREFIX(BYREF IDENTIFIERKEY AS STRING, _
                                    BYREF PREFIXKEY AS STRING) AS BOOLEAN
    IF LEN(IDENTIFIERKEY) < LEN(PREFIXKEY) THEN RETURN FALSE
    DIM IDENTIFIERPTR AS UBYTE PTR = STRPTR(IDENTIFIERKEY)
    DIM PREFIXPTR AS UBYTE PTR = STRPTR(PREFIXKEY)
    FOR KEYINDEX AS INTEGER = 0 TO LEN(PREFIXKEY) - 1
        IF IDENTIFIERPTR[KEYINDEX] <> PREFIXPTR[KEYINDEX] THEN RETURN FALSE
    NEXT KEYINDEX
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    COLLECT IDENTIFIER MATCHES
'--------------------------------------------------------------------------------------------------
SUB COLLECTIDENTIFIERMATCHES(BYREF PREFIX AS STRING, MATCHES() AS STRING, _
                             BYREF MATCHCOUNT AS INTEGER)
    MATCHCOUNT = 0
    REDIM MATCHES(0)
    DIM MATCHCAPACITY AS INTEGER = 16
    REDIM MATCHES(MATCHCAPACITY - 1)
    DIM MATCHKEYS() AS STRING
    REDIM MATCHKEYS(MATCHCAPACITY - 1)
    DIM PREFIXKEY AS STRING = UCASE(PREFIX)
    FOR IDENTIFIERINDEX AS INTEGER = 0 TO KNOWNIDENTIFIERCOUNT - 1
        DIM IDENTIFIERKEY AS STRING = KNOWNIDENTIFIERKEYS(IDENTIFIERINDEX)
        IF IDENTIFIERKEYMATCHESPREFIX(IDENTIFIERKEY, PREFIXKEY) THEN
            IF MATCHCOUNT >= MATCHCAPACITY THEN
                MATCHCAPACITY *= 2
                REDIM PRESERVE MATCHES(MATCHCAPACITY - 1)
                REDIM PRESERVE MATCHKEYS(MATCHCAPACITY - 1)
            END IF
            MATCHES(MATCHCOUNT) = KNOWNIDENTIFIERS(IDENTIFIERINDEX)
            MATCHKEYS(MATCHCOUNT) = IDENTIFIERKEY
            MATCHCOUNT += 1
        END IF
    NEXT IDENTIFIERINDEX
    DIM SORTGAP AS INTEGER = MATCHCOUNT \ 2
    DO WHILE SORTGAP > 0
        FOR SORTINDEX AS INTEGER = SORTGAP TO MATCHCOUNT - 1
            DIM SORTVALUE AS STRING = MATCHES(SORTINDEX)
            DIM SORTKEY AS STRING = MATCHKEYS(SORTINDEX)
            DIM INSERTINDEX AS INTEGER = SORTINDEX
            DO WHILE INSERTINDEX >= SORTGAP
                IF MATCHKEYS(INSERTINDEX - SORTGAP) <= SORTKEY THEN EXIT DO
                MATCHES(INSERTINDEX) = MATCHES(INSERTINDEX - SORTGAP)
                MATCHKEYS(INSERTINDEX) = MATCHKEYS(INSERTINDEX - SORTGAP)
                INSERTINDEX -= SORTGAP
            LOOP
            MATCHES(INSERTINDEX) = SORTVALUE
            MATCHKEYS(INSERTINDEX) = SORTKEY
        NEXT SORTINDEX
        SORTGAP \= 2
    LOOP
    IF MATCHCOUNT = 0 THEN
        REDIM MATCHES(0)
    ELSE
        REDIM PRESERVE MATCHES(MATCHCOUNT - 1)
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                         DECLARATION CODE TEXT
'--------------------------------------------------------------------------------------------------
FUNCTION DECLARATIONCODETEXT(BYREF ROWTEXT AS STRING) AS STRING
    DIM CODETEXT AS STRING = ROWTEXT
    DIM CODELENGTH AS INTEGER = LEN(CODETEXT)
    DIM CODEPTR AS UBYTE PTR = STRPTR(CODETEXT)
    DIM COL AS INTEGER
    DO WHILE COL < CODELENGTH
        IF CODEPTR[COL] = 34 THEN
            CODEPTR[COL] = 32
            COL += 1
            DO WHILE COL < CODELENGTH
                IF CODEPTR[COL] = 34 THEN
                    CODEPTR[COL] = 32
                    IF COL + 1 < CODELENGTH ANDALSO CODEPTR[COL + 1] = 34 THEN
                        CODEPTR[COL + 1] = 32
                        COL += 2
                    ELSE
                        COL += 1
                        EXIT DO
                    END IF
                ELSE
                    CODEPTR[COL] = 32
                    COL += 1
                END IF
            LOOP
        ELSEIF CODEPTR[COL] = 39 THEN
            FOR COMMENTCOL AS INTEGER = COL TO CODELENGTH - 1
                CODEPTR[COMMENTCOL] = 32
            NEXT COMMENTCOL
            EXIT DO
        ELSE
            COL += 1
        END IF
    LOOP
    RETURN CODETEXT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        NEXT DECLARATION TOKEN
'--------------------------------------------------------------------------------------------------
FUNCTION NEXTDECLARATIONTOKEN(BYREF CODETEXT AS STRING, BYREF POSITION AS INTEGER, _
                              BYREF TOKEN AS STRING) AS BOOLEAN
    DO WHILE POSITION < LEN(CODETEXT)
        IF ISIDENTIFIERSTART(CODETEXT[POSITION]) THEN EXIT DO
        POSITION += 1
    LOOP
    IF POSITION >= LEN(CODETEXT) THEN
        TOKEN = ""
        RETURN FALSE
    END IF
    DIM TOKENSTART AS INTEGER = POSITION
    POSITION += 1
    DO WHILE POSITION < LEN(CODETEXT) ANDALSO ISIDENTIFIERCHAR(CODETEXT[POSITION])
        POSITION += 1
    LOOP
    TOKEN = MID(CODETEXT, TOKENSTART + 1, POSITION - TOKENSTART)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    APPEND DECLARED IDENTIFIER
'--------------------------------------------------------------------------------------------------
DECLARE FUNCTION ADDSTRINGHASHSET(BYREF KEY AS STRING, KEYS() AS STRING, _
                                  SLOTS() AS INTEGER, BYREF KEYCOUNT AS INTEGER, _
                                  BYREF KEYCAPACITY AS INTEGER) AS BOOLEAN
DECLARE SUB APPENDINCLUDEDIDENTIFIER(BYVAL IDENTIFIER AS STRING)
DECLARE SUB APPENDINCLUDEDTYPENAME(BYVAL TYPENAME AS STRING)
SUB APPENDDECLAREDIDENTIFIER(BYVAL IDENTIFIER AS STRING, BYVAL TYPEIDENTIFIER AS BOOLEAN, _
                             BYVAL FROMINCLUDE AS BOOLEAN, BYREF TYPENAMES AS STRING, _
                             BYVAL SUPPRESSAPPEND AS BOOLEAN = FALSE)
    IF IDENTIFIER = "" OR TOKENINNAMELIST(UCASE(IDENTIFIER), KEYWORDNAMES) THEN EXIT SUB
    IF TYPEIDENTIFIER THEN APPENDUNIQUENAME(TYPENAMES, UCASE(IDENTIFIER))
    IF SUPPRESSAPPEND THEN EXIT SUB
    IF FROMINCLUDE THEN APPENDINCLUDEDIDENTIFIER(IDENTIFIER)
    APPENDKNOWNIDENTIFIER(IDENTIFIER)
    IF TYPEIDENTIFIER THEN
        IF FROMINCLUDE THEN APPENDINCLUDEDTYPENAME(IDENTIFIER)
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 COLLECT VARIABLE DECLARATIONS
'--------------------------------------------------------------------------------------------------
SUB COLLECTVARIABLEDECLARATIONS(BYREF DECLARATIONTEXT AS STRING, _
                                BYVAL FROMINCLUDE AS BOOLEAN, BYREF TYPENAMES AS STRING, _
                                BYVAL SUPPRESSAPPEND AS BOOLEAN = FALSE)
    DIM SEGMENTSTART AS INTEGER = 1
    DIM PARENDEPTH AS INTEGER
    FOR TEXTINDEX AS INTEGER = 1 TO LEN(DECLARATIONTEXT) + 1
        DIM TEXTBYTE AS UBYTE
        IF TEXTINDEX <= LEN(DECLARATIONTEXT) THEN TEXTBYTE = DECLARATIONTEXT[TEXTINDEX - 1]
        IF TEXTBYTE = 40 THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = 41 ANDALSO PARENDEPTH > 0 THEN
            PARENDEPTH -= 1
        END IF
        IF TEXTINDEX > LEN(DECLARATIONTEXT) OR (TEXTBYTE = 44 ANDALSO PARENDEPTH = 0) THEN
            DIM SEGMENT AS STRING = MID(DECLARATIONTEXT, SEGMENTSTART, TEXTINDEX - SEGMENTSTART)
            DIM EQUALPOSITION AS INTEGER = INSTR(SEGMENT, "=")
            IF EQUALPOSITION > 0 THEN SEGMENT = LEFT(SEGMENT, EQUALPOSITION - 1)
            DIM OPENPAREN AS INTEGER = INSTR(SEGMENT, "(")
            IF OPENPAREN > 0 THEN SEGMENT = LEFT(SEGMENT, OPENPAREN - 1)
            DIM POSITION AS INTEGER
            DIM TOKEN AS STRING
            IF NEXTDECLARATIONTOKEN(SEGMENT, POSITION, TOKEN) THEN
                DIM TOKENKEY AS STRING = UCASE(TOKEN)
                DO WHILE TOKENKEY = "SHARED" OR TOKENKEY = "STATIC" OR TOKENKEY = "PRESERVE"
                    IF NOT NEXTDECLARATIONTOKEN(SEGMENT, POSITION, TOKEN) THEN EXIT DO
                    TOKENKEY = UCASE(TOKEN)
                LOOP
                DIM IDENTIFIER AS STRING
                IF TOKENKEY = "AS" THEN
                    DIM NONMODIFIERTOKENCOUNT AS INTEGER
                    DO WHILE NEXTDECLARATIONTOKEN(SEGMENT, POSITION, TOKEN)
                        TOKENKEY = UCASE(TOKEN)
                        IF TOKENKEY <> "CONST" AND TOKENKEY <> "SIGNED" AND _
                           TOKENKEY <> "UNSIGNED" AND TOKENKEY <> "PTR" THEN
                            NONMODIFIERTOKENCOUNT += 1
                            IF NONMODIFIERTOKENCOUNT >= 2 THEN IDENTIFIER = TOKEN
                        END IF
                    LOOP
                ELSE
                    IDENTIFIER = TOKEN
                END IF
                APPENDDECLAREDIDENTIFIER(IDENTIFIER, FALSE, FROMINCLUDE, TYPENAMES, _
                                         SUPPRESSAPPEND)
            END IF
            SEGMENTSTART = TEXTINDEX + 1
        END IF
    NEXT TEXTINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      COLLECT ROW DECLARATIONS
'--------------------------------------------------------------------------------------------------
SUB COLLECTROWDECLAREDIDENTIFIERS(BYREF ROWTEXT AS STRING, BYREF TYPENAMES AS STRING, _
                                  BYREF INENUM AS BOOLEAN, BYVAL FROMINCLUDE AS BOOLEAN, _
                                  BYVAL SUPPRESSAPPEND AS BOOLEAN = FALSE)
    DIM CODETEXT AS STRING = DECLARATIONCODETEXT(ROWTEXT)
    DIM TRIMMEDCODE AS STRING = LTRIM(CODETEXT)
    IF TRIMMEDCODE = "" THEN EXIT SUB
    IF LEFT(TRIMMEDCODE, 1) = "#" THEN
        DIM PREPROCESSPOSITION AS INTEGER = 1
        DIM PREPROCESSOR AS STRING
        DIM IDENTIFIER AS STRING
        IF NEXTDECLARATIONTOKEN(TRIMMEDCODE, PREPROCESSPOSITION, PREPROCESSOR) THEN
            DIM PREPROCESSORKEY AS STRING = UCASE(PREPROCESSOR)
            IF PREPROCESSORKEY = "DEFINE" OR PREPROCESSORKEY = "MACRO" THEN
                IF NEXTDECLARATIONTOKEN(TRIMMEDCODE, PREPROCESSPOSITION, IDENTIFIER) THEN _
                    APPENDDECLAREDIDENTIFIER(IDENTIFIER, FALSE, FROMINCLUDE, TYPENAMES, _
                                             SUPPRESSAPPEND)
            END IF
        END IF
        EXIT SUB
    END IF
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(TRIMMEDCODE, POSITION, TOKEN) THEN EXIT SUB
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    IF TOKENKEY = "END" THEN
        DIM ENDTOKEN AS STRING
        IF NEXTDECLARATIONTOKEN(TRIMMEDCODE, POSITION, ENDTOKEN) THEN
            IF UCASE(ENDTOKEN) = "ENUM" THEN INENUM = FALSE
        END IF
        EXIT SUB
    END IF
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC" OR _
             TOKENKEY = "DECLARE" OR TOKENKEY = "EXPORT" OR TOKENKEY = "EXTERN" OR _
             TOKENKEY = "OVERLOAD"
        IF NOT NEXTDECLARATIONTOKEN(TRIMMEDCODE, POSITION, TOKEN) THEN EXIT SUB
        TOKENKEY = UCASE(TOKEN)
    LOOP
    SELECT CASE TOKENKEY
        CASE "TYPE", "ENUM", "UNION"
            IF INENUM AND TOKENKEY <> "ENUM" THEN INENUM = FALSE
            DIM IDENTIFIER AS STRING
            IF NEXTDECLARATIONTOKEN(TRIMMEDCODE, POSITION, IDENTIFIER) THEN _
                APPENDDECLAREDIDENTIFIER(IDENTIFIER, TRUE, FROMINCLUDE, TYPENAMES, _
                                         SUPPRESSAPPEND)
            IF TOKENKEY = "ENUM" THEN INENUM = TRUE
        CASE "SUB", "FUNCTION"
            IF INENUM THEN INENUM = FALSE
            DIM IDENTIFIER AS STRING
            IF NEXTDECLARATIONTOKEN(TRIMMEDCODE, POSITION, IDENTIFIER) THEN _
                APPENDDECLAREDIDENTIFIER(IDENTIFIER, FALSE, FROMINCLUDE, TYPENAMES, _
                                         SUPPRESSAPPEND)
        CASE "DIM", "REDIM", "CONST"
            IF INENUM THEN INENUM = FALSE
            COLLECTVARIABLEDECLARATIONS(MID(TRIMMEDCODE, POSITION + 1), _
                                        FROMINCLUDE, TYPENAMES, SUPPRESSAPPEND)
        CASE ELSE
            IF INENUM ANDALSO ISIDENTIFIERSTART(TRIMMEDCODE[0]) THEN
                DIM ENUMREMAINDER AS STRING = LTRIM(MID(TRIMMEDCODE, POSITION + 1))
                IF ENUMREMAINDER = "" ORELSE LEFT(ENUMREMAINDER, 1) = "=" ORELSE _
                   LEFT(ENUMREMAINDER, 1) = "," THEN _
                    COLLECTVARIABLEDECLARATIONS(TRIMMEDCODE, FROMINCLUDE, TYPENAMES, _
                                                SUPPRESSAPPEND)
            END IF
    END SELECT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                              COLLECT CURRENT ROW DECLARATIONS
'--------------------------------------------------------------------------------------------------
DECLARE SUB SYNCHRONIZEACTIVEIDENTIFIERCACHE(BYVAL INVALIDATESYNTAX AS BOOLEAN = TRUE)
SUB COLLECTCURRENTROWDECLARATIONS(BYVAL ROW AS INTEGER)
    IF ROW < 0 OR ROW > UBOUND(BUFFERTEXT) THEN EXIT SUB
    IF NOT KNOWNIDENTIFIERSINITIALIZED OR ACTIVEBUFFERINDEX < 0 OR _
       ACTIVEBUFFERINDEX >= OPENBUFFERCOUNT OR _
       KNOWNIDENTIFIERSBUFFERID <> OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID THEN EXIT SUB
    DIM INENUM AS BOOLEAN
    COLLECTROWDECLAREDIDENTIFIERS(BUFFERTEXT(ROW), DECLAREDTYPENAMES, INENUM, FALSE)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                             APPEND TEMPORARY DECLARATION NAME
'--------------------------------------------------------------------------------------------------
SUB APPENDTEMPDECLARATIONNAME(NAMES() AS STRING, BYREF NAMECOUNT AS INTEGER, _
                              BYREF NAMECAPACITY AS INTEGER, BYVAL IDENTIFIER AS STRING)
    IF IDENTIFIER = "" OR TOKENINNAMELIST(UCASE(IDENTIFIER), KEYWORDNAMES) THEN EXIT SUB
    FOR NAMEINDEX AS INTEGER = 0 TO NAMECOUNT - 1
        IF UCASE(NAMES(NAMEINDEX)) = UCASE(IDENTIFIER) THEN EXIT SUB
    NEXT NAMEINDEX
    IF NAMECOUNT >= NAMECAPACITY THEN
        NAMECAPACITY *= 2
        REDIM PRESERVE NAMES(NAMECAPACITY - 1)
    END IF
    NAMES(NAMECOUNT) = IDENTIFIER
    NAMECOUNT += 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               CLEAR ACTIVE TYPE RELATIONSHIPS
'--------------------------------------------------------------------------------------------------
SUB CLEARACTIVETYPERELATIONSHIPS()
    ACTIVEVARIABLETYPECOUNT = 0
    ACTIVETYPEMEMBERCOUNT = 0
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          APPEND VARIABLE TYPE
'--------------------------------------------------------------------------------------------------
SUB APPENDVARIABLETYPE(BYVAL IDENTIFIER AS STRING, BYVAL TYPENAME AS STRING, _
                       BYVAL FROMINCLUDE AS BOOLEAN)
    IF IDENTIFIER = "" OR TYPENAME = "" THEN EXIT SUB
    IF FROMINCLUDE THEN
        FOR INDEX AS INTEGER = INCLUDEDVARIABLETYPECOUNT - 1 TO 0 STEP -1
            IF UCASE(INCLUDEDVARIABLEIDENTIFIERS(INDEX)) = UCASE(IDENTIFIER) THEN
                IF UCASE(INCLUDEDVARIABLETYPES(INDEX)) = UCASE(TYPENAME) THEN EXIT SUB
            END IF
        NEXT INDEX
        IF INCLUDEDVARIABLETYPECOUNT > UBOUND(INCLUDEDVARIABLEIDENTIFIERS) THEN
            REDIM PRESERVE INCLUDEDVARIABLEIDENTIFIERS(UBOUND(INCLUDEDVARIABLEIDENTIFIERS) * 2 + 1)
            REDIM PRESERVE INCLUDEDVARIABLETYPES(UBOUND(INCLUDEDVARIABLETYPES) * 2 + 1)
        END IF
        INCLUDEDVARIABLEIDENTIFIERS(INCLUDEDVARIABLETYPECOUNT) = IDENTIFIER
        INCLUDEDVARIABLETYPES(INCLUDEDVARIABLETYPECOUNT) = TYPENAME
        INCLUDEDVARIABLETYPECOUNT += 1
    ELSE
        IF ACTIVEVARIABLETYPECOUNT > UBOUND(ACTIVEVARIABLEIDENTIFIERS) THEN
            REDIM PRESERVE ACTIVEVARIABLEIDENTIFIERS(UBOUND(ACTIVEVARIABLEIDENTIFIERS) * 2 + 1)
            REDIM PRESERVE ACTIVEVARIABLETYPES(UBOUND(ACTIVEVARIABLETYPES) * 2 + 1)
        END IF
        ACTIVEVARIABLEIDENTIFIERS(ACTIVEVARIABLETYPECOUNT) = IDENTIFIER
        ACTIVEVARIABLETYPES(ACTIVEVARIABLETYPECOUNT) = TYPENAME
        ACTIVEVARIABLETYPECOUNT += 1
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                            APPEND TYPE MEMBER
'--------------------------------------------------------------------------------------------------
SUB APPENDTYPEMEMBER(BYVAL TYPENAME AS STRING, BYVAL MEMBERNAME AS STRING, _
                     BYVAL FROMINCLUDE AS BOOLEAN)
    IF TYPENAME = "" OR MEMBERNAME = "" THEN EXIT SUB
    IF FROMINCLUDE THEN
        DIM MEMBERINDEX AS INTEGER = INCLUDEDTYPEMEMBERCOUNT
        DIM MEMBERKEY AS STRING = UCASE(TYPENAME) & CHR(1) & UCASE(MEMBERNAME)
        IF NOT ADDSTRINGHASHSET(MEMBERKEY, INCLUDEDTYPEMEMBERKEYS(), _
                                INCLUDEDTYPEMEMBERSLOTS(), INCLUDEDTYPEMEMBERCOUNT, _
                                INCLUDEDTYPEMEMBERCAPACITY) THEN EXIT SUB
        IF UBOUND(INCLUDEDTYPEMEMBEROWNERS) + 1 < INCLUDEDTYPEMEMBERCAPACITY THEN
            REDIM PRESERVE INCLUDEDTYPEMEMBEROWNERS(INCLUDEDTYPEMEMBERCAPACITY - 1)
            REDIM PRESERVE INCLUDEDTYPEMEMBERNAMES(INCLUDEDTYPEMEMBERCAPACITY - 1)
        END IF
        INCLUDEDTYPEMEMBEROWNERS(MEMBERINDEX) = TYPENAME
        INCLUDEDTYPEMEMBERNAMES(MEMBERINDEX) = MEMBERNAME
    ELSE
        IF ACTIVETYPEMEMBERCOUNT > UBOUND(ACTIVETYPEMEMBEROWNERS) THEN
            REDIM PRESERVE ACTIVETYPEMEMBEROWNERS(UBOUND(ACTIVETYPEMEMBEROWNERS) * 2 + 1)
            REDIM PRESERVE ACTIVETYPEMEMBERNAMES(UBOUND(ACTIVETYPEMEMBERNAMES) * 2 + 1)
        END IF
        ACTIVETYPEMEMBEROWNERS(ACTIVETYPEMEMBERCOUNT) = TYPENAME
        ACTIVETYPEMEMBERNAMES(ACTIVETYPEMEMBERCOUNT) = MEMBERNAME
        ACTIVETYPEMEMBERCOUNT += 1
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    COLLECT ROW VARIABLE TYPES
'--------------------------------------------------------------------------------------------------
SUB COLLECTROWVARIABLETYPES(BYREF ROWTEXT AS STRING, BYVAL FROMINCLUDE AS BOOLEAN)
    DIM CODETEXT AS STRING = LTRIM(DECLARATIONCODETEXT(ROWTEXT))
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN EXIT SUB
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC" OR _
             TOKENKEY = "EXTERN" OR TOKENKEY = "SHARED"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN EXIT SUB
        TOKENKEY = UCASE(TOKEN)
    LOOP
    IF TOKENKEY <> "DIM" AND TOKENKEY <> "REDIM" THEN EXIT SUB
    DIM DECLARATIONTEXT AS STRING = MID(CODETEXT, POSITION + 1)
    DIM SEGMENTSTART AS INTEGER = 1
    DIM PARENDEPTH AS INTEGER
    FOR TEXTINDEX AS INTEGER = 1 TO LEN(DECLARATIONTEXT) + 1
        DIM TEXTBYTE AS UBYTE
        IF TEXTINDEX <= LEN(DECLARATIONTEXT) THEN TEXTBYTE = DECLARATIONTEXT[TEXTINDEX - 1]
        IF TEXTBYTE = 40 THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = 41 ANDALSO PARENDEPTH > 0 THEN
            PARENDEPTH -= 1
        END IF
        IF TEXTINDEX > LEN(DECLARATIONTEXT) OR (TEXTBYTE = 44 ANDALSO PARENDEPTH = 0) THEN
            DIM SEGMENT AS STRING = MID(DECLARATIONTEXT, SEGMENTSTART, TEXTINDEX - SEGMENTSTART)
            DIM EQUALPOSITION AS INTEGER = INSTR(SEGMENT, "=")
            IF EQUALPOSITION > 0 THEN SEGMENT = LEFT(SEGMENT, EQUALPOSITION - 1)
            DIM SEGMENTDEPTH AS INTEGER
            FOR SEGMENTINDEX AS INTEGER = 0 TO LEN(SEGMENT) - 1
                IF SEGMENT[SEGMENTINDEX] = 40 THEN
                    SEGMENTDEPTH += 1
                    SEGMENT[SEGMENTINDEX] = 32
                ELSEIF SEGMENT[SEGMENTINDEX] = 41 ANDALSO SEGMENTDEPTH > 0 THEN
                    SEGMENT[SEGMENTINDEX] = 32
                    SEGMENTDEPTH -= 1
                ELSEIF SEGMENTDEPTH > 0 THEN
                    SEGMENT[SEGMENTINDEX] = 32
                END IF
            NEXT SEGMENTINDEX
            DIM TOKENS(15) AS STRING
            DIM TOKENCOUNT AS INTEGER
            DIM SEGMENTPOSITION AS INTEGER
            DO WHILE TOKENCOUNT <= UBOUND(TOKENS) ANDALSO _
                     NEXTDECLARATIONTOKEN(SEGMENT, SEGMENTPOSITION, TOKENS(TOKENCOUNT))
                TOKENCOUNT += 1
            LOOP
            DIM IDENTIFIER AS STRING
            DIM TYPENAME AS STRING
            IF TOKENCOUNT >= 3 THEN
                IF UCASE(TOKENS(0)) = "AS" THEN
                    DIM TYPEINDEX AS INTEGER = 1
                    DO WHILE TYPEINDEX < TOKENCOUNT ANDALSO _
                             (UCASE(TOKENS(TYPEINDEX)) = "CONST" OR _
                              UCASE(TOKENS(TYPEINDEX)) = "SIGNED" OR _
                              UCASE(TOKENS(TYPEINDEX)) = "UNSIGNED")
                        TYPEINDEX += 1
                    LOOP
                    IF TYPEINDEX < TOKENCOUNT - 1 THEN
                        TYPENAME = TOKENS(TYPEINDEX)
                        IDENTIFIER = TOKENS(TOKENCOUNT - 1)
                    END IF
                ELSE
                    IDENTIFIER = TOKENS(0)
                    FOR TOKENINDEX AS INTEGER = 1 TO TOKENCOUNT - 2
                        IF UCASE(TOKENS(TOKENINDEX)) = "AS" THEN
                            DIM TYPEINDEX AS INTEGER = TOKENINDEX + 1
                            DO WHILE TYPEINDEX < TOKENCOUNT ANDALSO _
                                     (UCASE(TOKENS(TYPEINDEX)) = "CONST" OR _
                                      UCASE(TOKENS(TYPEINDEX)) = "SIGNED" OR _
                                      UCASE(TOKENS(TYPEINDEX)) = "UNSIGNED")
                                TYPEINDEX += 1
                            LOOP
                            IF TYPEINDEX < TOKENCOUNT THEN TYPENAME = TOKENS(TYPEINDEX)
                            EXIT FOR
                        END IF
                    NEXT TOKENINDEX
                END IF
            END IF
            IF TOKENINNAMELIST(UCASE(TYPENAME), BUILTINTYPENAMES) = FALSE THEN _
                APPENDVARIABLETYPE(IDENTIFIER, TYPENAME, FROMINCLUDE)
            SEGMENTSTART = TEXTINDEX + 1
        END IF
    NEXT TEXTINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                            FIND VARIABLE TYPE
'--------------------------------------------------------------------------------------------------
FUNCTION FINDVARIABLETYPE(BYVAL IDENTIFIER AS STRING) AS STRING
    DIM IDENTIFIERKEY AS STRING = UCASE(IDENTIFIER)
    FOR INDEX AS INTEGER = ACTIVEVARIABLETYPECOUNT - 1 TO 0 STEP -1
        IF UCASE(ACTIVEVARIABLEIDENTIFIERS(INDEX)) = IDENTIFIERKEY THEN _
            RETURN ACTIVEVARIABLETYPES(INDEX)
    NEXT INDEX
    FOR INDEX AS INTEGER = INCLUDEDVARIABLETYPECOUNT - 1 TO 0 STEP -1
        IF UCASE(INCLUDEDVARIABLEIDENTIFIERS(INDEX)) = IDENTIFIERKEY THEN _
            RETURN INCLUDEDVARIABLETYPES(INDEX)
    NEXT INDEX
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                              COLLECT TEMPORARY VARIABLE NAMES
'--------------------------------------------------------------------------------------------------
SUB COLLECTTEMPVARIABLEDECLARATIONS(BYREF DECLARATIONTEXT AS STRING, NAMES() AS STRING, _
                                    BYREF NAMECOUNT AS INTEGER, BYREF NAMECAPACITY AS INTEGER)
    DIM SEGMENTSTART AS INTEGER = 1
    DIM PARENDEPTH AS INTEGER
    FOR TEXTINDEX AS INTEGER = 1 TO LEN(DECLARATIONTEXT) + 1
        DIM TEXTBYTE AS UBYTE
        IF TEXTINDEX <= LEN(DECLARATIONTEXT) THEN TEXTBYTE = DECLARATIONTEXT[TEXTINDEX - 1]
        IF TEXTBYTE = 40 THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = 41 ANDALSO PARENDEPTH > 0 THEN
            PARENDEPTH -= 1
        END IF
        IF TEXTINDEX > LEN(DECLARATIONTEXT) OR (TEXTBYTE = 44 ANDALSO PARENDEPTH = 0) THEN
            DIM SEGMENT AS STRING = MID(DECLARATIONTEXT, SEGMENTSTART, TEXTINDEX - SEGMENTSTART)
            DIM EQUALPOSITION AS INTEGER = INSTR(SEGMENT, "=")
            IF EQUALPOSITION > 0 THEN SEGMENT = LEFT(SEGMENT, EQUALPOSITION - 1)
            DIM OPENPAREN AS INTEGER = INSTR(SEGMENT, "(")
            IF OPENPAREN > 0 THEN SEGMENT = LEFT(SEGMENT, OPENPAREN - 1)
            DIM POSITION AS INTEGER
            DIM TOKEN AS STRING
            IF NEXTDECLARATIONTOKEN(SEGMENT, POSITION, TOKEN) THEN
                DIM TOKENKEY AS STRING = UCASE(TOKEN)
                DO WHILE TOKENKEY = "SHARED" OR TOKENKEY = "STATIC" OR _
                         TOKENKEY = "PRESERVE"
                    IF NOT NEXTDECLARATIONTOKEN(SEGMENT, POSITION, TOKEN) THEN EXIT DO
                    TOKENKEY = UCASE(TOKEN)
                LOOP
                DIM IDENTIFIER AS STRING
                IF TOKENKEY = "AS" THEN
                    DIM NONMODIFIERTOKENCOUNT AS INTEGER
                    DO WHILE NEXTDECLARATIONTOKEN(SEGMENT, POSITION, TOKEN)
                        TOKENKEY = UCASE(TOKEN)
                        IF TOKENKEY <> "CONST" AND TOKENKEY <> "SIGNED" AND _
                           TOKENKEY <> "UNSIGNED" AND TOKENKEY <> "PTR" THEN
                            NONMODIFIERTOKENCOUNT += 1
                            IF NONMODIFIERTOKENCOUNT >= 2 THEN IDENTIFIER = TOKEN
                        END IF
                    LOOP
                ELSE
                    IDENTIFIER = TOKEN
                END IF
                APPENDTEMPDECLARATIONNAME(NAMES(), NAMECOUNT, NAMECAPACITY, IDENTIFIER)
            END IF
            SEGMENTSTART = TEXTINDEX + 1
        END IF
    NEXT TEXTINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     GET STRUCTURE DECLARATION
'--------------------------------------------------------------------------------------------------
FUNCTION GETSTRUCTUREDECLARATION(BYREF ROWTEXT AS STRING, BYREF ACTION AS INTEGER, _
                                 BYREF STRUCTUREKIND AS STRING, _
                                 BYREF STRUCTURENAME AS STRING) AS BOOLEAN
    ACTION = 0 : STRUCTUREKIND = "" : STRUCTURENAME = ""
    DIM CODETEXT AS STRING = LTRIM(DECLARATIONCODETEXT(ROWTEXT))
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    IF TOKENKEY = "END" THEN
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
        TOKENKEY = UCASE(TOKEN)
        IF TOKENKEY = "TYPE" OR TOKENKEY = "ENUM" OR TOKENKEY = "UNION" THEN
            ACTION = -1
            STRUCTUREKIND = TOKENKEY
            RETURN TRUE
        END IF
        RETURN FALSE
    END IF
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC" OR _
             TOKENKEY = "EXPORT" OR TOKENKEY = "EXTERN"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
        TOKENKEY = UCASE(TOKEN)
    LOOP
    IF TOKENKEY <> "TYPE" AND TOKENKEY <> "ENUM" AND TOKENKEY <> "UNION" THEN _
        RETURN FALSE
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, STRUCTURENAME) THEN RETURN FALSE
    IF TOKENKEY = "TYPE" THEN
        DIM FOLLOWINGTOKEN AS STRING
        IF NEXTDECLARATIONTOKEN(CODETEXT, POSITION, FOLLOWINGTOKEN) THEN
            IF UCASE(FOLLOWINGTOKEN) = "AS" THEN RETURN FALSE
        END IF
    END IF
    ACTION = 1
    STRUCTUREKIND = TOKENKEY
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                COLLECT STRUCTURE MEMBER NAMES
'--------------------------------------------------------------------------------------------------
SUB COLLECTSTRUCTUREMEMBERNAMES(BYREF ROWTEXT AS STRING, BYREF STRUCTUREKIND AS STRING, _
                                NAMES() AS STRING, BYREF NAMECOUNT AS INTEGER, _
                                BYREF NAMECAPACITY AS INTEGER)
    DIM CODETEXT AS STRING = LTRIM(DECLARATIONCODETEXT(ROWTEXT))
    IF CODETEXT = "" OR LEFT(CODETEXT, 1) = "#" THEN EXIT SUB
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN EXIT SUB
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    IF STRUCTUREKIND = "ENUM" THEN
        IF ISIDENTIFIERSTART(CODETEXT[0]) THEN _
            COLLECTTEMPVARIABLEDECLARATIONS(CODETEXT, NAMES(), NAMECOUNT, NAMECAPACITY)
        EXIT SUB
    END IF
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC" OR _
             TOKENKEY = "DECLARE" OR TOKENKEY = "VIRTUAL" OR TOKENKEY = "ABSTRACT" OR _
             TOKENKEY = "OVERRIDE"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN EXIT SUB
        TOKENKEY = UCASE(TOKEN)
    LOOP
    IF TOKENKEY = "SUB" OR TOKENKEY = "FUNCTION" THEN
        IF NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN _
            APPENDTEMPDECLARATIONNAME(NAMES(), NAMECOUNT, NAMECAPACITY, TOKEN)
    ELSEIF TOKENKEY = "DIM" OR TOKENKEY = "REDIM" OR TOKENKEY = "CONST" THEN
        COLLECTTEMPVARIABLEDECLARATIONS(MID(CODETEXT, POSITION + 1), _
                                        NAMES(), NAMECOUNT, NAMECAPACITY)
    ELSE
        COLLECTTEMPVARIABLEDECLARATIONS(CODETEXT, NAMES(), NAMECOUNT, NAMECAPACITY)
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  COLLECT ORDERED DECLARATIONS
'--------------------------------------------------------------------------------------------------
DECLARE SUB BUILDSYNTAXSTYLEROW(BYVAL ROW AS INTEGER, BYREF STRUCTUREKIND AS STRING)
DECLARE FUNCTION ACTIVEBUFFERID() AS ULONGINT
DECLARE FUNCTION UPDATEINCLUDECACHESTATUS(BYREF CURRENTITEM AS STRING) AS BOOLEAN
SUB COLLECTORDEREDDECLARATIONS(ROWS() AS STRING, BYVAL LASTROW AS INTEGER, _
                               BYVAL FROMINCLUDE AS BOOLEAN, BYVAL BUILDSTYLES AS BOOLEAN)
    DIM STRUCTUREKIND AS STRING
    DIM STRUCTURENAME AS STRING
    DIM STRUCTURESTARTROW AS INTEGER = -1
    DIM MEMBERCAPACITY AS INTEGER = 16
    DIM MEMBERNAMES() AS STRING : REDIM MEMBERNAMES(MEMBERCAPACITY - 1)
    DIM MEMBERCOUNT AS INTEGER
    DIM INENUM AS BOOLEAN
    IF LASTROW > UBOUND(ROWS) THEN LASTROW = UBOUND(ROWS)
    FOR ROW AS INTEGER = 0 TO LASTROW
        IF FROMINCLUDE ANDALSO (ROW MOD 16) = 0 THEN
            IF NOT UPDATEINCLUDECACHESTATUS("") THEN EXIT SUB
        END IF
        IF BUILDSTYLES THEN BUILDSYNTAXSTYLEROW(ROW, STRUCTUREKIND)
        DIM ACTION AS INTEGER
        DIM ROWKIND AS STRING
        DIM ROWNAME AS STRING
        DIM STRUCTURESTATEMENT AS BOOLEAN = _
            GETSTRUCTUREDECLARATION(ROWS(ROW), ACTION, ROWKIND, ROWNAME)
        DIM SUPPRESSROW AS BOOLEAN = NOT FROMINCLUDE ANDALSO _
            IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
            ROW = IDENTIFIERDECLARATIONEDITROW
        IF STRUCTUREKIND = "" THEN
            IF STRUCTURESTATEMENT ANDALSO ACTION = 1 THEN
                STRUCTUREKIND = ROWKIND
                STRUCTURENAME = ROWNAME
                STRUCTURESTARTROW = ROW
                MEMBERCOUNT = 0
            ELSE
                COLLECTROWDECLAREDIDENTIFIERS(ROWS(ROW), DECLAREDTYPENAMES, INENUM, _
                                              FROMINCLUDE, SUPPRESSROW)
                IF NOT SUPPRESSROW THEN COLLECTROWVARIABLETYPES(ROWS(ROW), FROMINCLUDE)
            END IF
        ELSEIF STRUCTURESTATEMENT ANDALSO ACTION = -1 ANDALSO ROWKIND = STRUCTUREKIND THEN
            DIM SUPPRESSSTRUCTURE AS BOOLEAN = SUPPRESSROW
            IF FROMINCLUDE = FALSE ANDALSO _
               IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() THEN
                IF STRUCTURESTARTROW = IDENTIFIERDECLARATIONEDITROW THEN _
                    SUPPRESSSTRUCTURE = TRUE
            END IF
            APPENDDECLAREDIDENTIFIER(STRUCTURENAME, TRUE, FROMINCLUDE, _
                                     DECLAREDTYPENAMES, SUPPRESSSTRUCTURE)
            IF NOT SUPPRESSSTRUCTURE THEN
                FOR MEMBERINDEX AS INTEGER = 0 TO MEMBERCOUNT - 1
                    IF STRUCTUREKIND = "ENUM" THEN _
                        APPENDDECLAREDIDENTIFIER(MEMBERNAMES(MEMBERINDEX), FALSE, FROMINCLUDE, _
                                                 DECLAREDTYPENAMES)
                    APPENDTYPEMEMBER(STRUCTURENAME, MEMBERNAMES(MEMBERINDEX), FROMINCLUDE)
                NEXT MEMBERINDEX
            END IF
            STRUCTUREKIND = ""
            STRUCTURENAME = ""
            STRUCTURESTARTROW = -1
            MEMBERCOUNT = 0
        ELSEIF NOT SUPPRESSROW THEN
            COLLECTSTRUCTUREMEMBERNAMES(ROWS(ROW), STRUCTUREKIND, MEMBERNAMES(), _
                                        MEMBERCOUNT, MEMBERCAPACITY)
        END IF
    NEXT ROW
END SUB

'--------------------------------------------------------------------------------------------------
'                                                        REBUILD IDENTIFIERS AT CURSOR POSITION
'--------------------------------------------------------------------------------------------------
SUB REBUILDKNOWNIDENTIFIERSATCURSOR()
    IF IDENTIFIERCACHESYNCPENDING THEN SYNCHRONIZEACTIVEIDENTIFIERCACHE()
    CLEARKNOWNIDENTIFIERS()
    CLEARACTIVETYPERELATIONSHIPS()
    DECLAREDTYPENAMES = INCLUDEDTYPENAMES
    DIM LASTDECLARATIONROW AS INTEGER = BUFFERROW
    IF IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
       IDENTIFIERDECLARATIONEDITROW = BUFFERROW THEN LASTDECLARATIONROW -= 1
    COLLECTORDEREDDECLARATIONS(BUFFERTEXT(), LASTDECLARATIONROW, FALSE, FALSE)
    KNOWNIDENTIFIERSBUFFERID = ACTIVEBUFFERID()
    KNOWNIDENTIFIERSINITIALIZED = TRUE
    KNOWNIDENTIFIERSLASTDECLARATIONROW = LASTDECLARATIONROW
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               COMMIT CURRENT ROW DECLARATIONS
'--------------------------------------------------------------------------------------------------
DECLARE FUNCTION CURRENTIDENTIFIERPREFIX(BYREF IDENTIFIERSTARTCOL AS INTEGER) AS STRING
DECLARE FUNCTION STRINGHASHSETCONTAINS(BYREF KEY AS STRING, KEYS() AS STRING, _
                                       SLOTS() AS INTEGER) AS BOOLEAN
FUNCTION COMMITCURRENTROWDECLARATIONS(BYVAL ROW AS INTEGER) AS BOOLEAN
    IF ROW <> BUFFERROW OR _
       IDENTIFIERDECLARATIONEDITBUFFERID <> ACTIVEBUFFERID() OR _
       IDENTIFIERDECLARATIONEDITROW <> ROW THEN RETURN FALSE
    DIM IDENTIFIERSTARTCOL AS INTEGER
    DIM IDENTIFIER AS STRING = CURRENTIDENTIFIERPREFIX(IDENTIFIERSTARTCOL)
    IF IDENTIFIER = "" THEN RETURN FALSE
    DIM IDENTIFIERKNOWN AS BOOLEAN
    IF KNOWNIDENTIFIERSINITIALIZED ANDALSO _
       KNOWNIDENTIFIERSBUFFERID = ACTIVEBUFFERID() THEN
        DIM IDENTIFIERKEY AS STRING = UCASE(IDENTIFIER)
        IDENTIFIERKNOWN = STRINGHASHSETCONTAINS(IDENTIFIERKEY, _
                                                KNOWNIDENTIFIERKEYS(), _
                                                KNOWNIDENTIFIERSLOTS())
    END IF
    IF IDENTIFIERKNOWN THEN
        IDENTIFIERDECLARATIONEDITROW = -1
        IDENTIFIERDECLARATIONEDITBUFFERID = 0
        RETURN TRUE
    END IF
    IDENTIFIERDECLARATIONEDITROW = -1
    IDENTIFIERDECLARATIONEDITBUFFERID = 0
    REBUILDKNOWNIDENTIFIERSATCURSOR()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      ACTIVE BUFFER IDENTIFIER
'--------------------------------------------------------------------------------------------------
FUNCTION ACTIVEBUFFERID() AS ULONGINT
    IF ACTIVEBUFFERINDEX >= 0 ANDALSO ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN _
        RETURN OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    RETURN 0
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        RESIZE STRING HASH SET
'--------------------------------------------------------------------------------------------------
SUB RESIZESTRINGHASHSET(KEYS() AS STRING, SLOTS() AS INTEGER, _
                        BYVAL KEYCOUNT AS INTEGER, BYVAL NEWSLOTCOUNT AS INTEGER)
    DIM SLOTCOUNT AS INTEGER = 256
    DO WHILE SLOTCOUNT < NEWSLOTCOUNT
        SLOTCOUNT *= 2
    LOOP
    REDIM SLOTS(SLOTCOUNT - 1)
    FOR KEYINDEX AS INTEGER = 0 TO KEYCOUNT - 1
        DIM SLOT AS INTEGER = KNOWNIDENTIFIERHASH(KEYS(KEYINDEX)) AND UBOUND(SLOTS)
        DO WHILE SLOTS(SLOT) <> 0
            SLOT = (SLOT + 1) AND UBOUND(SLOTS)
        LOOP
        SLOTS(SLOT) = KEYINDEX + 1
    NEXT KEYINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      STRING HASH SET CONTAINS
'--------------------------------------------------------------------------------------------------
FUNCTION STRINGHASHSETCONTAINS(BYREF KEY AS STRING, KEYS() AS STRING, _
                               SLOTS() AS INTEGER) AS BOOLEAN
    IF KEY = "" THEN RETURN FALSE
    DIM SLOT AS INTEGER = KNOWNIDENTIFIERHASH(KEY) AND UBOUND(SLOTS)
    FOR PROBE AS INTEGER = 0 TO UBOUND(SLOTS)
        DIM KEYINDEX AS INTEGER = SLOTS(SLOT) - 1
        IF KEYINDEX < 0 THEN RETURN FALSE
        IF KEYS(KEYINDEX) = KEY THEN RETURN TRUE
        SLOT = (SLOT + 1) AND UBOUND(SLOTS)
    NEXT PROBE
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                       ADD STRING HASH SET KEY
'--------------------------------------------------------------------------------------------------
FUNCTION ADDSTRINGHASHSET(BYREF KEY AS STRING, KEYS() AS STRING, SLOTS() AS INTEGER, _
                          BYREF KEYCOUNT AS INTEGER, BYREF KEYCAPACITY AS INTEGER) AS BOOLEAN
    IF KEY = "" OR STRINGHASHSETCONTAINS(KEY, KEYS(), SLOTS()) THEN RETURN FALSE
    IF KEYCOUNT * 10 >= (UBOUND(SLOTS) + 1) * 7 THEN _
        RESIZESTRINGHASHSET(KEYS(), SLOTS(), KEYCOUNT, (UBOUND(SLOTS) + 1) * 2)
    IF KEYCOUNT >= KEYCAPACITY THEN
        KEYCAPACITY *= 2
        REDIM PRESERVE KEYS(KEYCAPACITY - 1)
    END IF
    DIM SLOT AS INTEGER = KNOWNIDENTIFIERHASH(KEY) AND UBOUND(SLOTS)
    DO WHILE SLOTS(SLOT) <> 0
        SLOT = (SLOT + 1) AND UBOUND(SLOTS)
    LOOP
    KEYS(KEYCOUNT) = KEY
    SLOTS(SLOT) = KEYCOUNT + 1
    KEYCOUNT += 1
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    APPEND INCLUDED IDENTIFIER
'--------------------------------------------------------------------------------------------------
SUB APPENDINCLUDEDIDENTIFIER(BYVAL IDENTIFIER AS STRING)
    DIM IDENTIFIERKEY AS STRING = UCASE(IDENTIFIER)
    DIM IDENTIFIERINDEX AS INTEGER = INCLUDEDIDENTIFIERCOUNT
    IF ADDSTRINGHASHSET(IDENTIFIERKEY, INCLUDEDIDENTIFIERKEYS(), _
                        INCLUDEDIDENTIFIERSLOTS(), INCLUDEDIDENTIFIERCOUNT, _
                        INCLUDEDIDENTIFIERCAPACITY) THEN
        IF UBOUND(INCLUDEDIDENTIFIERS) + 1 < INCLUDEDIDENTIFIERCAPACITY THEN _
            REDIM PRESERVE INCLUDEDIDENTIFIERS(INCLUDEDIDENTIFIERCAPACITY - 1)
        INCLUDEDIDENTIFIERS(IDENTIFIERINDEX) = IDENTIFIER
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     APPEND INCLUDED TYPE NAME
'--------------------------------------------------------------------------------------------------
SUB APPENDINCLUDEDTYPENAME(BYVAL TYPENAME AS STRING)
    DIM TYPEKEY AS STRING = UCASE(TYPENAME)
    IF ADDSTRINGHASHSET(TYPEKEY, INCLUDEDTYPENAMEKEYS(), INCLUDEDTYPENAMESLOTS(), _
                        INCLUDEDTYPENAMECOUNT, INCLUDEDTYPENAMECAPACITY) THEN _
        INCLUDEDTYPENAMES &= TYPEKEY & "|"
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    IDENTIFIER CACHE FILE PATH
'--------------------------------------------------------------------------------------------------
FUNCTION IDENTIFIERCACHEFILEPATH() AS STRING
    DIM MODULEPATH AS ZSTRING * 32768
    GETMODULEFILENAMEA(NULL, @MODULEPATH, 32768)
    DIM RESULT AS STRING = MODULEPATH
    RETURN LEFT(RESULT, INSTRREV(RESULT, "\")) & "hackit-identifier-cache.txt"
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                               CLEAR INCLUDED IDENTIFIER CACHE
'--------------------------------------------------------------------------------------------------
DECLARE SUB CLEARINCLUDETRAVERSALCACHE()
SUB CLEARINCLUDEDIDENTIFIERCACHE()
    SUSPENDEDIDENTIFIERCACHESIGNATURE = ""
    SUSPENDEDINCLUDEDTYPENAMES = ""
    INCLUDEDTYPENAMES = "|"
    INCLUDEDTYPENAMECOUNT = 0
    INCLUDEDTYPENAMECAPACITY = 256
    REDIM INCLUDEDTYPENAMEKEYS(INCLUDEDTYPENAMECAPACITY - 1)
    REDIM INCLUDEDTYPENAMESLOTS(1023)
    INCLUDEDIDENTIFIERCOUNT = 0
    INCLUDEDIDENTIFIERCAPACITY = 256
    REDIM INCLUDEDIDENTIFIERS(INCLUDEDIDENTIFIERCAPACITY - 1)
    REDIM INCLUDEDIDENTIFIERKEYS(INCLUDEDIDENTIFIERCAPACITY - 1)
    REDIM INCLUDEDIDENTIFIERSLOTS(1023)
    INCLUDEDVARIABLETYPECOUNT = 0
    REDIM INCLUDEDVARIABLEIDENTIFIERS(63)
    REDIM INCLUDEDVARIABLETYPES(63)
    INCLUDEDTYPEMEMBERCOUNT = 0
    INCLUDEDTYPEMEMBERCAPACITY = 128
    REDIM INCLUDEDTYPEMEMBEROWNERS(127)
    REDIM INCLUDEDTYPEMEMBERNAMES(127)
    REDIM INCLUDEDTYPEMEMBERKEYS(127)
    REDIM INCLUDEDTYPEMEMBERSLOTS(511)
    CLEARINCLUDETRAVERSALCACHE()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                             SUSPEND INCLUDED IDENTIFIER CACHE
'--------------------------------------------------------------------------------------------------
SUB SUSPENDINCLUDEDIDENTIFIERCACHE()
    IF ACTIVEIDENTIFIERCACHESIGNATURE = "" OR _
       ACTIVEIDENTIFIERCACHESIGNATURE = "|" THEN EXIT SUB
    SUSPENDEDIDENTIFIERCACHESIGNATURE = ACTIVEIDENTIFIERCACHESIGNATURE
    SUSPENDEDINCLUDEDTYPENAMES = INCLUDEDTYPENAMES
    SUSPENDEDINCLUDEDIDENTIFIERCOUNT = INCLUDEDIDENTIFIERCOUNT
    SUSPENDEDINCLUDEDTYPENAMECOUNT = INCLUDEDTYPENAMECOUNT
    SUSPENDEDINCLUDEDVARIABLETYPECOUNT = INCLUDEDVARIABLETYPECOUNT
    SUSPENDEDINCLUDEDTYPEMEMBERCOUNT = INCLUDEDTYPEMEMBERCOUNT
    INCLUDEDIDENTIFIERCOUNT = 0
    INCLUDEDTYPENAMECOUNT = 0
    INCLUDEDVARIABLETYPECOUNT = 0
    INCLUDEDTYPEMEMBERCOUNT = 0
    INCLUDEDTYPENAMES = "|"
    ACTIVEIDENTIFIERCACHESIGNATURE = ""
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 CLEAR INCLUDE TRAVERSAL CACHE
'--------------------------------------------------------------------------------------------------
SUB CLEARINCLUDETRAVERSALCACHE()
    KNOWNIDENTIFIERINCLUDEPATHCOUNT = 0
    KNOWNIDENTIFIERINCLUDEPATHCAPACITY = 64
    REDIM KNOWNIDENTIFIERINCLUDEPATHKEYS(KNOWNIDENTIFIERINCLUDEPATHCAPACITY - 1)
    REDIM KNOWNIDENTIFIERINCLUDEPATHSLOTS(255)
    KNOWNIDENTIFIERFAILEDINCLUDECOUNT = 0
    KNOWNIDENTIFIERFAILEDINCLUDECAPACITY = 64
    REDIM KNOWNIDENTIFIERFAILEDINCLUDEKEYS(KNOWNIDENTIFIERFAILEDINCLUDECAPACITY - 1)
    REDIM KNOWNIDENTIFIERFAILEDINCLUDESLOTS(255)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                              DRAW WAIT STATUS
'--------------------------------------------------------------------------------------------------
SUB DRAWWAITSTATUS(BYVAL MESSAGE AS STRING)
    SETCURSORTOSTATUSBAR()
    COLOR STATUSBARFG, STATUSBARBG
    PRINT LEFT("  " & MESSAGE & SPACE(SCREENCOLS), SCREENCOLS);
    COLOR NORMALFG, NORMALBG
END SUB

'--------------------------------------------------------------------------------------------------
'                                                              CURRENT DIRECT INCLUDE SIGNATURE
'--------------------------------------------------------------------------------------------------
DECLARE FUNCTION PARSEINCLUDE(BYVAL ROWTEXT AS STRING) AS STRING
DECLARE FUNCTION RESOLVEINCLUDE(BYVAL INCLUDENAME AS STRING, _
                                BYVAL SOURCEDIRECTORY AS STRING) AS STRING
DECLARE FUNCTION ACTIVESOURCEDIRECTORY() AS STRING

FUNCTION CANONICALINCLUDEIDENTITY(BYVAL INCLUDENAME AS STRING, _
                                  BYVAL SOURCEDIRECTORY AS STRING) AS STRING
    DIM INCLUDEPATH AS STRING = RESOLVEINCLUDE(INCLUDENAME, SOURCEDIRECTORY)
    IF INCLUDEPATH = "" THEN
        DIM NORMALIZEDSOURCE AS STRING = UCASE(SOURCEDIRECTORY)
        FOR CHARACTERINDEX AS INTEGER = 0 TO LEN(NORMALIZEDSOURCE) - 1
            IF NORMALIZEDSOURCE[CHARACTERINDEX] = 47 THEN NORMALIZEDSOURCE[CHARACTERINDEX] = 92
        NEXT CHARACTERINDEX
        DIM NORMALIZEDNAME AS STRING = UCASE(INCLUDENAME)
        FOR CHARACTERINDEX AS INTEGER = 0 TO LEN(NORMALIZEDNAME) - 1
            IF NORMALIZEDNAME[CHARACTERINDEX] = 47 THEN NORMALIZEDNAME[CHARACTERINDEX] = 92
        NEXT CHARACTERINDEX
        RETURN "UNRESOLVED:" & NORMALIZEDSOURCE & CHR(1) & NORMALIZEDNAME
    END IF
    DIM NORMALIZEDPATH AS STRING = UCASE(INCLUDEPATH)
    FOR CHARACTERINDEX AS INTEGER = 0 TO LEN(NORMALIZEDPATH) - 1
        IF NORMALIZEDPATH[CHARACTERINDEX] = 47 THEN NORMALIZEDPATH[CHARACTERINDEX] = 92
    NEXT CHARACTERINDEX
    DIM INCPOSITION AS INTEGER = INSTR(NORMALIZEDPATH, "\INC\")
    IF INCPOSITION > 0 THEN
        DIM INSTALLROOT AS STRING = LEFT(NORMALIZEDPATH, INCPOSITION - 1)
        DIM ROOTNAME AS STRING = MID(INSTALLROOT, INSTRREV(INSTALLROOT, "\") + 1)
        IF INSTR(INSTALLROOT, "FREEBASIC") > 0 OR LEFT(ROOTNAME, 3) = "FBC" THEN _
            RETURN "FBC:" & MID(NORMALIZEDPATH, INCPOSITION + 5)
    END IF
    RETURN NORMALIZEDPATH
END FUNCTION

FUNCTION CURRENTDIRECTINCLUDESIGNATURE() AS STRING
    DIM INCLUDENAMES() AS STRING : REDIM INCLUDENAMES(7)
    DIM INCLUDECOUNT AS INTEGER
    DIM SOURCEDIRECTORY AS STRING = ACTIVESOURCEDIRECTORY()
    FOR ROW AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
        DIM INCLUDENAME AS STRING = PARSEINCLUDE(BUFFERTEXT(ROW))
        IF INCLUDENAME = "" THEN CONTINUE FOR
        DIM INCLUDEIDENTITY AS STRING = _
            CANONICALINCLUDEIDENTITY(INCLUDENAME, SOURCEDIRECTORY)
        DIM DUPLICATE AS BOOLEAN
        FOR INCLUDEINDEX AS INTEGER = 0 TO INCLUDECOUNT - 1
            IF INCLUDENAMES(INCLUDEINDEX) = INCLUDEIDENTITY THEN
                DUPLICATE = TRUE
                EXIT FOR
            END IF
        NEXT INCLUDEINDEX
        IF DUPLICATE THEN CONTINUE FOR
        IF INCLUDECOUNT > UBOUND(INCLUDENAMES) THEN _
            REDIM PRESERVE INCLUDENAMES(UBOUND(INCLUDENAMES) * 2 + 1)
        INCLUDENAMES(INCLUDECOUNT) = INCLUDEIDENTITY
        INCLUDECOUNT += 1
    NEXT ROW
    DIM SIGNATURE AS STRING = "|"
    FOR INCLUDEINDEX AS INTEGER = 0 TO INCLUDECOUNT - 1
        SIGNATURE &= INCLUDENAMES(INCLUDEINDEX) & "|"
    NEXT INCLUDEINDEX
    RETURN SIGNATURE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 FIND IDENTIFIER CACHE SECTION
'--------------------------------------------------------------------------------------------------
FUNCTION FINDIDENTIFIERCACHESECTION(BYREF SIGNATURE AS STRING) AS INTEGER
    FOR SECTIONINDEX AS INTEGER = 0 TO IDENTIFIERCACHESECTIONCOUNT - 1
        IF IDENTIFIERCACHESECTIONSIGNATURES(SECTIONINDEX) = SIGNATURE THEN RETURN SECTIONINDEX
    NEXT SECTIONINDEX
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                     UPDATE OR INSERT IDENTIFIER CACHE SECTION
'--------------------------------------------------------------------------------------------------
SUB UPSERTIDENTIFIERCACHESECTION(BYVAL SIGNATURE AS STRING, BYVAL RECORDS AS STRING)
    DIM SECTIONINDEX AS INTEGER = FINDIDENTIFIERCACHESECTION(SIGNATURE)
    IF SECTIONINDEX < 0 THEN
        IF IDENTIFIERCACHESECTIONCOUNT >= IDENTIFIERCACHESECTIONCAPACITY THEN
            IDENTIFIERCACHESECTIONCAPACITY *= 2
            REDIM PRESERVE IDENTIFIERCACHESECTIONSIGNATURES(IDENTIFIERCACHESECTIONCAPACITY - 1)
            REDIM PRESERVE IDENTIFIERCACHESECTIONRECORDS(IDENTIFIERCACHESECTIONCAPACITY - 1)
        END IF
        SECTIONINDEX = IDENTIFIERCACHESECTIONCOUNT
        IDENTIFIERCACHESECTIONCOUNT += 1
    END IF
    IDENTIFIERCACHESECTIONSIGNATURES(SECTIONINDEX) = SIGNATURE
    IDENTIFIERCACHESECTIONRECORDS(SECTIONINDEX) = RECORDS
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               REMOVE IDENTIFIER CACHE SECTION
'--------------------------------------------------------------------------------------------------
SUB REMOVEIDENTIFIERCACHESECTION(BYREF SIGNATURE AS STRING)
    DIM SECTIONINDEX AS INTEGER = FINDIDENTIFIERCACHESECTION(SIGNATURE)
    IF SECTIONINDEX < 0 THEN EXIT SUB
    FOR MOVEINDEX AS INTEGER = SECTIONINDEX TO IDENTIFIERCACHESECTIONCOUNT - 2
        IDENTIFIERCACHESECTIONSIGNATURES(MOVEINDEX) = _
            IDENTIFIERCACHESECTIONSIGNATURES(MOVEINDEX + 1)
        IDENTIFIERCACHESECTIONRECORDS(MOVEINDEX) = _
            IDENTIFIERCACHESECTIONRECORDS(MOVEINDEX + 1)
    NEXT MOVEINDEX
    IDENTIFIERCACHESECTIONCOUNT -= 1
    IDENTIFIERCACHESECTIONSIGNATURES(IDENTIFIERCACHESECTIONCOUNT) = ""
    IDENTIFIERCACHESECTIONRECORDS(IDENTIFIERCACHESECTIONCOUNT) = ""
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                PARSE IDENTIFIER CACHE RECORDS
'--------------------------------------------------------------------------------------------------
SUB PARSEIDENTIFIERCACHERECORDS(BYREF RECORDS AS STRING)
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(RECORDS)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, RECORDS, CHR(10))
        IF LINEEND = 0 THEN LINEEND = LEN(RECORDS) + 1
        DIM CACHELINE AS STRING = MID(RECORDS, LINESTART, LINEEND - LINESTART)
        LINESTART = LINEEND + 1
        IF RIGHT(CACHELINE, 1) = CHR(13) THEN _
            CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
        IF LEN(CACHELINE) < 3 ORELSE MID(CACHELINE, 2, 1) <> CHR(9) THEN CONTINUE DO
        DIM FIRSTSEPARATOR AS INTEGER = INSTR(3, CACHELINE, CHR(9))
        SELECT CASE LEFT(CACHELINE, 1)
            CASE "I"
                APPENDINCLUDEDIDENTIFIER(MID(CACHELINE, 3))
            CASE "T"
                APPENDINCLUDEDTYPENAME(MID(CACHELINE, 3))
            CASE "M"
                IF FIRSTSEPARATOR > 0 THEN _
                    APPENDTYPEMEMBER(MID(CACHELINE, 3, FIRSTSEPARATOR - 3), _
                                     MID(CACHELINE, FIRSTSEPARATOR + 1), TRUE)
            CASE "V"
                IF FIRSTSEPARATOR > 0 THEN _
                    APPENDVARIABLETYPE(MID(CACHELINE, 3, FIRSTSEPARATOR - 3), _
                                       MID(CACHELINE, FIRSTSEPARATOR + 1), TRUE)
        END SELECT
    LOOP
END SUB

'--------------------------------------------------------------------------------------------------
'                                                             SERIALIZE ACTIVE IDENTIFIER CACHE
'--------------------------------------------------------------------------------------------------
FUNCTION SERIALIZEACTIVEIDENTIFIERCACHE() AS STRING
    DIM RECORDLENGTH AS INTEGER
    FOR INDEX AS INTEGER = 0 TO INCLUDEDIDENTIFIERCOUNT - 1
        RECORDLENGTH += LEN(INCLUDEDIDENTIFIERS(INDEX)) + 3
    NEXT INDEX
    DIM NAMESTART AS INTEGER = 2
    DO WHILE NAMESTART <= LEN(INCLUDEDTYPENAMES)
        DIM NAMEEND AS INTEGER = INSTR(NAMESTART, INCLUDEDTYPENAMES, "|")
        IF NAMEEND = 0 THEN EXIT DO
        RECORDLENGTH += NAMEEND - NAMESTART + 3
        NAMESTART = NAMEEND + 1
    LOOP
    FOR INDEX AS INTEGER = 0 TO INCLUDEDTYPEMEMBERCOUNT - 1
        RECORDLENGTH += LEN(INCLUDEDTYPEMEMBEROWNERS(INDEX)) + _
                        LEN(INCLUDEDTYPEMEMBERNAMES(INDEX)) + 4
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO INCLUDEDVARIABLETYPECOUNT - 1
        RECORDLENGTH += LEN(INCLUDEDVARIABLEIDENTIFIERS(INDEX)) + _
                        LEN(INCLUDEDVARIABLETYPES(INDEX)) + 4
    NEXT INDEX
    DIM RECORDS AS STRING = SPACE(RECORDLENGTH)
    DIM RECORDPOSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO INCLUDEDIDENTIFIERCOUNT - 1
        DIM RECORDLINE AS STRING = "I" & CHR(9) & INCLUDEDIDENTIFIERS(INDEX) & CHR(10)
        MID(RECORDS, RECORDPOSITION, LEN(RECORDLINE)) = RECORDLINE
        RECORDPOSITION += LEN(RECORDLINE)
    NEXT INDEX
    NAMESTART = 2
    DO WHILE NAMESTART <= LEN(INCLUDEDTYPENAMES)
        DIM NAMEEND AS INTEGER = INSTR(NAMESTART, INCLUDEDTYPENAMES, "|")
        IF NAMEEND = 0 THEN EXIT DO
        DIM RECORDLINE AS STRING = "T" & CHR(9) & _
            MID(INCLUDEDTYPENAMES, NAMESTART, NAMEEND - NAMESTART) & CHR(10)
        MID(RECORDS, RECORDPOSITION, LEN(RECORDLINE)) = RECORDLINE
        RECORDPOSITION += LEN(RECORDLINE)
        NAMESTART = NAMEEND + 1
    LOOP
    FOR INDEX AS INTEGER = 0 TO INCLUDEDTYPEMEMBERCOUNT - 1
        DIM RECORDLINE AS STRING = "M" & CHR(9) & INCLUDEDTYPEMEMBEROWNERS(INDEX) & CHR(9) & _
                                   INCLUDEDTYPEMEMBERNAMES(INDEX) & CHR(10)
        MID(RECORDS, RECORDPOSITION, LEN(RECORDLINE)) = RECORDLINE
        RECORDPOSITION += LEN(RECORDLINE)
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO INCLUDEDVARIABLETYPECOUNT - 1
        DIM RECORDLINE AS STRING = "V" & CHR(9) & INCLUDEDVARIABLEIDENTIFIERS(INDEX) & CHR(9) & _
                                   INCLUDEDVARIABLETYPES(INDEX) & CHR(10)
        MID(RECORDS, RECORDPOSITION, LEN(RECORDLINE)) = RECORDLINE
        RECORDPOSITION += LEN(RECORDLINE)
    NEXT INDEX
    RETURN RECORDS
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                       INVALIDATE ACTIVE IDENTIFIER COLLECTION
'--------------------------------------------------------------------------------------------------
SUB INVALIDATEACTIVEIDENTIFIERCOLLECTION(BYVAL INVALIDATESYNTAX AS BOOLEAN = TRUE)
    KNOWNIDENTIFIERSINITIALIZED = FALSE
    KNOWNIDENTIFIERSBUFFERID = 0
    KNOWNIDENTIFIERSLASTDECLARATIONROW = -2
    IF INVALIDATESYNTAX THEN INVALIDATESYNTAXCACHE()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    LOAD IDENTIFIER CACHE FILE
'--------------------------------------------------------------------------------------------------
DECLARE FUNCTION FILEPATHISFILE(BYVAL PATHNAME AS STRING) AS BOOLEAN
FUNCTION LOADIDENTIFIERCACHEFILE() AS BOOLEAN
    IF IDENTIFIERCACHEFILEINDEXED THEN RETURN TRUE
    DIM CACHEPATH AS STRING = IDENTIFIERCACHEFILEPATH()
    IF NOT FILEPATHISFILE(CACHEPATH) THEN RETURN FALSE
    DIM FILEHANDLE AS INTEGER = FREEFILE
    IF OPEN(CACHEPATH FOR BINARY ACCESS READ AS #FILEHANDLE) <> 0 THEN RETURN FALSE
    DRAWWAITSTATUS("LOADING SYNTAX CACHE FROM FILE...")
    DIM CACHECONTENT AS STRING = SPACE(LOF(FILEHANDLE))
    IF LEN(CACHECONTENT) > 0 THEN GET #FILEHANDLE, , CACHECONTENT
    CLOSE #FILEHANDLE
    IF CACHECONTENT = "" THEN RETURN FALSE
    DIM LINESTART AS INTEGER = 1
    DIM LINEEND AS INTEGER = INSTR(LINESTART, CACHECONTENT, CHR(10))
    IF LINEEND = 0 THEN LINEEND = LEN(CACHECONTENT) + 1
    DIM CACHELINE AS STRING = MID(CACHECONTENT, LINESTART, LINEEND - LINESTART)
    IF RIGHT(CACHELINE, 1) = CHR(13) THEN CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
    IF CACHELINE <> "HACKIT_IDENTIFIER_CACHE_V2" THEN RETURN FALSE
    LINESTART = LINEEND + 1
    DIM SECTIONOPEN AS BOOLEAN
    DO WHILE LINESTART <= LEN(CACHECONTENT)
        LINEEND = INSTR(LINESTART, CACHECONTENT, CHR(10))
        IF LINEEND = 0 THEN LINEEND = LEN(CACHECONTENT) + 1
        CACHELINE = MID(CACHECONTENT, LINESTART, LINEEND - LINESTART)
        IF RIGHT(CACHELINE, 1) = CHR(13) THEN _
            CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
        IF LEFT(CACHELINE, 2) = "R" & CHR(9) THEN
            IF SECTIONOPEN OR LEN(CACHELINE) < 3 THEN RETURN FALSE
            SECTIONOPEN = TRUE
        ELSEIF CACHELINE = "E" THEN
            IF NOT SECTIONOPEN THEN RETURN FALSE
            SECTIONOPEN = FALSE
        ELSEIF NOT SECTIONOPEN ANDALSO CACHELINE <> "" THEN
            RETURN FALSE
        ELSEIF SECTIONOPEN THEN
            IF LEN(CACHELINE) < 3 OR MID(CACHELINE, 2, 1) <> CHR(9) THEN RETURN FALSE
            DIM RECORDSEPARATOR AS INTEGER = INSTR(3, CACHELINE, CHR(9))
            SELECT CASE LEFT(CACHELINE, 1)
                CASE "I", "T"
                    IF LEN(CACHELINE) < 3 THEN RETURN FALSE
                CASE "M", "V"
                    IF RECORDSEPARATOR < 4 OR RECORDSEPARATOR = LEN(CACHELINE) THEN RETURN FALSE
                CASE ELSE
                    RETURN FALSE
            END SELECT
        END IF
        LINESTART = LINEEND + 1
    LOOP
    IF SECTIONOPEN THEN RETURN FALSE
    IDENTIFIERCACHESECTIONCOUNT = 0
    IDENTIFIERCACHESECTIONCAPACITY = 16
    REDIM IDENTIFIERCACHESECTIONSIGNATURES(IDENTIFIERCACHESECTIONCAPACITY - 1)
    REDIM IDENTIFIERCACHESECTIONRECORDS(IDENTIFIERCACHESECTIONCAPACITY - 1)
    LINESTART = INSTR(CACHECONTENT, CHR(10)) + 1
    IF LINESTART = 1 THEN LINESTART = LEN(CACHECONTENT) + 1
    DIM SECTIONSIGNATURE AS STRING
    DIM SECTIONRECORDSTART AS INTEGER
    SECTIONOPEN = FALSE
    DO WHILE LINESTART <= LEN(CACHECONTENT)
        LINEEND = INSTR(LINESTART, CACHECONTENT, CHR(10))
        IF LINEEND = 0 THEN LINEEND = LEN(CACHECONTENT) + 1
        CACHELINE = MID(CACHECONTENT, LINESTART, LINEEND - LINESTART)
        IF RIGHT(CACHELINE, 1) = CHR(13) THEN _
            CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
        IF LEFT(CACHELINE, 2) = "R" & CHR(9) THEN
            SECTIONSIGNATURE = MID(CACHELINE, 3)
            SECTIONRECORDSTART = LINEEND + 1
            SECTIONOPEN = TRUE
        ELSEIF CACHELINE = "E" THEN
            IF SECTIONOPEN THEN
                DIM SECTIONRECORDS AS STRING = _
                    MID(CACHECONTENT, SECTIONRECORDSTART, LINESTART - SECTIONRECORDSTART)
                UPSERTIDENTIFIERCACHESECTION(SECTIONSIGNATURE, SECTIONRECORDS)
            END IF
            SECTIONOPEN = FALSE
        END IF
        LINESTART = LINEEND + 1
    LOOP
    IDENTIFIERCACHEFILEINDEXED = TRUE
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                           COLLECT AND PERSIST ACTIVE IDENTIFIER CACHE SECTION
'--------------------------------------------------------------------------------------------------
DECLARE FUNCTION COLLECTBUFFERINCLUDEIDENTIFIERS() AS BOOLEAN
DECLARE FUNCTION SAVEIDENTIFIERCACHEFILE() AS BOOLEAN
FUNCTION COLLECTANDPERSISTACTIVEIDENTIFIERCACHE(BYREF SIGNATURE AS STRING) AS BOOLEAN
    DIM CACHEFILEEXISTED AS BOOLEAN = FILEPATHISFILE(IDENTIFIERCACHEFILEPATH())
    IF NOT LOADIDENTIFIERCACHEFILE() ANDALSO CACHEFILEEXISTED THEN RETURN FALSE
    DIM PREVIOUSACTIVESIGNATURE AS STRING = ACTIVEIDENTIFIERCACHESIGNATURE
    DIM PREVIOUSACTIVERECORDS AS STRING = SERIALIZEACTIVEIDENTIFIERCACHE()
    DIM PREVIOUSSECTIONINDEX AS INTEGER = FINDIDENTIFIERCACHESECTION(SIGNATURE)
    DIM PREVIOUSSECTIONRECORDS AS STRING
    IF PREVIOUSSECTIONINDEX >= 0 THEN _
        PREVIOUSSECTIONRECORDS = IDENTIFIERCACHESECTIONRECORDS(PREVIOUSSECTIONINDEX)
    CLEARINCLUDEDIDENTIFIERCACHE()
    DECLAREDTYPENAMES = "|"
    PATHSEARCHCANCELLED = FALSE
    DIM COLLECTIONSUCCEEDED AS BOOLEAN = COLLECTBUFFERINCLUDEIDENTIFIERS()
    IF COLLECTIONSUCCEEDED ANDALSO NOT PATHSEARCHCANCELLED THEN
        DIM NEWRECORDS AS STRING = SERIALIZEACTIVEIDENTIFIERCACHE()
        UPSERTIDENTIFIERCACHESECTION(SIGNATURE, NEWRECORDS)
        IF SAVEIDENTIFIERCACHEFILE() THEN
            ACTIVEIDENTIFIERCACHESIGNATURE = SIGNATURE
            INVALIDATEACTIVEIDENTIFIERCOLLECTION()
            RETURN TRUE
        END IF
        IF PREVIOUSSECTIONINDEX >= 0 THEN
            UPSERTIDENTIFIERCACHESECTION(SIGNATURE, PREVIOUSSECTIONRECORDS)
        ELSE
            REMOVEIDENTIFIERCACHESECTION(SIGNATURE)
        END IF
    END IF
    CLEARINCLUDEDIDENTIFIERCACHE()
    IF PREVIOUSACTIVESIGNATURE = SIGNATURE THEN
        PARSEIDENTIFIERCACHERECORDS(PREVIOUSACTIVERECORDS)
        ACTIVEIDENTIFIERCACHESIGNATURE = PREVIOUSACTIVESIGNATURE
    ELSE
        ACTIVEIDENTIFIERCACHESIGNATURE = ""
    END IF
    INVALIDATEACTIVEIDENTIFIERCOLLECTION()
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             ACTIVATE IDENTIFIER CACHE SECTION
'--------------------------------------------------------------------------------------------------
DECLARE SUB DEACTIVATEIDENTIFIERCACHE(BYVAL INVALIDATECOLLECTION AS BOOLEAN = TRUE)
FUNCTION ACTIVATEIDENTIFIERCACHEFORACTIVEBUFFER( _
    BYVAL INVALIDATESYNTAX AS BOOLEAN = TRUE) AS BOOLEAN
    IF NOT IDENTIFIERCOMPLETIONENABLED THEN RETURN FALSE
    DIM SIGNATURE AS STRING = CURRENTDIRECTINCLUDESIGNATURE()
    IF ACTIVEIDENTIFIERCACHESIGNATURE = SIGNATURE THEN RETURN TRUE
    IF SUSPENDEDIDENTIFIERCACHESIGNATURE = SIGNATURE THEN
        INCLUDEDIDENTIFIERCOUNT = SUSPENDEDINCLUDEDIDENTIFIERCOUNT
        INCLUDEDTYPENAMECOUNT = SUSPENDEDINCLUDEDTYPENAMECOUNT
        INCLUDEDVARIABLETYPECOUNT = SUSPENDEDINCLUDEDVARIABLETYPECOUNT
        INCLUDEDTYPEMEMBERCOUNT = SUSPENDEDINCLUDEDTYPEMEMBERCOUNT
        INCLUDEDTYPENAMES = SUSPENDEDINCLUDEDTYPENAMES
        ACTIVEIDENTIFIERCACHESIGNATURE = SIGNATURE
        SUSPENDEDIDENTIFIERCACHESIGNATURE = ""
        SUSPENDEDINCLUDEDTYPENAMES = ""
        INVALIDATEACTIVEIDENTIFIERCOLLECTION(INVALIDATESYNTAX)
        RETURN TRUE
    END IF
    IF SIGNATURE = "|" THEN
        SUSPENDINCLUDEDIDENTIFIERCACHE()
        ACTIVEIDENTIFIERCACHESIGNATURE = SIGNATURE
        INVALIDATEACTIVEIDENTIFIERCOLLECTION(INVALIDATESYNTAX)
        RETURN TRUE
    END IF
    DIM CACHEFILEEXISTED AS BOOLEAN = FILEPATHISFILE(IDENTIFIERCACHEFILEPATH())
    IF NOT LOADIDENTIFIERCACHEFILE() ANDALSO CACHEFILEEXISTED THEN
        DEACTIVATEIDENTIFIERCACHE(INVALIDATESYNTAX)
        RETURN FALSE
    END IF
    DIM SECTIONINDEX AS INTEGER = FINDIDENTIFIERCACHESECTION(SIGNATURE)
    IF SECTIONINDEX < 0 THEN
        CLEARINCLUDEDIDENTIFIERCACHE()
        ACTIVEIDENTIFIERCACHESIGNATURE = SIGNATURE
        INVALIDATEACTIVEIDENTIFIERCOLLECTION(INVALIDATESYNTAX)
        RETURN FALSE
    END IF
    CLEARINCLUDEDIDENTIFIERCACHE()
    DRAWWAITSTATUS("ACTIVATING SYNTAX CACHE...")
    PARSEIDENTIFIERCACHERECORDS(IDENTIFIERCACHESECTIONRECORDS(SECTIONINDEX))
    ACTIVEIDENTIFIERCACHESIGNATURE = SIGNATURE
    INVALIDATEACTIVEIDENTIFIERCOLLECTION(INVALIDATESYNTAX)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                          DEACTIVATE INCLUDED IDENTIFIER CACHE
'--------------------------------------------------------------------------------------------------
SUB DEACTIVATEIDENTIFIERCACHE(BYVAL INVALIDATECOLLECTION AS BOOLEAN = TRUE)
    IF ACTIVEIDENTIFIERCACHESIGNATURE = "" ANDALSO _
       INCLUDEDIDENTIFIERCOUNT = 0 ANDALSO INCLUDEDTYPENAMECOUNT = 0 ANDALSO _
       INCLUDEDTYPEMEMBERCOUNT = 0 ANDALSO INCLUDEDVARIABLETYPECOUNT = 0 THEN EXIT SUB
    IF ACTIVEIDENTIFIERCACHESIGNATURE <> "" ANDALSO _
       ACTIVEIDENTIFIERCACHESIGNATURE <> "|" ANDALSO _
       (INCLUDEDIDENTIFIERCOUNT > 0 ORELSE INCLUDEDTYPENAMECOUNT > 0 ORELSE _
        INCLUDEDTYPEMEMBERCOUNT > 0 ORELSE INCLUDEDVARIABLETYPECOUNT > 0) THEN
        SUSPENDINCLUDEDIDENTIFIERCACHE()
    ELSE
        INCLUDEDIDENTIFIERCOUNT = 0
        INCLUDEDTYPENAMECOUNT = 0
        INCLUDEDVARIABLETYPECOUNT = 0
        INCLUDEDTYPEMEMBERCOUNT = 0
        INCLUDEDTYPENAMES = "|"
    END IF
    ACTIVEIDENTIFIERCACHESIGNATURE = ""
    IF INVALIDATECOLLECTION THEN
        INVALIDATEACTIVEIDENTIFIERCOLLECTION()
    ELSE
        KNOWNIDENTIFIERSINITIALIZED = FALSE
        KNOWNIDENTIFIERSBUFFERID = 0
        KNOWNIDENTIFIERSLASTDECLARATIONROW = -2
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                           SYNCHRONIZE ACTIVE IDENTIFIER CACHE
'--------------------------------------------------------------------------------------------------
SUB SYNCHRONIZEACTIVEIDENTIFIERCACHE(BYVAL INVALIDATESYNTAX AS BOOLEAN)
    IF IDENTIFIERCOMPLETIONENABLED THEN
        ACTIVATEIDENTIFIERCACHEFORACTIVEBUFFER(INVALIDATESYNTAX)
    ELSE
        DEACTIVATEIDENTIFIERCACHE(INVALIDATESYNTAX)
    END IF
    IDENTIFIERCACHESYNCPENDING = FALSE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    SAVE IDENTIFIER CACHE FILE
'--------------------------------------------------------------------------------------------------
FUNCTION SAVEIDENTIFIERCACHEFILE() AS BOOLEAN
    DIM CACHEPATH AS STRING = IDENTIFIERCACHEFILEPATH()
    DIM TEMPPATH AS STRING = CACHEPATH & ".tmp"
    IF FILEPATHISFILE(TEMPPATH) THEN KILL TEMPPATH
    DIM FILEHANDLE AS INTEGER = FREEFILE
    IF OPEN(TEMPPATH FOR OUTPUT ACCESS WRITE AS #FILEHANDLE) <> 0 THEN RETURN FALSE
    DRAWWAITSTATUS("SAVING SYNTAX CACHE TO FILE...")
    PRINT #FILEHANDLE, "HACKIT_IDENTIFIER_CACHE_V2"
    FOR SECTIONINDEX AS INTEGER = 0 TO IDENTIFIERCACHESECTIONCOUNT - 1
        PRINT #FILEHANDLE, "R" & CHR(9) & _
                           IDENTIFIERCACHESECTIONSIGNATURES(SECTIONINDEX)
        DIM RECORDS AS STRING = IDENTIFIERCACHESECTIONRECORDS(SECTIONINDEX)
        DIM LINESTART AS INTEGER = 1
        DO WHILE LINESTART <= LEN(RECORDS)
            DIM LINEEND AS INTEGER = INSTR(LINESTART, RECORDS, CHR(10))
            IF LINEEND = 0 THEN LINEEND = LEN(RECORDS) + 1
            DIM RECORDLINE AS STRING = MID(RECORDS, LINESTART, LINEEND - LINESTART)
            IF RIGHT(RECORDLINE, 1) = CHR(13) THEN _
                RECORDLINE = LEFT(RECORDLINE, LEN(RECORDLINE) - 1)
            PRINT #FILEHANDLE, RECORDLINE
            LINESTART = LINEEND + 1
        LOOP
        PRINT #FILEHANDLE, "E"
    NEXT SECTIONINDEX
    CLOSE #FILEHANDLE
    IF MOVEFILEEXA(STRPTR(TEMPPATH), STRPTR(CACHEPATH), _
                   MOVEFILE_REPLACE_EXISTING OR MOVEFILE_WRITE_THROUGH) = 0 THEN
        IF FILEPATHISFILE(TEMPPATH) THEN KILL TEMPPATH
        RETURN FALSE
    END IF
    IDENTIFIERCACHEFILEINDEXED = TRUE
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      DRAIN INCLUDE CACHE KEYS
'--------------------------------------------------------------------------------------------------
SUB DRAININCLUDECACHEKEYS()
    DO WHILE MULTIKEY(SCESCAPE) OR MULTIKEY(SCCONTROL) OR _
             MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) OR MULTIKEY(SCI)
        SLEEP 1
    LOOP
    FLUSHCONSOLEINPUTBUFFER(CONSOLEINPUTHANDLE)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        COLLECT DECLARED TYPES
'--------------------------------------------------------------------------------------------------
SUB COLLECTDECLAREDTYPES(BYREF TYPENAMES AS STRING)
    TYPENAMES = INCLUDEDTYPENAMES
    DIM INENUM AS BOOLEAN
    FOR ROW AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
        DIM SUPPRESSAPPEND AS BOOLEAN = _
            IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
            ROW = IDENTIFIERDECLARATIONEDITROW
        COLLECTROWDECLAREDIDENTIFIERS(BUFFERTEXT(ROW), TYPENAMES, INENUM, FALSE, _
                                      SUPPRESSAPPEND)
    NEXT ROW
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 ROW CAN CHANGE DECLARED TYPES
'--------------------------------------------------------------------------------------------------
FUNCTION ROWDECLARESTYPE(BYREF ROWTEXT AS STRING) AS BOOLEAN
    DIM CODETEXT AS STRING = LTRIM(DECLARATIONCODETEXT(ROWTEXT))
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    IF TOKENKEY = "END" THEN
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
        TOKENKEY = UCASE(TOKEN)
        RETURN TOKENKEY = "TYPE" ORELSE TOKENKEY = "ENUM" ORELSE TOKENKEY = "UNION"
    END IF
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC" OR _
             TOKENKEY = "DECLARE" OR TOKENKEY = "EXPORT" OR TOKENKEY = "EXTERN" OR _
             TOKENKEY = "OVERLOAD"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
        TOKENKEY = UCASE(TOKEN)
    LOOP
    RETURN TOKENKEY = "TYPE" ORELSE TOKENKEY = "ENUM" ORELSE TOKENKEY = "UNION"
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         TEXT CONTAINS BRACKET
'--------------------------------------------------------------------------------------------------
FUNCTION TEXTCONTAINSBRACKET(BYREF TEXT AS CONST STRING) AS BOOLEAN
    FOR TEXTINDEX AS INTEGER = 0 TO LEN(TEXT) - 1
        SELECT CASE TEXT[TEXTINDEX]
            CASE 40, 41, 91, 93, 123, 125
                RETURN TRUE
        END SELECT
    NEXT TEXTINDEX
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     DECLARED TYPE NAME EXISTS
'--------------------------------------------------------------------------------------------------
FUNCTION DECLAREDTYPENAMEEXISTS(BYREF TYPENAME AS STRING) AS BOOLEAN
    IF INCLUDEDTYPENAMECOUNT > 0 ANDALSO _
       STRINGHASHSETCONTAINS(TYPENAME, INCLUDEDTYPENAMEKEYS(), _
                            INCLUDEDTYPENAMESLOTS()) THEN RETURN TRUE
    DIM ACTIVETYPESTART AS INTEGER = LEN(INCLUDEDTYPENAMES)
    RETURN INSTR(ACTIVETYPESTART, DECLAREDTYPENAMES, "|" & TYPENAME & "|") > 0
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                      COLLECT MEMBER NAMES FOR STRUCTURE STYLE
'--------------------------------------------------------------------------------------------------
SUB COLLECTSTRUCTURESTYLEMEMBERS(BYVAL ROW AS INTEGER, BYREF STRUCTUREKIND AS STRING, _
                                 NAMES() AS STRING, BYREF NAMECOUNT AS INTEGER)
    NAMECOUNT = 0
    REDIM NAMES(0)
    IF STRUCTUREKIND <> "TYPE" ANDALSO STRUCTUREKIND <> "UNION" THEN EXIT SUB
    DIM ACTION AS INTEGER
    DIM ROWKIND AS STRING
    DIM ROWNAME AS STRING
    IF GETSTRUCTUREDECLARATION(BUFFERTEXT(ROW), ACTION, ROWKIND, ROWNAME) THEN EXIT SUB
    DIM NAMECAPACITY AS INTEGER = 8
    REDIM NAMES(NAMECAPACITY - 1)
    COLLECTSTRUCTUREMEMBERNAMES(BUFFERTEXT(ROW), STRUCTUREKIND, NAMES(), _
                                NAMECOUNT, NAMECAPACITY)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  ACTIVE STRUCTURE KIND AT ROW
'--------------------------------------------------------------------------------------------------
FUNCTION ACTIVESTRUCTUREKINDATROW(BYVAL ROW AS INTEGER) AS STRING
    DIM STRUCTUREKIND AS STRING
    FOR CHECKROW AS INTEGER = 0 TO ROW - 1
        DIM ACTION AS INTEGER
        DIM ROWKIND AS STRING
        DIM ROWNAME AS STRING
        IF NOT GETSTRUCTUREDECLARATION(BUFFERTEXT(CHECKROW), ACTION, ROWKIND, ROWNAME) THEN _
            CONTINUE FOR
        IF ACTION = 1 ANDALSO STRUCTUREKIND = "" THEN
            STRUCTUREKIND = ROWKIND
        ELSEIF ACTION = -1 ANDALSO ROWKIND = STRUCTUREKIND THEN
            STRUCTUREKIND = ""
        END IF
    NEXT CHECKROW
    RETURN STRUCTUREKIND
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        BUILD SYNTAX STYLE ROW
'--------------------------------------------------------------------------------------------------
SUB BUILDSYNTAXSTYLEROW(BYVAL ROW AS INTEGER, BYREF STRUCTUREKIND AS STRING)
    DIM ROWLENGTH AS INTEGER = LEN(BUFFERTEXT(ROW))
    SYNTAXSTYLEROWS(ROW) = STRING(ROWLENGTH, 0)
    DIM INTENTACTION AS INTEGER
    DIM INTENTKIND AS STRING
    DIM INTENTTYPENAME AS STRING
    GETSTRUCTUREDECLARATION(BUFFERTEXT(ROW), INTENTACTION, INTENTKIND, INTENTTYPENAME)
    DIM ROWPTR AS UBYTE PTR = STRPTR(BUFFERTEXT(ROW))
    DIM STYLEPTR AS UBYTE PTR = STRPTR(SYNTAXSTYLEROWS(ROW))
    DIM PREPROCESSROW AS BOOLEAN = ISPREPROCESSORROW(ROWPTR, ROWLENGTH)
    DIM STRUCTUREMEMBERNAMES() AS STRING
    DIM STRUCTUREMEMBERCOUNT AS INTEGER
    COLLECTSTRUCTURESTYLEMEMBERS(ROW, STRUCTUREKIND, STRUCTUREMEMBERNAMES(), _
                                 STRUCTUREMEMBERCOUNT)
    DIM COL AS INTEGER
    DO WHILE COL < ROWLENGTH
        DIM TEXTBYTE AS UBYTE = ROWPTR[COL]
        IF TEXTBYTE = 34 THEN
            DIM STRINGSTART AS INTEGER = COL
            COL += 1
            DO WHILE COL < ROWLENGTH
                IF ROWPTR[COL] = 34 THEN
                    IF COL + 1 < ROWLENGTH ANDALSO ROWPTR[COL + 1] = 34 THEN
                        COL += 2
                        CONTINUE DO
                    END IF
                    COL += 1
                    EXIT DO
                END IF
                COL += 1
            LOOP
            FOR STYLECOL AS INTEGER = STRINGSTART TO COL - 1
                STYLEPTR[STYLECOL] = 3
            NEXT STYLECOL
            CONTINUE DO
        END IF
        IF TEXTBYTE = 39 THEN
            FOR STYLECOL AS INTEGER = COL TO ROWLENGTH - 1
                STYLEPTR[STYLECOL] = 5
            NEXT STYLECOL
            EXIT DO
        END IF
        IF PREPROCESSROW ANDALSO TEXTBYTE = 35 THEN
            DIM PREPROCESSSTART AS INTEGER = COL
            COL += 1
            DIM PREPROCESSNAMESTART AS INTEGER = COL
            DO WHILE COL < ROWLENGTH ANDALSO ISIDENTIFIERCHAR(ROWPTR[COL])
                COL += 1
            LOOP
            DIM PREPROCESSNAME AS STRING = _
                UCASE(MID(BUFFERTEXT(ROW), PREPROCESSNAMESTART + 1, _
                          COL - PREPROCESSNAMESTART))
            IF TOKENINNAMELIST(PREPROCESSNAME, PREPROCESSORNAMES) THEN
                FOR STYLECOL AS INTEGER = PREPROCESSSTART TO COL - 1
                    STYLEPTR[STYLECOL] = 7
                NEXT STYLECOL
            END IF
            CONTINUE DO
        END IF
        IF ISIDENTIFIERSTART(TEXTBYTE) THEN
            DIM TOKENSTART AS INTEGER = COL
            COL += 1
            DO WHILE COL < ROWLENGTH ANDALSO ISIDENTIFIERCHAR(ROWPTR[COL])
                COL += 1
            LOOP
            DIM TOKENTEXT AS STRING = MID(BUFFERTEXT(ROW), TOKENSTART + 1, COL - TOKENSTART)
            DIM TOKEN AS STRING = UCASE(TOKENTEXT)
            DIM TOKENSTYLE AS UBYTE
            DIM PREVIOUSTEXTCOL AS INTEGER = TOKENSTART - 1
            DO WHILE PREVIOUSTEXTCOL >= 0 ANDALSO _
                     (ROWPTR[PREVIOUSTEXTCOL] = 9 OR ROWPTR[PREVIOUSTEXTCOL] = 32)
                PREVIOUSTEXTCOL -= 1
            LOOP
            DIM AFTERACCESSOPERATOR AS BOOLEAN = _
                PREVIOUSTEXTCOL >= 0 ANDALSO ROWPTR[PREVIOUSTEXTCOL] = 46
            DIM NEXTTEXTCOL AS INTEGER = COL
            DO WHILE NEXTTEXTCOL < ROWLENGTH ANDALSO _
                     (ROWPTR[NEXTTEXTCOL] = 9 OR ROWPTR[NEXTTEXTCOL] = 32)
                NEXTTEXTCOL += 1
            LOOP
            DIM HASOPENPAREN AS BOOLEAN = _
                NEXTTEXTCOL < ROWLENGTH ANDALSO ROWPTR[NEXTTEXTCOL] = 40
            DIM BUILTINTYPE AS BOOLEAN = _
                TOKENINNAMELIST(TOKEN, BUILTINTYPENAMES) OR _
                DECLAREDTYPENAMEEXISTS(TOKEN)
            DIM LANGUAGEKEYWORD AS BOOLEAN = TOKENINNAMELIST(TOKEN, KEYWORDNAMES)
            DIM NATIVEIDENTIFIER AS BOOLEAN = TOKENINNAMELIST(TOKEN, NATIVEIDENTIFIERNAMES)
            DIM STRUCTUREMEMBER AS BOOLEAN
            FOR MEMBERINDEX AS INTEGER = 0 TO STRUCTUREMEMBERCOUNT - 1
                IF UCASE(STRUCTUREMEMBERNAMES(MEMBERINDEX)) = TOKEN THEN
                    STRUCTUREMEMBER = TRUE
                    EXIT FOR
                END IF
            NEXT MEMBERINDEX
            IF TOKEN = "_" THEN
                TOKENSTYLE = 12
            ELSEIF AFTERACCESSOPERATOR THEN
                TOKENSTYLE = 11
            ELSEIF INTENTACTION = 1 ANDALSO TOKEN = UCASE(INTENTTYPENAME) THEN
                TOKENSTYLE = 8
                INTENTACTION = 0
            ELSEIF STRUCTUREMEMBER THEN
                TOKENSTYLE = 11
            ELSEIF TOKEN = "TRUE" ORELSE TOKEN = "FALSE" THEN
                TOKENSTYLE = 4
            ELSEIF NATIVEIDENTIFIER ANDALSO _
                   (HASOPENPAREN OR (NOT BUILTINTYPE ANDALSO NOT LANGUAGEKEYWORD)) THEN
                TOKENSTYLE = 9
            ELSEIF BUILTINTYPE THEN
                TOKENSTYLE = 8
            ELSEIF LANGUAGEKEYWORD THEN
                TOKENSTYLE = 10
            ELSE
                TOKENSTYLE = 11
            END IF
            FOR TOKENCOL AS INTEGER = TOKENSTART TO COL - 1
                STYLEPTR[TOKENCOL] = TOKENSTYLE
            NEXT TOKENCOL
            CONTINUE DO
        END IF
        DIM NUMBERBOUNDARY AS BOOLEAN = (COL = 0)
        IF COL > 0 THEN
            DIM PREVIOUSBYTE AS UBYTE = ROWPTR[COL - 1]
            NUMBERBOUNDARY = NOT (ISIDENTIFIERCHAR(PREVIOUSBYTE) OR PREVIOUSBYTE = 46)
        END IF
        DIM NUMERICSTART AS BOOLEAN
        SELECT CASE TEXTBYTE
            CASE 38, 43, 45, 46, 48 TO 57
                NUMERICSTART = TRUE
        END SELECT
        IF NUMBERBOUNDARY ANDALSO NUMERICSTART THEN
            DIM NUMBEREND AS INTEGER = NUMERICTOKENEND(ROWPTR, ROWLENGTH, COL)
            IF NUMBEREND > COL THEN
                FOR STYLECOL AS INTEGER = COL TO NUMBEREND - 1
                    STYLEPTR[STYLECOL] = 4
                NEXT STYLECOL
                COL = NUMBEREND
                CONTINUE DO
            END IF
        END IF
        SELECT CASE TEXTBYTE
            CASE 40, 41, 91, 93, 123, 125
                STYLEPTR[COL] = 2
            CASE 44, 58, 59
                STYLEPTR[COL] = 12
            CASE 38, 42, 43, 45, 46, 47, 60, 61, 62, 64, 92, 94
                STYLEPTR[COL] = 6
        END SELECT
        COL += 1
    LOOP
END SUB

'--------------------------------------------------------------------------------------------------
'                                                          BUILD VISIBLE REPLACE PREVIEW SYNTAX
'--------------------------------------------------------------------------------------------------
SUB BUILDVISIBLEPREVIEWSYNTAX()
    IF UBOUND(SYNTAXSTYLEROWS) <> UBOUND(BUFFERTEXT) THEN _
        REDIM SYNTAXSTYLEROWS(UBOUND(BUFFERTEXT))
    DIM LASTVISIBLEROW AS INTEGER = BUFFERTOP + VISIBLEROWS - 1
    IF LASTVISIBLEROW > UBOUND(BUFFERTEXT) THEN LASTVISIBLEROW = UBOUND(BUFFERTEXT)
    FOR ROW AS INTEGER = BUFFERTOP TO LASTVISIBLEROW
        DIM STRUCTUREKIND AS STRING
        BUILDSYNTAXSTYLEROW(ROW, STRUCTUREKIND)
    NEXT ROW
    REDIM BRACKETPAIRS(0)
    BRACKETPAIRCOUNT = 0
    ACTIVEBRACKETOPENROW = -1 : ACTIVEBRACKETOPENCOL = -1
    ACTIVEBRACKETCLOSEROW = -1 : ACTIVEBRACKETCLOSECOL = -1
    ACTIVEBRACKETCACHEROW = -2 : ACTIVEBRACKETCACHECOL = -2
    IF ACTIVEBUFFERINDEX >= 0 ANDALSO ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN _
        BRACKETCACHEBUFFERID = OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    SYNTAXCACHEENABLED = TRUE
    SYNTAXROWREFRESHPENDING = FALSE
    SYNTAXROWREFRESHROW = -1
    BRACKETCACHEVALID = TRUE
    SYNTAXCACHESTATECHANGED = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      BUILD BRACKET PAIR CACHE
'--------------------------------------------------------------------------------------------------
SUB BUILDBRACKETPAIRCACHE()
    DIM STACKROWS() AS INTEGER : REDIM STACKROWS(63)
    DIM STACKCOLS() AS INTEGER : REDIM STACKCOLS(63)
    DIM STACKCLOSERS() AS UBYTE : REDIM STACKCLOSERS(63)
    DIM STACKCOUNT AS INTEGER
    DIM PAIRCAPACITY AS INTEGER = 64
    REDIM BRACKETPAIRS(PAIRCAPACITY - 1)
    BRACKETPAIRCOUNT = 0
    FOR ROW AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
        DIM ROWLENGTH AS INTEGER = LEN(BUFFERTEXT(ROW))
        DIM ROWPTR AS UBYTE PTR = STRPTR(BUFFERTEXT(ROW))
        DIM STYLEPTR AS UBYTE PTR = STRPTR(SYNTAXSTYLEROWS(ROW))
        FOR COL AS INTEGER = 0 TO ROWLENGTH - 1
            IF STYLEPTR[COL] = 1 THEN STYLEPTR[COL] = 2
        NEXT COL
        FOR COL AS INTEGER = 0 TO ROWLENGTH - 1
            IF STYLEPTR[COL] <> 2 THEN CONTINUE FOR
            DIM TEXTBYTE AS UBYTE = ROWPTR[COL]
            DIM EXPECTEDCLOSER AS UBYTE
            SELECT CASE TEXTBYTE
                CASE 40 : EXPECTEDCLOSER = 41
                CASE 91 : EXPECTEDCLOSER = 93
                CASE 123: EXPECTEDCLOSER = 125
            END SELECT
            IF EXPECTEDCLOSER > 0 THEN
                IF STACKCOUNT > UBOUND(STACKROWS) THEN
                    REDIM PRESERVE STACKROWS(UBOUND(STACKROWS) * 2 + 1)
                    REDIM PRESERVE STACKCOLS(UBOUND(STACKCOLS) * 2 + 1)
                    REDIM PRESERVE STACKCLOSERS(UBOUND(STACKCLOSERS) * 2 + 1)
                END IF
                STACKROWS(STACKCOUNT) = ROW
                STACKCOLS(STACKCOUNT) = COL
                STACKCLOSERS(STACKCOUNT) = EXPECTEDCLOSER
                STACKCOUNT += 1
            ELSEIF STACKCOUNT > 0 ANDALSO STACKCLOSERS(STACKCOUNT - 1) = TEXTBYTE THEN
                IF BRACKETPAIRCOUNT >= PAIRCAPACITY THEN
                    PAIRCAPACITY *= 2
                    REDIM PRESERVE BRACKETPAIRS(PAIRCAPACITY - 1)
                END IF
                WITH BRACKETPAIRS(BRACKETPAIRCOUNT)
                    .OPENROW = STACKROWS(STACKCOUNT - 1)
                    .OPENCOL = STACKCOLS(STACKCOUNT - 1)
                    .CLOSEROW = ROW
                    .CLOSECOL = COL
                END WITH
                BRACKETPAIRCOUNT += 1
                STACKCOUNT -= 1
            END IF
        NEXT COL
    NEXT ROW
    FOR STACKINDEX AS INTEGER = 0 TO STACKCOUNT - 1
        DIM UNMATCHEDSTYLEPTR AS UBYTE PTR = _
            STRPTR(SYNTAXSTYLEROWS(STACKROWS(STACKINDEX)))
        UNMATCHEDSTYLEPTR[STACKCOLS(STACKINDEX)] = 1
    NEXT STACKINDEX
    IF BRACKETPAIRCOUNT = 0 THEN REDIM BRACKETPAIRS(0) _
                            ELSE REDIM PRESERVE BRACKETPAIRS(BRACKETPAIRCOUNT - 1)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                            BUILD SYNTAX CACHE
'--------------------------------------------------------------------------------------------------
SUB BUILDSYNTAXCACHE()
    IF IDENTIFIERCACHESYNCPENDING THEN SYNCHRONIZEACTIVEIDENTIFIERCACHE()
    DRAWWAITSTATUS("BUILDING SYNTAX CACHE...")
    DIM CURRENTBUFFERID AS ULONGINT = ACTIVEBUFFERID()
    CLEARKNOWNIDENTIFIERS()
    CLEARACTIVETYPERELATIONSHIPS()
    KNOWNIDENTIFIERSINITIALIZED = TRUE
    DECLAREDTYPENAMES = INCLUDEDTYPENAMES
    KNOWNIDENTIFIERSBUFFERID = CURRENTBUFFERID
    REDIM SYNTAXSTYLEROWS(UBOUND(BUFFERTEXT))
    COLLECTORDEREDDECLARATIONS(BUFFERTEXT(), UBOUND(BUFFERTEXT), FALSE, TRUE)
    KNOWNIDENTIFIERSLASTDECLARATIONROW = UBOUND(BUFFERTEXT)
    BUILDBRACKETPAIRCACHE()
    IF ACTIVEBUFFERINDEX >= 0 AND ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN _
        BRACKETCACHEBUFFERID = OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    ACTIVEBRACKETCACHEROW = -2
    ACTIVEBRACKETCACHECOL = -2
    SYNTAXCACHEENABLED = TRUE
    SYNTAXROWREFRESHPENDING = FALSE
    SYNTAXROWREFRESHROW = -1
    BRACKETCACHEVALID = TRUE
    SYNTAXCACHESTATECHANGED = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               UPDATE ACTIVE BRACKET HIGHLIGHT
'--------------------------------------------------------------------------------------------------
SUB UPDATEACTIVEBRACKETPAIR()
    IF BUFFERROW = ACTIVEBRACKETCACHEROW AND BUFFERCOL = ACTIVEBRACKETCACHECOL THEN EXIT SUB
    ACTIVEBRACKETCACHEROW = BUFFERROW
    ACTIVEBRACKETCACHECOL = BUFFERCOL
    ACTIVEBRACKETOPENROW = -1
    ACTIVEBRACKETOPENCOL = -1
    ACTIVEBRACKETCLOSEROW = -1
    ACTIVEBRACKETCLOSECOL = -1
    IF BUFFERROW < 0 OR BUFFERROW > UBOUND(BUFFERTEXT) OR BUFFERCOL <= 0 THEN EXIT SUB
    DIM BRACKETCOL AS INTEGER = BUFFERCOL - 1
    IF BRACKETCOL >= LEN(BUFFERTEXT(BUFFERROW)) THEN EXIT SUB
    DIM BRACKETBYTE AS UBYTE = BUFFERTEXT(BUFFERROW)[BRACKETCOL]
    IF BRACKETBYTE <> 40 AND BRACKETBYTE <> 41 AND _
       BRACKETBYTE <> 91 AND BRACKETBYTE <> 93 AND _
       BRACKETBYTE <> 123 AND BRACKETBYTE <> 125 THEN EXIT SUB
    FOR PAIRINDEX AS INTEGER = 0 TO BRACKETPAIRCOUNT - 1
        IF (BRACKETPAIRS(PAIRINDEX).OPENROW = BUFFERROW AND _
            BRACKETPAIRS(PAIRINDEX).OPENCOL = BRACKETCOL) OR _
           (BRACKETPAIRS(PAIRINDEX).CLOSEROW = BUFFERROW AND _
            BRACKETPAIRS(PAIRINDEX).CLOSECOL = BRACKETCOL) THEN
            ACTIVEBRACKETOPENROW = BRACKETPAIRS(PAIRINDEX).OPENROW
            ACTIVEBRACKETOPENCOL = BRACKETPAIRS(PAIRINDEX).OPENCOL
            ACTIVEBRACKETCLOSEROW = BRACKETPAIRS(PAIRINDEX).CLOSEROW
            ACTIVEBRACKETCLOSECOL = BRACKETPAIRS(PAIRINDEX).CLOSECOL
            EXIT FOR
        END IF
    NEXT PAIRINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     SYNTAX DISPLAY FOREGROUND
'--------------------------------------------------------------------------------------------------
FUNCTION SYNTAXFOREGROUND(BYVAL ROW AS INTEGER, BYVAL COL AS INTEGER, _
                          BYVAL TEXTFG AS INTEGER, BYVAL TEXTBG AS INTEGER) AS INTEGER
    DIM RESULTFG AS INTEGER = TEXTFG
    IF (ROW = ACTIVEBRACKETOPENROW AND COL = ACTIVEBRACKETOPENCOL) OR _
       (ROW = ACTIVEBRACKETCLOSEROW AND COL = ACTIVEBRACKETCLOSECOL) THEN
        RESULTFG = BRACKETHIGHLIGHTFG
    ELSEIF ROW >= 0 ANDALSO ROW <= UBOUND(SYNTAXSTYLEROWS) THEN
        IF COL >= 0 ANDALSO COL < LEN(SYNTAXSTYLEROWS(ROW)) THEN
            DIM SYNTAXSTYLE AS INTEGER = SYNTAXSTYLEROWS(ROW)[COL]
            IF SYNTAXSTYLE = 1 THEN RESULTFG = BRACKETPAIRMISSINGFG
            IF SYNTAXSTYLE = 2 THEN RESULTFG = BRACKETSFG
            IF SYNTAXSTYLE = 3 THEN RESULTFG = STRINGSFG
            IF SYNTAXSTYLE = 4 THEN RESULTFG = NUMBERSFG
            IF SYNTAXSTYLE = 5 THEN RESULTFG = COMMENTSFG
            IF SYNTAXSTYLE = 6 THEN RESULTFG = OPERATORSFG
            IF SYNTAXSTYLE = 7 THEN RESULTFG = PREPROCESSFG
            IF SYNTAXSTYLE = 8 THEN RESULTFG = TYPESFG
            IF SYNTAXSTYLE = 9 THEN RESULTFG = NATIVEIDENTIFIERSFG
            IF SYNTAXSTYLE = 10 THEN RESULTFG = KEYWORDSFG
            IF SYNTAXSTYLE = 11 THEN RESULTFG = USERIDENTIFIERSFG
            IF SYNTAXSTYLE = 12 THEN RESULTFG = STRUCTURALSFG
        END IF
    END IF
    IF RESULTFG = TEXTBG THEN RETURN TEXTFG
    RETURN RESULTFG
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                LINE CONTINUES WITH UNDERSCORE
'--------------------------------------------------------------------------------------------------
FUNCTION LINECONTINUES(ROWTEXT AS STRING) AS BOOLEAN
    DIM INSTRING AS BOOLEAN
    DIM CODEEND AS INTEGER = LEN(ROWTEXT)
    DIM TEXTINDEX AS INTEGER = 1
    DO WHILE TEXTINDEX <= LEN(ROWTEXT)
        DIM TEXTCHAR AS STRING = MID(ROWTEXT, TEXTINDEX, 1)
        IF TEXTCHAR = CHR(34) THEN
            IF INSTRING AND TEXTINDEX < LEN(ROWTEXT) AND _
                MID(ROWTEXT, TEXTINDEX + 1, 1) = CHR(34) THEN
                    TEXTINDEX += 1
            ELSE
                INSTRING = NOT INSTRING
            END IF
        ELSEIF TEXTCHAR = "'" AND NOT INSTRING THEN
            CODEEND = TEXTINDEX - 1
            EXIT DO
        END IF
        TEXTINDEX += 1
    LOOP
    DIM CODETEXT AS STRING = RTRIM(LEFT(ROWTEXT, CODEEND))
    RETURN LEN(CODETEXT) > 0 AND RIGHT(CODETEXT, 1) = "_"
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    APPLY DISPLAY INDENT MARKS
'--------------------------------------------------------------------------------------------------
FUNCTION DISPLAYINDENTMARKS(ROW AS INTEGER, ROWTEXT AS STRING, DISPLAYTEXT AS STRING, _
                            LEFTCOL AS INTEGER) AS STRING
    DIM RESULT AS STRING = DISPLAYTEXT
    IF TABSPACES <= 0 OR LEN(RESULT) = 0 THEN RETURN RESULT
    DIM LEADINGSPACES AS INTEGER
    DO WHILE LEADINGSPACES < LEN(ROWTEXT)
        IF MID(ROWTEXT, LEADINGSPACES + 1, 1) <> " " THEN EXIT DO
        LEADINGSPACES += 1
    LOOP
    DIM PARTIALCONTINUATIONMARK AS BOOLEAN
    IF ROW > 0 THEN
        IF LINECONTINUES(BUFFERTEXT(ROW - 1)) THEN
            DIM CHAINSTARTROW AS INTEGER = ROW - 1
            DO WHILE CHAINSTARTROW > 0
                IF NOT LINECONTINUES(BUFFERTEXT(CHAINSTARTROW - 1)) THEN EXIT DO
                CHAINSTARTROW -= 1
            LOOP
            DIM CHAINENDROW AS INTEGER = CHAINSTARTROW
            DO WHILE CHAINENDROW < UBOUND(BUFFERTEXT)
                IF NOT LINECONTINUES(BUFFERTEXT(CHAINENDROW)) THEN EXIT DO
                CHAINENDROW += 1
            LOOP
            IF CHAINENDROW < UBOUND(BUFFERTEXT) THEN
                DIM AFTERCHAINLEADINGSPACES AS INTEGER
                DO WHILE AFTERCHAINLEADINGSPACES < LEN(BUFFERTEXT(CHAINENDROW + 1))
                    IF MID(BUFFERTEXT(CHAINENDROW + 1), AFTERCHAINLEADINGSPACES + 1, 1) <> " " _
                        THEN EXIT DO
                    AFTERCHAINLEADINGSPACES += 1
                LOOP
                IF AFTERCHAINLEADINGSPACES > LEADINGSPACES THEN _                                   ' ALLOWS A GUIDE ONE SPACE BEFORE A DEEPER BODY
                    PARTIALCONTINUATIONMARK = TRUE
                IF AFTERCHAINLEADINGSPACES <= LEADINGSPACES THEN                                    ' PRESERVES GUIDES ONLY WHEN A DEEPER BODY FOLLOWS
                    DIM CHAINLEADINGSPACES AS INTEGER
                    DO WHILE CHAINLEADINGSPACES < LEN(BUFFERTEXT(CHAINSTARTROW))
                        IF MID(BUFFERTEXT(CHAINSTARTROW), CHAINLEADINGSPACES + 1, 1) <> " " THEN _
                            EXIT DO
                        CHAINLEADINGSPACES += 1
                    LOOP
                    DIM STRUCTURALSPACES AS INTEGER = CHAINLEADINGSPACES
                    IF AFTERCHAINLEADINGSPACES > STRUCTURALSPACES THEN _
                        STRUCTURALSPACES = AFTERCHAINLEADINGSPACES
                    IF STRUCTURALSPACES < LEADINGSPACES THEN LEADINGSPACES = STRUCTURALSPACES
                END IF
            END IF
        END IF
    END IF
    DIM LASTMARKCOL AS INTEGER = LEADINGSPACES - TABSPACES
    IF PARTIALCONTINUATIONMARK THEN LASTMARKCOL += (TABSPACES - 1)
    FOR MARKCOL AS INTEGER = 0 TO LASTMARKCOL STEP TABSPACES
        DIM VISIBLEMARKCOL AS INTEGER = MARKCOL - LEFTCOL
        IF VISIBLEMARKCOL >= 0 AND VISIBLEMARKCOL < LEN(RESULT) THEN _
            MID(RESULT, VISIBLEMARKCOL + 1, 1) = IDM
    NEXT MARKCOL
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 PRINT DISPLAY TEXT WITH MARKS
'--------------------------------------------------------------------------------------------------
SUB PRINTDISPLAYTEXT(BYVAL ROW AS INTEGER, DISPLAYTEXT AS STRING, ROWTEXT AS STRING, _
                     STARTCOL AS INTEGER, _
                     TEXTFG AS INTEGER, TEXTBG AS INTEGER, _
                     MARKFG AS INTEGER, MARKBG AS INTEGER)
    DIM DISPLAYINDEX AS INTEGER
    DO WHILE DISPLAYINDEX < LEN(DISPLAYTEXT)
        DIM ABSOLUTECOL AS INTEGER = STARTCOL + DISPLAYINDEX
        DIM ISINDENTMARK AS BOOLEAN
        ISINDENTMARK = MID(DISPLAYTEXT, DISPLAYINDEX + 1, 1) = IDM AND _
                       ABSOLUTECOL >= 0 AND ABSOLUTECOL < LEN(ROWTEXT) AND _
                       MID(ROWTEXT, ABSOLUTECOL + 1, 1) = " "
        DIM DISPLAYFG AS INTEGER = SYNTAXFOREGROUND(ROW, ABSOLUTECOL, TEXTFG, TEXTBG)
        DIM RUNEND AS INTEGER = DISPLAYINDEX + 1
        DO WHILE RUNEND < LEN(DISPLAYTEXT)
            DIM RUNABSOLUTECOL AS INTEGER = STARTCOL + RUNEND
            DIM RUNISINDENTMARK AS BOOLEAN
            RUNISINDENTMARK = MID(DISPLAYTEXT, RUNEND + 1, 1) = IDM AND _
                              RUNABSOLUTECOL >= 0 AND RUNABSOLUTECOL < LEN(ROWTEXT) AND _
                              MID(ROWTEXT, RUNABSOLUTECOL + 1, 1) = " "
            IF RUNISINDENTMARK <> ISINDENTMARK THEN EXIT DO
            IF NOT ISINDENTMARK AND _
                SYNTAXFOREGROUND(ROW, RUNABSOLUTECOL, TEXTFG, TEXTBG) <> DISPLAYFG THEN EXIT DO
            RUNEND += 1
        LOOP
        IF ISINDENTMARK THEN COLOR MARKFG, MARKBG ELSE COLOR DISPLAYFG, TEXTBG
        PRINT MID(DISPLAYTEXT, DISPLAYINDEX + 1, RUNEND - DISPLAYINDEX);
        DISPLAYINDEX = RUNEND
    LOOP
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               DRAW MULTI-SELECTION EDITOR ROW
'--------------------------------------------------------------------------------------------------
SUB DRAWMULTISELECTIONEDITORROW(BYVAL ROW AS INTEGER, BYVAL VISIBLEPART AS STRING, _
                                BYVAL ROWFG AS INTEGER, BYVAL ROWBG AS INTEGER, _
                                BYREF HEADBG AS INTEGER, BYREF TAILBG AS INTEGER, _
                                BYREF FIRSTVISIBLEMATCH AS INTEGER)
    DIM MATCHSTYLE() AS INTEGER
    IF LEN(VISIBLEPART) > 0 THEN
        REDIM MATCHSTYLE(LEN(VISIBLEPART) - 1)
        FOR VISIBLEINDEX AS INTEGER = 0 TO UBOUND(MATCHSTYLE)
            MATCHSTYLE(VISIBLEINDEX) = -1
        NEXT VISIBLEINDEX
        DIM RANGEROWLEFT AS INTEGER
        DIM RANGEROWRIGHT AS INTEGER
        IF GETFINDRANGEROW(ROW, RANGEROWLEFT, RANGEROWRIGHT) THEN
            DIM VISIBLERANGELEFT AS INTEGER = RANGEROWLEFT - BUFFERLEFT
            DIM VISIBLERANGERIGHT AS INTEGER = RANGEROWRIGHT - BUFFERLEFT - 1
            IF VISIBLERANGELEFT < 0 THEN VISIBLERANGELEFT = 0
            IF VISIBLERANGERIGHT > UBOUND(MATCHSTYLE) THEN _
                VISIBLERANGERIGHT = UBOUND(MATCHSTYLE)
            FOR STYLECOL AS INTEGER = VISIBLERANGELEFT TO VISIBLERANGERIGHT
                MATCHSTYLE(STYLECOL) = -2
            NEXT STYLECOL
        END IF
        DIM MATCHSCAN AS INTEGER = FIRSTVISIBLEMATCH
        DO WHILE MATCHSCAN < MULTISELECTIONCOUNT
            IF MULTISELECTIONS(MATCHSCAN).BUFFERROW <> ROW THEN EXIT DO
            DIM VISIBLELEFT AS INTEGER
            VISIBLELEFT = MULTISELECTIONS(MATCHSCAN).LEFTCOL - BUFFERLEFT
            DIM VISIBLERIGHT AS INTEGER
            VISIBLERIGHT = MULTISELECTIONS(MATCHSCAN).RIGHTCOL - BUFFERLEFT - 1
            IF VISIBLELEFT < 0 THEN VISIBLELEFT = 0
            IF VISIBLERIGHT > UBOUND(MATCHSTYLE) THEN VISIBLERIGHT = UBOUND(MATCHSTYLE)
            IF VISIBLELEFT <= VISIBLERIGHT THEN
                FOR STYLECOL AS INTEGER = VISIBLELEFT TO VISIBLERIGHT
                    IF MATCHSCAN = ACTIVEMULTISELECTION OR _
                        MATCHSTYLE(STYLECOL) <> ACTIVEMULTISELECTION THEN _
                        MATCHSTYLE(STYLECOL) = MATCHSCAN
                NEXT STYLECOL
            END IF
            MATCHSCAN += 1
        LOOP
        FIRSTVISIBLEMATCH = MATCHSCAN
    END IF
    DIM VISIBLEINDEX AS INTEGER
    DO WHILE VISIBLEINDEX < LEN(VISIBLEPART)
        DIM MATCHINDEX AS INTEGER = MATCHSTYLE(VISIBLEINDEX)
        DIM RUNEND AS INTEGER = VISIBLEINDEX + 1
        DO WHILE RUNEND < LEN(VISIBLEPART)
            IF MATCHSTYLE(RUNEND) <> MATCHINDEX THEN EXIT DO
            RUNEND += 1
        LOOP
        DIM RUNFG AS INTEGER
        DIM RUNBG AS INTEGER
        IF MATCHINDEX >= 0 AND MATCHINDEX = ACTIVEMULTISELECTION THEN
            RUNFG = SELECTEDFOREGROUND(ROWFG, SELECTIONFG)
            RUNBG = SELECTIONBG
        ELSEIF MATCHINDEX >= 0 THEN
            IF FINDREPLACEWORKFLOW THEN
                IF REPLACEMETHOD = "ALL" THEN
                    RUNFG = SELECTEDFOREGROUND(ROWFG, REPSELECTIONFG)
                    RUNBG = REPSELECTIONBG
                ELSEIF REPLACEMETHOD = "RNG" AND _
                    MATCHISINFINDRANGE(MULTISELECTIONS(MATCHINDEX).BUFFERROW, _
                                       MULTISELECTIONS(MATCHINDEX).LEFTCOL, _
                                       MULTISELECTIONS(MATCHINDEX).RIGHTCOL) THEN
                    RUNFG = SELECTEDFOREGROUND(ROWFG, REPSELECTIONFG)
                    RUNBG = REPSELECTIONBG
                ELSE
                    RUNFG = SELECTEDFOREGROUND(ROWFG, MULSELECTIONFG)
                    RUNBG = MULSELECTIONBG
                END IF
            ELSEIF FINDRANGEACTIVE THEN
                RUNFG = SELECTEDFOREGROUND(ROWFG, REPSELECTIONFG)
                RUNBG = REPSELECTIONBG
            ELSE
                RUNFG = SELECTEDFOREGROUND(ROWFG, MULSELECTIONFG)
                RUNBG = MULSELECTIONBG
            END IF
        ELSEIF MATCHINDEX = -2 THEN
            RUNFG = SELECTEDFOREGROUND(ROWFG, PRESELECTIONFG)
            RUNBG = PRESELECTIONBG
        ELSE
            RUNFG = ROWFG
            RUNBG = ROWBG
        END IF
        PRINTDISPLAYTEXT(ROW, MID(VISIBLEPART, VISIBLEINDEX + 1, RUNEND - VISIBLEINDEX), _
                         BUFFERTEXT(ROW), BUFFERLEFT + VISIBLEINDEX, RUNFG, RUNBG, _
                         INDENTMARKFG, RUNBG)
        VISIBLEINDEX = RUNEND
    LOOP
    IF NOT FINDRANGEACTIVE THEN
        HEADBG = ROWBG
        TAILBG = ROWBG
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      DRAW SELECTED EDITOR ROW
'--------------------------------------------------------------------------------------------------
SUB DRAWSELECTEDEDITORROW(BYVAL ROW AS INTEGER, BYVAL VISIBLEPART AS STRING, _
                          BYVAL ROWFG AS INTEGER, BYVAL HEADBG AS INTEGER, BYVAL TAILBG AS INTEGER)
    DIM SELECTSTART AS INTEGER
    DIM SELECTWIDTH AS INTEGER
    IF SELECTMODE = "BLK" THEN
        SELECTSTART = SELECTLEFT - BUFFERLEFT
        SELECTWIDTH = SELECTRIGHT - SELECTLEFT
    ELSEIF ROW = SELECTTOP THEN
        SELECTSTART = SELECTLEFT - BUFFERLEFT
        IF ROW = SELECTBOTTOM THEN
            SELECTWIDTH = SELECTRIGHT - SELECTLEFT
        ELSE
            SELECTWIDTH = VISIBLECOLS - SELECTSTART + 1
        END IF
    ELSEIF ROW < SELECTBOTTOM THEN
        SELECTSTART = 0
        SELECTWIDTH = VISIBLECOLS + 1
    ELSE
        SELECTSTART = 0
        SELECTWIDTH = SELECTRIGHT - BUFFERLEFT
    END IF
    IF SELECTSTART < 0 THEN
        SELECTWIDTH += SELECTSTART
        SELECTSTART = 0
    END IF
    IF SELECTWIDTH < 0 THEN SELECTWIDTH = 0
    DIM SELECTPARTL AS STRING = LEFT(VISIBLEPART, SELECTSTART)
    DIM SELECTPARTM AS STRING = MID(VISIBLEPART, SELECTSTART + 1, SELECTWIDTH)
    DIM SELECTPARTR AS STRING = MID(VISIBLEPART, SELECTSTART + SELECTWIDTH + 1)
    PRINTDISPLAYTEXT(ROW, SELECTPARTL, BUFFERTEXT(ROW), BUFFERLEFT, _
                     ROWFG, HEADBG, INDENTMARKFG, INDENTMARKBG)
    PRINTDISPLAYTEXT(ROW, SELECTPARTM, BUFFERTEXT(ROW), BUFFERLEFT + SELECTSTART, _
                     SELECTEDFOREGROUND(ROWFG, SELECTIONFG), SELECTIONBG, _
                     INDENTMARKFG, SELECTIONBG)
    PRINTDISPLAYTEXT(ROW, SELECTPARTR, BUFFERTEXT(ROW), BUFFERLEFT + SELECTSTART + SELECTWIDTH, _
                     ROWFG, TAILBG, INDENTMARKFG, INDENTMARKBG)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          DRAW EDITOR ROW TAIL
'--------------------------------------------------------------------------------------------------
SUB DRAWEDITORROWTAIL(BYVAL ROW AS INTEGER, BYVAL VISIBLEPART AS STRING, _
                      BYVAL PILCROWMARK AS STRING, BYVAL RIGHTMARK AS STRING, _
                      BYVAL ROWFG AS INTEGER, BYVAL TAILBG AS INTEGER, BYVAL SELROW AS INTEGER)
    IF RIGHTMARK = " " THEN
        DIM TAILCELLCOUNT AS INTEGER = VISIBLECOLS - LEN(VISIBLEPART) + 1
        DIM TAILSTARTCOL AS INTEGER = BUFFERLEFT + LEN(VISIBLEPART)
        DIM TAILRANGELEFT AS INTEGER
        DIM TAILRANGERIGHT AS INTEGER
        DIM TAILHASRANGE AS BOOLEAN
        IF FINDRANGEACTIVE AND FINDRANGEMODE = "BLK" THEN _
            TAILHASRANGE = GETFINDRANGEROW(ROW, TAILRANGELEFT, TAILRANGERIGHT)
        DIM TAILSTYLE AS INTEGER
        DIM TAILCOL AS INTEGER = TAILSTARTCOL
        IF TAILHASRANGE AND TAILCOL >= TAILRANGELEFT AND TAILCOL < TAILRANGERIGHT THEN
            TAILSTYLE = 2
            COLOR SELECTEDFOREGROUND(PILCROWMARKFG, PRESELECTIONFG), PRESELECTIONBG
        ELSEIF SELECTMODE = "BLK" AND SELROW AND _
            TAILCOL >= SELECTLEFT AND TAILCOL < SELECTRIGHT THEN
            TAILSTYLE = 1
            COLOR SELECTEDFOREGROUND(PILCROWMARKFG, SELECTIONFG), SELECTIONBG
        ELSE
            COLOR PILCROWMARKFG, TAILBG
        END IF
        PRINT PILCROWMARK;
        DIM TAILINDEX AS INTEGER = 1
        DO WHILE TAILINDEX < TAILCELLCOUNT
            TAILCOL = TAILSTARTCOL + TAILINDEX
            DIM RUNSTYLE AS INTEGER
            RUNSTYLE = 0
            IF TAILHASRANGE AND TAILCOL >= TAILRANGELEFT AND TAILCOL < TAILRANGERIGHT THEN
                RUNSTYLE = 2
            ELSEIF SELECTMODE = "BLK" AND SELROW AND _
                TAILCOL >= SELECTLEFT AND TAILCOL < SELECTRIGHT THEN
                RUNSTYLE = 1
            END IF
            DIM TAILRUNEND AS INTEGER = TAILINDEX + 1
            DO WHILE TAILRUNEND < TAILCELLCOUNT
                DIM RUNCOL AS INTEGER = TAILSTARTCOL + TAILRUNEND
                DIM NEXTSTYLE AS INTEGER
                NEXTSTYLE = 0
                IF TAILHASRANGE AND RUNCOL >= TAILRANGELEFT AND RUNCOL < TAILRANGERIGHT THEN
                    NEXTSTYLE = 2
                ELSEIF SELECTMODE = "BLK" AND SELROW AND _
                    RUNCOL >= SELECTLEFT AND RUNCOL < SELECTRIGHT THEN
                    NEXTSTYLE = 1
                END IF
                IF NEXTSTYLE <> RUNSTYLE THEN EXIT DO
                TAILRUNEND += 1
            LOOP
            SELECT CASE RUNSTYLE
                CASE 1: COLOR SELECTEDFOREGROUND(ROWFG, SELECTIONFG), SELECTIONBG
                CASE 2: COLOR SELECTEDFOREGROUND(ROWFG, PRESELECTIONFG), PRESELECTIONBG
                CASE ELSE: COLOR ROWFG, TAILBG
            END SELECT
            PRINT SPACE(TAILRUNEND - TAILINDEX);
            TAILINDEX = TAILRUNEND
        LOOP
    ELSE
        COLOR ROWFG, TAILBG
        DIM OVERFLOWFILL AS INTEGER = VISIBLECOLS - LEN(VISIBLEPART)
        IF OVERFLOWFILL > 0 THEN PRINT SPACE(OVERFLOWFILL);
    END IF
    COLOR SCROLLARROWFG, TAILBG
    PRINT RIGHTMARK;
    COLOR GUTTERFG, GUTTERBG
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          DRAW EDITOR ROW BODY
'--------------------------------------------------------------------------------------------------
SUB DRAWEDITORROWBODY(BYVAL ROW AS INTEGER, BYVAL LINES AS INTEGER, _
                      BYVAL HASSELECT AS INTEGER, BYREF FIRSTVISIBLEMATCH AS INTEGER)
    DIM LEFTMARK    AS STRING
    DIM VISIBLEPART AS STRING
    DIM PILCROWMARK AS STRING
    DIM RIGHTPART   AS STRING
    DIM RIGHTMARK   AS STRING
    IF ROW <= LINES THEN
        VISIBLEPART = MID(BUFFERTEXT(ROW), BUFFERLEFT + 1, VISIBLECOLS + 1)
        RIGHTPART   = MID(BUFFERTEXT(ROW), BUFFERLEFT + 1)
    ELSE
        VISIBLEPART = ""
        RIGHTPART   = ""
    END IF
    IF ROW <= LINES THEN
        PILCROWMARK = " "
        IF NOT BUFFERREADONLY THEN
            IF (LEN(RTRIM(VISIBLEPART)) < LEN(VISIBLEPART)) OR _
               (LEN(BUFFERTEXT(ROW)) = 0 AND BUFFERLEFT = 0) THEN PILCROWMARK = PCM _
                                                             ELSE PILCROWMARK = " "
        END IF
        IF BUFFERLEFT > 0                                THEN LEFTMARK    = SAL _
                                                         ELSE LEFTMARK    = " "
        IF LEN(RIGHTPART) > VISIBLECOLS                  THEN RIGHTMARK   = SAR _
                                                         ELSE RIGHTMARK   = " "
    ELSE
        PILCROWMARK = " "
        LEFTMARK    = " "
        RIGHTMARK   = " "
    END IF
    IF ROW <= LINES AND NOT BUFFERREADONLY THEN _
        VISIBLEPART = DISPLAYINDENTMARKS(ROW, BUFFERTEXT(ROW), VISIBLEPART, BUFFERLEFT)
    DIM ROWFG AS INTEGER = IIF(ROW = BUFFERROW AND HASSELECT = 0, CURRENTLINEFG, NORMALFG)
    DIM ROWBG AS INTEGER = IIF(ROW = BUFFERROW AND HASSELECT = 0, CURRENTLINEBG, NORMALBG)
    DIM ROWINDENTMARKFG AS INTEGER = IIF(ROW = BUFFERROW AND HASSELECT = 0, _
                                         CURRENTLINEFG, INDENTMARKFG)
    DIM ROWINDENTMARKBG AS INTEGER = IIF(ROW = BUFFERROW AND HASSELECT = 0, _
                                         ROWBG, INDENTMARKBG)
    DIM SELROW AS INTEGER
    IF NOT FINDRANGEACTIVE THEN
        SELROW = ((SELECTMODE = "LIN") OR (SELECTMODE = "BLK")) AND _
                  HASSELECT = 1 AND _
                  ROW >= SELECTTOP AND ROW <= SELECTBOTTOM
    END IF
    DIM SELHEAD AS INTEGER = (SELECTMODE = "LIN" AND  SELROW AND ( _
                             (ROW = SELECTTOP AND ROW < SELECTBOTTOM AND _
                              SELECTLEFT <= BUFFERLEFT) OR _
                             (ROW > SELECTTOP AND ROW < SELECTBOTTOM) OR _
                             (ROW = SELECTBOTTOM AND ROW > SELECTTOP AND _
                              (SELECTRIGHT > BUFFERLEFT OR _
                               (SELECTRIGHT = BUFFERLEFT AND SELECTLEFT > BUFFERLEFT)))))
    DIM HEADBG AS INTEGER = IIF(SELHEAD, _
                                SELECTIONBG, ROWBG)
    DIM TAILBG AS INTEGER = IIF(SELECTMODE = "LIN" AND SELROW AND _
                                ROW < SELECTBOTTOM, _
                                SELECTIONBG, ROWBG)
    IF FINDRANGEACTIVE AND FINDRANGEMODE = "LIN" AND _
        ROW >= FINDRANGETOP AND ROW <= FINDRANGEBOTTOM THEN
        DIM RANGEHEAD AS BOOLEAN
        RANGEHEAD = (ROW = FINDRANGETOP AND ROW < FINDRANGEBOTTOM AND _
                     FINDRANGELEFT <= BUFFERLEFT) OR _
                    (ROW > FINDRANGETOP AND ROW < FINDRANGEBOTTOM) OR _
                    (ROW = FINDRANGEBOTTOM AND ROW > FINDRANGETOP AND _
                     FINDRANGERIGHT > BUFFERLEFT)
        HEADBG = IIF(RANGEHEAD, PRESELECTIONBG, ROWBG)
        TAILBG = IIF(ROW < FINDRANGEBOTTOM, PRESELECTIONBG, ROWBG)
    END IF
    SETCURSORTOSTART(ROW)
    COLOR SCROLLARROWFG, HEADBG
    PRINT LEFTMARK;
    DIM DRAWMULTISELECTIONS AS INTEGER = _
        ((SELECTMODE = "MUL") AND (MULTISELECTIONCOUNT > 0))
    IF FINDRANGEACTIVE THEN DRAWMULTISELECTIONS = TRUE
    IF DRAWMULTISELECTIONS THEN
        DRAWMULTISELECTIONEDITORROW(ROW, VISIBLEPART, ROWFG, ROWBG, HEADBG, TAILBG, _
                                    FIRSTVISIBLEMATCH)
    ELSEIF SELROW THEN
        DRAWSELECTEDEDITORROW(ROW, VISIBLEPART, ROWFG, HEADBG, TAILBG)
    ELSE
        PRINTDISPLAYTEXT(ROW, VISIBLEPART, BUFFERTEXT(ROW), BUFFERLEFT, _
                         ROWFG, ROWBG, ROWINDENTMARKFG, ROWINDENTMARKBG)
    END IF
    DRAWEDITORROWTAIL(ROW, VISIBLEPART, PILCROWMARK, RIGHTMARK, ROWFG, TAILBG, SELROW)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                           UPDATE SYNTAX CACHE
'--------------------------------------------------------------------------------------------------
SUB UPDATESYNTAXCACHE()
    DIM CURRENTBUFFERID AS ULONGINT
    IF ACTIVEBUFFERINDEX >= 0 AND ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN _
        CURRENTBUFFERID = OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    DIM HIGHLIGHTSYNTAX AS BOOLEAN = SYNTAXHIGHLIGHTINGENABLED()
    DIM SYNTAXCACHESTALE AS BOOLEAN = NOT BRACKETCACHEVALID
    IF BRACKETCACHEBUFFERID <> CURRENTBUFFERID THEN SYNTAXCACHESTALE = TRUE
    IF HIGHLIGHTSYNTAX ANDALSO FINDREPLACEWORKFLOW ANDALSO _
       (SYNTAXCACHESTALE ORELSE NOT SYNTAXCACHEENABLED ORELSE _
        REPLACEPREVIEWSYNTAXACTIVE) THEN
        REPLACEPREVIEWSYNTAXACTIVE = TRUE
        BUILDVISIBLEPREVIEWSYNTAX()
        RETURN
    END IF
    IF HIGHLIGHTSYNTAX THEN
        IF NOT SYNTAXCACHEENABLED THEN SYNTAXCACHESTALE = TRUE
        IF SYNTAXCACHESTALE THEN
            IF IDENTIFIERCACHESYNCPENDING THEN SYNCHRONIZEACTIVEIDENTIFIERCACHE()
            DIM CANREFRESHSYNTAXROW AS BOOLEAN = _
                SYNTAXROWREFRESHPENDING ANDALSO _
                SYNTAXCACHEENABLED ANDALSO _
                BRACKETCACHEBUFFERID = CURRENTBUFFERID ANDALSO _
                UBOUND(SYNTAXSTYLEROWS) = UBOUND(BUFFERTEXT) ANDALSO _
                SYNTAXROWREFRESHROW >= 0 ANDALSO _
                SYNTAXROWREFRESHROW <= UBOUND(BUFFERTEXT)
            IF CANREFRESHSYNTAXROW THEN
                DIM LASTDECLARATIONROW AS INTEGER = SYNTAXROWREFRESHROW - 1
                DIM DECLARATIONCACHECURRENT AS BOOLEAN = _
                    KNOWNIDENTIFIERSINITIALIZED ANDALSO _
                    KNOWNIDENTIFIERSBUFFERID = CURRENTBUFFERID ANDALSO _
                    KNOWNIDENTIFIERSLASTDECLARATIONROW = LASTDECLARATIONROW
                IF NOT DECLARATIONCACHECURRENT THEN
                    CLEARKNOWNIDENTIFIERS()
                    CLEARACTIVETYPERELATIONSHIPS()
                    DECLAREDTYPENAMES = INCLUDEDTYPENAMES
                    COLLECTORDEREDDECLARATIONS(BUFFERTEXT(), LASTDECLARATIONROW, FALSE, FALSE)
                    KNOWNIDENTIFIERSLASTDECLARATIONROW = LASTDECLARATIONROW
                    KNOWNIDENTIFIERSINITIALIZED = TRUE
                    KNOWNIDENTIFIERSBUFFERID = CURRENTBUFFERID
                 END IF
                DIM ROWSTRUCTUREKIND AS STRING = _
                    ACTIVESTRUCTUREKINDATROW(SYNTAXROWREFRESHROW)
                BUILDSYNTAXSTYLEROW(SYNTAXROWREFRESHROW, ROWSTRUCTUREKIND)
                BUILDBRACKETPAIRCACHE()
                BRACKETCACHEVALID = TRUE
                SYNTAXROWREFRESHPENDING = FALSE
                SYNTAXROWREFRESHROW = -1
                ACTIVEBRACKETOPENROW = -1 : ACTIVEBRACKETOPENCOL = -1
                ACTIVEBRACKETCLOSEROW = -1 : ACTIVEBRACKETCLOSECOL = -1
                ACTIVEBRACKETCACHEROW = -2 : ACTIVEBRACKETCACHECOL = -2
                SYNTAXCACHESTATECHANGED = TRUE
            ELSE
                BUILDSYNTAXCACHE()
            END IF
        END IF
        UPDATEACTIVEBRACKETPAIR()
    ELSE
        IF SYNTAXCACHEENABLED THEN SYNTAXCACHESTALE = TRUE
        IF SYNTAXCACHESTALE THEN CLEARSYNTAXCACHE()
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                   DRAW EDITOR
'--------------------------------------------------------------------------------------------------
SUB DRAWEDITOR()
    UPDATESYNTAXCACHE()
    DIM LINES AS INTEGER = UBOUND(BUFFERTEXT)
    DIM HASSELECT AS INTEGER = 0
    IF FINDRANGEACTIVE THEN
        HASSELECT = 1
    ELSEIF SELECTMODE = "MUL" AND MULTISELECTIONCOUNT > 0 THEN
        HASSELECT = 1
    ELSEIF SELECTING THEN
        IF SELECTTOP <> SELECTBOTTOM OR SELECTLEFT <> SELECTRIGHT THEN HASSELECT = 1
    END IF
    DIM FIRSTVISIBLEMATCH AS INTEGER
    IF SELECTMODE = "MUL" OR FINDRANGEACTIVE THEN
        DO WHILE FIRSTVISIBLEMATCH < MULTISELECTIONCOUNT
            IF MULTISELECTIONS(FIRSTVISIBLEMATCH).BUFFERROW >= BUFFERTOP THEN EXIT DO
            FIRSTVISIBLEMATCH += 1
        LOOP
    END IF
    FOR ROW AS INTEGER = BUFFERTOP TO BUFFERTOP + VISIBLEROWS - 1
        DRAWEDITORROWBODY(ROW, LINES, HASSELECT, FIRSTVISIBLEMATCH)
    NEXT ROW
    PLACECURSOR(1)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        BUILD BUFFER INDICATOR
'--------------------------------------------------------------------------------------------------
FUNCTION BUILDBUFFERINDICATOR(BYVAL AVAILABLEWIDTH AS INTEGER) AS STRING
    IF OPENBUFFERCOUNT < 1 OR ACTIVEBUFFERINDEX < 0 OR _
       ACTIVEBUFFERINDEX >= OPENBUFFERCOUNT THEN RETURN ""
    DIM POSITIONCOUNT AS INTEGER = (AVAILABLEWIDTH - 12) \ 2
    IF POSITIONCOUNT < 1 THEN RETURN ""
    DIM FIRSTBUFFER AS INTEGER
    DIM LASTBUFFER AS INTEGER = OPENBUFFERCOUNT - 1
    DIM SHOWLEFTARROW AS BOOLEAN
    DIM SHOWRIGHTARROW AS BOOLEAN
    IF OPENBUFFERCOUNT > POSITIONCOUNT THEN
        IF POSITIONCOUNT = 1 THEN
            FIRSTBUFFER = ACTIVEBUFFERINDEX
            LASTBUFFER = ACTIVEBUFFERINDEX
        ELSEIF ACTIVEBUFFERINDEX = 0 THEN
            SHOWRIGHTARROW = TRUE
            LASTBUFFER = POSITIONCOUNT - 2
        ELSEIF ACTIVEBUFFERINDEX = OPENBUFFERCOUNT - 1 THEN
            SHOWLEFTARROW = TRUE
            FIRSTBUFFER = OPENBUFFERCOUNT - POSITIONCOUNT + 1
        ELSEIF POSITIONCOUNT >= 3 THEN
            SHOWLEFTARROW = TRUE
            SHOWRIGHTARROW = TRUE
            DIM BUFFERPOSITIONS AS INTEGER = POSITIONCOUNT - 2
            FIRSTBUFFER = ACTIVEBUFFERINDEX - ((BUFFERPOSITIONS - 1) \ 2)
            IF FIRSTBUFFER < 1 THEN FIRSTBUFFER = 1
            DIM MAXFIRSTBUFFER AS INTEGER = OPENBUFFERCOUNT - BUFFERPOSITIONS - 1
            IF FIRSTBUFFER > MAXFIRSTBUFFER THEN FIRSTBUFFER = MAXFIRSTBUFFER
            LASTBUFFER = FIRSTBUFFER + BUFFERPOSITIONS - 1
        ELSE
            FIRSTBUFFER = ACTIVEBUFFERINDEX
            LASTBUFFER = ACTIVEBUFFERINDEX
        END IF
    END IF
    DIM POSITIONS AS STRING
    IF SHOWLEFTARROW THEN POSITIONS = BLA
    FOR BUFFERINDEX AS INTEGER = FIRSTBUFFER TO LASTBUFFER
        IF POSITIONS <> "" THEN POSITIONS &= "|"
        IF BUFFERINDEX = ACTIVEBUFFERINDEX THEN POSITIONS &= BAM _
                                           ELSE POSITIONS &= " "
    NEXT BUFFERINDEX
    IF SHOWRIGHTARROW THEN
        IF POSITIONS <> "" THEN POSITIONS &= "|"
        POSITIONS &= BRA
    END IF
    DIM RESULT AS STRING = "  [BUFFER:" & POSITIONS & "]  "
    IF LEN(RESULT) > AVAILABLEWIDTH THEN RETURN ""
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                           FORMAT POSITION DRO
'--------------------------------------------------------------------------------------------------
FUNCTION FORMATPOSITIONDRO(BYVAL TEXT AS STRING, BYVAL FIELDWIDTH AS INTEGER = 8) AS STRING
    DIM RESULT AS STRING = TEXT
    IF LEN(RESULT) < FIELDWIDTH THEN
        RESULT = SPACE((FIELDWIDTH - LEN(RESULT)) \ 2) & RESULT
        RESULT &= SPACE(FIELDWIDTH - LEN(RESULT))
    END IF
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      BUILD POSITION INDICATOR
'--------------------------------------------------------------------------------------------------
SUB BUILDPOSITIONINDICATOR(BYVAL VERBOSITY AS STRING, BYREF RESULT AS STRING)
    DIM COLS AS INTEGER = LEN(BUFFERTEXT(BUFFERROW))
    DIM ROWS AS INTEGER = UBOUND(BUFFERTEXT) + IIF(LEN(BUFFERTEXT(UBOUND(BUFFERTEXT))) > 0, 1, 0)
    RESULT = ""
    IF UCASE(VERBOSITY) = "READONLY" THEN
        RESULT = "[ROW:" & STR(BUFFERROW + 1) & "/" & STR(UBOUND(BUFFERTEXT) + 1) & "]"
        EXIT SUB
    END IF
    DIM MOUSEPREFIX AS STRING
    IF SHOWMOUSESTATUS THEN
        DIM ASCLMB AS STRING = IIF(MOUSELEFT, MBD, MBU)        ' IF LMB PRESSED SHOW IT
        DIM ASCRMB AS STRING = IIF(MOUSERIGHT, MBD, MBU)       ' IF RMB PRESSED SHOW IT
        DIM ASCWHL AS STRING = IIF(MOUSEWHLMOVED, _            ' IF WHEEL WAS MOVED
                               IIF(MOUSEWHLDOWN, MWD, MWU), _  ' SHOW EITHER UP OR DOWN
                               IIF(MOUSEMIDDLE, MBD, MBU))     ' IF NOT SHOW MMB INSTEAD
        DIM MOUSEDRO AS STRING = FORMATPOSITIONDRO( _
            STR(MOUSEY + BUFFERTOP) & "/" & STR(MOUSEX + BUFFERLEFT - GUTTERCOLS + 2))
        SELECT CASE UCASE(VERBOSITY)
            CASE "FULL"
                MOUSEPREFIX = "MOUSE:" & MLC & ASCLMB & ASCWHL & ASCRMB & MRC & _
                                   " " & MOUSEDRO & "|"
            CASE "SHORT"
                MOUSEPREFIX = ASCLMB & ASCWHL & ASCRMB & ":" & MOUSEDRO & "|"
            CASE "MIN"
                MOUSEPREFIX = TRIM(MOUSEDRO) & "|"
        END SELECT
    END IF
    DIM CURSORDRO AS STRING = FORMATPOSITIONDRO(STR(BUFFERROW + 1) & "/" & STR(BUFFERCOL + 1))
    DIM TOTALDRO AS STRING = FORMATPOSITIONDRO(STR(ROWS + 1) & "/" & STR(COLS))
    SELECT CASE UCASE(VERBOSITY)
        CASE "FULL"
            RESULT = "  [" & MOUSEPREFIX & _
                             "CURSOR:" & CURSORDRO & "|" & _
                             "TOTAL:" & TOTALDRO & "]"
        CASE "SHORT"
            RESULT = "  [" & MOUSEPREFIX & _
                             "CUR:" & CURSORDRO & "|" & _
                             "TOT:" & TOTALDRO & "]"
        CASE "MIN"
            RESULT = "  [" & TRIM(MOUSEPREFIX) & _
                             TRIM(CURSORDRO) & "|" & _
                             TRIM(TOTALDRO) & "]"
    END SELECT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                DRAW STATUSBAR
'--------------------------------------------------------------------------------------------------
SUB DRAWSTATUSBAR()
    DIM STATUSMAXWIDTH AS INTEGER = IIF(BUFFERREADONLY, SCREENCOLS \ 4, SCREENCOLS \ 2)
    DIM BUFFERMAXWIDTH AS INTEGER = SCREENCOLS \ 4
    DIM STATUSFIELD AS STRING
    DIM STATUSPART AS STRING = "  [" & FILEENCODING & "]"
    IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
    IF NOT BUFFERREADONLY THEN
        STATUSPART = "  [TAB:" & LTRIM(STR(TABSPACES)) & "]"
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
        STATUSPART = "  [" & IIF(INSERTMODE, "INS", "OVR") & "]"
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
        STATUSPART = "  [" & IIF(SELECTMODE = "BLK", "BLK", "LIN") & "]"
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
        STATUSPART = IIF(IDENTIFIERCOMPLETIONENABLED, "  [ICOMP: ON]", "  [ICOMP:OFF]")
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
    END IF
    DIM BUFFERFIELD AS STRING = BUILDBUFFERINDICATOR(BUFFERMAXWIDTH)
    DIM POSITIONWIDTH AS INTEGER = SCREENCOLS - LEN(STATUSFIELD) - LEN(BUFFERFIELD)
    DIM POSITIONTEXT AS STRING
    IF BUFFERREADONLY THEN
        BUILDPOSITIONINDICATOR("READONLY", POSITIONTEXT)
    ELSE
        BUILDPOSITIONINDICATOR("FULL", POSITIONTEXT)
        IF LEN(POSITIONTEXT) > POSITIONWIDTH THEN BUILDPOSITIONINDICATOR("SHORT", POSITIONTEXT)
        IF LEN(POSITIONTEXT) > POSITIONWIDTH THEN BUILDPOSITIONINDICATOR("MIN", POSITIONTEXT)
    END IF
    IF LEN(POSITIONTEXT) > POSITIONWIDTH THEN POSITIONTEXT = ""
    DIM POSITIONLEFTPAD AS INTEGER
    IF BUFFERREADONLY THEN
        POSITIONLEFTPAD = ((SCREENCOLS - LEN(POSITIONTEXT)) \ 2) - LEN(STATUSFIELD)
        IF POSITIONLEFTPAD < 0 THEN POSITIONLEFTPAD = 0
        IF POSITIONLEFTPAD > POSITIONWIDTH - LEN(POSITIONTEXT) THEN _
            POSITIONLEFTPAD = POSITIONWIDTH - LEN(POSITIONTEXT)
    ELSE
        POSITIONLEFTPAD = (POSITIONWIDTH - LEN(POSITIONTEXT)) \ 2
    END IF
    DIM POSITIONFIELD AS STRING = SPACE(POSITIONLEFTPAD) & POSITIONTEXT
    POSITIONFIELD &= SPACE(POSITIONWIDTH - LEN(POSITIONFIELD))
    DIM STATUSTEXT AS STRING = STATUSFIELD & POSITIONFIELD & BUFFERFIELD
    SETCURSORTOSTATUSBAR()
    COLOR STATUSBARFG, STATUSBARBG
    PRINT STATUSTEXT;
    COLOR NORMALFG, NORMALBG
    PLACECURSOR(1)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                             REDRAW TYPING ROW
'--------------------------------------------------------------------------------------------------
SUB REDRAWTYPINGROW()
    DIM OLDOPENROW AS INTEGER = ACTIVEBRACKETOPENROW
    DIM OLDCLOSEROW AS INTEGER = ACTIVEBRACKETCLOSEROW
    DRAWTITLEBAR()
    UPDATESYNTAXCACHE()
    DIM REDRAWROWS(4) AS INTEGER
    REDRAWROWS(0) = BUFFERROW
    REDRAWROWS(1) = OLDOPENROW
    REDRAWROWS(2) = OLDCLOSEROW
    REDRAWROWS(3) = ACTIVEBRACKETOPENROW
    REDRAWROWS(4) = ACTIVEBRACKETCLOSEROW
    DIM FIRSTVISIBLEMATCH AS INTEGER
    FOR REDRAWINDEX AS INTEGER = 0 TO UBOUND(REDRAWROWS)
        DIM REDRAWROW AS INTEGER = REDRAWROWS(REDRAWINDEX)
        IF REDRAWROW < BUFFERTOP OR REDRAWROW >= BUFFERTOP + VISIBLEROWS THEN CONTINUE FOR
        DIM ALREADYDRAWN AS BOOLEAN
        ALREADYDRAWN = FALSE
        FOR PREVIOUSINDEX AS INTEGER = 0 TO REDRAWINDEX - 1
            IF REDRAWROWS(PREVIOUSINDEX) = REDRAWROW THEN
                ALREADYDRAWN = TRUE
                EXIT FOR
            END IF
        NEXT PREVIOUSINDEX
        IF NOT ALREADYDRAWN THEN _
            DRAWEDITORROWBODY(REDRAWROW, UBOUND(BUFFERTEXT), 0, FIRSTVISIBLEMATCH)
    NEXT REDRAWINDEX
    DRAWSTATUSBAR()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                    REDRAW ALL
'--------------------------------------------------------------------------------------------------
SUB REDRAWALL()
    DRAWTITLEBAR()
    DRAWGUTTER()
    DRAWEDITOR()
    DRAWSTATUSBAR()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       HIDE CONSOLE SCROLLBARS
'--------------------------------------------------------------------------------------------------
SUB HIDECONSOLESCROLLBARS()
    DIM CONSOLEWINDOW AS HWND = GETCONSOLEWINDOW()
    IF CONSOLEWINDOW = NULL THEN EXIT SUB
    DIM WINDOWSTYLE AS LONG_PTR = GETWINDOWLONGPTR(CONSOLEWINDOW, GWL_STYLE)
    WINDOWSTYLE = WINDOWSTYLE AND NOT (WS_HSCROLL OR WS_VSCROLL)
    SETWINDOWLONGPTR(CONSOLEWINDOW, GWL_STYLE, WINDOWSTYLE)
    SETWINDOWPOS(CONSOLEWINDOW, NULL, 0, 0, 0, 0, _
                 SWP_NOMOVE OR SWP_NOSIZE OR SWP_NOZORDER OR SWP_FRAMECHANGED)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     UPDATE CONSOLE DIMENSIONS
'--------------------------------------------------------------------------------------------------
SUB UPDATECONSOLEDIMENSIONS(FORCEREDRAW AS BOOLEAN = FALSE)
    STATIC METRICSINITIALIZED AS BOOLEAN
    STATIC CLIENTPADDINGX AS INTEGER
    STATIC CLIENTPADDINGY AS INTEGER
    STATIC LASTFONTWIDTH AS INTEGER
    STATIC LASTFONTHEIGHT AS INTEGER
    DIM CURRENTINFO AS CONSOLE_SCREEN_BUFFER_INFO
    IF GETCONSOLESCREENBUFFERINFO(CONSOLEOUTPUTHANDLE, @CURRENTINFO) = 0 THEN
        IF FORCEREDRAW THEN
            HIDECONSOLESCROLLBARS()
            CLS
            REDRAWALL()
        END IF
        EXIT SUB
    END IF
    DIM NEWSCREENROWS AS INTEGER
    DIM NEWSCREENCOLS AS INTEGER
    DIM NEWBUFFERROWS AS INTEGER = CURRENTINFO.DWSIZE.Y
    DIM NEWBUFFERCOLS AS INTEGER = CURRENTINFO.DWSIZE.X
    NEWSCREENROWS = CURRENTINFO.SRWINDOW.BOTTOM - CURRENTINFO.SRWINDOW.TOP + 1
    NEWSCREENCOLS = CURRENTINFO.SRWINDOW.RIGHT - CURRENTINFO.SRWINDOW.LEFT + 1
    DIM APISCREENCHANGED AS BOOLEAN
    APISCREENCHANGED = NEWSCREENROWS <> SCREENROWS OR NEWSCREENCOLS <> SCREENCOLS
    DIM CONSOLEWINDOW AS HWND = GETCONSOLEWINDOW()
    DIM DISPLAYMODE AS DWORD
    DIM FULLSCREENMODE AS BOOLEAN
    FULLSCREENMODE = GETCONSOLEDISPLAYMODE(@DISPLAYMODE) <> 0 AND _
                        (DISPLAYMODE AND CONSOLE_FULLSCREEN) <> 0
    DIM CLIENTRECT AS RECT
    DIM FONTINFO AS CONSOLE_FONT_INFOEX
    FONTINFO.CBSIZE = SIZEOF(CONSOLE_FONT_INFOEX)
    DIM FONTMETRICSAVAILABLE AS BOOLEAN
    FONTMETRICSAVAILABLE = CONSOLEWINDOW <> NULL AND _
                           GETCLIENTRECT(CONSOLEWINDOW, @CLIENTRECT) <> 0 AND _
                           GETCURRENTCONSOLEFONTEX(CONSOLEOUTPUTHANDLE, FALSE, @FONTINFO) <> 0 AND _
                           FONTINFO.DWFONTSIZE.X > 0 AND FONTINFO.DWFONTSIZE.Y > 0
    IF FONTMETRICSAVAILABLE THEN
        DIM CLIENTWIDTH AS INTEGER = CLIENTRECT.RIGHT - CLIENTRECT.LEFT
        DIM CLIENTHEIGHT AS INTEGER = CLIENTRECT.BOTTOM - CLIENTRECT.TOP
        IF NOT METRICSINITIALIZED THEN
            CLIENTPADDINGX = CLIENTWIDTH - NEWSCREENCOLS * FONTINFO.DWFONTSIZE.X
            CLIENTPADDINGY = CLIENTHEIGHT - NEWSCREENROWS * FONTINFO.DWFONTSIZE.Y
            METRICSINITIALIZED = TRUE
        ELSEIF APISCREENCHANGED AND _
               FONTINFO.DWFONTSIZE.X = LASTFONTWIDTH AND _
               FONTINFO.DWFONTSIZE.Y = LASTFONTHEIGHT THEN
            CLIENTPADDINGX = CLIENTWIDTH - NEWSCREENCOLS * FONTINFO.DWFONTSIZE.X
            CLIENTPADDINGY = CLIENTHEIGHT - NEWSCREENROWS * FONTINFO.DWFONTSIZE.Y
        ELSEIF FORCEREDRAW AND _
               NEWSCREENROWS = SCREENROWS AND NEWSCREENCOLS = SCREENCOLS AND _
               (FONTINFO.DWFONTSIZE.X <> LASTFONTWIDTH OR _
                FONTINFO.DWFONTSIZE.Y <> LASTFONTHEIGHT) THEN
            IF FULLSCREENMODE THEN
                DIM LARGESTSIZE AS COORD = GETLARGESTCONSOLEWINDOWSIZE(CONSOLEOUTPUTHANDLE)
                IF LARGESTSIZE.X > 0 THEN NEWSCREENCOLS = LARGESTSIZE.X
                IF LARGESTSIZE.Y > 0 THEN NEWSCREENROWS = LARGESTSIZE.Y
            ELSE
                DIM DERIVEDCOLS AS INTEGER
                DIM DERIVEDROWS AS INTEGER
                DERIVEDCOLS = (CLIENTWIDTH - CLIENTPADDINGX) \ FONTINFO.DWFONTSIZE.X
                DERIVEDROWS = (CLIENTHEIGHT - CLIENTPADDINGY) \ FONTINFO.DWFONTSIZE.Y
                IF DERIVEDCOLS > 0 THEN NEWSCREENCOLS = DERIVEDCOLS
                IF DERIVEDROWS > 0 THEN NEWSCREENROWS = DERIVEDROWS
            END IF
        END IF
        LASTFONTWIDTH = FONTINFO.DWFONTSIZE.X
        LASTFONTHEIGHT = FONTINFO.DWFONTSIZE.Y
    END IF
    DIM DIMENSIONSCHANGED AS BOOLEAN
    DIMENSIONSCHANGED = NEWSCREENROWS <> SCREENROWS OR NEWSCREENCOLS <> SCREENCOLS OR _
                        NEWBUFFERROWS <> CONSOLEROWS OR NEWBUFFERCOLS <> CONSOLECOLS
    IF NOT DIMENSIONSCHANGED THEN
        IF FORCEREDRAW THEN
            HIDECONSOLESCROLLBARS()
            CLS
            REDRAWALL()
        END IF
        EXIT SUB
    END IF
    SCREENROWS = NEWSCREENROWS
    SCREENCOLS = NEWSCREENCOLS
    CONSOLEROWS = NEWBUFFERROWS
    CONSOLECOLS = NEWBUFFERCOLS
    VISIBLEROWS = SCREENROWS - 2
    VISIBLECOLS = SCREENCOLS - GUTTERCOLS - 1
    IF VISIBLEROWS < 1 THEN VISIBLEROWS = 1
    IF VISIBLECOLS < 1 THEN VISIBLECOLS = 1
    IF FULLSCREENMODE THEN WIDTH SCREENCOLS, SCREENROWS
    IF FORCEREDRAW THEN HIDECONSOLESCROLLBARS()
    CLS
    CLAMPBUFFERVIEWPORT()
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                DRAW SCROLLBOX
'--------------------------------------------------------------------------------------------------
SUB DRAWSCROLLBOX(BOXROW       AS INTEGER, _
                  BOXCOL       AS INTEGER, _
                  BOXWIDTH     AS INTEGER, _
                  BOXHEIGHT    AS INTEGER, _
                  FIRSTVISIBLE AS INTEGER, _
                  SELECTEDITEM AS INTEGER, _
                  ITEMS()      AS STRING)
    DIM TEXTWIDTH AS INTEGER = BOXWIDTH - 2                 ' 1 CHARACTER PADDING LEFT AND RIGHT
    FOR VIEWITEM AS INTEGER = 0 TO BOXHEIGHT - 1            ' GO THROUGH ITEMS
        DIM ITEM AS INTEGER = FIRSTVISIBLE + VIEWITEM       ' CURRENT ITEM IS FIRST + ITERATOR
        DIM DISPLAYTEXT AS STRING = ""                      ' START BUILDING THE DISPLAY TEXT
        IF ITEM <= UBOUND(ITEMS) THEN _                     ' AS LONG AS IN BOUNDS
            DISPLAYTEXT = ITEMS(ITEM)                       ' GET THE ITEM
        DISPLAYTEXT = LEFT(DISPLAYTEXT, TEXTWIDTH)          ' TRUNCATE IT TO TEXTWIDTH IF LONGER
        DISPLAYTEXT &= SPACE(TEXTWIDTH - LEN(DISPLAYTEXT))  ' PADD IT WITH SPACES IF SHORTER
        DIM SCROLLARROW AS STRING = " "                     ' IF NOT SCROLLED DON'T DISPLAY ARROW
        IF VIEWITEM = 0 AND _                               ' ON THE FIRST LINE OF THE BOX
            FIRSTVISIBLE > LBOUND(ITEMS) THEN _             ' IF SCROLLED DOWN
            SCROLLARROW = SAU                               ' DISPLAY ARROW UP AS SCROLL MARK
        IF VIEWITEM = BOXHEIGHT - 1 AND _                   ' ON THE LAST LINE OF THE BOX
            FIRSTVISIBLE + BOXHEIGHT - 1 < UBOUND(ITEMS) THEN _ ' IF SCROLLED UP
            SCROLLARROW = SAD                               ' DISPLAY ARROW DOWN AS SCROLL MARK
        LOCATE BOXROW + VIEWITEM, BOXCOL, 0                 ' POSITION CURSOR AND HIDE IT
        DIM AS INTEGER ITEMFG, ITEMBG
        IF ITEM = SELECTEDITEM AND _                        ' IF ITEM IS SELECTED
           ITEM <= UBOUND(ITEMS) THEN                       ' AND NOT OUTSIDE BOUNDS
            ITEMFG = SELECTIONFG                            ' USE SELECTION FOREGROUND
            ITEMBG = SELECTIONBG                            ' USE SELECTION BACKGROUND
        ELSE                                                ' OTHERWISE
            ITEMFG = SCROLLBOXFG                            ' USE SCROLLBOX FOREGROUND
            ITEMBG = SCROLLBOXBG                            ' USE SCROLLBOX BACKGROUND
        END IF
        DIM OUTPUTTEXT AS STRING = DISPLAYTEXT
        CHARTOOEMBUFFA(STRPTR(DISPLAYTEXT), _
                       STRPTR(OUTPUTTEXT), _
                       LEN(DISPLAYTEXT))                    ' CONVERTS ANSI UMLAUTS INTO ASCII
        COLOR SCROLLARROWFG, ITEMBG                          ' USE SCROLLARROW FOREGROUND
        PRINT SCROLLARROW;
        COLOR ITEMFG, ITEMBG                                ' USE COLOR DEPENDING ON SELECTION
        PRINT OUTPUTTEXT;
        COLOR SCROLLARROWFG, ITEMBG                          ' USE SCROLLARROW FOREGROUND
        PRINT SCROLLARROW;
    NEXT VIEWITEM
    COLOR NORMALFG, NORMALBG
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     CLAMP SCROLLBOX RECTANGLE
'--------------------------------------------------------------------------------------------------
SUB CLAMPSCROLLBOXRECT(BYREF BOXROW AS INTEGER, BYREF BOXCOL AS INTEGER, _
                       BYREF BOXWIDTH AS INTEGER, BYREF BOXHEIGHT AS INTEGER)
    IF BOXWIDTH < 4 THEN BOXWIDTH = 4
    IF BOXHEIGHT < 1 THEN BOXHEIGHT = 1
    IF BOXROW < 1 THEN BOXROW = 1
    IF BOXCOL < 1 THEN BOXCOL = 1
    IF BOXWIDTH > SCREENCOLS THEN BOXWIDTH = SCREENCOLS
    IF BOXHEIGHT > SCREENROWS THEN BOXHEIGHT = SCREENROWS
    IF BOXROW + BOXHEIGHT - 1 > SCREENROWS THEN BOXROW = SCREENROWS - BOXHEIGHT + 1
    IF BOXCOL + BOXWIDTH - 1 > SCREENCOLS THEN BOXCOL = SCREENCOLS - BOXWIDTH + 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        APPLY SCROLLBOX FILTER
'--------------------------------------------------------------------------------------------------
SUB APPLYSCROLLBOXFILTER(BYREF SELECTEDITEM AS INTEGER, BYREF FIRSTVISIBLE AS INTEGER, _
                         BYVAL BOXHEIGHT AS INTEGER, BYVAL FILTERSTART AS INTEGER, _
                         BYVAL INPUTTEXT AS STRING, ITEMS() AS STRING, BYREF REDRAWBOX AS BOOLEAN)
    DIM FILTERTEXT AS STRING = MID(INPUTTEXT, FILTERSTART)
    DIM OLDSELECTEDITEM AS INTEGER = SELECTEDITEM
    IF FILTERTEXT <> "" THEN
        FOR MATCHITEM AS INTEGER = LBOUND(ITEMS) TO UBOUND(ITEMS)
            IF LEFT(UCASE(ITEMS(MATCHITEM)), LEN(FILTERTEXT)) = UCASE(FILTERTEXT) THEN
                SELECTEDITEM = MATCHITEM
                EXIT FOR
            END IF
        NEXT MATCHITEM
    END IF
    IF SELECTEDITEM <> OLDSELECTEDITEM THEN REDRAWBOX = TRUE
    IF SELECTEDITEM < FIRSTVISIBLE THEN FIRSTVISIBLE = SELECTEDITEM
    IF SELECTEDITEM > FIRSTVISIBLE + BOXHEIGHT - 1 THEN _
        FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                     SCROLLBOX
'--------------------------------------------------------------------------------------------------
DECLARE FUNCTION COPYINPUTSELECTION(BYVAL TEXT AS STRING, BYVAL CURSOR AS INTEGER, _
                                    BYVAL ANCHOR AS INTEGER) AS BOOLEAN
DECLARE FUNCTION CUTINPUTSELECTION(BYREF TEXT AS STRING, BYREF CURSOR AS INTEGER, _
                                   BYREF ANCHOR AS INTEGER) AS BOOLEAN
DECLARE FUNCTION DELETEINPUTSELECTION(BYREF TEXT AS STRING, BYREF CURSOR AS INTEGER, _
                                      BYREF ANCHOR AS INTEGER) AS BOOLEAN
DECLARE FUNCTION PASTESINGLELINEINPUT(BYREF TEXT AS STRING, BYREF CURSOR AS INTEGER, _
                                      BYREF ANCHOR AS INTEGER, _
                                      BYVAL NUMERICONLY AS BOOLEAN = FALSE) AS BOOLEAN
SUB SCROLLBOX(REQUESTROW             AS INTEGER, _
              REQUESTCOL             AS INTEGER, _
              REQUESTWIDTH           AS INTEGER, _
              REQUESTHEIGHT          AS INTEGER, _
              ITEMS()                AS STRING, _
              BYREF SELECTEDITEMNAME AS STRING, _
              BYREF FOLLOWUPKEY      AS STRING, _
              BYREF INPUTTEXT        AS STRING, _
              FILTERSTART            AS INTEGER, _
              INITIALSELECTEDITEM    AS INTEGER = -1, _
              INPUTFIELDSTARTCOL     AS INTEGER = -1, _
              INPUTFIELDWIDTH        AS INTEGER = 0, _
              SYNCARROWINPUT         AS BOOLEAN = FALSE, _
              COMPLETIONMODE         AS BOOLEAN = FALSE)
    SELECTEDITEMNAME = ""
    FOLLOWUPKEY = ""
    DIM ITEMCOUNT AS INTEGER = UBOUND(ITEMS) - LBOUND(ITEMS) + 1
    IF ITEMCOUNT = 1 AND ITEMS(LBOUND(ITEMS)) = "" THEN EXIT SUB
    IF ITEMCOUNT <= 0 THEN EXIT SUB
    DIM CURRENTINFO AS CONSOLE_SCREEN_BUFFER_INFO
    IF GETCONSOLESCREENBUFFERINFO(CONSOLEOUTPUTHANDLE, @CURRENTINFO) = 0 THEN EXIT SUB
    DIM BOXWIDTH AS INTEGER = REQUESTWIDTH
    DIM BOXHEIGHT AS INTEGER = REQUESTHEIGHT
    DIM BOXROW AS INTEGER = REQUESTROW
    DIM BOXCOL AS INTEGER = REQUESTCOL
    CLAMPSCROLLBOXRECT(BOXROW, BOXCOL, BOXWIDTH, BOXHEIGHT)
    DIM SAVEDRECT AS SMALL_RECT
    SAVEDRECT.LEFT   = CURRENTINFO.SRWINDOW.LEFT + BOXCOL - 1
    SAVEDRECT.TOP    = CURRENTINFO.SRWINDOW.TOP + BOXROW - 1
    SAVEDRECT.RIGHT  = SAVEDRECT.LEFT + BOXWIDTH - 1
    SAVEDRECT.BOTTOM = SAVEDRECT.TOP + BOXHEIGHT - 1
    DIM SAVEDBUFFER() AS CHAR_INFO
    REDIM SAVEDBUFFER(BOXWIDTH * BOXHEIGHT - 1)
    DIM SAVEDSIZE AS COORD
    SAVEDSIZE.X = BOXWIDTH
    SAVEDSIZE.Y = BOXHEIGHT
    DIM SAVEDORIGIN AS COORD
    SAVEDORIGIN.X = 0
    SAVEDORIGIN.Y = 0
    DIM READRECT AS SMALL_RECT = SAVEDRECT
    IF READCONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @SAVEDBUFFER(0), _
                          SAVEDSIZE, SAVEDORIGIN, @READRECT) = 0 THEN EXIT SUB
    DIM SAVEDCURSORINFO AS CONSOLE_CURSOR_INFO
    GETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @SAVEDCURSORINFO)
    DIM HIDDENCURSORINFO AS CONSOLE_CURSOR_INFO = SAVEDCURSORINFO
    HIDDENCURSORINFO.BVISIBLE = FALSE
    SETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @HIDDENCURSORINFO)
    DIM SELECTEDITEM AS INTEGER = INITIALSELECTEDITEM
    IF SELECTEDITEM < LBOUND(ITEMS) OR SELECTEDITEM > UBOUND(ITEMS) THEN _
        SELECTEDITEM = LBOUND(ITEMS)
    DIM FIRSTVISIBLE AS INTEGER = LBOUND(ITEMS)
    IF SELECTEDITEM >= FIRSTVISIBLE + BOXHEIGHT THEN _
        FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
    DIM INITIALINPUTLENGTH AS INTEGER = LEN(INPUTTEXT)
    DIM INPUTCURSOR AS INTEGER = LEN(INPUTTEXT)
    DIM INPUTANCHOR AS INTEGER = INPUTCURSOR
    DIM FULLINPUTDISPLAY AS BOOLEAN = INPUTFIELDSTARTCOL > 0 AND INPUTFIELDWIDTH > 0
    DIM INPUTFIELDVISIBLE AS BOOLEAN
    IF NOT COMPLETIONMODE THEN
        IF FULLINPUTDISPLAY THEN
            INPUTFIELDVISIBLE = TRUE
        ELSEIF INITIALINPUTLENGTH > 0 THEN
            INPUTFIELDVISIBLE = TRUE
        END IF
    END IF
    DIM MININPUTPOSITION AS INTEGER = IIF(FULLINPUTDISPLAY, 0, INITIALINPUTLENGTH)
    IF COMPLETIONMODE THEN MININPUTPOSITION = 0
    DIM DISPLAYEDINPUTLENGTH AS INTEGER
    DIM INPUTROW AS INTEGER = CURRENTINFO.DWCURSORPOSITION.Y - CURRENTINFO.SRWINDOW.TOP + 1
    DIM INPUTCOL AS INTEGER = CURRENTINFO.DWCURSORPOSITION.X - CURRENTINFO.SRWINDOW.LEFT + 1
    IF FULLINPUTDISPLAY THEN INPUTCOL = INPUTFIELDSTARTCOL
    DIM INPUTFG AS INTEGER = CURRENTINFO.WATTRIBUTES AND &H0F
    DIM INPUTBG AS INTEGER = (CURRENTINFO.WATTRIBUTES SHR 4) AND &H0F
    IF SYNCARROWINPUT THEN
        INPUTFG = PROMPTINPUTFG
        INPUTBG = PROMPTINPUTBG
    END IF
    DIM SCROLLBOXKEY AS STRING
    DIM FILTERINPUTCHANGED AS BOOLEAN
    DIM FINISHED AS BOOLEAN = FALSE
    DIM REDRAWBOX AS BOOLEAN = TRUE
    DIM REDRAWINPUT AS BOOLEAN = TRUE
    DO
        IF REDRAWBOX THEN
            DRAWSCROLLBOX(BOXROW, BOXCOL, BOXWIDTH, BOXHEIGHT, _
                          FIRSTVISIBLE, SELECTEDITEM, ITEMS())
            REDRAWBOX = FALSE
            REDRAWINPUT = TRUE
        END IF
        IF REDRAWINPUT ANDALSO INPUTFIELDVISIBLE THEN
            DIM DISPLAYINPUTSTART AS INTEGER = INITIALINPUTLENGTH
            DIM DISPLAYINPUTWIDTH AS INTEGER = LEN(INPUTTEXT) - INITIALINPUTLENGTH
            IF FULLINPUTDISPLAY THEN
                DISPLAYINPUTSTART = INPUTCURSOR - INPUTFIELDWIDTH
                IF DISPLAYINPUTSTART < 0 THEN DISPLAYINPUTSTART = 0
                IF DISPLAYINPUTSTART > LEN(INPUTTEXT) - INPUTFIELDWIDTH THEN _
                    DISPLAYINPUTSTART = LEN(INPUTTEXT) - INPUTFIELDWIDTH
                IF DISPLAYINPUTSTART < 0 THEN DISPLAYINPUTSTART = 0
                DISPLAYINPUTWIDTH = INPUTFIELDWIDTH
            END IF
            DIM LIVEINPUT AS STRING = MID(INPUTTEXT, DISPLAYINPUTSTART + 1, DISPLAYINPUTWIDTH)
            DIM LIVESELECTIONSTART AS INTEGER = IIF(INPUTCURSOR < INPUTANCHOR, _
                                                    INPUTCURSOR, INPUTANCHOR)
            DIM LIVESELECTIONEND AS INTEGER = IIF(INPUTCURSOR > INPUTANCHOR, _
                                                  INPUTCURSOR, INPUTANCHOR)
            LOCATE INPUTROW, INPUTCOL, 0
            COLOR INPUTFG, INPUTBG
            FOR INDEX AS INTEGER = 0 TO LEN(LIVEINPUT) - 1
                LOCATE INPUTROW, INPUTCOL + INDEX, 0
                IF DISPLAYINPUTSTART + INDEX >= LIVESELECTIONSTART AND _
                   DISPLAYINPUTSTART + INDEX < LIVESELECTIONEND THEN
                    COLOR SELECTIONFG, SELECTIONBG
                ELSE
                    COLOR INPUTFG, INPUTBG
                END IF
                PRINT MID(LIVEINPUT, INDEX + 1, 1);
            NEXT INDEX
            COLOR INPUTFG, INPUTBG
            DIM CLEARDISPLAYLENGTH AS INTEGER = DISPLAYEDINPUTLENGTH
            IF FULLINPUTDISPLAY THEN CLEARDISPLAYLENGTH = INPUTFIELDWIDTH
            IF CLEARDISPLAYLENGTH > LEN(LIVEINPUT) THEN _
                PRINT SPACE(CLEARDISPLAYLENGTH - LEN(LIVEINPUT));
            DISPLAYEDINPUTLENGTH = IIF(FULLINPUTDISPLAY, INPUTFIELDWIDTH, LEN(LIVEINPUT))
            LOCATE INPUTROW, INPUTCOL + INPUTCURSOR - DISPLAYINPUTSTART, 1
            REDRAWINPUT = FALSE
        END IF
        SCROLLBOXKEY = INKEY
        FILTERINPUTCHANGED = FALSE
        DIM CTRLDN AS BOOLEAN = (MULTIKEY(SCCONTROL) <> 0)
        DIM SHIFTDN AS BOOLEAN = (MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0)
        IF COMPLETIONMODE AND CTRLDN THEN
            IF MULTIKEY(SCI) THEN
                FOLLOWUPKEY = IIF(SHIFTDN, "REBUILDIDENTIFIERCACHE", "TOGGLECOMPLETION")
                FINISHED = TRUE
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCI)
                    SLEEP 1
                LOOP
            END IF
        END IF
        IF FINISHED THEN
            CONTINUE DO
        ELSEIF CTRLDN AND (MULTIKEY(SCC) <> 0) THEN
            COPYINPUTSELECTION(INPUTTEXT, INPUTCURSOR, INPUTANCHOR)
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCC)
                SLEEP 1
            LOOP
        ELSEIF CTRLDN AND (MULTIKEY(SCX) <> 0) THEN
            IF CUTINPUTSELECTION(INPUTTEXT, INPUTCURSOR, INPUTANCHOR) THEN
                IF INPUTCURSOR < INITIALINPUTLENGTH THEN INPUTCURSOR = INITIALINPUTLENGTH
                INPUTANCHOR = INPUTCURSOR
                REDRAWBOX = TRUE
                REDRAWINPUT = TRUE
                FILTERINPUTCHANGED = TRUE
            END IF
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCX)
                SLEEP 1
            LOOP
        ELSEIF CTRLDN AND (MULTIKEY(SCV) <> 0) THEN
            IF PASTESINGLELINEINPUT(INPUTTEXT, INPUTCURSOR, INPUTANCHOR) THEN
                REDRAWBOX = TRUE
                REDRAWINPUT = TRUE
                FILTERINPUTCHANGED = TRUE
            END IF
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCV)
                SLEEP 1
            LOOP
        ELSEIF LEN(SCROLLBOXKEY) = 2 THEN
            SELECT CASE ASC(RIGHT(SCROLLBOXKEY, 1))
                CASE SCUP                                                               ' UP
                    IF SELECTEDITEM > LBOUND(ITEMS) THEN SELECTEDITEM -= 1
                    IF SYNCARROWINPUT THEN
                        INPUTTEXT = ITEMS(SELECTEDITEM)
                        INPUTCURSOR = LEN(INPUTTEXT)
                        INPUTANCHOR = INPUTCURSOR
                        FILTERSTART = 1
                        REDRAWINPUT = TRUE
                    END IF
                    REDRAWBOX = TRUE
                CASE SCDOWN                                                             ' DOWN
                    IF SELECTEDITEM < UBOUND(ITEMS) THEN SELECTEDITEM += 1
                    IF SYNCARROWINPUT THEN
                        INPUTTEXT = ITEMS(SELECTEDITEM)
                        INPUTCURSOR = LEN(INPUTTEXT)
                        INPUTANCHOR = INPUTCURSOR
                        FILTERSTART = 1
                        REDRAWINPUT = TRUE
                    END IF
                    REDRAWBOX = TRUE
                CASE SCPAGEUP                                                           ' PAGE UP
                    SELECTEDITEM -= BOXHEIGHT
                    IF SELECTEDITEM < LBOUND(ITEMS) THEN SELECTEDITEM = LBOUND(ITEMS)
                    REDRAWBOX = TRUE
                CASE SCPAGEDOWN                                                         ' PAGE DOWN
                    SELECTEDITEM += BOXHEIGHT
                    IF SELECTEDITEM > UBOUND(ITEMS) THEN SELECTEDITEM = UBOUND(ITEMS)
                    REDRAWBOX = TRUE
                CASE SCHOME                                                             ' HOME
                    SELECTEDITEM = LBOUND(ITEMS)
                    REDRAWBOX = TRUE
                CASE SCEND                                                              ' END
                    SELECTEDITEM = UBOUND(ITEMS)
                    REDRAWBOX = TRUE
                CASE SCLEFT                                                             ' LEFT
                    IF COMPLETIONMODE THEN
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    ELSEIF SHIFTDN THEN
                        IF INPUTCURSOR > MININPUTPOSITION THEN INPUTCURSOR -= 1
                        REDRAWINPUT = TRUE
                    ELSE
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    END IF
                CASE SCRIGHT                                                            ' RIGHT
                    IF COMPLETIONMODE THEN
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    ELSEIF SHIFTDN THEN
                        IF INPUTCURSOR < LEN(INPUTTEXT) THEN INPUTCURSOR += 1
                        REDRAWINPUT = TRUE
                    ELSE
                        SELECTEDITEMNAME = ITEMS(SELECTEDITEM)
                        FINISHED = TRUE
                    END IF
                CASE SCDELETE
                    IF COMPLETIONMODE THEN
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    ELSEIF DELETEINPUTSELECTION(INPUTTEXT, INPUTCURSOR, INPUTANCHOR) THEN
                        REDRAWBOX = TRUE
                        REDRAWINPUT = TRUE
                        FILTERINPUTCHANGED = TRUE
                    ELSEIF INPUTCURSOR < LEN(INPUTTEXT) THEN
                        INPUTTEXT = LEFT(INPUTTEXT, INPUTCURSOR) & _
                                    MID(INPUTTEXT, INPUTCURSOR + 2)
                        REDRAWBOX = TRUE
                        REDRAWINPUT = TRUE
                        FILTERINPUTCHANGED = TRUE
                    END IF
            END SELECT
        ELSEIF LEN(SCROLLBOXKEY) = 1 THEN
            IF ASC(SCROLLBOXKEY) = ASTAB THEN                                           ' TAB
                IF COMPLETIONMODE THEN
                    IF CTRLDN THEN
                        IF MULTIKEY(SCI) THEN FOLLOWUPKEY = "TOGGLECOMPLETION"
                    END IF
                END IF
                IF FOLLOWUPKEY = "" THEN
                    SELECTEDITEMNAME = ITEMS(SELECTEDITEM)
                ELSE
                    SELECTEDITEMNAME = ""
                END IF
                FINISHED = TRUE
            ELSEIF ASC(SCROLLBOXKEY) = ASENTER THEN                                     ' ENTER
                SELECTEDITEMNAME = ITEMS(SELECTEDITEM)
                FINISHED = TRUE
            ELSEIF ASC(SCROLLBOXKEY) = ASBACKSPACE THEN                                 ' BACKSPACE
                IF DELETEINPUTSELECTION(INPUTTEXT, INPUTCURSOR, INPUTANCHOR) THEN
                    REDRAWBOX = TRUE
                    REDRAWINPUT = TRUE
                    FILTERINPUTCHANGED = TRUE
                ELSEIF INPUTCURSOR > MININPUTPOSITION THEN
                    INPUTTEXT = LEFT(INPUTTEXT, INPUTCURSOR - 1) & _
                                MID(INPUTTEXT, INPUTCURSOR + 1)
                    INPUTCURSOR -= 1
                    INPUTANCHOR = INPUTCURSOR
                    REDRAWBOX = TRUE
                    REDRAWINPUT = TRUE
                    FILTERINPUTCHANGED = TRUE
                ELSE
                    FOLLOWUPKEY = SCROLLBOXKEY
                    FINISHED = TRUE
                END IF
            ELSEIF ASC(SCROLLBOXKEY) = ASESCAPE THEN                                    ' ESCAPE
                IF SYNCARROWINPUT THEN
                    INPUTTEXT = ""
                    INPUTCURSOR = 0
                    INPUTANCHOR = 0
                END IF
                IF COMPLETIONMODE THEN FOLLOWUPKEY = "CANCELCOMPLETION"
                FINISHED = TRUE
            ELSEIF ASC(SCROLLBOXKEY) = ASSPACE THEN                                     ' SPACE
                IF COMPLETIONMODE THEN
                    FOLLOWUPKEY = SCROLLBOXKEY
                    FINISHED = TRUE
                ELSE
                    SELECTEDITEMNAME = ITEMS(SELECTEDITEM)
                    FINISHED = TRUE
                END IF
            ELSEIF ASC(SCROLLBOXKEY) > ASSPACE ANDALSO ASC(SCROLLBOXKEY) <> 127 THEN    ' > SPACE
                IF COMPLETIONMODE ANDALSO NOT ISIDENTIFIERCHAR(ASC(SCROLLBOXKEY)) THEN
                    FOLLOWUPKEY = SCROLLBOXKEY
                    FINISHED = TRUE
                ELSE
                    DELETEINPUTSELECTION(INPUTTEXT, INPUTCURSOR, INPUTANCHOR)
                    INPUTTEXT = LEFT(INPUTTEXT, INPUTCURSOR) & SCROLLBOXKEY & _
                                MID(INPUTTEXT, INPUTCURSOR + 1)
                    INPUTCURSOR += 1
                    INPUTANCHOR = INPUTCURSOR
                    REDRAWBOX = TRUE
                    REDRAWINPUT = TRUE
                    FILTERINPUTCHANGED = TRUE
                END IF
            END IF
        END IF
        IF NOT FINISHED AND FILTERINPUTCHANGED AND _
           (SYNCARROWINPUT OR COMPLETIONMODE) THEN
            FOLLOWUPKEY = "REFILTER"
            FINISHED = TRUE
        END IF
        IF NOT FINISHED AND FILTERINPUTCHANGED THEN
            APPLYSCROLLBOXFILTER(SELECTEDITEM, FIRSTVISIBLE, BOXHEIGHT, FILTERSTART, _
                                 INPUTTEXT, ITEMS(), REDRAWBOX)
        END IF
        IF NOT FINISHED THEN
            DIM OLDFIRSTVISIBLE AS INTEGER = FIRSTVISIBLE
            IF SELECTEDITEM < FIRSTVISIBLE THEN FIRSTVISIBLE = SELECTEDITEM
            IF SELECTEDITEM > FIRSTVISIBLE + BOXHEIGHT - 1 THEN _
                FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
            IF FIRSTVISIBLE <> OLDFIRSTVISIBLE THEN REDRAWBOX = TRUE
        END IF
        IF NOT FINISHED AND LEN(SCROLLBOXKEY) = 0 THEN SLEEP 1
    LOOP UNTIL FINISHED
    DIM RESTORERECT AS SMALL_RECT = SAVEDRECT
    DIM RESTORESUCCEEDED AS INTEGER
    RESTORESUCCEEDED = WRITECONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @SAVEDBUFFER(0), _
                                           SAVEDSIZE, SAVEDORIGIN, @RESTORERECT)
    IF RESTORESUCCEEDED = 0 THEN MESSAGEBEEP(MB_ICONEXCLAMATION)
    SETCONSOLECURSORPOSITION(CONSOLEOUTPUTHANDLE, CURRENTINFO.DWCURSORPOSITION)
    SETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @SAVEDCURSORINFO)
    COLOR NORMALFG, NORMALBG
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     CURRENT IDENTIFIER PREFIX
'--------------------------------------------------------------------------------------------------
FUNCTION CURRENTIDENTIFIERPREFIX(BYREF IDENTIFIERSTARTCOL AS INTEGER) AS STRING
    IDENTIFIERSTARTCOL = BUFFERCOL
    IF BUFFERCOL <= 0 OR BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN RETURN ""
    DIM ROWPTR AS UBYTE PTR = STRPTR(BUFFERTEXT(BUFFERROW))
    IF NOT ISIDENTIFIERCHAR(ROWPTR[BUFFERCOL - 1]) THEN RETURN ""
    IF BUFFERCOL < LEN(BUFFERTEXT(BUFFERROW)) ANDALSO _
       ISIDENTIFIERCHAR(ROWPTR[BUFFERCOL]) THEN RETURN ""
    IDENTIFIERSTARTCOL = BUFFERCOL - 1
    DO WHILE IDENTIFIERSTARTCOL > 0 ANDALSO _
             ISIDENTIFIERCHAR(ROWPTR[IDENTIFIERSTARTCOL - 1])
        IDENTIFIERSTARTCOL -= 1
    LOOP
    IF NOT ISIDENTIFIERSTART(ROWPTR[IDENTIFIERSTARTCOL]) THEN RETURN ""
    RETURN MID(BUFFERTEXT(BUFFERROW), IDENTIFIERSTARTCOL + 1, _
               BUFFERCOL - IDENTIFIERSTARTCOL)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      ACTIVE WITH CONTEXT TYPE
'--------------------------------------------------------------------------------------------------
FUNCTION ACTIVEWITHCONTEXTTYPE() AS STRING
    DIM WITHTYPES() AS STRING : REDIM WITHTYPES(7)
    DIM WITHDEPTH AS INTEGER
    FOR ROW AS INTEGER = 0 TO BUFFERROW - 1
        DIM CODETEXT AS STRING = LTRIM(DECLARATIONCODETEXT(BUFFERTEXT(ROW)))
        DIM STATEMENTSTART AS INTEGER
        DO WHILE STATEMENTSTART <= LEN(CODETEXT)
            DIM STATEMENTEND AS INTEGER = INSTR(STATEMENTSTART + 1, CODETEXT, ":")
            IF STATEMENTEND = 0 THEN STATEMENTEND = LEN(CODETEXT) + 1
            DIM STATEMENT AS STRING = _
                LTRIM(MID(CODETEXT, STATEMENTSTART + 1, STATEMENTEND - STATEMENTSTART - 1))
            DIM POSITION AS INTEGER
            DIM TOKEN AS STRING
            IF NEXTDECLARATIONTOKEN(STATEMENT, POSITION, TOKEN) THEN
                DIM TOKENKEY AS STRING = UCASE(TOKEN)
                DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR _
                         TOKENKEY = "STATIC"
                    IF NOT NEXTDECLARATIONTOKEN(STATEMENT, POSITION, TOKEN) THEN EXIT DO
                    TOKENKEY = UCASE(TOKEN)
                LOOP
                IF TOKENKEY = "END" THEN
                    IF NEXTDECLARATIONTOKEN(STATEMENT, POSITION, TOKEN) THEN
                        DIM ENDTOKEN AS STRING = UCASE(TOKEN)
                        IF ENDTOKEN = "WITH" THEN
                            IF WITHDEPTH > 0 THEN WITHDEPTH -= 1
                        ELSEIF ENDTOKEN = "SUB" OR ENDTOKEN = "FUNCTION" OR _
                               ENDTOKEN = "PROPERTY" OR ENDTOKEN = "CONSTRUCTOR" OR _
                               ENDTOKEN = "DESTRUCTOR" OR ENDTOKEN = "OPERATOR" THEN
                            WITHDEPTH = 0
                        END IF
                    END IF
                ELSEIF TOKENKEY = "SUB" OR TOKENKEY = "FUNCTION" OR _
                       TOKENKEY = "PROPERTY" OR TOKENKEY = "CONSTRUCTOR" OR _
                       TOKENKEY = "DESTRUCTOR" OR TOKENKEY = "OPERATOR" THEN
                    WITHDEPTH = 0
                ELSEIF TOKENKEY = "WITH" THEN
                    DIM RECEIVER AS STRING
                    DIM RECEIVERTYPE AS STRING
                    DIM RECEIVERSEARCHSTART AS INTEGER = POSITION
                    IF NEXTDECLARATIONTOKEN(STATEMENT, POSITION, RECEIVER) THEN
                        DIM RECEIVERSTART AS INTEGER = POSITION - LEN(RECEIVER)
                        DIM NEXTCOL AS INTEGER = POSITION
                        DO WHILE NEXTCOL < LEN(STATEMENT) ANDALSO _
                                 (STATEMENT[NEXTCOL] = 9 OR STATEMENT[NEXTCOL] = 32)
                            NEXTCOL += 1
                        LOOP
                        DIM RECEIVERLEADINGTEXT AS STRING = _
                            TRIM(MID(STATEMENT, RECEIVERSEARCHSTART + 1, _
                                     RECEIVERSTART - RECEIVERSEARCHSTART))
                        IF RECEIVERLEADINGTEXT = "" ANDALSO NEXTCOL >= LEN(STATEMENT) THEN _
                            RECEIVERTYPE = FINDVARIABLETYPE(RECEIVER)
                    END IF
                    IF WITHDEPTH > UBOUND(WITHTYPES) THEN _
                        REDIM PRESERVE WITHTYPES(UBOUND(WITHTYPES) * 2 + 1)
                    WITHTYPES(WITHDEPTH) = RECEIVERTYPE
                    WITHDEPTH += 1
                END IF
            END IF
            STATEMENTSTART = STATEMENTEND
        LOOP
    NEXT ROW
    IF WITHDEPTH = 0 THEN RETURN ""
    RETURN WITHTYPES(WITHDEPTH - 1)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             CURRENT MEMBER COMPLETION CONTEXT
'--------------------------------------------------------------------------------------------------
FUNCTION CURRENTMEMBERCOMPLETIONCONTEXT(BYREF IDENTIFIERSTARTCOL AS INTEGER, _
                                        BYREF PREFIX AS STRING, _
                                        BYREF TYPENAME AS STRING) AS BOOLEAN
    IDENTIFIERSTARTCOL = BUFFERCOL
    PREFIX = ""
    TYPENAME = ""
    IF BUFFERCOL <= 0 OR BUFFERROW < 0 OR BUFFERROW > UBOUND(BUFFERTEXT) THEN RETURN FALSE
    DIM ROWPTR AS UBYTE PTR = STRPTR(BUFFERTEXT(BUFFERROW))
    DO WHILE IDENTIFIERSTARTCOL > 0 ANDALSO _
             ISIDENTIFIERCHAR(ROWPTR[IDENTIFIERSTARTCOL - 1])
        IDENTIFIERSTARTCOL -= 1
    LOOP
    PREFIX = MID(BUFFERTEXT(BUFFERROW), IDENTIFIERSTARTCOL + 1, _
                 BUFFERCOL - IDENTIFIERSTARTCOL)
    IF IDENTIFIERSTARTCOL <= 0 OR ROWPTR[IDENTIFIERSTARTCOL - 1] <> 46 THEN RETURN FALSE
    DIM RECEIVEREND AS INTEGER = IDENTIFIERSTARTCOL - 1
    DIM RECEIVERSTART AS INTEGER = RECEIVEREND
    DO WHILE RECEIVERSTART > 0 ANDALSO ISIDENTIFIERCHAR(ROWPTR[RECEIVERSTART - 1])
        RECEIVERSTART -= 1
    LOOP
    IF RECEIVERSTART >= RECEIVEREND THEN
        TYPENAME = ACTIVEWITHCONTEXTTYPE()
        RETURN TYPENAME <> ""
    END IF
    IF NOT ISIDENTIFIERSTART(ROWPTR[RECEIVERSTART]) THEN RETURN FALSE
    DIM RECEIVER AS STRING = MID(BUFFERTEXT(BUFFERROW), RECEIVERSTART + 1, _
                                  RECEIVEREND - RECEIVERSTART)
    TYPENAME = FINDVARIABLETYPE(RECEIVER)
    RETURN TYPENAME <> ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   COLLECT TYPE MEMBER MATCHES
'--------------------------------------------------------------------------------------------------
SUB COLLECTTYPEMEMBERMATCHES(BYREF TYPENAME AS STRING, BYREF PREFIX AS STRING, _
                             MATCHES() AS STRING, BYREF MATCHCOUNT AS INTEGER)
    MATCHCOUNT = 0
    DIM MATCHCAPACITY AS INTEGER = 16
    REDIM MATCHES(MATCHCAPACITY - 1)
    DIM MATCHKEYS() AS STRING : REDIM MATCHKEYS(MATCHCAPACITY - 1)
    DIM TYPEKEY AS STRING = UCASE(TYPENAME)
    DIM PREFIXKEY AS STRING = UCASE(PREFIX)
    FOR SOURCE AS INTEGER = 0 TO 1
        DIM SOURCECOUNT AS INTEGER = IIF(SOURCE = 0, ACTIVETYPEMEMBERCOUNT, _
                                                    INCLUDEDTYPEMEMBERCOUNT)
        FOR INDEX AS INTEGER = 0 TO SOURCECOUNT - 1
            DIM OWNER AS STRING
            DIM MEMBERNAME AS STRING
            IF SOURCE = 0 THEN
                OWNER = ACTIVETYPEMEMBEROWNERS(INDEX)
                MEMBERNAME = ACTIVETYPEMEMBERNAMES(INDEX)
            ELSE
                OWNER = INCLUDEDTYPEMEMBEROWNERS(INDEX)
                MEMBERNAME = INCLUDEDTYPEMEMBERNAMES(INDEX)
            END IF
            DIM MEMBERKEY AS STRING = UCASE(MEMBERNAME)
            IF UCASE(OWNER) <> TYPEKEY OR _
               NOT IDENTIFIERKEYMATCHESPREFIX(MEMBERKEY, PREFIXKEY) THEN CONTINUE FOR
            DIM DUPLICATE AS BOOLEAN
            FOR MATCHINDEX AS INTEGER = 0 TO MATCHCOUNT - 1
                IF MATCHKEYS(MATCHINDEX) = MEMBERKEY THEN DUPLICATE = TRUE : EXIT FOR
            NEXT MATCHINDEX
            IF DUPLICATE THEN CONTINUE FOR
            IF MATCHCOUNT >= MATCHCAPACITY THEN
                MATCHCAPACITY *= 2
                REDIM PRESERVE MATCHES(MATCHCAPACITY - 1)
                REDIM PRESERVE MATCHKEYS(MATCHCAPACITY - 1)
            END IF
            MATCHES(MATCHCOUNT) = MEMBERNAME
            MATCHKEYS(MATCHCOUNT) = MEMBERKEY
            MATCHCOUNT += 1
        NEXT INDEX
    NEXT SOURCE
    DIM SORTGAP AS INTEGER = MATCHCOUNT \ 2
    DO WHILE SORTGAP > 0
        FOR SORTINDEX AS INTEGER = SORTGAP TO MATCHCOUNT - 1
            DIM SORTVALUE AS STRING = MATCHES(SORTINDEX)
            DIM SORTKEY AS STRING = MATCHKEYS(SORTINDEX)
            DIM INSERTINDEX AS INTEGER = SORTINDEX
            DO WHILE INSERTINDEX >= SORTGAP
                IF MATCHKEYS(INSERTINDEX - SORTGAP) <= SORTKEY THEN EXIT DO
                MATCHES(INSERTINDEX) = MATCHES(INSERTINDEX - SORTGAP)
                MATCHKEYS(INSERTINDEX) = MATCHKEYS(INSERTINDEX - SORTGAP)
                INSERTINDEX -= SORTGAP
            LOOP
            MATCHES(INSERTINDEX) = SORTVALUE
            MATCHKEYS(INSERTINDEX) = SORTKEY
        NEXT SORTINDEX
        SORTGAP \= 2
    LOOP
    IF MATCHCOUNT = 0 THEN REDIM MATCHES(0) _
                      ELSE REDIM PRESERVE MATCHES(MATCHCOUNT - 1)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                   APPLY IDENTIFIER COMPLETION
'--------------------------------------------------------------------------------------------------
DECLARE SUB BEGINBUFFEREDIT(BYVAL STARTROW AS INTEGER, BYVAL BEFORECOUNT AS INTEGER, _
                            BYVAL AFTERCOUNT AS INTEGER)
DECLARE FUNCTION COMMITBUFFEREDIT(BYVAL KIND AS STRING) AS BOOLEAN
SUB APPLYIDENTIFIERCOMPLETION(BYVAL IDENTIFIERSTARTCOL AS INTEGER, _
                              BYVAL IDENTIFIER AS STRING)
    IF LOCKKEYACTIVE(VK_CAPITAL) THEN IDENTIFIER = UCASE(IDENTIFIER)
    BEGINBUFFEREDIT(BUFFERROW, 1, 1)
    DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(BUFFERROW), IDENTIFIERSTARTCOL)
    DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), BUFFERCOL + 1)
    BUFFERTEXT(BUFFERROW) = LEFTPART & IDENTIFIER & RIGHTPART
    BUFFERCOL = IDENTIFIERSTARTCOL + LEN(IDENTIFIER)
    TARGETCOL = BUFFERCOL
    REVEALCURSORHORIZONTALLY()
    COMMITBUFFEREDIT("COMPLETE")
    COLLECTCURRENTROWDECLARATIONS(BUFFERROW)
    IDENTIFIERDECLARATIONEDITROW = -1
    IDENTIFIERDECLARATIONEDITBUFFERID = 0
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    SHOW IDENTIFIER COMPLETION
'--------------------------------------------------------------------------------------------------
DECLARE SUB HANDLEEDITKEYS(BYVAL EDITKEY AS STRING, BYVAL EDITTEXTKEY AS BOOLEAN, _
                           BYVAL EDITEXTENDEDKEY AS BOOLEAN)
DECLARE SUB HANDLENAVIGATIONKEYS(BYVAL NAVKEY AS STRING, BYVAL NAVTEXTKEY AS BOOLEAN, _
                                 BYVAL NAVEXTENDEDKEY AS BOOLEAN)
DECLARE FUNCTION HASNONEMPTYSELECTION() AS BOOLEAN
DECLARE SUB REBUILDIDENTIFIERCACHEFILE()
SUB SHOWIDENTIFIERCOMPLETION()
    IF NOT IDENTIFIERCOMPLETIONENABLED OR IDENTIFIERCOMPLETIONACTIVE THEN EXIT SUB
    IF SYNTAXHIGHLIGHTINGENABLED() = FALSE ORELSE HASNONEMPTYSELECTION() THEN EXIT SUB
    IF IDENTIFIERCACHESYNCPENDING THEN SYNCHRONIZEACTIVEIDENTIFIERCACHE()
    DIM LASTDECLARATIONROW AS INTEGER = BUFFERROW
    IF IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
       IDENTIFIERDECLARATIONEDITROW = BUFFERROW THEN LASTDECLARATIONROW -= 1
    IF NOT KNOWNIDENTIFIERSINITIALIZED ORELSE _
       KNOWNIDENTIFIERSBUFFERID <> ACTIVEBUFFERID() ORELSE _
       KNOWNIDENTIFIERSLASTDECLARATIONROW <> LASTDECLARATIONROW THEN _
        REBUILDKNOWNIDENTIFIERSATCURSOR()
    DIM IDENTIFIERSTARTCOL AS INTEGER
    DIM PREFIX AS STRING
    DIM MEMBERTYPENAME AS STRING
    DIM MEMBERCOMPLETION AS BOOLEAN = _
        CURRENTMEMBERCOMPLETIONCONTEXT(IDENTIFIERSTARTCOL, PREFIX, MEMBERTYPENAME)
    IF NOT MEMBERCOMPLETION THEN
        PREFIX = CURRENTIDENTIFIERPREFIX(IDENTIFIERSTARTCOL)
        IF LEN(PREFIX) < 3 THEN EXIT SUB
    END IF
    IF IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = ACTIVEBUFFERID() ANDALSO _
       IDENTIFIERCOMPLETIONDISMISSEDROW = BUFFERROW ANDALSO _
       IDENTIFIERCOMPLETIONDISMISSEDCOL = IDENTIFIERSTARTCOL THEN EXIT SUB
    DIM MATCHES() AS STRING
    DIM MATCHCOUNT AS INTEGER
    IF MEMBERCOMPLETION THEN
        COLLECTTYPEMEMBERMATCHES(MEMBERTYPENAME, PREFIX, MATCHES(), MATCHCOUNT)
    ELSE
        COLLECTIDENTIFIERMATCHES(PREFIX, MATCHES(), MATCHCOUNT)
    END IF
    IF MATCHCOUNT = 0 THEN
        IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = ACTIVEBUFFERID()
        IDENTIFIERCOMPLETIONDISMISSEDROW = BUFFERROW
        IDENTIFIERCOMPLETIONDISMISSEDCOL = IDENTIFIERSTARTCOL
        EXIT SUB
    END IF
    IDENTIFIERCOMPLETIONACTIVE = TRUE
    DO
        DIM BOXWIDTH AS INTEGER = 4
        FOR MATCHINDEX AS INTEGER = 0 TO MATCHCOUNT - 1
            IF LEN(MATCHES(MATCHINDEX)) + 2 > BOXWIDTH THEN _
                BOXWIDTH = LEN(MATCHES(MATCHINDEX)) + 2
        NEXT MATCHINDEX
        IF BOXWIDTH > SCREENCOLS THEN BOXWIDTH = SCREENCOLS
        DIM IDENTIFIERSCREENROW AS INTEGER = BUFFERROW - BUFFERTOP + 2
        DIM IDENTIFIERSCREENCOL AS INTEGER = GUTTERCOLS + IDENTIFIERSTARTCOL - BUFFERLEFT
        IF IDENTIFIERSCREENCOL < GUTTERCOLS THEN IDENTIFIERSCREENCOL = GUTTERCOLS
        DIM ROOMBELOW AS INTEGER = SCREENROWS - IDENTIFIERSCREENROW - 1
        DIM ROOMABOVE AS INTEGER = IDENTIFIERSCREENROW - 2
        DIM BOXHEIGHT AS INTEGER = MATCHCOUNT
        DIM BOXROW AS INTEGER
        IF BOXHEIGHT <= ROOMBELOW THEN
            BOXROW = IDENTIFIERSCREENROW + 1
        ELSEIF ROOMABOVE > 0 THEN
            IF BOXHEIGHT > ROOMABOVE THEN BOXHEIGHT = ROOMABOVE
            BOXROW = IDENTIFIERSCREENROW - BOXHEIGHT
        ELSE
            BOXHEIGHT = 1
            IF IDENTIFIERSCREENROW < SCREENROWS THEN _
                BOXROW = IDENTIFIERSCREENROW + 1 _
            ELSE _
                BOXROW = IDENTIFIERSCREENROW - 1
        END IF
        DIM SELECTEDITEMNAME AS STRING
        DIM FOLLOWUPKEY AS STRING
        DIM INPUTTEXT AS STRING = PREFIX
        DIM PREFERREDMATCHINDEX AS INTEGER
        FOR MATCHINDEX AS INTEGER = 0 TO MATCHCOUNT - 1
            IF UCASE(MATCHES(MATCHINDEX)) = UCASE(PREFIX) THEN
                PREFERREDMATCHINDEX = MATCHINDEX
                EXIT FOR
            END IF
        NEXT MATCHINDEX
        SCROLLBOX(BOXROW, IDENTIFIERSCREENCOL, BOXWIDTH, BOXHEIGHT, MATCHES(), _
                  SELECTEDITEMNAME, FOLLOWUPKEY, INPUTTEXT, 1, PREFERREDMATCHINDEX, _
                  -1, 0, FALSE, TRUE)
        IF SELECTEDITEMNAME <> "" THEN
            IDENTIFIERCOMPLETIONACTIVE = FALSE
            APPLYIDENTIFIERCOMPLETION(IDENTIFIERSTARTCOL, SELECTEDITEMNAME)
            EXIT SUB
        END IF
        IF FOLLOWUPKEY = "REFILTER" THEN
            IF LEN(INPUTTEXT) = LEN(PREFIX) + 1 ANDALSO _
               LEFT(INPUTTEXT, LEN(PREFIX)) = PREFIX THEN
                HANDLEEDITKEYS(RIGHT(INPUTTEXT, 1), TRUE, FALSE)
            ELSEIF LEN(INPUTTEXT) + 1 = LEN(PREFIX) ANDALSO _
                   LEFT(PREFIX, LEN(INPUTTEXT)) = INPUTTEXT THEN
                HANDLEEDITKEYS(CHR(ASBACKSPACE), TRUE, FALSE)
            ELSE
                EXIT DO
            END IF
            IF BUFFERCOL = IDENTIFIERSTARTCOL THEN
                PREFIX = ""
            ELSE
                DIM CURRENTSTARTCOL AS INTEGER
                IF MEMBERCOMPLETION THEN
                    DIM CURRENTMEMBERTYPE AS STRING
                    IF NOT CURRENTMEMBERCOMPLETIONCONTEXT(CURRENTSTARTCOL, PREFIX, _
                                                          CURRENTMEMBERTYPE) THEN EXIT DO
                    IF CURRENTSTARTCOL <> IDENTIFIERSTARTCOL OR _
                       UCASE(CURRENTMEMBERTYPE) <> UCASE(MEMBERTYPENAME) THEN EXIT DO
                ELSE
                    PREFIX = CURRENTIDENTIFIERPREFIX(CURRENTSTARTCOL)
                    IF PREFIX = "" OR CURRENTSTARTCOL <> IDENTIFIERSTARTCOL THEN EXIT DO
                END IF
            END IF
            IF PREFIX = "" ANDALSO NOT MEMBERCOMPLETION THEN CONTINUE DO
            IF MEMBERCOMPLETION THEN
                COLLECTTYPEMEMBERMATCHES(MEMBERTYPENAME, PREFIX, MATCHES(), MATCHCOUNT)
            ELSE
                COLLECTIDENTIFIERMATCHES(PREFIX, MATCHES(), MATCHCOUNT)
            END IF
            IF MATCHCOUNT = 0 THEN
                IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = ACTIVEBUFFERID()
                IDENTIFIERCOMPLETIONDISMISSEDROW = BUFFERROW
                IDENTIFIERCOMPLETIONDISMISSEDCOL = IDENTIFIERSTARTCOL
                EXIT DO
            END IF
            CONTINUE DO
        END IF
        IDENTIFIERCOMPLETIONACTIVE = FALSE
        IF FOLLOWUPKEY = "TOGGLECOMPLETION" THEN
            IDENTIFIERCOMPLETIONENABLED = FALSE
            INCLUDEIDENTIFIERCOLLECTIONPENDING = FALSE
            COMPLETIONCOMMANDHANDLED = TRUE
            IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = 0
            IDENTIFIERCOMPLETIONDISMISSEDROW = -1
            IDENTIFIERCOMPLETIONDISMISSEDCOL = -1
            SYNCHRONIZEACTIVEIDENTIFIERCACHE()
            REDRAWALL()
            EXIT SUB
        ELSEIF FOLLOWUPKEY = "REBUILDIDENTIFIERCACHE" THEN
            REBUILDIDENTIFIERCACHEFILE()
            EXIT SUB
        ELSEIF FOLLOWUPKEY = "CANCELCOMPLETION" THEN
            IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = ACTIVEBUFFERID()
            IDENTIFIERCOMPLETIONDISMISSEDROW = BUFFERROW
            IDENTIFIERCOMPLETIONDISMISSEDCOL = IDENTIFIERSTARTCOL
            REDRAWALL()
            EXIT SUB
        ELSEIF LEN(FOLLOWUPKEY) = 2 THEN
            HANDLENAVIGATIONKEYS(FOLLOWUPKEY, FALSE, TRUE)
            HANDLEEDITKEYS(FOLLOWUPKEY, FALSE, TRUE)
            EXIT SUB
        ELSEIF LEN(FOLLOWUPKEY) = 1 ANDALSO ASC(FOLLOWUPKEY) >= ASSPACE THEN
            IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = 0
            IDENTIFIERCOMPLETIONDISMISSEDROW = -1
            IDENTIFIERCOMPLETIONDISMISSEDCOL = -1
            HANDLEEDITKEYS(FOLLOWUPKEY, TRUE, FALSE)
        END IF
        REDRAWALL()
        EXIT SUB
    LOOP
    IDENTIFIERCOMPLETIONACTIVE = FALSE
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                 SCROLL TO ROW
'--------------------------------------------------------------------------------------------------
SUB SCROLLTO(TOP AS INTEGER, ROW AS INTEGER = -1)
    DIM OLDROW AS INTEGER = BUFFERROW - BUFFERTOP           ' STORE OLD ROW FROM TOP
    DIM MAXTOP AS INTEGER = MAXIMUMBUFFERTOP()              ' LAST LINE MAY REACH VIEWPORT TOP
    IF TOP    <       0 THEN TOP       =      0             ' SCROLL BEFORE START, SET TO START
    IF TOP    >  MAXTOP THEN TOP       = MAXTOP             ' SCROLL AFTER  END,   SET TO END
    BUFFERTOP  = TOP                                        ' SCROLL TO TARGET
    IF ROW    >=     0 THEN BUFFERROW  = ROW _              ' TARGET ROW NOT NEGATIVE, GO THERE
                       ELSE BUFFERROW  = BUFFERTOP + OLDROW ' ELSE GO TO STORED ROW FROM NEW TOP
    IF BUFFERROW < BUFFERTOP THEN _
        BUFFERROW = BUFFERTOP                               ' IF ROW ABOVE TOP, MOVE TO TOP
    IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN _
        BUFFERROW = BUFFERTOP + VISIBLEROWS - 1             ' IF ROW BELOW BOTTOM, MOVE TO BOTTOM
    IF BUFFERROW > UBOUND(BUFFERTEXT) THEN _
        BUFFERROW = UBOUND(BUFFERTEXT)                      ' IF ROW AFTER TEXT END, MOVE TO END
    BUFFERCOL = TARGETCOL                                   ' RECALL OUR COLUMN TARGET
    IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
        BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))              ' CLAMP COLUMN AT LINE LENGTH
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      REVEAL CURSOR VERTICALLY
'--------------------------------------------------------------------------------------------------
SUB REVEALCURSORVERTICALLY()
    IF BUFFERROW < BUFFERTOP THEN BUFFERTOP = BUFFERROW
    IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN BUFFERTOP = BUFFERROW - VISIBLEROWS + 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                               CHARACTER CLASS
'--------------------------------------------------------------------------------------------------
FUNCTION CHARACTERCLASS(BYVAL CHARACTER AS STRING, BYVAL TABISSPACE AS BOOLEAN = TRUE) AS INTEGER
    IF INSTR(IDENTIFIERCHARS, UCASE(CHARACTER)) > 0 THEN RETURN CHARACTERWORD
    IF CHARACTER = " " THEN RETURN CHARACTERSPACE
    IF TABISSPACE AND CHARACTER = CHR(9) THEN RETURN CHARACTERSPACE
    RETURN CHARACTERSYMBOL
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        CLEAR MULTI-SELECTIONS
'--------------------------------------------------------------------------------------------------
SUB CLEARMULTISELECTIONS()
    MULTISELECTIONCOUNT = 0
    ACTIVEMULTISELECTION = -1
    REDIM MULTISELECTIONS(0)
    IF SELECTMODE = "MUL" THEN SELECTMODE = "LIN"
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 CENTER ACTIVE MULTI-SELECTION
'--------------------------------------------------------------------------------------------------
SUB CENTERACTIVEMULTISELECTION()
    IF ACTIVEMULTISELECTION < 0 OR ACTIVEMULTISELECTION >= MULTISELECTIONCOUNT THEN EXIT SUB
    DIM MATCHROW AS INTEGER = MULTISELECTIONS(ACTIVEMULTISELECTION).BUFFERROW
    DIM MATCHLEFT AS INTEGER = MULTISELECTIONS(ACTIVEMULTISELECTION).LEFTCOL
    DIM MATCHRIGHT AS INTEGER = MULTISELECTIONS(ACTIVEMULTISELECTION).RIGHTCOL
    DIM MATCHROWISVISIBLE AS BOOLEAN
    MATCHROWISVISIBLE = MATCHROW >= BUFFERTOP AND _
                        MATCHROW < BUFFERTOP + VISIBLEROWS
    IF NOT MATCHROWISVISIBLE THEN
        TARGETCOL = MATCHLEFT
        SCROLLTO(MATCHROW - (VISIBLEROWS \ 2), MATCHROW)
    END IF
    DIM MATCHCOLISVISIBLE AS BOOLEAN
    MATCHCOLISVISIBLE = MATCHLEFT >= BUFFERLEFT AND _
                        MATCHRIGHT <= BUFFERLEFT + VISIBLECOLS + 1
    IF NOT MATCHCOLISVISIBLE THEN
        BUFFERLEFT = MATCHLEFT - (VISIBLECOLS \ 2)
        IF BUFFERLEFT < 0 THEN BUFFERLEFT = 0
        IF MATCHRIGHT > BUFFERLEFT + VISIBLECOLS + 1 THEN _
            BUFFERLEFT = MATCHRIGHT - VISIBLECOLS - 1
        DIM RIGHTMOSTBUFFERLEFT AS INTEGER = LEN(BUFFERTEXT(MATCHROW)) - VISIBLECOLS
        IF RIGHTMOSTBUFFERLEFT < 0 THEN RIGHTMOSTBUFFERLEFT = 0
        IF BUFFERLEFT > RIGHTMOSTBUFFERLEFT THEN BUFFERLEFT = RIGHTMOSTBUFFERLEFT
    END IF
    BUFFERROW = MATCHROW
    BUFFERCOL = MATCHLEFT
    TARGETCOL = BUFFERCOL
    SELECTTOP = MATCHROW
    SELECTBOTTOM = MATCHROW
    SELECTLEFT = MATCHLEFT
    SELECTRIGHT = MATCHRIGHT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                   ACTIVATE FIND MATCH PREVIEW
'--------------------------------------------------------------------------------------------------
SUB ACTIVATEFINDMATCH(BYVAL MATCHINDEX AS INTEGER, BYVAL FINDISREPLACING AS BOOLEAN, _
                      BYREF REPLACEMENTCHANGED AS BOOLEAN, BYREF REDRAWFIND AS BOOLEAN)
    IF MATCHINDEX < 0 OR MATCHINDEX >= MULTISELECTIONCOUNT THEN EXIT SUB
    ACTIVEMULTISELECTION = MATCHINDEX
    CENTERACTIVEMULTISELECTION()
    IF FINDISREPLACING AND REPLACEMETHOD = "ONE" THEN REPLACEMENTCHANGED = TRUE
    REDRAWFIND = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       UPDATE MULTI-SELECTIONS
'--------------------------------------------------------------------------------------------------
SUB UPDATEMULTISELECTIONS(SEARCHTEXT AS STRING, ANCHORROW AS INTEGER, ANCHORCOL AS INTEGER, _
                          SHOWGLOBALRANGEMATCHES AS BOOLEAN = FALSE)
    CLEARMULTISELECTIONS()
    IF LEN(SEARCHTEXT) = 0 THEN
        SELECTING = FALSE
        EXIT SUB
    END IF
    DIM IGNORECASE AS BOOLEAN = NOT FINDCASESENSITIVE
    DIM MATCHSEARCHTEXT AS STRING = IIF(IGNORECASE, UCASE(SEARCHTEXT), SEARCHTEXT)
    DIM BESTROWDISTANCE AS INTEGER = &H7FFFFFFF
    DIM BESTCOLDISTANCE AS INTEGER = &H7FFFFFFF
    DIM BESTEXACTMATCH AS BOOLEAN
    DIM MATCHCAPACITY AS INTEGER = 128
    REDIM MULTISELECTIONS(MATCHCAPACITY - 1)
    DIM USERANGEFILTER AS BOOLEAN = FINDRANGEACTIVE AND NOT SHOWGLOBALRANGEMATCHES
    DIM FIRSTSEARCHROW AS INTEGER = IIF(USERANGEFILTER, FINDRANGETOP, 0)
    DIM LASTSEARCHROW AS INTEGER = IIF(USERANGEFILTER, FINDRANGEBOTTOM, UBOUND(BUFFERTEXT))
    FOR ROW AS INTEGER = FIRSTSEARCHROW TO LASTSEARCHROW
        DIM ROWTEXT AS STRING = BUFFERTEXT(ROW)
        DIM MATCHROWTEXT AS STRING = IIF(IGNORECASE, UCASE(ROWTEXT), ROWTEXT)
        DIM MATCHPOSITION AS INTEGER = INSTR(MATCHROWTEXT, MATCHSEARCHTEXT)
        DO WHILE MATCHPOSITION > 0
            DIM MATCHLEFT AS INTEGER = MATCHPOSITION - 1
            DIM MATCHRIGHT AS INTEGER = MATCHLEFT + LEN(SEARCHTEXT)
            DIM VALIDMATCH AS BOOLEAN = TRUE
            IF USERANGEFILTER THEN
                DIM RANGEROWLEFT AS INTEGER
                DIM RANGEROWRIGHT AS INTEGER
                IF NOT GETFINDRANGEROW(ROW, RANGEROWLEFT, RANGEROWRIGHT) OR _
                    MATCHLEFT < RANGEROWLEFT OR MATCHRIGHT > RANGEROWRIGHT THEN _
                    VALIDMATCH = FALSE
            END IF
            IF FINDMETHOD = "WRD" THEN
                IF MATCHLEFT > 0 THEN
                    IF CHARACTERCLASS(MID(ROWTEXT, MATCHLEFT, 1)) = CHARACTERWORD THEN _
                        VALIDMATCH = FALSE
                END IF
                IF MATCHRIGHT < LEN(ROWTEXT) THEN
                    IF CHARACTERCLASS(MID(ROWTEXT, MATCHRIGHT + 1, 1)) = CHARACTERWORD THEN _
                        VALIDMATCH = FALSE
                END IF
            END IF
            IF VALIDMATCH THEN
                IF MULTISELECTIONCOUNT >= MATCHCAPACITY THEN
                    MATCHCAPACITY *= 2
                    REDIM PRESERVE MULTISELECTIONS(MATCHCAPACITY - 1)
                END IF
                MULTISELECTIONS(MULTISELECTIONCOUNT).BUFFERROW = ROW
                MULTISELECTIONS(MULTISELECTIONCOUNT).LEFTCOL = MATCHLEFT
                MULTISELECTIONS(MULTISELECTIONCOUNT).RIGHTCOL = MATCHRIGHT
                DIM ROWDISTANCE AS INTEGER = ABS(ROW - ANCHORROW)
                DIM COLDISTANCE AS INTEGER
                IF ANCHORCOL < MATCHLEFT THEN
                    COLDISTANCE = MATCHLEFT - ANCHORCOL
                ELSEIF ANCHORCOL >= MATCHRIGHT THEN
                    COLDISTANCE = ANCHORCOL - MATCHRIGHT + 1
                END IF
                DIM EXACTANCHORMATCH AS BOOLEAN
                IF ROW = ANCHORROW AND MATCHLEFT = ANCHORCOL THEN EXACTANCHORMATCH = TRUE
                DIM BETTERANCHORMATCH AS BOOLEAN
                IF EXACTANCHORMATCH THEN
                    BETTERANCHORMATCH = NOT BESTEXACTMATCH
                ELSEIF NOT BESTEXACTMATCH THEN
                    BETTERANCHORMATCH = ROWDISTANCE < BESTROWDISTANCE OR _
                        (ROWDISTANCE = BESTROWDISTANCE AND COLDISTANCE < BESTCOLDISTANCE)
                END IF
                IF BETTERANCHORMATCH THEN
                    ACTIVEMULTISELECTION = MULTISELECTIONCOUNT
                    BESTROWDISTANCE = ROWDISTANCE
                    BESTCOLDISTANCE = COLDISTANCE
                    BESTEXACTMATCH = EXACTANCHORMATCH
                END IF
                MULTISELECTIONCOUNT += 1
            END IF
            DIM MATCHSTEP AS INTEGER = IIF(SHOWGLOBALRANGEMATCHES AND VALIDMATCH, _
                                           LEN(SEARCHTEXT), 1)
            MATCHPOSITION = INSTR(MATCHPOSITION + MATCHSTEP, MATCHROWTEXT, MATCHSEARCHTEXT)
        LOOP
    NEXT ROW
    IF MULTISELECTIONCOUNT > 0 THEN
        REDIM PRESERVE MULTISELECTIONS(MULTISELECTIONCOUNT - 1)
        SELECTMODE = "MUL"
        SELECTING = TRUE
        CENTERACTIVEMULTISELECTION()
    ELSE
        SELECTING = FALSE
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  APPLY LIVE MULTI-REPLACEMENT
'--------------------------------------------------------------------------------------------------
SUB APPLYLIVEREPLACEMENT(ORIGINALTEXT() AS STRING, _
                         ORIGINALMATCHES() AS MULTISELECTIONTYPE, _
                         MATCHCOUNT AS INTEGER, REPLACETEXT AS STRING, _
                         ACTIVEINDEX AS INTEGER)
    DIM MATCHINDEX AS INTEGER
    DIM REPLACEMENTOUTPUT AS STRING = REPLACETEXT
    FOR ROW AS INTEGER = 0 TO UBOUND(ORIGINALTEXT)
        DIM SOURCETEXT AS STRING = ORIGINALTEXT(ROW)
        DIM RANGEROWACTIVE AS BOOLEAN = FINDRANGEACTIVE AND _
            ROW >= FINDRANGETOP AND ROW <= FINDRANGEBOTTOM
        DIM ORIGINALRANGELEFT AS INTEGER
        DIM ORIGINALRANGERIGHT AS INTEGER
        DIM MAPPEDRANGELEFT AS INTEGER
        DIM MAPPEDRANGERIGHT AS INTEGER
        IF RANGEROWACTIVE THEN
            ORIGINALRANGELEFT = FINDRANGELEFTS(ROW)
            ORIGINALRANGERIGHT = FINDRANGERIGHTS(ROW)
            MAPPEDRANGELEFT = ORIGINALRANGELEFT
            MAPPEDRANGERIGHT = ORIGINALRANGERIGHT
        END IF
        DIM RESULT AS STRING
        DIM SOURCECOL AS INTEGER
        DO WHILE MATCHINDEX < MATCHCOUNT
            IF ORIGINALMATCHES(MATCHINDEX).BUFFERROW <> ROW THEN EXIT DO
            DIM MATCHLEFT AS INTEGER = ORIGINALMATCHES(MATCHINDEX).LEFTCOL
            DIM MATCHRIGHT AS INTEGER = ORIGINALMATCHES(MATCHINDEX).RIGHTCOL
            IF MATCHLEFT > SOURCECOL THEN _
                RESULT &= MID(SOURCETEXT, SOURCECOL + 1, MATCHLEFT - SOURCECOL)
            MULTISELECTIONS(MATCHINDEX).BUFFERROW = ROW
            MULTISELECTIONS(MATCHINDEX).LEFTCOL = LEN(RESULT)
            DIM REPLACETHISMATCH AS BOOLEAN
            SELECT CASE REPLACEMETHOD
                CASE "ONE": REPLACETHISMATCH = (MATCHINDEX = ACTIVEINDEX)
                CASE "RNG": REPLACETHISMATCH = MATCHISINFINDRANGE(ROW, MATCHLEFT, MATCHRIGHT)
                CASE ELSE : REPLACETHISMATCH = TRUE
            END SELECT
            IF REPLACETHISMATCH THEN
                DIM REPLACEMENTDELTA AS INTEGER = LEN(REPLACEMENTOUTPUT) - _
                                                  (MATCHRIGHT - MATCHLEFT)
                IF RANGEROWACTIVE THEN
                    IF MATCHRIGHT <= ORIGINALRANGELEFT THEN
                        MAPPEDRANGELEFT += REPLACEMENTDELTA
                    ELSEIF MATCHLEFT < ORIGINALRANGELEFT THEN
                        MAPPEDRANGELEFT = LEN(RESULT)
                    END IF
                    IF MATCHRIGHT <= ORIGINALRANGERIGHT THEN
                        MAPPEDRANGERIGHT += REPLACEMENTDELTA
                    ELSEIF MATCHLEFT < ORIGINALRANGERIGHT THEN
                        MAPPEDRANGERIGHT = LEN(RESULT) + LEN(REPLACEMENTOUTPUT)
                    END IF
                END IF
                RESULT &= REPLACEMENTOUTPUT
            ELSE
                RESULT &= MID(SOURCETEXT, MATCHLEFT + 1, MATCHRIGHT - MATCHLEFT)
            END IF
            MULTISELECTIONS(MATCHINDEX).RIGHTCOL = LEN(RESULT)
            IF MATCHRIGHT > SOURCECOL THEN SOURCECOL = MATCHRIGHT
            MATCHINDEX += 1
        LOOP
        IF RANGEROWACTIVE THEN
            FINDRANGELEFTS(ROW) = MAPPEDRANGELEFT
            FINDRANGERIGHTS(ROW) = MAPPEDRANGERIGHT
            IF FINDRANGERIGHTS(ROW) < FINDRANGELEFTS(ROW) THEN _
                FINDRANGERIGHTS(ROW) = FINDRANGELEFTS(ROW)
        END IF
        RESULT &= MID(SOURCETEXT, SOURCECOL + 1)
        BUFFERTEXT(ROW) = RESULT
    NEXT ROW
    IF FINDRANGEACTIVE THEN
        FINDRANGELEFT = FINDRANGELEFTS(FINDRANGETOP)
        FINDRANGERIGHT = FINDRANGERIGHTS(FINDRANGEBOTTOM)
    END IF
    CENTERACTIVEMULTISELECTION()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                               CLEAR SELECTION
'--------------------------------------------------------------------------------------------------
SUB CLEARSELECTION()
    DIM CLEARINGBLOCKSELECTION AS BOOLEAN = (SELECTMODE = "BLK" AND SELECTING)
    CLEARMULTISELECTIONS()
    IF CLEARINGBLOCKSELECTION AND BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
        BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        TARGETCOL = BUFFERCOL
    END IF
    SELANCHORROW = BUFFERROW                                ' SET THE SELECTION ANCHOR TO CURRENT
    SELANCHORCOL = BUFFERCOL                                ' CURSOR ROW AND COL POSITIONS
    SELECTTOP    = BUFFERROW                                ' SET ALL FOUR SIDES OF THE SELECT
    SELECTLEFT   = BUFFERCOL                                ' RECT ALSO TO THE CURSOR POSITION
    SELECTBOTTOM = BUFFERROW                                ' SO WE CAN START FROM THERE WITH
    SELECTRIGHT  = BUFFERCOL                                ' NEW SELECTION OR JUST MOVE THE CURSOR
    SELECTING    = FALSE                                    ' NOW WE'RE NOT SELECTING ANYMORE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                               START SELECTION
'--------------------------------------------------------------------------------------------------
SUB STARTSELECTION()
    IF BUFFERREADONLY THEN EXIT SUB
    IF NOT SELECTING THEN                                   ' WHEN WE ARE NOT SELECTING
        CLEARSELECTION()                                    ' WE CLEAR A PREVIOUS SELECTION FIRST
        SELECTCUT    = FALSE                                ' RESET DEBOUNCING FLAG FOR CUT
        SELECTCOPIED = FALSE                                ' RESET DEBOUNCING FLAG FOR COPY
        SELECTPASTED = FALSE                                ' RESET DEBOUNCING FLAG FOR PASTE
        SELECTLINE   = FALSE                                ' RESET THE TRIPLECLICK FLAG
    END IF
    SELECTING = TRUE                                        ' NOW WE'RE SELECTING AGAIN
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                              UPDATE SELECTION
'--------------------------------------------------------------------------------------------------
SUB UPDATESELECTION()
    IF BUFFERREADONLY THEN
        CLEARSELECTION()
        EXIT SUB
    END IF
    SELECTTOP    = IIF(BUFFERROW < SELANCHORROW, _          ' IF SELECTING UP
                       BUFFERROW, SELANCHORROW)             ' CURSOR IS TOP, ANCHOR IS BOTTOM
    SELECTBOTTOM = IIF(BUFFERROW > SELANCHORROW, _          ' IF SELECTING DOWN
                       BUFFERROW, SELANCHORROW)             ' CURSOR IS BOTTOM, ANCHOR IS TOP
    IF SELECTMODE = "BLK" THEN
        SELECTLEFT = IIF(BUFFERCOL < SELANCHORCOL, BUFFERCOL, SELANCHORCOL)
        SELECTRIGHT = IIF(BUFFERCOL > SELANCHORCOL, BUFFERCOL, SELANCHORCOL)
    ELSEIF (BUFFERROW < SELANCHORROW) OR _
        (BUFFERROW = SELANCHORROW AND _
         BUFFERCOL < SELANCHORCOL) THEN                     ' IF SELECTING UP OR LEFT
        SELECTLEFT  = BUFFERCOL                             ' CURSOR IS THE TOP-LEFT END
        SELECTRIGHT = SELANCHORCOL                          ' ANCHOR IS THE BOTTOM-RIGHT END
    ELSE                                                    ' IF SELECTING DOWN OR RIGH
        SELECTLEFT  = SELANCHORCOL                          ' ANCHOR IS THE TOP-LEFT END
        SELECTRIGHT = BUFFERCOL                             ' CURSOR IS THE BOTTOM-RIGHT END
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  FINISH CURSOR SELECTION MOVE
'--------------------------------------------------------------------------------------------------
SUB FINISHCURSORSELECTIONMOVE()
    IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN
        UPDATESELECTION()
    ELSEIF SELECTING AND NOT MOUSEDRAGGING THEN
        CLEARSELECTION()
    END IF
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                  WORD SPAN AT
'--------------------------------------------------------------------------------------------------
SUB WORDSPANAT(BYVAL ROWTEXT AS STRING, BYVAL CHARACTERINDEX AS INTEGER, _
               BYREF LEFTCOL AS INTEGER, BYREF RIGHTCOL AS INTEGER)
    LEFTCOL = CHARACTERINDEX
    RIGHTCOL = CHARACTERINDEX + 1
    DIM SPANCLASS AS INTEGER = CHARACTERCLASS(MID(ROWTEXT, CHARACTERINDEX + 1, 1))
    WHILE LEFTCOL > 0 ANDALSO _
          CHARACTERCLASS(MID(ROWTEXT, LEFTCOL, 1)) = SPANCLASS
        LEFTCOL -= 1
    WEND
    WHILE RIGHTCOL < LEN(ROWTEXT) ANDALSO _
          CHARACTERCLASS(MID(ROWTEXT, RIGHTCOL + 1, 1)) = SPANCLASS
        RIGHTCOL += 1
    WEND
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                              WORD LEFT COLUMN
'--------------------------------------------------------------------------------------------------
FUNCTION WORDLEFTCOLUMN(BYVAL ROWTEXT AS STRING, BYVAL CURSORCOL AS INTEGER) AS INTEGER
    DIM RESULTCOL AS INTEGER = CURSORCOL
    DIM SYMBOLSINAROW AS INTEGER
    DIM STARTCLASS AS INTEGER = CHARACTERCLASS(MID(ROWTEXT, CURSORCOL, 1), FALSE)
    FOR COL AS INTEGER = CURSORCOL - 1 TO 0 STEP -1
        DIM CURRENTCLASS AS INTEGER = CHARACTERCLASS(MID(ROWTEXT, COL, 1), FALSE)
        IF STARTCLASS = CHARACTERWORD AND CURRENTCLASS <> CHARACTERWORD THEN RETURN COL
        IF STARTCLASS = CHARACTERSYMBOL AND CURRENTCLASS = CHARACTERWORD AND _
            SYMBOLSINAROW > 0 THEN RETURN COL
        IF STARTCLASS = CHARACTERSYMBOL AND CURRENTCLASS = CHARACTERSPACE THEN RETURN COL
        IF STARTCLASS = CHARACTERSYMBOL AND CURRENTCLASS = CHARACTERSYMBOL THEN
            RESULTCOL = COL
            SYMBOLSINAROW += 1
            CONTINUE FOR
        END IF
        IF STARTCLASS = CHARACTERSPACE AND COL = 0 THEN RETURN 0
        STARTCLASS = CURRENTCLASS
    NEXT COL
    RETURN RESULTCOL
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                             WORD RIGHT COLUMN
'--------------------------------------------------------------------------------------------------
FUNCTION WORDRIGHTCOLUMN(BYVAL ROWTEXT AS STRING, BYVAL CURSORCOL AS INTEGER) AS INTEGER
    DIM RESULTCOL AS INTEGER = CURSORCOL
    DIM SYMBOLSINAROW AS INTEGER
    DIM STARTCLASS AS INTEGER = CHARACTERCLASS(MID(ROWTEXT, CURSORCOL + 1, 1), FALSE)
    FOR COL AS INTEGER = CURSORCOL TO LEN(ROWTEXT)
        DIM CURRENTCLASS AS INTEGER = CHARACTERCLASS(MID(ROWTEXT, COL + 1, 1), FALSE)
        IF STARTCLASS = CHARACTERWORD AND CURRENTCLASS <> CHARACTERWORD THEN RETURN COL
        IF STARTCLASS = CHARACTERSYMBOL AND CURRENTCLASS = CHARACTERWORD AND _
            SYMBOLSINAROW > 1 THEN RETURN COL
        IF STARTCLASS = CHARACTERSYMBOL AND CURRENTCLASS = CHARACTERSPACE THEN RETURN COL
        IF STARTCLASS = CHARACTERSYMBOL AND CURRENTCLASS = CHARACTERSYMBOL THEN
            RESULTCOL = COL
            SYMBOLSINAROW += 1
            CONTINUE FOR
        END IF
        STARTCLASS = CURRENTCLASS
    NEXT COL
    RETURN RESULTCOL
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                   SELECT WORD
'--------------------------------------------------------------------------------------------------
SUB SELECTWORDAT(ROW AS INTEGER, COL AS INTEGER)
    IF BUFFERREADONLY THEN EXIT SUB
    DIM TEXT AS STRING = BUFFERTEXT(ROW)                    ' GET CURRENT TEXT ROW
    IF LEN(TEXT) = 0 THEN CLEARSELECTION() : EXIT SUB       ' EXIT EARLY IF NOTHING THERE
    DIM CHARINDEX AS INTEGER = COL                          ' START FROM REQUESTED COLUMN
    IF CHARINDEX >= LEN(TEXT) THEN _
        CHARINDEX = LEN(TEXT) - 1                           ' CLAMP AT ROW END
    DIM LEFTCOL AS INTEGER
    DIM RIGHTCOL AS INTEGER
    WORDSPANAT(TEXT, CHARINDEX, LEFTCOL, RIGHTCOL)
    SELECTMODE   = "LIN"                                    ' WORD SELECTION ONLY WORKS IN LIN MODE
    SELECTLINE   = FALSE                                    ' WE SELECT A WORD, NOT A LINE YET
    SELECTING    = TRUE                                     ' YUP WE ARE SELECTING NOW
    SELANCHORROW = ROW                                      ' THE ANCHOR IS IN THE REQUESTED ROW
    SELANCHORCOL = LEFTCOL                                  ' AT THE START OF THE WORD
    BUFFERROW    = ROW                                      ' CURSOR IS AT THE ROW WITH THE WORD
    BUFFERCOL    = RIGHTCOL                                 ' AND COL AT THE WORD END
    TARGETCOL    = BUFFERCOL                                ' THAT'S OUR TARGET COLUMN
    UPDATESELECTION()
    SELECTCUT = FALSE : SELECTCOPIED = FALSE : SELECTPASTED = FALSE ' NOT CUT, COPIED OR PASTED YET
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                   SELECT LINE
'--------------------------------------------------------------------------------------------------
SUB SELECTLINEAT(ROW AS INTEGER)
    IF BUFFERREADONLY THEN EXIT SUB
    SELECTMODE = "LIN"                                      ' LINE SELECTION ONLY WORKS IN LIN MODE
    SELECTLINE = TRUE                                       ' WE SELECT A WORD, NOT EVERYTHING YET
    SELECTING = TRUE                                        ' YUP WE ARE SELECTING NOW
    SELANCHORROW = ROW                                      ' THE ANCHOR IS IN THE REQUESTED ROW
    SELANCHORCOL = 0                                        ' AT THE START OF THE REQUESTED ROW
    IF ROW < UBOUND(BUFFERTEXT) THEN                        ' IF THIS IS NOT THE LAST ROW
        BUFFERROW = ROW + 1                                 ' PUT THE CURSOR IN THE NEXT ROW
        BUFFERCOL = 0                                       ' AT THE START OF THAT ROW
    ELSE                                                    ' IF IT IS THE LAST ROW
        BUFFERROW = ROW                                     ' PUT THE CURSOR IN THIS ROW
        BUFFERCOL = LEN(BUFFERTEXT(ROW))                    ' AT THE END OF THAT ROW
    END IF
    TARGETCOL = BUFFERCOL                                   ' THAT'S OUR TARGET COLUMN
    UPDATESELECTION()
    SELECTCUT = FALSE : SELECTCOPIED = FALSE : SELECTPASTED = FALSE ' NOT CUT, COPIED OR PASTED YET
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                               SELECT ALL TEXT
'--------------------------------------------------------------------------------------------------
SUB SELECTALLTEXT()
    IF BUFFERREADONLY THEN EXIT SUB
    SELECTMODE = "LIN"                                      ' SELECT ALL ONLY WORKS IN LIN MODE
    SELECTLINE = FALSE                                      ' WE ARE NOT SELECTING A SINGLE LINE
    SELECTING = TRUE                                        ' YUP WE ARE SELECTING NOW
    SELANCHORROW = 0                                        ' THE ANCHOR IS IN THE FIRST ROW
    SELANCHORCOL = 0                                        ' AT THE START OF THAT ROW
    BUFFERROW = UBOUND(BUFFERTEXT)                          ' PUT THE CURSOR IN THE LAST ROW
    BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))                  ' AT THE END OF THAT ROW
    TARGETCOL = BUFFERCOL                                   ' THAT'S OUR TARGET COLUMN
    UPDATESELECTION()
    SELECTCUT = FALSE : SELECTCOPIED = FALSE : SELECTPASTED = FALSE ' NOT CUT, COPIED OR PASTED YET
    IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN _       ' IF CURSOR WOULD BE BELOW THE VIEW
        BUFFERTOP = BUFFERROW - VISIBLEROWS + 1             ' SCROLL IT INTO VIEW VERTICALLY
    IF BUFFERCOL > BUFFERLEFT + VISIBLECOLS THEN _          ' IF CURSOR WOULD BE LEFT OF THE VIEW
        BUFFERLEFT = BUFFERCOL - VISIBLECOLS                ' SCROLL IT INTO VIEW HORIZONTALLY
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      CHECK NONEMPTY SELECTION
'--------------------------------------------------------------------------------------------------
FUNCTION HASNONEMPTYSELECTION() AS BOOLEAN
    IF NOT SELECTING THEN RETURN FALSE
    RETURN SELECTTOP <> SELECTBOTTOM OR SELECTLEFT <> SELECTRIGHT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                             GET SELECTED TEXT
'--------------------------------------------------------------------------------------------------
FUNCTION GETSELECTEDTEXT() AS STRING
    IF NOT HASNONEMPTYSELECTION() THEN RETURN ""
    DIM RESULT AS STRING
    IF SELECTMODE = "BLK" THEN                              ' IN BLOCK SELECTION MODE
        FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM      ' GO THROUGH THE SELECTED ROWS
            RESULT &= MID(BUFFERTEXT(ROW), _                ' ACCUMULATE THE SELECTED COLUMNS
                          SELECTLEFT + 1, _
                          SELECTRIGHT - SELECTLEFT)
            IF ROW < SELECTBOTTOM THEN _                    ' PLUS LINEBREAKS EXCEPT THE LAST ROW
                RESULT &= CHR(13) & CHR(10)
        NEXT ROW
    ELSE                                                    ' IN LINE SELECTION MODE (NO MULTI YET)
        IF SELECTTOP = SELECTBOTTOM THEN                    ' IF IT'S A SINGLE LINE ONLY
            RESULT = MID(BUFFERTEXT(SELECTTOP), _           ' JUST GET THE SELECTED COLUMNS
                         SELECTLEFT + 1, _
                         SELECTRIGHT - SELECTLEFT)
        ELSE                                                ' IF IT'S A MULTILINE SELECTION
            RESULT = MID(BUFFERTEXT(SELECTTOP), _           ' GET HEAD UNTIL FIRST LINEBREAK
                         SELECTLEFT + 1) & CHR(13) & CHR(10)
            FOR ROW AS INTEGER = SELECTTOP + 1 TO SELECTBOTTOM - 1
                RESULT &= BUFFERTEXT(ROW) & CHR(13) & CHR(10) ' ACCUMULATE FULL MIDDLE LINES
            NEXT ROW
            RESULT &= LEFT(BUFFERTEXT(SELECTBOTTOM), _      ' ADD TAIL UNTIL END OF SELECTION
                           SELECTRIGHT)
        END IF
    END IF
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                            CLEAR EDIT HISTORY
'--------------------------------------------------------------------------------------------------
SUB CLEAREDITHISTORY()
    REDIM EDITHISTORY(0)
    EDITHISTORYCOUNT = 0
    EDITHISTORYPOSITION = 0
    SAVEDHISTORYPOSITION = 0
    TYPINGTRANSACTIONOPEN = FALSE
    EDITHISTORYLOADED = TRUE
    EDITHISTORYDIRTY = TRUE
    SERIALIZEDEDITHISTORY = ""
    SERIALIZEDEDITHISTORYCAPACITY = 0
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        END TYPING TRANSACTION
'--------------------------------------------------------------------------------------------------
SUB ENDTYPINGTRANSACTION()
    TYPINGTRANSACTIONOPEN = FALSE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       INVALIDATE EDIT HISTORY
'--------------------------------------------------------------------------------------------------
SUB INVALIDATEEDITHISTORY()
    REDIM EDITHISTORY(0)
    EDITHISTORYCOUNT = 0
    EDITHISTORYPOSITION = 0
    SAVEDHISTORYPOSITION = -1
    TYPINGTRANSACTIONOPEN = FALSE
    EDITHISTORYLOADED = TRUE
    EDITHISTORYDIRTY = TRUE
    SERIALIZEDEDITHISTORY = ""
    SERIALIZEDEDITHISTORYCAPACITY = 0
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     MAKE ROOM IN EDIT HISTORY
'--------------------------------------------------------------------------------------------------
SUB MAKEEDITHISTORYROOM()
    IF MAXUNDOSTEPS < 1 OR EDITHISTORYCOUNT < MAXUNDOSTEPS THEN EXIT SUB
    DIM REMOVESTEPS AS INTEGER = EDITHISTORYCOUNT - MAXUNDOSTEPS + 1
    FOR HISTORYINDEX AS INTEGER = REMOVESTEPS TO EDITHISTORYCOUNT - 1
        EDITHISTORY(HISTORYINDEX - REMOVESTEPS) = EDITHISTORY(HISTORYINDEX)
    NEXT HISTORYINDEX
    DIM EMPTYRECORD AS EDITRECORDTYPE
    DIM RETAINEDSTEPS AS INTEGER = EDITHISTORYCOUNT - REMOVESTEPS
    FOR HISTORYINDEX AS INTEGER = RETAINEDSTEPS TO EDITHISTORYCOUNT - 1
        EDITHISTORY(HISTORYINDEX) = EMPTYRECORD
    NEXT HISTORYINDEX
    EDITHISTORYCOUNT = RETAINEDSTEPS
    EDITHISTORYPOSITION -= REMOVESTEPS
    IF EDITHISTORYPOSITION < 0 THEN EDITHISTORYPOSITION = 0
    IF SAVEDHISTORYPOSITION >= 0 THEN
        IF SAVEDHISTORYPOSITION < REMOVESTEPS THEN _
            SAVEDHISTORYPOSITION = -1 _
        ELSE _
            SAVEDHISTORYPOSITION -= REMOVESTEPS
    END IF
    EDITHISTORYDIRTY = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        CHECK TYPING SEPARATOR
'--------------------------------------------------------------------------------------------------
FUNCTION ISTYPINGSEPARATOR(BYVAL CHARACTER AS STRING) AS BOOLEAN
    RETURN CHARACTERCLASS(CHARACTER) <> CHARACTERWORD
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         SERIALIZE BUFFER ROWS
'--------------------------------------------------------------------------------------------------
FUNCTION SERIALIZEROWS(TEXT() AS STRING, BYVAL STARTROW AS INTEGER, _
                       BYVAL ROWCOUNT AS INTEGER) AS STRING
    DIM RESULT AS STRING
    FOR ROW AS INTEGER = 0 TO ROWCOUNT - 1
        IF ROW > 0 THEN RESULT &= CHR(10)
        RESULT &= TEXT(STARTROW + ROW)
    NEXT ROW
    RETURN RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                           REPLACE BUFFER ROWS
'--------------------------------------------------------------------------------------------------
SUB REPLACEROWS(BYVAL STARTROW AS INTEGER, BYVAL REMOVECOUNT AS INTEGER, _
                BYVAL INSERTLINES AS STRING, BYVAL INSERTCOUNT AS INTEGER)
    DIM OLDCOUNT AS INTEGER = UBOUND(BUFFERTEXT) + 1
    DIM NEWCOUNT AS INTEGER = OLDCOUNT - REMOVECOUNT + INSERTCOUNT
    IF NEWCOUNT < 1 THEN NEWCOUNT = 1
    DIM NEWBUFFER() AS STRING : REDIM NEWBUFFER(NEWCOUNT - 1)
    FOR ROW AS INTEGER = 0 TO STARTROW - 1
        NEWBUFFER(ROW) = BUFFERTEXT(ROW)
    NEXT ROW
    DIM TEXTPOS AS INTEGER = 1
    FOR ROW AS INTEGER = 0 TO INSERTCOUNT - 1
        IF ROW = INSERTCOUNT - 1 THEN
            NEWBUFFER(STARTROW + ROW) = MID(INSERTLINES, TEXTPOS)
        ELSE
            DIM SEPARATORPOS AS INTEGER = INSTR(TEXTPOS, INSERTLINES, CHR(10))
            NEWBUFFER(STARTROW + ROW) = MID(INSERTLINES, TEXTPOS, _
                                            SEPARATORPOS - TEXTPOS)
            TEXTPOS = SEPARATORPOS + 1
        END IF
    NEXT ROW
    DIM SOURCESTART AS INTEGER = STARTROW + REMOVECOUNT
    DIM DESTINATIONSTART AS INTEGER = STARTROW + INSERTCOUNT
    FOR ROW AS INTEGER = SOURCESTART TO OLDCOUNT - 1
        NEWBUFFER(DESTINATIONSTART + ROW - SOURCESTART) = BUFFERTEXT(ROW)
    NEXT ROW
    REDIM BUFFERTEXT(NEWCOUNT - 1)
    FOR ROW AS INTEGER = 0 TO NEWCOUNT - 1
        BUFFERTEXT(ROW) = NEWBUFFER(ROW)
    NEXT ROW
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                             BEGIN BUFFER EDIT
'--------------------------------------------------------------------------------------------------
SUB BEGINBUFFEREDIT(BYVAL STARTROW AS INTEGER, BYVAL BEFORECOUNT AS INTEGER, _
                    BYVAL AFTERCOUNT AS INTEGER)
    IF NOT ENSUREEDITHISTORYLOADED() THEN INVALIDATEEDITHISTORY()
    ENDTYPINGTRANSACTION()
    EDITBEFORESTARTROW   = STARTROW
    EDITBEFORELINECOUNT  = BEFORECOUNT
    EDITAFTERLINECOUNT   = AFTERCOUNT
    REDIM EDITBEFOREBUFFER(BEFORECOUNT - 1)
    FOR ROW AS INTEGER = 0 TO BEFORECOUNT - 1
        EDITBEFOREBUFFER(ROW) = BUFFERTEXT(STARTROW + ROW)
    NEXT ROW
    EDITBEFORECURSORROW  = BUFFERROW
    EDITBEFORECURSORCOL  = BUFFERCOL
    EDITBEFORETARGETCOL  = TARGETCOL
    EDITBEFOREBUFFERTOP  = BUFFERTOP
    EDITBEFOREBUFFERLEFT = BUFFERLEFT
    EDITBEFORESELECTING  = SELECTING
    EDITBEFORESELECTMODE = SELECTMODE
    EDITBEFORESELECTLINE = SELECTLINE
    EDITBEFOREANCHORROW  = SELANCHORROW
    EDITBEFOREANCHORCOL  = SELANCHORCOL
    EDITBEFORESELECTTOP  = SELECTTOP
    EDITBEFORESELECTLEFT = SELECTLEFT
    EDITBEFORESELECTBOTTOM = SELECTBOTTOM
    EDITBEFORESELECTRIGHT = SELECTRIGHT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                            COMMIT BUFFER EDIT
'--------------------------------------------------------------------------------------------------
FUNCTION COMMITBUFFEREDIT(BYVAL KIND AS STRING) AS BOOLEAN
    DIM FIRSTOFFSET AS INTEGER
    DO WHILE FIRSTOFFSET < EDITBEFORELINECOUNT AND FIRSTOFFSET < EDITAFTERLINECOUNT
        IF EDITBEFOREBUFFER(FIRSTOFFSET) <> _
            BUFFERTEXT(EDITBEFORESTARTROW + FIRSTOFFSET) THEN EXIT DO
        FIRSTOFFSET += 1
    LOOP
    IF FIRSTOFFSET = EDITBEFORELINECOUNT AND _
        FIRSTOFFSET = EDITAFTERLINECOUNT THEN _
            RETURN FALSE
    DIM BEFOREEND AS INTEGER = EDITBEFORELINECOUNT - 1
    DIM AFTEREND AS INTEGER = EDITAFTERLINECOUNT - 1
    DO WHILE BEFOREEND >= FIRSTOFFSET AND AFTEREND >= FIRSTOFFSET
        IF EDITBEFOREBUFFER(BEFOREEND) <> _
            BUFFERTEXT(EDITBEFORESTARTROW + AFTEREND) THEN EXIT DO
        BEFOREEND -= 1
        AFTEREND -= 1
    LOOP
    DIM CHANGEDSTARTROW AS INTEGER = EDITBEFORESTARTROW + FIRSTOFFSET
    DIM BEFORECOUNT AS INTEGER = BEFOREEND - FIRSTOFFSET + 1
    DIM AFTERCOUNT AS INTEGER = AFTEREND - FIRSTOFFSET + 1
    IF BEFORECOUNT < 0 THEN BEFORECOUNT = 0
    IF AFTERCOUNT < 0 THEN AFTERCOUNT = 0
    DIM BEFORELINES AS STRING = SERIALIZEROWS(EDITBEFOREBUFFER(), _
                                              FIRSTOFFSET, BEFORECOUNT)
    DIM AFTERLINES AS STRING = SERIALIZEROWS(BUFFERTEXT(), _
                                             CHANGEDSTARTROW, AFTERCOUNT)
    IF EDITHISTORYPOSITION < EDITHISTORYCOUNT THEN
        IF SAVEDHISTORYPOSITION > EDITHISTORYPOSITION THEN _
            SAVEDHISTORYPOSITION = -1
        EDITHISTORYCOUNT = EDITHISTORYPOSITION
    END IF
    MAKEEDITHISTORYROOM()
    IF EDITHISTORYPOSITION > UBOUND(EDITHISTORY) THEN _
        REDIM PRESERVE EDITHISTORY(EDITHISTORYPOSITION)
    DIM EMPTYHISTORYRECORD AS EDITRECORDTYPE
    EDITHISTORY(EDITHISTORYPOSITION) = EMPTYHISTORYRECORD
    WITH EDITHISTORY(EDITHISTORYPOSITION)
        .KIND             = KIND
        .STARTROW         = CHANGEDSTARTROW
        .STARTCOL         = 0
        .BEFORELINECOUNT  = BEFORECOUNT
        .AFTERLINECOUNT   = AFTERCOUNT
        .BEFORELINES      = BEFORELINES
        .AFTERLINES       = AFTERLINES
        .BEFORECURSORROW  = EDITBEFORECURSORROW
        .BEFORECURSORCOL  = EDITBEFORECURSORCOL
        .BEFORETARGETCOL  = EDITBEFORETARGETCOL
        .BEFOREBUFFERTOP  = EDITBEFOREBUFFERTOP
        .BEFOREBUFFERLEFT = EDITBEFOREBUFFERLEFT
        .AFTERCURSORROW   = BUFFERROW
        .AFTERCURSORCOL   = BUFFERCOL
        .AFTERTARGETCOL   = TARGETCOL
        .AFTERBUFFERTOP   = BUFFERTOP
        .AFTERBUFFERLEFT  = BUFFERLEFT
        .BEFORESELECTING  = EDITBEFORESELECTING
        .BEFORESELECTMODE = EDITBEFORESELECTMODE
        .BEFORESELECTLINE = EDITBEFORESELECTLINE
        .BEFOREANCHORROW  = EDITBEFOREANCHORROW
        .BEFOREANCHORCOL  = EDITBEFOREANCHORCOL
        .BEFORESELECTTOP = EDITBEFORESELECTTOP
        .BEFORESELECTLEFT = EDITBEFORESELECTLEFT
        .BEFORESELECTBOTTOM = EDITBEFORESELECTBOTTOM
        .BEFORESELECTRIGHT = EDITBEFORESELECTRIGHT
        .AFTERSELECTING   = SELECTING
        .AFTERSELECTMODE  = SELECTMODE
        .AFTERSELECTLINE  = SELECTLINE
        .AFTERANCHORROW   = SELANCHORROW
        .AFTERANCHORCOL   = SELANCHORCOL
        .AFTERSELECTTOP = SELECTTOP
        .AFTERSELECTLEFT = SELECTLEFT
        .AFTERSELECTBOTTOM = SELECTBOTTOM
        .AFTERSELECTRIGHT = SELECTRIGHT
    END WITH
    EDITHISTORYPOSITION += 1
    EDITHISTORYCOUNT = EDITHISTORYPOSITION
    FILECHANGED = (EDITHISTORYPOSITION <> SAVEDHISTORYPOSITION)
    EDITHISTORYDIRTY = TRUE
    BUFFERTEXTDIRTY = TRUE
    INVALIDATESYNTAXCACHE()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         RECORD TYPING HISTORY
'--------------------------------------------------------------------------------------------------
SUB RECORDTYPINGEDIT(BYVAL INSERTEDTEXT AS STRING, _
                     BYVAL REMOVEDTEXT AS STRING, _
                     BYVAL BEFORECURSORROW AS INTEGER, _
                     BYVAL BEFORECURSORCOL AS INTEGER, _
                     BYVAL BEFORETARGETCOL AS INTEGER, _
                     BYVAL BEFOREBUFFERTOP AS INTEGER, _
                     BYVAL BEFOREBUFFERLEFT AS INTEGER)
    IF NOT ENSUREEDITHISTORYLOADED() THEN INVALIDATEEDITHISTORY()
    DIM NOWTIME AS DOUBLE = TIMER
    DIM ELAPSEDTIME AS DOUBLE = NOWTIME - LASTTYPINGTIME
    IF ELAPSEDTIME < 0 THEN ELAPSEDTIME += 86400            ' HANDLES TIMER WRAPPING AT MIDNIGHT
    DIM MERGEEDIT AS BOOLEAN = TYPINGTRANSACTIONOPEN
    IF EDITHISTORYPOSITION = 0 THEN MERGEEDIT = FALSE
    IF EDITHISTORYPOSITION <> EDITHISTORYCOUNT THEN MERGEEDIT = FALSE
    IF ELAPSEDTIME > TYPINGUNDOPAUSE THEN MERGEEDIT = FALSE
    IF MERGEEDIT THEN
        WITH EDITHISTORY(EDITHISTORYPOSITION - 1)
            IF .KIND <> "TYPE" THEN MERGEEDIT = FALSE
            IF .STARTROW <> BEFORECURSORROW THEN MERGEEDIT = FALSE
            IF .AFTERCURSORROW <> BEFORECURSORROW OR _
                .AFTERCURSORCOL <> BEFORECURSORCOL THEN _
                    MERGEEDIT = FALSE
            IF ISTYPINGSEPARATOR(RIGHT(.INSERTEDTEXT, 1)) AND _
                NOT ISTYPINGSEPARATOR(INSERTEDTEXT) THEN _
                    MERGEEDIT = FALSE
        END WITH
    END IF
    IF MERGEEDIT THEN
        WITH EDITHISTORY(EDITHISTORYPOSITION - 1)
            .REMOVEDTEXT     &= REMOVEDTEXT
            .INSERTEDTEXT    &= INSERTEDTEXT
            .AFTERCURSORROW   = BUFFERROW
            .AFTERCURSORCOL   = BUFFERCOL
            .AFTERTARGETCOL   = TARGETCOL
            .AFTERBUFFERTOP   = BUFFERTOP
            .AFTERBUFFERLEFT  = BUFFERLEFT
        END WITH
    ELSE
        IF EDITHISTORYPOSITION < EDITHISTORYCOUNT THEN
            IF SAVEDHISTORYPOSITION > EDITHISTORYPOSITION THEN _
                SAVEDHISTORYPOSITION = -1
            EDITHISTORYCOUNT = EDITHISTORYPOSITION
        END IF
        MAKEEDITHISTORYROOM()
        IF EDITHISTORYPOSITION > UBOUND(EDITHISTORY) THEN _
            REDIM PRESERVE EDITHISTORY(EDITHISTORYPOSITION)
        DIM EMPTYHISTORYRECORD AS EDITRECORDTYPE
        EDITHISTORY(EDITHISTORYPOSITION) = EMPTYHISTORYRECORD
        WITH EDITHISTORY(EDITHISTORYPOSITION)
            .KIND = "TYPE"
            .STARTROW         = BEFORECURSORROW
            .STARTCOL         = BEFORECURSORCOL
            .REMOVEDTEXT      = REMOVEDTEXT
            .INSERTEDTEXT     = INSERTEDTEXT
            .BEFORECURSORROW  = BEFORECURSORROW
            .BEFORECURSORCOL  = BEFORECURSORCOL
            .BEFORETARGETCOL  = BEFORETARGETCOL
            .BEFOREBUFFERTOP  = BEFOREBUFFERTOP
            .BEFOREBUFFERLEFT = BEFOREBUFFERLEFT
            .AFTERCURSORROW   = BUFFERROW
            .AFTERCURSORCOL   = BUFFERCOL
            .AFTERTARGETCOL   = TARGETCOL
            .AFTERBUFFERTOP   = BUFFERTOP
            .AFTERBUFFERLEFT  = BUFFERLEFT
        END WITH
        EDITHISTORYPOSITION += 1
        EDITHISTORYCOUNT = EDITHISTORYPOSITION
    END IF
    TYPINGTRANSACTIONOPEN = TRUE
    LASTTYPINGTIME = NOWTIME
    FILECHANGED = (EDITHISTORYPOSITION <> SAVEDHISTORYPOSITION)
    EDITHISTORYDIRTY = TRUE
    BUFFERTEXTDIRTY = TRUE
    BRACKETCACHEVALID = FALSE
    SYNTAXCACHESTATECHANGED = TRUE
    SYNTAXROWREFRESHPENDING = FALSE
    SYNTAXROWREFRESHROW = -1
    DIM CURRENTBUFFERID AS ULONGINT
    IF ACTIVEBUFFERINDEX >= 0 ANDALSO ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN _
        CURRENTBUFFERID = OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    DIM CURRENTROWTEXT AS STRING
    DIM PREVIOUSROWTEXT AS STRING
    DIM INCLUDECHANGED AS BOOLEAN
    IF BEFORECURSORROW >= 0 ANDALSO BEFORECURSORROW <= UBOUND(BUFFERTEXT) THEN
        CURRENTROWTEXT = BUFFERTEXT(BEFORECURSORROW)
        PREVIOUSROWTEXT = LEFT(CURRENTROWTEXT, BEFORECURSORCOL) & REMOVEDTEXT & _
                          MID(CURRENTROWTEXT, BEFORECURSORCOL + LEN(INSERTEDTEXT) + 1)
        INCLUDECHANGED = IDENTIFIERCOMPLETIONENABLED ANDALSO _
            UCASE(PARSEINCLUDE(PREVIOUSROWTEXT)) <> UCASE(PARSEINCLUDE(CURRENTROWTEXT))
        IF INCLUDECHANGED THEN
            DEACTIVATEIDENTIFIERCACHE(FALSE)
            IDENTIFIERCACHESYNCPENDING = TRUE
        END IF
    END IF
    DIM BRACKETCHANGED AS BOOLEAN = _
        TEXTCONTAINSBRACKET(INSERTEDTEXT) ORELSE TEXTCONTAINSBRACKET(REMOVEDTEXT)
    IF SYNTAXCACHEENABLED ANDALSO BRACKETCACHEBUFFERID = CURRENTBUFFERID ANDALSO _
       UBOUND(SYNTAXSTYLEROWS) = UBOUND(BUFFERTEXT) ANDALSO _
       BEFORECURSORROW >= 0 ANDALSO BEFORECURSORROW <= UBOUND(BUFFERTEXT) THEN
       IF BRACKETCHANGED = FALSE ANDALSO NOT INCLUDECHANGED THEN
            IF ROWDECLARESTYPE(PREVIOUSROWTEXT) = FALSE ANDALSO _
                ROWDECLARESTYPE(CURRENTROWTEXT) = FALSE THEN
                SYNTAXROWREFRESHPENDING = TRUE
                SYNTAXROWREFRESHROW = BEFORECURSORROW
            END IF
        END IF
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 REFRESH AFTER SINGLE ROW EDIT
'--------------------------------------------------------------------------------------------------
SUB REFRESHAFTERSINGLEROWEDIT(BYVAL ROW AS INTEGER, BYREF PREVIOUSROWTEXT AS STRING)
    IF ROW < 0 OR ROW > UBOUND(BUFFERTEXT) THEN EXIT SUB
    DIM CURRENTROWTEXT AS STRING = BUFFERTEXT(ROW)
    DIM INCLUDECHANGED AS BOOLEAN = IDENTIFIERCOMPLETIONENABLED ANDALSO _
        UCASE(PARSEINCLUDE(PREVIOUSROWTEXT)) <> UCASE(PARSEINCLUDE(CURRENTROWTEXT))
    IF INCLUDECHANGED THEN
        DEACTIVATEIDENTIFIERCACHE(FALSE)
        IDENTIFIERCACHESYNCPENDING = TRUE
        INVALIDATESYNTAXCACHE()
    END IF
    IF NOT INCLUDECHANGED ANDALSO ROWDECLARESTYPE(PREVIOUSROWTEXT) = FALSE ANDALSO _
       ROWDECLARESTYPE(CURRENTROWTEXT) = FALSE THEN _
        REQUESTSYNTAXROWREFRESH(ROW)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          LEADING INDENT WIDTH
'--------------------------------------------------------------------------------------------------
FUNCTION LEADINGINDENTWIDTH(BYREF ROWTEXT AS STRING) AS INTEGER
    DIM INDENTWIDTH AS INTEGER
    FOR TEXTINDEX AS INTEGER = 0 TO LEN(ROWTEXT) - 1
        IF ROWTEXT[TEXTINDEX] = 32 THEN
            INDENTWIDTH += 1
        ELSEIF ROWTEXT[TEXTINDEX] = 9 THEN
            INDENTWIDTH += TABSPACES - (INDENTWIDTH MOD TABSPACES)
        ELSE
            EXIT FOR
        END IF
    NEXT TEXTINDEX
    RETURN INDENTWIDTH
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    MATCHING CLOSING STATEMENT
'--------------------------------------------------------------------------------------------------
FUNCTION MATCHINGCLOSINGSTATEMENT(BYREF ROWTEXT AS STRING, BYVAL CURSORCOL AS INTEGER) AS STRING
    IF CURSORCOL <= 0 THEN RETURN ""
    IF TRIM(MID(ROWTEXT, CURSORCOL + 1)) <> "" THEN RETURN ""
    DIM CODETEXT AS STRING = TRIM(DECLARATIONCODETEXT(LEFT(ROWTEXT, CURSORCOL)))
    IF LEFT(CODETEXT, 1) = "#" THEN RETURN ""
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN ""
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN ""
        TOKENKEY = UCASE(TOKEN)
    LOOP
    DIM EXTRATOKEN AS STRING
    IF NEXTDECLARATIONTOKEN(CODETEXT, POSITION, EXTRATOKEN) THEN RETURN ""
    SELECT CASE TOKENKEY
        CASE "FOR"         : RETURN "NEXT"
        CASE "IF"          : RETURN "END IF"
        CASE "WITH"        : RETURN "END WITH"
        CASE "TYPE"        : RETURN "END TYPE"
        CASE "UNION"       : RETURN "END UNION"
        CASE "ENUM"        : RETURN "END ENUM"
        CASE "DO"          : RETURN "LOOP"
        CASE "WHILE"       : RETURN "WEND"
        CASE "SELECT"      : RETURN "END SELECT"
        CASE "SUB"         : RETURN "END SUB"
        CASE "FUNCTION"    : RETURN "END FUNCTION"
        CASE "PROPERTY"    : RETURN "END PROPERTY"
        CASE "CONSTRUCTOR" : RETURN "END CONSTRUCTOR"
        CASE "DESTRUCTOR"  : RETURN "END DESTRUCTOR"
        CASE "OPERATOR"    : RETURN "END OPERATOR"
        CASE "SCOPE"       : RETURN "END SCOPE"
        CASE "NAMESPACE"   : RETURN "END NAMESPACE"
        CASE "EXTERN"      : RETURN "END EXTERN"
    END SELECT
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  ROW OPENS INDENTED STATEMENT
'--------------------------------------------------------------------------------------------------
FUNCTION ROWOPENSINDENTEDSTATEMENT(BYREF ROWTEXT AS STRING) AS BOOLEAN
    DIM CODETEXT AS STRING = RTRIM(DECLARATIONCODETEXT(ROWTEXT))
    IF CODETEXT = "" OR LEFT(LTRIM(CODETEXT), 1) = "#" THEN RETURN FALSE
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
        TOKENKEY = UCASE(TOKEN)
    LOOP
    IF TOKENKEY = "IF" THEN
        IF RIGHT(CODETEXT, 1) = "_" THEN RETURN TRUE
        DIM LASTTOKENKEY AS STRING = TOKENKEY
        DO WHILE NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN)
            LASTTOKENKEY = UCASE(TOKEN)
        LOOP
        RETURN LASTTOKENKEY = "IF" OR LASTTOKENKEY = "THEN"
    END IF
    SELECT CASE TOKENKEY
        CASE "FOR", "WITH", "TYPE", "UNION", "ENUM", "DO", "WHILE", "SELECT", _
             "SUB", "FUNCTION", "PROPERTY", "CONSTRUCTOR", "DESTRUCTOR", "OPERATOR", _
             "SCOPE", "NAMESPACE", "EXTERN"
            RETURN TRUE
    END SELECT
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        ROW IS MATCHING CLOSER
'--------------------------------------------------------------------------------------------------
FUNCTION ROWISMATCHINGCLOSER(BYREF ROWTEXT AS STRING, BYREF CLOSINGSTATEMENT AS STRING) AS BOOLEAN
    DIM CODETEXT AS STRING = UCASE(TRIM(DECLARATIONCODETEXT(ROWTEXT)))
    IF CODETEXT = UCASE(CLOSINGSTATEMENT) THEN RETURN TRUE
    IF CLOSINGSTATEMENT = "END IF" ANDALSO CODETEXT = "ENDIF" THEN RETURN TRUE
    IF CLOSINGSTATEMENT = "NEXT" THEN _
        RETURN LEFT(CODETEXT, 5) = "NEXT "
    IF CLOSINGSTATEMENT = "LOOP" THEN _
        RETURN LEFT(CODETEXT, 5) = "LOOP "
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             INSERT MATCHING CLOSING STATEMENT
'--------------------------------------------------------------------------------------------------
FUNCTION INSERTMATCHINGCLOSINGSTATEMENT(BYREF CLOSINGSTATEMENT AS STRING, _
                                        BYVAL OPENINGROW AS INTEGER) AS BOOLEAN
    IF CLOSINGSTATEMENT = "" OR OPENINGROW < 0 OR OPENINGROW > UBOUND(BUFFERTEXT) THEN _
        RETURN FALSE
    DIM OPENINGINDENT AS INTEGER = LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW))
    DIM INDENTTEXT AS STRING = LEFT(BUFFERTEXT(OPENINGROW), _
                                    LEN(BUFFERTEXT(OPENINGROW)) - _
                                    LEN(LTRIM(BUFFERTEXT(OPENINGROW))))
    DIM INSERTROW AS INTEGER = UBOUND(BUFFERTEXT) + 1
    FOR ROW AS INTEGER = OPENINGROW + 1 TO UBOUND(BUFFERTEXT)
        IF TRIM(BUFFERTEXT(ROW)) = "" THEN CONTINUE FOR
        IF LEADINGINDENTWIDTH(BUFFERTEXT(ROW)) <= OPENINGINDENT THEN
            INSERTROW = ROW
            EXIT FOR
        END IF
    NEXT ROW
    IF INSERTROW <= UBOUND(BUFFERTEXT) THEN
        IF ROWISMATCHINGCLOSER(BUFFERTEXT(INSERTROW), CLOSINGSTATEMENT) THEN RETURN FALSE
    ELSEIF BUFFERTEXT(UBOUND(BUFFERTEXT)) = "" THEN
        INSERTROW = UBOUND(BUFFERTEXT)
    END IF
    DIM SAVEDROW AS INTEGER = BUFFERROW
    DIM SAVEDCOL AS INTEGER = BUFFERCOL
    DIM SAVEDTARGETCOL AS INTEGER = TARGETCOL
    DIM SAVEDTOP AS INTEGER = BUFFERTOP
    DIM SAVEDLEFT AS INTEGER = BUFFERLEFT
    IF INSERTROW <= UBOUND(BUFFERTEXT) THEN
        BEGINBUFFEREDIT(INSERTROW, 1, 2)
        REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) + 1)
        FOR ROW AS INTEGER = UBOUND(BUFFERTEXT) TO INSERTROW + 1 STEP -1
            BUFFERTEXT(ROW) = BUFFERTEXT(ROW - 1)
        NEXT ROW
        BUFFERTEXT(INSERTROW) = INDENTTEXT & CLOSINGSTATEMENT
    ELSE
        BEGINBUFFEREDIT(UBOUND(BUFFERTEXT), 1, 2)
        REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) + 1)
        BUFFERTEXT(UBOUND(BUFFERTEXT)) = INDENTTEXT & CLOSINGSTATEMENT
    END IF
    BUFFERROW = SAVEDROW
    BUFFERCOL = SAVEDCOL
    TARGETCOL = SAVEDTARGETCOL
    BUFFERTOP = SAVEDTOP
    BUFFERLEFT = SAVEDLEFT
    COMMITBUFFEREDIT("CLOSESTATEMENT")
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 APPLY HISTORY SELECTION STATE
'--------------------------------------------------------------------------------------------------
SUB APPLYHISTORYSELECTION(BYREF RECORD AS EDITRECORDTYPE, BYVAL AFTEREDIT AS BOOLEAN)
    DIM RECORDSELECTING AS BOOLEAN = IIF(AFTEREDIT, RECORD.AFTERSELECTING, RECORD.BEFORESELECTING)
    IF NOT RECORDSELECTING THEN
        CLEARSELECTION()
        EXIT SUB
    END IF
    IF AFTEREDIT THEN
        SELECTMODE = RECORD.AFTERSELECTMODE
        SELECTLINE = RECORD.AFTERSELECTLINE
        SELANCHORROW = RECORD.AFTERANCHORROW
        SELANCHORCOL = RECORD.AFTERANCHORCOL
        SELECTING = TRUE
        SELECTTOP = RECORD.AFTERSELECTTOP
        SELECTLEFT = RECORD.AFTERSELECTLEFT
        SELECTBOTTOM = RECORD.AFTERSELECTBOTTOM
        SELECTRIGHT = RECORD.AFTERSELECTRIGHT
    ELSE
        SELECTMODE = RECORD.BEFORESELECTMODE
        SELECTLINE = RECORD.BEFORESELECTLINE
        SELANCHORROW = RECORD.BEFOREANCHORROW
        SELANCHORCOL = RECORD.BEFOREANCHORCOL
        SELECTING = TRUE
        SELECTTOP = RECORD.BEFORESELECTTOP
        SELECTLEFT = RECORD.BEFORESELECTLEFT
        SELECTBOTTOM = RECORD.BEFORESELECTBOTTOM
        SELECTRIGHT = RECORD.BEFORESELECTRIGHT
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                UNDO LAST EDIT
'--------------------------------------------------------------------------------------------------
SUB UNDOEDIT()
    IF BUFFERREADONLY THEN EXIT SUB
    IF NOT ENSUREEDITHISTORYLOADED() THEN
        INVALIDATEEDITHISTORY()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    ENDTYPINGTRANSACTION()
    IF EDITHISTORYPOSITION = 0 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    EDITHISTORYPOSITION -= 1
    DIM RECORD AS EDITRECORDTYPE = EDITHISTORY(EDITHISTORYPOSITION)
    SELECT CASE RECORD.KIND
        CASE "TYPE"
            IF RECORD.STARTROW > UBOUND(BUFFERTEXT) OR _
                MID(BUFFERTEXT(RECORD.STARTROW), RECORD.STARTCOL + 1, _
                    LEN(RECORD.INSERTEDTEXT)) <> RECORD.INSERTEDTEXT THEN
                INVALIDATEEDITHISTORY()
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                EXIT SUB
            END IF
            DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(RECORD.STARTROW), RECORD.STARTCOL)
            DIM RIGHTPART AS STRING = MID(BUFFERTEXT(RECORD.STARTROW), _
                                          RECORD.STARTCOL + LEN(RECORD.INSERTEDTEXT) + 1)
            BUFFERTEXT(RECORD.STARTROW) = LEFTPART & RECORD.REMOVEDTEXT & RIGHTPART
            BUFFERROW  = RECORD.BEFORECURSORROW
            BUFFERCOL  = RECORD.BEFORECURSORCOL
            TARGETCOL  = RECORD.BEFORETARGETCOL
            BUFFERTOP  = RECORD.BEFOREBUFFERTOP
            BUFFERLEFT = RECORD.BEFOREBUFFERLEFT
        CASE "ENTER", "BACKSPACE", "DELETE", "TAB", "DEDENT", _
             "TYPESELECTION", "COMPLETE", "CLOSESTATEMENT", "CUT", "PASTE", "REPLACE"
            IF RECORD.STARTROW + RECORD.AFTERLINECOUNT > UBOUND(BUFFERTEXT) + 1 THEN
                INVALIDATEEDITHISTORY()
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                EXIT SUB
            END IF
            DIM CURRENTLINES AS STRING = SERIALIZEROWS(BUFFERTEXT(), _
                                                       RECORD.STARTROW, _
                                                       RECORD.AFTERLINECOUNT)
            IF CURRENTLINES <> RECORD.AFTERLINES THEN
                INVALIDATEEDITHISTORY()
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                EXIT SUB
            END IF
            REPLACEROWS(RECORD.STARTROW, RECORD.AFTERLINECOUNT, _
                        RECORD.BEFORELINES, RECORD.BEFORELINECOUNT)
            BUFFERROW  = RECORD.BEFORECURSORROW
            BUFFERCOL  = RECORD.BEFORECURSORCOL
            TARGETCOL  = RECORD.BEFORETARGETCOL
            BUFFERTOP  = RECORD.BEFOREBUFFERTOP
            BUFFERLEFT = RECORD.BEFOREBUFFERLEFT
    END SELECT
    APPLYHISTORYSELECTION(RECORD, FALSE)
    FILECHANGED = (EDITHISTORYPOSITION <> SAVEDHISTORYPOSITION)
    EDITHISTORYDIRTY = TRUE
    BUFFERTEXTDIRTY = TRUE
    IDENTIFIERDECLARATIONEDITROW = -1
    IDENTIFIERDECLARATIONEDITBUFFERID = 0
    IF IDENTIFIERCOMPLETIONENABLED THEN IDENTIFIERCACHESYNCPENDING = TRUE
    INVALIDATESYNTAXCACHE()
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                REDO NEXT EDIT
'--------------------------------------------------------------------------------------------------
SUB REDOEDIT()
    IF BUFFERREADONLY THEN EXIT SUB
    IF NOT ENSUREEDITHISTORYLOADED() THEN
        INVALIDATEEDITHISTORY()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    ENDTYPINGTRANSACTION()
    IF EDITHISTORYPOSITION >= EDITHISTORYCOUNT THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    DIM RECORD AS EDITRECORDTYPE = EDITHISTORY(EDITHISTORYPOSITION)
    SELECT CASE RECORD.KIND
        CASE "TYPE"
            IF RECORD.STARTROW > UBOUND(BUFFERTEXT) OR _
                RECORD.STARTCOL > LEN(BUFFERTEXT(RECORD.STARTROW)) OR _
                MID(BUFFERTEXT(RECORD.STARTROW), RECORD.STARTCOL + 1, _
                    LEN(RECORD.REMOVEDTEXT)) <> RECORD.REMOVEDTEXT THEN
                INVALIDATEEDITHISTORY()
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                EXIT SUB
            END IF
            DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(RECORD.STARTROW), RECORD.STARTCOL)
            DIM RIGHTPART AS STRING = MID(BUFFERTEXT(RECORD.STARTROW), _
                                          RECORD.STARTCOL + LEN(RECORD.REMOVEDTEXT) + 1)
            BUFFERTEXT(RECORD.STARTROW) = LEFTPART & RECORD.INSERTEDTEXT & RIGHTPART
        CASE "ENTER", "BACKSPACE", "DELETE", "TAB", "DEDENT", _
             "TYPESELECTION", "COMPLETE", "CLOSESTATEMENT", "CUT", "PASTE", "REPLACE"
            IF RECORD.STARTROW + RECORD.BEFORELINECOUNT > UBOUND(BUFFERTEXT) + 1 THEN
                INVALIDATEEDITHISTORY()
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                EXIT SUB
            END IF
            DIM CURRENTLINES AS STRING = SERIALIZEROWS(BUFFERTEXT(), _
                                                      RECORD.STARTROW, _
                                                      RECORD.BEFORELINECOUNT)
            IF CURRENTLINES <> RECORD.BEFORELINES THEN
                INVALIDATEEDITHISTORY()
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                EXIT SUB
            END IF
            REPLACEROWS(RECORD.STARTROW, RECORD.BEFORELINECOUNT, _
                        RECORD.AFTERLINES, RECORD.AFTERLINECOUNT)
    END SELECT
    BUFFERROW  = RECORD.AFTERCURSORROW
    BUFFERCOL  = RECORD.AFTERCURSORCOL
    TARGETCOL  = RECORD.AFTERTARGETCOL
    BUFFERTOP  = RECORD.AFTERBUFFERTOP
    BUFFERLEFT = RECORD.AFTERBUFFERLEFT
    APPLYHISTORYSELECTION(RECORD, TRUE)
    EDITHISTORYPOSITION += 1
    FILECHANGED = (EDITHISTORYPOSITION <> SAVEDHISTORYPOSITION)
    EDITHISTORYDIRTY = TRUE
    BUFFERTEXTDIRTY = TRUE
    IDENTIFIERDECLARATIONEDITROW = -1
    IDENTIFIERDECLARATIONEDITBUFFERID = 0
    IF IDENTIFIERCOMPLETIONENABLED THEN IDENTIFIERCACHESYNCPENDING = TRUE
    INVALIDATESYNTAXCACHE()
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        COPY TEXT TO CLIPBOARD
'--------------------------------------------------------------------------------------------------
FUNCTION COPYTEXTTOCLIPBOARD(BYVAL TEXT AS STRING) AS BOOLEAN
    IF TEXT = "" THEN RETURN FALSE
    IF OPENCLIPBOARD(NULL) = 0 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    IF EMPTYCLIPBOARD() = 0 THEN
        CLOSECLIPBOARD()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    DIM MEMORYHANDLE AS HGLOBAL = GLOBALALLOC(GMEM_MOVEABLE, LEN(TEXT) + 1)
    IF MEMORYHANDLE = NULL THEN
        CLOSECLIPBOARD()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    DIM MEMORY AS UBYTE PTR = GLOBALLOCK(MEMORYHANDLE)
    IF MEMORY = NULL THEN
        GLOBALFREE(MEMORYHANDLE)
        CLOSECLIPBOARD()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    FOR INDEX AS INTEGER = 0 TO LEN(TEXT) - 1
        MEMORY[INDEX] = TEXT[INDEX]
    NEXT INDEX
    MEMORY[LEN(TEXT)] = 0
    GLOBALUNLOCK(MEMORYHANDLE)
    IF SETCLIPBOARDDATA(CF_TEXT, MEMORYHANDLE) = NULL THEN
        GLOBALFREE(MEMORYHANDLE)
        CLOSECLIPBOARD()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    CLOSECLIPBOARD()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      READ TEXT FROM CLIPBOARD
'--------------------------------------------------------------------------------------------------
FUNCTION READTEXTFROMCLIPBOARD(BYREF TEXT AS STRING) AS BOOLEAN
    TEXT = ""
    IF ISCLIPBOARDFORMATAVAILABLE(CF_TEXT) = 0 THEN RETURN FALSE
    IF OPENCLIPBOARD(NULL) = 0 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    DIM MEMORYHANDLE AS HANDLE = GETCLIPBOARDDATA(CF_TEXT)
    IF MEMORYHANDLE = NULL THEN
        CLOSECLIPBOARD()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    DIM MEMORY AS ZSTRING PTR = GLOBALLOCK(MEMORYHANDLE)
    IF MEMORY = NULL THEN
        CLOSECLIPBOARD()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    TEXT = *MEMORY
    GLOBALUNLOCK(MEMORYHANDLE)
    CLOSECLIPBOARD()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  DELETE INPUT FIELD SELECTION
'--------------------------------------------------------------------------------------------------
FUNCTION DELETEINPUTSELECTION(BYREF TEXT AS STRING, BYREF CURSOR AS INTEGER, _
                              BYREF ANCHOR AS INTEGER) AS BOOLEAN
    IF CURSOR = ANCHOR THEN RETURN FALSE
    DIM SELECTIONSTART AS INTEGER = IIF(CURSOR < ANCHOR, CURSOR, ANCHOR)
    DIM SELECTIONEND AS INTEGER = IIF(CURSOR > ANCHOR, CURSOR, ANCHOR)
    TEXT = LEFT(TEXT, SELECTIONSTART) & MID(TEXT, SELECTIONEND + 1)
    CURSOR = SELECTIONSTART
    ANCHOR = CURSOR
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    COPY INPUT FIELD SELECTION
'--------------------------------------------------------------------------------------------------
FUNCTION COPYINPUTSELECTION(BYVAL TEXT AS STRING, BYVAL CURSOR AS INTEGER, _
                            BYVAL ANCHOR AS INTEGER) AS BOOLEAN
    IF CURSOR = ANCHOR THEN RETURN FALSE
    DIM SELECTIONSTART AS INTEGER = IIF(CURSOR < ANCHOR, CURSOR, ANCHOR)
    DIM SELECTIONEND AS INTEGER = IIF(CURSOR > ANCHOR, CURSOR, ANCHOR)
    RETURN COPYTEXTTOCLIPBOARD(MID(TEXT, SELECTIONSTART + 1, _
                                  SELECTIONEND - SELECTIONSTART))
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     CUT INPUT FIELD SELECTION
'--------------------------------------------------------------------------------------------------
FUNCTION CUTINPUTSELECTION(BYREF TEXT AS STRING, BYREF CURSOR AS INTEGER, _
                           BYREF ANCHOR AS INTEGER) AS BOOLEAN
    IF NOT COPYINPUTSELECTION(TEXT, CURSOR, ANCHOR) THEN RETURN FALSE
    RETURN DELETEINPUTSELECTION(TEXT, CURSOR, ANCHOR)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     PASTE INTO ONE-LINE INPUT
'--------------------------------------------------------------------------------------------------
FUNCTION PASTESINGLELINEINPUT(BYREF TEXT AS STRING, BYREF CURSOR AS INTEGER, _
                              BYREF ANCHOR AS INTEGER, _
                              BYVAL NUMERICONLY AS BOOLEAN = FALSE) AS BOOLEAN
    DIM CLIPBOARDTEXT AS STRING
    IF NOT READTEXTFROMCLIPBOARD(CLIPBOARDTEXT) THEN RETURN FALSE
    IF INSTR(CLIPBOARDTEXT, CHR(13)) > 0 OR INSTR(CLIPBOARDTEXT, CHR(10)) > 0 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    IF NUMERICONLY THEN
        FOR INDEX AS INTEGER = 1 TO LEN(CLIPBOARDTEXT)
            DIM CHARACTER AS STRING = MID(CLIPBOARDTEXT, INDEX, 1)
            IF CHARACTER < "0" OR CHARACTER > "9" THEN
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                RETURN FALSE
            END IF
        NEXT INDEX
    END IF
    DELETEINPUTSELECTION(TEXT, CURSOR, ANCHOR)
    TEXT = LEFT(TEXT, CURSOR) & CLIPBOARDTEXT & MID(TEXT, CURSOR + 1)
    CURSOR += LEN(CLIPBOARDTEXT)
    ANCHOR = CURSOR
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   COPY SELECTION TO CLIPBOARD
'--------------------------------------------------------------------------------------------------
FUNCTION COPYSELECTIONTOCLIPBOARD() AS BOOLEAN
    IF BUFFERREADONLY THEN RETURN FALSE
    IF SELECTCOPIED THEN RETURN FALSE                       ' IF WE ALREADY TRIGGERED COPY, EXIT
    DIM TEXT AS STRING = GETSELECTEDTEXT()                  ' GET SELECTED TEXT
    IF NOT COPYTEXTTOCLIPBOARD(TEXT) THEN RETURN FALSE
    SELECTCOPIED = TRUE                                     ' NOW WE OFFICIALLY COPIED THE TEXT
    RETURN TRUE                                             ' REPORT SUCCESS TO CALLER
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                              DELETE SELECTION
'--------------------------------------------------------------------------------------------------
FUNCTION DELETESELECTION() AS BOOLEAN
    IF BUFFERREADONLY THEN RETURN FALSE
    IF NOT HASNONEMPTYSELECTION() THEN RETURN FALSE
    IF SELECTMODE = "BLK" THEN                              ' IN BLOCK SELECTION MODE
        FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM      ' GO THROUGH THE SELECTED ROWS
            DIM LEFTPART  AS STRING = LEFT(BUFFERTEXT(ROW), _ ' SPLIT ROWS INTO LEFTPART
                                          SELECTLEFT)       ' ENDING BEFORE THE SELECTION
            DIM RIGHTPART AS STRING = MID(BUFFERTEXT(ROW), _  ' AND RIGHTPART
                                          SELECTRIGHT + 1)  ' STARTING AFTER THE SELECTION
            BUFFERTEXT(ROW) = LEFTPART & RIGHTPART          ' ZIP THE GAP BETWEEN LEFT AND RIGHT
        NEXT ROW
        BUFFERROW = SELECTTOP                               ' SET THE CURSOR TO FIRST SELECTED ROW
        BUFFERCOL = SELECTLEFT                              ' SET THE CURSOR TO FIRST SELECTED COL
        IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
    ELSE                                                    ' IN LINE SELECTION MODE
        DIM LEFTPART  AS STRING = LEFT(BUFFERTEXT(SELECTTOP), _   ' SPLIT TEXT INTO LEFTPART
                                       SELECTLEFT)          ' ENDING BEFORE THE SELECTION
        DIM RIGHTPART AS STRING = MID(BUFFERTEXT(SELECTBOTTOM), _ ' AND RIGHTPART
                                      SELECTRIGHT + 1)      ' STARTING AFTER THE SELECTION
        BUFFERTEXT(SELECTTOP) = LEFTPART & RIGHTPART        ' ZIP THE GAP BETWEEN LEFT AND RIGHT
        DIM REMOVEDROWS AS INTEGER = SELECTBOTTOM - SELECTTOP ' COUNT THE REMOVED ROWS
        IF REMOVEDROWS > 0 THEN                             ' IF ROWS WERE REMOVED
            FOR ROW AS INTEGER = SELECTBOTTOM + 1 TO UBOUND(BUFFERTEXT)
                BUFFERTEXT(ROW - REMOVEDROWS) = BUFFERTEXT(ROW) ' ZIP GAP BETWEEN TOP AND BOTTOM
            NEXT ROW
            REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) - REMOVEDROWS) ' ADJUST THE TEXT ARRAY
        END IF
        BUFFERROW = SELECTTOP                               ' SET THE CURSOR TO FIRST SELECTED ROW
        BUFFERCOL = SELECTLEFT                              ' SET THE CURSOR TO FIRST SELECTED COL
    END IF
    IF BUFFERROW > UBOUND(BUFFERTEXT) THEN BUFFERROW = UBOUND(BUFFERTEXT)
    IF BUFFERTOP > UBOUND(BUFFERTEXT) THEN BUFFERTOP = UBOUND(BUFFERTEXT)
    IF BUFFERROW < BUFFERTOP THEN BUFFERTOP = BUFFERROW
    IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
        BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
    TARGETCOL = BUFFERCOL                                   ' THAT'S OUR TARGET COLUMN
    CLEARSELECTION()                                        ' CLEAR THE SELECTION
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             INVALIDATE BLOCK EDIT IDENTIFIERS
'--------------------------------------------------------------------------------------------------
SUB INVALIDATEBLOCKEDITIDENTIFIERS(BYVAL TOPROW AS INTEGER, BYVAL BOTTOMROW AS INTEGER)
    IF IDENTIFIERCOMPLETIONENABLED THEN
        FOR ROW AS INTEGER = TOPROW TO BOTTOMROW
            IF UCASE(PARSEINCLUDE(EDITBEFOREBUFFER(ROW - TOPROW))) <> _
               UCASE(PARSEINCLUDE(BUFFERTEXT(ROW))) THEN
                DEACTIVATEIDENTIFIERCACHE(FALSE)
                IDENTIFIERCACHESYNCPENDING = TRUE
                EXIT FOR
            END IF
        NEXT ROW
    END IF
    IDENTIFIERDECLARATIONEDITROW = -1
    IDENTIFIERDECLARATIONEDITBUFFERID = 0
    IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = 0
    IDENTIFIERCOMPLETIONDISMISSEDROW = -1
    IDENTIFIERCOMPLETIONDISMISSEDCOL = -1
    KNOWNIDENTIFIERSINITIALIZED = FALSE
    KNOWNIDENTIFIERSBUFFERID = 0
    KNOWNIDENTIFIERSLASTDECLARATIONROW = -2
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                   SHIFT BLOCK SELECTION RIGHT
'--------------------------------------------------------------------------------------------------
FUNCTION SHIFTBLOCKSELECTIONRIGHT(BYVAL SHIFTWIDTH AS INTEGER) AS BOOLEAN
    IF BUFFERREADONLY OR INSERTMODE = FALSE OR SELECTMODE <> "BLK" THEN RETURN FALSE
    IF HASNONEMPTYSELECTION() = FALSE OR SELECTTOP >= SELECTBOTTOM OR _
       SELECTLEFT >= SELECTRIGHT OR SHIFTWIDTH <= 0 THEN RETURN FALSE
    DIM SELECTEDROWCOUNT AS INTEGER = SELECTBOTTOM - SELECTTOP + 1
    BEGINBUFFEREDIT(SELECTTOP, SELECTEDROWCOUNT, SELECTEDROWCOUNT)
    FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM
        IF LEN(BUFFERTEXT(ROW)) < SELECTLEFT THEN _
            BUFFERTEXT(ROW) &= SPACE(SELECTLEFT - LEN(BUFFERTEXT(ROW)))
        DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(ROW), SELECTLEFT)
        DIM RIGHTPART AS STRING = MID(BUFFERTEXT(ROW), SELECTLEFT + 1)
        BUFFERTEXT(ROW) = LEFTPART & SPACE(SHIFTWIDTH) & RIGHTPART
    NEXT ROW
    INVALIDATEBLOCKEDITIDENTIFIERS(SELECTTOP, SELECTBOTTOM)
    SELANCHORCOL += SHIFTWIDTH
    BUFFERCOL += SHIFTWIDTH
    TARGETCOL = BUFFERCOL
    UPDATESELECTION()
    COMMITBUFFEREDIT("TYPESELECTION")
    REVEALCURSORHORIZONTALLY()
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                           INSERT TEXT LEFT OF BLOCK SELECTION
'--------------------------------------------------------------------------------------------------
FUNCTION INSERTTEXTLEFTBLOCKSELECTION(BYREF INSERTEDTEXT AS STRING) AS BOOLEAN
    IF BUFFERREADONLY OR INSERTMODE = FALSE OR SELECTMODE <> "BLK" OR _
       INSERTEDTEXT = "" THEN RETURN FALSE
    IF HASNONEMPTYSELECTION() = FALSE OR SELECTTOP >= SELECTBOTTOM OR _
       SELECTLEFT >= SELECTRIGHT THEN RETURN FALSE
    DIM SELECTEDROWCOUNT AS INTEGER = SELECTBOTTOM - SELECTTOP + 1
    BEGINBUFFEREDIT(SELECTTOP, SELECTEDROWCOUNT, SELECTEDROWCOUNT)
    FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM
        IF LEN(BUFFERTEXT(ROW)) < SELECTLEFT THEN _
            BUFFERTEXT(ROW) &= SPACE(SELECTLEFT - LEN(BUFFERTEXT(ROW)))
        DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(ROW), SELECTLEFT)
        DIM RIGHTPART AS STRING = MID(BUFFERTEXT(ROW), SELECTLEFT + 1)
        BUFFERTEXT(ROW) = LEFTPART & INSERTEDTEXT & RIGHTPART
    NEXT ROW
    INVALIDATEBLOCKEDITIDENTIFIERS(SELECTTOP, SELECTBOTTOM)
    DIM INSERTEDWIDTH AS INTEGER = LEN(INSERTEDTEXT)
    SELANCHORCOL += INSERTEDWIDTH
    BUFFERCOL += INSERTEDWIDTH
    TARGETCOL = BUFFERCOL
    UPDATESELECTION()
    COMMITBUFFEREDIT("TYPESELECTION")
    REVEALCURSORHORIZONTALLY()
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    SHIFT BLOCK SELECTION LEFT
'--------------------------------------------------------------------------------------------------
FUNCTION SHIFTBLOCKSELECTIONLEFT() AS BOOLEAN
    IF BUFFERREADONLY OR INSERTMODE = FALSE OR SELECTMODE <> "BLK" THEN RETURN FALSE
    IF HASNONEMPTYSELECTION() = FALSE OR SELECTTOP >= SELECTBOTTOM OR _
       SELECTLEFT >= SELECTRIGHT OR SELECTLEFT <= 0 THEN RETURN FALSE
    DIM LEADINGTEXTONLY AS BOOLEAN = TRUE
    DIM AFFECTEDROW AS BOOLEAN
    FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM
        IF LEN(BUFFERTEXT(ROW)) < SELECTLEFT THEN CONTINUE FOR
        AFFECTEDROW = TRUE
        IF TRIM(LEFT(BUFFERTEXT(ROW), SELECTLEFT)) <> "" THEN
            LEADINGTEXTONLY = FALSE
            EXIT FOR
        END IF
    NEXT ROW
    IF NOT AFFECTEDROW THEN RETURN TRUE
    DIM SHIFTWIDTH AS INTEGER = 1
    IF LEADINGTEXTONLY THEN
        SHIFTWIDTH = SELECTLEFT MOD TABSPACES
        IF SHIFTWIDTH = 0 THEN SHIFTWIDTH = TABSPACES
        IF SHIFTWIDTH > SELECTLEFT THEN SHIFTWIDTH = SELECTLEFT
    END IF
    DIM SELECTEDROWCOUNT AS INTEGER = SELECTBOTTOM - SELECTTOP + 1
    BEGINBUFFEREDIT(SELECTTOP, SELECTEDROWCOUNT, SELECTEDROWCOUNT)
    FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM
        IF LEN(BUFFERTEXT(ROW)) < SELECTLEFT THEN CONTINUE FOR
        DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(ROW), SELECTLEFT - SHIFTWIDTH)
        DIM RIGHTPART AS STRING = MID(BUFFERTEXT(ROW), SELECTLEFT + 1)
        BUFFERTEXT(ROW) = LEFTPART & RIGHTPART
    NEXT ROW
    INVALIDATEBLOCKEDITIDENTIFIERS(SELECTTOP, SELECTBOTTOM)
    SELANCHORCOL -= SHIFTWIDTH
    BUFFERCOL -= SHIFTWIDTH
    TARGETCOL = BUFFERCOL
    UPDATESELECTION()
    COMMITBUFFEREDIT("TYPESELECTION")
    REVEALCURSORHORIZONTALLY()
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    CUT SELECTION TO CLIPBOARD
'--------------------------------------------------------------------------------------------------
SUB CUTSELECTIONTOCLIPBOARD()
    IF BUFFERREADONLY THEN EXIT SUB
    IF SELECTCUT THEN EXIT SUB                              ' IF WE ALREADY TRIGGERED CUT, EXIT
    IF COPYSELECTIONTOCLIPBOARD() THEN                      ' FIRST TRIGGER COPY
        DIM CUTCURSORROW AS INTEGER = SELECTTOP
        DIM CUTCURSORCOL AS INTEGER = SELECTLEFT
        IF SELECTMODE = "BLK" THEN CUTCURSORROW = BUFFERROW
        DIM CUTROWCOUNT AS INTEGER = SELECTBOTTOM - SELECTTOP + 1
        DIM ORIGINALCUTBUFFERTOP AS INTEGER = BUFFERTOP
        DIM PRESERVECUTVIEWPORT AS BOOLEAN = CUTROWCOUNT < VISIBLEROWS AND _
            SELECTTOP >= BUFFERTOP AND SELECTBOTTOM <= BUFFERTOP + VISIBLEROWS - 1
        DIM CUTAFTERCOUNT AS INTEGER = 1
        IF SELECTMODE = "BLK" THEN CUTAFTERCOUNT = CUTROWCOUNT
        BEGINBUFFEREDIT(SELECTTOP, CUTROWCOUNT, CUTAFTERCOUNT)
        IF DELETESELECTION() THEN                           ' THEN TRIGGER DELETE
            BUFFERROW = CUTCURSORROW
            IF BUFFERROW > UBOUND(BUFFERTEXT) THEN BUFFERROW = UBOUND(BUFFERTEXT)
            BUFFERCOL = CUTCURSORCOL
            IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
                BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
            IF PRESERVECUTVIEWPORT THEN
                BUFFERTOP = ORIGINALCUTBUFFERTOP
            ELSE
                BUFFERTOP = BUFFERROW - (VISIBLEROWS \ 2)
            END IF
            TARGETCOL = BUFFERCOL
            CLAMPBUFFERVIEWPORT()
            COMMITBUFFEREDIT("CUT")
            REDRAWALL()                                     ' REDRAW
        END IF
    END IF
    SELECTCUT = TRUE                                        ' NOW WE CUT THE TEXT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                         INSERT CLIPBOARD TEXT
'--------------------------------------------------------------------------------------------------
SUB INSERTCLIPBOARDTEXT(TEXT AS STRING)
    IF BUFFERREADONLY THEN EXIT SUB
    IF TEXT = "" THEN EXIT SUB                              ' IF TEXT IS EMPTY, EXIT
    DIM ORIGINALBUFFERTOP AS INTEGER = BUFFERTOP            ' PRESERVES THE PRE-PASTE VIEWPORT
    DIM ORIGINALBUFFERLEFT AS INTEGER = BUFFERLEFT
    DIM PASTELINES() AS STRING                              ' PREPARE AN ARRAY FOR THE PASTE TEXT
    REDIM PASTELINES(0)                                     ' MAKE IT DYNAMIC
    DIM LINEINDEX AS INTEGER = 0
    DIM INDEX     AS INTEGER = 1
    DO WHILE INDEX <= LEN(TEXT)                             ' GO THROUGH THE TEXT
        DIM CHARACTER AS STRING = MID(TEXT, INDEX, 1)        ' BY CHARACTER
        IF CHARACTER = CHR(13) OR CHARACTER = CHR(10) THEN  ' IF IT'S CARRIAGE RETURN OR LINE BREAK
            LINEINDEX += 1                                  ' COUNT LINES UP
            REDIM PRESERVE PASTELINES(LINEINDEX)            ' EXPAND THE ARRAY
            IF CHARACTER = CHR(13) AND _
                MID(TEXT, INDEX + 1, 1) = CHR(10) THEN      ' IF IT'S CR+LB
                INDEX += 1                                  ' SKIP THE NEXT CHARACTER
            END IF
        ELSE                                                ' IF IT'S A TEXT CHARACTER
            PASTELINES(LINEINDEX) &= CHARACTER              ' ADD IT TO THE PASTELINES ARRAY
        END IF
        INDEX += 1                                          ' ADVANCE TO THE NEXT CHARACTER
    LOOP
    DIM LINECOUNT AS INTEGER = UBOUND(PASTELINES) + 1       ' THE LINECOUNT IS THE ARRAY LENGTH + 1
    DIM PASTESELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
    DIM PASTESTARTROW AS INTEGER = BUFFERROW
    DIM PASTEBEFORECOUNT AS INTEGER = 1
    DIM PASTEAFTERCOUNT AS INTEGER = LINECOUNT
    IF PASTESELECTION THEN
        PASTESTARTROW = SELECTTOP
        PASTEBEFORECOUNT = SELECTBOTTOM - SELECTTOP + 1
        IF SELECTMODE = "BLK" THEN _
            PASTEAFTERCOUNT = PASTEBEFORECOUNT + LINECOUNT - 1
    END IF
    DIM PASTELOCATIONVISIBLE AS BOOLEAN = _
        (PASTESTARTROW >= ORIGINALBUFFERTOP AND _
         PASTESTARTROW <= ORIGINALBUFFERTOP + VISIBLEROWS - 1)
    DIM PASTESELECTIONLARGERTHANVIEW AS BOOLEAN = _
        (PASTESELECTION AND PASTEBEFORECOUNT > VISIBLEROWS)
    DIM STABLEPASTEBOUNDARY AS INTEGER
    DIM STABLEPASTESCREENROW AS INTEGER
    IF PASTESELECTION THEN
        DIM PASTEANCHORVISIBLE AS BOOLEAN = _
            (SELANCHORROW >= ORIGINALBUFFERTOP AND _
             SELANCHORROW <= ORIGINALBUFFERTOP + VISIBLEROWS - 1)
        DIM PASTECURSORVISIBLE AS BOOLEAN = _
            (BUFFERROW >= ORIGINALBUFFERTOP AND _
             BUFFERROW <= ORIGINALBUFFERTOP + VISIBLEROWS - 1)
        IF PASTEANCHORVISIBLE THEN
            STABLEPASTESCREENROW = SELANCHORROW - ORIGINALBUFFERTOP
            STABLEPASTEBOUNDARY = IIF(SELANCHORROW <= BUFFERROW, 1, 2)
        ELSEIF PASTECURSORVISIBLE THEN
            STABLEPASTESCREENROW = BUFFERROW - ORIGINALBUFFERTOP
            STABLEPASTEBOUNDARY = IIF(BUFFERROW <= SELANCHORROW, 1, 2)
        END IF
    END IF
    BEGINBUFFEREDIT(PASTESTARTROW, PASTEBEFORECOUNT, PASTEAFTERCOUNT)
    DELETESELECTION()
    DIM INSERTSTARTROW AS INTEGER = BUFFERROW
    DIM LEFTPART  AS STRING = LEFT(BUFFERTEXT(BUFFERROW), _ ' SPLIT THE BUFFER INTO LEFTPART
                                   BUFFERCOL)               ' AT THE CURSOR COLUMN
    DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), _  ' AND RIGHTPART
                                  BUFFERCOL + 1)            ' AT THE COLUMN AFTER THE CURSOR
    IF LINECOUNT = 1 THEN                                   ' IF ONLY ONE LINE SHOULD BE PASTED
        BUFFERTEXT(BUFFERROW) = LEFTPART & _
                                PASTELINES(0) & _           ' INSERT IT BETWEEN LEFT AND RIGHT PART
                                RIGHTPART
        BUFFERCOL += LEN(PASTELINES(0))                     ' ADVANCE CURSOR TO AFTER THE INSERTION
    ELSE                                                    ' IF MULTIPLE LINES SHOULD BE PASTED
        DIM OLDLASTROW AS INTEGER = UBOUND(BUFFERTEXT)      ' GET THE LAST ROW OF THE TEXT
        REDIM PRESERVE BUFFERTEXT(OLDLASTROW + LINECOUNT - 1) ' EXPAND ARRAY TO TAKE PASTED TEXT
        FOR ROW AS INTEGER = OLDLASTROW TO BUFFERROW + 1 STEP -1 ' GO REVERSE THROUGH THE TEXT
            BUFFERTEXT(ROW + LINECOUNT - 1) = BUFFERTEXT(ROW) ' AND MAKE ROOM FOR THE PASTED TEXT
        NEXT ROW
        BUFFERTEXT(BUFFERROW) = LEFTPART & PASTELINES(0)    ' START PASTING AFTER LEFTPART
        FOR LINEINDEX AS INTEGER = 1 TO LINECOUNT - 2       ' GO THROUGH LINES TO PASTE
            BUFFERTEXT(BUFFERROW + LINEINDEX) = PASTELINES(LINEINDEX) ' PASTE LINE BY LINE
        NEXT LINEINDEX
        BUFFERROW += LINECOUNT - 1                          ' GO TO THE ROW AFTER PASTED LINES
        BUFFERTEXT(BUFFERROW) = PASTELINES(LINECOUNT - 1) & RIGHTPART ' PASTE LAST LINE & RIGHTPART
        BUFFERCOL = LEN(PASTELINES(LINECOUNT - 1))          ' GO TO THE COL AFTER LAST PASTED LINE
    END IF
    DIM INSERTENDROW AS INTEGER = BUFFERROW
    DIM INSERTENDCOL AS INTEGER = BUFFERCOL
    BUFFERTOP = ORIGINALBUFFERTOP
    BUFFERLEFT = ORIGINALBUFFERLEFT
    BUFFERROW = INSERTENDROW
    BUFFERCOL = INSERTENDCOL
    CLEARSELECTION()
    IF STABLEPASTEBOUNDARY = 1 THEN
        BUFFERTOP = INSERTSTARTROW - STABLEPASTESCREENROW
    ELSEIF STABLEPASTEBOUNDARY = 2 THEN
        BUFFERTOP = INSERTENDROW - STABLEPASTESCREENROW
    ELSEIF NOT PASTELOCATIONVISIBLE AND _
        NOT PASTESELECTIONLARGERTHANVIEW AND _
        LINECOUNT <= VISIBLEROWS AND _
        (INSERTSTARTROW < BUFFERTOP OR _
         INSERTENDROW > BUFFERTOP + VISIBLEROWS - 1) THEN
        BUFFERTOP = INSERTSTARTROW - ((VISIBLEROWS - LINECOUNT) \ 2)
    END IF
    DIM MAXPASTEBUFFERTOP AS INTEGER = MAXIMUMBUFFERTOP()
    IF BUFFERTOP > MAXPASTEBUFFERTOP THEN BUFFERTOP = MAXPASTEBUFFERTOP
    IF BUFFERTOP < 0 THEN BUFFERTOP = 0
    TARGETCOL = BUFFERCOL
    REVEALCURSORHORIZONTALLY()
    COMMITBUFFEREDIT("PASTE")
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                   PASTE CLIPBOARD INTO BUFFER
'--------------------------------------------------------------------------------------------------
SUB PASTECLIPBOARDTOBUFFER()
    IF BUFFERREADONLY THEN EXIT SUB
    IF SELECTPASTED THEN EXIT SUB                           ' IF WE ALREADY TRIGGERED PASTE, EXIT
    DIM TEXT AS STRING
    IF NOT READTEXTFROMCLIPBOARD(TEXT) THEN EXIT SUB
    INSERTCLIPBOARDTEXT(TEXT)                               ' CALL THE INSERT FUNCTION ABOVE
    SELECTPASTED = TRUE                                     ' NOW WE OFFICIALLY PASTED THE TEXT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                     POLLMOUSE
'--------------------------------------------------------------------------------------------------
SUB POLLMOUSE()
    STATIC AS BOOLEAN RAWLEFT,      RAWMIDDLE,      RAWRIGHT,      RAWWHLUP,      RAWWHLDOWN
    STATIC AS BOOLEAN RAWLEFT_PREV, RAWMIDDLE_PREV, RAWRIGHT_PREV, RAWWHLUP_PREV, RAWWHLDOWN_PREV
    DIM CONSOLEWINDOW AS HWND = GETCONSOLEWINDOW()
    DIM CONSOLEFOCUSED AS BOOLEAN
    CONSOLEFOCUSED = CONSOLEWINDOW <> NULL AND GETFOREGROUNDWINDOW() = CONSOLEWINDOW
    DIM OLDMOUSEX       AS INTEGER = MOUSEX
    DIM OLDMOUSEY       AS INTEGER = MOUSEY
    DIM OLDMOUSELEFT    AS INTEGER = MOUSELEFT    : MOUSELEFT    = 0
    DIM OLDMOUSERIGHT   AS INTEGER = MOUSERIGHT   : MOUSERIGHT   = 0
    DIM OLDMOUSEMIDDLE  AS INTEGER = MOUSEMIDDLE  : MOUSEMIDDLE  = 0
    DIM OLDMOUSEWHLUP   AS INTEGER = MOUSEWHLUP   : MOUSEWHLUP   = 0
    DIM OLDMOUSEWHLDOWN AS INTEGER = MOUSEWHLDOWN : MOUSEWHLDOWN = 0
    DIM RECORDS(1)      AS INPUT_RECORD
    DIM READCOUNT       AS DWORD
    DIM MOUSEEVENTS     AS INTEGER = 0
    RAWWHLUP   = FALSE
    RAWWHLDOWN = FALSE
    MOUSECTRLWHLMOVED = FALSE
    PEEKCONSOLEINPUT(CONSOLEINPUTHANDLE, @RECORDS(0), 2, @READCOUNT)
    FOR EVENT AS INTEGER = 0 TO READCOUNT - 1
        IF RECORDS(EVENT).EVENTTYPE = MOUSE_EVENT_ THEN
            MOUSEEVENTS += 1
        END IF
    NEXT EVENT
    IF MOUSEEVENTS > 2 THEN MOUSEEVENTS = 2
    IF MOUSEEVENTS > 0 THEN
        READCONSOLEINPUT(CONSOLEINPUTHANDLE, @RECORDS(0), MOUSEEVENTS, @READCOUNT)
        FOR EVENT AS INTEGER = 0 TO READCOUNT - 1
            IF RECORDS(EVENT).EVENTTYPE = MOUSE_EVENT_ THEN
                DIM MEVT  AS MOUSE_EVENT_RECORD = RECORDS(EVENT).EVENT.MOUSEEVENT
                DIM FLAGS AS DWORD = MEVT.DWEVENTFLAGS
                MOUSEX    = MEVT.DWMOUSEPOSITION.X
                MOUSEY    = MEVT.DWMOUSEPOSITION.Y
                RAWLEFT   = ((MEVT.DWBUTTONSTATE AND FROM_LEFT_1ST_BUTTON_PRESSED) <> 0)
                RAWRIGHT  = ((MEVT.DWBUTTONSTATE AND RIGHTMOST_BUTTON_PRESSED) <> 0)
                RAWMIDDLE = ((MEVT.DWBUTTONSTATE AND FROM_LEFT_2ND_BUTTON_PRESSED) <> 0)
                IF (FLAGS AND MOUSE_WHEELED) <> 0 THEN
                    CONST CTRL_KEY_PRESSED = &H000C
                    DIM CTRLMOUSEWHEEL AS BOOLEAN
                    CTRLMOUSEWHEEL = ((MEVT.DWCONTROLKEYSTATE AND CTRL_KEY_PRESSED) <> 0) OR _
                                     (MULTIKEY(SCCONTROL) <> 0)
                    IF CTRLMOUSEWHEEL THEN
                        MOUSECTRLWHLMOVED = TRUE
                    ELSE
                        DIM DELTA AS INTEGER = CSHORT(MEVT.DWBUTTONSTATE SHR 16)
                        RAWWHLUP   = (DELTA > 0)
                        RAWWHLDOWN = (DELTA < 0)
                    END IF
                END IF
            END IF
        NEXT EVENT
    ELSEIF CONSOLEFOCUSED THEN
        CONST ASYNC_DOWN = &H8000
        RAWLEFT   = (GETASYNCKEYSTATE(VK_LBUTTON) AND ASYNC_DOWN) <> 0
        RAWRIGHT  = (GETASYNCKEYSTATE(VK_RBUTTON) AND ASYNC_DOWN) <> 0
        RAWMIDDLE = (GETASYNCKEYSTATE(VK_MBUTTON) AND ASYNC_DOWN) <> 0
    END IF
    IF NOT CONSOLEFOCUSED THEN
        RAWLEFT           = FALSE
        RAWRIGHT          = FALSE
        RAWMIDDLE         = FALSE
        RAWWHLUP          = FALSE
        RAWWHLDOWN        = FALSE
        MOUSECTRLWHLMOVED = FALSE
    END IF
    MOUSELEFT     = RAWLEFT
    MOUSERIGHT    = RAWRIGHT
    MOUSEMIDDLE   = RAWMIDDLE
    MOUSEWHLUP    = RAWWHLUP
    MOUSEWHLDOWN  = RAWWHLDOWN
    MOUSEWHLMOVED = MOUSEWHLUP OR MOUSEWHLDOWN
    MOUSECHANGED  = _
        (MOUSEX       <> OLDMOUSEX) OR _
        (MOUSEY       <> OLDMOUSEY) OR _
        (MOUSELEFT    <> OLDMOUSELEFT) OR _
        (MOUSERIGHT   <> OLDMOUSERIGHT) OR _
        (MOUSEMIDDLE  <> OLDMOUSEMIDDLE) OR _
        (MOUSEWHLUP   <> OLDMOUSEWHLUP) OR _
        (MOUSEWHLDOWN <> OLDMOUSEWHLDOWN)
    RAWLEFT_PREV    = RAWLEFT
    RAWRIGHT_PREV   = RAWRIGHT
    RAWMIDDLE_PREV  = RAWMIDDLE
    RAWWHLUP_PREV   = RAWWHLUP
    RAWWHLDOWN_PREV = RAWWHLDOWN
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                            FILEPATH IS A FILE
'--------------------------------------------------------------------------------------------------
FUNCTION FILEPATHISFILE(BYVAL PATHNAME AS STRING) AS BOOLEAN
    IF PATHNAME = "" THEN RETURN FALSE
    DIM ATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(PATHNAME))
    RETURN ATTRIBUTES <> &HFFFFFFFF AND (ATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) = 0
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    CHECK VALID FILE EXTENSION
'--------------------------------------------------------------------------------------------------
FUNCTION ISVALIDFILETYPE(PATHNAME AS STRING) AS BOOLEAN
    DIM LASTBACKSLASH AS INTEGER = INSTRREV(PATHNAME, "\")
    DIM FILENAMEPART AS STRING = MID(PATHNAME, LASTBACKSLASH + 1)
    DIM LASTDOT AS INTEGER = INSTRREV(FILENAMEPART, ".")
    IF LASTDOT = 0 THEN RETURN FALSE
    DIM EXTENSION AS STRING = UCASE(MID(FILENAMEPART, LASTDOT))
    RETURN INSTR(";" & UCASE(VALIDFILEEXTENSIONS) & ";", ";" & EXTENSION & ";") > 0
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 GET ABSOLUTE PATH OF FILENAME
'--------------------------------------------------------------------------------------------------
FUNCTION GETABSPATH(PATHNAME AS STRING, _
                    DIRECTORYMODE AS BOOLEAN = FALSE, _
                    SAVEMODE AS BOOLEAN = FALSE, _
                    ALLOWMISSINGFILE AS BOOLEAN = FALSE) AS STRING
    IF PATHNAME = "" THEN RETURN ""
    DIM ABSPATH AS STRING
    IF LEFT(PATHNAME, 2) = "\\" THEN
        ABSPATH = PATHNAME
    ELSEIF LEN(PATHNAME) >= 3 AND MID(PATHNAME, 2, 2) = ":\" THEN
        ABSPATH = PATHNAME
    ELSEIF LEFT(PATHNAME, 1) = "\" THEN
        IF LEN(FILEPATH) >= 3 AND MID(FILEPATH, 2, 2) = ":\" THEN
            ABSPATH = LEFT(FILEPATH, 2) & PATHNAME
        ELSEIF LEFT(FILEPATH, 2) = "\\" THEN
            DIM ROOTSERVERSLASH AS INTEGER = INSTR(3, FILEPATH, "\")
            IF ROOTSERVERSLASH = 0 THEN RETURN ""
            DIM ROOTSHARESLASH AS INTEGER = INSTR(ROOTSERVERSLASH + 1, FILEPATH, "\")
            IF ROOTSHARESLASH = 0 THEN
                ABSPATH = FILEPATH & PATHNAME
            ELSE
                ABSPATH = LEFT(FILEPATH, ROOTSHARESLASH - 1) & PATHNAME
            END IF
        ELSE
            RETURN ""
        END IF
    ELSE
        ABSPATH = FILEPATH & "\" & PATHNAME
    END IF
    DIM PATHROOT AS STRING
    DIM REMAINDER AS STRING
    DIM ISDRIVEPATH AS BOOLEAN
    IF LEFT(ABSPATH, 2) = "\\" THEN
        DIM SERVERSLASH AS INTEGER = INSTR(3, ABSPATH, "\")
        IF SERVERSLASH = 0 OR SERVERSLASH = 3 THEN RETURN ""
        DIM SHARESLASH AS INTEGER = INSTR(SERVERSLASH + 1, ABSPATH, "\")
        IF SHARESLASH = 0 THEN
            PATHROOT = ABSPATH
            REMAINDER = ""
        ELSE
            PATHROOT = LEFT(ABSPATH, SHARESLASH - 1)
            REMAINDER = MID(ABSPATH, SHARESLASH + 1)
        END IF
        IF LEN(PATHROOT) <= SERVERSLASH THEN RETURN ""
    ELSEIF LEN(ABSPATH) >= 3 AND MID(ABSPATH, 2, 2) = ":\" THEN
        PATHROOT = LEFT(ABSPATH, 2)
        REMAINDER = MID(ABSPATH, 4)
        ISDRIVEPATH = TRUE
    ELSE
        RETURN ""
    END IF
    DIM PATHPARTS() AS STRING
    REDIM PATHPARTS(0)
    DIM PARTCOUNT AS INTEGER
    DIM SEPARATOR AS INTEGER
    DO
        SEPARATOR = INSTR(REMAINDER, "\")
        DIM PATHPART AS STRING
        IF SEPARATOR = 0 THEN
            PATHPART = REMAINDER
            REMAINDER = ""
        ELSE
            PATHPART = LEFT(REMAINDER, SEPARATOR - 1)
            REMAINDER = MID(REMAINDER, SEPARATOR + 1)
        END IF
        IF PATHPART = ".." THEN
            IF PARTCOUNT = 0 THEN RETURN ""
            PARTCOUNT -= 1
        ELSEIF PATHPART <> "" AND PATHPART <> "." THEN
            IF PARTCOUNT > 0 THEN REDIM PRESERVE PATHPARTS(PARTCOUNT)
            PATHPARTS(PARTCOUNT) = PATHPART
            PARTCOUNT += 1
        END IF
    LOOP UNTIL SEPARATOR = 0
    ABSPATH = PATHROOT
    IF ISDRIVEPATH THEN ABSPATH &= "\"
    FOR PARTINDEX AS INTEGER = 0 TO PARTCOUNT - 1
        IF RIGHT(ABSPATH, 1) <> "\" THEN ABSPATH &= "\"
        ABSPATH &= PATHPARTS(PARTINDEX)
    NEXT PARTINDEX
    IF DIRECTORYMODE THEN
        DIM ATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(ABSPATH))
        IF ATTRIBUTES = &HFFFFFFFF THEN RETURN ""
        IF (ATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) = 0 THEN RETURN ""
        FILEPATH = ABSPATH
    ELSEIF SAVEMODE THEN
        DIM SAVEATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(ABSPATH))
        IF SAVEATTRIBUTES <> &HFFFFFFFF THEN
            IF (SAVEATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) <> 0 THEN RETURN ""
            IF (SAVEATTRIBUTES AND FILE_ATTRIBUTE_READONLY) <> 0 THEN RETURN ""
            DIM TESTHANDLE AS INTEGER = FREEFILE
            IF OPEN(ABSPATH FOR BINARY ACCESS WRITE AS #TESTHANDLE) <> 0 THEN RETURN ""
            CLOSE #TESTHANDLE
        END IF
        DIM LASTSAVESLASH AS INTEGER = INSTRREV(ABSPATH, "\")
        IF LASTSAVESLASH = 0 OR LASTSAVESLASH = LEN(ABSPATH) THEN RETURN ""
        DIM SAVEPARENTPATH AS STRING = LEFT(ABSPATH, LASTSAVESLASH - 1)
        IF LEN(SAVEPARENTPATH) = 2 AND MID(SAVEPARENTPATH, 2, 1) = ":" THEN _
            SAVEPARENTPATH &= "\"
        DIM PARENTATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(SAVEPARENTPATH))
        IF PARENTATTRIBUTES = &HFFFFFFFF THEN RETURN ""
        IF (PARENTATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) = 0 THEN RETURN ""
        FILEPATH = SAVEPARENTPATH
    ELSE
        DIM FILEATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(ABSPATH))
        IF FILEATTRIBUTES = &HFFFFFFFF THEN
            DIM ATTRIBUTEERROR AS DWORD = GETLASTERROR()
            IF NOT ALLOWMISSINGFILE THEN RETURN ""
            IF ATTRIBUTEERROR <> 2 AND ATTRIBUTEERROR <> 3 THEN RETURN ""
            DIM LASTFILESLASH AS INTEGER = INSTRREV(ABSPATH, "\")
            IF LASTFILESLASH = 0 OR LASTFILESLASH = LEN(ABSPATH) THEN RETURN ""
            DIM FILEPARENTPATH AS STRING = LEFT(ABSPATH, LASTFILESLASH - 1)
            IF LEN(FILEPARENTPATH) = 2 AND MID(FILEPARENTPATH, 2, 1) = ":" THEN _
                FILEPARENTPATH &= "\"
            DIM FILEPARENTATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(FILEPARENTPATH))
            IF FILEPARENTATTRIBUTES = &HFFFFFFFF THEN RETURN ""
            IF (FILEPARENTATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) = 0 THEN RETURN ""
            FILEPATH = FILEPARENTPATH
        ELSE
            IF (FILEATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) <> 0 THEN RETURN ""
            DIM FILENUM AS INTEGER = FREEFILE
            IF OPEN(ABSPATH FOR BINARY ACCESS READ AS #FILENUM) <> 0 THEN RETURN ""
            CLOSE #FILENUM
            FILEPATH = LEFT(ABSPATH, INSTRREV(ABSPATH, "\") - 1)
        END IF
    END IF
    RETURN ABSPATH
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                       NORMALIZE EXISTING PATH
'--------------------------------------------------------------------------------------------------
FUNCTION NORMALIZEEXISTINGPATH(BYVAL PATHNAME AS STRING, BYVAL DIRECTORYMODE AS BOOLEAN = FALSE) _
                                  AS STRING
    DIM SAVEDFILEPATH AS STRING = FILEPATH
    DIM NORMALIZEDPATH AS STRING = GETABSPATH(PATHNAME, DIRECTORYMODE)
    FILEPATH = SAVEDFILEPATH
    RETURN NORMALIZEDPATH
END FUNCTION 

'--------------------------------------------------------------------------------------------------
'                                                                      BUILD FILE ABSOLUTE PATH
'--------------------------------------------------------------------------------------------------
FUNCTION BUILDFILEABSPATH(BYVAL DIRECTORYPATH AS STRING, BYVAL FILENAMEPART AS STRING) AS STRING
    IF FILENAMEPART = "" THEN RETURN ""
    DIM RESULT AS STRING = DIRECTORYPATH
    IF RIGHT(RESULT, 1) <> "\" THEN RESULT &= "\"
    RETURN UCASE(RESULT & FILENAMEPART)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  ABSOLUTE PATH OF OPEN BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION BUFFERABSPATH(BYVAL BUFFERINDEX AS INTEGER) AS STRING
    IF BUFFERINDEX < 0 OR BUFFERINDEX >= OPENBUFFERCOUNT THEN RETURN ""
    RETURN BUILDFILEABSPATH(OPENBUFFERS(BUFFERINDEX).FILEPATH, _
                             OPENBUFFERS(BUFFERINDEX).FILENAME)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                ABSOLUTE PATH OF ACTIVE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION ACTIVEBUFFERABSPATH() AS STRING
    RETURN BUILDFILEABSPATH(FILEPATH, FILENAME)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  FIND OPEN BUFFER BY ITS PATH
'--------------------------------------------------------------------------------------------------
FUNCTION FINDBUFFERBYPATH(BYVAL ABSPATH AS STRING) AS INTEGER
    DIM MATCHPATH AS STRING = UCASE(ABSPATH)
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF BUFFERABSPATH(BUFFERINDEX) = MATCHPATH THEN RETURN BUFFERINDEX
    NEXT BUFFERINDEX
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   STRING ARRAY CONTAINS VALUE
'--------------------------------------------------------------------------------------------------
FUNCTION STRINGARRAYCONTAINS(VALUES() AS STRING, BYVAL VALUECOUNT AS INTEGER, _
                             BYVAL VALUE AS STRING) AS BOOLEAN
    DIM MATCHVALUE AS STRING = UCASE(VALUE)
    FOR VALUEINDEX AS INTEGER = 0 TO VALUECOUNT - 1
        IF UCASE(VALUES(VALUEINDEX)) = MATCHVALUE THEN RETURN TRUE
    NEXT VALUEINDEX
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          APPEND UNIQUE STRING
'--------------------------------------------------------------------------------------------------
SUB APPENDUNIQUESTRING(VALUES() AS STRING, BYREF VALUECOUNT AS INTEGER, BYVAL VALUE AS STRING)
    IF VALUE = "" OR STRINGARRAYCONTAINS(VALUES(), VALUECOUNT, VALUE) THEN EXIT SUB
    IF VALUECOUNT > 0 THEN REDIM PRESERVE VALUES(VALUECOUNT)
    VALUES(VALUECOUNT) = VALUE
    VALUECOUNT += 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                            CACHE INCLUDE PATH
'--------------------------------------------------------------------------------------------------
SUB CACHEINCLUDEPATH(BYVAL INCLUDENAME AS STRING, BYVAL ABSPATH AS STRING)
    DIM CACHEKEY AS STRING = UCASE(INCLUDENAME)
    FOR CACHEINDEX AS INTEGER = 0 TO INCLUDECACHECOUNT - 1
        IF INCLUDECACHEKEYS(CACHEINDEX) = CACHEKEY THEN
            INCLUDECACHEPATHS(CACHEINDEX) = ABSPATH
            EXIT SUB
        END IF
    NEXT CACHEINDEX
    IF INCLUDECACHECOUNT > 0 THEN
        REDIM PRESERVE INCLUDECACHEKEYS(INCLUDECACHECOUNT)
        REDIM PRESERVE INCLUDECACHEPATHS(INCLUDECACHECOUNT)
    END IF
    INCLUDECACHEKEYS(INCLUDECACHECOUNT) = CACHEKEY
    INCLUDECACHEPATHS(INCLUDECACHECOUNT) = ABSPATH
    INCLUDECACHECOUNT += 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       GET CACHED INCLUDE PATH
'--------------------------------------------------------------------------------------------------
FUNCTION CACHEDINCLUDEPATH(BYVAL INCLUDENAME AS STRING) AS STRING
    DIM CACHEKEY AS STRING = UCASE(INCLUDENAME)
    FOR CACHEINDEX AS INTEGER = 0 TO INCLUDECACHECOUNT - 1
        IF INCLUDECACHEKEYS(CACHEINDEX) = CACHEKEY THEN
            IF FILEPATHISFILE(INCLUDECACHEPATHS(CACHEINDEX)) THEN _
                RETURN INCLUDECACHEPATHS(CACHEINDEX)
            RETURN ""
        END IF
    NEXT CACHEINDEX
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          PATH IS WINDOWS TREE
'--------------------------------------------------------------------------------------------------
FUNCTION PATHISWINDOWSTREE(BYVAL DIRECTORYPATH AS STRING) AS BOOLEAN
    IF DIRECTORYPATH = "" OR PATHSEARCHWINDOWSDIRECTORY = "" THEN RETURN FALSE
    DIM CHECKPATH AS STRING = UCASE(DIRECTORYPATH)
    DIM WINDOWSPATH AS STRING = UCASE(PATHSEARCHWINDOWSDIRECTORY)
    IF RIGHT(WINDOWSPATH, 1) = "\" THEN WINDOWSPATH = LEFT(WINDOWSPATH, LEN(WINDOWSPATH) - 1)
    RETURN CHECKPATH = WINDOWSPATH OR LEFT(CHECKPATH, LEN(WINDOWSPATH) + 1) = WINDOWSPATH & "\"
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        INITIALIZE PATH SEARCH
'--------------------------------------------------------------------------------------------------
SUB INITIALIZEPATHSEARCH()
    IF PATHSEARCHINITIALIZED THEN EXIT SUB
    PATHSEARCHINITIALIZED = TRUE
    PATHSEARCHWINDOWSDIRECTORY = NORMALIZEEXISTINGPATH(ENVIRON("WINDIR"), TRUE)
    DIM PATHTEXT AS STRING = ENVIRON("PATH")
    DO WHILE PATHTEXT <> ""
        DIM SEPARATOR AS INTEGER = INSTR(PATHTEXT, ";")
        DIM PATHENTRY AS STRING
        IF SEPARATOR = 0 THEN
            PATHENTRY = PATHTEXT
            PATHTEXT = ""
        ELSE
            PATHENTRY = LEFT(PATHTEXT, SEPARATOR - 1)
            PATHTEXT = MID(PATHTEXT, SEPARATOR + 1)
        END IF
        PATHENTRY = TRIM(PATHENTRY)
        IF LEN(PATHENTRY) >= 2 AND LEFT(PATHENTRY, 1) = CHR(34) AND _
           RIGHT(PATHENTRY, 1) = CHR(34) THEN _
            PATHENTRY = MID(PATHENTRY, 2, LEN(PATHENTRY) - 2)
        DIM NORMALIZEDENTRY AS STRING = NORMALIZEEXISTINGPATH(PATHENTRY, TRUE)
        IF NOT PATHISWINDOWSTREE(NORMALIZEDENTRY) THEN
            IF INSTR(UCASE(NORMALIZEDENTRY), "FREEBASIC") > 0 THEN
                APPENDUNIQUESTRING(PATHSEARCHDIRECTORIES(), _
                                   PATHSEARCHDIRECTORYCOUNT, _
                                   NORMALIZEDENTRY)
            ELSE
                APPENDUNIQUESTRING(PATHSEARCHFALLBACKDIRECTORIES(), _
                                   PATHSEARCHFALLBACKDIRECTORYCOUNT, _
                                   NORMALIZEDENTRY)
            END IF
        END IF
    LOOP
END SUB

'--------------------------------------------------------------------------------------------------
'                                                   DRAW LIVE FIND/REPLACE PROMPT IN STATUS BAR
'--------------------------------------------------------------------------------------------------
SUB DRAWFINDPROMPT(SEARCHTEXT AS STRING, SEARCHCURSOR AS INTEGER, SEARCHANCHOR AS INTEGER, _
                   REPLACETEXT AS STRING, REPLACECURSOR AS INTEGER, REPLACEANCHOR AS INTEGER, _
                   SHOWREPLACEFIELDS AS BOOLEAN, REPLACEACTIVE AS BOOLEAN)
    DIM RESULTPROMPT AS STRING = IIF(FINDCASESENSITIVE, "  EXACT MATCHES: ", _
                                                        "  FOUND MATCHES: ")
    DIM REPLACEABLECOUNT AS STRING = " " & LTRIM(STR(REPLACEABLEMATCHCOUNT())) & " "
    DIM RESULTSEPARATOR AS STRING = " OF "
    DIM TOTALMATCHCOUNT AS STRING = " " & LTRIM(STR(MULTISELECTIONCOUNT)) & " "
    DIM RESULTDISPLAY AS STRING = RESULTPROMPT & REPLACEABLECOUNT & _
                                  RESULTSEPARATOR & TOTALMATCHCOUNT
    DIM FINDPROMPT AS STRING = IIF(FINDMETHOD = "WRD", "  FIND WORDS: ", "  FIND PARTS: ")
    DIM REPLACEPROMPT AS STRING
    SELECT CASE REPLACEMETHOD
        CASE "ONE": REPLACEPROMPT = "  REPLACE ONE: "
        CASE "RNG": REPLACEPROMPT = "  REPLACE RNG: "
        CASE ELSE : REPLACEPROMPT = "  REPLACE ALL: "
    END SELECT
    DIM RESULTCOL AS INTEGER = ((SCREENCOLS - LEN(RESULTDISPLAY)) \ 2) + 1
    DIM FINDFIELDCOL AS INTEGER = LEN(FINDPROMPT) + 1
    DIM FINDFIELDWIDTH AS INTEGER = RESULTCOL - FINDFIELDCOL
    DIM REPLACEPROMPTCOL AS INTEGER = RESULTCOL + LEN(RESULTDISPLAY)
    DIM REPLACEFIELDCOL AS INTEGER = REPLACEPROMPTCOL + LEN(REPLACEPROMPT)
    DIM REPLACEFIELDWIDTH AS INTEGER = SCREENCOLS - REPLACEFIELDCOL - 1
    IF FINDFIELDWIDTH < 3 THEN FINDFIELDWIDTH = 3
    IF SHOWREPLACEFIELDS AND REPLACEFIELDWIDTH < 3 THEN REPLACEFIELDWIDTH = 3
    DIM FINDINPUTWIDTH AS INTEGER = FINDFIELDWIDTH - 2
    DIM FINDINPUTSTART AS INTEGER = SEARCHCURSOR - FINDINPUTWIDTH
    IF FINDINPUTSTART < 0 THEN FINDINPUTSTART = 0
    DIM VISIBLEFIND AS STRING = MID(SEARCHTEXT, FINDINPUTSTART + 1, FINDINPUTWIDTH)
    DIM REPLACEINPUTWIDTH AS INTEGER
    DIM REPLACEINPUTSTART AS INTEGER
    DIM VISIBLEREPLACE AS STRING
    IF SHOWREPLACEFIELDS THEN
        REPLACEINPUTWIDTH = REPLACEFIELDWIDTH - 2
        REPLACEINPUTSTART = REPLACECURSOR - REPLACEINPUTWIDTH
        IF REPLACEINPUTSTART < 0 THEN REPLACEINPUTSTART = 0
        VISIBLEREPLACE = MID(REPLACETEXT, REPLACEINPUTSTART + 1, REPLACEINPUTWIDTH)
    END IF
    IF LOCKKEYACTIVE(VK_CAPITAL) THEN
        VISIBLEFIND = UCASE(VISIBLEFIND)
        VISIBLEREPLACE = UCASE(VISIBLEREPLACE)
    END IF
    SETCURSORTOSTATUSBAR()
    COLOR STATUSBARFG, STATUSBARBG
    PRINT SPACE(SCREENCOLS);
    SETCURSORTOSTATUSBAR()
    PRINT FINDPROMPT;
    COLOR IIF(REPLACEACTIVE, PROMPTFIELDFG, PROMPTINPUTFG), _
          IIF(REPLACEACTIVE, PROMPTFIELDBG, PROMPTINPUTBG)
    PRINT SPACE(FINDFIELDWIDTH);
    DIM FINDSELECTIONSTART AS INTEGER = IIF(SEARCHCURSOR < SEARCHANCHOR, _
                                            SEARCHCURSOR, SEARCHANCHOR)
    DIM FINDSELECTIONEND AS INTEGER = IIF(SEARCHCURSOR > SEARCHANCHOR, _
                                          SEARCHCURSOR, SEARCHANCHOR)
    FOR INDEX AS INTEGER = 0 TO LEN(VISIBLEFIND) - 1
        LOCATE SCREENROWS, FINDFIELDCOL + INDEX + 1, 1
        IF NOT REPLACEACTIVE AND FINDINPUTSTART + INDEX >= FINDSELECTIONSTART AND _
           FINDINPUTSTART + INDEX < FINDSELECTIONEND THEN
            COLOR SELECTIONFG, SELECTIONBG
        ELSE
            COLOR IIF(REPLACEACTIVE, PROMPTFIELDFG, PROMPTINPUTFG), _
                  IIF(REPLACEACTIVE, PROMPTFIELDBG, PROMPTINPUTBG)
        END IF
        PRINT MID(VISIBLEFIND, INDEX + 1, 1);
    NEXT INDEX
    LOCATE SCREENROWS, RESULTCOL, 1
    COLOR STATUSBARFG, STATUSBARBG
    PRINT RESULTPROMPT;
    COLOR PROMPTFIELDFG, PROMPTFIELDBG
    PRINT REPLACEABLECOUNT;
    COLOR STATUSBARFG, STATUSBARBG
    PRINT RESULTSEPARATOR;
    COLOR PROMPTFIELDFG, PROMPTFIELDBG
    PRINT TOTALMATCHCOUNT;
    IF SHOWREPLACEFIELDS THEN
        LOCATE SCREENROWS, REPLACEPROMPTCOL, 1
        COLOR STATUSBARFG, STATUSBARBG
        PRINT REPLACEPROMPT;
        COLOR IIF(REPLACEACTIVE, PROMPTINPUTFG, PROMPTFIELDFG), _
              IIF(REPLACEACTIVE, PROMPTINPUTBG, PROMPTFIELDBG)
        PRINT SPACE(REPLACEFIELDWIDTH);
        DIM REPLACESELECTIONSTART AS INTEGER = IIF(REPLACECURSOR < REPLACEANCHOR, _
                                                   REPLACECURSOR, REPLACEANCHOR)
        DIM REPLACESELECTIONEND AS INTEGER = IIF(REPLACECURSOR > REPLACEANCHOR, _
                                                 REPLACECURSOR, REPLACEANCHOR)
        FOR INDEX AS INTEGER = 0 TO LEN(VISIBLEREPLACE) - 1
            LOCATE SCREENROWS, REPLACEFIELDCOL + INDEX + 1, 1
            IF REPLACEACTIVE AND REPLACEINPUTSTART + INDEX >= REPLACESELECTIONSTART AND _
               REPLACEINPUTSTART + INDEX < REPLACESELECTIONEND THEN
                COLOR SELECTIONFG, SELECTIONBG
            ELSE
                COLOR IIF(REPLACEACTIVE, PROMPTINPUTFG, PROMPTFIELDFG), _
                      IIF(REPLACEACTIVE, PROMPTINPUTBG, PROMPTFIELDBG)
            END IF
            PRINT MID(VISIBLEREPLACE, INDEX + 1, 1);
        NEXT INDEX
    END IF
    IF REPLACEACTIVE THEN
        LOCATE SCREENROWS, REPLACEFIELDCOL + REPLACECURSOR - REPLACEINPUTSTART + 1, 1
    ELSE
        LOCATE SCREENROWS, FINDFIELDCOL + SEARCHCURSOR - FINDINPUTSTART + 1, 1
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               RESTORE FIND REPLACEMENT SOURCE
'--------------------------------------------------------------------------------------------------
SUB RESTOREFINDSOURCE(ORIGINALTEXT() AS STRING, ORIGINALRANGELEFTS() AS INTEGER, _
                      ORIGINALRANGERIGHTS() AS INTEGER)
    FOR ROW AS INTEGER = 0 TO UBOUND(ORIGINALTEXT)
        BUFFERTEXT(ROW) = ORIGINALTEXT(ROW)
    NEXT ROW
    IF FINDRANGEACTIVE THEN
        FOR ROW AS INTEGER = FINDRANGETOP TO FINDRANGEBOTTOM
            FINDRANGELEFTS(ROW) = ORIGINALRANGELEFTS(ROW)
            FINDRANGERIGHTS(ROW) = ORIGINALRANGERIGHTS(ROW)
        NEXT ROW
        FINDRANGELEFT = FINDRANGELEFTS(FINDRANGETOP)
        FINDRANGERIGHT = FINDRANGERIGHTS(FINDRANGEBOTTOM)
    END IF
    INVALIDATESYNTAXCACHE()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                         INITIALIZE FIND RANGE
'--------------------------------------------------------------------------------------------------
SUB INITIALIZEFINDRANGE(BYREF STARTINREPLACE AS BOOLEAN)
    FINDRANGEACTIVE = SELECTING AND SELECTTOP <> SELECTBOTTOM AND _
                      (SELECTMODE = "LIN" OR SELECTMODE = "BLK")
    IF NOT FINDRANGEACTIVE THEN EXIT SUB
    FINDRANGEMODE = SELECTMODE
    FINDRANGETOP = SELECTTOP
    FINDRANGELEFT = SELECTLEFT
    FINDRANGEBOTTOM = SELECTBOTTOM
    FINDRANGERIGHT = SELECTRIGHT
    REDIM FINDRANGELEFTS(UBOUND(BUFFERTEXT))
    REDIM FINDRANGERIGHTS(UBOUND(BUFFERTEXT))
    FOR ROW AS INTEGER = FINDRANGETOP TO FINDRANGEBOTTOM
        IF FINDRANGEMODE = "BLK" THEN
            FINDRANGELEFTS(ROW) = FINDRANGELEFT
            FINDRANGERIGHTS(ROW) = FINDRANGERIGHT
        ELSEIF ROW = FINDRANGETOP THEN
            FINDRANGELEFTS(ROW) = FINDRANGELEFT
            FINDRANGERIGHTS(ROW) = LEN(BUFFERTEXT(ROW))
        ELSEIF ROW = FINDRANGEBOTTOM THEN
            FINDRANGELEFTS(ROW) = 0
            FINDRANGERIGHTS(ROW) = FINDRANGERIGHT
        ELSE
            FINDRANGELEFTS(ROW) = 0
            FINDRANGERIGHTS(ROW) = LEN(BUFFERTEXT(ROW))
        END IF
    NEXT ROW
    STARTINREPLACE = FALSE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      CAPTURE FIND SOURCE TEXT
'--------------------------------------------------------------------------------------------------
SUB CAPTUREFINDSOURCETEXT(ORIGINALTEXT() AS STRING, BYREF ORIGINALFILECHANGED AS BOOLEAN)
    REDIM ORIGINALTEXT(UBOUND(BUFFERTEXT))
    FOR ROW AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
        ORIGINALTEXT(ROW) = BUFFERTEXT(ROW)
    NEXT ROW
    ORIGINALFILECHANGED = FILECHANGED
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          CAPTURE FIND MATCHES
'--------------------------------------------------------------------------------------------------
SUB CAPTUREFINDMATCHES(ORIGINALMATCHES() AS MULTISELECTIONTYPE)
    REDIM ORIGINALMATCHES(0)
    IF MULTISELECTIONCOUNT = 0 THEN EXIT SUB
    REDIM ORIGINALMATCHES(MULTISELECTIONCOUNT - 1)
    FOR MATCHINDEX AS INTEGER = 0 TO MULTISELECTIONCOUNT - 1
        ORIGINALMATCHES(MATCHINDEX) = MULTISELECTIONS(MATCHINDEX)
    NEXT MATCHINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                            CAPTURE FIND RANGE
'--------------------------------------------------------------------------------------------------
SUB CAPTUREFINDRANGE(ORIGINALRANGELEFTS() AS INTEGER, ORIGINALRANGERIGHTS() AS INTEGER)
    IF NOT FINDRANGEACTIVE THEN EXIT SUB
    REDIM ORIGINALRANGELEFTS(UBOUND(BUFFERTEXT))
    REDIM ORIGINALRANGERIGHTS(UBOUND(BUFFERTEXT))
    FOR ROW AS INTEGER = FINDRANGETOP TO FINDRANGEBOTTOM
        ORIGINALRANGELEFTS(ROW) = FINDRANGELEFTS(ROW)
        ORIGINALRANGERIGHTS(ROW) = FINDRANGERIGHTS(ROW)
    NEXT ROW
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               UPDATE FIND REPLACEMENT PREVIEW
'--------------------------------------------------------------------------------------------------
SUB UPDATEFINDREPLACEMENTPREVIEW(ORIGINALTEXT() AS STRING, _
                                 ORIGINALMATCHES() AS MULTISELECTIONTYPE, _
                                 ORIGINALRANGELEFTS() AS INTEGER, _
                                 ORIGINALRANGERIGHTS() AS INTEGER, _
                                 BYVAL ORIGINALFILECHANGED AS BOOLEAN, _
                                 BYVAL SEARCHTEXT AS STRING, BYVAL REPLACETEXT AS STRING, _
                                 BYREF REDRAWFIND AS BOOLEAN, BYREF REDRAWFINDGUTTER AS BOOLEAN)
    DIM OLDREPLACETOP AS INTEGER = BUFFERTOP
    IF FINDRANGEACTIVE THEN
        FOR ROW AS INTEGER = FINDRANGETOP TO FINDRANGEBOTTOM
            FINDRANGELEFTS(ROW) = ORIGINALRANGELEFTS(ROW)
            FINDRANGERIGHTS(ROW) = ORIGINALRANGERIGHTS(ROW)
        NEXT ROW
        FINDRANGELEFT = FINDRANGELEFTS(FINDRANGETOP)
        FINDRANGERIGHT = FINDRANGERIGHTS(FINDRANGEBOTTOM)
    END IF
    IF NOT LOCKKEYACTIVE(VK_CAPITAL) AND REPLACETEXT = SEARCHTEXT THEN
        FOR ROW AS INTEGER = 0 TO UBOUND(ORIGINALTEXT)
            BUFFERTEXT(ROW) = ORIGINALTEXT(ROW)
        NEXT ROW
        FOR MATCHINDEX AS INTEGER = 0 TO MULTISELECTIONCOUNT - 1
            MULTISELECTIONS(MATCHINDEX) = ORIGINALMATCHES(MATCHINDEX)
        NEXT MATCHINDEX
        CENTERACTIVEMULTISELECTION()
    ELSE
        APPLYLIVEREPLACEMENT(ORIGINALTEXT(), ORIGINALMATCHES(), _
                             MULTISELECTIONCOUNT, REPLACETEXT, ACTIVEMULTISELECTION)
    END IF
    FILECHANGED = ORIGINALFILECHANGED
    FOR ROW AS INTEGER = 0 TO UBOUND(ORIGINALTEXT)
        IF BUFFERTEXT(ROW) <> ORIGINALTEXT(ROW) THEN
            FILECHANGED = TRUE
            EXIT FOR
        END IF
    NEXT ROW
    INVALIDATESYNTAXCACHE()
    IF BUFFERTOP <> OLDREPLACETOP THEN REDRAWFINDGUTTER = TRUE
    REDRAWFIND = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                         FINALIZE FIND SESSION
'--------------------------------------------------------------------------------------------------
SUB FINALIZEFINDSESSION(BYVAL REPLACEHISTORYSTARTED AS BOOLEAN, _
                        BYVAL RANGESELECTMODE AS STRING, BYVAL SAVEDREPLACEMETHOD AS STRING)
    IF REPLACEHISTORYSTARTED THEN
        SELECTMODE = IIF(FINDRANGEACTIVE, FINDRANGEMODE, RANGESELECTMODE)
        SELECTING = FALSE
        CLEARSELECTION()
        COMMITBUFFEREDIT("REPLACE")
        IF IDENTIFIERCOMPLETIONENABLED THEN IDENTIFIERCACHESYNCPENDING = TRUE
    END IF
    DIM RANGEMODETORESTORE AS STRING
    IF FINDRANGEACTIVE THEN RANGEMODETORESTORE = FINDRANGEMODE
    REPLACEMODE = FALSE
    FINDREPLACEWORKFLOW = FALSE
    IF REPLACEPREVIEWSYNTAXACTIVE THEN INVALIDATESYNTAXCACHE()
    REPLACEPREVIEWSYNTAXACTIVE = FALSE
    FINDRANGEACTIVE = FALSE
    CLEARMULTISELECTIONS()
    IF RANGEMODETORESTORE <> "" THEN
        SELECTMODE = RANGEMODETORESTORE
        REPLACEMETHOD = SAVEDREPLACEMETHOD
    END IF
    SELECTING = FALSE
    CLEARSELECTION()
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          REFRESH FIND MATCHES
'--------------------------------------------------------------------------------------------------
SUB REFRESHFINDMATCHES(BYVAL SEARCHTEXT AS STRING, BYVAL ANCHORROW AS INTEGER, _
                       BYVAL ANCHORCOL AS INTEGER, BYVAL SHOWREPLACEFIELDS AS BOOLEAN, _
                       BYREF REDRAWFIND AS BOOLEAN, BYREF REDRAWFINDGUTTER AS BOOLEAN)
    DIM OLDBUFFERTOP AS INTEGER = BUFFERTOP
    UPDATEMULTISELECTIONS(SEARCHTEXT, ANCHORROW, ANCHORCOL, SHOWREPLACEFIELDS)
    IF BUFFERTOP <> OLDBUFFERTOP THEN REDRAWFINDGUTTER = TRUE
    REDRAWFIND = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                     FIND TEXT
'--------------------------------------------------------------------------------------------------
SUB FINDTEXT(STARTINREPLACE AS BOOLEAN = FALSE)
    IF BUFFERREADONLY AND STARTINREPLACE THEN RETURN
    REPLACEPREVIEWSYNTAXACTIVE = FALSE
    DIM REQUESTEDREPLACE AS BOOLEAN = STARTINREPLACE
    DIM SHOWREPLACEFIELDS AS BOOLEAN = REQUESTEDREPLACE
    DIM SAVEDREPLACEMETHOD AS STRING = REPLACEMETHOD
    DIM RANGECURSORROW  AS INTEGER = BUFFERROW
    DIM RANGECURSORCOL  AS INTEGER = BUFFERCOL
    DIM RANGETARGETCOL  AS INTEGER = TARGETCOL
    DIM RANGEBUFFERTOP  AS INTEGER = BUFFERTOP
    DIM RANGEBUFFERLEFT AS INTEGER = BUFFERLEFT
    DIM RANGEANCHORROW  AS INTEGER = SELANCHORROW
    DIM RANGEANCHORCOL  AS INTEGER = SELANCHORCOL
    DIM RANGESELECTING  AS BOOLEAN = SELECTING
    DIM RANGESELECTMODE AS STRING  = SELECTMODE
    DIM RANGESELECTLINE AS BOOLEAN = SELECTLINE
    INITIALIZEFINDRANGE(STARTINREPLACE)
    DIM SEARCHTEXT AS STRING
    IF NOT FINDRANGEACTIVE THEN SEARCHTEXT = GETSELECTEDTEXT()
    IF STARTINREPLACE AND SEARCHTEXT = "" THEN STARTINREPLACE = FALSE
    IF STARTINREPLACE THEN
        IF SELECTMODE = "MUL" OR SELECTTOP <> SELECTBOTTOM THEN _
            EXIT SUB
    END IF
    FINDREPLACEWORKFLOW = SHOWREPLACEFIELDS
    DIM SEARCHCURSOR AS INTEGER = LEN(SEARCHTEXT)
    DIM SEARCHANCHOR AS INTEGER = SEARCHCURSOR
    DIM ANCHORROW AS INTEGER = BUFFERROW
    DIM ANCHORCOL AS INTEGER = BUFFERCOL
    CLEARSELECTION()
    IF SEARCHTEXT <> "" THEN
        UPDATEMULTISELECTIONS(SEARCHTEXT, ANCHORROW, ANCHORCOL, SHOWREPLACEFIELDS)
    END IF
    DIM FINDKEY AS STRING
    DIM REDRAWFIND AS BOOLEAN = TRUE
    DIM REDRAWFINDGUTTER AS BOOLEAN = TRUE
    DIM FINISHED AS BOOLEAN
    REPLACEMODE = STARTINREPLACE
    IF FINDRANGEACTIVE THEN REPLACEMETHOD = "RNG"
    DIM REPLACETEXT AS STRING
    DIM REPLACECURSOR AS INTEGER
    DIM REPLACEANCHOR AS INTEGER
    DIM ORIGINALTEXT() AS STRING
    DIM ORIGINALMATCHES() AS MULTISELECTIONTYPE
    DIM ORIGINALRANGELEFTS() AS INTEGER
    DIM ORIGINALRANGERIGHTS() AS INTEGER
    DIM ORIGINALFILECHANGED AS BOOLEAN
    DIM REPLACEHISTORYSTARTED AS BOOLEAN
    DIM LASTCAPSLOCKSTATE AS BOOLEAN = LOCKKEYACTIVE(VK_CAPITAL)
    DIM FINDLASTCLICKX AS INTEGER = -1
    DIM FINDLASTCLICKY AS INTEGER = -1
    DIM FINDLASTCLICKTIME AS DWORD
    DIM FINDMOUSELEFTWASDOWN AS BOOLEAN = (MOUSELEFT <> 0)
    IF REPLACEMODE THEN
        BEGINBUFFEREDIT(0, UBOUND(BUFFERTEXT) + 1, UBOUND(BUFFERTEXT) + 1)
        EDITBEFORECURSORROW  = RANGECURSORROW
        EDITBEFORECURSORCOL  = RANGECURSORCOL
        EDITBEFORETARGETCOL  = RANGETARGETCOL
        EDITBEFOREBUFFERTOP  = RANGEBUFFERTOP
        EDITBEFOREBUFFERLEFT = RANGEBUFFERLEFT
        EDITBEFORESELECTING  = RANGESELECTING
        EDITBEFORESELECTMODE = RANGESELECTMODE
        EDITBEFORESELECTLINE = RANGESELECTLINE
        EDITBEFOREANCHORROW  = RANGEANCHORROW
        EDITBEFOREANCHORCOL  = RANGEANCHORCOL
        REPLACEHISTORYSTARTED = TRUE
        REPLACETEXT = SEARCHTEXT
        REPLACECURSOR = LEN(REPLACETEXT)
        REPLACEANCHOR = REPLACECURSOR
        UPDATEMULTISELECTIONS(SEARCHTEXT, ANCHORROW, ANCHORCOL, SHOWREPLACEFIELDS)
        CAPTUREFINDSOURCETEXT(ORIGINALTEXT(), ORIGINALFILECHANGED)
        CAPTUREFINDMATCHES(ORIGINALMATCHES())
        CAPTUREFINDRANGE(ORIGINALRANGELEFTS(), ORIGINALRANGERIGHTS())
        DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCR)
            SLEEP 1
        LOOP
    ELSE
        IF REQUESTEDREPLACE THEN
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCR)
                SLEEP 1
            LOOP
        ELSE
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCF)
                SLEEP 1
            LOOP
        END IF
    END IF
    DO
        IF REDRAWFIND THEN
            IF REDRAWFINDGUTTER THEN DRAWGUTTER()
            DRAWEDITOR()
            DRAWFINDPROMPT(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR, _
                           REPLACETEXT, REPLACECURSOR, REPLACEANCHOR, _
                           SHOWREPLACEFIELDS, REPLACEMODE)
            REDRAWFIND = FALSE
            REDRAWFINDGUTTER = FALSE
        END IF
        POLLMOUSE()
        FINDKEY = INKEY
        DIM REPLACEMENTCHANGED AS BOOLEAN
        DIM SEARCHCHANGED AS BOOLEAN
        DIM FINDWORDDOUBLECLICKED AS BOOLEAN
        DIM FINDWORDROW AS INTEGER
        DIM FINDWORDCOL AS INTEGER
        DIM FINDMOUSELEFTPRESSED AS BOOLEAN = (MOUSELEFT <> 0) AND _
                                               NOT FINDMOUSELEFTWASDOWN
        FINDMOUSELEFTWASDOWN = (MOUSELEFT <> 0)
        IF NOT REPLACEMODE AND FINDMOUSELEFTPRESSED AND _
           MOUSEY >= 1 AND MOUSEY <= VISIBLEROWS AND _
           MOUSEX >= GUTTERCOLS - 1 AND MOUSEX < SCREENCOLS - 1 THEN
            DIM CLICKNOW AS DWORD = GETTICKCOUNT()
            IF MOUSEX = FINDLASTCLICKX AND MOUSEY = FINDLASTCLICKY AND _
               CLICKNOW - FINDLASTCLICKTIME <= GETDOUBLECLICKTIME() THEN
                FINDWORDDOUBLECLICKED = TRUE
                FINDWORDROW = BUFFERTOP + MOUSEY - 1
                IF FINDWORDROW > UBOUND(BUFFERTEXT) THEN FINDWORDROW = UBOUND(BUFFERTEXT)
                FINDWORDCOL = BUFFERLEFT + MOUSEX - (GUTTERCOLS - 1)
                IF FINDWORDCOL < 0 THEN FINDWORDCOL = 0
            END IF
            FINDLASTCLICKX = MOUSEX
            FINDLASTCLICKY = MOUSEY
            FINDLASTCLICKTIME = CLICKNOW
        END IF
        DIM ENTERREPLACE AS BOOLEAN
        DIM ENTERFIND AS BOOLEAN
        DIM TOGGLEREPLACEMETHOD AS BOOLEAN
        DIM TOGGLEFINDMETHOD AS BOOLEAN
        DIM TOGGLECASESENSITIVITY AS BOOLEAN
        DIM TOGGLEMODE AS BOOLEAN
        DIM NEXTMATCH AS BOOLEAN
        DIM PREVIOUSMATCH AS BOOLEAN
        DIM CAPSLOCKCHANGED AS BOOLEAN
        DIM CANCELREPLACE AS BOOLEAN
        DIM CTRLDN  AS BOOLEAN = (MULTIKEY(SCCONTROL) <> 0)
        DIM SHIFTDN AS BOOLEAN = (MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0)
        DIM ALTDN   AS BOOLEAN = (MULTIKEY(SCALT) <> 0)
        DIM CDN     AS BOOLEAN = (MULTIKEY(SCC) <> 0)
        DIM FDN     AS BOOLEAN = (MULTIKEY(SCF) <> 0)
        DIM RDN     AS BOOLEAN = (MULTIKEY(SCR) <> 0)
        DIM VDN     AS BOOLEAN = (MULTIKEY(SCV) <> 0)
        DIM XDN     AS BOOLEAN = (MULTIKEY(SCX) <> 0)
        DIM HASMATCHES AS BOOLEAN = (MULTISELECTIONCOUNT > 0)
        DIM CURRENTCAPSLOCKSTATE AS BOOLEAN = LOCKKEYACTIVE(VK_CAPITAL)
        CAPSLOCKCHANGED = (CURRENTCAPSLOCKSTATE <> LASTCAPSLOCKSTATE)
        IF CAPSLOCKCHANGED THEN LASTCAPSLOCKSTATE = CURRENTCAPSLOCKSTATE
        ENTERREPLACE     = NOT REPLACEMODE AND     CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND RDN
        ENTERFIND        = SHOWREPLACEFIELDS AND   CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND FDN
        TOGGLEREPLACEMETHOD = SHOWREPLACEFIELDS AND _
                                               NOT CTRLDN AND NOT SHIFTDN AND     ALTDN AND RDN
        TOGGLEFINDMETHOD =                     NOT CTRLDN AND NOT SHIFTDN AND     ALTDN AND FDN
        TOGGLECASESENSITIVITY =                NOT CTRLDN AND NOT SHIFTDN AND     ALTDN AND CDN
        TOGGLEMODE       = SHOWREPLACEFIELDS AND (MULTIKEY(SCTAB) <> 0)
        NEXTMATCH        = CTRLDN AND NOT ALTDN AND NOT SHIFTDN AND _
                           ((NOT REPLACEMODE AND FDN) OR (REPLACEMODE AND RDN))
        PREVIOUSMATCH    = CTRLDN AND NOT ALTDN AND SHIFTDN AND _
                           ((NOT REPLACEMODE AND FDN) OR (REPLACEMODE AND RDN))
        IF REPLACEMODE THEN
            IF LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASESCAPE THEN CANCELREPLACE = TRUE
        END IF
        DIM CONTROLSCROLLUP AS BOOLEAN
        DIM CONTROLSCROLLDOWN AS BOOLEAN
        DIM CONTROLSCROLLLEFT AS BOOLEAN
        DIM CONTROLSCROLLRIGHT AS BOOLEAN
        DIM CONTROLFIRSTMATCH AS BOOLEAN
        DIM CONTROLLASTMATCH AS BOOLEAN
        CONTROLSCROLLUP = MULTIKEY(SCCONTROL) AND MULTIKEY(SCUP)
        CONTROLSCROLLDOWN = MULTIKEY(SCCONTROL) AND MULTIKEY(SCDOWN)
        CONTROLSCROLLLEFT = MULTIKEY(SCCONTROL) AND MULTIKEY(SCLEFT)
        CONTROLSCROLLRIGHT = MULTIKEY(SCCONTROL) AND MULTIKEY(SCRIGHT)
        CONTROLFIRSTMATCH = MULTIKEY(SCCONTROL) AND MULTIKEY(SCHOME)
        CONTROLLASTMATCH = MULTIKEY(SCCONTROL) AND MULTIKEY(SCEND)
        IF FINDWORDDOUBLECLICKED THEN
            DIM WORDTEXT AS STRING = BUFFERTEXT(FINDWORDROW)
            IF FINDRANGEACTIVE THEN
                FINDRANGEACTIVE = FALSE
                REPLACEMETHOD = SAVEDREPLACEMETHOD
            END IF
            CLEARSELECTION()
            IF LEN(WORDTEXT) > 0 THEN
                IF FINDWORDCOL >= LEN(WORDTEXT) THEN FINDWORDCOL = LEN(WORDTEXT) - 1
                DIM WORDLEFT AS INTEGER
                DIM WORDRIGHT AS INTEGER
                WORDSPANAT(WORDTEXT, FINDWORDCOL, WORDLEFT, WORDRIGHT)
                SELECTMODE = "LIN"
                SELECTLINE = FALSE
                SELECTING = TRUE
                SELANCHORROW = FINDWORDROW
                SELANCHORCOL = WORDLEFT
                BUFFERROW = FINDWORDROW
                BUFFERCOL = WORDRIGHT
                TARGETCOL = BUFFERCOL
                UPDATESELECTION()
                SEARCHTEXT = MID(WORDTEXT, WORDLEFT + 1, WORDRIGHT - WORDLEFT)
                SEARCHCURSOR = LEN(SEARCHTEXT)
                SEARCHANCHOR = SEARCHCURSOR
                SEARCHCHANGED = TRUE
                REFRESHFINDMATCHES(SEARCHTEXT, FINDWORDROW, WORDLEFT, _
                                   SHOWREPLACEFIELDS, REDRAWFIND, REDRAWFINDGUTTER)
            ELSE
                SEARCHTEXT = ""
                SEARCHCURSOR = 0
                SEARCHANCHOR = 0
                SEARCHCHANGED = TRUE
                REFRESHFINDMATCHES(SEARCHTEXT, FINDWORDROW, 0, SHOWREPLACEFIELDS, _
                                   REDRAWFIND, REDRAWFINDGUTTER)
            END IF
        ELSEIF CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND CDN THEN
            IF REPLACEMODE THEN
                COPYINPUTSELECTION(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR)
            ELSE
                COPYINPUTSELECTION(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR)
            END IF
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCC)
                SLEEP 1
            LOOP
        ELSEIF CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND XDN THEN
            IF REPLACEMODE THEN
                IF CUTINPUTSELECTION(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR) THEN _
                    REPLACEMENTCHANGED = TRUE
            ELSEIF CUTINPUTSELECTION(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR) THEN
                SEARCHCHANGED = TRUE
                REFRESHFINDMATCHES(SEARCHTEXT, BUFFERROW, BUFFERCOL, SHOWREPLACEFIELDS, _
                                   REDRAWFIND, REDRAWFINDGUTTER)
            END IF
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCX)
                SLEEP 1
            LOOP
        ELSEIF CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND VDN THEN
            IF REPLACEMODE THEN
                IF PASTESINGLELINEINPUT(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR) THEN _
                    REPLACEMENTCHANGED = TRUE
            ELSEIF PASTESINGLELINEINPUT(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR) THEN
                SEARCHCHANGED = TRUE
                REFRESHFINDMATCHES(SEARCHTEXT, BUFFERROW, BUFFERCOL, SHOWREPLACEFIELDS, _
                                   REDRAWFIND, REDRAWFINDGUTTER)
            END IF
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCV)
                SLEEP 1
            LOOP
        ELSEIF ENTERFIND OR (TOGGLEMODE AND REPLACEMODE) THEN
            DIM FINDANCHORROW AS INTEGER = BUFFERROW
            DIM FINDANCHORCOL AS INTEGER = BUFFERCOL
            IF ACTIVEMULTISELECTION >= 0 AND _
                ACTIVEMULTISELECTION < MULTISELECTIONCOUNT THEN
                IF REPLACEMODE THEN
                    FINDANCHORROW = ORIGINALMATCHES(ACTIVEMULTISELECTION).BUFFERROW
                    FINDANCHORCOL = ORIGINALMATCHES(ACTIVEMULTISELECTION).LEFTCOL
                ELSE
                    FINDANCHORROW = MULTISELECTIONS(ACTIVEMULTISELECTION).BUFFERROW
                    FINDANCHORCOL = MULTISELECTIONS(ACTIVEMULTISELECTION).LEFTCOL
                END IF
            END IF
            IF REPLACEHISTORYSTARTED THEN
                RESTOREFINDSOURCE(ORIGINALTEXT(), ORIGINALRANGELEFTS(), _
                                  ORIGINALRANGERIGHTS())
                FILECHANGED = ORIGINALFILECHANGED
            END IF
            REPLACEMODE = FALSE
            SEARCHANCHOR = SEARCHCURSOR
            IF ENTERFIND THEN
                SHOWREPLACEFIELDS = FALSE
                FINDREPLACEWORKFLOW = FALSE
            END IF
            UPDATEMULTISELECTIONS(SEARCHTEXT, FINDANCHORROW, FINDANCHORCOL, SHOWREPLACEFIELDS)
            REDRAWFIND = TRUE
            REDRAWFINDGUTTER = TRUE
            IF TOGGLEMODE THEN
                DO WHILE MULTIKEY(SCTAB)
                    SLEEP 1
                LOOP
            ELSE
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCF)
                    SLEEP 1
                LOOP
            END IF
        ELSEIF CANCELREPLACE THEN
            RESTOREFINDSOURCE(ORIGINALTEXT(), ORIGINALRANGELEFTS(), _
                              ORIGINALRANGERIGHTS())
            FILECHANGED = ORIGINALFILECHANGED
            FINISHED = TRUE
        ELSEIF TOGGLECASESENSITIVITY THEN
            FINDCASESENSITIVE = NOT FINDCASESENSITIVE
            IF REPLACEMODE THEN
                DIM CASEANCHORROW AS INTEGER = BUFFERROW
                DIM CASEANCHORCOL AS INTEGER = BUFFERCOL
                IF ACTIVEMULTISELECTION >= 0 AND _
                    ACTIVEMULTISELECTION < MULTISELECTIONCOUNT THEN
                    CASEANCHORROW = ORIGINALMATCHES(ACTIVEMULTISELECTION).BUFFERROW
                    CASEANCHORCOL = ORIGINALMATCHES(ACTIVEMULTISELECTION).LEFTCOL
                END IF
                RESTOREFINDSOURCE(ORIGINALTEXT(), ORIGINALRANGELEFTS(), _
                                  ORIGINALRANGERIGHTS())
                UPDATEMULTISELECTIONS(SEARCHTEXT, CASEANCHORROW, CASEANCHORCOL, SHOWREPLACEFIELDS)
                CAPTUREFINDMATCHES(ORIGINALMATCHES())
                REPLACEMENTCHANGED = TRUE
            ELSE
                UPDATEMULTISELECTIONS(SEARCHTEXT, BUFFERROW, BUFFERCOL, SHOWREPLACEFIELDS)
            END IF
            REDRAWFIND = TRUE
            REDRAWFINDGUTTER = TRUE
            DO WHILE MULTIKEY(SCALT) AND MULTIKEY(SCC)
                SLEEP 1
            LOOP
        ELSEIF TOGGLEFINDMETHOD THEN
            FINDMETHOD = IIF(FINDMETHOD = "PRT", "WRD", "PRT")
            IF REPLACEMODE THEN
                DIM FILTERANCHORROW AS INTEGER = BUFFERROW
                DIM FILTERANCHORCOL AS INTEGER = BUFFERCOL
                IF ACTIVEMULTISELECTION >= 0 AND _
                    ACTIVEMULTISELECTION < MULTISELECTIONCOUNT THEN
                    FILTERANCHORROW = ORIGINALMATCHES(ACTIVEMULTISELECTION).BUFFERROW
                    FILTERANCHORCOL = ORIGINALMATCHES(ACTIVEMULTISELECTION).LEFTCOL
                END IF
                RESTOREFINDSOURCE(ORIGINALTEXT(), ORIGINALRANGELEFTS(), _
                                  ORIGINALRANGERIGHTS())
                UPDATEMULTISELECTIONS(SEARCHTEXT, FILTERANCHORROW, _
                                      FILTERANCHORCOL, SHOWREPLACEFIELDS)
                CAPTUREFINDMATCHES(ORIGINALMATCHES())
                REPLACEMENTCHANGED = TRUE
            ELSE
                UPDATEMULTISELECTIONS(SEARCHTEXT, BUFFERROW, BUFFERCOL, SHOWREPLACEFIELDS)
            END IF
            REDRAWFIND = TRUE
            REDRAWFINDGUTTER = TRUE
            DO WHILE MULTIKEY(SCALT) AND MULTIKEY(SCF)
                SLEEP 1
            LOOP
        ELSEIF TOGGLEREPLACEMETHOD AND NOT REPLACEMODE THEN
            IF FINDRANGEACTIVE THEN
                SELECT CASE REPLACEMETHOD
                    CASE "ONE": REPLACEMETHOD = "RNG"
                    CASE "RNG": REPLACEMETHOD = "ALL"
                    CASE ELSE : REPLACEMETHOD = "ONE"
                END SELECT
            ELSE
                REPLACEMETHOD = IIF(REPLACEMETHOD = "ALL", "ONE", "ALL")
            END IF
            REDRAWFIND = TRUE
            DO WHILE MULTIKEY(SCALT) AND MULTIKEY(SCR)
                SLEEP 1
            LOOP
        ELSEIF TOGGLEREPLACEMETHOD THEN
            DIM SCOPEANCHORROW AS INTEGER = BUFFERROW
            DIM SCOPEANCHORCOL AS INTEGER = BUFFERCOL
            IF ACTIVEMULTISELECTION >= 0 AND _
                ACTIVEMULTISELECTION < MULTISELECTIONCOUNT THEN
                SCOPEANCHORROW = ORIGINALMATCHES(ACTIVEMULTISELECTION).BUFFERROW
                SCOPEANCHORCOL = ORIGINALMATCHES(ACTIVEMULTISELECTION).LEFTCOL
            END IF
            RESTOREFINDSOURCE(ORIGINALTEXT(), ORIGINALRANGELEFTS(), _
                              ORIGINALRANGERIGHTS())
            IF FINDRANGEACTIVE THEN
                SELECT CASE REPLACEMETHOD
                    CASE "ONE": REPLACEMETHOD = "RNG"
                    CASE "RNG": REPLACEMETHOD = "ALL"
                    CASE ELSE : REPLACEMETHOD = "ONE"
                END SELECT
            ELSE
                REPLACEMETHOD = IIF(REPLACEMETHOD = "ALL", "ONE", "ALL")
            END IF
            FILECHANGED = ORIGINALFILECHANGED
            UPDATEMULTISELECTIONS(SEARCHTEXT, SCOPEANCHORROW, SCOPEANCHORCOL, SHOWREPLACEFIELDS)
            CAPTUREFINDMATCHES(ORIGINALMATCHES())
            REPLACEMENTCHANGED = TRUE
            REDRAWFIND = TRUE
            REDRAWFINDGUTTER = TRUE
            DO WHILE MULTIKEY(SCALT) AND MULTIKEY(SCR)
                SLEEP 1
            LOOP
        ELSEIF (ENTERREPLACE OR (TOGGLEMODE AND NOT REPLACEMODE)) AND _
            LEN(SEARCHTEXT) = 0 THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            IF TOGGLEMODE THEN
                DO WHILE MULTIKEY(SCTAB)
                    SLEEP 1
                LOOP
            ELSE
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCR)
                    SLEEP 1
                LOOP
            END IF
        ELSEIF ENTERREPLACE OR (TOGGLEMODE AND NOT REPLACEMODE) THEN
            DIM REPLACEANCHORROW AS INTEGER = BUFFERROW
            DIM REPLACEANCHORCOL AS INTEGER = BUFFERCOL
            IF ACTIVEMULTISELECTION >= 0 AND _
                ACTIVEMULTISELECTION < MULTISELECTIONCOUNT THEN
                REPLACEANCHORROW = MULTISELECTIONS(ACTIVEMULTISELECTION).BUFFERROW
                REPLACEANCHORCOL = MULTISELECTIONS(ACTIVEMULTISELECTION).LEFTCOL
            END IF
            IF ENTERREPLACE AND NOT SHOWREPLACEFIELDS THEN
                REPLACETEXT = SEARCHTEXT
                REPLACECURSOR = SEARCHCURSOR
                REPLACEANCHOR = REPLACECURSOR
            END IF
            SHOWREPLACEFIELDS = TRUE
            FINDREPLACEWORKFLOW = TRUE
            REPLACEMODE = TRUE
            REPLACEANCHOR = REPLACECURSOR
            UPDATEMULTISELECTIONS(SEARCHTEXT, REPLACEANCHORROW, _
                                  REPLACEANCHORCOL, SHOWREPLACEFIELDS)
            IF NOT REPLACEHISTORYSTARTED THEN
                BEGINBUFFEREDIT(0, UBOUND(BUFFERTEXT) + 1, UBOUND(BUFFERTEXT) + 1)
                EDITBEFORECURSORROW  = RANGECURSORROW
                EDITBEFORECURSORCOL  = RANGECURSORCOL
                EDITBEFORETARGETCOL  = RANGETARGETCOL
                EDITBEFOREBUFFERTOP  = RANGEBUFFERTOP
                EDITBEFOREBUFFERLEFT = RANGEBUFFERLEFT
                EDITBEFORESELECTING  = RANGESELECTING
                EDITBEFORESELECTMODE = RANGESELECTMODE
                EDITBEFORESELECTLINE = RANGESELECTLINE
                EDITBEFOREANCHORROW  = RANGEANCHORROW
                EDITBEFOREANCHORCOL  = RANGEANCHORCOL
                REPLACEHISTORYSTARTED = TRUE
                CAPTUREFINDSOURCETEXT(ORIGINALTEXT(), ORIGINALFILECHANGED)
            END IF
            CAPTUREFINDMATCHES(ORIGINALMATCHES())
            CAPTUREFINDRANGE(ORIGINALRANGELEFTS(), ORIGINALRANGERIGHTS())
            REPLACEMENTCHANGED = TRUE
            REDRAWFIND = TRUE
            IF TOGGLEMODE THEN
                DO WHILE MULTIKEY(SCTAB)
                    SLEEP 1
                LOOP
            ELSE
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCR)
                    SLEEP 1
                LOOP
            END IF
        ELSEIF NEXTMATCH THEN
            DIM NEXTMATCHINDEX AS INTEGER = ACTIVEMULTISELECTION + 1
            DO WHILE NEXTMATCHINDEX < MULTISELECTIONCOUNT AND _
                NOT MATCHISNAVIGABLE(NEXTMATCHINDEX)
                NEXTMATCHINDEX += 1
            LOOP
            IF NEXTMATCHINDEX < MULTISELECTIONCOUNT THEN
                ACTIVATEFINDMATCH(NEXTMATCHINDEX, REPLACEMODE, _
                                  REPLACEMENTCHANGED, REDRAWFIND)
                REDRAWFINDGUTTER = TRUE
            END IF
            IF REPLACEMODE THEN
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCR)
                    SLEEP 1
                LOOP
            ELSE
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCF)
                    SLEEP 1
                LOOP
            END IF
        ELSEIF PREVIOUSMATCH THEN
            DIM PREVIOUSMATCHINDEX AS INTEGER = ACTIVEMULTISELECTION - 1
            DO WHILE PREVIOUSMATCHINDEX >= 0 AND _
                NOT MATCHISNAVIGABLE(PREVIOUSMATCHINDEX)
                PREVIOUSMATCHINDEX -= 1
            LOOP
            IF PREVIOUSMATCHINDEX >= 0 THEN
                ACTIVATEFINDMATCH(PREVIOUSMATCHINDEX, REPLACEMODE, _
                                  REPLACEMENTCHANGED, REDRAWFIND)
                REDRAWFINDGUTTER = TRUE
            END IF
            IF REPLACEMODE THEN
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCR)
                    SLEEP 1
                LOOP
            ELSE
                DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCF)
                    SLEEP 1
                LOOP
            END IF
        ELSEIF CONTROLFIRSTMATCH THEN
            DIM FIRSTMATCHINDEX AS INTEGER
            DO WHILE FIRSTMATCHINDEX < MULTISELECTIONCOUNT AND _
                NOT MATCHISNAVIGABLE(FIRSTMATCHINDEX)
                FIRSTMATCHINDEX += 1
            LOOP
            IF FIRSTMATCHINDEX < MULTISELECTIONCOUNT THEN
                ACTIVATEFINDMATCH(FIRSTMATCHINDEX, REPLACEMODE, _
                                  REPLACEMENTCHANGED, REDRAWFIND)
                REDRAWFINDGUTTER = TRUE
            END IF
            SLEEP 150
        ELSEIF CONTROLLASTMATCH THEN
            DIM LASTMATCHINDEX AS INTEGER = MULTISELECTIONCOUNT - 1
            DO WHILE LASTMATCHINDEX >= 0 AND _
                NOT MATCHISNAVIGABLE(LASTMATCHINDEX)
                LASTMATCHINDEX -= 1
            LOOP
            IF LASTMATCHINDEX >= 0 THEN
                ACTIVATEFINDMATCH(LASTMATCHINDEX, REPLACEMODE, _
                                  REPLACEMENTCHANGED, REDRAWFIND)
                REDRAWFINDGUTTER = TRUE
            END IF
            SLEEP 150
        ELSEIF CONTROLSCROLLUP THEN
            IF BUFFERTOP > 0 THEN
                BUFFERTOP -= 1
                REDRAWFIND = TRUE
                REDRAWFINDGUTTER = TRUE
            END IF
            SLEEP 20
        ELSEIF CONTROLSCROLLDOWN THEN
            DIM BOTTOMSCROLLROW AS INTEGER = MAXIMUMBUFFERTOP()
            IF BUFFERTOP < BOTTOMSCROLLROW THEN
                BUFFERTOP += 1
                REDRAWFIND = TRUE
                REDRAWFINDGUTTER = TRUE
            END IF
            SLEEP 20
        ELSEIF CONTROLSCROLLLEFT THEN
            IF BUFFERLEFT > 0 THEN
                BUFFERLEFT -= 1
                REDRAWFIND = TRUE
            END IF
            SLEEP 20
        ELSEIF CONTROLSCROLLRIGHT THEN
            DIM RIGHTSCROLLCOL AS INTEGER
            FOR ROW AS INTEGER = BUFFERTOP TO BUFFERTOP + VISIBLEROWS - 1
                IF ROW > UBOUND(BUFFERTEXT) THEN EXIT FOR
                DIM ROWRIGHTSCROLLCOL AS INTEGER = LEN(BUFFERTEXT(ROW)) - 1
                IF ROWRIGHTSCROLLCOL > RIGHTSCROLLCOL THEN _
                    RIGHTSCROLLCOL = ROWRIGHTSCROLLCOL
            NEXT ROW
            IF BUFFERLEFT < RIGHTSCROLLCOL THEN
                BUFFERLEFT += 1
                REDRAWFIND = TRUE
            END IF
            SLEEP 20
        ELSEIF LEN(FINDKEY) = 0 THEN
            SLEEP 1
        ELSEIF REPLACEMODE AND LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASENTER THEN
            FINISHED = TRUE
        ELSEIF LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASESCAPE THEN
            FINISHED = TRUE
        ELSEIF LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASBACKSPACE THEN
            IF REPLACEMODE THEN
                IF DELETEINPUTSELECTION(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR) THEN
                    REPLACEMENTCHANGED = TRUE
                ELSEIF REPLACECURSOR > 0 THEN
                    REPLACETEXT = LEFT(REPLACETEXT, REPLACECURSOR - 1) & _
                                  MID(REPLACETEXT, REPLACECURSOR + 1)
                    REPLACECURSOR -= 1
                    REPLACEANCHOR = REPLACECURSOR
                    REPLACEMENTCHANGED = TRUE
                END IF
            ELSE
                IF DELETEINPUTSELECTION(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR) THEN
                    SEARCHCHANGED = TRUE
                ELSEIF SEARCHCURSOR > 0 THEN
                    SEARCHTEXT = LEFT(SEARCHTEXT, SEARCHCURSOR - 1) & _
                                 MID(SEARCHTEXT, SEARCHCURSOR + 1)
                    SEARCHCURSOR -= 1
                    SEARCHANCHOR = SEARCHCURSOR
                    SEARCHCHANGED = TRUE
                END IF
                IF SEARCHCHANGED THEN
                    DIM ANCHORROW AS INTEGER = BUFFERROW
                    DIM ANCHORCOL AS INTEGER = BUFFERCOL
                    REFRESHFINDMATCHES(SEARCHTEXT, ANCHORROW, ANCHORCOL, SHOWREPLACEFIELDS, _
                                       REDRAWFIND, REDRAWFINDGUTTER)
                END IF
            END IF
        ELSEIF LEN(FINDKEY) = 2 THEN
            DIM OLDBUFFERTOP AS INTEGER = BUFFERTOP
            DIM PAGESELECTION AS INTEGER = -1
            SELECT CASE ASC(RIGHT(FINDKEY, 1))
                CASE SCINSERT
                    INSERTMODE = NOT INSERTMODE
                    SETCURSORSHAPE(1)
                    REDRAWFIND = TRUE
                CASE SCUP
                    IF ACTIVEMULTISELECTION > 0 THEN
                        ACTIVATEFINDMATCH(ACTIVEMULTISELECTION - 1, REPLACEMODE, _
                                          REPLACEMENTCHANGED, REDRAWFIND)
                    END IF
                CASE SCDOWN
                    IF ACTIVEMULTISELECTION < MULTISELECTIONCOUNT - 1 THEN
                        ACTIVATEFINDMATCH(ACTIVEMULTISELECTION + 1, REPLACEMODE, _
                                          REPLACEMENTCHANGED, REDRAWFIND)
                    END IF
                CASE SCLEFT
                    IF REPLACEMODE THEN
                        IF NOT SHIFTDN AND REPLACECURSOR <> REPLACEANCHOR THEN
                            REPLACECURSOR = IIF(REPLACECURSOR < REPLACEANCHOR, _
                                                REPLACECURSOR, REPLACEANCHOR)
                        ELSEIF REPLACECURSOR > 0 THEN
                            REPLACECURSOR -= 1
                        END IF
                        IF NOT SHIFTDN THEN REPLACEANCHOR = REPLACECURSOR
                    ELSE
                        IF NOT SHIFTDN AND SEARCHCURSOR <> SEARCHANCHOR THEN
                            SEARCHCURSOR = IIF(SEARCHCURSOR < SEARCHANCHOR, _
                                               SEARCHCURSOR, SEARCHANCHOR)
                        ELSEIF SEARCHCURSOR > 0 THEN
                            SEARCHCURSOR -= 1
                        END IF
                        IF NOT SHIFTDN THEN SEARCHANCHOR = SEARCHCURSOR
                    END IF
                    REDRAWFIND = TRUE
                CASE SCRIGHT
                    IF REPLACEMODE THEN
                        IF NOT SHIFTDN AND REPLACECURSOR <> REPLACEANCHOR THEN
                            REPLACECURSOR = IIF(REPLACECURSOR > REPLACEANCHOR, _
                                                REPLACECURSOR, REPLACEANCHOR)
                        ELSEIF REPLACECURSOR < LEN(REPLACETEXT) THEN
                            REPLACECURSOR += 1
                        END IF
                        IF NOT SHIFTDN THEN REPLACEANCHOR = REPLACECURSOR
                    ELSE
                        IF NOT SHIFTDN AND SEARCHCURSOR <> SEARCHANCHOR THEN
                            SEARCHCURSOR = IIF(SEARCHCURSOR > SEARCHANCHOR, _
                                               SEARCHCURSOR, SEARCHANCHOR)
                        ELSEIF SEARCHCURSOR < LEN(SEARCHTEXT) THEN
                            SEARCHCURSOR += 1
                        END IF
                        IF NOT SHIFTDN THEN SEARCHANCHOR = SEARCHCURSOR
                    END IF
                    REDRAWFIND = TRUE
                CASE SCHOME
                    IF REPLACEMODE THEN
                        REPLACECURSOR = 0
                        IF NOT SHIFTDN THEN REPLACEANCHOR = REPLACECURSOR
                    ELSE
                        SEARCHCURSOR = 0
                        IF NOT SHIFTDN THEN SEARCHANCHOR = SEARCHCURSOR
                    END IF
                    REDRAWFIND = TRUE
                CASE SCEND
                    IF REPLACEMODE THEN
                        REPLACECURSOR = LEN(REPLACETEXT)
                        IF NOT SHIFTDN THEN REPLACEANCHOR = REPLACECURSOR
                    ELSE
                        SEARCHCURSOR = LEN(SEARCHTEXT)
                        IF NOT SHIFTDN THEN SEARCHANCHOR = SEARCHCURSOR
                    END IF
                    REDRAWFIND = TRUE
                CASE SCDELETE
                    IF REPLACEMODE THEN
                        IF DELETEINPUTSELECTION(REPLACETEXT, REPLACECURSOR, _
                                                REPLACEANCHOR) THEN
                            REPLACEMENTCHANGED = TRUE
                        ELSEIF REPLACECURSOR < LEN(REPLACETEXT) THEN
                            REPLACETEXT = LEFT(REPLACETEXT, REPLACECURSOR) & _
                                          MID(REPLACETEXT, REPLACECURSOR + 2)
                            REPLACEMENTCHANGED = TRUE
                        END IF
                    ELSE
                        IF DELETEINPUTSELECTION(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR) THEN
                            SEARCHCHANGED = TRUE
                        ELSEIF SEARCHCURSOR < LEN(SEARCHTEXT) THEN
                            SEARCHTEXT = LEFT(SEARCHTEXT, SEARCHCURSOR) & _
                                         MID(SEARCHTEXT, SEARCHCURSOR + 2)
                            SEARCHCHANGED = TRUE
                        END IF
                        IF SEARCHCHANGED THEN
                            DIM ANCHORROW AS INTEGER = BUFFERROW
                            DIM ANCHORCOL AS INTEGER = BUFFERCOL
                            REFRESHFINDMATCHES(SEARCHTEXT, ANCHORROW, ANCHORCOL, _
                                               SHOWREPLACEFIELDS, REDRAWFIND, _
                                               REDRAWFINDGUTTER)
                        END IF
                    END IF
                CASE SCPAGEUP
                    IF MULTISELECTIONCOUNT > 0 THEN
                        FOR MATCHINDEX AS INTEGER = MULTISELECTIONCOUNT - 1 TO 0 STEP -1
                            IF MULTISELECTIONS(MATCHINDEX).BUFFERROW < BUFFERTOP THEN
                                PAGESELECTION = MATCHINDEX
                                EXIT FOR
                            END IF
                        NEXT MATCHINDEX
                    END IF
                    IF PAGESELECTION >= 0 THEN
                        ACTIVATEFINDMATCH(PAGESELECTION, REPLACEMODE, _
                                          REPLACEMENTCHANGED, REDRAWFIND)
                    END IF
                CASE SCPAGEDOWN
                    FOR MATCHINDEX AS INTEGER = 0 TO MULTISELECTIONCOUNT - 1
                        IF MULTISELECTIONS(MATCHINDEX).BUFFERROW >= BUFFERTOP + VISIBLEROWS THEN
                            PAGESELECTION = MATCHINDEX
                            EXIT FOR
                        END IF
                    NEXT MATCHINDEX
                    IF PAGESELECTION >= 0 THEN
                        ACTIVATEFINDMATCH(PAGESELECTION, REPLACEMODE, _
                                          REPLACEMENTCHANGED, REDRAWFIND)
                    END IF
            END SELECT
            IF BUFFERTOP <> OLDBUFFERTOP THEN REDRAWFINDGUTTER = TRUE
        ELSEIF LEN(FINDKEY) = 1 ANDALSO ASC(FINDKEY) >= ASSPACE ANDALSO _
               ASC(FINDKEY) <> 127 THEN
            IF REPLACEMODE THEN
                DIM REPLACESELECTIONDELETED AS BOOLEAN = _
                    DELETEINPUTSELECTION(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR)
                IF REPLACECURSOR < LEN(REPLACETEXT) THEN
                    IF INSERTMODE OR REPLACESELECTIONDELETED THEN
                        REPLACETEXT = LEFT(REPLACETEXT, REPLACECURSOR) & FINDKEY & _
                                      MID(REPLACETEXT, REPLACECURSOR + 1)
                    ELSE
                        REPLACETEXT = LEFT(REPLACETEXT, REPLACECURSOR) & FINDKEY & _
                                      MID(REPLACETEXT, REPLACECURSOR + 2)
                    END IF
                ELSE
                    REPLACETEXT &= FINDKEY
                END IF
                REPLACECURSOR += 1
                REPLACEANCHOR = REPLACECURSOR
                REPLACEMENTCHANGED = TRUE
            ELSE
                DIM SEARCHSELECTIONDELETED AS BOOLEAN = _
                    DELETEINPUTSELECTION(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR)
                IF SEARCHCURSOR < LEN(SEARCHTEXT) THEN
                    IF INSERTMODE OR SEARCHSELECTIONDELETED THEN
                        SEARCHTEXT = LEFT(SEARCHTEXT, SEARCHCURSOR) & FINDKEY & _
                                     MID(SEARCHTEXT, SEARCHCURSOR + 1)
                    ELSE
                        SEARCHTEXT = LEFT(SEARCHTEXT, SEARCHCURSOR) & FINDKEY & _
                                     MID(SEARCHTEXT, SEARCHCURSOR + 2)
                    END IF
                ELSE
                    SEARCHTEXT &= FINDKEY
                END IF
                SEARCHCURSOR += 1
                SEARCHANCHOR = SEARCHCURSOR
                SEARCHCHANGED = TRUE
                DIM ANCHORROW AS INTEGER = BUFFERROW
                DIM ANCHORCOL AS INTEGER = BUFFERCOL
                REFRESHFINDMATCHES(SEARCHTEXT, ANCHORROW, ANCHORCOL, SHOWREPLACEFIELDS, _
                                   REDRAWFIND, REDRAWFINDGUTTER)
            END IF
        END IF
        IF SEARCHCHANGED AND SHOWREPLACEFIELDS AND NOT REPLACEMODE THEN
            REPLACETEXT = SEARCHTEXT
            REPLACECURSOR = SEARCHCURSOR
            REPLACEANCHOR = REPLACECURSOR
        END IF
        IF REPLACEMENTCHANGED THEN
            UPDATEFINDREPLACEMENTPREVIEW(ORIGINALTEXT(), ORIGINALMATCHES(), _
                                         ORIGINALRANGELEFTS(), ORIGINALRANGERIGHTS(), _
                                         ORIGINALFILECHANGED, SEARCHTEXT, REPLACETEXT, _
                                         REDRAWFIND, REDRAWFINDGUTTER)
        END IF
    LOOP UNTIL FINISHED
    FINALIZEFINDSESSION(REPLACEHISTORYSTARTED, RANGESELECTMODE, SAVEDREPLACEMETHOD)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 HANDLE PROMPT PATH COMPLETION
'--------------------------------------------------------------------------------------------------
SUB HANDLEPROMPTCOMPLETION(BYREF USERINPUT AS STRING, BYVAL PROMPTDISPLAY AS STRING, _
                           BYVAL INPUTWIDTH AS INTEGER, BYVAL ALLOWANYFILETYPE AS BOOLEAN, _
                           BYREF REDRAWPROMPT AS BOOLEAN, BYVAL COMPLETIONKEY AS STRING, _
                           BYREF INPUTCURSOR AS INTEGER, BYREF INPUTANCHOR AS INTEGER)
    DIM LASTSEPARATOR AS INTEGER = INSTRREV(USERINPUT, "\")
    DIM PATHPREFIX AS STRING = LEFT(USERINPUT, LASTSEPARATOR)
    DIM NAMEPATTERN AS STRING = MID(USERINPUT, LASTSEPARATOR + 1)
    DIM SEARCHDIRECTORY AS STRING = FILEPATH
    IF PATHPREFIX <> "" THEN
        DIM COMMITTEDFILEPATH AS STRING = FILEPATH
        SEARCHDIRECTORY = GETABSPATH(PATHPREFIX, TRUE)
        FILEPATH = COMMITTEDFILEPATH
        IF SEARCHDIRECTORY = "" THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            EXIT SUB
        END IF
    END IF
    IF RIGHT(SEARCHDIRECTORY, 1) <> "\" THEN SEARCHDIRECTORY &= "\"
    DIM SEARCHMASK AS STRING = SEARCHDIRECTORY & NAMEPATTERN & "*"
    DIM MATCHES() AS STRING
    REDIM MATCHES(0)
    DIM MATCHCOUNT AS INTEGER
    DIM SEARCHATTRIBUTES AS INTEGER = &H01 OR &H02 OR &H04 OR &H10 OR &H20
    DIM ENTRY AS STRING = DIR(SEARCHMASK, SEARCHATTRIBUTES)
    DO WHILE ENTRY <> ""
        IF ENTRY <> "." AND ENTRY <> ".." THEN
            DIM DISPLAYENTRY AS STRING = ENTRY
            DIM FULLENTRY AS STRING = SEARCHDIRECTORY & ENTRY
            DIM ENTRYATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(FULLENTRY))
            IF ENTRYATTRIBUTES <> &HFFFFFFFF AND _
                (ENTRYATTRIBUTES AND FILE_ATTRIBUTE_HIDDEN) = 0 AND _
                (ENTRYATTRIBUTES AND FILE_ATTRIBUTE_SYSTEM) = 0 THEN
                DIM INCLUDEENTRY AS BOOLEAN
                IF (ENTRYATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) <> 0 THEN
                    DISPLAYENTRY &= "\"
                    INCLUDEENTRY = TRUE
                ELSEIF ALLOWANYFILETYPE OR ISVALIDFILETYPE(ENTRY) THEN
                    INCLUDEENTRY = TRUE
                END IF
                IF INCLUDEENTRY THEN
                    IF MATCHCOUNT > 0 THEN REDIM PRESERVE MATCHES(MATCHCOUNT)
                    MATCHES(MATCHCOUNT) = DISPLAYENTRY
                    MATCHCOUNT += 1
                END IF
            END IF
        END IF
        ENTRY = DIR()
    LOOP
    FOR SORTINDEX AS INTEGER = 1 TO MATCHCOUNT - 1
        DIM SORTVALUE AS STRING = MATCHES(SORTINDEX)
        DIM INSERTINDEX AS INTEGER = SORTINDEX - 1
        DO WHILE INSERTINDEX >= 0
            IF UCASE(MATCHES(INSERTINDEX)) <= UCASE(SORTVALUE) THEN EXIT DO
            MATCHES(INSERTINDEX + 1) = MATCHES(INSERTINDEX)
            INSERTINDEX -= 1
        LOOP
        MATCHES(INSERTINDEX + 1) = SORTVALUE
    NEXT SORTINDEX
    IF MATCHCOUNT = 0 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    DIM COMPLETIONSCANCODE AS INTEGER = -1
    IF LEN(COMPLETIONKEY) = 2 THEN COMPLETIONSCANCODE = ASC(RIGHT(COMPLETIONKEY, 1))
    DIM COMPLETEINPUTKEY AS BOOLEAN = (COMPLETIONSCANCODE = SCRIGHT OR _
                                       COMPLETIONSCANCODE = SCUP OR _
                                       COMPLETIONSCANCODE = SCDOWN)
    IF LEN(COMPLETIONKEY) = 1 AND ASC(COMPLETIONKEY) = ASTAB THEN COMPLETEINPUTKEY = TRUE
    IF COMPLETEINPUTKEY THEN
        DIM EXACTMATCHCOUNT AS INTEGER
        DIM LONGERMATCHFOUND AS BOOLEAN
        FOR MATCHINDEX AS INTEGER = 0 TO MATCHCOUNT - 1
            IF UCASE(MATCHES(MATCHINDEX)) = UCASE(NAMEPATTERN) THEN EXACTMATCHCOUNT += 1
            IF LEN(MATCHES(MATCHINDEX)) > LEN(NAMEPATTERN) THEN LONGERMATCHFOUND = TRUE
        NEXT MATCHINDEX
        IF EXACTMATCHCOUNT = 1 AND NOT LONGERMATCHFOUND THEN EXIT SUB
    END IF
    DIM SCROLLBOXWIDTH AS INTEGER = 10
    FOR MATCHINDEX AS INTEGER = 0 TO MATCHCOUNT - 1
        IF LEN(MATCHES(MATCHINDEX)) + 2 > SCROLLBOXWIDTH THEN _
            SCROLLBOXWIDTH = LEN(MATCHES(MATCHINDEX)) + 2
    NEXT MATCHINDEX
    IF SCROLLBOXWIDTH > 48 THEN SCROLLBOXWIDTH = 48
    IF SCROLLBOXWIDTH > SCREENCOLS THEN SCROLLBOXWIDTH = SCREENCOLS
    DIM SCROLLBOXHEIGHT AS INTEGER = MATCHCOUNT
    IF SCROLLBOXHEIGHT > 6 THEN SCROLLBOXHEIGHT = 6
    DIM VISIBLEINPUT AS STRING = RIGHT(USERINPUT, INPUTWIDTH)
    DIM SCROLLBOXCOL AS INTEGER = LEN(PROMPTDISPLAY) + LEN(VISIBLEINPUT) + 2
    DIM SCROLLBOXROW AS INTEGER = SCREENROWS - SCROLLBOXHEIGHT
    DIM PATHSELECTION AS STRING
    DIM NEXTKEY AS STRING
    DIM INPUTBEFORESCROLLBOX AS STRING = USERINPUT
    DIM CURSORBEFORESCROLLBOX AS INTEGER = INPUTCURSOR
    DIM INITIALSELECTEDITEM AS INTEGER = LBOUND(MATCHES)
    IF COMPLETIONSCANCODE = SCUP THEN INITIALSELECTEDITEM = UBOUND(MATCHES)
    IF COMPLETIONSCANCODE = SCUP OR COMPLETIONSCANCODE = SCDOWN THEN
        USERINPUT = MATCHES(INITIALSELECTEDITEM)
        INPUTCURSOR = LEN(USERINPUT)
        INPUTANCHOR = INPUTCURSOR
    END IF
    SCROLLBOX(SCROLLBOXROW, SCROLLBOXCOL, SCROLLBOXWIDTH, SCROLLBOXHEIGHT, _
              MATCHES(), PATHSELECTION, NEXTKEY, USERINPUT, LASTSEPARATOR + 1, _
              INITIALSELECTEDITEM, LEN(PROMPTDISPLAY) + 2, INPUTWIDTH, TRUE)
    IF NEXTKEY = "REFILTER" THEN
        INPUTCURSOR = LEN(USERINPUT)
        INPUTANCHOR = INPUTCURSOR
        REDRAWPROMPT = TRUE
        HANDLEPROMPTCOMPLETION(USERINPUT, PROMPTDISPLAY, INPUTWIDTH, _
                               ALLOWANYFILETYPE, REDRAWPROMPT, "", _
                               INPUTCURSOR, INPUTANCHOR)
    ELSEIF LEN(NEXTKEY) = 2 AND ASC(RIGHT(NEXTKEY, 1)) = SCLEFT THEN
        IF LEN(USERINPUT) > 0 THEN USERINPUT = ""
        INPUTCURSOR = 0
        INPUTANCHOR = 0
        REDRAWPROMPT = TRUE
    ELSEIF PATHSELECTION <> "" THEN
        IF RIGHT(PATHSELECTION, 1) = "\" THEN
            IF GETABSPATH(SEARCHDIRECTORY & PATHSELECTION, TRUE) = "" THEN
                MESSAGEBEEP(MB_ICONEXCLAMATION)
            ELSE
                USERINPUT = NEXTKEY
            END IF
        ELSE
            IF GETABSPATH(SEARCHDIRECTORY, TRUE) = "" THEN
                MESSAGEBEEP(MB_ICONEXCLAMATION)
                EXIT SUB
            END IF
            USERINPUT = PATHSELECTION & NEXTKEY
        END IF
        INPUTCURSOR = LEN(USERINPUT)
        INPUTANCHOR = INPUTCURSOR
        REDRAWPROMPT = TRUE
    ELSE
        IF USERINPUT <> INPUTBEFORESCROLLBOX THEN INPUTCURSOR = CURSORBEFORESCROLLBOX
        IF INPUTCURSOR > LEN(USERINPUT) THEN INPUTCURSOR = LEN(USERINPUT)
        INPUTANCHOR = INPUTCURSOR
        REDRAWPROMPT = TRUE
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          BUILD PROMPT DISPLAY
'--------------------------------------------------------------------------------------------------
SUB BUILDPROMPTDISPLAY(BYVAL MESSAGE AS STRING, BYVAL FILEBROWSERMODE AS BOOLEAN, _
                       BYREF PROMPTDISPLAY AS STRING, BYREF PATHPROMPT AS STRING, _
                       BYREF DISPLAYPATH AS STRING, BYREF MESSAGEPROMPT AS STRING, _
                       BYREF INPUTFIELDWIDTH AS INTEGER, BYREF INPUTWIDTH AS INTEGER)
    IF FILEBROWSERMODE THEN
        PATHPROMPT = "  PATH: "
        DISPLAYPATH = UCASE(FILEPATH)
        IF RIGHT(DISPLAYPATH, 1) <> "\" THEN DISPLAYPATH &= "\"
        DISPLAYPATH = " " & DISPLAYPATH & " "
        MESSAGEPROMPT = " " & MESSAGE
        DIM PROMPTWIDTH AS INTEGER = SCREENCOLS - 5
        PATHPROMPT = LEFT(PATHPROMPT, PROMPTWIDTH)
        PROMPTWIDTH -= LEN(PATHPROMPT)
        DISPLAYPATH = LEFT(DISPLAYPATH, PROMPTWIDTH)
        PROMPTWIDTH -= LEN(DISPLAYPATH)
        MESSAGEPROMPT = LEFT(MESSAGEPROMPT, PROMPTWIDTH)
        PROMPTDISPLAY = PATHPROMPT & DISPLAYPATH & MESSAGEPROMPT
    ELSE
        PROMPTDISPLAY = MESSAGE
    END IF
    PROMPTDISPLAY = LEFT(PROMPTDISPLAY, SCREENCOLS - 5)
    INPUTFIELDWIDTH = SCREENCOLS - LEN(PROMPTDISPLAY) - 2
    IF INPUTFIELDWIDTH < 3 THEN INPUTFIELDWIDTH = 3
    INPUTWIDTH = INPUTFIELDWIDTH - 2
END SUB

'--------------------------------------------------------------------------------------------------
'                                                           PROMPT FOR USER INPUT IN STATUS BAR
'--------------------------------------------------------------------------------------------------
FUNCTION PROMPT(BYVAL MESSAGE AS STRING, FILEBROWSERMODE AS BOOLEAN = FALSE, _
                NUMERICONLY AS BOOLEAN = FALSE, ALLOWANYFILETYPE AS BOOLEAN = FALSE) AS STRING
    DIM USERINPUT AS STRING
    DIM INPUTCURSOR AS INTEGER
    DIM INPUTANCHOR AS INTEGER
    DIM INPUTKEY AS STRING
    DIM INPUTFINISHED AS BOOLEAN
    DIM REDRAWPROMPT AS BOOLEAN = TRUE
    DIM ORIGINALFILEPATH AS STRING = FILEPATH
    DO
        DIM PROMPTDISPLAY AS STRING
        DIM PATHPROMPT AS STRING
        DIM DISPLAYPATH AS STRING
        DIM MESSAGEPROMPT AS STRING
        DIM INPUTFIELDWIDTH AS INTEGER
        DIM INPUTWIDTH AS INTEGER
        BUILDPROMPTDISPLAY(MESSAGE, FILEBROWSERMODE, PROMPTDISPLAY, PATHPROMPT, _
                           DISPLAYPATH, MESSAGEPROMPT, INPUTFIELDWIDTH, INPUTWIDTH)
        IF REDRAWPROMPT THEN
            DIM INPUTSTART AS INTEGER = INPUTCURSOR - INPUTWIDTH
            IF INPUTSTART < 0 THEN INPUTSTART = 0
            IF INPUTSTART > LEN(USERINPUT) - INPUTWIDTH THEN _
                INPUTSTART = LEN(USERINPUT) - INPUTWIDTH
            IF INPUTSTART < 0 THEN INPUTSTART = 0
            DIM VISIBLEINPUT AS STRING = MID(USERINPUT, INPUTSTART + 1, INPUTWIDTH)
            DIM SELECTIONSTART AS INTEGER = IIF(INPUTCURSOR < INPUTANCHOR, _
                                                INPUTCURSOR, INPUTANCHOR)
            DIM SELECTIONEND AS INTEGER = IIF(INPUTCURSOR > INPUTANCHOR, _
                                              INPUTCURSOR, INPUTANCHOR)
            SETCURSORTOSTATUSBAR()
            COLOR STATUSBARFG, STATUSBARBG
            PRINT SPACE(SCREENCOLS);
            SETCURSORTOSTATUSBAR()
            IF FILEBROWSERMODE THEN
                PRINT PATHPROMPT;
                COLOR PROMPTFIELDFG, PROMPTFIELDBG
                PRINT DISPLAYPATH;
                COLOR STATUSBARFG, STATUSBARBG
                PRINT MESSAGEPROMPT;
            ELSE
                PRINT PROMPTDISPLAY;
            END IF
            COLOR PROMPTINPUTFG, PROMPTINPUTBG
            PRINT SPACE(INPUTFIELDWIDTH);
            FOR INDEX AS INTEGER = 0 TO LEN(VISIBLEINPUT) - 1
                LOCATE SCREENROWS, LEN(PROMPTDISPLAY) + INDEX + 2, 1
                IF INPUTSTART + INDEX >= SELECTIONSTART AND _
                   INPUTSTART + INDEX < SELECTIONEND THEN
                    COLOR SELECTIONFG, SELECTIONBG
                ELSE
                    COLOR PROMPTINPUTFG, PROMPTINPUTBG
                END IF
                PRINT MID(VISIBLEINPUT, INDEX + 1, 1);
            NEXT INDEX
            LOCATE SCREENROWS, LEN(PROMPTDISPLAY) + INPUTCURSOR - INPUTSTART + 2, 1
            REDRAWPROMPT = FALSE
        END IF
        INPUTKEY = INKEY
        DIM CTRLDN AS BOOLEAN = (MULTIKEY(SCCONTROL) <> 0)
        DIM SHIFTDN AS BOOLEAN = (MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0)
        DIM SHIFTRIGHTKEY AS BOOLEAN
        IF LEN(INPUTKEY) = 2 THEN
            IF ASC(RIGHT(INPUTKEY, 1)) = SCRIGHT THEN SHIFTRIGHTKEY = SHIFTDN
        END IF
        DIM CDN AS BOOLEAN = (MULTIKEY(SCC) <> 0)
        DIM VDN AS BOOLEAN = (MULTIKEY(SCV) <> 0)
        DIM XDN AS BOOLEAN = (MULTIKEY(SCX) <> 0)
        IF CTRLDN AND CDN THEN
            COPYINPUTSELECTION(USERINPUT, INPUTCURSOR, INPUTANCHOR)
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCC)
                SLEEP 1
            LOOP
        ELSEIF CTRLDN AND XDN THEN
            IF CUTINPUTSELECTION(USERINPUT, INPUTCURSOR, INPUTANCHOR) THEN _
                REDRAWPROMPT = TRUE
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCX)
                SLEEP 1
            LOOP
        ELSEIF CTRLDN AND VDN THEN
            IF PASTESINGLELINEINPUT(USERINPUT, INPUTCURSOR, INPUTANCHOR, NUMERICONLY) THEN _
                REDRAWPROMPT = TRUE
            DO WHILE MULTIKEY(SCCONTROL) AND MULTIKEY(SCV)
                SLEEP 1
            LOOP
        ELSEIF LEN(INPUTKEY) = 0 THEN
            SLEEP 1
        ELSEIF LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASENTER THEN
            IF FILEBROWSERMODE THEN
                IF (USERINPUT = "..") OR (USERINPUT = "..\") OR (USERINPUT = "\") THEN
                    IF GETABSPATH(USERINPUT, TRUE) = "" THEN
                        MESSAGEBEEP(MB_ICONEXCLAMATION)
                    ELSE
                        USERINPUT = ""
                        REDRAWPROMPT = TRUE
                    END IF
                ELSE
                    INPUTFINISHED = TRUE
                END IF
            ELSE
                INPUTFINISHED = TRUE
            END IF
        ELSEIF LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASESCAPE THEN
            USERINPUT = ""
            IF FILEBROWSERMODE THEN FILEPATH = ORIGINALFILEPATH
            INPUTFINISHED = TRUE
        ELSEIF LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASBACKSPACE THEN
            IF NOT DELETEINPUTSELECTION(USERINPUT, INPUTCURSOR, INPUTANCHOR) THEN
                IF INPUTCURSOR > 0 THEN
                    USERINPUT = LEFT(USERINPUT, INPUTCURSOR - 1) & _
                                MID(USERINPUT, INPUTCURSOR + 1)
                    INPUTCURSOR -= 1
                    INPUTANCHOR = INPUTCURSOR
                END IF
            END IF
            REDRAWPROMPT = TRUE
        ELSEIF LEN(INPUTKEY) = 2 AND ASC(RIGHT(INPUTKEY, 1)) = SCLEFT THEN
            IF SHIFTDN THEN
                IF INPUTCURSOR > 0 THEN INPUTCURSOR -= 1
                REDRAWPROMPT = TRUE
            ELSEIF FILEBROWSERMODE THEN
                IF LEN(USERINPUT) > 0 THEN
                    USERINPUT = ""
                    INPUTCURSOR = 0
                    INPUTANCHOR = 0
                ELSE
                    IF GETABSPATH("..\", TRUE) = "" THEN
                        MESSAGEBEEP(MB_ICONEXCLAMATION)
                    END IF
                END IF
                REDRAWPROMPT = TRUE
            ELSE
                IF INPUTCURSOR <> INPUTANCHOR THEN
                    INPUTCURSOR = IIF(INPUTCURSOR < INPUTANCHOR, INPUTCURSOR, INPUTANCHOR)
                ELSEIF INPUTCURSOR > 0 THEN
                    INPUTCURSOR -= 1
                END IF
                INPUTANCHOR = INPUTCURSOR
                REDRAWPROMPT = TRUE
            END IF
        ELSEIF SHIFTRIGHTKEY THEN
            IF INPUTCURSOR < LEN(USERINPUT) THEN INPUTCURSOR += 1
            REDRAWPROMPT = TRUE
        ELSEIF LEN(INPUTKEY) = 2 AND ASC(RIGHT(INPUTKEY, 1)) = SCDELETE THEN
            IF NOT DELETEINPUTSELECTION(USERINPUT, INPUTCURSOR, INPUTANCHOR) THEN
                IF INPUTCURSOR < LEN(USERINPUT) THEN
                    USERINPUT = LEFT(USERINPUT, INPUTCURSOR) & _
                                MID(USERINPUT, INPUTCURSOR + 2)
                END IF
            END IF
            REDRAWPROMPT = TRUE
        ELSEIF LEN(INPUTKEY) = 2 AND ASC(RIGHT(INPUTKEY, 1)) = SCHOME THEN
            INPUTCURSOR = 0
            IF NOT SHIFTDN THEN INPUTANCHOR = INPUTCURSOR
            REDRAWPROMPT = TRUE
        ELSEIF LEN(INPUTKEY) = 2 AND ASC(RIGHT(INPUTKEY, 1)) = SCEND THEN
            INPUTCURSOR = LEN(USERINPUT)
            IF NOT SHIFTDN THEN INPUTANCHOR = INPUTCURSOR
            REDRAWPROMPT = TRUE
        ELSEIF (LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASTAB) OR _
                LEN(INPUTKEY) = 2 AND (ASC(RIGHT(INPUTKEY, 1)) = SCRIGHT OR _
                                       ASC(RIGHT(INPUTKEY, 1)) = SCUP OR _
                                       ASC(RIGHT(INPUTKEY, 1)) = SCDOWN) THEN
            IF FILEBROWSERMODE THEN
                HANDLEPROMPTCOMPLETION(USERINPUT, PROMPTDISPLAY, INPUTWIDTH, _
                                       ALLOWANYFILETYPE, REDRAWPROMPT, INPUTKEY, _
                                       INPUTCURSOR, INPUTANCHOR)
            ELSEIF LEN(INPUTKEY) = 2 AND ASC(RIGHT(INPUTKEY, 1)) = SCRIGHT THEN
                IF INPUTCURSOR <> INPUTANCHOR THEN
                    INPUTCURSOR = IIF(INPUTCURSOR > INPUTANCHOR, INPUTCURSOR, INPUTANCHOR)
                ELSEIF INPUTCURSOR < LEN(USERINPUT) THEN
                    INPUTCURSOR += 1
                END IF
                INPUTANCHOR = INPUTCURSOR
                REDRAWPROMPT = TRUE
            END IF
        ELSEIF LEN(INPUTKEY) = 1 ANDALSO ASC(INPUTKEY) >= ASSPACE ANDALSO _
               ASC(INPUTKEY) <> 127 THEN
            DIM INPUTALLOWED AS BOOLEAN = NOT NUMERICONLY
            IF NUMERICONLY THEN
                IF ASC(INPUTKEY) >= ASC("0") THEN
                    IF ASC(INPUTKEY) <= ASC("9") THEN INPUTALLOWED = TRUE
                END IF
            END IF
            IF INPUTALLOWED THEN
                DELETEINPUTSELECTION(USERINPUT, INPUTCURSOR, INPUTANCHOR)
                USERINPUT = LEFT(USERINPUT, INPUTCURSOR) & INPUTKEY & _
                            MID(USERINPUT, INPUTCURSOR + 1)
                INPUTCURSOR += 1
                INPUTANCHOR = INPUTCURSOR
                REDRAWPROMPT = TRUE
                IF FILEBROWSERMODE THEN
                    HANDLEPROMPTCOMPLETION(USERINPUT, PROMPTDISPLAY, INPUTWIDTH, _
                                           ALLOWANYFILETYPE, REDRAWPROMPT, CHR(ASTAB), _
                                           INPUTCURSOR, INPUTANCHOR)
                END IF
            END IF
        END IF
    LOOP UNTIL INPUTFINISHED
    COLOR NORMALFG, NORMALBG
    REDRAWALL()
    RETURN USERINPUT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                             GET FILE ENCODING
'--------------------------------------------------------------------------------------------------
FUNCTION GETFILEENCODING(ABSPATH AS STRING) AS STRING
    IF ABSPATH = "" THEN RETURN FILEENCODING                ' NO FILENAME PROVIDED, RETURN DEFAULT
    DIM FILEHANDLE AS INTEGER = FREEFILE
    IF OPEN(ABSPATH FOR BINARY ACCESS READ AS #FILEHANDLE) <> 0 THEN RETURN ""
    DIM BOMLENGTH AS INTEGER = LOF(FILEHANDLE)
    IF BOMLENGTH > 4 THEN BOMLENGTH = 4
    DIM BOM AS STRING = SPACE(BOMLENGTH)
    IF BOMLENGTH > 0 THEN GET #FILEHANDLE, , BOM
    CLOSE #FILEHANDLE
    DIM DETECTEDENCODING AS STRING
    IF LEN(BOM) >= 3 ANDALSO BOM[0] = &HEF AND BOM[1] = &HBB AND BOM[2] = &HBF THEN
        DETECTEDENCODING = "UTF-8"                          ' FOUND UTF-8,  UPDATE FOR STATUS BAR
    ELSEIF LEN(BOM) >= 4 ANDALSO _
      ((BOM[0] = &HFF AND BOM[1] = &HFE AND BOM[2] = &H00 AND BOM[3] = &H00) OR _
       (BOM[0] = &H00 AND BOM[1] = &H00 AND BOM[2] = &HFE AND BOM[3] = &HFF)) THEN
        DETECTEDENCODING = "UTF-32"                         ' FOUND UTF-32, UPDATE FOR STATUS BAR
    ELSEIF LEN(BOM) >= 2 ANDALSO BOM[0] = &HFF AND BOM[1] = &HFE THEN
        DETECTEDENCODING = "UTF-16"                         ' FOUND UTF-16, UPDATE FOR STATUS BAR
    ELSE
        DETECTEDENCODING = "ASCII"                          ' FOUND ASCII,  UPDATE FOR STATUS BAR
    END IF
    RETURN DETECTEDENCODING
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             RESET ACTIVE BUFFER WORKING STATE
'--------------------------------------------------------------------------------------------------
SUB RESETBUFFERWORKINGSTATE()
    REDIM BUFFERTEXT(0) : BUFFERTEXT(0) = ""
    BUFFERTOP = 0 : BUFFERLEFT = 0 : BUFFERROW = 0 : BUFFERCOL = 0 : TARGETCOL = 0
    FILEENCODING = "UTF-8" : FILEPATH = CURDIR : FILENAME = "" : FILECHANGED = FALSE
    BUFFERREADONLY = FALSE
    IDENTIFIERCOMPLETIONENABLED = FALSE
    INCLUDEIDENTIFIERCOLLECTIONPENDING = FALSE
    IDENTIFIERCACHESYNCPENDING = TRUE
    IDENTIFIERCOMPLETIONACTIVE = FALSE
    REDIM SELECTTEXT(0) : SELECTTEXT(0) = ""
    SELECTMODE = "LIN"
    SELECTTOP = 0 : SELECTLEFT = 0 : SELECTBOTTOM = 0 : SELECTRIGHT = 0
    SELANCHORROW = 0 : SELANCHORCOL = 0
    SELECTING = FALSE : SELECTLINE = FALSE : SELECTCHANGED = FALSE
    REDIM MULTISELECTIONS(0) : MULTISELECTIONCOUNT = 0 : ACTIVEMULTISELECTION = -1
    FINDRANGEACTIVE = FALSE : FINDRANGEMODE = ""
    FINDRANGETOP = 0 : FINDRANGELEFT = 0 : FINDRANGEBOTTOM = 0 : FINDRANGERIGHT = 0
    REDIM FINDRANGELEFTS(0) : REDIM FINDRANGERIGHTS(0)
    REDIM EDITHISTORY(0)
    EDITHISTORYCOUNT = 0 : EDITHISTORYPOSITION = 0 : SAVEDHISTORYPOSITION = 0
    TYPINGTRANSACTIONOPEN = FALSE : LASTTYPINGTIME = 0
    EDITHISTORYLOADED = TRUE : EDITHISTORYDIRTY = TRUE
    SERIALIZEDEDITHISTORY = "" : SERIALIZEDEDITHISTORYCAPACITY = 0
    BUFFERTEXTDIRTY = TRUE
    INVALIDATESYNTAXCACHE()
    REDIM EDITBEFOREBUFFER(0) : EDITBEFOREBUFFER(0) = ""
    EDITBEFORESTARTROW = 0 : EDITBEFORELINECOUNT = 0 : EDITAFTERLINECOUNT = 0
    EDITBEFORECURSORROW = 0 : EDITBEFORECURSORCOL = 0 : EDITBEFORETARGETCOL = 0
    EDITBEFOREBUFFERTOP = 0 : EDITBEFOREBUFFERLEFT = 0
    EDITBEFORESELECTING = FALSE : EDITBEFORESELECTMODE = "LIN"
    EDITBEFORESELECTLINE = FALSE : EDITBEFOREANCHORROW = 0 : EDITBEFOREANCHORCOL = 0
    EDITBEFORESELECTTOP = 0 : EDITBEFORESELECTLEFT = 0
    EDITBEFORESELECTBOTTOM = 0 : EDITBEFORESELECTRIGHT = 0
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  ACTIVE BUFFER INDEX IS VALID
'--------------------------------------------------------------------------------------------------
FUNCTION ACTIVEBUFFERISVALID() AS BOOLEAN
    RETURN OPENBUFFERCOUNT > 0 AND ACTIVEBUFFERINDEX >= 0 AND _
           ACTIVEBUFFERINDEX < OPENBUFFERCOUNT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   CAPTURE ACTIVE BUFFER STATE
'--------------------------------------------------------------------------------------------------
FUNCTION CAPTUREACTIVEBUFFER() AS BOOLEAN
    IF NOT ACTIVEBUFFERISVALID() THEN RETURN FALSE
    RETURN CAPTUREBUFFERSTATE(OPENBUFFERS(ACTIVEBUFFERINDEX))
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   RESTORE BUFFER BY ITS INDEX
'--------------------------------------------------------------------------------------------------
FUNCTION RESTOREBUFFERINDEX(BYVAL BUFFERINDEX AS INTEGER) AS BOOLEAN
    IF BUFFERINDEX < 0 OR BUFFERINDEX >= OPENBUFFERCOUNT THEN RETURN FALSE
    IF NOT RESTOREBUFFERSTATE(OPENBUFFERS(BUFFERINDEX)) THEN RETURN FALSE
    ACTIVEBUFFERINDEX = BUFFERINDEX
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          SWITCH ACTIVE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION SWITCHBUFFERINDEX(BYVAL BUFFERINDEX AS INTEGER) AS BOOLEAN
    IF BUFFERINDEX < 0 OR BUFFERINDEX >= OPENBUFFERCOUNT THEN RETURN FALSE
    IF BUFFERINDEX = ACTIVEBUFFERINDEX THEN RETURN TRUE
    IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    IF NOT RESTOREBUFFERINDEX(BUFFERINDEX) THEN RETURN FALSE
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                           CYCLE ACTIVE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION CYCLEBUFFER(BYVAL DIRECTION AS INTEGER) AS BOOLEAN
    IF OPENBUFFERCOUNT < 2 OR NOT ACTIVEBUFFERISVALID() THEN RETURN FALSE
    DIM BUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX + DIRECTION
    IF BUFFERINDEX < 0 THEN BUFFERINDEX = OPENBUFFERCOUNT - 1
    IF BUFFERINDEX >= OPENBUFFERCOUNT THEN BUFFERINDEX = 0
    RETURN SWITCHBUFFERINDEX(BUFFERINDEX)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                              SHOW BUFFER LIST
'--------------------------------------------------------------------------------------------------
FUNCTION SHOWBUFFERLIST() AS BOOLEAN
    IF NOT ACTIVEBUFFERISVALID() THEN RETURN FALSE
    IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    DIM ITEMS() AS STRING : REDIM ITEMS(OPENBUFFERCOUNT - 1)
    DIM BOXWIDTH AS INTEGER = 20
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        DIM DISPLAYNAME AS STRING = OPENBUFFERS(BUFFERINDEX).FILENAME
        DIM SPECIALDISPLAYNAME AS STRING = _
            SPECIALREADONLYBUFFERDISPLAYNAME(OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY, _
                                             OPENBUFFERS(BUFFERINDEX).FILENAME)
        IF SPECIALDISPLAYNAME <> "" THEN DISPLAYNAME = SPECIALDISPLAYNAME
        IF DISPLAYNAME = "" THEN DISPLAYNAME = "UNNAMED"
        ITEMS(BUFFERINDEX) = LTRIM(STR(BUFFERINDEX + 1)) & ":" & DISPLAYNAME
        IF OPENBUFFERS(BUFFERINDEX).FILENAME <> "" ANDALSO SPECIALDISPLAYNAME = "" THEN _
            ITEMS(BUFFERINDEX) &= " - " & OPENBUFFERS(BUFFERINDEX).FILEPATH
        IF OPENBUFFERS(BUFFERINDEX).FILECHANGED THEN ITEMS(BUFFERINDEX) &= " [UNSAVED]"
        IF LEN(ITEMS(BUFFERINDEX)) + 2 > BOXWIDTH THEN BOXWIDTH = LEN(ITEMS(BUFFERINDEX)) + 2
    NEXT BUFFERINDEX
    IF BOXWIDTH > SCREENCOLS THEN BOXWIDTH = SCREENCOLS
    DIM BOXHEIGHT AS INTEGER = OPENBUFFERCOUNT
    IF BOXHEIGHT > SCREENROWS - 2 THEN BOXHEIGHT = SCREENROWS - 2
    IF BOXHEIGHT < 1 THEN BOXHEIGHT = 1
    DIM BOXCOL AS INTEGER = SCREENCOLS - BOXWIDTH + 1
    DIM BOXROW AS INTEGER = SCREENROWS - BOXHEIGHT
    DIM SELECTEDITEMNAME AS STRING
    DIM FOLLOWUPKEY AS STRING
    DIM INPUTTEXT AS STRING
    SCROLLBOX(BOXROW, BOXCOL, BOXWIDTH, BOXHEIGHT, ITEMS(), _
              SELECTEDITEMNAME, FOLLOWUPKEY, INPUTTEXT, 1, ACTIVEBUFFERINDEX)
    REDRAWALL()
    IF SELECTEDITEMNAME = "" THEN RETURN FALSE
    DIM SEPARATOR AS INTEGER = INSTR(SELECTEDITEMNAME, ":")
    IF SEPARATOR = 0 THEN RETURN FALSE
    DIM BUFFERINDEX AS INTEGER = VALINT(LEFT(SELECTEDITEMNAME, SEPARATOR - 1)) - 1
    RETURN SWITCHBUFFERINDEX(BUFFERINDEX)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 APPEND CURRENT WORKING BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION APPENDCURRENTBUFFER() AS BOOLEAN
    DIM NEWSTATE AS BUFFERTYPE
    IF NOT INITIALIZEBUFFERSTATE(NEWSTATE) THEN RETURN FALSE
    IF OPENBUFFERCOUNT = 0 THEN REDIM OPENBUFFERS(0) _
                           ELSE REDIM PRESERVE OPENBUFFERS(OPENBUFFERCOUNT)
    OPENBUFFERS(OPENBUFFERCOUNT) = NEWSTATE
    ACTIVEBUFFERINDEX = OPENBUFFERCOUNT
    OPENBUFFERCOUNT += 1
    IDENTIFIERCACHESYNCPENDING = TRUE
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  REMOVE BUFFER REGISTRY ENTRY
'--------------------------------------------------------------------------------------------------
SUB REMOVEBUFFERSTATE(BYVAL BUFFERINDEX AS INTEGER)
    IF BUFFERINDEX < 0 OR BUFFERINDEX >= OPENBUFFERCOUNT THEN EXIT SUB
    FOR INDEX AS INTEGER = BUFFERINDEX TO OPENBUFFERCOUNT - 2
        OPENBUFFERS(INDEX) = OPENBUFFERS(INDEX + 1)
    NEXT INDEX
    DIM EMPTYSTATE AS BUFFERTYPE
    OPENBUFFERS(OPENBUFFERCOUNT - 1) = EMPTYSTATE
    OPENBUFFERCOUNT -= 1
    IF OPENBUFFERCOUNT = 0 THEN
        REDIM OPENBUFFERS(0)
        ACTIVEBUFFERINDEX = -1
    ELSE
        REDIM PRESERVE OPENBUFFERS(OPENBUFFERCOUNT - 1)
        IF BUFFERINDEX >= OPENBUFFERCOUNT THEN BUFFERINDEX = OPENBUFFERCOUNT - 1
        ACTIVEBUFFERINDEX = BUFFERINDEX
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 READ FILE INTO TEMPORARY ROWS
'--------------------------------------------------------------------------------------------------
FUNCTION READFILEBUFFER(BYVAL ABSPATH AS STRING, BYREF FILEFORMAT AS STRING, _
                        RESULT() AS STRING) AS BOOLEAN
    FILEFORMAT = GETFILEENCODING(ABSPATH)
    IF FILEFORMAT = "" THEN RETURN FALSE
    DIM FILEHANDLE AS INTEGER = FREEFILE
    IF OPEN(ABSPATH FOR INPUT ENCODING FILEFORMAT AS #FILEHANDLE) <> 0 THEN RETURN FALSE
    DIM ROWCAPACITY AS INTEGER = 64
    REDIM RESULT(ROWCAPACITY - 1)
    DIM ROW AS INTEGER
    DO WHILE NOT EOF(FILEHANDLE)
        IF ROW >= ROWCAPACITY THEN
            ROWCAPACITY *= 2
            REDIM PRESERVE RESULT(ROWCAPACITY - 1)
        END IF
        LINE INPUT #FILEHANDLE, RESULT(ROW)
        DIM TABPOS AS INTEGER
        DIM TABSEARCHSTART AS INTEGER = 1
        DO
            TABPOS = INSTR(TABSEARCHSTART, RESULT(ROW), CHR(9))
            IF TABPOS = 0 THEN EXIT DO
            DIM ACTUALTABSPACES AS INTEGER = TABSPACES - ((TABPOS - 1) MOD TABSPACES)
            RESULT(ROW) = LEFT(RESULT(ROW), TABPOS - 1) & _
                          SPACE(ACTUALTABSPACES) & MID(RESULT(ROW), TABPOS + 1)
            TABSEARCHSTART = TABPOS + ACTUALTABSPACES
        LOOP
        ROW += 1
    LOOP
    CLOSE #FILEHANDLE
    REDIM PRESERVE RESULT(ROW)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     APPLY TEMPORARY FILE ROWS
'--------------------------------------------------------------------------------------------------
SUB APPLYFILEBUFFER(BYVAL ABSPATH AS STRING, BYVAL FILEFORMAT AS STRING, _
                    TEXTROWS() AS STRING)
    RESETBUFFERWORKINGSTATE()
    REDIM BUFFERTEXT(UBOUND(TEXTROWS))
    FOR ROW AS INTEGER = 0 TO UBOUND(TEXTROWS)
        BUFFERTEXT(ROW) = TEXTROWS(ROW)
    NEXT ROW
    FILEPATH = UCASE(LEFT(ABSPATH, INSTRREV(ABSPATH, "\") - 1))
    FILENAME = UCASE(MID(ABSPATH, INSTRREV(ABSPATH, "\") + 1))
    FILEENCODING = FILEFORMAT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          CONFIRM BUFFER CLEAR
'--------------------------------------------------------------------------------------------------
FUNCTION CONFIRMBUFFERCLEAR() AS BOOLEAN
    IF FILECHANGED THEN                                     ' SAFETY IF FILE HAS CHANGES
        DIM CONFIRMATION AS STRING = _
            PROMPT("  BUFFER HAS UNSAVED CHANGES. 'OK' TO CONTINUE ANYWAY: ")
        IF UCASE(CONFIRMATION) <> "OK" THEN RETURN FALSE    ' RETURN FALSE ON ANYTHING BUT "OK"
    END IF
    RETURN TRUE                                             ' ONLY "OK" RETURNS TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                      NEW FILE
'--------------------------------------------------------------------------------------------------
FUNCTION NEWFILE() AS BOOLEAN
    DIM ORIGINALBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    IF ACTIVEBUFFERISVALID() THEN
        IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    END IF
    RESETBUFFERWORKINGSTATE()
    IF NOT APPENDCURRENTBUFFER() THEN
        IF ORIGINALBUFFERINDEX >= 0 THEN RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX)
        RETURN FALSE
    END IF
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                     LOAD FILE
'--------------------------------------------------------------------------------------------------
FUNCTION LOADFILE(PATHNAME AS STRING = "", _
                  BYVAL OPENINNEWBUFFER AS BOOLEAN = FALSE, _
                  BYVAL ALLOWANYFILETYPE AS BOOLEAN = FALSE, _
                  BYVAL READONLYBUFFER AS BOOLEAN = FALSE) AS BOOLEAN
    IF NOT OPENINNEWBUFFER AND ACTIVEBUFFERISVALID() THEN
        IF NOT CONFIRMBUFFERCLEAR() THEN RETURN FALSE
    END IF
    DIM ORIGINALFILEPATH AS STRING = FILEPATH
    DIM OPENPATHNAME AS STRING
    IF PATHNAME = "" THEN
        DIM OPENPROMPT AS STRING = "  OPEN FILE: "
        IF NOT OPENINNEWBUFFER THEN OPENPROMPT = "  CHANGE OPEN FILE: "
        OPENPATHNAME = PROMPT(OPENPROMPT, TRUE)
    ELSE
        OPENPATHNAME = PATHNAME
    END IF
    IF OPENPATHNAME = "" THEN
        FILEPATH = ORIGINALFILEPATH
        RETURN FALSE
    END IF
    IF NOT ALLOWANYFILETYPE AND NOT ISVALIDFILETYPE(OPENPATHNAME) THEN
        FILEPATH = ORIGINALFILEPATH
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        IF ACTIVEBUFFERISVALID() THEN REDRAWALL()
        RETURN FALSE
    END IF
    DIM ABSPATH AS STRING = GETABSPATH(OPENPATHNAME, FALSE, FALSE, TRUE)
    IF ABSPATH = "" THEN
        FILEPATH = ORIGINALFILEPATH
        RETURN FALSE
    END IF
    FILEPATH = ORIGINALFILEPATH
    DIM LOADEDTEXT() AS STRING
    DIM LOADEDENCODING AS STRING
    DIM FILEEXISTS AS BOOLEAN = FILEPATHISFILE(ABSPATH)
    IF FILEEXISTS THEN
        DRAWWAITSTATUS("LOADING FILE...")
        IF NOT READFILEBUFFER(ABSPATH, LOADEDENCODING, LOADEDTEXT()) THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            IF ACTIVEBUFFERISVALID() THEN REDRAWALL()
            RETURN FALSE
        END IF
    ELSE
        REDIM LOADEDTEXT(0)
        LOADEDTEXT(0) = ""
        LOADEDENCODING = "UTF-8"
    END IF
    DIM ORIGINALBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    IF ACTIVEBUFFERISVALID() THEN
        IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    END IF
    APPLYFILEBUFFER(ABSPATH, LOADEDENCODING, LOADEDTEXT())
    BUFFERREADONLY = READONLYBUFFER
    IF OPENINNEWBUFFER OR NOT ACTIVEBUFFERISVALID() THEN
        IF NOT APPENDCURRENTBUFFER() THEN
            IF ORIGINALBUFFERINDEX >= 0 THEN RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX)
            RETURN FALSE
        END IF
    ELSE
        IF NOT CAPTUREACTIVEBUFFER() THEN
            RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX)
            RETURN FALSE
        END IF
        IDENTIFIERCACHESYNCPENDING = TRUE
    END IF
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  COMPILER IN SEARCH DIRECTORY
'--------------------------------------------------------------------------------------------------
FUNCTION COMPILERINSEARCHDIRECTORY(BYREF DIRECTORYPATH AS STRING) AS STRING
    IF DIRECTORYPATH = "" THEN RETURN ""
    DIM COMPILERNAMES(2) AS STRING
    COMPILERNAMES(0) = "fbc64.exe"
    COMPILERNAMES(1) = "fbc.exe"
    COMPILERNAMES(2) = "fbc32.exe"
    FOR NAMEINDEX AS INTEGER = 0 TO UBOUND(COMPILERNAMES)
        DIM CANDIDATE AS STRING = DIRECTORYPATH
        IF RIGHT(CANDIDATE, 1) <> "\" THEN CANDIDATE &= "\"
        CANDIDATE &= COMPILERNAMES(NAMEINDEX)
        IF FILEPATHISFILE(CANDIDATE) THEN RETURN NORMALIZEEXISTINGPATH(CANDIDATE)
    NEXT NAMEINDEX
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                               FIND FREEBASIC COMPILER IN PATH
'--------------------------------------------------------------------------------------------------
FUNCTION FINDFREEBASICCOMPILERINPATH() AS STRING
    IF FREEBASICCOMPILERPATH <> "" ANDALSO _
       FILEPATHISFILE(FREEBASICCOMPILERPATH) THEN RETURN FREEBASICCOMPILERPATH
    INITIALIZEPATHSEARCH()
    DIM COMPILERPATH AS STRING
    FOR DIRECTORYINDEX AS INTEGER = 0 TO PATHSEARCHDIRECTORYCOUNT - 1
        COMPILERPATH = COMPILERINSEARCHDIRECTORY(PATHSEARCHDIRECTORIES(DIRECTORYINDEX))
        IF COMPILERPATH <> "" THEN
            FREEBASICCOMPILERPATH = COMPILERPATH
            RETURN COMPILERPATH
        END IF
    NEXT DIRECTORYINDEX
    FOR DIRECTORYINDEX AS INTEGER = 0 TO PATHSEARCHFALLBACKDIRECTORYCOUNT - 1
        COMPILERPATH = COMPILERINSEARCHDIRECTORY(PATHSEARCHFALLBACKDIRECTORIES(DIRECTORYINDEX))
        IF COMPILERPATH <> "" THEN
            FREEBASICCOMPILERPATH = COMPILERPATH
            RETURN COMPILERPATH
        END IF
    NEXT DIRECTORYINDEX
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 PROMPT FOR FREEBASIC COMPILER
'--------------------------------------------------------------------------------------------------
FUNCTION PROMPTFORFREEBASICCOMPILER() AS STRING
    IF FREEBASICCOMPILERLOCATIONATTEMPTED THEN RETURN ""
    FREEBASICCOMPILERLOCATIONATTEMPTED = TRUE
    DO
        DIM SAVEDFILEPATH AS STRING = FILEPATH
        DIM SELECTEDPATH AS STRING = PROMPT("  LOCATE FREEBASIC COMPILER: ", TRUE, FALSE, TRUE)
        DIM BROWSERDIRECTORY AS STRING = FILEPATH
        FILEPATH = SAVEDFILEPATH
        IF SELECTEDPATH = "" THEN
            PATHSEARCHCANCELLED = TRUE
            FREEBASICCOMPILERLOCATIONATTEMPTED = FALSE
            RETURN ""
        END IF
        DIM COMPILERPATH AS STRING
        IF LEFT(SELECTEDPATH, 2) = "\\" OR _
           (LEN(SELECTEDPATH) >= 3 AND MID(SELECTEDPATH, 2, 2) = ":\") THEN
            COMPILERPATH = NORMALIZEEXISTINGPATH(SELECTEDPATH)
        ELSE
            DIM TEMPORARYFILEPATH AS STRING = FILEPATH
            FILEPATH = BROWSERDIRECTORY
            COMPILERPATH = NORMALIZEEXISTINGPATH(SELECTEDPATH)
            FILEPATH = TEMPORARYFILEPATH
        END IF
        DIM COMPILERNAME AS STRING
        IF COMPILERPATH <> "" THEN _
            COMPILERNAME = UCASE(MID(COMPILERPATH, INSTRREV(COMPILERPATH, "\") + 1))
        IF RIGHT(COMPILERNAME, 4) = ".EXE" AND LEFT(COMPILERNAME, 3) = "FBC" THEN
            DIM COMPILERDIRECTORY AS STRING = LEFT(COMPILERPATH, INSTRREV(COMPILERPATH, "\") - 1)
            APPENDUNIQUESTRING(PATHSEARCHDIRECTORIES(), _
                               PATHSEARCHDIRECTORYCOUNT, _
                               COMPILERDIRECTORY)
            FREEBASICCOMPILERPATH = COMPILERPATH
            RETURN COMPILERPATH
        END IF
        MESSAGEBEEP(MB_ICONEXCLAMATION)
    LOOP
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     LOCATE FREEBASIC COMPILER
'--------------------------------------------------------------------------------------------------
FUNCTION LOCATEFREEBASICCOMPILER() AS BOOLEAN
    INITIALIZEPATHSEARCH()
    IF PATHSEARCHDIRECTORYCOUNT > 0 THEN RETURN TRUE
    RETURN PROMPTFORFREEBASICCOMPILER() <> ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    RESOLVE FREEBASIC COMPILER
'--------------------------------------------------------------------------------------------------
FUNCTION RESOLVEFREEBASICCOMPILER() AS STRING
    DIM COMPILERPATH AS STRING = FINDFREEBASICCOMPILERINPATH()
    IF COMPILERPATH <> "" THEN RETURN COMPILERPATH
    RETURN PROMPTFORFREEBASICCOMPILER()
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     DRAW INCLUDE CACHE STATUS
'--------------------------------------------------------------------------------------------------
SUB DRAWINCLUDECACHESTATUS(BYREF CURRENTITEM AS STRING)
    DIM PREFIX AS STRING = "  BUILDING SYNTAX CACHE FROM INCLUDES: "
    DIM SUFFIX AS STRING = "  ESC to cancel"
    DIM PATHWIDTH AS INTEGER = SCREENCOLS - LEN(PREFIX) - LEN(SUFFIX)
    IF PATHWIDTH < 0 THEN PATHWIDTH = 0
    DIM DISPLAYITEM AS STRING = CURRENTITEM
    FOR CHARACTERINDEX AS INTEGER = 0 TO LEN(DISPLAYITEM) - 1
        IF DISPLAYITEM[CHARACTERINDEX] = 47 THEN DISPLAYITEM[CHARACTERINDEX] = 92
    NEXT CHARACTERINDEX
    DIM STATUSTEXT AS STRING = PREFIX & SHORTENDISPLAYPATH(DISPLAYITEM, PATHWIDTH) & SUFFIX
    SETCURSORTOSTATUSBAR()
    COLOR STATUSBARFG, STATUSBARBG
    PRINT LEFT(STATUSTEXT & SPACE(SCREENCOLS), SCREENCOLS);
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                   UPDATE INCLUDE CACHE STATUS
'--------------------------------------------------------------------------------------------------
FUNCTION UPDATEINCLUDECACHESTATUS(BYREF CURRENTITEM AS STRING) AS BOOLEAN
    IF MULTIKEY(SCESCAPE) THEN
        PATHSEARCHCANCELLED = TRUE
        RETURN FALSE
    END IF
    IF CURRENTITEM <> "" ANDALSO CURRENTITEM <> INCLUDECACHESTATUSITEM THEN
        INCLUDECACHESTATUSITEM = CURRENTITEM
        DRAWINCLUDECACHESTATUS(INCLUDECACHESTATUSITEM)
    END IF
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                       SEARCH PATH FOR INCLUDE
'--------------------------------------------------------------------------------------------------
FUNCTION SEARCHPATHFORINCLUDE(BYVAL INCLUDENAME AS STRING) AS STRING
    PATHSEARCHCANCELLED = FALSE
    DIM CACHEDPATH AS STRING = CACHEDINCLUDEPATH(INCLUDENAME)
    IF CACHEDPATH <> "" THEN RETURN CACHEDPATH
    INITIALIZEPATHSEARCH()
    IF PATHSEARCHDIRECTORYCOUNT = 0 THEN
        IF NOT LOCATEFREEBASICCOMPILER() THEN RETURN ""
    END IF
    FOR DIRECTORYINDEX AS INTEGER = 0 TO PATHSEARCHDIRECTORYCOUNT - 1
        FOR PROBEINDEX AS INTEGER = 0 TO 4
            DIM CANDIDATE AS STRING = PATHSEARCHDIRECTORIES(DIRECTORYINDEX)
            IF RIGHT(CANDIDATE, 1) <> "\" THEN CANDIDATE &= "\"
            SELECT CASE PROBEINDEX
                CASE 1 : CANDIDATE &= "inc\"
                CASE 2 : CANDIDATE &= "inc\win\"
                CASE 3 : CANDIDATE &= "inc\crt\"
                CASE 4 : CANDIDATE &= "inc\freebasic\"
            END SELECT
            CANDIDATE &= INCLUDENAME
            IF FILEPATHISFILE(CANDIDATE) THEN
                CANDIDATE = NORMALIZEEXISTINGPATH(CANDIDATE)
                CACHEINCLUDEPATH(INCLUDENAME, CANDIDATE)
                RETURN CANDIDATE
            END IF
        NEXT PROBEINDEX
    NEXT DIRECTORYINDEX
    DO WHILE PATHSEARCHNEXTDIRECTORY < PATHSEARCHDIRECTORYCOUNT
        DIM SEARCHDIRECTORY AS STRING = PATHSEARCHDIRECTORIES(PATHSEARCHNEXTDIRECTORY)
        PATHSEARCHNEXTDIRECTORY += 1
        IF NOT UPDATEINCLUDECACHESTATUS("") THEN RETURN ""
        DIM SEARCHMASK AS STRING = SEARCHDIRECTORY
        IF RIGHT(SEARCHMASK, 1) <> "\" THEN SEARCHMASK &= "\"
        SEARCHMASK &= "*"
        DIM FOUNDINCLUDE AS STRING
        DIM ENTRY AS STRING = DIR(SEARCHMASK, &H01 OR &H02 OR &H04 OR &H10 OR &H20)
        DO WHILE ENTRY <> ""
            IF NOT UPDATEINCLUDECACHESTATUS("") THEN RETURN ""
            IF ENTRY <> "." AND ENTRY <> ".." THEN
                DIM FULLENTRY AS STRING = SEARCHDIRECTORY
                IF RIGHT(FULLENTRY, 1) <> "\" THEN FULLENTRY &= "\"
                FULLENTRY &= ENTRY
                DIM ATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(FULLENTRY))
                IF ATTRIBUTES <> &HFFFFFFFF AND _
                   (ATTRIBUTES AND FILE_ATTRIBUTE_DIRECTORY) <> 0 AND _
                   (ATTRIBUTES AND FILE_ATTRIBUTE_REPARSE_POINT) = 0 AND _
                   (ATTRIBUTES AND FILE_ATTRIBUTE_HIDDEN) = 0 AND _
                   (ATTRIBUTES AND FILE_ATTRIBUTE_SYSTEM) = 0 THEN
                    IF NOT PATHISWINDOWSTREE(FULLENTRY) THEN
                        DIM CHILDCOUNTBEFORE AS INTEGER = PATHSEARCHDIRECTORYCOUNT
                        APPENDUNIQUESTRING(PATHSEARCHDIRECTORIES(), PATHSEARCHDIRECTORYCOUNT, _
                                           FULLENTRY)
                        IF PATHSEARCHDIRECTORYCOUNT > CHILDCOUNTBEFORE THEN
                            DIM CANDIDATE AS STRING = FULLENTRY & "\" & INCLUDENAME
                            IF FOUNDINCLUDE = "" AND FILEPATHISFILE(CANDIDATE) THEN _
                                FOUNDINCLUDE = CANDIDATE
                        END IF
                    END IF
                END IF
            END IF
            ENTRY = DIR()
        LOOP
        IF FOUNDINCLUDE <> "" THEN
            FOUNDINCLUDE = NORMALIZEEXISTINGPATH(FOUNDINCLUDE)
            CACHEINCLUDEPATH(INCLUDENAME, FOUNDINCLUDE)
            RETURN FOUNDINCLUDE
        END IF
    LOOP
    FOR DIRECTORYINDEX AS INTEGER = 0 TO PATHSEARCHFALLBACKDIRECTORYCOUNT - 1
        DIM CANDIDATE AS STRING = PATHSEARCHFALLBACKDIRECTORIES(DIRECTORYINDEX)
        IF RIGHT(CANDIDATE, 1) <> "\" THEN CANDIDATE &= "\"
        CANDIDATE &= INCLUDENAME
        IF FILEPATHISFILE(CANDIDATE) THEN
            CANDIDATE = NORMALIZEEXISTINGPATH(CANDIDATE)
            CACHEINCLUDEPATH(INCLUDENAME, CANDIDATE)
            RETURN CANDIDATE
        END IF
    NEXT DIRECTORYINDEX
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                 PARSE INCLUDE
'--------------------------------------------------------------------------------------------------
FUNCTION PARSEINCLUDE(BYVAL ROWTEXT AS STRING) AS STRING
    DIM TEXT AS STRING = LTRIM(ROWTEXT)
    IF LEFT(TEXT, 1) <> "#" THEN RETURN ""
    TEXT = LTRIM(MID(TEXT, 2))
    IF UCASE(LEFT(TEXT, 7)) <> "INCLUDE" THEN RETURN ""
    IF LEN(TEXT) > 7 AND INSTR(" " & CHR(9), MID(TEXT, 8, 1)) = 0 THEN RETURN ""
    TEXT = LTRIM(MID(TEXT, 8))
    IF UCASE(LEFT(TEXT, 4)) = "ONCE" AND _
       (LEN(TEXT) = 4 OR INSTR(" " & CHR(9), MID(TEXT, 5, 1)) > 0) THEN _
        TEXT = LTRIM(MID(TEXT, 5))
    IF LEFT(TEXT, 1) <> CHR(34) THEN RETURN ""
    DIM CLOSINGQUOTE AS INTEGER = INSTR(2, TEXT, CHR(34))
    IF CLOSINGQUOTE = 0 THEN RETURN ""
    RETURN MID(TEXT, 2, CLOSINGQUOTE - 2)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                               RESOLVE INCLUDE
'--------------------------------------------------------------------------------------------------
FUNCTION RESOLVEINCLUDE(BYVAL INCLUDENAME AS STRING, BYVAL SOURCEDIRECTORY AS STRING) AS STRING
    DIM CANDIDATE AS STRING
    IF LEFT(INCLUDENAME, 2) = "\\" OR _
       (LEN(INCLUDENAME) >= 3 AND MID(INCLUDENAME, 2, 2) = ":\") THEN
        CANDIDATE = INCLUDENAME
    ELSEIF SOURCEDIRECTORY <> "" THEN
        CANDIDATE = SOURCEDIRECTORY
        IF RIGHT(CANDIDATE, 1) <> "\" THEN CANDIDATE &= "\"
        CANDIDATE &= INCLUDENAME
    END IF
    IF FILEPATHISFILE(CANDIDATE) THEN RETURN NORMALIZEEXISTINGPATH(CANDIDATE)
    RETURN SEARCHPATHFORINCLUDE(INCLUDENAME)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                               GET SEARCH ROWS
'--------------------------------------------------------------------------------------------------
FUNCTION GETSEARCHROWS(BYVAL ABSPATH AS STRING, RESULT() AS STRING) AS BOOLEAN
    IF ABSPATH = "" OR UCASE(ABSPATH) = ACTIVEBUFFERABSPATH() THEN
        REDIM RESULT(UBOUND(BUFFERTEXT))
        FOR ROW AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
            RESULT(ROW) = BUFFERTEXT(ROW)
        NEXT ROW
        RETURN TRUE
    END IF
    DIM BUFFERINDEX AS INTEGER = FINDBUFFERBYPATH(ABSPATH)
    IF BUFFERINDEX >= 0 THEN
        RETURN DESERIALIZESTRINGARRAY(OPENBUFFERS(BUFFERINDEX).TEXTROWS, _
                                      OPENBUFFERS(BUFFERINDEX).TEXTROWCOUNT, RESULT())
    END IF
    DIM FILEFORMAT AS STRING
    RETURN READFILEBUFFER(ABSPATH, FILEFORMAT, RESULT())
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                        COLLECT DECLARATIONS FROM INCLUDED ROW
'--------------------------------------------------------------------------------------------------
SUB COLLECTINCLUDEDROWIDENTIFIERS(BYREF ROWTEXT AS STRING, BYREF INENUM AS BOOLEAN)
    COLLECTROWDECLAREDIDENTIFIERS(ROWTEXT, DECLAREDTYPENAMES, INENUM, TRUE)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                              RESOLVE IDENTIFIER CACHE INCLUDE
'--------------------------------------------------------------------------------------------------
FUNCTION RESOLVEIDENTIFIERCACHEINCLUDE(BYVAL INCLUDENAME AS STRING, _
                                       BYVAL SOURCEDIRECTORY AS STRING) AS STRING
    DIM FAILUREKEY AS STRING = UCASE(SOURCEDIRECTORY) & CHR(1) & UCASE(INCLUDENAME)
    IF STRINGHASHSETCONTAINS(FAILUREKEY, KNOWNIDENTIFIERFAILEDINCLUDEKEYS(), _
                            KNOWNIDENTIFIERFAILEDINCLUDESLOTS()) THEN RETURN ""
    DIM INCLUDEPATH AS STRING = RESOLVEINCLUDE(INCLUDENAME, SOURCEDIRECTORY)
    IF INCLUDEPATH = "" ANDALSO NOT PATHSEARCHCANCELLED THEN
        ADDSTRINGHASHSET(FAILUREKEY, KNOWNIDENTIFIERFAILEDINCLUDEKEYS(), _
                         KNOWNIDENTIFIERFAILEDINCLUDESLOTS(), _
                         KNOWNIDENTIFIERFAILEDINCLUDECOUNT, _
                         KNOWNIDENTIFIERFAILEDINCLUDECAPACITY)
    END IF
    RETURN INCLUDEPATH
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                       ACTIVE SOURCE DIRECTORY
'--------------------------------------------------------------------------------------------------
FUNCTION ACTIVESOURCEDIRECTORY() AS STRING
    DIM ABSPATH AS STRING = ACTIVEBUFFERABSPATH()
    IF ABSPATH <> "" THEN RETURN LEFT(ABSPATH, INSTRREV(ABSPATH, "\") - 1)
    RETURN FILEPATH
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             COLLECT INCLUDED IDENTIFIER GRAPH
'--------------------------------------------------------------------------------------------------
FUNCTION COLLECTINCLUDEIDENTIFIERGRAPH(BYVAL INCLUDENAME AS STRING, _
                                       BYVAL SOURCEDIRECTORY AS STRING) AS BOOLEAN
    PATHSEARCHCANCELLED = FALSE
    INCLUDECACHESTATUSITEM = ""
    IF NOT UPDATEINCLUDECACHESTATUS(INCLUDENAME) THEN RETURN FALSE
    DIM ROOTPATH AS STRING = RESOLVEIDENTIFIERCACHEINCLUDE(INCLUDENAME, SOURCEDIRECTORY)
    IF ROOTPATH = "" THEN RETURN FALSE
    DIM ROOTKEY AS STRING = UCASE(ROOTPATH)
    IF STRINGHASHSETCONTAINS(ROOTKEY, KNOWNIDENTIFIERINCLUDEPATHKEYS(), _
                            KNOWNIDENTIFIERINCLUDEPATHSLOTS()) THEN RETURN TRUE
    DIM QUEUECAPACITY AS INTEGER = 64
    DIM QUEUE() AS STRING : REDIM QUEUE(QUEUECAPACITY - 1)
    DIM QUEUECOUNT AS INTEGER
    ADDSTRINGHASHSET(ROOTKEY, KNOWNIDENTIFIERINCLUDEPATHKEYS(), _
                     KNOWNIDENTIFIERINCLUDEPATHSLOTS(), _
                     KNOWNIDENTIFIERINCLUDEPATHCOUNT, _
                     KNOWNIDENTIFIERINCLUDEPATHCAPACITY)
    QUEUE(QUEUECOUNT) = ROOTPATH
    QUEUECOUNT += 1
    DIM QUEUEINDEX AS INTEGER
    DIM COLLECTIONCANCELLED AS BOOLEAN
    DO WHILE QUEUEINDEX < QUEUECOUNT
        IF NOT UPDATEINCLUDECACHESTATUS(QUEUE(QUEUEINDEX)) THEN
            COLLECTIONCANCELLED = TRUE
            EXIT DO
        END IF
        DIM INCLUDEPATH AS STRING = QUEUE(QUEUEINDEX)
        QUEUEINDEX += 1
        DIM ROWS() AS STRING
        IF NOT GETSEARCHROWS(INCLUDEPATH, ROWS()) THEN
            COLLECTIONCANCELLED = TRUE
            EXIT DO
        END IF
        DIM INCLUDEDIRECTORY AS STRING = LEFT(INCLUDEPATH, INSTRREV(INCLUDEPATH, "\") - 1)
        IF UCASE(INCLUDEPATH) <> ACTIVEBUFFERABSPATH() THEN _
            COLLECTORDEREDDECLARATIONS(ROWS(), UBOUND(ROWS), TRUE, FALSE)
        IF PATHSEARCHCANCELLED THEN
            COLLECTIONCANCELLED = TRUE
            EXIT DO
        END IF
        FOR ROW AS INTEGER = 0 TO UBOUND(ROWS)
            IF NOT UPDATEINCLUDECACHESTATUS(INCLUDEPATH) THEN
                COLLECTIONCANCELLED = TRUE
                EXIT FOR
            END IF
            DIM NESTEDINCLUDE AS STRING = PARSEINCLUDE(ROWS(ROW))
            IF NESTEDINCLUDE <> "" THEN
                DIM NESTEDPATH AS STRING = _
                    RESOLVEIDENTIFIERCACHEINCLUDE(NESTEDINCLUDE, INCLUDEDIRECTORY)
                IF NESTEDPATH = "" ANDALSO PATHSEARCHCANCELLED THEN
                    COLLECTIONCANCELLED = TRUE
                    EXIT FOR
                END IF
                IF NESTEDPATH = "" THEN
                    COLLECTIONCANCELLED = TRUE
                    EXIT FOR
                ELSE
                    DIM NESTEDKEY AS STRING = UCASE(NESTEDPATH)
                    IF ADDSTRINGHASHSET(NESTEDKEY, KNOWNIDENTIFIERINCLUDEPATHKEYS(), _
                                        KNOWNIDENTIFIERINCLUDEPATHSLOTS(), _
                                        KNOWNIDENTIFIERINCLUDEPATHCOUNT, _
                                        KNOWNIDENTIFIERINCLUDEPATHCAPACITY) THEN
                        IF QUEUECOUNT >= QUEUECAPACITY THEN
                            QUEUECAPACITY *= 2
                            REDIM PRESERVE QUEUE(QUEUECAPACITY - 1)
                        END IF
                        QUEUE(QUEUECOUNT) = NESTEDPATH
                        QUEUECOUNT += 1
                    END IF
                END IF
            END IF
        NEXT ROW
        IF COLLECTIONCANCELLED THEN EXIT DO
    LOOP
    IF COLLECTIONCANCELLED THEN
        KNOWNIDENTIFIERINCLUDEPATHCAPACITY = 64
        REDIM KNOWNIDENTIFIERINCLUDEPATHKEYS(KNOWNIDENTIFIERINCLUDEPATHCAPACITY - 1)
        REDIM KNOWNIDENTIFIERINCLUDEPATHSLOTS(255)
        KNOWNIDENTIFIERINCLUDEPATHCOUNT = 0
        RETURN FALSE
    END IF
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                COLLECT ACTIVE BUFFER INCLUDES
'--------------------------------------------------------------------------------------------------
FUNCTION COLLECTBUFFERINCLUDEIDENTIFIERS() AS BOOLEAN
    IF NOT SYNTAXHIGHLIGHTINGENABLED() THEN RETURN FALSE
    DIM SOURCEDIRECTORY AS STRING = ACTIVESOURCEDIRECTORY()
    FOR ROW AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
        DIM INCLUDENAME AS STRING = PARSEINCLUDE(BUFFERTEXT(ROW))
        IF INCLUDENAME <> "" THEN
            IF NOT COLLECTINCLUDEIDENTIFIERGRAPH(INCLUDENAME, SOURCEDIRECTORY) THEN RETURN FALSE
        END IF
        IF PATHSEARCHCANCELLED THEN RETURN FALSE
    NEXT ROW
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 REBUILD IDENTIFIER CACHE FILE
'--------------------------------------------------------------------------------------------------
SUB REBUILDIDENTIFIERCACHEFILE()
    IF NOT SYNTAXHIGHLIGHTINGENABLED() THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    IF IDENTIFIERCACHESYNCPENDING THEN SYNCHRONIZEACTIVEIDENTIFIERCACHE()
    DIM CACHEFILEEXISTED AS BOOLEAN = FILEPATHISFILE(IDENTIFIERCACHEFILEPATH())
    IF NOT LOADIDENTIFIERCACHEFILE() ANDALSO CACHEFILEEXISTED THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    DIM SIGNATURE AS STRING = CURRENTDIRECTINCLUDESIGNATURE()
    IF NOT COLLECTANDPERSISTACTIVEIDENTIFIERCACHE(SIGNATURE) THEN _
        MESSAGEBEEP(MB_ICONEXCLAMATION)
    IF IDENTIFIERCOMPLETIONENABLED THEN
        INVALIDATEACTIVEIDENTIFIERCOLLECTION()
        REBUILDKNOWNIDENTIFIERSATCURSOR()
    ELSE
        DEACTIVATEIDENTIFIERCACHE()
    END IF
    INCLUDEIDENTIFIERCOLLECTIONPENDING = FALSE
    DRAININCLUDECACHEKEYS()
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                           COLLECT COMPLETED INCLUDE STATEMENT
'--------------------------------------------------------------------------------------------------
SUB COLLECTCOMPLETEDINCLUDEIDENTIFIERS(BYVAL ROW AS INTEGER)
    IF NOT IDENTIFIERCOMPLETIONENABLED OR NOT SYNTAXHIGHLIGHTINGENABLED() THEN EXIT SUB
    IF KNOWNIDENTIFIERSBUFFERID <> ACTIVEBUFFERID() THEN EXIT SUB
    IF ROW < 0 OR ROW > UBOUND(BUFFERTEXT) THEN EXIT SUB
    DIM INCLUDENAME AS STRING = PARSEINCLUDE(BUFFERTEXT(ROW))
    IF INCLUDENAME = "" THEN EXIT SUB
    IF NOT COLLECTINCLUDEIDENTIFIERGRAPH(INCLUDENAME, ACTIVESOURCEDIRECTORY()) THEN _
        MESSAGEBEEP(MB_ICONEXCLAMATION)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          IDENTIFIER AT CURSOR
'--------------------------------------------------------------------------------------------------
FUNCTION IDENTIFIERATCURSOR(BYREF IDENTIFIERSTARTCOL AS INTEGER) AS STRING
    DIM ROWTEXT AS STRING = BUFFERTEXT(BUFFERROW)
    IF ROWTEXT = "" THEN RETURN ""
    DIM CHARACTERINDEX AS INTEGER = BUFFERCOL
    IF CHARACTERINDEX >= LEN(ROWTEXT) THEN CHARACTERINDEX = LEN(ROWTEXT) - 1
    IF CHARACTERCLASS(MID(ROWTEXT, CHARACTERINDEX + 1, 1)) <> CHARACTERWORD THEN RETURN ""
    DIM FIRSTCHARACTER AS INTEGER
    DIM LASTCHARACTER AS INTEGER
    WORDSPANAT(ROWTEXT, CHARACTERINDEX, FIRSTCHARACTER, LASTCHARACTER)
    IDENTIFIERSTARTCOL = FIRSTCHARACTER
    RETURN MID(ROWTEXT, FIRSTCHARACTER + 1, LASTCHARACTER - FIRSTCHARACTER)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                           SELECTED IDENTIFIER
'--------------------------------------------------------------------------------------------------
FUNCTION SELECTEDIDENTIFIER() AS STRING
    IF NOT SELECTING OR SELECTMODE <> "LIN" OR SELECTTOP <> SELECTBOTTOM THEN RETURN ""
    DIM IDENTIFIER AS STRING = GETSELECTEDTEXT()
    IF IDENTIFIER = "" THEN RETURN ""
    IF INSTR("0123456789", LEFT(IDENTIFIER, 1)) > 0 THEN RETURN ""
    FOR CHARACTERINDEX AS INTEGER = 1 TO LEN(IDENTIFIER)
        IF CHARACTERCLASS(MID(IDENTIFIER, CHARACTERINDEX, 1)) <> CHARACTERWORD THEN RETURN ""
    NEXT CHARACTERINDEX
    RETURN IDENTIFIER
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                             DEFINITION COLUMN
'--------------------------------------------------------------------------------------------------
FUNCTION DEFINITIONCOLUMN(BYVAL ROWTEXT AS STRING, BYVAL IDENTIFIER AS STRING) AS INTEGER
    DIM TEXT AS STRING = UCASE(LTRIM(ROWTEXT))
    DIM COMMENTPOSITION AS INTEGER = INSTR(TEXT, "'")
    IF COMMENTPOSITION > 0 THEN TEXT = LEFT(TEXT, COMMENTPOSITION - 1)
    TEXT = RTRIM(TEXT)
    IF TEXT = "" THEN RETURN -1
    DIM SEARCHIDENTIFIER AS STRING = UCASE(IDENTIFIER)
    DIM POSITION AS INTEGER = INSTR(TEXT, SEARCHIDENTIFIER)
    DO WHILE POSITION > 0
        DIM LEFTVALID AS BOOLEAN = POSITION = 1 OR _
            CHARACTERCLASS(MID(TEXT, POSITION - 1, 1)) <> CHARACTERWORD
        DIM RIGHTPOSITION AS INTEGER = POSITION + LEN(SEARCHIDENTIFIER)
        DIM RIGHTVALID AS BOOLEAN = RIGHTPOSITION > LEN(TEXT) OR _
            CHARACTERCLASS(MID(TEXT, RIGHTPOSITION, 1)) <> CHARACTERWORD
        IF LEFTVALID AND RIGHTVALID THEN
            DIM BEFORETEXT AS STRING = RTRIM(LEFT(TEXT, POSITION - 1))
            DO
                DIM CHANGED AS BOOLEAN
                FOR PREFIXINDEX AS INTEGER = 0 TO 3
                    DIM PREFIX AS STRING
                    SELECT CASE PREFIXINDEX
                        CASE 0: PREFIX = "PUBLIC "
                        CASE 1: PREFIX = "PRIVATE "
                        CASE 2: PREFIX = "STATIC "
                        CASE 3: PREFIX = "DECLARE "
                    END SELECT
                    IF LEFT(BEFORETEXT, LEN(PREFIX)) = PREFIX THEN
                        BEFORETEXT = LTRIM(MID(BEFORETEXT, LEN(PREFIX) + 1))
                        CHANGED = TRUE
                        EXIT FOR
                    END IF
                NEXT PREFIXINDEX
                IF NOT CHANGED THEN EXIT DO
            LOOP
            IF BEFORETEXT = "#DEFINE" OR BEFORETEXT = "SUB" OR BEFORETEXT = "FUNCTION" OR _
               BEFORETEXT = "TYPE" OR BEFORETEXT = "ENUM" OR BEFORETEXT = "UNION" OR _
               BEFORETEXT = "CONST" OR BEFORETEXT = "DIM" OR BEFORETEXT = "DIM SHARED" OR _
               BEFORETEXT = "REDIM" OR BEFORETEXT = "REDIM SHARED" THEN
                RETURN LEN(ROWTEXT) - LEN(LTRIM(ROWTEXT)) + POSITION - 1
            END IF
        END IF
        POSITION = INSTR(POSITION + 1, TEXT, SEARCHIDENTIFIER)
    LOOP
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      APPEND DEFINITION RESULT
'--------------------------------------------------------------------------------------------------
SUB APPENDDEFINITIONRESULT(RESULTS() AS DEFINITIONRESULTTYPE, BYREF RESULTCOUNT AS INTEGER, _
                           BYVAL ABSPATH AS STRING, BYVAL ROW AS INTEGER, BYVAL COL AS INTEGER, _
                           BYVAL ROWTEXT AS STRING)
    FOR RESULTINDEX AS INTEGER = 0 TO RESULTCOUNT - 1
        IF UCASE(RESULTS(RESULTINDEX).FILEPATH) = UCASE(ABSPATH) AND _
           RESULTS(RESULTINDEX).BUFFERROW = ROW AND RESULTS(RESULTINDEX).BUFFERCOL = COL THEN _
            EXIT SUB
    NEXT RESULTINDEX
    IF RESULTCOUNT > 0 THEN REDIM PRESERVE RESULTS(RESULTCOUNT)
    RESULTS(RESULTCOUNT).FILEPATH = ABSPATH
    RESULTS(RESULTCOUNT).BUFFERROW = ROW
    RESULTS(RESULTCOUNT).BUFFERCOL = COL
    DIM DISPLAYFILE AS STRING = ABSPATH
    IF DISPLAYFILE = "" THEN
        DISPLAYFILE = "UNNAMED"
    ELSE
        DISPLAYFILE = MID(DISPLAYFILE, INSTRREV(DISPLAYFILE, "\") + 1)
    END IF
    RESULTS(RESULTCOUNT).DISPLAYTEXT = _
        DISPLAYFILE & ":" & LTRIM(STR(ROW + 1)) & "  " & TRIM(ROWTEXT)
    RESULTCOUNT += 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        APPEND MISSING INCLUDE
'--------------------------------------------------------------------------------------------------
SUB APPENDMISSINGINCLUDE(MISSING() AS MISSINGINCLUDETYPE, BYREF MISSINGCOUNT AS INTEGER, _
                         BYVAL INCLUDENAME AS STRING, BYVAL SOURCEDIRECTORY AS STRING)
    FOR MISSINGINDEX AS INTEGER = 0 TO MISSINGCOUNT - 1
        IF UCASE(MISSING(MISSINGINDEX).INCLUDENAME) = UCASE(INCLUDENAME) THEN EXIT SUB
    NEXT MISSINGINDEX
    IF MISSINGCOUNT > 0 THEN REDIM PRESERVE MISSING(MISSINGCOUNT)
    MISSING(MISSINGCOUNT).INCLUDENAME = INCLUDENAME
    MISSING(MISSINGCOUNT).SOURCEDIRECTORY = SOURCEDIRECTORY
    MISSINGCOUNT += 1
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        SCAN DEFINITION SOURCE
'--------------------------------------------------------------------------------------------------
SUB SCANDEFINITIONSOURCE(BYVAL ABSPATH AS STRING, BYVAL IDENTIFIER AS STRING, _
                         RESULTS() AS DEFINITIONRESULTTYPE, BYREF RESULTCOUNT AS INTEGER, _
                         QUEUE() AS STRING, BYREF QUEUECOUNT AS INTEGER, _
                         MISSING() AS MISSINGINCLUDETYPE, BYREF MISSINGCOUNT AS INTEGER)
    DIM ROWS() AS STRING
    IF NOT GETSEARCHROWS(ABSPATH, ROWS()) THEN EXIT SUB
    DIM SOURCEDIRECTORY AS STRING
    IF ABSPATH = "" THEN
        SOURCEDIRECTORY = FILEPATH
    ELSE
        SOURCEDIRECTORY = LEFT(ABSPATH, INSTRREV(ABSPATH, "\") - 1)
    END IF
    FOR ROW AS INTEGER = 0 TO UBOUND(ROWS)
        DIM DEFINITIONCOL AS INTEGER = DEFINITIONCOLUMN(ROWS(ROW), IDENTIFIER)
        IF DEFINITIONCOL >= 0 THEN _
            APPENDDEFINITIONRESULT(RESULTS(), RESULTCOUNT, ABSPATH, ROW, DEFINITIONCOL, ROWS(ROW))
        DIM INCLUDENAME AS STRING = PARSEINCLUDE(ROWS(ROW))
        IF INCLUDENAME <> "" THEN
            DIM INCLUDEPATH AS STRING = RESOLVEINCLUDE(INCLUDENAME, SOURCEDIRECTORY)
            IF INCLUDEPATH <> "" THEN
                APPENDUNIQUESTRING(QUEUE(), QUEUECOUNT, INCLUDEPATH)
            ELSE
                APPENDMISSINGINCLUDE(MISSING(), MISSINGCOUNT, INCLUDENAME, SOURCEDIRECTORY)
            END IF
        END IF
    NEXT ROW
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                        POSITION AT DEFINITION
'--------------------------------------------------------------------------------------------------
SUB POSITIONATDEFINITION(BYVAL ROW AS INTEGER, BYVAL COL AS INTEGER, _
                         BYVAL IDENTIFIERLENGTH AS INTEGER, BYVAL SELECTRESULT AS BOOLEAN)
    CLEARSELECTION()
    TARGETCOL = COL
    SCROLLTO(ROW - (VISIBLEROWS \ 2), ROW)
    IF SELECTRESULT THEN
        SELECTMODE = "LIN"
        SELECTLINE = FALSE
        SELECTING = TRUE
        SELANCHORROW = ROW
        SELANCHORCOL = COL
        BUFFERROW = ROW
        BUFFERCOL = COL + IDENTIFIERLENGTH
        UPDATESELECTION()
    ELSE
        BUFFERCOL = COL
    END IF
    TARGETCOL = BUFFERCOL
    REVEALCURSORHORIZONTALLY()
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                              GO TO DEFINITION
'--------------------------------------------------------------------------------------------------
FUNCTION GOTODEFINITION() AS BOOLEAN
    DIM IDENTIFIER AS STRING = SELECTEDIDENTIFIER()
    DIM USEDPRESELECTION AS BOOLEAN = (IDENTIFIER <> "")
    DIM IDENTIFIERSTARTCOL AS INTEGER
    DIM IDENTIFIERROW AS INTEGER = BUFFERROW
    IF USEDPRESELECTION THEN
        IDENTIFIERROW = SELECTTOP
        IDENTIFIERSTARTCOL = SELECTLEFT
    ELSE
        IDENTIFIER = IDENTIFIERATCURSOR(IDENTIFIERSTARTCOL)
    END IF
    IF IDENTIFIER = "" THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    DIM ORIGINBUFFERID AS ULONGINT = OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    DIM ORIGINPATH AS STRING = ACTIVEBUFFERABSPATH()
    DIM QUEUE() AS STRING : REDIM QUEUE(0)
    DIM QUEUECOUNT AS INTEGER
    APPENDUNIQUESTRING(QUEUE(), QUEUECOUNT, ORIGINPATH)
    IF ORIGINPATH = "" THEN
        QUEUE(0) = ""
        QUEUECOUNT = 1
    END IF
    DIM VISITED() AS STRING : REDIM VISITED(0)
    DIM VISITEDCOUNT AS INTEGER
    DIM RESULTS() AS DEFINITIONRESULTTYPE : REDIM RESULTS(0)
    DIM RESULTCOUNT AS INTEGER
    DIM MISSING() AS MISSINGINCLUDETYPE : REDIM MISSING(0)
    DIM MISSINGCOUNT AS INTEGER
    DIM QUEUEINDEX AS INTEGER
    DO WHILE QUEUEINDEX < QUEUECOUNT
        DIM SEARCHFILE AS STRING = QUEUE(QUEUEINDEX)
        QUEUEINDEX += 1
        DIM VISITEDKEY AS STRING = SEARCHFILE
        IF VISITEDKEY = "" THEN VISITEDKEY = "<ACTIVE>"
        IF NOT STRINGARRAYCONTAINS(VISITED(), VISITEDCOUNT, VISITEDKEY) THEN
            APPENDUNIQUESTRING(VISITED(), VISITEDCOUNT, VISITEDKEY)
            SCANDEFINITIONSOURCE(SEARCHFILE, IDENTIFIER, RESULTS(), RESULTCOUNT, _
                                 QUEUE(), QUEUECOUNT, MISSING(), MISSINGCOUNT)
        END IF
    LOOP
    IF MISSINGCOUNT > 0 THEN
        DIM MISSINGSUMMARY AS STRING = "  COULD NOT FIND INCLUDE"
        IF MISSINGCOUNT <> 1 THEN MISSINGSUMMARY &= "S"
        MISSINGSUMMARY &= ": "
        FOR MISSINGINDEX AS INTEGER = 0 TO MISSINGCOUNT - 1
            IF MISSINGINDEX > 0 THEN MISSINGSUMMARY &= "; "
            MISSINGSUMMARY &= MISSING(MISSINGINDEX).INCLUDENAME
        NEXT MISSINGINDEX
        MISSINGSUMMARY &= ". ENTER TO CONTINUE: "
        PROMPT(MISSINGSUMMARY)
    END IF
    IF RESULTCOUNT = 0 THEN
        PROMPT("  DEFINITION NOT FOUND: " & IDENTIFIER & ". ENTER TO CONTINUE: ")
        RETURN FALSE
    END IF
    DIM SELECTEDRESULT AS INTEGER
    IF RESULTCOUNT = 1 THEN
        SELECTEDRESULT = 0
    ELSE
        DIM ITEMS() AS STRING : REDIM ITEMS(RESULTCOUNT - 1)
        DIM BOXWIDTH AS INTEGER = 20
        FOR RESULTINDEX AS INTEGER = 0 TO RESULTCOUNT - 1
            ITEMS(RESULTINDEX) = LTRIM(STR(RESULTINDEX + 1)) & ": " & _
                                 RESULTS(RESULTINDEX).DISPLAYTEXT
            IF LEN(ITEMS(RESULTINDEX)) + 2 > BOXWIDTH THEN BOXWIDTH = LEN(ITEMS(RESULTINDEX)) + 2
        NEXT RESULTINDEX
        IF BOXWIDTH > SCREENCOLS THEN BOXWIDTH = SCREENCOLS
        DIM CURSORSCREENROW AS INTEGER = BUFFERROW - BUFFERTOP + 2
        DIM IDENTIFIERSCREENROW AS INTEGER = IDENTIFIERROW - BUFFERTOP + 2
        IF IDENTIFIERSCREENROW < 1 THEN IDENTIFIERSCREENROW = 1
        IF IDENTIFIERSCREENROW > SCREENROWS THEN IDENTIFIERSCREENROW = SCREENROWS
        DIM IDENTIFIERSCREENCOL AS INTEGER = GUTTERCOLS + IDENTIFIERSTARTCOL - BUFFERLEFT
        IF IDENTIFIERSCREENCOL < GUTTERCOLS THEN IDENTIFIERSCREENCOL = GUTTERCOLS
        DIM ROOMBELOWIDENTIFIER AS INTEGER = SCREENROWS - IDENTIFIERSCREENROW
        IF CURSORSCREENROW > IDENTIFIERSCREENROW THEN _
            ROOMBELOWIDENTIFIER = CURSORSCREENROW - IDENTIFIERSCREENROW - 1
        DIM ROOMABOVEIDENTIFIER AS INTEGER = IDENTIFIERSCREENROW - 1
        IF CURSORSCREENROW < IDENTIFIERSCREENROW THEN _
            ROOMABOVEIDENTIFIER = IDENTIFIERSCREENROW - CURSORSCREENROW - 1
        DIM BOXHEIGHT AS INTEGER = RESULTCOUNT
        DIM BOXROW AS INTEGER
        IF BOXHEIGHT <= ROOMBELOWIDENTIFIER THEN
            BOXROW = IDENTIFIERSCREENROW + 1
        ELSEIF ROOMABOVEIDENTIFIER > 0 THEN
            IF BOXHEIGHT > ROOMABOVEIDENTIFIER THEN BOXHEIGHT = ROOMABOVEIDENTIFIER
            BOXROW = IDENTIFIERSCREENROW - BOXHEIGHT
        ELSE
            IF BOXHEIGHT > ROOMBELOWIDENTIFIER THEN BOXHEIGHT = ROOMBELOWIDENTIFIER
            BOXROW = IDENTIFIERSCREENROW + 1
        END IF
        IF BOXHEIGHT < 1 THEN
            BOXHEIGHT = 1
            IF CURSORSCREENROW < SCREENROWS ANDALSO _
               CURSORSCREENROW + 1 <> IDENTIFIERSCREENROW THEN
                BOXROW = CURSORSCREENROW + 1
            ELSE
                BOXROW = CURSORSCREENROW - 1
            END IF
        END IF
        DIM SELECTEDITEMNAME AS STRING
        DIM FOLLOWUPKEY AS STRING
        DIM INPUTTEXT AS STRING
        SCROLLBOX(BOXROW, IDENTIFIERSCREENCOL, _
                  BOXWIDTH, BOXHEIGHT, ITEMS(), SELECTEDITEMNAME, FOLLOWUPKEY, INPUTTEXT, 1)
        REDRAWALL()
        IF SELECTEDITEMNAME = "" THEN RETURN FALSE
        DIM SEPARATOR AS INTEGER = INSTR(SELECTEDITEMNAME, ":")
        IF SEPARATOR = 0 THEN RETURN FALSE
        SELECTEDRESULT = VALINT(LEFT(SELECTEDITEMNAME, SEPARATOR - 1)) - 1
        IF SELECTEDRESULT < 0 OR SELECTEDRESULT >= RESULTCOUNT THEN RETURN FALSE
    END IF
    DIM TARGETPATH AS STRING = RESULTS(SELECTEDRESULT).FILEPATH
    IF TARGETPATH <> "" AND UCASE(TARGETPATH) <> ACTIVEBUFFERABSPATH() THEN
        DIM TARGETBUFFERINDEX AS INTEGER = FINDBUFFERBYPATH(TARGETPATH)
        IF TARGETBUFFERINDEX >= 0 THEN
            IF NOT SWITCHBUFFERINDEX(TARGETBUFFERINDEX) THEN RETURN FALSE
        ELSEIF NOT LOADFILE(TARGETPATH, TRUE, TRUE) THEN
            FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
                IF OPENBUFFERS(BUFFERINDEX).BUFFERID = ORIGINBUFFERID THEN
                    RESTOREBUFFERINDEX(BUFFERINDEX)
                    EXIT FOR
                END IF
            NEXT BUFFERINDEX
            REDRAWALL()
            RETURN FALSE
        END IF
    END IF
    POSITIONATDEFINITION(RESULTS(SELECTEDRESULT).BUFFERROW, RESULTS(SELECTEDRESULT).BUFFERCOL, _
                         LEN(IDENTIFIER), USEDPRESELECTION)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                     SAVE FILE
'--------------------------------------------------------------------------------------------------
FUNCTION SAVEFILE() AS BOOLEAN
    IF BUFFERREADONLY THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    DIM ORIGINALFILEPATH AS STRING = FILEPATH
    DIM SAVEAS AS BOOLEAN = (FILENAME = "")
    DIM SAVEPATHNAME AS STRING
    IF SAVEAS THEN
        SAVEPATHNAME = PROMPT("  SAVE FILE: ", TRUE)
    ELSE
        SAVEPATHNAME = FILENAME
    END IF
    IF SAVEPATHNAME = "" THEN
        FILEPATH = ORIGINALFILEPATH
        RETURN FALSE
    END IF
    IF NOT ISVALIDFILETYPE(SAVEPATHNAME) THEN
        FILEPATH = ORIGINALFILEPATH
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        REDRAWALL()
        RETURN FALSE
    END IF
    DIM ABSPATH AS STRING = GETABSPATH(SAVEPATHNAME, FALSE, TRUE)
    IF ABSPATH = "" THEN
        FILEPATH = ORIGINALFILEPATH
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        REDRAWALL()
        RETURN FALSE
    END IF
    DIM SAVEATTRIBUTES AS DWORD = GETFILEATTRIBUTESA(STRPTR(ABSPATH))
    IF SAVEAS AND SAVEATTRIBUTES <> &HFFFFFFFF THEN
        DIM CONFIRMATION AS STRING = PROMPT("  FILE EXISTS. 'OK' TO OVERWRITE: ")
        IF UCASE(CONFIRMATION) <> "OK" THEN
            FILEPATH = ORIGINALFILEPATH
            REDRAWALL()
            RETURN FALSE
        END IF
    END IF
    DRAWWAITSTATUS("SAVING FILE...")
    DIM FILEHANDLE AS INTEGER = FREEFILE
    IF OPEN(ABSPATH FOR OUTPUT ENCODING FILEENCODING AS #FILEHANDLE) <> 0 THEN
        FILEPATH = ORIGINALFILEPATH
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        REDRAWALL()
        RETURN FALSE
    END IF
    FILEPATH = UCASE(LEFT(ABSPATH, INSTRREV(ABSPATH, "\") - 1))
    FILENAME = UCASE(MID(ABSPATH, INSTRREV(ABSPATH, "\") + 1))
    DIM ROW AS LONG = 0
    DO WHILE ROW < UBOUND(BUFFERTEXT)
        PRINT #FILEHANDLE, BUFFERTEXT(ROW)
        ROW += 1
    LOOP
    IF BUFFERTEXT(ROW) <> "" THEN
        PRINT #FILEHANDLE, BUFFERTEXT(ROW)
    END IF
    CLOSE #FILEHANDLE
    FILECHANGED = FALSE
    ENDTYPINGTRANSACTION()
    SAVEDHISTORYPOSITION = EDITHISTORYPOSITION
    IF ACTIVEBUFFERISVALID() THEN
        WITH OPENBUFFERS(ACTIVEBUFFERINDEX)
            .FILEPATH = FILEPATH
            .FILENAME = FILENAME
            .FILECHANGED = FILECHANGED
            .SAVEDHISTORYPOSITION = SAVEDHISTORYPOSITION
            .TYPINGTRANSACTIONOPEN = TYPINGTRANSACTIONOPEN
        END WITH
    END IF
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                              SAVE ALL BUFFERS
'--------------------------------------------------------------------------------------------------
FUNCTION SAVEALLBUFFERS() AS BOOLEAN
    IF NOT ACTIVEBUFFERISVALID() THEN RETURN FALSE
    IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    DIM ORIGINALBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY THEN CONTINUE FOR
        IF NOT RESTOREBUFFERINDEX(BUFFERINDEX) THEN
            RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX)
            RETURN FALSE
        END IF
        REDRAWALL()
        IF NOT SAVEFILE() THEN
            RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX)
            REDRAWALL()
            RETURN FALSE
        END IF
    NEXT BUFFERINDEX
    IF NOT RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX) THEN RETURN FALSE
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   QUOTE COMMAND-LINE ARGUMENT
'--------------------------------------------------------------------------------------------------
FUNCTION QUOTECOMMANDARGUMENT(BYREF ARGUMENT AS STRING) AS STRING
    RETURN CHR(34) & ARGUMENT & CHR(34)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        FORMAT COMMAND PROGRAM
'--------------------------------------------------------------------------------------------------
FUNCTION FORMATCOMMANDPROGRAM(BYREF PROGRAM AS STRING) AS STRING
    RETURN "powershell.exe -NoProfile -Command ^& " & _
           QUOTECOMMANDARGUMENT(PROGRAM)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             QUOTE POWERSHELL COMMAND ARGUMENT
'--------------------------------------------------------------------------------------------------
FUNCTION QUOTEPOWERSHELLCOMMANDARGUMENT(BYREF ARGUMENT AS STRING) AS STRING
    RETURN CHR(92) & CHR(34) & ARGUMENT & CHR(92) & CHR(34)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          READ COMPILER OUTPUT
'--------------------------------------------------------------------------------------------------
SUB READCOMPILEROUTPUT(BYREF OUTPUTPATH AS STRING)
    LASTCOMPILEROUTPUT = ""
    IF NOT FILEPATHISFILE(OUTPUTPATH) THEN EXIT SUB
    DIM FILEHANDLE AS INTEGER = FREEFILE
    IF OPEN(OUTPUTPATH FOR BINARY ACCESS READ AS #FILEHANDLE) = 0 THEN
        DIM OUTPUTLENGTH AS INTEGER = LOF(FILEHANDLE)
        IF OUTPUTLENGTH > 0 THEN
            LASTCOMPILEROUTPUT = SPACE(OUTPUTLENGTH)
            GET #FILEHANDLE, , LASTCOMPILEROUTPUT
            IF LEFT(LASTCOMPILEROUTPUT, 3) = CHR(239) & CHR(187) & CHR(191) THEN _
                LASTCOMPILEROUTPUT = MID(LASTCOMPILEROUTPUT, 4)
        END IF
        CLOSE #FILEHANDLE
    END IF
    DELETEFILEA(STRPTR(OUTPUTPATH))
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     PARSE COMPILER ERROR LINE
'--------------------------------------------------------------------------------------------------
FUNCTION PARSECOMPILERERRORLINE(BYREF DIAGNOSTICLINE AS STRING, _
                                BYREF ERRORROW AS INTEGER, _
                                BYREF ERRORMESSAGE AS STRING) AS BOOLEAN
    DIM DIAGNOSTICKEY AS STRING = UCASE(DIAGNOSTICLINE)
    DIM ERRORPOSITION AS INTEGER = INSTR(DIAGNOSTICKEY, ") ERROR ")
    IF ERRORPOSITION > 0 THEN
        DIM OPENPOSITION AS INTEGER = INSTRREV(LEFT(DIAGNOSTICLINE, ERRORPOSITION), "(")
        IF OPENPOSITION > 0 THEN
            DIM LOCATIONTEXT AS STRING = _
                MID(DIAGNOSTICLINE, OPENPOSITION + 1, ERRORPOSITION - OPENPOSITION - 1)
            DIM COMMAPOSITION AS INTEGER = INSTR(LOCATIONTEXT, ",")
            IF COMMAPOSITION > 0 THEN LOCATIONTEXT = LEFT(LOCATIONTEXT, COMMAPOSITION - 1)
            LOCATIONTEXT = TRIM(LOCATIONTEXT)
            DIM VALIDLINE AS BOOLEAN = (LOCATIONTEXT <> "")
            FOR CHARACTERINDEX AS INTEGER = 1 TO LEN(LOCATIONTEXT)
                IF MID(LOCATIONTEXT, CHARACTERINDEX, 1) < "0" OR _
                   MID(LOCATIONTEXT, CHARACTERINDEX, 1) > "9" THEN
                    VALIDLINE = FALSE
                    EXIT FOR
                END IF
            NEXT CHARACTERINDEX
            IF VALIDLINE THEN
                ERRORROW = VALINT(LOCATIONTEXT) - 1
                ERRORMESSAGE = TRIM(MID(DIAGNOSTICLINE, ERRORPOSITION + 2))
                RETURN TRUE
            END IF
        END IF
    END IF
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          PARSE COMPILER ERROR
'--------------------------------------------------------------------------------------------------
FUNCTION PARSECOMPILERERROR(BYREF COMPILEROUTPUT AS STRING, BYREF ERRORROW AS INTEGER, _
                            BYREF ERRORMESSAGE AS STRING) AS BOOLEAN
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(COMPILEROUTPUT)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, COMPILEROUTPUT, CHR(10))
        IF LINEEND = 0 THEN LINEEND = LEN(COMPILEROUTPUT) + 1
        DIM DIAGNOSTICLINE AS STRING = _
            RTRIM(MID(COMPILEROUTPUT, LINESTART, LINEEND - LINESTART), CHR(13))
        IF PARSECOMPILERERRORLINE(DIAGNOSTICLINE, ERRORROW, ERRORMESSAGE) THEN RETURN TRUE
        LINESTART = LINEEND + 1
    LOOP
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         SPLIT COMPILER OUTPUT
'--------------------------------------------------------------------------------------------------
SUB SPLITCOMPILEROUTPUT(BYREF COMPILEROUTPUT AS STRING, OUTPUTLINES() AS STRING, _
                        BYREF OUTPUTLINECOUNT AS INTEGER)
    OUTPUTLINECOUNT = 0
    REDIM OUTPUTLINES(0)
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(COMPILEROUTPUT)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, COMPILEROUTPUT, CHR(10))
        IF LINEEND = 0 THEN LINEEND = LEN(COMPILEROUTPUT) + 1
        IF OUTPUTLINECOUNT > 0 THEN REDIM PRESERVE OUTPUTLINES(OUTPUTLINECOUNT)
        OUTPUTLINES(OUTPUTLINECOUNT) = _
            RTRIM(MID(COMPILEROUTPUT, LINESTART, LINEEND - LINESTART), CHR(13))
        OUTPUTLINECOUNT += 1
        LINESTART = LINEEND + 1
    LOOP
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      FIND COMPILER LOG BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION FINDCOMPILERLOGBUFFER() AS INTEGER
    IF COMPILERLOGBUFFERID = 0 THEN RETURN -1
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).BUFFERID = COMPILERLOGBUFFERID ANDALSO _
           OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY THEN RETURN BUFFERINDEX
    NEXT BUFFERINDEX
    COMPILERLOGBUFFERID = 0
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    UPDATE COMPILER LOG BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION UPDATECOMPILERLOGBUFFER() AS BOOLEAN
    DIM OUTPUTLINES() AS STRING
    DIM OUTPUTLINECOUNT AS INTEGER
    SPLITCOMPILEROUTPUT(LASTCOMPILEROUTPUT, OUTPUTLINES(), OUTPUTLINECOUNT)
    IF OUTPUTLINECOUNT = 0 THEN
        REDIM OUTPUTLINES(0)
        OUTPUTLINES(0) = ""
        OUTPUTLINECOUNT = 1
    END IF
    DIM LOGBUFFERINDEX AS INTEGER = FINDCOMPILERLOGBUFFER()
    IF LOGBUFFERINDEX >= 0 THEN
        WITH OPENBUFFERS(LOGBUFFERINDEX)
            .TEXTROWS = SERIALIZESTRINGARRAY(OUTPUTLINES())
            .TEXTROWCOUNT = OUTPUTLINECOUNT
            .SYNTAXSTYLES = ""
            .SYNTAXSTYLECOUNT = 0
            .CACHEDBRACKETPAIRS = ""
            .CACHEDBRACKETPAIRCOUNT = 0
            .SYNTAXCACHEVALID = FALSE
            .FILEENCODING = "UTF-8"
            .FILECHANGED = FALSE
            .BUFFERREADONLY = TRUE
            .BUFFERTOP = 0
            .BUFFERLEFT = 0
            .BUFFERROW = 0
            .BUFFERCOL = 0
            .TARGETCOL = 0
            .SELECTING = FALSE
            .SELECTLINE = FALSE
            .SELECTCHANGED = FALSE
            .SELECTTOP = 0
            .SELECTLEFT = 0
            .SELECTBOTTOM = 0
            .SELECTRIGHT = 0
            .SELANCHORROW = 0
            .SELANCHORCOL = 0
        END WITH
        RETURN TRUE
    END IF
    DIM ORIGINALBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    IF ACTIVEBUFFERISVALID() THEN
        IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    END IF
    RESETBUFFERWORKINGSTATE()
    REDIM BUFFERTEXT(OUTPUTLINECOUNT - 1)
    FOR LINEINDEX AS INTEGER = 0 TO OUTPUTLINECOUNT - 1
        BUFFERTEXT(LINEINDEX) = OUTPUTLINES(LINEINDEX)
    NEXT LINEINDEX
    FILEPATH = ""
    FILENAME = "LOG PAGE"
    FILEENCODING = "UTF-8"
    BUFFERREADONLY = TRUE
    IF NOT APPENDCURRENTBUFFER() THEN
        IF ORIGINALBUFFERINDEX >= 0 THEN RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX)
        RETURN FALSE
    END IF
    COMPILERLOGBUFFERID = ACTIVEBUFFERID()
    IF ORIGINALBUFFERINDEX >= 0 THEN
        IF NOT RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX) THEN RETURN FALSE
    END IF
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        OPEN COMPILER LOG PAGE
'--------------------------------------------------------------------------------------------------
FUNCTION OPENCOMPILERLOG() AS BOOLEAN
    DIM LOGBUFFERINDEX AS INTEGER = FINDCOMPILERLOGBUFFER()
    IF LOGBUFFERINDEX < 0 THEN
        IF NOT UPDATECOMPILERLOGBUFFER() THEN RETURN FALSE
        LOGBUFFERINDEX = FINDCOMPILERLOGBUFFER()
    END IF
    IF LOGBUFFERINDEX < 0 THEN RETURN FALSE
    RETURN SWITCHBUFFERINDEX(LOGBUFFERINDEX)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                            POSITION COMPILER OUTPUT SCROLLBOX
'--------------------------------------------------------------------------------------------------
SUB POSITIONCOMPILEROUTPUTSCROLLBOX(BYVAL REQUESTHEIGHT AS INTEGER, _
                                    BYREF BOXROW AS INTEGER, BYREF BOXHEIGHT AS INTEGER)
    DIM EDITORBOTTOM AS INTEGER = SCREENROWS - 1
    IF EDITORBOTTOM < 1 THEN EDITORBOTTOM = SCREENROWS
    DIM CURSORSCREENROW AS INTEGER = BUFFERROW - BUFFERTOP + 2
    IF CURSORSCREENROW < 1 THEN CURSORSCREENROW = 1
    IF CURSORSCREENROW > EDITORBOTTOM THEN CURSORSCREENROW = EDITORBOTTOM
    DIM ROOMABOVE AS INTEGER = CURSORSCREENROW - 1
    DIM ROOMBELOW AS INTEGER = EDITORBOTTOM - CURSORSCREENROW
    DIM AVAILABLEHEIGHT AS INTEGER = IIF(ROOMBELOW > ROOMABOVE, ROOMBELOW, ROOMABOVE)
    BOXHEIGHT = REQUESTHEIGHT
    IF BOXHEIGHT > 15 THEN BOXHEIGHT = 15
    IF BOXHEIGHT > AVAILABLEHEIGHT THEN BOXHEIGHT = AVAILABLEHEIGHT
    IF BOXHEIGHT < 1 THEN BOXHEIGHT = 1
    IF ROOMBELOW >= BOXHEIGHT THEN
        BOXROW = CURSORSCREENROW + 1
    ELSE
        BOXROW = CURSORSCREENROW - BOXHEIGHT
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                SHOW COMPILER OUTPUT SCROLLBOX
'--------------------------------------------------------------------------------------------------
SUB SHOWCOMPILEROUTPUTSCROLLBOX(OUTPUTLINES() AS STRING)
    DIM BOXWIDTH AS INTEGER = 20
    FOR LINEINDEX AS INTEGER = LBOUND(OUTPUTLINES) TO UBOUND(OUTPUTLINES)
        IF LEN(OUTPUTLINES(LINEINDEX)) + 2 > BOXWIDTH THEN _
            BOXWIDTH = LEN(OUTPUTLINES(LINEINDEX)) + 2
    NEXT LINEINDEX
    IF BOXWIDTH > SCREENCOLS THEN BOXWIDTH = SCREENCOLS
    DIM REQUESTHEIGHT AS INTEGER = UBOUND(OUTPUTLINES) - LBOUND(OUTPUTLINES) + 1
    DIM SELECTEDITEM AS INTEGER = LBOUND(OUTPUTLINES)
    FOR LINEINDEX AS INTEGER = LBOUND(OUTPUTLINES) TO UBOUND(OUTPUTLINES)
        DIM ERRORROW AS INTEGER
        DIM ERRORMESSAGE AS STRING
        IF PARSECOMPILERERRORLINE(OUTPUTLINES(LINEINDEX), ERRORROW, ERRORMESSAGE) THEN
            SELECTEDITEM = LINEINDEX
            EXIT FOR
        END IF
    NEXT LINEINDEX
    DIM FIRSTVISIBLE AS INTEGER = LBOUND(OUTPUTLINES)
    DIM BOXROW AS INTEGER
    DIM BOXHEIGHT AS INTEGER
    DIM BOXCOL AS INTEGER = SCREENCOLS - BOXWIDTH + 1
    DIM SAVEDRECT AS SMALL_RECT
    DIM SAVEDBUFFER() AS CHAR_INFO
    DIM SAVEDSIZE AS COORD
    DIM SAVEDORIGIN AS COORD
    SAVEDORIGIN.X = 0
    SAVEDORIGIN.Y = 0
    DIM OVERLAYCAPTURED AS BOOLEAN
    DIM FINISHED AS BOOLEAN
    DIM REPOSITIONBOX AS BOOLEAN = TRUE
    DIM REDRAWBOX AS BOOLEAN = TRUE
    DO
        IF REPOSITIONBOX THEN
            REDRAWALL()
            POSITIONCOMPILEROUTPUTSCROLLBOX(REQUESTHEIGHT, BOXROW, BOXHEIGHT)
            IF SELECTEDITEM < FIRSTVISIBLE THEN FIRSTVISIBLE = SELECTEDITEM
            IF SELECTEDITEM > FIRSTVISIBLE + BOXHEIGHT - 1 THEN _
                FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
            DIM CURRENTINFO AS CONSOLE_SCREEN_BUFFER_INFO
            IF GETCONSOLESCREENBUFFERINFO(CONSOLEOUTPUTHANDLE, @CURRENTINFO) = 0 THEN EXIT DO
            SAVEDRECT.LEFT   = CURRENTINFO.SRWINDOW.LEFT + BOXCOL - 1
            SAVEDRECT.TOP    = CURRENTINFO.SRWINDOW.TOP + BOXROW - 1
            SAVEDRECT.RIGHT  = SAVEDRECT.LEFT + BOXWIDTH - 1
            SAVEDRECT.BOTTOM = SAVEDRECT.TOP + BOXHEIGHT - 1
            REDIM SAVEDBUFFER(BOXWIDTH * BOXHEIGHT - 1)
            SAVEDSIZE.X = BOXWIDTH
            SAVEDSIZE.Y = BOXHEIGHT
            DIM READRECT AS SMALL_RECT = SAVEDRECT
            IF READCONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @SAVEDBUFFER(0), _
                                  SAVEDSIZE, SAVEDORIGIN, @READRECT) = 0 THEN EXIT DO
            DIM HIDDENCURSORINFO AS CONSOLE_CURSOR_INFO
            GETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @HIDDENCURSORINFO)
            HIDDENCURSORINFO.BVISIBLE = FALSE
            SETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @HIDDENCURSORINFO)
            OVERLAYCAPTURED = TRUE
            REPOSITIONBOX = FALSE
            REDRAWBOX = TRUE
        END IF
        IF REDRAWBOX THEN
            DRAWSCROLLBOX(BOXROW, BOXCOL, BOXWIDTH, BOXHEIGHT, _
                          FIRSTVISIBLE, SELECTEDITEM, OUTPUTLINES())
            REDRAWBOX = FALSE
        END IF
        DIM SCROLLBOXKEY AS STRING = INKEY
        IF LEN(SCROLLBOXKEY) = 2 THEN
            SELECT CASE ASC(RIGHT(SCROLLBOXKEY, 1))
                CASE SCUP
                    IF SELECTEDITEM > LBOUND(OUTPUTLINES) THEN SELECTEDITEM -= 1
                    REDRAWBOX = TRUE
                CASE SCDOWN
                    IF SELECTEDITEM < UBOUND(OUTPUTLINES) THEN SELECTEDITEM += 1
                    REDRAWBOX = TRUE
                CASE SCPAGEUP
                    SELECTEDITEM -= BOXHEIGHT
                    IF SELECTEDITEM < LBOUND(OUTPUTLINES) THEN _
                        SELECTEDITEM = LBOUND(OUTPUTLINES)
                    REDRAWBOX = TRUE
                CASE SCPAGEDOWN
                    SELECTEDITEM += BOXHEIGHT
                    IF SELECTEDITEM > UBOUND(OUTPUTLINES) THEN _
                        SELECTEDITEM = UBOUND(OUTPUTLINES)
                    REDRAWBOX = TRUE
                CASE SCHOME
                    SELECTEDITEM = LBOUND(OUTPUTLINES)
                    REDRAWBOX = TRUE
                CASE SCEND
                    SELECTEDITEM = UBOUND(OUTPUTLINES)
                    REDRAWBOX = TRUE
                CASE SCLEFT
                    IF BOXCOL > 1 THEN
                        DIM RESTORERECT AS SMALL_RECT = SAVEDRECT
                        WRITECONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @SAVEDBUFFER(0), _
                                            SAVEDSIZE, SAVEDORIGIN, @RESTORERECT)
                        OVERLAYCAPTURED = FALSE
                        BOXCOL = 1
                        REPOSITIONBOX = TRUE
                    END IF
                CASE SCRIGHT
                    IF BOXCOL + BOXWIDTH - 1 < SCREENCOLS THEN
                        DIM RESTORERECT AS SMALL_RECT = SAVEDRECT
                        WRITECONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @SAVEDBUFFER(0), _
                                            SAVEDSIZE, SAVEDORIGIN, @RESTORERECT)
                        OVERLAYCAPTURED = FALSE
                        BOXCOL = SCREENCOLS - BOXWIDTH + 1
                        REPOSITIONBOX = TRUE
                    END IF
            END SELECT
        ELSEIF LEN(SCROLLBOXKEY) = 1 THEN
            IF ASC(SCROLLBOXKEY) = ASENTER THEN
                DIM ERRORROW AS INTEGER
                DIM ERRORMESSAGE AS STRING
                IF PARSECOMPILERERRORLINE(OUTPUTLINES(SELECTEDITEM), _
                                          ERRORROW, ERRORMESSAGE) ANDALSO _
                   ERRORROW >= 0 ANDALSO ERRORROW <= UBOUND(BUFFERTEXT) THEN
                    DIM RESTORERECT AS SMALL_RECT = SAVEDRECT
                    WRITECONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @SAVEDBUFFER(0), _
                                        SAVEDSIZE, SAVEDORIGIN, @RESTORERECT)
                    OVERLAYCAPTURED = FALSE
                    CLEARSELECTION()
                    TARGETCOL = 0
                    SCROLLTO(ERRORROW - (VISIBLEROWS \ 2), ERRORROW)
                    SELECTLINEAT(ERRORROW)
                    REVEALCURSORHORIZONTALLY()
                    REPOSITIONBOX = TRUE
                ELSE
                    MESSAGEBEEP(MB_ICONEXCLAMATION)
                END IF
            ELSEIF ASC(SCROLLBOXKEY) = ASESCAPE THEN
                FINISHED = TRUE
            END IF
        END IF
        IF NOT FINISHED AND NOT REPOSITIONBOX THEN
            DIM OLDFIRSTVISIBLE AS INTEGER = FIRSTVISIBLE
            IF SELECTEDITEM < FIRSTVISIBLE THEN FIRSTVISIBLE = SELECTEDITEM
            IF SELECTEDITEM > FIRSTVISIBLE + BOXHEIGHT - 1 THEN _
                FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
            IF FIRSTVISIBLE <> OLDFIRSTVISIBLE THEN REDRAWBOX = TRUE
        END IF
        IF LEN(SCROLLBOXKEY) = 0 THEN SLEEP 1
    LOOP UNTIL FINISHED
    IF OVERLAYCAPTURED THEN
        DIM RESTORERECT AS SMALL_RECT = SAVEDRECT
        WRITECONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @SAVEDBUFFER(0), _
                            SAVEDSIZE, SAVEDORIGIN, @RESTORERECT)
    END IF
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                           SHOW COMPILER ERROR
'--------------------------------------------------------------------------------------------------
SUB SHOWCOMPILERERROR(BYVAL COMPILESTATUS AS INTEGER)
    DIM OUTPUTLINES() AS STRING
    DIM OUTPUTLINECOUNT AS INTEGER
    SPLITCOMPILEROUTPUT(LASTCOMPILEROUTPUT, OUTPUTLINES(), OUTPUTLINECOUNT)
    IF OUTPUTLINECOUNT > 1 THEN
        SHOWCOMPILEROUTPUTSCROLLBOX(OUTPUTLINES())
        EXIT SUB
    END IF
    DIM ERRORROW AS INTEGER
    DIM ERRORMESSAGE AS STRING
    IF PARSECOMPILERERROR(LASTCOMPILEROUTPUT, ERRORROW, ERRORMESSAGE) ANDALSO _
       ERRORROW >= 0 ANDALSO ERRORROW <= UBOUND(BUFFERTEXT) THEN
        CLEARSELECTION()
        TARGETCOL = 0
        SCROLLTO(ERRORROW - (VISIBLEROWS \ 2), ERRORROW)
        SELECTLINEAT(ERRORROW)
        REVEALCURSORHORIZONTALLY()
        REDRAWALL()
        PROMPT("  " & ERRORMESSAGE & ". ENTER TO CONTINUE: ")
    ELSE
        PROMPT("  COMPILATION FAILED (" & COMPILESTATUS & "). ENTER TO CONTINUE: ")
    END IF
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 COMPILE AND RUN ACTIVE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION COMPILEANDRUNACTIVEBUFFER() AS BOOLEAN
    IF NOT ACTIVEBUFFERISVALID() OR BUFFERREADONLY THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    IF NOT SAVEFILE() THEN RETURN FALSE
    DIM SOURCEPATH AS STRING = ACTIVEBUFFERABSPATH()
    IF SOURCEPATH = "" OR NOT FILEPATHISFILE(SOURCEPATH) THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    DIM COMPILERPATH AS STRING = RESOLVEFREEBASICCOMPILER()
    IF COMPILERPATH = "" THEN
        REDRAWALL()
        RETURN FALSE
    END IF
    DIM SOURCEDIRECTORY AS STRING = LEFT(SOURCEPATH, INSTRREV(SOURCEPATH, "\") - 1)
    DIM EXECUTABLENAME AS STRING = FILENAME
    DIM EXTENSIONPOSITION AS INTEGER = INSTRREV(EXECUTABLENAME, ".")
    IF EXTENSIONPOSITION > 1 THEN _
        EXECUTABLENAME = LEFT(EXECUTABLENAME, EXTENSIONPOSITION - 1)
    EXECUTABLENAME &= ".exe"
    DIM EXECUTABLEPATH AS STRING = SOURCEDIRECTORY & "\" & EXECUTABLENAME
    DIM COMPILEROUTPUTPATH AS STRING = SOURCEDIRECTORY & "\hackit-compiler-" & _
                                       HEX(GETCURRENTPROCESSID()) & ".tmp"
    DIM ORIGINALDIRECTORY AS STRING = CURDIR
    CHDIR SOURCEDIRECTORY
    DIM COMPILECOMMAND AS STRING = "powershell.exe -NoProfile -Command " & CHR(34) & _
                                   "$output = & " & _
                                   QUOTEPOWERSHELLCOMMANDARGUMENT(COMPILERPATH) & " " & _
                                   QUOTEPOWERSHELLCOMMANDARGUMENT(FILENAME) & " -x " & _
                                   QUOTEPOWERSHELLCOMMANDARGUMENT(EXECUTABLENAME) & _
                                   " 2>&1; $status = $LASTEXITCODE; $output | Out-File " & _
                                   "-LiteralPath " & _
                                   QUOTEPOWERSHELLCOMMANDARGUMENT(COMPILEROUTPUTPATH) & _
                                   " -Encoding utf8; exit $status" & CHR(34)
    DIM COMPILESTATUS AS INTEGER = SHELL(COMPILECOMMAND)
    RESTOREEDITORCONSOLEMODES()
    READCOMPILEROUTPUT(COMPILEROUTPUTPATH)
    IF NOT UPDATECOMPILERLOGBUFFER() THEN MESSAGEBEEP(MB_ICONEXCLAMATION)
    IF COMPILESTATUS <> 0 THEN
        CHDIR ORIGINALDIRECTORY
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        SHOWCOMPILERERROR(COMPILESTATUS)
        RETURN FALSE
    END IF
    DIM RUNPROGRAM AS STRING = ".\" & EXECUTABLENAME
    DIM RUNSTATUS AS INTEGER = SHELL(FORMATCOMMANDPROGRAM(RUNPROGRAM) & _
                                     "; exit $LASTEXITCODE")
    RESTOREEDITORCONSOLEMODES()
    DIM EXECUTABLEDELETED AS BOOLEAN = TRUE
    IF FILEPATHISFILE(EXECUTABLEPATH) THEN _
        EXECUTABLEDELETED = (DELETEFILEA(STRPTR(EXECUTABLEPATH)) <> 0)
    CHDIR ORIGINALDIRECTORY
    IF RUNSTATUS = -1 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        PROMPT("  PROGRAM COULD NOT BE STARTED. ENTER TO CONTINUE: ")
        REDRAWALL()
        RETURN FALSE
    END IF
    IF NOT EXECUTABLEDELETED THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        PROMPT("  PROGRAM EXIT CODE " & RUNSTATUS & _
               ". GENERATED EXECUTABLE COULD NOT BE DELETED. ENTER TO CONTINUE: ")
        REDRAWALL()
        RETURN FALSE
    END IF
    PROMPT("  PROGRAM EXIT CODE " & RUNSTATUS & ". ENTER TO CONTINUE: ")
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    EXECUTE PREDEFINED COMMAND
'--------------------------------------------------------------------------------------------------
SUB EXECUTEPREDEFINEDCOMMAND()
    DIM COMMANDTEXT AS STRING = UCASE(TRIM(PROMPT(" EXECUTE COMMAND: ")))
    IF COMMANDTEXT = "" THEN EXIT SUB
    SELECT CASE COMMANDTEXT
        CASE "RUN"
            COMPILEANDRUNACTIVEBUFFER()
        CASE ELSE
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            PROMPT("  UNKNOWN COMMAND: " & COMMANDTEXT & ". ENTER TO CONTINUE: ")
            REDRAWALL()
    END SELECT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          CLOSE CURRENT BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION CLOSECURRENTBUFFER() AS BOOLEAN
    IF NOT ACTIVEBUFFERISVALID() THEN RETURN TRUE
    IF NOT CONFIRMBUFFERCLEAR() THEN RETURN FALSE
    IF OPENBUFFERCOUNT = 1 THEN RETURN TRUE
    DIM CLOSINGBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    DIM DESTINATIONINDEX AS INTEGER = CLOSINGBUFFERINDEX + 1
    IF DESTINATIONINDEX >= OPENBUFFERCOUNT THEN DESTINATIONINDEX = CLOSINGBUFFERINDEX - 1
    IF NOT RESTOREBUFFERSTATE(OPENBUFFERS(DESTINATIONINDEX)) THEN RETURN FALSE
    REMOVEBUFFERSTATE(CLOSINGBUFFERINDEX)
    REDRAWALL()
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                             CLOSE ALL BUFFERS
'--------------------------------------------------------------------------------------------------
FUNCTION CLOSEALLBUFFERS() AS BOOLEAN
    IF ACTIVEBUFFERISVALID() THEN
        IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    END IF
    DIM UNSAVEDCOUNT AS INTEGER
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).FILECHANGED THEN UNSAVEDCOUNT += 1
    NEXT BUFFERINDEX
    DIM MESSAGE AS STRING = "  CLOSE ALL BUFFERS AND EXIT"
    IF UNSAVEDCOUNT > 0 THEN
        MESSAGE &= " (" & UNSAVEDCOUNT & " UNSAVED)"
    END IF
    MESSAGE &= ". 'OK' TO CONTINUE: "
    RETURN UCASE(PROMPT(MESSAGE)) = "OK"
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                OPEN READ-ONLY DOCUMENT BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENREADONLYDOCUMENT(BYVAL DOCUMENTNAME AS STRING) AS BOOLEAN
    DIM MODULEPATH AS ZSTRING * 32768
    GETMODULEFILENAMEA(NULL, @MODULEPATH, 32768)
    DIM DOCUMENTPATH AS STRING = MODULEPATH
    DOCUMENTPATH = LEFT(DOCUMENTPATH, INSTRREV(DOCUMENTPATH, "\")) & _
                   DOCUMENTNAME
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY AND _
           BUFFERABSPATH(BUFFERINDEX) = UCASE(DOCUMENTPATH) THEN
            RETURN SWITCHBUFFERINDEX(BUFFERINDEX)
        END IF
    NEXT BUFFERINDEX
    RETURN LOADFILE(DOCUMENTPATH, ACTIVEBUFFERISVALID(), FALSE, TRUE)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    OPEN READ-ONLY HELP BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENHELP() AS BOOLEAN
    RETURN OPENREADONLYDOCUMENT("hackit-help.txt")
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                               OPEN READ-ONLY CHANGELOG BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENCHANGELOG() AS BOOLEAN
    RETURN OPENREADONLYDOCUMENT("changelog.md")
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 OPEN READ-ONLY LICENSE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENLICENSE() AS BOOLEAN
    RETURN OPENREADONLYDOCUMENT("LICENSE.TXT")
END FUNCTION

'==================================================================================================
'                                                                      HANDLE MAIN COMMAND KEYS
'==================================================================================================
DIM SHARED FILECOMMANDHANDLED       AS BOOLEAN
DIM SHARED BUFFERCOMMANDHANDLED     AS BOOLEAN
DIM SHARED DEFINITIONCOMMANDHANDLED AS BOOLEAN
DIM SHARED EXECUTECOMMANDHANDLED    AS BOOLEAN
DIM SHARED HELPCOMMANDHANDLED       AS BOOLEAN
DIM SHARED LOGCOMMANDHANDLED        AS BOOLEAN
FUNCTION HANDLEMAINCOMMANDKEYS() AS BOOLEAN
    '----------------------------------------------------------------------------------------------
    '                                                 CTRL+TAB / CTRL+SHIFT+TAB (CYCLE BUFFERS)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCTAB) THEN
        IF NOT BUFFERCOMMANDHANDLED THEN
            IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN CYCLEBUFFER(-1) _
                                                        ELSE CYCLEBUFFER(1)
            BUFFERCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                      CTRL+B (BUFFER LIST)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCB) THEN
        IF NOT BUFFERCOMMANDHANDLED THEN
            SHOWBUFFERLIST()
            BUFFERCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                     CTRL+I (IDENTIFIER COMPLETION TOGGLE)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCI) THEN
        IF NOT COMPLETIONCOMMANDHANDLED THEN
            DISCARDCURRENTINPUTKEY = TRUE
            IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN
                REBUILDIDENTIFIERCACHEFILE()
            ELSE
                IDENTIFIERCOMPLETIONENABLED = NOT IDENTIFIERCOMPLETIONENABLED
                IDENTIFIERCOMPLETIONACTIVE = FALSE
                IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = 0
                IDENTIFIERCOMPLETIONDISMISSEDROW = -1
                IDENTIFIERCOMPLETIONDISMISSEDCOL = -1
                INCLUDEIDENTIFIERCOLLECTIONPENDING = FALSE
                SYNCHRONIZEACTIVEIDENTIFIERCACHE()
                DRAWSTATUSBAR()
                DRAININCLUDECACHEKEYS()
            END IF
            COMPLETIONCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                F1 (READ-ONLY HELP BUFFER)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF1) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) THEN
        IF NOT HELPCOMMANDHANDLED THEN
            OPENHELP()
            HELPCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                  F10 (READ-ONLY LOG PAGE)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF10) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) THEN
        IF NOT LOGCOMMANDHANDLED THEN
            OPENCOMPILERLOG()
            LOGCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                             CTRL+Q (QUIT)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCQ) THEN
        IF NOT FILECOMMANDHANDLED THEN
            DIM EXITREQUESTED AS BOOLEAN
            IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN
                EXITREQUESTED = CLOSEALLBUFFERS()
            ELSE
                EXITREQUESTED = CLOSECURRENTBUFFER()
            END IF
            FILECOMMANDHANDLED = TRUE
            IF EXITREQUESTED THEN RETURN TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                             CTRL+O (OPEN)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCO) THEN
        IF NOT FILECOMMANDHANDLED THEN
            LOADFILE("", NOT ((MULTIKEY(SCLSHIFT) <> 0) OR (MULTIKEY(SCRSHIFT) <> 0)))
            FILECOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                             CTRL+S (SAVE)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCS) THEN
         IF NOT FILECOMMANDHANDLED THEN
            IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN
                SAVEALLBUFFERS()
            ELSE
                SAVEFILE()
            END IF
            FILECOMMANDHANDLED = TRUE
         END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                              CTRL+N (NEW)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCN) THEN
        IF NOT FILECOMMANDHANDLED THEN
            NEWFILE()
            FILECOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                             CTRL+Z (UNDO)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCZ) THEN
        IF NOT UNDOHANDLED THEN
            UNDOEDIT()
            UNDOHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                             CTRL+Y (REDO)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCY) THEN
        IF NOT REDOHANDLED THEN
            REDOEDIT()
            REDOHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                             CTRL+F (FIND)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCF) AND _
        NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) THEN FINDTEXT()
    
    '----------------------------------------------------------------------------------------------
    '                                                                          CTRL+R (REPLACE)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCR) AND _
        NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) THEN FINDTEXT(TRUE)
    
    '----------------------------------------------------------------------------------------------
    '                                                                  CTRL+D (FIND DEFINITION)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCD) THEN
        IF NOT DEFINITIONCOMMANDHANDLED THEN
            GOTODEFINITION()
            DEFINITIONCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                  CTRL+E (EXECUTE COMMAND)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCE) THEN
        IF NOT EXECUTECOMMANDHANDLED THEN
            DISCARDCURRENTINPUTKEY = TRUE
            EXECUTEPREDEFINEDCOMMAND()
            EXECUTECOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                        CTRL+G (GOTO LINE)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCG) THEN
        DIM GOTOINPUT AS STRING = _
            TRIM(PROMPT("  GOTO LINE: ", FALSE, TRUE))
        DIM GOTOVALID AS BOOLEAN = (LEN(GOTOINPUT) > 0)
        FOR INDEX AS INTEGER = 1 TO LEN(GOTOINPUT)
            IF MID(GOTOINPUT, INDEX, 1) < "0" OR _
                MID(GOTOINPUT, INDEX, 1) > "9" THEN
                GOTOVALID = FALSE
                EXIT FOR
            END IF
        NEXT INDEX
        IF GOTOVALID THEN
            DIM GOTOROW AS INTEGER = VALINT(GOTOINPUT) - 1
            IF GOTOROW >= 0 AND _
                GOTOROW <= UBOUND(BUFFERTEXT) THEN
                DIM GOTOTOP AS INTEGER = _
                    GOTOROW - (VISIBLEROWS \ 2)
                SCROLLTO(GOTOTOP, GOTOROW)
                TARGETCOL = BUFFERCOL
                REVEALCURSORHORIZONTALLY()
                CLEARSELECTION()
                REDRAWALL()
            ELSE
                MESSAGEBEEP(MB_ICONEXCLAMATION)
            END IF
        ELSEIF GOTOINPUT <> "" THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                       CTRL+A (SELECT ALL)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCA) THEN
        SELECTALLTEXT()
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                             ALT+S (SELECTION MODE TOGGLE)
    '----------------------------------------------------------------------------------------------
    IF NOT MULTIKEY(SCCONTROL) AND MULTIKEY(SCALT) AND _
        NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) AND MULTIKEY(SCS) THEN
        IF SELECTING AND SELECTMODE = "BLK" THEN
            IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
                BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
            IF SELANCHORCOL > LEN(BUFFERTEXT(SELANCHORROW)) THEN _
                SELANCHORCOL = LEN(BUFFERTEXT(SELANCHORROW))
            TARGETCOL = BUFFERCOL
            IF BUFFERLEFT > BUFFERCOL THEN BUFFERLEFT = BUFFERCOL
        END IF
        SELECTMODE = IIF(SELECTMODE = "BLK", "LIN", "BLK")
        IF SELECTING THEN UPDATESELECTION()
        REDRAWALL()
        DO WHILE MULTIKEY(SCALT) AND MULTIKEY(SCS)
            SLEEP 1
        LOOP
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                              CTRL+X (CUT)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCX) THEN CUTSELECTIONTOCLIPBOARD()
    
    '----------------------------------------------------------------------------------------------
    '                                                                             CTRL+C (COPY)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCC) THEN COPYSELECTIONTOCLIPBOARD()
    
    '----------------------------------------------------------------------------------------------
    '                                                                            CTRL+V (PASTE)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCV) THEN PASTECLIPBOARDTOBUFFER()
    
    RETURN FALSE
END FUNCTION

'==================================================================================================
'                                                                        HANDLE NAVIGATION KEYS
'==================================================================================================
SUB HANDLENAVIGATIONKEYS(BYVAL NAVKEY AS STRING, BYVAL NAVTEXTKEY AS BOOLEAN, _
                         BYVAL NAVEXTENDEDKEY AS BOOLEAN)
    DIM SCROLLLOCKNAVIGATION AS INTEGER = IIF(LOCKKEYACTIVE(VK_SCROLL), -1, 0)
    
    '----------------------------------------------------------------------------------------------
    '                                                                                    INSERT
    '----------------------------------------------------------------------------------------------
    IF NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCINSERT THEN
        INSERTMODE = NOT INSERTMODE
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                                      HOME
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCHOME THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        DIM TEXTSTART AS INTEGER = LEN(BUFFERTEXT(BUFFERROW)) - LEN(LTRIM(BUFFERTEXT(BUFFERROW)))
        IF BUFFERCOL = TEXTSTART THEN
            BUFFERCOL = 0
        ELSE
            BUFFERCOL = TEXTSTART
        END IF
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                               CURSOR LEFT
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCLEFT AND _
        NOT MULTIKEY(SCCONTROL) THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF BUFFERCOL > 0 THEN
            BUFFERCOL -= 1
        ELSEIF SELECTMODE <> "BLK" OR _
                NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) THEN
            IF BUFFERROW > 0 THEN
                BUFFERROW -= 1
                BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
            END IF
        END IF
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                          CTRL + CURSOR LEFT (SCROLL LEFT)
    '----------------------------------------------------------------------------------------------
    IF (MULTIKEY(SCCONTROL) <> 0) AND (MULTIKEY(SCLEFT) <> 0) AND _
        (SCROLLLOCKNAVIGATION <> 0) THEN
        IF BUFFERLEFT > 0 THEN
            DIM CURSORVISIBLEFORLEFTSCROLL AS BOOLEAN = NOT BUFFERREADONLY AND _
                BUFFERROW >= BUFFERTOP AND BUFFERROW <= BUFFERTOP + VISIBLEROWS - 1 AND _
                BUFFERCOL >= BUFFERLEFT AND BUFFERCOL <= BUFFERLEFT + VISIBLECOLS
            DIM LEFTSCROLLSELECT AS BOOLEAN
            IF CURSORVISIBLEFORLEFTSCROLL THEN
                IF MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0 THEN _
                    LEFTSCROLLSELECT = TRUE
            END IF
            IF LEFTSCROLLSELECT THEN STARTSELECTION()
            BUFFERLEFT -= 1
            DIM LEFTSCROLLCURSORMOVED AS BOOLEAN
            IF CURSORVISIBLEFORLEFTSCROLL AND BUFFERCOL > 0 THEN
                BUFFERCOL -= 1
                TARGETCOL = BUFFERCOL
                LEFTSCROLLCURSORMOVED = TRUE
                IF LEFTSCROLLSELECT THEN UPDATESELECTION()
            END IF
            DRAWEDITOR()
            IF LEFTSCROLLCURSORMOVED THEN DRAWSTATUSBAR()
        END IF
        SLEEP 20
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                            CTRL + CURSOR LEFT (WORD LEFT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND LEN(NAVKEY) = 2 AND MULTIKEY(SCCONTROL) AND _
        MULTIKEY(SCLEFT) AND NOT SCROLLLOCKNAVIGATION THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF BUFFERCOL = 0 THEN
            IF BUFFERROW > 0 THEN
                BUFFERROW -= 1
                BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
            END IF
        END IF
        BUFFERCOL = WORDLEFTCOLUMN(BUFFERTEXT(BUFFERROW), BUFFERCOL)
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        REVEALCURSORVERTICALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                              CURSOR RIGHT
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCRIGHT AND _
        NOT MULTIKEY(SCCONTROL) THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF SELECTMODE = "BLK" AND _
            (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) THEN
            BUFFERCOL += 1
            TARGETCOL = BUFFERCOL
        ELSEIF BUFFERCOL < LEN(BUFFERTEXT(BUFFERROW)) THEN
            BUFFERCOL += 1
            TARGETCOL = BUFFERCOL
        ELSE
            IF BUFFERROW <UBOUND(BUFFERTEXT) THEN
                BUFFERROW += 1
                BUFFERCOL = 0
            END IF
        END IF
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                        CTRL + CURSOR RIGHT (SCROLL RIGHT)
    '----------------------------------------------------------------------------------------------
    IF (MULTIKEY(SCCONTROL) <> 0) AND (MULTIKEY(SCRIGHT) <> 0) AND _
        (SCROLLLOCKNAVIGATION <> 0) THEN
        DIM RIGHTSCROLLCOL AS INTEGER
        FOR ROW AS INTEGER = BUFFERTOP TO BUFFERTOP + VISIBLEROWS - 1
            IF ROW > UBOUND(BUFFERTEXT) THEN EXIT FOR
            DIM ROWRIGHTSCROLLCOL AS INTEGER = LEN(BUFFERTEXT(ROW)) - 1
            IF ROWRIGHTSCROLLCOL > RIGHTSCROLLCOL THEN RIGHTSCROLLCOL = ROWRIGHTSCROLLCOL
        NEXT ROW
        IF BUFFERLEFT < RIGHTSCROLLCOL THEN
            DIM CURSORVISIBLEFORRIGHTSCROLL AS BOOLEAN = NOT BUFFERREADONLY AND _
                BUFFERROW >= BUFFERTOP AND BUFFERROW <= BUFFERTOP + VISIBLEROWS - 1 AND _
                BUFFERCOL >= BUFFERLEFT AND BUFFERCOL <= BUFFERLEFT + VISIBLECOLS
            DIM RIGHTSCROLLSELECT AS BOOLEAN
            IF CURSORVISIBLEFORRIGHTSCROLL THEN
                IF MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0 THEN _
                    RIGHTSCROLLSELECT = TRUE
            END IF
            DIM RIGHTSCROLLCURSORCANMOVE AS BOOLEAN = _
                BUFFERCOL < LEN(BUFFERTEXT(BUFFERROW)) OR _
                (SELECTMODE = "BLK" AND RIGHTSCROLLSELECT)
            IF RIGHTSCROLLSELECT AND RIGHTSCROLLCURSORCANMOVE THEN STARTSELECTION()
            BUFFERLEFT += 1
            DIM RIGHTSCROLLCURSORMOVED AS BOOLEAN
            IF CURSORVISIBLEFORRIGHTSCROLL AND RIGHTSCROLLCURSORCANMOVE THEN
                BUFFERCOL += 1
                TARGETCOL = BUFFERCOL
                RIGHTSCROLLCURSORMOVED = TRUE
                IF RIGHTSCROLLSELECT THEN UPDATESELECTION()
            END IF
            DRAWEDITOR()
            IF RIGHTSCROLLCURSORMOVED THEN DRAWSTATUSBAR()
        END IF
        SLEEP 20
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                          CTRL + CURSOR RIGHT (WORD RIGHT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND LEN(NAVKEY) = 2 AND MULTIKEY(SCCONTROL) AND _
        MULTIKEY(SCRIGHT) AND NOT SCROLLLOCKNAVIGATION THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW)) THEN
            IF BUFFERROW < UBOUND(BUFFERTEXT) THEN
                BUFFERROW += 1
                DIM TEXTSTART AS INTEGER
                TEXTSTART = LEN(BUFFERTEXT(BUFFERROW)) - LEN(LTRIM(BUFFERTEXT(BUFFERROW)))
                BUFFERCOL = TEXTSTART
            END IF
        END IF
        BUFFERCOL = WORDRIGHTCOLUMN(BUFFERTEXT(BUFFERROW), BUFFERCOL)
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        REVEALCURSORVERTICALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                                       END
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCEND THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        DIM TEXTEND AS INTEGER = LEN(RTRIM(BUFFERTEXT(BUFFERROW)))
        IF BUFFERCOL = TEXTEND THEN
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        ELSE
            BUFFERCOL = TEXTEND
        END IF
        TARGETCOL = BUFFERCOL
        IF BUFFERCOL > BUFFERLEFT + VISIBLECOLS THEN
            BUFFERLEFT = BUFFERCOL - VISIBLECOLS
        END IF
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                         CTRL + HOME (GO TO START OF TEXT)
    '----------------------------------------------------------------------------------------------
    IF LEN(NAVKEY) = 2 AND MULTIKEY(SCCONTROL) AND MULTIKEY(SCHOME) THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        BUFFERROW = 0
        BUFFERCOL = 0
        TARGETCOL = BUFFERCOL
        REVEALCURSORVERTICALLY()
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                                   PAGE UP
    '----------------------------------------------------------------------------------------------
    IF NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCPAGEUP THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF BUFFERROW > VISIBLEROWS - 1 THEN
            BUFFERROW -= VISIBLEROWS - 1
        ELSE
            BUFFERROW = 0
        END IF
        IF BUFFERROW < BUFFERTOP THEN
            BUFFERTOP = BUFFERROW
        END IF
        BUFFERCOL = TARGETCOL
        IF (SELECTMODE <> "BLK" OR _
            NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT))) AND _
            BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        END IF
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                                 CURSOR UP
    '----------------------------------------------------------------------------------------------
    IF NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCUP AND NOT MULTIKEY(SCCONTROL) THEN
        DIM STARTINGUPBLOCKSELECTION AS BOOLEAN = _
            SELECTMODE = "BLK" ANDALSO SELECTING = FALSE ANDALSO _
            (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT))
        DIM UPSTARTROW AS INTEGER = BUFFERROW
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF BUFFERROW > 0 THEN
            BUFFERROW -= 1
        END IF
        IF BUFFERROW < BUFFERTOP THEN
            BUFFERTOP = BUFFERROW
        END IF
        BUFFERCOL = TARGETCOL
        IF (SELECTMODE <> "BLK" OR _
            NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT))) AND _
            BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        END IF
        IF STARTINGUPBLOCKSELECTION ANDALSO BUFFERROW <> UPSTARTROW ANDALSO _
           BUFFERCOL = SELANCHORCOL THEN
            BUFFERCOL += 1
            TARGETCOL = BUFFERCOL
        END IF
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                              CTRL + CURSOR UP (SCROLL UP)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCUP) OR (MOUSEWHLUP = TRUE) THEN
        DIM SCROLLSELECTUP AS INTEGER = (MOUSEWHLUP = FALSE AND _
                                         (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)))
        IF SCROLLSELECTUP THEN STARTSELECTION()
        IF BUFFERTOP > 0 THEN
            DIM SCROLLUPAMOUNT AS INTEGER = IIF(MOUSEWHLUP, SCROLLWIDTH, 1)
            IF SCROLLLOCKNAVIGATION THEN BUFFERROW -= SCROLLUPAMOUNT
            BUFFERTOP -= SCROLLUPAMOUNT
        END IF
        IF BUFFERTOP < 0 THEN
            BUFFERTOP = 0
        END IF
        IF SCROLLLOCKNAVIGATION THEN
            IF BUFFERROW < 0 THEN BUFFERROW = 0
        ELSE
            IF BUFFERROW < BUFFERTOP THEN BUFFERROW = BUFFERTOP
            IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN _
                BUFFERROW = BUFFERTOP + VISIBLEROWS - 1
            IF BUFFERROW > UBOUND(BUFFERTEXT) THEN BUFFERROW = UBOUND(BUFFERTEXT)
        END IF
        BUFFERCOL = TARGETCOL
        IF (SELECTMODE <> "BLK" OR NOT SCROLLSELECTUP) AND _
            BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        END IF
        REVEALCURSORHORIZONTALLY()
        IF SCROLLSELECTUP THEN
            UPDATESELECTION()
        END IF
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                               CURSOR DOWN
    '----------------------------------------------------------------------------------------------
    IF NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCDOWN AND NOT MULTIKEY(SCCONTROL) THEN
        DIM STARTINGDOWNBLOCKSELECTION AS BOOLEAN = _
            SELECTMODE = "BLK" ANDALSO SELECTING = FALSE ANDALSO _
            (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT))
        DIM DOWNSTARTROW AS INTEGER = BUFFERROW
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF BUFFERROW < UBOUND(BUFFERTEXT) THEN
            BUFFERROW += 1
        END IF
        IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN
            BUFFERTOP = BUFFERROW - VISIBLEROWS + 1
        END IF
        BUFFERCOL = TARGETCOL
        IF (SELECTMODE <> "BLK" OR _
            NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT))) AND _
            BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        END IF
        IF STARTINGDOWNBLOCKSELECTION ANDALSO BUFFERROW <> DOWNSTARTROW ANDALSO _
           BUFFERCOL = SELANCHORCOL THEN
            BUFFERCOL += 1
            TARGETCOL = BUFFERCOL
        END IF
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                          CTRL + CURSOR DOWN (SCROLL DOWN)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND MULTIKEY(SCDOWN) OR (MOUSEWHLDOWN = TRUE) THEN
        DIM SCROLLSELECTDOWN AS INTEGER = (MOUSEWHLDOWN = FALSE AND _
                                           (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)))
        IF SCROLLSELECTDOWN THEN STARTSELECTION()
        DIM BOTTOMSCROLLROW AS INTEGER = MAXIMUMBUFFERTOP()
        IF BUFFERTOP < BOTTOMSCROLLROW THEN
            DIM SCROLLDOWNAMOUNT AS INTEGER = IIF(MOUSEWHLDOWN, SCROLLWIDTH, 1)
            IF SCROLLLOCKNAVIGATION THEN BUFFERROW += SCROLLDOWNAMOUNT
            BUFFERTOP += SCROLLDOWNAMOUNT
        END IF
        IF BUFFERTOP > BOTTOMSCROLLROW THEN
            BUFFERTOP = BOTTOMSCROLLROW
        END IF
        IF SCROLLLOCKNAVIGATION THEN
            IF BUFFERROW > UBOUND(BUFFERTEXT) THEN BUFFERROW = UBOUND(BUFFERTEXT)
        ELSE
            IF BUFFERROW < BUFFERTOP THEN BUFFERROW = BUFFERTOP
            IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN _
                BUFFERROW = BUFFERTOP + VISIBLEROWS - 1
            IF BUFFERROW > UBOUND(BUFFERTEXT) THEN BUFFERROW = UBOUND(BUFFERTEXT)
        END IF
        BUFFERCOL = TARGETCOL
        IF (SELECTMODE <> "BLK" OR NOT SCROLLSELECTDOWN) AND _
            BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        END IF
        REVEALCURSORHORIZONTALLY()
        IF SCROLLSELECTDOWN THEN
            UPDATESELECTION()
        END IF
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                                 PAGE DOWN
    '----------------------------------------------------------------------------------------------
    IF NAVEXTENDEDKEY AND ASC(RIGHT(NAVKEY, 1)) = SCPAGEDOWN THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        DIM PAGEDOWNAMOUNT AS INTEGER = VISIBLEROWS - 1
        IF PAGEDOWNAMOUNT < 1 THEN PAGEDOWNAMOUNT = 1
        IF BUFFERROW < UBOUND(BUFFERTEXT) THEN
            BUFFERROW += PAGEDOWNAMOUNT
            IF BUFFERROW > UBOUND(BUFFERTEXT) THEN BUFFERROW = UBOUND(BUFFERTEXT)
            IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN
                BUFFERTOP = BUFFERROW - VISIBLEROWS + 1
            END IF
        ELSEIF BUFFERTOP < MAXIMUMBUFFERTOP() THEN
            BUFFERTOP += PAGEDOWNAMOUNT
            IF BUFFERTOP > MAXIMUMBUFFERTOP() THEN BUFFERTOP = MAXIMUMBUFFERTOP()
        END IF
        BUFFERCOL = TARGETCOL
        IF (SELECTMODE <> "BLK" OR _
            NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT))) AND _
            BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        END IF
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                            CTRL + END (GO TO END OF TEXT)
    '----------------------------------------------------------------------------------------------
    IF LEN(NAVKEY) = 2 AND MULTIKEY(SCCONTROL) AND MULTIKEY(SCEND) THEN
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        IF BUFFERROW = UBOUND(BUFFERTEXT) THEN
            BUFFERTOP = MAXIMUMBUFFERTOP()
        ELSE
            BUFFERROW = UBOUND(BUFFERTEXT)
            REVEALCURSORVERTICALLY()
        END IF
        BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
END SUB

'==================================================================================================
'                                                                              HANDLE EDIT KEYS
'==================================================================================================
SUB HANDLEEDITKEYS(BYVAL EDITKEY AS STRING, BYVAL EDITTEXTKEY AS BOOLEAN, _
                   BYVAL EDITEXTENDEDKEY AS BOOLEAN)
    IF EDITTEXTKEY ANDALSO ASC(EDITKEY) = 127 THEN EXIT SUB
    
    '----------------------------------------------------------------------------------------------
    '                                                                                     ENTER
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) = ASENTER THEN
        DIM ENTERSELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
        IF NOT ENTERSELECTION THEN COLLECTCURRENTROWDECLARATIONS(BUFFERROW)
        IDENTIFIERDECLARATIONEDITROW = -1
        IDENTIFIERDECLARATIONEDITBUFFERID = 0
        DIM ENTERSTARTROW AS INTEGER = BUFFERROW
        DIM ENTERBEFORECOUNT AS INTEGER = 1
        DIM ENTERAFTERCOUNT AS INTEGER = 2
        IF ENTERSELECTION THEN
            ENTERSTARTROW = SELECTTOP
            ENTERBEFORECOUNT = SELECTBOTTOM - SELECTTOP + 1
            IF SELECTMODE = "BLK" THEN _
                ENTERAFTERCOUNT = ENTERBEFORECOUNT + 1
        END IF
        BEGINBUFFEREDIT(ENTERSTARTROW, ENTERBEFORECOUNT, ENTERAFTERCOUNT)
        DELETESELECTION()
        REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) + 1)
        FOR ROW AS INTEGER = UBOUND(BUFFERTEXT) TO BUFFERROW + 1 STEP -1
            BUFFERTEXT(ROW) = BUFFERTEXT(ROW - 1)
        NEXT ROW
        DIM TEXTSTART AS INTEGER = LEN(BUFFERTEXT(BUFFERROW)) - LEN(LTRIM(BUFFERTEXT(BUFFERROW)))
        DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(BUFFERROW), BUFFERCOL)
        DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), BUFFERCOL + 1)
        DIM OPENINGINDENT AS INTEGER = -1
        IF NOT ENTERSELECTION ANDALSO ROWOPENSINDENTEDSTATEMENT(LEFTPART) THEN _
            OPENINGINDENT = LEADINGINDENTWIDTH(LEFTPART)
        BUFFERTEXT(BUFFERROW) = LEFTPART
        IF TEXTSTART + LEN(LTRIM(RIGHTPART)) > LEN(RIGHTPART) THEN
            IF BUFFERCOL < TEXTSTART THEN
                TEXTSTART = BUFFERCOL
            END IF
            BUFFERTEXT(BUFFERROW + 1) = SPACE(TEXTSTART) & RIGHTPART
        ELSE
            BUFFERTEXT(BUFFERROW + 1) = RIGHTPART
        END IF
        IF OPENINGINDENT >= 0 THEN
            DIM TARGETINDENT AS INTEGER = OPENINGINDENT + TABSPACES
            DIM NEXTINDENT AS INTEGER = LEADINGINDENTWIDTH(BUFFERTEXT(BUFFERROW + 1))
            IF NEXTINDENT < TARGETINDENT THEN
                DIM NEXTTEXTSTART AS INTEGER = LEN(BUFFERTEXT(BUFFERROW + 1)) - _
                                               LEN(LTRIM(BUFFERTEXT(BUFFERROW + 1)))
                BUFFERTEXT(BUFFERROW + 1) = _
                    LEFT(BUFFERTEXT(BUFFERROW + 1), NEXTTEXTSTART) & _
                    SPACE(TARGETINDENT - NEXTINDENT) & _
                    MID(BUFFERTEXT(BUFFERROW + 1), NEXTTEXTSTART + 1)
            END IF
            TEXTSTART = LEN(BUFFERTEXT(BUFFERROW + 1)) - _
                        LEN(LTRIM(BUFFERTEXT(BUFFERROW + 1)))
        END IF
        BUFFERROW += 1
        BUFFERCOL = TEXTSTART
        TARGETCOL = BUFFERCOL
        IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN
            BUFFERTOP = BUFFERROW - VISIBLEROWS + 1
        END IF
        IF BUFFERLEFT > 0 THEN
            BUFFERLEFT = 0
        END IF
        COMMITBUFFEREDIT("ENTER")
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                  BACKSPACE (INCL. DEDENT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) = ASBACKSPACE THEN
        IF SHIFTBLOCKSELECTIONLEFT() THEN EXIT SUB
        IDENTIFIERDECLARATIONEDITROW = BUFFERROW
        IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID()
        IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = 0
        IDENTIFIERCOMPLETIONDISMISSEDROW = -1
        IDENTIFIERCOMPLETIONDISMISSEDCOL = -1
        DIM BACKSPACESELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
        DIM BACKSPACEPREVIOUSROWTEXT AS STRING = BUFFERTEXT(BUFFERROW)
        DIM BACKSPACESTARTROW AS INTEGER = BUFFERROW
        DIM BACKSPACEBEFORECOUNT AS INTEGER = 1
        DIM BACKSPACEAFTERCOUNT AS INTEGER = 1
        IF BACKSPACESELECTION THEN
            BACKSPACESTARTROW = SELECTTOP
            BACKSPACEBEFORECOUNT = SELECTBOTTOM - SELECTTOP + 1
            IF SELECTMODE = "BLK" THEN
                BACKSPACEAFTERCOUNT = BACKSPACEBEFORECOUNT
            ELSE
                BACKSPACEAFTERCOUNT = 1
            END IF
        ELSEIF BUFFERCOL = 0 AND BUFFERROW > 0 THEN
            BACKSPACESTARTROW = BUFFERROW - 1
            BACKSPACEBEFORECOUNT = 2
        END IF
        BEGINBUFFEREDIT(BACKSPACESTARTROW, BACKSPACEBEFORECOUNT, _
                        BACKSPACEAFTERCOUNT)
        DIM BACKSPACEKEYSELECTION AS BOOLEAN = DELETESELECTION()
        IF NOT BACKSPACEKEYSELECTION THEN
            IF BUFFERCOL > 0 THEN
                DIM OLDLEFTPART AS STRING = LEFT(BUFFERTEXT(BUFFERROW), BUFFERCOL)
                DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), BUFFERCOL + 1)
                IF TRIM(OLDLEFTPART) = "" THEN
                    DIM BACKSPACES AS INTEGER = LEN(OLDLEFTPART) MOD TABSPACES
                    IF BACKSPACES = 0 THEN BACKSPACES = TABSPACES
                    DIM LEFTPART AS STRING = LEFT(OLDLEFTPART, LEN(OLDLEFTPART) - BACKSPACES)
                    BUFFERTEXT(BUFFERROW) = LEFTPART & RIGHTPART
                    BUFFERCOL -= BACKSPACES
                ELSE
                    DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(BUFFERROW), BUFFERCOL - 1)
                    BUFFERTEXT(BUFFERROW) = LEFTPART & RIGHTPART
                    BUFFERCOL -= 1
                END IF
                TARGETCOL = BUFFERCOL
            ELSE
                IF BUFFERROW > 0 THEN
                    DIM LEFTPART AS STRING = BUFFERTEXT(BUFFERROW - 1)
                    DIM RIGHTPART AS STRING = BUFFERTEXT(BUFFERROW)
                    BUFFERTEXT(BUFFERROW - 1) = LEFTPART & RIGHTPART
                    FOR ROW AS INTEGER = BUFFERROW TO UBOUND(BUFFERTEXT) - 1
                        BUFFERTEXT(ROW) = BUFFERTEXT(ROW + 1)
                    NEXT ROW
                    REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) - 1)
                    BUFFERROW -= 1
                    BUFFERCOL = LEN(LEFTPART)
                    TARGETCOL = BUFFERCOL
                END IF
            END IF
        END IF
        IF BUFFERROW < BUFFERTOP THEN
            BUFFERTOP = BUFFERROW
        END IF
        IDENTIFIERDECLARATIONEDITROW = BUFFERROW
        IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID()
        REVEALCURSORHORIZONTALLY()
        COMMITBUFFEREDIT("BACKSPACE")
        IF NOT BACKSPACESELECTION ANDALSO BACKSPACESTARTROW = BUFFERROW THEN _
            REFRESHAFTERSINGLEROWEDIT(BUFFERROW, BACKSPACEPREVIOUSROWTEXT)
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                                    DELETE
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND EDITEXTENDEDKEY AND ASC(RIGHT(EDITKEY, 1)) = SCDELETE THEN
        IDENTIFIERDECLARATIONEDITROW = BUFFERROW
        IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID()
        DIM DELETESELECTIONACTIVE AS BOOLEAN = HASNONEMPTYSELECTION()
        DIM DELETEPREVIOUSROWTEXT AS STRING = BUFFERTEXT(BUFFERROW)
        DIM DELETESTARTROW AS INTEGER = BUFFERROW
        DIM DELETEBEFORECOUNT AS INTEGER = 1
        DIM DELETEAFTERCOUNT AS INTEGER = 1
        IF DELETESELECTIONACTIVE THEN
            DELETESTARTROW = SELECTTOP
            DELETEBEFORECOUNT = SELECTBOTTOM - SELECTTOP + 1
            IF SELECTMODE = "BLK" THEN
                DELETEAFTERCOUNT = DELETEBEFORECOUNT
            ELSE
                DELETEAFTERCOUNT = 1
            END IF
        ELSEIF BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW)) AND _
            BUFFERROW < UBOUND(BUFFERTEXT) THEN
            DELETEBEFORECOUNT = 2
        END IF
        BEGINBUFFEREDIT(DELETESTARTROW, DELETEBEFORECOUNT, DELETEAFTERCOUNT)
        DIM DELETEKEYSELECTION AS BOOLEAN = DELETESELECTION()
        IF NOT DELETEKEYSELECTION THEN
            IF BUFFERCOL < LEN(BUFFERTEXT(BUFFERROW)) THEN
                DIM LEFTPART  AS STRING = LEFT(BUFFERTEXT(BUFFERROW), BUFFERCOL)
                DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), BUFFERCOL + 2)
                BUFFERTEXT(BUFFERROW) = LEFTPART & RIGHTPART
            ELSE
                IF BUFFERROW < UBOUND(BUFFERTEXT) THEN
                    DIM LEFTPART AS STRING = BUFFERTEXT(BUFFERROW)
                    DIM RIGHTPART AS STRING = BUFFERTEXT(BUFFERROW + 1)
                    BUFFERTEXT(BUFFERROW) = LEFTPART & RIGHTPART
                    FOR ROW AS INTEGER = BUFFERROW + 1 TO UBOUND(BUFFERTEXT) - 1
                        BUFFERTEXT(ROW) = BUFFERTEXT(ROW + 1)
                    NEXT ROW
                    REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) - 1)
                END IF
            END IF
        END IF
        IDENTIFIERDECLARATIONEDITROW = BUFFERROW
        IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID()
        REVEALCURSORHORIZONTALLY()
        COMMITBUFFEREDIT("DELETE")
        IF NOT DELETESELECTIONACTIVE ANDALSO DELETESTARTROW = BUFFERROW THEN _
            REFRESHAFTERSINGLEROWEDIT(BUFFERROW, DELETEPREVIOUSROWTEXT)
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                        TAB (INCL. INDENT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) = ASTAB AND NOT MULTIKEY(SCCONTROL) THEN
        DIM BLOCKTABSPACES AS INTEGER = TABSPACES - (SELECTLEFT MOD TABSPACES)
        IF SHIFTBLOCKSELECTIONRIGHT(BLOCKTABSPACES) THEN EXIT SUB
        DIM TABSELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
        DIM TABDECLARATIONCOMMITTED AS BOOLEAN
        IF NOT TABSELECTION THEN _
            TABDECLARATIONCOMMITTED = COMMITCURRENTROWDECLARATIONS(BUFFERROW)
        IDENTIFIERDECLARATIONEDITROW = -1
        IDENTIFIERDECLARATIONEDITBUFFERID = 0
        DIM TABSTARTROW AS INTEGER = IIF(TABSELECTION, SELECTTOP, BUFFERROW)
        DIM TABROWCOUNT AS INTEGER = IIF(TABSELECTION, _
                                        SELECTBOTTOM - SELECTTOP + 1, 1)
        BEGINBUFFEREDIT(TABSTARTROW, TABROWCOUNT, TABROWCOUNT)
        IF SELECTING AND SELECTMODE = "LIN" AND SELECTTOP < SELECTBOTTOM THEN
            DIM INDENTBOTTOM AS INTEGER = SELECTBOTTOM - IIF(SELECTRIGHT = 0, 1, 0)
            DIM FULLLINESELECTION AS INTEGER = (SELECTLEFT = 0 AND SELECTRIGHT = 0)
            FOR ROW AS INTEGER = SELECTTOP TO INDENTBOTTOM
                BUFFERTEXT(ROW) = SPACE(TABSPACES) & BUFFERTEXT(ROW)
            NEXT ROW
            IF NOT FULLLINESELECTION THEN
                IF SELANCHORROW <= INDENTBOTTOM THEN SELANCHORCOL += TABSPACES
                IF BUFFERROW <= INDENTBOTTOM THEN BUFFERCOL += TABSPACES
            END IF
            UPDATESELECTION()
            TARGETCOL = BUFFERCOL
        ELSE
            DIM TABKEYSELECTION AS BOOLEAN = DELETESELECTION()
            IF INSERTMODE OR TABKEYSELECTION THEN
                DIM LEFTPART  AS STRING = LEFT(BUFFERTEXT(BUFFERROW), BUFFERCOL)
                DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), BUFFERCOL + 1)
                DIM ACTUALTABSPACES AS INTEGER = TABSPACES - (BUFFERCOL MOD TABSPACES)
                BUFFERTEXT(BUFFERROW) = LEFTPART & SPACE(ACTUALTABSPACES) & RIGHTPART
                BUFFERCOL += ACTUALTABSPACES
                TARGETCOL = BUFFERCOL
            END IF
        END IF
        IF BUFFERCOL > BUFFERLEFT + VISIBLECOLS THEN
            BUFFERLEFT = BUFFERCOL - VISIBLECOLS
        END IF
        COMMITBUFFEREDIT("TAB")
        IF NOT TABSELECTION THEN REQUESTSYNTAXROWREFRESH(BUFFERROW)
        REDRAWALL()
        IF TABDECLARATIONCOMMITTED THEN
            COLLECTCURRENTROWDECLARATIONS(BUFFERROW)
            KNOWNIDENTIFIERSBUFFERID = ACTIVEBUFFERID()
            KNOWNIDENTIFIERSINITIALIZED = TRUE
            KNOWNIDENTIFIERSLASTDECLARATIONROW = BUFFERROW
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                      SHIFT + TAB (DEDENT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND LEN(EDITKEY) = 2 AND MULTIKEY(SCTAB) AND _
        NOT MULTIKEY(SCCONTROL) AND (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) THEN
        DIM DEDENTSELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
        DIM DEDENTSTARTROW AS INTEGER = IIF(DEDENTSELECTION, SELECTTOP, BUFFERROW)
        DIM DEDENTROWCOUNT AS INTEGER = IIF(DEDENTSELECTION, _
                                            SELECTBOTTOM - SELECTTOP + 1, 1)
        BEGINBUFFEREDIT(DEDENTSTARTROW, DEDENTROWCOUNT, DEDENTROWCOUNT)
        IF (SELECTING <> 0) ANDALSO (SELECTMODE = "LIN" ORELSE SELECTMODE = "BLK") ANDALSO _
           SELECTTOP < SELECTBOTTOM THEN
            DIM DEDENTBOTTOM AS INTEGER = SELECTBOTTOM
            IF SELECTMODE = "LIN" THEN _                                                            ' RETAINS LINEAR END-AT-COLUMN-ZERO BEHAVIOR
                DEDENTBOTTOM -= IIF(SELECTRIGHT = 0, 1, 0)
            FOR ROW AS INTEGER = SELECTTOP TO DEDENTBOTTOM
                DIM ROWTEXTSTART AS INTEGER = LEN(BUFFERTEXT(ROW)) - LEN(LTRIM(BUFFERTEXT(ROW)))
                DIM ROWBACKSPACES AS INTEGER = ROWTEXTSTART MOD TABSPACES
                IF ROWBACKSPACES = 0 THEN ROWBACKSPACES = TABSPACES
                IF ROWBACKSPACES > ROWTEXTSTART THEN ROWBACKSPACES = ROWTEXTSTART
                IF ROWBACKSPACES > 0 THEN
                    BUFFERTEXT(ROW) = MID(BUFFERTEXT(ROW), ROWBACKSPACES + 1)
                    IF SELANCHORROW = ROW THEN
                        SELANCHORCOL -= IIF(SELANCHORCOL < ROWBACKSPACES, _
                                            SELANCHORCOL, ROWBACKSPACES)
                    END IF
                    IF BUFFERROW = ROW THEN
                        BUFFERCOL -= IIF(BUFFERCOL < ROWBACKSPACES, _
                                         BUFFERCOL, ROWBACKSPACES)
                    END IF
                END IF
            NEXT ROW
            UPDATESELECTION()
            TARGETCOL = BUFFERCOL
        ELSE
            DIM TEXTSTART AS INTEGER = LEN(BUFFERTEXT(BUFFERROW)) - _
                                       LEN(LTRIM(BUFFERTEXT(BUFFERROW)))
            DIM OLDLEFTPART AS STRING = LEFT(BUFFERTEXT(BUFFERROW), TEXTSTART)
            DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), TEXTSTART + 1)
            DIM OLDBUFFERCOL AS INTEGER = BUFFERCOL
            IF TEXTSTART > 0 THEN
                DIM BACKSPACES AS INTEGER = LEN(OLDLEFTPART) MOD TABSPACES
                IF BACKSPACES = 0 THEN BACKSPACES = TABSPACES
                DIM LEFTPART AS STRING = RIGHT(OLDLEFTPART, LEN(OLDLEFTPART) - BACKSPACES)
                BUFFERTEXT(BUFFERROW) = LEFTPART & RIGHTPART
                BUFFERCOL -= IIF(BUFFERCOL < BACKSPACES, BUFFERCOL, BACKSPACES)
                TARGETCOL = BUFFERCOL
            END IF
        END IF
        REVEALCURSORHORIZONTALLY()
        COMMITBUFFEREDIT("DEDENT")
        IF NOT DEDENTSELECTION THEN REQUESTSYNTAXROWREFRESH(BUFFERROW)
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                               NORMAL KEYS
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) >= ASSPACE THEN
        IF EDITKEY = " " ANDALSO SHIFTBLOCKSELECTIONRIGHT(1) THEN EXIT SUB
        IF EDITKEY <> " " ANDALSO INSERTTEXTLEFTBLOCKSELECTION(EDITKEY) THEN EXIT SUB
        DIM TYPINGSELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
        DIM CLOSINGSTATEMENT AS STRING
        IF IDENTIFIERCOMPLETIONENABLED ANDALSO EDITKEY = " " THEN
            IF TYPINGSELECTION = FALSE THEN _
                CLOSINGSTATEMENT = _
                    MATCHINGCLOSINGSTATEMENT(BUFFERTEXT(BUFFERROW), BUFFERCOL)
        END IF
        IF TYPINGSELECTION THEN
            DIM TYPINGSELECTIONROWCOUNT AS INTEGER = _
                SELECTBOTTOM - SELECTTOP + 1
            DIM TYPINGSELECTIONAFTERCOUNT AS INTEGER = 1
            IF SELECTMODE = "BLK" THEN _
                TYPINGSELECTIONAFTERCOUNT = TYPINGSELECTIONROWCOUNT
            BEGINBUFFEREDIT(SELECTTOP, TYPINGSELECTIONROWCOUNT, _
                            TYPINGSELECTIONAFTERCOUNT)
        END IF
        DIM TYPINGROW AS INTEGER = BUFFERROW
        DIM TYPINGCOL AS INTEGER = BUFFERCOL
        IF NOT ISIDENTIFIERCHAR(ASC(EDITKEY)) THEN
            IF NOT TYPINGSELECTION THEN COLLECTCURRENTROWDECLARATIONS(TYPINGROW)
            IDENTIFIERDECLARATIONEDITROW = -1
            IDENTIFIERDECLARATIONEDITBUFFERID = 0
        END IF
        DIM TYPINGTARGETCOL AS INTEGER = TARGETCOL
        DIM TYPINGTOP AS INTEGER = BUFFERTOP
        DIM TYPINGLEFT AS INTEGER = BUFFERLEFT
        DIM NORMALKEYSELECTION AS BOOLEAN = DELETESELECTION()
        DIM TYPINGREMOVEDTEXT AS STRING
        IF NOT INSERTMODE AND NOT NORMALKEYSELECTION THEN _
            TYPINGREMOVEDTEXT = MID(BUFFERTEXT(BUFFERROW), BUFFERCOL + 1, 1)
        DIM LEFTPART  AS STRING = LEFT(BUFFERTEXT(BUFFERROW), BUFFERCOL)
        DIM RIGHTPART AS STRING = MID(BUFFERTEXT(BUFFERROW), BUFFERCOL + 1)
        IF INSERTMODE OR NORMALKEYSELECTION THEN
            BUFFERTEXT(BUFFERROW) = LEFTPART & EDITKEY & RIGHTPART
        ELSE
            BUFFERTEXT(BUFFERROW) = LEFTPART & EDITKEY & RIGHT(RIGHTPART, LEN(RIGHTPART) - 1)
        END IF
        BUFFERCOL += 1
        TARGETCOL = BUFFERCOL
        IF ISIDENTIFIERCHAR(ASC(EDITKEY)) THEN
            IDENTIFIERDECLARATIONEDITROW = TYPINGROW
            IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID()
        END IF
        IF BUFFERCOL > BUFFERLEFT + VISIBLECOLS THEN
            BUFFERLEFT = BUFFERCOL - VISIBLECOLS
        END IF
        IF NORMALKEYSELECTION THEN
            COMMITBUFFEREDIT("TYPESELECTION")
        ELSE
            RECORDTYPINGEDIT(EDITKEY, TYPINGREMOVEDTEXT, TYPINGROW, TYPINGCOL, _
                             TYPINGTARGETCOL, TYPINGTOP, TYPINGLEFT)
        END IF
        DIM CLOSINGSTATEMENTINSERTED AS BOOLEAN
        IF CLOSINGSTATEMENT <> "" THEN _
            CLOSINGSTATEMENTINSERTED = _
                INSERTMATCHINGCLOSINGSTATEMENT(CLOSINGSTATEMENT, TYPINGROW)
        IF CLOSINGSTATEMENTINSERTED THEN
            REDRAWALL()
        ELSEIF NOT NORMALKEYSELECTION ANDALSO BUFFERTOP = TYPINGTOP ANDALSO _
           BUFFERLEFT = TYPINGLEFT THEN
            REDRAWTYPINGROW()
        ELSE
            REDRAWALL()
        END IF
        IF ISIDENTIFIERCHAR(ASC(EDITKEY)) OR EDITKEY = "." THEN
            SHOWIDENTIFIERCOMPLETION()
        ELSE
            IDENTIFIERCOMPLETIONDISMISSEDBUFFERID = 0
            IDENTIFIERCOMPLETIONDISMISSEDROW = -1
            IDENTIFIERCOMPLETIONDISMISSEDCOL = -1
        END IF
    END IF
    
END SUB

'==================================================================================================
'                                                                            HANDLE MOUSE INPUT
'==================================================================================================
SUB HANDLEMOUSEINPUT(BYREF HSCROLLTIME AS DOUBLE, BYREF HSCROLLDIRECTION AS INTEGER, _
                     BYREF VSCROLLTIME AS DOUBLE, BYREF VSCROLLDIRECTION AS INTEGER)
    
    '----------------------------------------------------------------------------------------------
    '                                                                 MOUSE LEFT CLICK (CURSOR)
    '----------------------------------------------------------------------------------------------
    DIM SCROLLMOUSEACTIVE AS BOOLEAN = FALSE
    IF MOUSEY >= 1 AND MOUSEY <= VISIBLEROWS THEN
        IF SCROLLDRAGGING THEN
            SCROLLMOUSEACTIVE = TRUE
        ELSEIF MOUSEX >= 1 AND MOUSEX <= 2 THEN
            SCROLLMOUSEACTIVE = TRUE
        END IF
    END IF
    IF MOUSELEFT THEN
        IF MOUSEDRAGGING = FALSE THEN
            IF SCROLLMOUSEACTIVE THEN
                DIM SCROLLRANGE      AS INTEGER = MAXIMUMBUFFERTOP()
                DIM SCROLLTOTALLINES AS INTEGER = SCROLLRANGE + VISIBLEROWS
                DIM SCROLLKNOBHEIGHT AS INTEGER = 0
                IF SCROLLRANGE > 0 THEN
                    SCROLLKNOBHEIGHT = (VISIBLEROWS * VISIBLEROWS) \ SCROLLTOTALLINES
                    IF SCROLLKNOBHEIGHT < 1 THEN SCROLLKNOBHEIGHT = 1
                END IF
                DIM SCROLLTRACKRANGE AS INTEGER = VISIBLEROWS - SCROLLKNOBHEIGHT
                DIM SCROLLKNOBROW    AS INTEGER = 0
                IF SCROLLRANGE > 0 THEN
                    SCROLLKNOBROW = (BUFFERTOP * SCROLLTRACKRANGE) \ SCROLLRANGE
                END IF
                DIM MOUSESCROLLROW AS INTEGER = MOUSEY - 1
                IF NOT SCROLLDRAGGING THEN
                    IF MOUSESCROLLROW >= SCROLLKNOBROW AND _
                        MOUSESCROLLROW < SCROLLKNOBROW + SCROLLKNOBHEIGHT THEN
                        SCROLLGRABROW = MOUSESCROLLROW - SCROLLKNOBROW
                    ELSE
                        SCROLLGRABROW = SCROLLKNOBHEIGHT \ 2
                    END IF
                    SCROLLDRAGGING = TRUE
                END IF
                DIM NEWSCROLLKNOBROW AS INTEGER = MOUSESCROLLROW - SCROLLGRABROW
                IF MOUSESCROLLROW >= VISIBLEROWS - 1 THEN
                    NEWSCROLLKNOBROW = SCROLLTRACKRANGE
                ELSE
                    IF NEWSCROLLKNOBROW < 0 THEN NEWSCROLLKNOBROW = 0
                    IF NEWSCROLLKNOBROW > SCROLLTRACKRANGE THEN _
                        NEWSCROLLKNOBROW = SCROLLTRACKRANGE
                END IF
                DIM NEWBUFFERTOP AS INTEGER = 0
                IF NEWSCROLLKNOBROW = SCROLLTRACKRANGE THEN
                    NEWBUFFERTOP = SCROLLRANGE
                ELSEIF SCROLLTRACKRANGE > 0 THEN
                    NEWBUFFERTOP = (NEWSCROLLKNOBROW * SCROLLRANGE + SCROLLTRACKRANGE \ 2) \ _
                                    SCROLLTRACKRANGE
                END IF
                IF NEWBUFFERTOP <> BUFFERTOP THEN
                    SCROLLTO(NEWBUFFERTOP)
                    REDRAWALL()
                END IF
            END IF
        END IF
    ELSE
        SCROLLDRAGGING = FALSE
    END IF
    
    DIM MOUSEEDITORROW AS INTEGER = BUFFERTOP + (MOUSEY - 1)
    IF MOUSEEDITORROW < 0 THEN MOUSEEDITORROW = 0
    IF MOUSEEDITORROW > UBOUND(BUFFERTEXT) THEN MOUSEEDITORROW = UBOUND(BUFFERTEXT)
    DIM NEWEDGESCROLLDIRECTION AS INTEGER = 0
    
    IF MOUSELEFT THEN
        IF MOUSEDRAGGING AND MOUSEY >= 1 AND MOUSEY <= VISIBLEROWS THEN
            IF MOUSEX <= GUTTERCOLS - 2 THEN
                IF BUFFERLEFT > 0 THEN
                    NEWEDGESCROLLDIRECTION = -1
                ELSEIF MOUSEEDITORROW <> BUFFERROW OR BUFFERCOL <> 0 THEN
                    BUFFERROW = MOUSEEDITORROW
                    BUFFERCOL = 0
                    TARGETCOL = BUFFERCOL
                    UPDATESELECTION()
                    REDRAWALL()
                END IF
            ELSEIF MOUSEX = SCREENCOLS - 1 THEN
                IF SELECTMODE = "BLK" THEN
                    NEWEDGESCROLLDIRECTION = 1
                ELSEIF LEN(BUFFERTEXT(BUFFERROW)) > BUFFERLEFT + VISIBLECOLS THEN
                    NEWEDGESCROLLDIRECTION = 1
                ELSEIF MOUSEEDITORROW <> BUFFERROW OR _
                        BUFFERCOL <> LEN(BUFFERTEXT(MOUSEEDITORROW)) THEN
                    BUFFERROW = MOUSEEDITORROW
                    BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
                    TARGETCOL = BUFFERCOL
                    UPDATESELECTION()
                    REDRAWALL()
                END IF
            END IF
        END IF
    END IF
    
    DIM EDGESCROLLNOW AS DOUBLE = TIMER
    IF EDGESCROLLNOW < HSCROLLTIME THEN HSCROLLTIME = EDGESCROLLNOW
    IF NEWEDGESCROLLDIRECTION <> HSCROLLDIRECTION THEN
        HSCROLLDIRECTION = NEWEDGESCROLLDIRECTION
        HSCROLLTIME = EDGESCROLLNOW - (1.0 / SCROLLSPEEDH)
    END IF
    IF HSCROLLDIRECTION <> 0 THEN
        DIM EDGESCROLLSTEPS AS INTEGER = INT((EDGESCROLLNOW - HSCROLLTIME) * _
                                                SCROLLSPEEDH)
        IF EDGESCROLLSTEPS > 0 THEN
            IF HSCROLLDIRECTION < 0 THEN
                IF EDGESCROLLSTEPS > BUFFERLEFT THEN EDGESCROLLSTEPS = BUFFERLEFT
                BUFFERLEFT -= EDGESCROLLSTEPS
                BUFFERCOL = BUFFERLEFT
            ELSE
                IF SELECTMODE <> "BLK" THEN
                    DIM HIDDENCOLS AS INTEGER = LEN(BUFFERTEXT(BUFFERROW)) - _
                                                (BUFFERLEFT + VISIBLECOLS)
                    IF EDGESCROLLSTEPS > HIDDENCOLS THEN EDGESCROLLSTEPS = HIDDENCOLS
                END IF
                BUFFERLEFT += EDGESCROLLSTEPS
                BUFFERCOL = BUFFERLEFT + VISIBLECOLS
                IF SELECTMODE <> "BLK" AND _
                    BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
                    BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
            END IF
            TARGETCOL = BUFFERCOL
            UPDATESELECTION()
            HSCROLLTIME += EDGESCROLLSTEPS / SCROLLSPEEDH
            REDRAWALL()
        END IF
    END IF
    
    DIM NEWVEDGESCROLLDIRECTION AS INTEGER = 0
    
    IF MOUSELEFT THEN
        IF MOUSEDRAGGING THEN
            IF MOUSEY = 0 AND BUFFERTOP > 0 THEN
                NEWVEDGESCROLLDIRECTION = -1
            ELSEIF MOUSEY = SCREENROWS - 1 AND _
                    BUFFERTOP < MAXIMUMBUFFERTOP() THEN
                NEWVEDGESCROLLDIRECTION = 1
            END IF
        END IF
    END IF
    DIM VEDGESCROLLNOW AS DOUBLE = TIMER
    IF VEDGESCROLLNOW < VSCROLLTIME THEN VSCROLLTIME = VEDGESCROLLNOW
    IF NEWVEDGESCROLLDIRECTION <> VSCROLLDIRECTION THEN
        VSCROLLDIRECTION = NEWVEDGESCROLLDIRECTION
        VSCROLLTIME = VEDGESCROLLNOW - (1.0 / SCROLLSPEEDV)
    END IF
    IF VSCROLLDIRECTION <> 0 THEN
        DIM VEDGESCROLLSTEPS AS INTEGER = INT((VEDGESCROLLNOW - VSCROLLTIME) * _
                                                SCROLLSPEEDV)
        IF VEDGESCROLLSTEPS > 0 THEN
            IF VSCROLLDIRECTION < 0 THEN
                IF VEDGESCROLLSTEPS > BUFFERTOP THEN VEDGESCROLLSTEPS = BUFFERTOP
                BUFFERTOP -= VEDGESCROLLSTEPS
                BUFFERROW = BUFFERTOP
            ELSE
                DIM MAXBUFFERTOP AS INTEGER = MAXIMUMBUFFERTOP()
                IF VEDGESCROLLSTEPS > MAXBUFFERTOP - BUFFERTOP THEN _
                    VEDGESCROLLSTEPS = MAXBUFFERTOP - BUFFERTOP
                BUFFERTOP += VEDGESCROLLSTEPS
                BUFFERROW = BUFFERTOP + VISIBLEROWS - 1
                IF BUFFERROW > UBOUND(BUFFERTEXT) THEN BUFFERROW = UBOUND(BUFFERTEXT)
            END IF
            BUFFERCOL = TARGETCOL
            IF SELECTMODE <> "BLK" AND _
                BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
                BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
            UPDATESELECTION()
            VSCROLLTIME += VEDGESCROLLSTEPS / SCROLLSPEEDV
            REDRAWALL()
        END IF
    END IF
    
    DIM TEXTDRAGACTIVE AS INTEGER = 0
    IF SCROLLDRAGGING = FALSE THEN TEXTDRAGACTIVE = MOUSELEFT
    IF TEXTDRAGACTIVE AND MOUSEY >= 1 AND MOUSEY <= VISIBLEROWS AND _
        MOUSEX >= GUTTERCOLS - 1 AND MOUSEX < SCREENCOLS - 1 THEN
        IF MOUSECHANGED THEN
            DIM NEWROW AS INTEGER = MOUSEEDITORROW
            IF NEWROW < 0 THEN NEWROW = 0
            IF NEWROW > UBOUND(BUFFERTEXT) THEN NEWROW = UBOUND(BUFFERTEXT)
            DIM NEWCOL AS INTEGER = BUFFERLEFT + (MOUSEX - (GUTTERCOLS - 1))
            IF NEWCOL < 0 THEN NEWCOL = 0
            DIM RAWNEWCOL AS INTEGER = NEWCOL
            IF (SELECTMODE <> "BLK" OR NOT MOUSEDRAGGING) AND _
                NEWCOL > LEN(BUFFERTEXT(NEWROW)) THEN _
                NEWCOL = LEN(BUFFERTEXT(NEWROW))
            BUFFERROW = NEWROW
            BUFFERCOL = NEWCOL
            TARGETCOL = BUFFERCOL
            IF NOT MOUSEDRAGGING THEN
                CLEARSELECTION()
                IF NOT BUFFERREADONLY THEN
                    MOUSEDRAGANCHORCOL = RAWNEWCOL
                    SELECTCUT = FALSE : SELECTCOPIED = FALSE : SELECTPASTED = FALSE
                    DIM CLICKNOW AS DWORD = GETTICKCOUNT()
                    IF MOUSEX = LASTCLICKX AND MOUSEY = LASTCLICKY AND _
                        CLICKNOW - LASTCLICKTIME <= GETDOUBLECLICKTIME() THEN
                        MOUSECLICKS += 1
                        IF MOUSECLICKS > 4 THEN MOUSECLICKS = 1
                    ELSE
                        MOUSECLICKS = 1
                    END IF
                    LASTCLICKX = MOUSEX
                    LASTCLICKY = MOUSEY
                    LASTCLICKTIME = CLICKNOW
                    SELECT CASE MOUSECLICKS
                        CASE 2 : SELECTWORDAT(NEWROW, NEWCOL)
                        CASE 3 : SELECTLINEAT(NEWROW)
                        CASE 4 : SELECTALLTEXT()
                    END SELECT
                    MOUSEDRAGGING = TRUE
                END IF
            ELSE
                SELECTING = TRUE
                SELECTLINE = FALSE
                IF SELECTMODE = "BLK" THEN SELANCHORCOL = MOUSEDRAGANCHORCOL
                UPDATESELECTION()
            END IF
            REDRAWALL()
        END IF
    ELSEIF NOT MOUSELEFT THEN
        IF MOUSEDRAGGING THEN
            MOUSEDRAGGING = FALSE
        END IF
    END IF
END SUB

'==================================================================================================
'                                                                                INITIALIZATION
'==================================================================================================

CLS
DIM STARTUPBUFFEROPENED AS BOOLEAN
FOR ARG AS INTEGER = 1 TO ARGCOUNT
    DIM STARTUPARGUMENT AS STRING = COMMAND(ARG)
    DIM UPPERSTARTUPARGUMENT AS STRING = UCASE(STARTUPARGUMENT)
    DIM ARGUMENTOPENED AS BOOLEAN
    IF UPPERSTARTUPARGUMENT = "--HELP" OR _
       UPPERSTARTUPARGUMENT = "-H" OR _
       UPPERSTARTUPARGUMENT = "-?" OR _
       UPPERSTARTUPARGUMENT = "/H" OR _
       UPPERSTARTUPARGUMENT = "/?" THEN
        ARGUMENTOPENED = OPENHELP()
    ELSEIF UPPERSTARTUPARGUMENT = "--CHANGELOG" THEN
        ARGUMENTOPENED = OPENCHANGELOG()
    ELSEIF UPPERSTARTUPARGUMENT = "--LICENSE" THEN
        ARGUMENTOPENED = OPENLICENSE()
    ELSEIF UPPERSTARTUPARGUMENT = "--VERSION" THEN
        ARGUMENTOPENED = FALSE
    ELSEIF ISVALIDFILETYPE(STARTUPARGUMENT) THEN
        ARGUMENTOPENED = LOADFILE(STARTUPARGUMENT, ACTIVEBUFFERISVALID())
    ELSE
        MESSAGEBEEP(MB_ICONEXCLAMATION)
    END IF
    IF ARGUMENTOPENED THEN STARTUPBUFFEROPENED = TRUE
NEXT ARG
IF NOT STARTUPBUFFEROPENED THEN NEWFILE()

'==================================================================================================
'                                                            MAIN MOUSE AND KEYBOARD INPUT LOOP
'==================================================================================================

DIM KEY                      AS STRING
DIM TEXTKEY                  AS BOOLEAN
DIM EXTENDEDKEY              AS BOOLEAN
DIM EDGESCROLLTIME           AS DOUBLE  = TIMER
DIM EDGESCROLLDIRECTION      AS INTEGER = 0
DIM VEDGESCROLLTIME          AS DOUBLE  = TIMER
DIM VEDGESCROLLDIRECTION     AS INTEGER = 0
DIM CAPSLOCKSTATUS           AS BOOLEAN = LOCKKEYACTIVE(VK_CAPITAL)
DIM LASTCAPSLOCKSTATUS       AS BOOLEAN = CAPSLOCKSTATUS
DIM NUMLOCKSTATUS            AS BOOLEAN = LOCKKEYACTIVE(VK_NUMLOCK)
DIM LASTNUMLOCKSTATUS        AS BOOLEAN = NUMLOCKSTATUS
DIM SCROLLLOCKSTATUS         AS BOOLEAN = LOCKKEYACTIVE(VK_SCROLL)
DIM LASTSCROLLLOCKSTATUS     AS BOOLEAN = SCROLLLOCKSTATUS
DIM CONSOLEZOOMPENDING       AS BOOLEAN
DIM CONSOLEZOOMLASTEVENT     AS DOUBLE
DO
    POLLMOUSE()                                             ' POLL MOUSE BEFORE INKEY
    IF MOUSECTRLWHLMOVED THEN
        CONSOLEZOOMPENDING = TRUE
        CONSOLEZOOMLASTEVENT = TIMER
    END IF
    IF CONSOLEZOOMPENDING THEN
        DIM CONSOLEZOOMELAPSED AS DOUBLE = TIMER - CONSOLEZOOMLASTEVENT
        IF CONSOLEZOOMELAPSED < 0 THEN CONSOLEZOOMELAPSED += 86400
        IF CONSOLEZOOMELAPSED >= .05 THEN
            UPDATECONSOLEDIMENSIONS(TRUE)
            CONSOLEZOOMPENDING = FALSE
        END IF
    ELSE
        UPDATECONSOLEDIMENSIONS()
    END IF
    CAPSLOCKSTATUS = LOCKKEYACTIVE(VK_CAPITAL)
    NUMLOCKSTATUS = LOCKKEYACTIVE(VK_NUMLOCK)
    SCROLLLOCKSTATUS = LOCKKEYACTIVE(VK_SCROLL)
    IF (SHOWMOUSESTATUS AND MOUSECHANGED) OR _
        CAPSLOCKSTATUS <> LASTCAPSLOCKSTATUS OR _
        NUMLOCKSTATUS <> LASTNUMLOCKSTATUS OR _
        SCROLLLOCKSTATUS <> LASTSCROLLLOCKSTATUS THEN _
            DRAWSTATUSBAR()                                 ' UPDATE MOUSE AND CAPSLOCK STATUS
    LASTCAPSLOCKSTATUS = CAPSLOCKSTATUS
    LASTNUMLOCKSTATUS = NUMLOCKSTATUS
    LASTSCROLLLOCKSTATUS = SCROLLLOCKSTATUS
    KEY = INKEY                                             ' GET KEY FROM KEYBOARD BUFFER
    EXTENDEDKEY = (LEN(KEY) = 2 AND _
                   (ASC(LEFT(KEY, 1)) = 0 OR _
                    ASC(LEFT(KEY, 1)) = 255))               ' EXTENDED KEYS START WITH &H0 OR &HF
    TEXTKEY     = (LEN(KEY) > 0 AND NOT EXTENDEDKEY)        ' TEXT KEYS DON'T
    IF (LEN(KEY) <> 1 OR ASC(KEY) > 127) THEN               ' IF IT IS NOT A SINGLE TEXT CHARACTER
        IF TEXTKEY THEN TEXTKEY = FALSE                     ' IF IT LOOKS LIKE A TEXTKEY IT'S NOT
        MESSAGEBEEP(MB_ICONEXCLAMATION)                     ' HANDLED YET, SO BEEP
    END IF
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCX)) THEN SELECTCUT    = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCC)) THEN SELECTCOPIED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCV)) THEN SELECTPASTED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCZ)) THEN UNDOHANDLED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCY)) THEN REDOHANDLED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND (MULTIKEY(SCQ) OR _
                                     MULTIKEY(SCO) OR _
                                     MULTIKEY(SCS) OR _
                                     MULTIKEY(SCN))) THEN FILECOMMANDHANDLED = FALSE
    IF NOT ((MULTIKEY(SCCONTROL) AND MULTIKEY(SCTAB)) OR _
            (MULTIKEY(SCCONTROL) AND MULTIKEY(SCB))) THEN BUFFERCOMMANDHANDLED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCD)) THEN DEFINITIONCOMMANDHANDLED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCE)) THEN EXECUTECOMMANDHANDLED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCI)) THEN COMPLETIONCOMMANDHANDLED = FALSE
    IF NOT MULTIKEY(SCF1) THEN HELPCOMMANDHANDLED = FALSE
    IF NOT MULTIKEY(SCF10) THEN LOGCOMMANDHANDLED = FALSE
    IF LEN(KEY) > 0 THEN
        DIM ENDTYPINGWITHKEY AS BOOLEAN = NOT (TEXTKEY ANDALSO ASC(KEY) >= ASSPACE)
        IF IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
           IDENTIFIERDECLARATIONEDITROW >= 0 THEN
            DIM RELEASEDECLARATIONEDIT AS BOOLEAN
            IF EXTENDEDKEY THEN
                RELEASEDECLARATIONEDIT = _
                    ASC(RIGHT(KEY, 1)) <> SCDELETE
            ELSEIF TEXTKEY THEN
                IF ASC(KEY) < ASSPACE ANDALSO _
                   ASC(KEY) <> ASBACKSPACE ANDALSO ASC(KEY) <> ASTAB ANDALSO _
                   ASC(KEY) <> 127 THEN _
                    RELEASEDECLARATIONEDIT = TRUE
            END IF
            IF RELEASEDECLARATIONEDIT THEN
                COLLECTCURRENTROWDECLARATIONS(IDENTIFIERDECLARATIONEDITROW)
                IDENTIFIERDECLARATIONEDITROW = -1
                IDENTIFIERDECLARATIONEDITBUFFERID = 0
            END IF
        END IF
        IF ENDTYPINGWITHKEY THEN ENDTYPINGTRANSACTION()     ' BREAK OFF UNDO CHUNK WITH MOVE KEYS
    END IF
    IF MOUSELEFT OR MOUSERIGHT OR MOUSEMIDDLE THEN
        IF IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
           IDENTIFIERDECLARATIONEDITROW >= 0 THEN
            COLLECTCURRENTROWDECLARATIONS(IDENTIFIERDECLARATIONEDITROW)
            IDENTIFIERDECLARATIONEDITROW = -1
            IDENTIFIERDECLARATIONEDITBUFFERID = 0
        END IF
        ENDTYPINGTRANSACTION()                              ' BREAK OFF UNDO CHUNK WITH MOUSE BTNS
    ELSEIF MOUSEWHLMOVED THEN
        IF IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
           IDENTIFIERDECLARATIONEDITROW >= 0 THEN
            COLLECTCURRENTROWDECLARATIONS(IDENTIFIERDECLARATIONEDITROW)
            IDENTIFIERDECLARATIONEDITROW = -1
            IDENTIFIERDECLARATIONEDITBUFFERID = 0
        END IF
        ENDTYPINGTRANSACTION()                              ' BREAK OFF UNDO CHUNK WITH MOUSE WHL
    END IF
    
    IF TEXTKEY AND ASC(KEY) = ASESCAPE THEN
        CLEARSELECTION()
        REDRAWALL()
        KEY = ""
        TEXTKEY = FALSE
    END IF
    
    IF HANDLEMAINCOMMANDKEYS() THEN EXIT DO
    IF DISCARDCURRENTINPUTKEY THEN
        KEY = ""
        TEXTKEY = FALSE
        EXTENDEDKEY = FALSE
        DISCARDCURRENTINPUTKEY = FALSE
        DO
            KEY = INKEY
        LOOP WHILE LEN(KEY) > 0
        KEY = ""
    END IF
    
    HANDLENAVIGATIONKEYS(KEY, TEXTKEY, EXTENDEDKEY)
    HANDLEEDITKEYS(KEY, TEXTKEY, EXTENDEDKEY)
    HANDLEMOUSEINPUT(EDGESCROLLTIME, EDGESCROLLDIRECTION, _
                     VEDGESCROLLTIME, VEDGESCROLLDIRECTION)
    
    '==============================================================================================
    '                                                               CLEAR KEYBOARD INPUT BUFFER
    '==============================================================================================
    WHILE LEN(KEY) : KEY = INKEY : WEND
LOOP

'==================================================================================================
'                                                                                       CLEANUP
'==================================================================================================

CLS

'==================================================================================================
'                                                  WINDOWS CONSOLE API (RESTORE PREVIOUS STATE)
'==================================================================================================

WRITECONSOLEOUTPUTW(CONSOLEOUTPUTHANDLE, @CONBUF(0), CONBUFSIZE, CONBUFCOORD, @CONRECT)
SETCONSOLECURSORPOSITION(CONSOLEOUTPUTHANDLE, TYPE<COORD>(CONCOL, CONROW))
SETCONSOLECURSORINFO(CONSOLEOUTPUTHANDLE, @ORIGINALCURSORINFO)
SETCONSOLEMODE(CONSOLEOUTPUTHANDLE, ORIGINALOUTPUTMODE)     ' RESTORE AUTO-WRAP
SETCONSOLEMODE(CONSOLEINPUTHANDLE, ORIGINALINPUTMODE)       ' RESTORE KEYBOARD MODE

SETCONSOLECP(ORIGINALINPUTCP)                               ' RESTORE ORIGINAL INPUT  CODEPAGE
SETCONSOLEOUTPUTCP(ORIGINALOUTPUTCP)                        ' RESTORE ORIGINAL OUTPUT CODEPAGE

FLUSHCONSOLEINPUTBUFFER(CONSOLEINPUTHANDLE)                 ' PREVENT KEYS LEAKING OUT
