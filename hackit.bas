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
#DEFINE KEYFIRSTREPEATPAUSE        0.25                      ' PAUSE BEFORE A HELD KEY REPEATS
#DEFINE KEYNEXTREPEATPAUSE         0.05                      ' PAUSE BETWEEN HELD KEY REPEATS

#DEFINE GUTTERWIDTH              12                         ' THE WIDTH OF THE LINE NUMBER GUTTER
#DEFINE TABWIDTH                  4                         ' THE WIDTH OF ONE TABULATOR IN SPACES
#DEFINE SCROLLWIDTH               3                         ' THE WIDTH OF A WHEEL SCROLL IN LINES
#DEFINE SCROLLSPEEDH             20                         ' HORIZONTAL MOUSE SCROLL SPEED
#DEFINE SCROLLSPEEDV             10                         ' VERTICAL MOUSE SCROLL SPEED
#DEFINE VALIDFILEEXTENSIONS "*.*"                       ' LIST OF ".EXT;.EXT" OR "*.*" FOR ANY FILE
#DEFINE CTRLHOTKEYPREVIEWENABLED FALSE

'--------------------------------------------------------------------------------------------------
'                                                               CP 437 IBM-PC CHARACTER CODES
'--------------------------------------------------------------------------------------------------

#DEFINE ASCNUL                                  0
#DEFINE ASCSTARTOFHEADING                       1
#DEFINE ASCBACKSPACE                            8
#DEFINE ASCTAB                                  9
#DEFINE ASCLINEFEED                            10
#DEFINE ASCENTER                               13
#DEFINE ASCCHEVRONRIGHT                        16
#DEFINE ASCCHEVRONLEFT                         17
#DEFINE ASCPILCROW                             20
#DEFINE ASCMIDDLEBLOCK                         22
#DEFINE ASCARROWUP                             24
#DEFINE ASCARROWDOWN                           25
#DEFINE ASCARROWRIGHT                          26
#DEFINE ASCARROWLEFT                           27
#DEFINE ASCESCAPE                              27
#DEFINE ASCCHEVRONUP                           30
#DEFINE ASCCHEVRONDOWN                         31
#DEFINE ASCSPACE                               32
#DEFINE ASCQUOTES                              34
#DEFINE ASCHASH                                35
#DEFINE ASCAMPERSAND                           38
#DEFINE ASCAPOSTROPHE                          39
#DEFINE ASCOPENPAREN                           40
#DEFINE ASCCLOSEPAREN                          41
#DEFINE ASCASTERISK                            42
#DEFINE ASCPLUS                                43
#DEFINE ASCCOMMA                               44
#DEFINE ASCDASH                                45
#DEFINE ASCFULLSTOP                            46
#DEFINE ASCSLASH                               47
#DEFINE ASCZERO                                48
#DEFINE ASCONE                                 49
#DEFINE ASCSEVEN                               55
#DEFINE ASCNINE                                57
#DEFINE ASCCOLON                               58
#DEFINE ASCSEMICOLON                           59
#DEFINE ASCLESSTHAN                            60
#DEFINE ASCEQUALS                              61
#DEFINE ASCGREATERTHAN                         62
#DEFINE ASCAT                                  64
#DEFINE ASCUPPERA                              65
#DEFINE ASCUPPERB                              66
#DEFINE ASCUPPERE                              69
#DEFINE ASCUPPERF                              70
#DEFINE ASCUPPERH                              72
#DEFINE ASCUPPERO                              79
#DEFINE ASCUPPERZ                              90
#DEFINE ASCOPENBRACKET                         91
#DEFINE ASCBACKSLASH                           92
#DEFINE ASCCLOSEBRACKET                        93
#DEFINE ASCCARET                               94
#DEFINE ASCUNDERSCORE                          95
#DEFINE ASCLOWERA                              97
#DEFINE ASCLOWERE                             101
#DEFINE ASCLOWERF                             102
#DEFINE ASCLOWERZ                             122
#DEFINE ASCOPENBRACE                          123
#DEFINE ASCCLOSEBRACE                         125
#DEFINE ASCDELETE                             127
#DEFINE ASCGUILLEMENTLEFT                     174
#DEFINE ASCGUILLEMENTRIGHT                    175
#DEFINE ASCMEDIUMSHADE                        177
#DEFINE ASCSINGLEEDGEVERTICAL                 179
#DEFINE ASCSINGLECORNERTOPRIGHT               191
#DEFINE ASCSINGLECORNERTOPLEFT                218
#DEFINE ASCFULLBLOCK                          219
#DEFINE ASCLOWERBLOCK                         220
#DEFINE ASCBLACKSQUARE                        254

#DEFINE UTF8BOMBYTE1                          239
#DEFINE UTF8BOMBYTE2                          187
#DEFINE UTF8BOMBYTE3                          191
#DEFINE UTF16LEBOMBYTE1                       &HFF
#DEFINE UTF16LEBOMBYTE2                       &HFE
#DEFINE UTF16BEBOMBYTE1                       &HFE
#DEFINE UTF16BEBOMBYTE2                       &HFF
#DEFINE UTFBOMZEROBYTE                        &H00

'--------------------------------------------------------------------------------------------------
'                                                                 CP 437 IBM-PC CHARACTER ICONS
'--------------------------------------------------------------------------------------------------

#DEFINE MLC             CHR(ASCSINGLECORNERTOPLEFT)         ' MOUSE LEFT CORNER
#DEFINE MRC             CHR(ASCSINGLECORNERTOPRIGHT)        ' MOUSE RIGHT CORNER
#DEFINE MBU             CHR(ASCMIDDLEBLOCK)                 ' MOUSE BUTTON UP       (45 = "-")
#DEFINE MBD             CHR(ASCLOWERBLOCK)                  ' MOUSE BUTTON DOWN     (95 = "_")
#DEFINE MWU             CHR(ASCCHEVRONUP)                   ' MOUSE WHEEL UP        (OR 24)
#DEFINE MWD             CHR(ASCCHEVRONDOWN)                 ' MOUSE WHEEL DOWN      (OR 25)
#DEFINE SBB             CHR(ASCMEDIUMSHADE)                 ' SCROLLBAR BACKGROUND  (50% GRAY)
#DEFINE SBK             CHR(ASCFULLBLOCK)                   ' SCROLLBAR KNOB
#DEFINE SAU             CHR(ASCARROWUP)                     ' SCROLLARROW UP        (OR 30)
#DEFINE SAD             CHR(ASCARROWDOWN)                   ' SCROLLARROW DOWN      (OR 31)
#DEFINE SAL             CHR(ASCGUILLEMENTLEFT)              ' SCROLLARROW LEFT
#DEFINE SAR             CHR(ASCGUILLEMENTRIGHT)             ' SCROLLARROW RIGHT
#DEFINE PCM             CHR(ASCPILCROW)                     ' PILCROWMARK           (CP 850 > 244)
#DEFINE IDM             CHR(ASCSINGLEEDGEVERTICAL)          ' INDENT MARK           (OR 250)
#DEFINE BLA             CHR(ASCCHEVRONLEFT)                 ' BUFFER LEFT ARROW
#DEFINE BRA             CHR(ASCCHEVRONRIGHT)                ' BUFFER RIGHT ARROW
#DEFINE BAM             CHR(ASCBLACKSQUARE)                 ' BUFFER ACTIVE MARK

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
#DEFINE READONLYMARKFG          DOSRED                      ' READ-ONLY BUFFER MARK FOREGROUND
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
#DEFINE NATIVEFUNCTIONSFG       DOSYELLOW                   ' NATIVE FUNCTION FOREGROUND
#DEFINE USERFUNCTIONSFG         DOSBROWN                    ' USER FUNCTION FOREGROUND
#DEFINE USERTYPESFG             DOSTEAL                     ' USER TYPE FOREGROUND
#DEFINE MACROSFG                DOSBLUE                     ' MACRO FOREGROUND
#DEFINE USERIDENTIFIERSFG       DOSLIGHTGRAY                ' USER IDENTIFIER FOREGROUND

'--------------------------------------------------------------------------------------------------
'                                                                    SYNTAX TOKEN STYLE CODES
'--------------------------------------------------------------------------------------------------

#DEFINE TOKENSTYLENORMAL                     0
#DEFINE TOKENSTYLEUNMATCHEDBRACKET           1
#DEFINE TOKENSTYLEBRACKET                    2
#DEFINE TOKENSTYLESTRING                     3
#DEFINE TOKENSTYLENUMBER                     4
#DEFINE TOKENSTYLECOMMENT                    5
#DEFINE TOKENSTYLEOPERATOR                   6
#DEFINE TOKENSTYLEPREPROCESSOR               7
#DEFINE TOKENSTYLETYPE                       8
#DEFINE TOKENSTYLENATIVEFUNCTION             9
#DEFINE TOKENSTYLEKEYWORD                   10
#DEFINE TOKENSTYLEUSERIDENTIFIER            11
#DEFINE TOKENSTYLESTRUCTURAL                12
#DEFINE TOKENSTYLEUSERFUNCTION              13
#DEFINE TOKENSTYLEUSERTYPE                  14
#DEFINE TOKENSTYLEMACRO                     15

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
#DEFINE SCL                     &H26                        ' L               (CTRL+L LINT)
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
#DEFINE SCN                     &H31                        ' N               (CTRL+N NEW)
#DEFINE SCRSHIFT                &H36                        ' RIGHT SHIFT
#DEFINE SCALT                   &H38                        ' ALT             (CTRL+ALT ALT-GR)
#DEFINE SCCAPSLOCK              &H3A                        ' CAPSLOCK
#DEFINE SCF1                    &H3B                        ' F1              (OPEN HELP PAGE)
#DEFINE SCF2                    &H3C                        ' F2              (OPEN CHANGELOG PAGE)
#DEFINE SCF3                    &H3D                        ' F3              (FIND SHORTCUT)
#DEFINE SCF4                    &H3E                        ' F4              (REPLACE SHORTCUT)
#DEFINE SCF5                    &H3F                        ' F5              (EXEC RUN SHORTCUT)
#DEFINE SCF7                    &H41                        ' F7              (EXEC LINT SHORTCUT)
#DEFINE SCF10                   &H44                        ' F10             (OPEN EXECUTION LOG)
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

DIM SHARED CONSOLEINPUTHANDLE  AS HANDLE : CONSOLEINPUTHANDLE  = GETSTDHANDLE(STD_INPUT_HANDLE)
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
DIM SHARED FILEENCODING  AS STRING  : FILEENCODING  = "ASCII" ' ALIGNING NEW-FILE ENCODING
DIM SHARED FILEPATH      AS STRING  : FILEPATH      = CURDIR ' USE CURRENT DIR IF NO FILEPATH GIVEN
DIM SHARED FILENAME      AS STRING  : FILENAME      = ""
DIM SHARED TARGETCOL     AS INTEGER : TARGETCOL     = 0     ' COLUMN THE CURSOR TRIES TO STICK TO

DIM SHARED FILECHANGED   AS BOOLEAN : FILECHANGED   = FALSE ' TRUE WHEN THERE ARE UNSAVED CHANGES

DIM SHARED BUFFERREADONLY AS BOOLEAN : BUFFERREADONLY = FALSE ' TRUE FOR NAVIGATION READONLY BUFFER
DIM SHARED CTRLHOTKEYPREVIEWACTIVE AS BOOLEAN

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
DIM SHARED EDITHISTORYDIRTY      AS BOOLEAN = TRUE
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
DIM SHARED BLOCKSELECTIONPRIMED AS BOOLEAN

DIM SHARED SELECTCUT     AS BOOLEAN : SELECTCUT     = FALSE ' TRUE WHILE CTRL+X WAS HANDLED
DIM SHARED SELECTCOPIED  AS BOOLEAN : SELECTCOPIED  = FALSE ' TRUE WHILE CTRL+C WAS HANDLED
DIM SHARED SELECTPASTED  AS BOOLEAN : SELECTPASTED  = FALSE ' TRUE WHILE CTRL+V WAS HANDLED
DIM SHARED BLOCKCLIPBOARDTEXT AS STRING
DIM SHARED BLOCKCLIPBOARDWIDTH AS INTEGER
DIM SHARED BLOCKCLIPBOARDHEIGHT AS INTEGER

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

TYPE BRACKETPAIRTYPE
    OPENROW  AS INTEGER
    OPENCOL  AS INTEGER
    CLOSEROW AS INTEGER
    CLOSECOL AS INTEGER
END TYPE

'--------------------------------------------------------------------------------------------------
'                                                                           MULTI BUFFER STATES
'--------------------------------------------------------------------------------------------------

TYPE BUFFERTYPE
    BUFFERID                            AS ULONGINT
    TEXTROWARRAY(ANY)                   AS STRING
    FILEENCODING                        AS STRING
    FILEPATH                            AS STRING
    FILENAME                            AS STRING
    FILECHANGED                         AS BOOLEAN
    BUFFERREADONLY                      AS BOOLEAN
    IDENTIFIERCOMPLETIONENABLED         AS BOOLEAN
    INCLUDEIDENTIFIERCOLLECTIONPENDING  AS BOOLEAN
    SYNTAXSTYLEROWARRAY(ANY)            AS STRING
    CACHEDBRACKETPAIRCOUNT              AS INTEGER
    BRACKETPAIRARRAY(ANY)               AS BRACKETPAIRTYPE
    SYNTAXCACHEVALID                    AS BOOLEAN
    BUFFERTOP                           AS INTEGER
    BUFFERLEFT                          AS INTEGER
    BUFFERROW                           AS INTEGER
    BUFFERCOL                           AS INTEGER
    TARGETCOL                           AS INTEGER
    SELECTMODE                          AS STRING
    SELECTTEXTARRAY(ANY)                AS STRING
    SELECTTOP                           AS INTEGER
    SELECTLEFT                          AS INTEGER
    SELECTBOTTOM                        AS INTEGER
    SELECTRIGHT                         AS INTEGER
    SELANCHORROW                        AS INTEGER
    SELANCHORCOL                        AS INTEGER
    SELECTING                           AS BOOLEAN
    SELECTLINE                          AS BOOLEAN
    SELECTCHANGED                       AS BOOLEAN
    MULTISELECTIONCOUNT                 AS INTEGER
    MULTISELECTIONARRAY(ANY)            AS MULTISELECTIONTYPE
    ACTIVEMULTISELECTION                AS INTEGER
    FINDRANGEACTIVE                     AS BOOLEAN
    FINDRANGEMODE                       AS STRING
    FINDRANGETOP                        AS INTEGER
    FINDRANGELEFT                       AS INTEGER
    FINDRANGEBOTTOM                     AS INTEGER
    FINDRANGERIGHT                      AS INTEGER
    FINDRANGELEFTARRAY(ANY)             AS INTEGER
    FINDRANGERIGHTARRAY(ANY)            AS INTEGER
    EDITHISTORYCOUNT                    AS INTEGER
    EDITHISTORYARRAY(ANY)               AS EDITRECORDTYPE
    EDITHISTORYPOSITION                 AS INTEGER
    SAVEDHISTORYPOSITION                AS INTEGER
    TYPINGTRANSACTIONOPEN               AS BOOLEAN
    LASTTYPINGTIME                      AS DOUBLE
    EDITBEFOREBUFFERARRAY(ANY)          AS STRING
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
DIM SHARED LASTLOGOUTPUT AS STRING
CONST LOGHIDDENMARK = 1                                                                             ' PREFIX OF COLLAPSED LOG LINES
DIM SHARED COMPILERLOGBUFFERID AS ULONGINT
DIM SHARED HELPTOGGLEORIGINBUFFERID AS ULONGINT
DIM SHARED LICENSETOGGLEORIGINBUFFERID AS ULONGINT
DIM SHARED CHANGELOGTOGGLEORIGINBUFFERID AS ULONGINT
DIM SHARED LOGTOGGLEORIGINBUFFERID AS ULONGINT

DECLARE FUNCTION WRITABLECONTEXTBUFFERINDEX() AS INTEGER
DECLARE FUNCTION TOGGLEINCLUDENODE(BYVAL LOGROW AS INTEGER) AS BOOLEAN

'--------------------------------------------------------------------------------------------------
'                                                                         SYNTAX RELATED STATES
'--------------------------------------------------------------------------------------------------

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
DIM SHARED SYNTAXREBUILDOWEDROW AS INTEGER = -1                                                    ' ROW WHOSE EDITS OWE ONE FULL SYNTAX CACHE REBUILD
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
DIM SHARED ACTIVETYPEMEMBERTYPES() AS STRING : REDIM ACTIVETYPEMEMBERTYPES(127)
DIM SHARED ACTIVETYPEMEMBERCOUNT AS INTEGER
DIM SHARED INCLUDEDTYPEMEMBEROWNERS() AS STRING : REDIM INCLUDEDTYPEMEMBEROWNERS(127)
DIM SHARED INCLUDEDTYPEMEMBERNAMES() AS STRING : REDIM INCLUDEDTYPEMEMBERNAMES(127)
DIM SHARED INCLUDEDTYPEMEMBERTYPES() AS STRING : REDIM INCLUDEDTYPEMEMBERTYPES(127)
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
    "|ANY|BOOLEAN|BYTE|DOUBLE|INTEGER|LONG|LONGINT|OBJECT|SHORT|SINGLE|STRING|"_
    "|UBYTE|UINTEGER|ULONG|ULONGINT|USHORT|WSTRING|ZSTRING|"
CONST NATIVEIDENTIFIERNAMES = _
    "|ABS|ACOS|ASC|ASIN|ATAN2|ATN|BIN|BIT|BITRESET|BITSET|BLOAD|BSAVE|CALLOCATE|"_
    "|CAST|CBOOL|CBYTE|CDBL|CHAIN|CHDIR|CHR|CINT|CLNG|CLNGINT|CLOSE|COLOR|COMMAND|COS|CONDCREATE|"_
    "|CPTR|CSHORT|CSIGN|CSNG|CSRLIN|CUBYTE|CUINT|CULNG|CULNGINT|CUNSG|CURDIR|CUSHORT|CVD|CVI|CVL|"_
    "|CVLONGINT|CVS|CVSHORT|DATE|DATEADD|DATEDIFF|DATEPART|DATESERIAL|DATEVALUE|DAY|DEFINED|DIR|"_
    "|DYLIBLOAD|DYLIBSYMBOL|ENVIRON|EOF|ERFN|ERL|ERMN|ERR|EXEC|EXEPATH|EXP|FILEATTR|FILECOPY|"_
    "|FILEDATETIME|FILEEXISTS|FILELEN|FIX|FORMAT|FRAC|FRE|FREEFILE|GET|GETJOYSTICK|GETKEY|"_
    "|GETMOUSE|HEX|HIBYTE|HIWORD|HOUR|IIF|IMAGECREATE|IMAGEINFO|INKEY|INP|INPUT|INSTR|INSTRREV|"_
    "|INT|ISDATE|ISREDIRECTED|KILL|LBOUND|LCASE|LEFT|LEN|LOBYTE|LOC|LOCATE|LOF|LOG|LOWORD|LPOS|"_
    "|LTRIM|MID|MINUTE|MKD|MKDIR|MKI|MKL|MKLONGINT|MKS|MKSHORT|MONTH|MONTHNAME|MULTIKEY|"_
    "|MUTEXCREATE|MUTEXUNLOCK|NAME|NOW|OCT|OFFSETOF|OPEN|PEEK|PMAP|POINT|POINTCOORD|POS|PROCPTR|"_
    "|PUT|REALLOCATE|RGB|RGBA|RIGHT|RMDIR|RND|RTRIM|RUN|SADD|SCREEN|SCREENEVENT|SCREENGLPROC|"_
    "|SCREENLIST|SCREENPTR|SCREENRES|SECOND|SEEK|SGN|SHELL|SIN|SIZEOF|SPACE|SQR|STICK|STR|STRING|"_
    "|STRPTR|TAN|THREADCALL|THREADCREATE|TIME|TIMER|TIMESERIAL|TIMEVALUE|TRIM|TYPE|UBOUND|UCASE|"_
    "|VAL|VAL64|VALINT|VALLNG|VALUINT|VALULNG|VARPTR|WBIN|WCHR|WEEKDAY|WEEKDAYNAME|WHEX|WIDTH|"_
    "|WINPUT|WOCT|WSPACE|WSTR|WSTRING|YEAR|"
CONST PREPROCESSORNAMES = _
    "|ASSERT|CMDLINE|DEFINE|ELSE|ELSEIF|ELSEIFDEF|ELSEIFNDEF|ENDIF|ENDMACRO|ERROR|IF|IFDEF|"_
    "IFNDEF|INCLIB|INCLUDE|LANG|LIBPATH|LINE|MACRO|PRAGMA|UNDEF|"
CONST KEYWORDNAMES = _
    "|ABS|ACOS|ASC|ASIN|ATAN2|ATN|BIN|BIT|BITRESET|BITSET|BLOAD|BSAVE|CALLOCATE|"_
    "|CAST|CBOOL|CBYTE|CDBL|CHAIN|CHDIR|CHR|CINT|CLNG|CLNGINT|CLOSE|COLOR|COMMAND|COS|CONDCREATE|"_
    "|CPTR|CSHORT|CSIGN|CSNG|CSRLIN|CUBYTE|CUINT|CULNG|CULNGINT|CUNSG|CURDIR|CUSHORT|CVD|CVI|CVL|"_
    "|CVLONGINT|CVS|CVSHORT|DATE|DATEADD|DATEDIFF|DATEPART|DATESERIAL|DATEVALUE|DAY|DEFINED|DIR|"_
    "|DYLIBLOAD|DYLIBSYMBOL|ENVIRON|EOF|ERFN|ERL|ERMN|ERR|EXEC|EXEPATH|EXP|FILEATTR|FILECOPY|"_
    "|FILEDATETIME|FILEEXISTS|FILELEN|FIX|FORMAT|FRAC|FRE|FREEFILE|GET|GETJOYSTICK|GETKEY|"_
    "|GETMOUSE|HEX|HIBYTE|HIWORD|HOUR|IIF|IMAGECREATE|IMAGEINFO|INKEY|INP|INPUT|INSTR|INSTRREV|"_
    "|INT|ISDATE|ISREDIRECTED|KILL|LBOUND|LCASE|LEFT|LEN|LOBYTE|LOC|LOCATE|LOF|LOG|LOWORD|LPOS|"_
    "|LTRIM|MID|MINUTE|MKD|MKDIR|MKI|MKL|MKLONGINT|MKS|MKSHORT|MONTH|MONTHNAME|MULTIKEY|"_
    "|MUTEXCREATE|MUTEXUNLOCK|NAME|NOW|OCT|OFFSETOF|OPEN|PEEK|PMAP|POINT|POINTCOORD|POS|PROCPTR|"_
    "|PUT|REALLOCATE|RGB|RGBA|RIGHT|RMDIR|RND|RTRIM|RUN|SADD|SCREEN|SCREENEVENT|SCREENGLPROC|"_
    "|SCREENLIST|SCREENPTR|SCREENRES|SECOND|SEEK|SGN|SHELL|SIN|SIZEOF|SPACE|SQR|STICK|STR|STRING|"_
    "|STRPTR|TAN|THREADCALL|THREADCREATE|TIME|TIMER|TIMESERIAL|TIMEVALUE|TRIM|TYPE|UBOUND|UCASE|"_
    "|VAL|VAL64|VALINT|VALLNG|VALUINT|VALULNG|VARPTR|WBIN|WCHR|WEEKDAY|WEEKDAYNAME|WHEX|WIDTH|"_
    "|WINPUT|WOCT|WSPACE|WSTR|WSTRING|YEAR|"_
    "|ABSTRACT|ACCESS|ADD|ALIAS|ALLOCATE|ALPHA|AND|ANDALSO|APPEND|AS|ASM|ASSERT|"_
    "|BASE|BEEP|BINARY|BYREF|BYVAL|CALL|CASE|CDECL|CIRCLE|CLEAR|CLS|COLOR|COM|COMMON|"_
    "|CONDBROADCAST|CONDDESTROY|CONDSIGNAL|CONDWAIT|CONS|CONST|CONSTRUCTOR|CONTINUE|CUSTOM|DATA|"_
    "|DEALLOCATE|DECLARE|DEFBYTE|DEFDBL|DEFINE|DEFINT|DEFLNG|DEFLONGINT|DEFSHORT|DEFSNG|DEFSTR|"_
    "|DEFUBYTE|DEFUINT|DEFULONGINT|DEFUSHORT|DELETE|DESTRUCTOR|DIM|DO|DRAW|DYLIBFREE|DYNAMIC|"_
    "|ELSE|ELSEIF|ENCODING|END|ENDIF|ENDMACRO|ENUM|EQV|ERASE|ERR|ERROR|ESCAPE|EXIT|EXPLICIT|"_
    "|EXPORT|EXTENDS|EXTERN|FIELD|FLIP|FOR|FUNCTION|GET|GOTO|IF|IFDEF|IFNDEF|IMAGECONVERTROW|"_
    "|IMAGEDESTROY|IMP|IMPLEMENTS|IMPORT|INCLIB|INCLUDE|INPUT|IS|LET|LIB|LIBPATH|LINE|LOCAL|"_
    "|LOCATE|LOCK|LOOP|LPRINT|LPT|LSET|MACRO|MID|MOD|MUTEXDESTROY|MUTEXLOCK|NAKED|NAMESPACE|NEW|"_
    "|NEXT|NOT|ON|ONCE|OPEN|OPERATOR|OPTION|OR|ORELSE|OUT|OUTPUT|OVERLOAD|OVERRIDE|PAINT|PALETTE|"_
    "|PASCAL|PCOPY|PIPE|POINTER|POKE|PRAGMA|PRESERVE|PRESET|PRINT|PRIVATE|PROPERTY|PROTECTED|"_
    "|PSET|PTR|PUBLIC|PUT|RANDOM|RANDOMIZE|READ|REDIM|RESET|RESTORE|RESUME|RETURN|RSET|SCOPE|"_
    "|SCREEN|SCREENCONTROL|SCREENCOPY|SCREENINFO|SCREENLOCK|SCREENSET|SCREENSYNC|SCREENUNLOCK|"_
    "|SCRN|SEEK|SELECT|SETDATE|SETENVIRON|SETMOUSE|SETTIME|SHARED|SHL|SHR|SLEEP|SPC|STATIC|"_
    "|STDCALL|STEP|STOP|SUB|SWAP|SYSTEM|TAB|THEN|THIS|THREADDETACH|THREADWAIT|TO|TRANS|TYPE|"_
    "|TYPEOF|UNDEF|UNION|UNLOCK|UNSIGNED|UNTIL|USING|VAR|VIEW|VIRTUAL|WAIT|WEND|WHILE|WIDTH|"_
    "|WINDOW|WINDOWTITLE|WITH|WRITE|XOR|"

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
'                                                                    SWAP STRING ARRAY CONTENTS
'--------------------------------------------------------------------------------------------------
SUB SWAPSTRINGARRAYS(LEFTARRAY() AS STRING, RIGHTARRAY() AS STRING)
    DIM LEFTUPPER AS INTEGER = UBOUND(LEFTARRAY)
    DIM RIGHTUPPER AS INTEGER = UBOUND(RIGHTARRAY)
    DIM LARGERUPPER AS INTEGER = IIF(LEFTUPPER > RIGHTUPPER, LEFTUPPER, RIGHTUPPER)
    REDIM PRESERVE LEFTARRAY(LARGERUPPER)
    REDIM PRESERVE RIGHTARRAY(LARGERUPPER)
    FOR INDEX AS INTEGER = 0 TO LARGERUPPER
        DIM TEMPORARY AS STRING = LEFTARRAY(INDEX)
        LEFTARRAY(INDEX) = RIGHTARRAY(INDEX)
        RIGHTARRAY(INDEX) = TEMPORARY
    NEXT INDEX
    REDIM PRESERVE LEFTARRAY(RIGHTUPPER)
    REDIM PRESERVE RIGHTARRAY(LEFTUPPER)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                   SWAP INTEGER ARRAY CONTENTS
'--------------------------------------------------------------------------------------------------
SUB SWAPINTEGERARRAYS(LEFTARRAY() AS INTEGER, RIGHTARRAY() AS INTEGER)
    DIM LEFTUPPER AS INTEGER = UBOUND(LEFTARRAY)
    DIM RIGHTUPPER AS INTEGER = UBOUND(RIGHTARRAY)
    DIM LARGERUPPER AS INTEGER = IIF(LEFTUPPER > RIGHTUPPER, LEFTUPPER, RIGHTUPPER)
    REDIM PRESERVE LEFTARRAY(LARGERUPPER)
    REDIM PRESERVE RIGHTARRAY(LARGERUPPER)
    FOR INDEX AS INTEGER = 0 TO LARGERUPPER
        DIM TEMPORARY AS INTEGER = LEFTARRAY(INDEX)
        LEFTARRAY(INDEX) = RIGHTARRAY(INDEX)
        RIGHTARRAY(INDEX) = TEMPORARY
    NEXT INDEX
    REDIM PRESERVE LEFTARRAY(RIGHTUPPER)
    REDIM PRESERVE RIGHTARRAY(LEFTUPPER)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                           SWAP MULTI-SELECTION ARRAY CONTENTS
'--------------------------------------------------------------------------------------------------
SUB SWAPMULTISELECTIONARRAYS(LEFTARRAY() AS MULTISELECTIONTYPE, _
                             RIGHTARRAY() AS MULTISELECTIONTYPE)
    DIM LEFTUPPER AS INTEGER = UBOUND(LEFTARRAY)
    DIM RIGHTUPPER AS INTEGER = UBOUND(RIGHTARRAY)
    DIM LARGERUPPER AS INTEGER = IIF(LEFTUPPER > RIGHTUPPER, LEFTUPPER, RIGHTUPPER)
    REDIM PRESERVE LEFTARRAY(LARGERUPPER)
    REDIM PRESERVE RIGHTARRAY(LARGERUPPER)
    FOR INDEX AS INTEGER = 0 TO LARGERUPPER
        DIM TEMPORARY AS MULTISELECTIONTYPE = LEFTARRAY(INDEX)
        LEFTARRAY(INDEX) = RIGHTARRAY(INDEX)
        RIGHTARRAY(INDEX) = TEMPORARY
    NEXT INDEX
    REDIM PRESERVE LEFTARRAY(RIGHTUPPER)
    REDIM PRESERVE RIGHTARRAY(LEFTUPPER)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               SWAP EDIT RECORD ARRAY CONTENTS
'--------------------------------------------------------------------------------------------------
SUB SWAPEDITRECORDARRAYS(LEFTARRAY() AS EDITRECORDTYPE, RIGHTARRAY() AS EDITRECORDTYPE)
    DIM LEFTUPPER AS INTEGER = UBOUND(LEFTARRAY)
    DIM RIGHTUPPER AS INTEGER = UBOUND(RIGHTARRAY)
    DIM LARGERUPPER AS INTEGER = IIF(LEFTUPPER > RIGHTUPPER, LEFTUPPER, RIGHTUPPER)
    REDIM PRESERVE LEFTARRAY(LARGERUPPER)
    REDIM PRESERVE RIGHTARRAY(LARGERUPPER)
    FOR INDEX AS INTEGER = 0 TO LARGERUPPER
        DIM TEMPORARY AS EDITRECORDTYPE = LEFTARRAY(INDEX)
        LEFTARRAY(INDEX) = RIGHTARRAY(INDEX)
        RIGHTARRAY(INDEX) = TEMPORARY
    NEXT INDEX
    REDIM PRESERVE LEFTARRAY(RIGHTUPPER)
    REDIM PRESERVE RIGHTARRAY(LEFTUPPER)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                              SWAP BRACKET PAIR ARRAY CONTENTS
'--------------------------------------------------------------------------------------------------
SUB SWAPBRACKETPAIRARRAYS(LEFTARRAY() AS BRACKETPAIRTYPE, RIGHTARRAY() AS BRACKETPAIRTYPE)
    DIM LEFTUPPER AS INTEGER = UBOUND(LEFTARRAY)
    DIM RIGHTUPPER AS INTEGER = UBOUND(RIGHTARRAY)
    DIM LARGERUPPER AS INTEGER = IIF(LEFTUPPER > RIGHTUPPER, LEFTUPPER, RIGHTUPPER)
    REDIM PRESERVE LEFTARRAY(LARGERUPPER)
    REDIM PRESERVE RIGHTARRAY(LARGERUPPER)
    FOR INDEX AS INTEGER = 0 TO LARGERUPPER
        DIM TEMPORARY AS BRACKETPAIRTYPE = LEFTARRAY(INDEX)
        LEFTARRAY(INDEX) = RIGHTARRAY(INDEX)
        RIGHTARRAY(INDEX) = TEMPORARY
    NEXT INDEX
    REDIM PRESERVE LEFTARRAY(RIGHTUPPER)
    REDIM PRESERVE RIGHTARRAY(LEFTUPPER)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    COPY STRING ARRAY CONTENTS
'--------------------------------------------------------------------------------------------------
SUB COPYSTRINGARRAY(SOURCE() AS STRING, TARGET() AS STRING)
    REDIM TARGET(UBOUND(SOURCE))
    FOR INDEX AS INTEGER = 0 TO UBOUND(SOURCE)
        TARGET(INDEX) = SOURCE(INDEX)
    NEXT INDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                         INITIALIZE BUFFER STATE ARRAY MEMBERS
'--------------------------------------------------------------------------------------------------
SUB INITIALIZEBUFFERSTATEARRAYS(BYREF STATE AS BUFFERTYPE)
    REDIM (STATE.TEXTROWARRAY)(0) : STATE.TEXTROWARRAY(0) = ""
    REDIM (STATE.SELECTTEXTARRAY)(0) : STATE.SELECTTEXTARRAY(0) = ""
    REDIM (STATE.MULTISELECTIONARRAY)(0)
    REDIM (STATE.FINDRANGELEFTARRAY)(0)
    REDIM (STATE.FINDRANGERIGHTARRAY)(0)
    REDIM (STATE.EDITHISTORYARRAY)(0)
    REDIM (STATE.EDITBEFOREBUFFERARRAY)(0) : STATE.EDITBEFOREBUFFERARRAY(0) = ""
    REDIM (STATE.SYNTAXSTYLEROWARRAY)(0) : STATE.SYNTAXSTYLEROWARRAY(0) = ""
    REDIM (STATE.BRACKETPAIRARRAY)(0)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                               SWAP BUFFER STATE ARRAY MEMBERS
'--------------------------------------------------------------------------------------------------
SUB SWAPBUFFERSTATEARRAYS(BYREF STATE AS BUFFERTYPE)
    SWAPSTRINGARRAYS(BUFFERTEXT(), STATE.TEXTROWARRAY())
    SWAPSTRINGARRAYS(SELECTTEXT(), STATE.SELECTTEXTARRAY())
    SWAPMULTISELECTIONARRAYS(MULTISELECTIONS(), STATE.MULTISELECTIONARRAY())
    SWAPINTEGERARRAYS(FINDRANGELEFTS(), STATE.FINDRANGELEFTARRAY())
    SWAPINTEGERARRAYS(FINDRANGERIGHTS(), STATE.FINDRANGERIGHTARRAY())
    SWAPEDITRECORDARRAYS(EDITHISTORY(), STATE.EDITHISTORYARRAY())
    SWAPSTRINGARRAYS(EDITBEFOREBUFFER(), STATE.EDITBEFOREBUFFERARRAY())
    SWAPSTRINGARRAYS(SYNTAXSTYLEROWS(), STATE.SYNTAXSTYLEROWARRAY())
    SWAPBRACKETPAIRARRAYS(BRACKETPAIRS(), STATE.BRACKETPAIRARRAY())
END SUB

'--------------------------------------------------------------------------------------------------
'                                                              RESET GLOBAL BUFFER STATE ARRAYS
'--------------------------------------------------------------------------------------------------
SUB RESETGLOBALBUFFERSTATEARRAYS()
    REDIM BUFFERTEXT(0) : BUFFERTEXT(0) = ""
    REDIM SELECTTEXT(0) : SELECTTEXT(0) = ""
    REDIM MULTISELECTIONS(0)
    REDIM FINDRANGELEFTS(0)
    REDIM FINDRANGERIGHTS(0)
    REDIM EDITHISTORY(0)
    REDIM EDITBEFOREBUFFER(0) : EDITBEFOREBUFFER(0) = ""
    REDIM SYNTAXSTYLEROWS(0) : SYNTAXSTYLEROWS(0) = ""
    REDIM BRACKETPAIRS(0)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                   CAPTURE ACTIVE BUFFER STATE
'--------------------------------------------------------------------------------------------------
FUNCTION CAPTUREBUFFERSTATE(BYREF STATE AS BUFFERTYPE) AS BOOLEAN
    BUFFERTEXTDIRTY = FALSE
    STATE.SYNTAXCACHEVALID = SYNTAXCACHEENABLED ANDALSO BRACKETCACHEVALID ANDALSO _
                             NOT SYNTAXROWREFRESHPENDING ANDALSO _
                             BRACKETCACHEBUFFERID = STATE.BUFFERID ANDALSO _
                             UBOUND(SYNTAXSTYLEROWS) = UBOUND(BUFFERTEXT)
    IF STATE.SYNTAXCACHEVALID THEN
        STATE.CACHEDBRACKETPAIRCOUNT = BRACKETPAIRCOUNT
    ELSE
        STATE.CACHEDBRACKETPAIRCOUNT = 0
    END IF
    SYNTAXCACHESTATECHANGED = FALSE
    STATE.MULTISELECTIONCOUNT    = MULTISELECTIONCOUNT
    EDITHISTORYDIRTY = FALSE
    STATE.EDITHISTORYCOUNT       = EDITHISTORYCOUNT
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
    DIM RESTORESYNTAXCACHE AS BOOLEAN = STATE.SYNTAXCACHEVALID
    IF RESTORESYNTAXCACHE THEN
        IF UBOUND(STATE.SYNTAXSTYLEROWARRAY) <> UBOUND(STATE.TEXTROWARRAY) THEN _
            RESTORESYNTAXCACHE = FALSE
    END IF
    IF RESTORESYNTAXCACHE THEN
        FOR ROW AS INTEGER = 0 TO UBOUND(STATE.TEXTROWARRAY)
            IF LEN(STATE.SYNTAXSTYLEROWARRAY(ROW)) <> LEN(STATE.TEXTROWARRAY(ROW)) THEN
                RESTORESYNTAXCACHE = FALSE
                EXIT FOR
            END IF
        NEXT ROW
    END IF
    IF UBOUND(STATE.FINDRANGELEFTARRAY) <> UBOUND(STATE.FINDRANGERIGHTARRAY) THEN RETURN FALSE
    IF STATE.MULTISELECTIONCOUNT < 0 OR _
       STATE.MULTISELECTIONCOUNT > UBOUND(STATE.MULTISELECTIONARRAY) + 1 THEN RETURN FALSE
    IF STATE.ACTIVEMULTISELECTION < -1 OR _
       STATE.ACTIVEMULTISELECTION >= STATE.MULTISELECTIONCOUNT THEN RETURN FALSE
    IF STATE.EDITHISTORYCOUNT < 0 OR _
       STATE.EDITHISTORYCOUNT > UBOUND(STATE.EDITHISTORYARRAY) + 1 THEN RETURN FALSE
    IF STATE.CACHEDBRACKETPAIRCOUNT < 0 OR _
       STATE.CACHEDBRACKETPAIRCOUNT > UBOUND(STATE.BRACKETPAIRARRAY) + 1 THEN RETURN FALSE
    IF STATE.EDITHISTORYPOSITION < 0 OR _
       STATE.EDITHISTORYPOSITION > STATE.EDITHISTORYCOUNT THEN RETURN FALSE
    IF STATE.SAVEDHISTORYPOSITION < -1 OR _
       STATE.SAVEDHISTORYPOSITION > STATE.EDITHISTORYCOUNT THEN RETURN FALSE
    IF STATE.BUFFERROW < 0 OR STATE.BUFFERROW > UBOUND(STATE.TEXTROWARRAY) THEN RETURN FALSE
    IF STATE.BUFFERTOP < 0 OR STATE.BUFFERLEFT < 0 OR _
       STATE.BUFFERCOL < 0 OR STATE.TARGETCOL < 0 THEN RETURN FALSE
    IF STATE.SELECTMODE <> "LIN" AND STATE.SELECTMODE <> "BLK" AND _
       STATE.SELECTMODE <> "MUL" THEN RETURN FALSE
    IF STATE.FINDRANGEACTIVE THEN
        IF STATE.FINDRANGEMODE <> "LIN" AND _
           STATE.FINDRANGEMODE <> "BLK" THEN RETURN FALSE
        IF STATE.FINDRANGETOP < 0 OR _
           STATE.FINDRANGETOP > STATE.FINDRANGEBOTTOM OR _
           STATE.FINDRANGEBOTTOM > UBOUND(STATE.TEXTROWARRAY) THEN RETURN FALSE
    END IF
    IF STATE.EDITBEFORELINECOUNT < 0 OR _
       STATE.EDITAFTERLINECOUNT < 0 THEN RETURN FALSE
    SWAPBUFFERSTATEARRAYS(STATE)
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
    EDITHISTORYDIRTY = FALSE
    BUFFERTEXTDIRTY = FALSE
    IF RESTORESYNTAXCACHE THEN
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
'                                                                      INITIALIZE BUFFER STATE
'--------------------------------------------------------------------------------------------------
FUNCTION INITIALIZEBUFFERSTATE(BYREF STATE AS BUFFERTYPE) AS BOOLEAN
    DIM EMPTYSTATE AS BUFFERTYPE
    STATE = EMPTYSTATE
    INITIALIZEBUFFERSTATEARRAYS(STATE)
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
'                                                                  VIRTUAL KEY CURRENTLY DOWN
'--------------------------------------------------------------------------------------------------
FUNCTION VIRTUALKEYDOWN(BYVAL VIRTUALKEY AS INTEGER) AS BOOLEAN
    RETURN (GETASYNCKEYSTATE(VIRTUALKEY) AND &H8000) <> 0
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                  KEY CAN TRIGGER OR REPEAT
'--------------------------------------------------------------------------------------------------
FUNCTION KEYCANTRIGGER(BYVAL KEY AS INTEGER, BYVAL RELEASED AS BOOLEAN = FALSE, _                   ' SCOPING HACKIT2 KEY REPEAT TO FLUID INPUT
                       BYVAL ALLOWREPEAT AS BOOLEAN = TRUE) AS BOOLEAN
    STATIC KEYSTATES(255) AS UBYTE
    STATIC KEYTIMERS(255) AS DOUBLE
    IF KEY < 0 OR KEY > 255 THEN RETURN FALSE
    IF RELEASED THEN
        KEYSTATES(KEY) = 0
        KEYTIMERS(KEY) = 0
        RETURN FALSE
    END IF
    DIM CURRENTTIME AS DOUBLE = TIMER
    DIM ELAPSED AS DOUBLE = CURRENTTIME - KEYTIMERS(KEY)
    IF ELAPSED < 0 THEN ELAPSED += 86400
    SELECT CASE KEYSTATES(KEY)
        CASE 0
            KEYTIMERS(KEY) = CURRENTTIME
            KEYSTATES(KEY) = 1
            RETURN TRUE
        CASE 1
            IF NOT ALLOWREPEAT THEN RETURN FALSE
            IF ELAPSED >= KEYFIRSTREPEATPAUSE THEN
                KEYTIMERS(KEY) = CURRENTTIME
                KEYSTATES(KEY) = 2
                RETURN TRUE
            END IF
        CASE 2
            IF NOT ALLOWREPEAT THEN RETURN FALSE
            IF ELAPSED >= KEYNEXTREPEATPAUSE THEN
                KEYTIMERS(KEY) = CURRENTTIME
                RETURN TRUE
            END IF
    END SELECT
    RETURN FALSE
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
'                                                         SPECIAL READ-ONLY BUFFER DISPLAY NAME
'--------------------------------------------------------------------------------------------------
FUNCTION SPECIALREADONLYBUFFERDISPLAYNAME(BYVAL READONLYBUFFER AS BOOLEAN, _
                                          BYVAL BUFFERFILENAME AS STRING) AS STRING
    IF NOT READONLYBUFFER THEN RETURN ""
    SELECT CASE UCASE(BUFFERFILENAME)
        CASE "HACKIT-HELP.TXT" : RETURN "HELP"
        CASE "LICENSE.TXT"     : RETURN "LICENSE"
        CASE "CHANGELOG.MD"    : RETURN "CHANGE LOG"
        CASE "EXECUTION LOG"   : RETURN "EXECUTION LOG"
    END SELECT
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                WRITEABLE BUFFER DISPLAY ORDER
'--------------------------------------------------------------------------------------------------
SUB BUILDBUFFERDISPLAYORDER(DISPLAYORDER() AS INTEGER, BYREF DISPLAYCOUNT AS INTEGER)
    DISPLAYCOUNT = 0
    IF OPENBUFFERCOUNT < 1 THEN
        REDIM DISPLAYORDER(0)
        EXIT SUB
    END IF
    REDIM DISPLAYORDER(OPENBUFFERCOUNT - 1)
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY THEN CONTINUE FOR
        DISPLAYORDER(DISPLAYCOUNT) = BUFFERINDEX
        DISPLAYCOUNT += 1
    NEXT BUFFERINDEX
    IF DISPLAYCOUNT > 0 THEN REDIM PRESERVE DISPLAYORDER(DISPLAYCOUNT - 1)
END SUB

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
    IF ROWPTR[COL] = ASCPLUS OR ROWPTR[COL] = ASCDASH THEN COL += 1
    IF COL >= ROWLENGTH THEN RETURN STARTCOL
    IF ROWPTR[COL] = ASCAMPERSAND AND COL + 1 < ROWLENGTH THEN
        DIM BASEMARKER AS UBYTE = ROWPTR[COL + 1]
        IF BASEMARKER >= ASCLOWERA AND BASEMARKER <= ASCLOWERZ THEN _
            BASEMARKER = ASCUPPERA + BASEMARKER - ASCLOWERA
        DIM DIGITSTART AS INTEGER = COL + 2
        COL = DIGITSTART
        DO WHILE COL < ROWLENGTH
            DIM VALIDBASEDIGIT AS BOOLEAN
            SELECT CASE BASEMARKER
                CASE ASCUPPERH
                    VALIDBASEDIGIT = _
                        (ROWPTR[COL] >= ASCZERO AND ROWPTR[COL] <= ASCNINE) OR _
                        (ROWPTR[COL] >= ASCUPPERA AND ROWPTR[COL] <= ASCUPPERF) OR _
                        (ROWPTR[COL] >= ASCLOWERA AND ROWPTR[COL] <= ASCLOWERF)
                CASE ASCUPPERO
                    VALIDBASEDIGIT = ROWPTR[COL] >= ASCZERO AND ROWPTR[COL] <= ASCSEVEN
                CASE ASCUPPERB
                    VALIDBASEDIGIT = ROWPTR[COL] = ASCZERO OR ROWPTR[COL] = ASCONE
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
    DO WHILE COL < ROWLENGTH ANDALSO _
             ROWPTR[COL] >= ASCZERO ANDALSO ROWPTR[COL] <= ASCNINE
        COL += 1
        DIGITCOUNT += 1
    LOOP
    IF COL < ROWLENGTH ANDALSO ROWPTR[COL] = ASCFULLSTOP THEN
        COL += 1
        DO WHILE COL < ROWLENGTH ANDALSO _
                 ROWPTR[COL] >= ASCZERO ANDALSO ROWPTR[COL] <= ASCNINE
            COL += 1
            DIGITCOUNT += 1
        LOOP
    END IF
    IF DIGITCOUNT = 0 THEN RETURN STARTCOL
    IF COL < ROWLENGTH ANDALSO _
       (ROWPTR[COL] = ASCUPPERE OR ROWPTR[COL] = ASCLOWERE) THEN
        DIM EXPONENTSTART AS INTEGER = COL
        COL += 1
        IF COL < ROWLENGTH ANDALSO _
           (ROWPTR[COL] = ASCPLUS OR ROWPTR[COL] = ASCDASH) THEN COL += 1
        DIM EXPONENTDIGITSTART AS INTEGER = COL
        DO WHILE COL < ROWLENGTH ANDALSO _
                 ROWPTR[COL] >= ASCZERO ANDALSO ROWPTR[COL] <= ASCNINE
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
    SYNTAXREBUILDOWEDROW = -1                                                                      ' NO FULL REBUILD OWED AFTER CLEARING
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
'                                                              DEFER SYNTAX CACHE REBUILD TO ROW
'--------------------------------------------------------------------------------------------------
SUB DEFERSYNTAXCACHEREBUILD(BYVAL ROW AS INTEGER)                                                  ' ONE-ROW EDIT: REFRESH ROW NOW, REBUILD ALL ON ROW CHANGE
    DIM CURRENTBUFFERID AS ULONGINT
    IF ACTIVEBUFFERINDEX >= 0 ANDALSO ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN _
        CURRENTBUFFERID = OPENBUFFERS(ACTIVEBUFFERINDEX).BUFFERID
    DIM DEFERRABLE AS BOOLEAN = SYNTAXCACHEENABLED ANDALSO _
                                BRACKETCACHEBUFFERID = CURRENTBUFFERID ANDALSO _
                                UBOUND(SYNTAXSTYLEROWS) = UBOUND(BUFFERTEXT)
    IF DEFERRABLE ANDALSO ROW >= 0 ANDALSO ROW <= UBOUND(BUFFERTEXT) THEN
        BRACKETCACHEVALID = FALSE                                                                  ' THE ROW REFRESH VALIDATES IT AGAIN
        SYNTAXREBUILDOWEDROW = ROW                                                                 ' THE FULL REBUILD HAPPENS WHEN THE CURSOR LEAVES THIS ROW
        REQUESTSYNTAXROWREFRESH(ROW)
    ELSE
        INVALIDATESYNTAXCACHE()                                                                    ' NO SAFE ROW REFRESH: REBUILD AT ONCE
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 LINE STARTS WITH PREPROCESSOR
'--------------------------------------------------------------------------------------------------
FUNCTION ISPREPROCESSORROW(BYVAL ROWPTR AS UBYTE PTR, BYVAL ROWLENGTH AS INTEGER) AS BOOLEAN
    DIM COL AS INTEGER
    DO WHILE COL < ROWLENGTH ANDALSO _
             (ROWPTR[COL] = ASCTAB OR ROWPTR[COL] = ASCSPACE)
        COL += 1
    LOOP
    RETURN COL < ROWLENGTH ANDALSO ROWPTR[COL] = ASCHASH
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    IDENTIFIER START CHARACTER
'--------------------------------------------------------------------------------------------------
FUNCTION ISIDENTIFIERSTART(BYVAL TEXTBYTE AS UBYTE) AS BOOLEAN
    SELECT CASE TEXTBYTE
        CASE ASCUPPERA TO ASCUPPERZ, ASCUNDERSCORE, ASCLOWERA TO ASCLOWERZ
            RETURN TRUE
    END SELECT
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          IDENTIFIER CHARACTER
'--------------------------------------------------------------------------------------------------
FUNCTION ISIDENTIFIERCHAR(BYVAL TEXTBYTE AS UBYTE) AS BOOLEAN
    IF TEXTBYTE >= ASCZERO ANDALSO TEXTBYTE <= ASCNINE THEN RETURN TRUE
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
'                                                                  RESIZE KNOWN IDENTIFIER HASH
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
        IF CODEPTR[COL] = ASCQUOTES THEN
            CODEPTR[COL] = ASCSPACE
            COL += 1
            DO WHILE COL < CODELENGTH
                IF CODEPTR[COL] = ASCQUOTES THEN
                    CODEPTR[COL] = ASCSPACE
                    IF COL + 1 < CODELENGTH ANDALSO CODEPTR[COL + 1] = ASCQUOTES THEN
                        CODEPTR[COL + 1] = ASCSPACE
                        COL += 2
                    ELSE
                        COL += 1
                        EXIT DO
                    END IF
                ELSE
                    CODEPTR[COL] = ASCSPACE
                    COL += 1
                END IF
            LOOP
        ELSEIF CODEPTR[COL] = ASCAPOSTROPHE THEN
            FOR COMMENTCOL AS INTEGER = COL TO CODELENGTH - 1
                CODEPTR[COMMENTCOL] = ASCSPACE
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
'                                                                    APPEND DECLARED FUNCTION
'--------------------------------------------------------------------------------------------------
SUB APPENDDECLAREDFUNCTION(BYVAL IDENTIFIER AS STRING, BYVAL FROMINCLUDE AS BOOLEAN, _
                           BYREF TYPENAMES AS STRING, BYVAL SUPPRESSAPPEND AS BOOLEAN = FALSE)
    IF IDENTIFIER = "" OR TOKENINNAMELIST(UCASE(IDENTIFIER), KEYWORDNAMES) THEN EXIT SUB
    APPENDUNIQUENAME(TYPENAMES, UCASE(IDENTIFIER) & "()")                                          ' "()" SUFFIX KEEPS FUNCTIONS APART FROM TYPES
    IF SUPPRESSAPPEND THEN EXIT SUB
    IF FROMINCLUDE THEN APPENDINCLUDEDTYPENAME(IDENTIFIER & "()")
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                      APPEND DECLARED MACRO
'--------------------------------------------------------------------------------------------------
SUB APPENDDECLAREDMACRO(BYVAL IDENTIFIER AS STRING, BYVAL FROMINCLUDE AS BOOLEAN, _
                        BYREF TYPENAMES AS STRING, BYVAL SUPPRESSAPPEND AS BOOLEAN = FALSE)
    IF IDENTIFIER = "" THEN EXIT SUB
    APPENDUNIQUENAME(TYPENAMES, UCASE(IDENTIFIER) & "(#)")                                         ' "(#)" SUFFIX KEEPS MACROS APART FROM FUNCTIONS
    IF SUPPRESSAPPEND THEN EXIT SUB
    IF FROMINCLUDE THEN APPENDINCLUDEDTYPENAME(IDENTIFIER & "(#)")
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
        IF TEXTBYTE = ASCOPENPAREN THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = ASCCLOSEPAREN ANDALSO PARENDEPTH > 0 THEN
            PARENDEPTH -= 1
        END IF
        IF TEXTINDEX > LEN(DECLARATIONTEXT) OR _
           (TEXTBYTE = ASCCOMMA ANDALSO PARENDEPTH = 0) THEN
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
                IF NEXTDECLARATIONTOKEN(TRIMMEDCODE, PREPROCESSPOSITION, IDENTIFIER) THEN
                    APPENDDECLAREDIDENTIFIER(IDENTIFIER, FALSE, FROMINCLUDE, TYPENAMES, _
                                             SUPPRESSAPPEND)
                    APPENDDECLAREDMACRO(IDENTIFIER, FROMINCLUDE, TYPENAMES, SUPPRESSAPPEND)
                END IF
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
            IF NEXTDECLARATIONTOKEN(TRIMMEDCODE, POSITION, IDENTIFIER) THEN
                APPENDDECLAREDIDENTIFIER(IDENTIFIER, FALSE, FROMINCLUDE, TYPENAMES, _
                                         SUPPRESSAPPEND)
                APPENDDECLAREDFUNCTION(IDENTIFIER, FROMINCLUDE, TYPENAMES, SUPPRESSAPPEND)
            END IF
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
                     BYVAL FROMINCLUDE AS BOOLEAN, BYVAL MEMBERTYPE AS STRING = "")
    IF TYPENAME = "" OR MEMBERNAME = "" THEN EXIT SUB
    IF FROMINCLUDE THEN
        DIM MEMBERINDEX AS INTEGER = INCLUDEDTYPEMEMBERCOUNT
        DIM MEMBERKEY AS STRING = _
            UCASE(TYPENAME) & CHR(ASCSTARTOFHEADING) & UCASE(MEMBERNAME)
        IF NOT ADDSTRINGHASHSET(MEMBERKEY, INCLUDEDTYPEMEMBERKEYS(), _
                                INCLUDEDTYPEMEMBERSLOTS(), INCLUDEDTYPEMEMBERCOUNT, _
                                INCLUDEDTYPEMEMBERCAPACITY) THEN EXIT SUB
        IF UBOUND(INCLUDEDTYPEMEMBEROWNERS) + 1 < INCLUDEDTYPEMEMBERCAPACITY THEN
            REDIM PRESERVE INCLUDEDTYPEMEMBEROWNERS(INCLUDEDTYPEMEMBERCAPACITY - 1)
            REDIM PRESERVE INCLUDEDTYPEMEMBERNAMES(INCLUDEDTYPEMEMBERCAPACITY - 1)
            REDIM PRESERVE INCLUDEDTYPEMEMBERTYPES(INCLUDEDTYPEMEMBERCAPACITY - 1)
        END IF
        INCLUDEDTYPEMEMBEROWNERS(MEMBERINDEX) = TYPENAME
        INCLUDEDTYPEMEMBERNAMES(MEMBERINDEX) = MEMBERNAME
        INCLUDEDTYPEMEMBERTYPES(MEMBERINDEX) = MEMBERTYPE
    ELSE
        IF ACTIVETYPEMEMBERCOUNT > UBOUND(ACTIVETYPEMEMBEROWNERS) THEN
            REDIM PRESERVE ACTIVETYPEMEMBEROWNERS(UBOUND(ACTIVETYPEMEMBEROWNERS) * 2 + 1)
            REDIM PRESERVE ACTIVETYPEMEMBERNAMES(UBOUND(ACTIVETYPEMEMBERNAMES) * 2 + 1)
            REDIM PRESERVE ACTIVETYPEMEMBERTYPES(UBOUND(ACTIVETYPEMEMBERTYPES) * 2 + 1)
        END IF
        ACTIVETYPEMEMBEROWNERS(ACTIVETYPEMEMBERCOUNT) = TYPENAME
        ACTIVETYPEMEMBERNAMES(ACTIVETYPEMEMBERCOUNT) = MEMBERNAME
        ACTIVETYPEMEMBERTYPES(ACTIVETYPEMEMBERCOUNT) = MEMBERTYPE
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
        IF TEXTBYTE = ASCOPENPAREN THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = ASCCLOSEPAREN ANDALSO PARENDEPTH > 0 THEN
            PARENDEPTH -= 1
        END IF
        IF TEXTINDEX > LEN(DECLARATIONTEXT) OR _
           (TEXTBYTE = ASCCOMMA ANDALSO PARENDEPTH = 0) THEN
            DIM SEGMENT AS STRING = MID(DECLARATIONTEXT, SEGMENTSTART, TEXTINDEX - SEGMENTSTART)
            DIM EQUALPOSITION AS INTEGER = INSTR(SEGMENT, "=")
            IF EQUALPOSITION > 0 THEN SEGMENT = LEFT(SEGMENT, EQUALPOSITION - 1)
            DIM SEGMENTDEPTH AS INTEGER
            FOR SEGMENTINDEX AS INTEGER = 0 TO LEN(SEGMENT) - 1
                IF SEGMENT[SEGMENTINDEX] = ASCOPENPAREN THEN
                    SEGMENTDEPTH += 1
                    SEGMENT[SEGMENTINDEX] = ASCSPACE
                ELSEIF SEGMENT[SEGMENTINDEX] = ASCCLOSEPAREN ANDALSO SEGMENTDEPTH > 0 THEN
                    SEGMENT[SEGMENTINDEX] = ASCSPACE
                    SEGMENTDEPTH -= 1
                ELSEIF SEGMENTDEPTH > 0 THEN
                    SEGMENT[SEGMENTINDEX] = ASCSPACE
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
'                                                                         FIND TYPE MEMBER TYPE
'--------------------------------------------------------------------------------------------------
FUNCTION FINDTYPEMEMBERTYPE(BYVAL TYPENAME AS STRING, BYVAL MEMBERNAME AS STRING) AS STRING
    DIM TYPEKEY AS STRING = UCASE(TYPENAME)
    DIM MEMBERKEY AS STRING = UCASE(MEMBERNAME)
    FOR INDEX AS INTEGER = ACTIVETYPEMEMBERCOUNT - 1 TO 0 STEP -1
        IF UCASE(ACTIVETYPEMEMBEROWNERS(INDEX)) = TYPEKEY ANDALSO _
           UCASE(ACTIVETYPEMEMBERNAMES(INDEX)) = MEMBERKEY THEN _
            RETURN ACTIVETYPEMEMBERTYPES(INDEX)
    NEXT INDEX
    FOR INDEX AS INTEGER = INCLUDEDTYPEMEMBERCOUNT - 1 TO 0 STEP -1
        IF UCASE(INCLUDEDTYPEMEMBEROWNERS(INDEX)) = TYPEKEY ANDALSO _
           UCASE(INCLUDEDTYPEMEMBERNAMES(INDEX)) = MEMBERKEY THEN _
            RETURN INCLUDEDTYPEMEMBERTYPES(INDEX)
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
        IF TEXTBYTE = ASCOPENPAREN THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = ASCCLOSEPAREN ANDALSO PARENDEPTH > 0 THEN
            PARENDEPTH -= 1
        END IF
        IF TEXTINDEX > LEN(DECLARATIONTEXT) OR _
           (TEXTBYTE = ASCCOMMA ANDALSO PARENDEPTH = 0) THEN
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
'                                                                DECLARED STRUCTURE MEMBER TYPE
'--------------------------------------------------------------------------------------------------
FUNCTION DECLAREDSTRUCTUREMEMBERTYPE(BYREF ROWTEXT AS STRING, _
                                     BYREF MEMBERNAME AS STRING) AS STRING
    DIM CODETEXT AS STRING = LTRIM(DECLARATIONCODETEXT(ROWTEXT))
    IF CODETEXT = "" THEN RETURN ""
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN ""
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN ""
        TOKENKEY = UCASE(TOKEN)
    LOOP
    DIM DECLARATIONTEXT AS STRING = CODETEXT
    IF TOKENKEY = "DIM" OR TOKENKEY = "REDIM" OR TOKENKEY = "CONST" THEN _
        DECLARATIONTEXT = MID(CODETEXT, POSITION + 1)
    DIM SEGMENTSTART AS INTEGER = 1
    DIM PARENDEPTH AS INTEGER
    DIM SHAREDTYPENAME AS STRING
    FOR TEXTINDEX AS INTEGER = 1 TO LEN(DECLARATIONTEXT) + 1
        DIM TEXTBYTE AS UBYTE
        IF TEXTINDEX <= LEN(DECLARATIONTEXT) THEN TEXTBYTE = DECLARATIONTEXT[TEXTINDEX - 1]
        IF TEXTBYTE = ASCOPENPAREN THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = ASCCLOSEPAREN ANDALSO PARENDEPTH > 0 THEN
            PARENDEPTH -= 1
        END IF
        IF TEXTINDEX <= LEN(DECLARATIONTEXT) ANDALSO _
           (TEXTBYTE <> ASCCOMMA ORELSE PARENDEPTH > 0) THEN CONTINUE FOR
        DIM SEGMENT AS STRING = MID(DECLARATIONTEXT, SEGMENTSTART, _
                                       TEXTINDEX - SEGMENTSTART)
        DIM EQUALPOSITION AS INTEGER = INSTR(SEGMENT, "=")
        IF EQUALPOSITION > 0 THEN SEGMENT = LEFT(SEGMENT, EQUALPOSITION - 1)
        DIM SEGMENTDEPTH AS INTEGER
        FOR SEGMENTINDEX AS INTEGER = 0 TO LEN(SEGMENT) - 1
            IF SEGMENT[SEGMENTINDEX] = ASCOPENPAREN THEN
                SEGMENTDEPTH += 1
                SEGMENT[SEGMENTINDEX] = ASCSPACE
            ELSEIF SEGMENT[SEGMENTINDEX] = ASCCLOSEPAREN ANDALSO SEGMENTDEPTH > 0 THEN
                SEGMENT[SEGMENTINDEX] = ASCSPACE
                SEGMENTDEPTH -= 1
            ELSEIF SEGMENTDEPTH > 0 THEN
                SEGMENT[SEGMENTINDEX] = ASCSPACE
            END IF
        NEXT SEGMENTINDEX
        DIM TOKENS(31) AS STRING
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
                    SHAREDTYPENAME = TYPENAME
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
        ELSEIF TOKENCOUNT = 1 ANDALSO SHAREDTYPENAME <> "" THEN
            IDENTIFIER = TOKENS(0)
            TYPENAME = SHAREDTYPENAME
        END IF
        IF UCASE(IDENTIFIER) = UCASE(MEMBERNAME) ANDALSO _
           NOT TOKENINNAMELIST(UCASE(TYPENAME), BUILTINTYPENAMES) THEN RETURN TYPENAME
        SEGMENTSTART = TEXTINDEX + 1
    NEXT TEXTINDEX
    RETURN ""
END FUNCTION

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
    DIM MEMBERTYPES() AS STRING : REDIM MEMBERTYPES(MEMBERCAPACITY - 1)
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
                    APPENDTYPEMEMBER(STRUCTURENAME, MEMBERNAMES(MEMBERINDEX), FROMINCLUDE, _
                                     MEMBERTYPES(MEMBERINDEX))
                NEXT MEMBERINDEX
            END IF
            STRUCTUREKIND = ""
            STRUCTURENAME = ""
            STRUCTURESTARTROW = -1
            MEMBERCOUNT = 0
        ELSEIF NOT SUPPRESSROW THEN
            DIM PREVIOUSMEMBERCOUNT AS INTEGER = MEMBERCOUNT
            COLLECTSTRUCTUREMEMBERNAMES(ROWS(ROW), STRUCTUREKIND, MEMBERNAMES(), _
                                        MEMBERCOUNT, MEMBERCAPACITY)
            IF UBOUND(MEMBERTYPES) + 1 < MEMBERCAPACITY THEN _
                REDIM PRESERVE MEMBERTYPES(MEMBERCAPACITY - 1)
            FOR MEMBERINDEX AS INTEGER = PREVIOUSMEMBERCOUNT TO MEMBERCOUNT - 1
                MEMBERTYPES(MEMBERINDEX) = _
                    DECLAREDSTRUCTUREMEMBERTYPE(ROWS(ROW), MEMBERNAMES(MEMBERINDEX))
            NEXT MEMBERINDEX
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
'                                                                             FIND BUFFER BY ID
'--------------------------------------------------------------------------------------------------
FUNCTION FINDBUFFERBYID(BYVAL BUFFERID AS ULONGINT) AS INTEGER
    IF BUFFERID = 0 THEN RETURN -1
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).BUFFERID = BUFFERID THEN RETURN BUFFERINDEX
    NEXT BUFFERINDEX
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                          WRITEABLE BUFFER FOR CURRENT CONTEXT
'--------------------------------------------------------------------------------------------------
FUNCTION WRITABLECONTEXTBUFFERINDEX() AS INTEGER
    IF ACTIVEBUFFERINDEX >= 0 ANDALSO ACTIVEBUFFERINDEX < OPENBUFFERCOUNT THEN
        IF BUFFERREADONLY = FALSE THEN RETURN ACTIVEBUFFERINDEX
    END IF
    DIM ORIGINBUFFERID AS ULONGINT
    SELECT CASE UCASE(FILENAME)
        CASE "HACKIT-HELP.TXT" : ORIGINBUFFERID = HELPTOGGLEORIGINBUFFERID
        CASE "LICENSE.TXT"     : ORIGINBUFFERID = LICENSETOGGLEORIGINBUFFERID
        CASE "CHANGELOG.MD"    : ORIGINBUFFERID = CHANGELOGTOGGLEORIGINBUFFERID
        CASE "EXECUTION LOG"   : ORIGINBUFFERID = LOGTOGGLEORIGINBUFFERID
    END SELECT
    DIM ORIGINBUFFERINDEX AS INTEGER = FINDBUFFERBYID(ORIGINBUFFERID)
    IF ORIGINBUFFERINDEX >= 0 ANDALSO _
       NOT OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERREADONLY THEN RETURN ORIGINBUFFERINDEX
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF NOT OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY THEN RETURN BUFFERINDEX
    NEXT BUFFERINDEX
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                        RETARGET HARDCODED PAGE RETURN BUFFERS
'--------------------------------------------------------------------------------------------------
SUB RETARGETPAGEORIGINS(BYVAL OLDBUFFERID AS ULONGINT, BYVAL NEWBUFFERID AS ULONGINT)
    IF HELPTOGGLEORIGINBUFFERID = OLDBUFFERID THEN _
        HELPTOGGLEORIGINBUFFERID = NEWBUFFERID
    IF LICENSETOGGLEORIGINBUFFERID = OLDBUFFERID THEN _
        LICENSETOGGLEORIGINBUFFERID = NEWBUFFERID
    IF CHANGELOGTOGGLEORIGINBUFFERID = OLDBUFFERID THEN _
        CHANGELOGTOGGLEORIGINBUFFERID = NEWBUFFERID
    IF LOGTOGGLEORIGINBUFFERID = OLDBUFFERID THEN _
        LOGTOGGLEORIGINBUFFERID = NEWBUFFERID
END SUB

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
    REDIM INCLUDEDTYPEMEMBERTYPES(127)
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
            IF NORMALIZEDSOURCE[CHARACTERINDEX] = ASCSLASH THEN _
                NORMALIZEDSOURCE[CHARACTERINDEX] = ASCBACKSLASH
        NEXT CHARACTERINDEX
        DIM NORMALIZEDNAME AS STRING = UCASE(INCLUDENAME)
        FOR CHARACTERINDEX AS INTEGER = 0 TO LEN(NORMALIZEDNAME) - 1
            IF NORMALIZEDNAME[CHARACTERINDEX] = ASCSLASH THEN _
                NORMALIZEDNAME[CHARACTERINDEX] = ASCBACKSLASH
        NEXT CHARACTERINDEX
        RETURN "UNRESOLVED:" & NORMALIZEDSOURCE & _
               CHR(ASCSTARTOFHEADING) & NORMALIZEDNAME
    END IF
    DIM NORMALIZEDPATH AS STRING = UCASE(INCLUDEPATH)
    FOR CHARACTERINDEX AS INTEGER = 0 TO LEN(NORMALIZEDPATH) - 1
        IF NORMALIZEDPATH[CHARACTERINDEX] = ASCSLASH THEN _
            NORMALIZEDPATH[CHARACTERINDEX] = ASCBACKSLASH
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
        DIM LINEEND AS INTEGER = INSTR(LINESTART, RECORDS, CHR(ASCLINEFEED))
        IF LINEEND = 0 THEN LINEEND = LEN(RECORDS) + 1
        DIM CACHELINE AS STRING = MID(RECORDS, LINESTART, LINEEND - LINESTART)
        LINESTART = LINEEND + 1
        IF RIGHT(CACHELINE, 1) = CHR(ASCENTER) THEN _
            CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
        IF LEN(CACHELINE) < 3 ORELSE MID(CACHELINE, 2, 1) <> CHR(ASCTAB) THEN CONTINUE DO
        DIM FIRSTSEPARATOR AS INTEGER = INSTR(3, CACHELINE, CHR(ASCTAB))
        SELECT CASE LEFT(CACHELINE, 1)
            CASE "I"
                APPENDINCLUDEDIDENTIFIER(MID(CACHELINE, 3))
            CASE "T"
                APPENDINCLUDEDTYPENAME(MID(CACHELINE, 3))
            CASE "M"
                DIM SECONDSEPARATOR AS INTEGER = _
                    INSTR(FIRSTSEPARATOR + 1, CACHELINE, CHR(ASCTAB))
                IF FIRSTSEPARATOR > 0 ANDALSO SECONDSEPARATOR > FIRSTSEPARATOR THEN _
                    APPENDTYPEMEMBER(MID(CACHELINE, 3, FIRSTSEPARATOR - 3), _
                                     MID(CACHELINE, FIRSTSEPARATOR + 1, _
                                         SECONDSEPARATOR - FIRSTSEPARATOR - 1), TRUE, _
                                     MID(CACHELINE, SECONDSEPARATOR + 1))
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
                        LEN(INCLUDEDTYPEMEMBERNAMES(INDEX)) + _
                        LEN(INCLUDEDTYPEMEMBERTYPES(INDEX)) + 5
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO INCLUDEDVARIABLETYPECOUNT - 1
        RECORDLENGTH += LEN(INCLUDEDVARIABLEIDENTIFIERS(INDEX)) + _
                        LEN(INCLUDEDVARIABLETYPES(INDEX)) + 4
    NEXT INDEX
    DIM RECORDS AS STRING = SPACE(RECORDLENGTH)
    DIM RECORDPOSITION AS INTEGER = 1
    FOR INDEX AS INTEGER = 0 TO INCLUDEDIDENTIFIERCOUNT - 1
        DIM RECORDLINE AS STRING = "I" & CHR(ASCTAB) & INCLUDEDIDENTIFIERS(INDEX) & CHR(ASCLINEFEED)
        MID(RECORDS, RECORDPOSITION, LEN(RECORDLINE)) = RECORDLINE
        RECORDPOSITION += LEN(RECORDLINE)
    NEXT INDEX
    NAMESTART = 2
    DO WHILE NAMESTART <= LEN(INCLUDEDTYPENAMES)
        DIM NAMEEND AS INTEGER = INSTR(NAMESTART, INCLUDEDTYPENAMES, "|")
        IF NAMEEND = 0 THEN EXIT DO
        DIM RECORDLINE AS STRING = "T" & CHR(ASCTAB) & _
            MID(INCLUDEDTYPENAMES, NAMESTART, NAMEEND - NAMESTART) & CHR(ASCLINEFEED)
        MID(RECORDS, RECORDPOSITION, LEN(RECORDLINE)) = RECORDLINE
        RECORDPOSITION += LEN(RECORDLINE)
        NAMESTART = NAMEEND + 1
    LOOP
    FOR INDEX AS INTEGER = 0 TO INCLUDEDTYPEMEMBERCOUNT - 1
        DIM RECORDLINE AS STRING = "M" & CHR(ASCTAB) & INCLUDEDTYPEMEMBEROWNERS(INDEX) & CHR(ASCTAB) & _
                                   INCLUDEDTYPEMEMBERNAMES(INDEX) & CHR(ASCTAB) & _
                                   INCLUDEDTYPEMEMBERTYPES(INDEX) & CHR(ASCLINEFEED)
        MID(RECORDS, RECORDPOSITION, LEN(RECORDLINE)) = RECORDLINE
        RECORDPOSITION += LEN(RECORDLINE)
    NEXT INDEX
    FOR INDEX AS INTEGER = 0 TO INCLUDEDVARIABLETYPECOUNT - 1
        DIM RECORDLINE AS STRING = "V" & CHR(ASCTAB) & INCLUDEDVARIABLEIDENTIFIERS(INDEX) & CHR(ASCTAB) & _
                                   INCLUDEDVARIABLETYPES(INDEX) & CHR(ASCLINEFEED)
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
    DIM LINEEND AS INTEGER = INSTR(LINESTART, CACHECONTENT, CHR(ASCLINEFEED))
    IF LINEEND = 0 THEN LINEEND = LEN(CACHECONTENT) + 1
    DIM CACHELINE AS STRING = MID(CACHECONTENT, LINESTART, LINEEND - LINESTART)
    IF RIGHT(CACHELINE, 1) = CHR(ASCENTER) THEN CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
    IF CACHELINE = "HACKIT_IDENTIFIER_CACHE_V2" THEN
        IDENTIFIERCACHESECTIONCOUNT = 0
        IDENTIFIERCACHESECTIONCAPACITY = 16
        REDIM IDENTIFIERCACHESECTIONSIGNATURES(IDENTIFIERCACHESECTIONCAPACITY - 1)
        REDIM IDENTIFIERCACHESECTIONRECORDS(IDENTIFIERCACHESECTIONCAPACITY - 1)
        IDENTIFIERCACHEFILEINDEXED = TRUE
        RETURN TRUE
    END IF
    IF CACHELINE <> "HACKIT_IDENTIFIER_CACHE_V3" THEN RETURN FALSE
    LINESTART = LINEEND + 1
    DIM SECTIONOPEN AS BOOLEAN
    DO WHILE LINESTART <= LEN(CACHECONTENT)
        LINEEND = INSTR(LINESTART, CACHECONTENT, CHR(ASCLINEFEED))
        IF LINEEND = 0 THEN LINEEND = LEN(CACHECONTENT) + 1
        CACHELINE = MID(CACHECONTENT, LINESTART, LINEEND - LINESTART)
        IF RIGHT(CACHELINE, 1) = CHR(ASCENTER) THEN _
            CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
        IF LEFT(CACHELINE, 2) = "R" & CHR(ASCTAB) THEN
            IF SECTIONOPEN OR LEN(CACHELINE) < 3 THEN RETURN FALSE
            SECTIONOPEN = TRUE
        ELSEIF CACHELINE = "E" THEN
            IF NOT SECTIONOPEN THEN RETURN FALSE
            SECTIONOPEN = FALSE
        ELSEIF NOT SECTIONOPEN ANDALSO CACHELINE <> "" THEN
            RETURN FALSE
        ELSEIF SECTIONOPEN THEN
            IF LEN(CACHELINE) < 3 OR MID(CACHELINE, 2, 1) <> CHR(ASCTAB) THEN RETURN FALSE
            DIM RECORDSEPARATOR AS INTEGER = INSTR(3, CACHELINE, CHR(ASCTAB))
            SELECT CASE LEFT(CACHELINE, 1)
                CASE "I", "T"
                    IF LEN(CACHELINE) < 3 THEN RETURN FALSE
                CASE "V"
                    IF RECORDSEPARATOR < 4 OR RECORDSEPARATOR = LEN(CACHELINE) THEN RETURN FALSE
                CASE "M"
                    DIM SECONDSEPARATOR AS INTEGER = _
                        INSTR(RECORDSEPARATOR + 1, CACHELINE, CHR(ASCTAB))
                    IF RECORDSEPARATOR < 4 OR SECONDSEPARATOR <= RECORDSEPARATOR + 1 THEN _
                        RETURN FALSE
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
    LINESTART = INSTR(CACHECONTENT, CHR(ASCLINEFEED)) + 1
    IF LINESTART = 1 THEN LINESTART = LEN(CACHECONTENT) + 1
    DIM SECTIONSIGNATURE AS STRING
    DIM SECTIONRECORDSTART AS INTEGER
    SECTIONOPEN = FALSE
    DO WHILE LINESTART <= LEN(CACHECONTENT)
        LINEEND = INSTR(LINESTART, CACHECONTENT, CHR(ASCLINEFEED))
        IF LINEEND = 0 THEN LINEEND = LEN(CACHECONTENT) + 1
        CACHELINE = MID(CACHECONTENT, LINESTART, LINEEND - LINESTART)
        IF RIGHT(CACHELINE, 1) = CHR(ASCENTER) THEN _
            CACHELINE = LEFT(CACHELINE, LEN(CACHELINE) - 1)
        IF LEFT(CACHELINE, 2) = "R" & CHR(ASCTAB) THEN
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
    IF NOT SYNTAXHIGHLIGHTINGENABLED() THEN RETURN FALSE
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
        RETURN COLLECTANDPERSISTACTIVEIDENTIFIERCACHE(SIGNATURE)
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
    IF SYNTAXHIGHLIGHTINGENABLED() THEN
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
    PRINT #FILEHANDLE, "HACKIT_IDENTIFIER_CACHE_V3"
    FOR SECTIONINDEX AS INTEGER = 0 TO IDENTIFIERCACHESECTIONCOUNT - 1
        PRINT #FILEHANDLE, "R" & CHR(ASCTAB) & _
                           IDENTIFIERCACHESECTIONSIGNATURES(SECTIONINDEX)
        DIM RECORDS AS STRING = IDENTIFIERCACHESECTIONRECORDS(SECTIONINDEX)
        DIM LINESTART AS INTEGER = 1
        DO WHILE LINESTART <= LEN(RECORDS)
            DIM LINEEND AS INTEGER = INSTR(LINESTART, RECORDS, CHR(ASCLINEFEED))
            IF LINEEND = 0 THEN LINEEND = LEN(RECORDS) + 1
            DIM RECORDLINE AS STRING = MID(RECORDS, LINESTART, LINEEND - LINESTART)
            IF RIGHT(RECORDLINE, 1) = CHR(ASCENTER) THEN _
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
SUB DRAININCLUDECACHEKEYS(BYVAL PRESERVECONTROLPREVIEW AS BOOLEAN)
    DO
        IF MULTIKEY(SCESCAPE) = 0 ANDALSO MULTIKEY(SCI) = 0 THEN
            IF PRESERVECONTROLPREVIEW THEN EXIT DO
            IF MULTIKEY(SCCONTROL) = 0 ANDALSO MULTIKEY(SCLSHIFT) = 0 ANDALSO _
               MULTIKEY(SCRSHIFT) = 0 THEN EXIT DO
        END IF
        SLEEP 10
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
            CASE ASCOPENPAREN, ASCCLOSEPAREN, ASCOPENBRACKET, _
                 ASCCLOSEBRACKET, ASCOPENBRACE, ASCCLOSEBRACE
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
    IF STRUCTUREKIND <> "TYPE" ANDALSO _
       STRUCTUREKIND <> "ENUM" ANDALSO _
       STRUCTUREKIND <> "UNION" THEN EXIT SUB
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
'                                                                    MEMBER IMPLEMENTATION NAME
'--------------------------------------------------------------------------------------------------
FUNCTION ISMEMBERIMPLEMENTATIONNAME(BYVAL ROWPTR AS UBYTE PTR, BYVAL DOTCOL AS INTEGER) _
                                    AS BOOLEAN
    DIM POSITION AS INTEGER = DOTCOL - 1                                                           ' NEW: TRUE FOR THE NAME IN SUB/FUNCTION OWNER.NAME(
    DO WHILE POSITION >= 0 ANDALSO (ROWPTR[POSITION] = ASCTAB OR ROWPTR[POSITION] = ASCSPACE)
        POSITION -= 1
    LOOP
    DIM OWNEREND AS INTEGER = POSITION                                                             ' NEW: OWNER TYPE NAME IN FRONT OF THE DOT
    DO WHILE POSITION >= 0 ANDALSO ISIDENTIFIERCHAR(ROWPTR[POSITION])
        POSITION -= 1
    LOOP
    IF POSITION = OWNEREND THEN RETURN FALSE
    DIM SEPARATOREND AS INTEGER = POSITION                                                         ' NEW: BLANKS BETWEEN SUB/FUNCTION AND THE OWNER
    DO WHILE POSITION >= 0 ANDALSO (ROWPTR[POSITION] = ASCTAB OR ROWPTR[POSITION] = ASCSPACE)
        POSITION -= 1
    LOOP
    IF POSITION = SEPARATOREND THEN RETURN FALSE
    DIM KEYWORDEND AS INTEGER = POSITION                                                           ' NEW: KEYWORD IN FRONT OF THE OWNER
    DO WHILE POSITION >= 0 ANDALSO ISIDENTIFIERCHAR(ROWPTR[POSITION])
        POSITION -= 1
    LOOP
    DIM KEYWORD AS STRING                                                                          ' NEW: KEYWORD TEXT, UPPER CASE
    FOR KEYWORDCOL AS INTEGER = POSITION + 1 TO KEYWORDEND
        KEYWORD &= UCASE(CHR(ROWPTR[KEYWORDCOL]))
    NEXT KEYWORDCOL
    RETURN KEYWORD = "SUB" ORELSE KEYWORD = "FUNCTION"                                             ' NEW: MEMBER IMPLEMENTATION ROW
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        BUILD SYNTAX STYLE ROW
'--------------------------------------------------------------------------------------------------
SUB BUILDSYNTAXSTYLEROW(BYVAL ROW AS INTEGER, BYREF STRUCTUREKIND AS STRING)
    DIM ROWLENGTH AS INTEGER = LEN(BUFFERTEXT(ROW))
    SYNTAXSTYLEROWS(ROW) = STRING(ROWLENGTH, TOKENSTYLENORMAL)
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
        IF TEXTBYTE = ASCQUOTES THEN
            DIM STRINGSTART AS INTEGER = COL
            COL += 1
            DO WHILE COL < ROWLENGTH
                IF ROWPTR[COL] = ASCQUOTES THEN
                    IF COL + 1 < ROWLENGTH ANDALSO ROWPTR[COL + 1] = ASCQUOTES THEN
                        COL += 2
                        CONTINUE DO
                    END IF
                    COL += 1
                    EXIT DO
                END IF
                COL += 1
            LOOP
            FOR STYLECOL AS INTEGER = STRINGSTART TO COL - 1
                STYLEPTR[STYLECOL] = TOKENSTYLESTRING
            NEXT STYLECOL
            CONTINUE DO
        END IF
        IF TEXTBYTE = ASCAPOSTROPHE THEN
            FOR STYLECOL AS INTEGER = COL TO ROWLENGTH - 1
                STYLEPTR[STYLECOL] = TOKENSTYLECOMMENT
            NEXT STYLECOL
            EXIT DO
        END IF
        IF PREPROCESSROW ANDALSO TEXTBYTE = ASCHASH THEN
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
                    STYLEPTR[STYLECOL] = TOKENSTYLEPREPROCESSOR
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
                     (ROWPTR[PREVIOUSTEXTCOL] = ASCTAB OR _
                      ROWPTR[PREVIOUSTEXTCOL] = ASCSPACE)
                PREVIOUSTEXTCOL -= 1
            LOOP
            DIM AFTERACCESSOPERATOR AS BOOLEAN = _
                PREVIOUSTEXTCOL >= 0 ANDALSO ROWPTR[PREVIOUSTEXTCOL] = ASCFULLSTOP
            DIM NEXTTEXTCOL AS INTEGER = COL
            DO WHILE NEXTTEXTCOL < ROWLENGTH ANDALSO _
                     (ROWPTR[NEXTTEXTCOL] = ASCTAB OR _
                      ROWPTR[NEXTTEXTCOL] = ASCSPACE)
                NEXTTEXTCOL += 1
            LOOP
            DIM HASOPENPAREN AS BOOLEAN = _
                NEXTTEXTCOL < ROWLENGTH ANDALSO ROWPTR[NEXTTEXTCOL] = ASCOPENPAREN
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
                TOKENSTYLE = TOKENSTYLESTRUCTURAL
            ELSEIF AFTERACCESSOPERATOR THEN
                TOKENSTYLE = TOKENSTYLEUSERIDENTIFIER
            ELSEIF INTENTACTION = 1 ANDALSO TOKEN = UCASE(INTENTTYPENAME) THEN
                TOKENSTYLE = TOKENSTYLEUSERTYPE
                INTENTACTION = 0
            ELSEIF STRUCTUREMEMBER THEN
                TOKENSTYLE = TOKENSTYLEUSERIDENTIFIER
            ELSEIF TOKEN = "TRUE" ORELSE TOKEN = "FALSE" THEN
                TOKENSTYLE = TOKENSTYLENUMBER
            ELSEIF NATIVEIDENTIFIER ANDALSO _
                   (HASOPENPAREN OR (NOT BUILTINTYPE ANDALSO NOT LANGUAGEKEYWORD)) THEN
                TOKENSTYLE = TOKENSTYLENATIVEFUNCTION
            ELSEIF BUILTINTYPE THEN
                IF TOKENINNAMELIST(TOKEN, BUILTINTYPENAMES) THEN
                    TOKENSTYLE = TOKENSTYLETYPE
                ELSE
                    TOKENSTYLE = TOKENSTYLEUSERTYPE
                END IF
            ELSEIF LANGUAGEKEYWORD THEN
                TOKENSTYLE = TOKENSTYLEKEYWORD
            ELSE
                TOKENSTYLE = TOKENSTYLEUSERIDENTIFIER
            END IF
            DIM MACROCANDIDATE AS BOOLEAN = (TOKENSTYLE = TOKENSTYLEUSERIDENTIFIER)
            IF TOKENSTYLE = TOKENSTYLENUMBER THEN MACROCANDIDATE = TRUE                            ' TRUE AND FALSE CAN BE REDEFINED BY #DEFINE
            IF MACROCANDIDATE ANDALSO NOT AFTERACCESSOPERATOR THEN
                DIM DECLAREDMACRO AS BOOLEAN = DECLAREDTYPENAMEEXISTS(TOKEN & "(#)")
                DIM DECLAREDFUNCTION AS BOOLEAN
                IF HASOPENPAREN THEN DECLAREDFUNCTION = DECLAREDTYPENAMEEXISTS(TOKEN & "()")
                IF NOT DECLAREDMACRO ANDALSO NOT DECLAREDFUNCTION THEN                             ' NAME OF THE MACRO, SUB OR FUNCTION BEING DECLARED
                    DIM PRECEDINGSTART AS INTEGER = PREVIOUSTEXTCOL - 8
                    IF PRECEDINGSTART < 1 THEN PRECEDINGSTART = 1
                    DIM PRECEDINGTEXT AS STRING = " " & UCASE(MID(BUFFERTEXT(ROW), PRECEDINGSTART, _
                                                              PREVIOUSTEXTCOL + 2 - PRECEDINGSTART))
                    IF PREPROCESSROW THEN
                        DECLAREDMACRO = RIGHT(PRECEDINGTEXT, 7) = "#DEFINE" ORELSE _
                                        RIGHT(PRECEDINGTEXT, 6) = "#MACRO"
                    END IF
                    IF HASOPENPAREN THEN
                        DECLAREDFUNCTION = RIGHT(PRECEDINGTEXT, 4) = " SUB" ORELSE _
                                           RIGHT(PRECEDINGTEXT, 9) = " FUNCTION"
                    END IF
                END IF
                IF DECLAREDMACRO THEN
                    TOKENSTYLE = TOKENSTYLEMACRO
                ELSEIF DECLAREDFUNCTION THEN
                    TOKENSTYLE = TOKENSTYLEUSERFUNCTION
                END IF
            END IF
            DIM MEMBERIMPLEMENTATION AS BOOLEAN = FALSE                                            ' NEW: SUB/FUNCTION OWNER.NAME( ROW
            IF AFTERACCESSOPERATOR ANDALSO HASOPENPAREN THEN                                       ' NEW: CANDIDATE: MEMBER FOLLOWED BY (
                IF TOKENSTYLE = TOKENSTYLEUSERIDENTIFIER THEN _
                    MEMBERIMPLEMENTATION = ISMEMBERIMPLEMENTATIONNAME(ROWPTR, PREVIOUSTEXTCOL)
            END IF                                                                                 ' NEW: END OF CANDIDATE CHECK
            IF MEMBERIMPLEMENTATION THEN TOKENSTYLE = TOKENSTYLEUSERFUNCTION                       ' NEW: MEMBER IMPLEMENTATION NAME
            FOR TOKENCOL AS INTEGER = TOKENSTART TO COL - 1
                STYLEPTR[TOKENCOL] = TOKENSTYLE
            NEXT TOKENCOL
            CONTINUE DO
        END IF
        DIM NUMBERBOUNDARY AS BOOLEAN = (COL = 0)
        IF COL > 0 THEN
            DIM PREVIOUSBYTE AS UBYTE = ROWPTR[COL - 1]
            NUMBERBOUNDARY = _
                NOT (ISIDENTIFIERCHAR(PREVIOUSBYTE) OR PREVIOUSBYTE = ASCFULLSTOP)
        END IF
        DIM NUMERICSTART AS BOOLEAN
        SELECT CASE TEXTBYTE
            CASE ASCAMPERSAND, ASCPLUS, ASCDASH, ASCFULLSTOP, ASCZERO TO ASCNINE
                NUMERICSTART = TRUE
        END SELECT
        IF NUMBERBOUNDARY ANDALSO NUMERICSTART THEN
            DIM NUMBEREND AS INTEGER = NUMERICTOKENEND(ROWPTR, ROWLENGTH, COL)
            IF NUMBEREND > COL THEN
                FOR STYLECOL AS INTEGER = COL TO NUMBEREND - 1
                    STYLEPTR[STYLECOL] = TOKENSTYLENUMBER
                NEXT STYLECOL
                COL = NUMBEREND
                CONTINUE DO
            END IF
        END IF
        SELECT CASE TEXTBYTE
            CASE ASCOPENPAREN, ASCCLOSEPAREN, ASCOPENBRACKET, _
                 ASCCLOSEBRACKET, ASCOPENBRACE, ASCCLOSEBRACE
                STYLEPTR[COL] = TOKENSTYLEBRACKET
            CASE ASCCOMMA, ASCCOLON, ASCSEMICOLON
                STYLEPTR[COL] = TOKENSTYLESTRUCTURAL
            CASE ASCAMPERSAND, ASCASTERISK, ASCPLUS, ASCDASH, ASCFULLSTOP, _
                 ASCSLASH, ASCLESSTHAN, ASCEQUALS, ASCGREATERTHAN, ASCAT, _
                 ASCBACKSLASH, ASCCARET
                STYLEPTR[COL] = TOKENSTYLEOPERATOR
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
            IF STYLEPTR[COL] = TOKENSTYLEUNMATCHEDBRACKET THEN _
                STYLEPTR[COL] = TOKENSTYLEBRACKET
        NEXT COL
        FOR COL AS INTEGER = 0 TO ROWLENGTH - 1
            IF STYLEPTR[COL] <> TOKENSTYLEBRACKET THEN CONTINUE FOR
            DIM TEXTBYTE AS UBYTE = ROWPTR[COL]
            DIM EXPECTEDCLOSER AS UBYTE
            SELECT CASE TEXTBYTE
                CASE ASCOPENPAREN   : EXPECTEDCLOSER = ASCCLOSEPAREN
                CASE ASCOPENBRACKET : EXPECTEDCLOSER = ASCCLOSEBRACKET
                CASE ASCOPENBRACE   : EXPECTEDCLOSER = ASCCLOSEBRACE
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
        UNMATCHEDSTYLEPTR[STACKCOLS(STACKINDEX)] = TOKENSTYLEUNMATCHEDBRACKET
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
    SYNTAXREBUILDOWEDROW = -1                                                                      ' FULL REBUILD DONE: NOTHING OWED ANY MORE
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
    IF BRACKETBYTE <> ASCOPENPAREN AND BRACKETBYTE <> ASCCLOSEPAREN AND _
       BRACKETBYTE <> ASCOPENBRACKET AND _
       BRACKETBYTE <> ASCCLOSEBRACKET AND _
       BRACKETBYTE <> ASCOPENBRACE AND BRACKETBYTE <> ASCCLOSEBRACE THEN EXIT SUB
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
            IF SYNTAXSTYLE = TOKENSTYLEUNMATCHEDBRACKET THEN RESULTFG = BRACKETPAIRMISSINGFG
            IF SYNTAXSTYLE = TOKENSTYLEBRACKET THEN RESULTFG = BRACKETSFG
            IF SYNTAXSTYLE = TOKENSTYLESTRING THEN RESULTFG = STRINGSFG
            IF SYNTAXSTYLE = TOKENSTYLENUMBER THEN RESULTFG = NUMBERSFG
            IF SYNTAXSTYLE = TOKENSTYLECOMMENT THEN RESULTFG = COMMENTSFG
            IF SYNTAXSTYLE = TOKENSTYLEOPERATOR THEN RESULTFG = OPERATORSFG
            IF SYNTAXSTYLE = TOKENSTYLEPREPROCESSOR THEN RESULTFG = PREPROCESSFG
            IF SYNTAXSTYLE = TOKENSTYLETYPE THEN RESULTFG = TYPESFG
            IF SYNTAXSTYLE = TOKENSTYLEUSERTYPE THEN RESULTFG = USERTYPESFG
            IF SYNTAXSTYLE = TOKENSTYLEMACRO THEN RESULTFG = MACROSFG
            IF SYNTAXSTYLE = TOKENSTYLENATIVEFUNCTION THEN RESULTFG = NATIVEFUNCTIONSFG
            IF SYNTAXSTYLE = TOKENSTYLEUSERFUNCTION THEN RESULTFG = USERFUNCTIONSFG
            IF SYNTAXSTYLE = TOKENSTYLEKEYWORD THEN RESULTFG = KEYWORDSFG
            IF SYNTAXSTYLE = TOKENSTYLEUSERIDENTIFIER THEN RESULTFG = USERIDENTIFIERSFG
            IF SYNTAXSTYLE = TOKENSTYLESTRUCTURAL THEN RESULTFG = STRUCTURALSFG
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
        IF TEXTCHAR = CHR(ASCQUOTES) THEN
            IF INSTRING AND TEXTINDEX < LEN(ROWTEXT) AND _
                MID(ROWTEXT, TEXTINDEX + 1, 1) = CHR(ASCQUOTES) THEN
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
                IF AFTERCHAINLEADINGSPACES > LEADINGSPACES THEN _
                    PARTIALCONTINUATIONMARK = TRUE
                IF AFTERCHAINLEADINGSPACES <= LEADINGSPACES THEN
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
'                                                                    LOG ROW INSIDE INCLUDE BLOCK
'--------------------------------------------------------------------------------------------------
FUNCTION LOGROWININCLUDEBLOCK(BYVAL ROW AS INTEGER) AS BOOLEAN
    FOR SCANROW AS INTEGER = ROW - 1 TO 1 STEP -1
        IF LEFT(BUFFERTEXT(SCANROW), 4) = "=== " THEN RETURN (LEFT(BUFFERTEXT(SCANROW), 12) = "=== INCLUDES")
    NEXT SCANROW
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        COLOR NON-DIAGNOSTIC LOG ROW
'--------------------------------------------------------------------------------------------------
FUNCTION COLORLOGROW(BYVAL ROW AS INTEGER, BYREF ROWTEXT AS STRING, BYVAL ROWFG AS INTEGER, _
                     BYVAL ROWBG AS INTEGER, LOGFGS() AS INTEGER) AS BOOLEAN
    DIM TEXTLENGTH AS INTEGER = LEN(ROWTEXT)
    IF TEXTLENGTH = 0 THEN RETURN FALSE
    REDIM LOGFGS(0 TO TEXTLENGTH - 1)
    FOR FILLINDEX AS INTEGER = 0 TO TEXTLENGTH - 1
        LOGFGS(FILLINDEX) = ROWFG
    NEXT FILLINDEX
    DIM COLORED AS BOOLEAN
    DIM TEXTUPPER AS STRING = UCASE(ROWTEXT)
    IF LEFT(ROWTEXT, 4) = "=== " THEN                                                              ' TITLE LINES YELLOW, NOT SUCCESS GREEN
        FOR FILLINDEX AS INTEGER = 0 TO TEXTLENGTH - 1
            LOGFGS(FILLINDEX) = DOSYELLOW
        NEXT FILLINDEX
        COLORED = TRUE
    ELSEIF LEFT(TEXTUPPER, 19) = "EXECUTING COMMAND: " ORELSE LEFT(TEXTUPPER, 19) = "COMPILER LOCATION: " ORELSE _
           LEFT(TEXTUPPER, 14) = "PROJECT ROOT: " THEN
        FOR FILLINDEX AS INTEGER = 0 TO INSTR(ROWTEXT, ":") - 1                                    ' LABEL WHITE, TEXT NORMAL
            LOGFGS(FILLINDEX) = DOSWHITE
        NEXT FILLINDEX
        COLORED = TRUE
    ELSEIF LEFT(TEXTUPPER, 19) = "FREEBASIC COMPILER " ORELSE LEFT(TEXTUPPER, 10) = "COPYRIGHT " ORELSE _
           LEFT(ROWTEXT, LEN(DISPLAYTITLE)) = DISPLAYTITLE THEN
        FOR FILLINDEX AS INTEGER = 0 TO TEXTLENGTH - 1                                             ' HACKIT TITLE LINE WHITE TOO
            LOGFGS(FILLINDEX) = DOSWHITE
        NEXT FILLINDEX
        COLORED = TRUE
    ELSEIF LOGROWININCLUDEBLOCK(ROW) THEN
        DIM WORDSTART AS INTEGER = 0
        DIM INPARENTHESES AS BOOLEAN
        DO WHILE WORDSTART < TEXTLENGTH
            IF ROWTEXT[WORDSTART] = ASC(" ") THEN
                WORDSTART += 1
                CONTINUE DO
            END IF
            DIM WORDEND AS INTEGER = WORDSTART
            DO WHILE WORDEND < TEXTLENGTH ANDALSO ROWTEXT[WORDEND] <> ASC(" ")
                WORDEND += 1
            LOOP
            DIM COREA AS INTEGER = WORDSTART
            DIM COREB AS INTEGER = WORDEND - 1
            IF MID(ROWTEXT, WORDSTART + 1, WORDEND - WORDSTART) = "[+]" ORELSE _
               MID(ROWTEXT, WORDSTART + 1, WORDEND - WORDSTART) = "[-]" THEN                        ' EXPAND/COLLAPSE MARK
                FOR COREINDEX AS INTEGER = COREA TO COREB
                    LOGFGS(COREINDEX) = DOSWHITE
                NEXT COREINDEX
                WORDSTART = WORDEND
                CONTINUE DO
            END IF
            DO WHILE COREA <= COREB ANDALSO ROWTEXT[COREA] = ASC("(")
                LOGFGS(COREA) = DOSWHITE
                INPARENTHESES = TRUE
                COREA += 1
            LOOP
            DO WHILE COREB >= COREA ANDALSO ROWTEXT[COREB] = ASC(")")
                LOGFGS(COREB) = DOSWHITE
                COREB -= 1
            LOOP
            DIM CORETEXT AS STRING = MID(ROWTEXT, COREA + 1, COREB - COREA + 1)
            DIM COREFG AS INTEGER = DOSWHITE
            DIM HASLETTERORDIGIT AS BOOLEAN
            FOR COREINDEX AS INTEGER = 0 TO LEN(CORETEXT) - 1
                IF ISIDENTIFIERCHAR(CORETEXT[COREINDEX]) THEN HASLETTERORDIGIT = TRUE
            NEXT COREINDEX
            IF HASLETTERORDIGIT THEN
                DIM ISCOUNTWORD AS BOOLEAN = (VAL(CORETEXT) > 0)
                IF UCASE(CORETEXT) = "LINES" THEN ISCOUNTWORD = TRUE
                IF INPARENTHESES ANDALSO ISCOUNTWORD THEN
                    COREFG = ROWFG
                ELSEIF INSTR(CORETEXT, ".") > 0 THEN
                    COREFG = DOSMAGENTA
                ELSE
                    COREFG = TYPESFG
                END IF
            END IF
            FOR COREINDEX AS INTEGER = COREA TO COREB
                LOGFGS(COREINDEX) = COREFG
            NEXT COREINDEX
            IF ROWTEXT[WORDEND - 1] = ASC(")") THEN INPARENTHESES = FALSE
            WORDSTART = WORDEND
        LOOP
        COLORED = TRUE
    ELSEIF LEFT(ROWTEXT, 6) = "STAGE " ORELSE LEFT(ROWTEXT, 10) = "----------" THEN                 ' STEP TABLE HEADER AND RULER
        FOR FILLINDEX AS INTEGER = 0 TO TEXTLENGTH - 1
            LOGFGS(FILLINDEX) = DOSWHITE
        NEXT FILLINDEX
        COLORED = TRUE
    ELSEIF TEXTLENGTH > 10 ANDALSO MID(ROWTEXT, 10, 1) = " " ANDALSO _
           (LEFT(ROWTEXT, 4) = "FBC " ORELSE LEFT(ROWTEXT, 4) = "GCC " ORELSE _
            LEFT(ROWTEXT, 3) = "AS " ORELSE LEFT(ROWTEXT, 3) = "LD ") THEN                         ' STEP TABLE STAGE COLUMN
        FOR FILLINDEX AS INTEGER = 0 TO 9
            LOGFGS(FILLINDEX) = DOSWHITE
        NEXT FILLINDEX
        COLORED = TRUE
    ELSE
        DIM COLONPOSITION AS INTEGER = INSTR(TEXTUPPER, ":")                                        ' COMPILER STEP LABEL COLUMN
        IF COLONPOSITION > 1 ANDALSO COLONPOSITION <= 14 ANDALSO MID(TEXTUPPER, COLONPOSITION + 1, 1) = " " THEN
            SELECT CASE LEFT(TEXTUPPER, COLONPOSITION - 1)
                CASE "TARGET", "BACKEND", "COMPILING", "COMPILING C", "COMPILING RC", "ASSEMBLING", "LINKING", _
                     "ARCHIVING", "CREATING"
                    FOR FILLINDEX AS INTEGER = 0 TO COLONPOSITION - 1
                        LOGFGS(FILLINDEX) = DOSWHITE
                    NEXT FILLINDEX
                    COLORED = TRUE
            END SELECT
        END IF
    END IF
    RETURN COLORED
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                           PRINT COLORED LOG ROW
'--------------------------------------------------------------------------------------------------
SUB PRINTCOLOREDLOGROW(BYREF VISIBLEPART AS STRING, LOGFGS() AS INTEGER, BYVAL STARTCOL AS INTEGER, _
                       BYVAL ROWFG AS INTEGER, BYVAL ROWBG AS INTEGER)
    DIM VISIBLEINDEX AS INTEGER
    DO WHILE VISIBLEINDEX < LEN(VISIBLEPART)
        DIM RUNFG AS INTEGER = ROWFG
        IF STARTCOL + VISIBLEINDEX <= UBOUND(LOGFGS) THEN RUNFG = LOGFGS(STARTCOL + VISIBLEINDEX)
        IF RUNFG = ROWBG THEN RUNFG = ROWFG
        DIM RUNEND AS INTEGER = VISIBLEINDEX + 1
        DO WHILE RUNEND < LEN(VISIBLEPART)
            DIM NEXTFG AS INTEGER = ROWFG
            IF STARTCOL + RUNEND <= UBOUND(LOGFGS) THEN NEXTFG = LOGFGS(STARTCOL + RUNEND)
            IF NEXTFG = ROWBG THEN NEXTFG = ROWFG
            IF NEXTFG <> RUNFG THEN EXIT DO
            RUNEND += 1
        LOOP
        COLOR RUNFG, ROWBG
        PRINT MID(VISIBLEPART, VISIBLEINDEX + 1, RUNEND - VISIBLEINDEX);
        VISIBLEINDEX = RUNEND
    LOOP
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
    DIM ROWTEXT     AS STRING
    IF ROW <= LINES THEN
        ROWTEXT     = BUFFERTEXT(ROW)
        VISIBLEPART = MID(ROWTEXT, BUFFERLEFT + 1, VISIBLECOLS + 1)
        RIGHTPART   = MID(ROWTEXT, BUFFERLEFT + 1)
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
    DIM LOGFGS() AS INTEGER
    DIM LOGCOLORED AS BOOLEAN
    IF ROW <= LINES ANDALSO BUFFERREADONLY ANDALSO ACTIVEBUFFERID() = COMPILERLOGBUFFERID THEN
        DIM LOGUPPER AS STRING = UCASE(ROWTEXT)                                                     ' COLOR LOG DIAGNOSTICS
        DIM LOGDIAGNOSTIC AS INTEGER = 0
        IF INSTR(LOGUPPER, ") ERROR ") > 0 OR INSTR(LOGUPPER, "RUNTIME ERROR") > 0 OR _
           INSTR(LOGUPPER, "=== COMPILATION FAILED") = 1 THEN
            LOGDIAGNOSTIC = 2
        ELSEIF INSTR(LOGUPPER, ") WARNING ") > 0 THEN
            LOGDIAGNOSTIC = 1
        ELSEIF INSTR(LOGUPPER, "=== COMPILATION OK") = 1 OR INSTR(LOGUPPER, "=== BUILD OK") = 1 OR _
               LOGUPPER = "=== EXIT CODE 0 ===" THEN
            LOGDIAGNOSTIC = 3
        END IF
        IF LOGDIAGNOSTIC > 0 THEN
            IF ROW = BUFFERROW AND HASSELECT = 0 THEN
                SELECT CASE LOGDIAGNOSTIC                                                           ' CURRENT LINE: BRIGHT TEXT ON DARK VARIANT
                    CASE 1: ROWFG = DOSYELLOW : ROWBG = DOSBROWN
                    CASE 2: ROWFG = DOSRED : ROWBG = DOSCRIMSON
                    CASE ELSE: ROWFG = DOSLIME : ROWBG = DOSGREEN
                END SELECT
            ELSE
                SELECT CASE LOGDIAGNOSTIC
                    CASE 1: ROWFG = DOSBLACK : ROWBG = DOSBROWN
                    CASE 2: ROWFG = DOSWHITE : ROWBG = DOSCRIMSON
                    CASE ELSE: ROWFG = DOSWHITE : ROWBG = DOSGREEN
                END SELECT
            END IF
        ELSE
            LOGCOLORED = COLORLOGROW(ROW, ROWTEXT, ROWFG, ROWBG, LOGFGS())
        END IF
    END IF
    DIM ROWINDENTMARKFG AS INTEGER = IIF(ROW = BUFFERROW AND HASSELECT = 0, _
                                         CURRENTLINEFG, INDENTMARKFG)
    DIM ROWINDENTMARKBG AS INTEGER = IIF(ROW = BUFFERROW AND HASSELECT = 0, _
                                         ROWBG, INDENTMARKBG)
    DIM SELROW AS INTEGER
    IF NOT FINDRANGEACTIVE THEN
        SELROW = ROW <= LINES ANDALSO _
                  ((SELECTMODE = "LIN") OR (SELECTMODE = "BLK")) AND _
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
    ELSEIF LOGCOLORED THEN
        PRINTCOLOREDLOGROW(VISIBLEPART, LOGFGS(), BUFFERLEFT, ROWFG, ROWBG)
    ELSE
        PRINTDISPLAYTEXT(ROW, VISIBLEPART, ROWTEXT, BUFFERLEFT, _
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
    DIM REBUILDOWED AS BOOLEAN = SYNTAXREBUILDOWEDROW >= 0 ANDALSO _
                                 SYNTAXREBUILDOWEDROW <> BUFFERROW                                 ' CURSOR ROW DIFFERS FROM THE ROW WITH OWED REBUILD
    IF BRACKETCACHEBUFFERID <> CURRENTBUFFERID THEN SYNTAXCACHESTALE = TRUE
    IF HIGHLIGHTSYNTAX ANDALSO REBUILDOWED THEN SYNTAXCACHESTALE = TRUE                            ' CURSOR LEFT THE ROW: PAY THE OWED FULL REBUILD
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
                NOT REBUILDOWED ANDALSO _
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
FUNCTION BUILDBUFFERINDICATOR(BYVAL AVAILABLEWIDTH AS INTEGER, _
                              BYREF READONLYMASK AS STRING) AS STRING
    READONLYMASK = ""
    DIM DISPLAYORDER() AS INTEGER
    DIM DISPLAYCOUNT AS INTEGER
    BUILDBUFFERDISPLAYORDER(DISPLAYORDER(), DISPLAYCOUNT)
    IF DISPLAYCOUNT < 1 THEN RETURN ""
    DIM INDICATORBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
    IF INDICATORBUFFERINDEX < 0 THEN RETURN ""
    DIM ACTIVEDISPLAYPOSITION AS INTEGER
    FOR DISPLAYPOSITION AS INTEGER = 0 TO DISPLAYCOUNT - 1
        IF DISPLAYORDER(DISPLAYPOSITION) = INDICATORBUFFERINDEX THEN
            ACTIVEDISPLAYPOSITION = DISPLAYPOSITION
            EXIT FOR
        END IF
    NEXT DISPLAYPOSITION
    DIM POSITIONCOUNT AS INTEGER = (AVAILABLEWIDTH - 12) \ 2
    IF POSITIONCOUNT < 1 THEN RETURN ""
    DIM FIRSTBUFFER AS INTEGER
    DIM LASTBUFFER AS INTEGER = DISPLAYCOUNT - 1
    DIM SHOWLEFTARROW AS BOOLEAN
    DIM SHOWRIGHTARROW AS BOOLEAN
    IF DISPLAYCOUNT > POSITIONCOUNT THEN
        IF POSITIONCOUNT = 1 THEN
            FIRSTBUFFER = ACTIVEDISPLAYPOSITION
            LASTBUFFER = ACTIVEDISPLAYPOSITION
        ELSEIF ACTIVEDISPLAYPOSITION = 0 THEN
            SHOWRIGHTARROW = TRUE
            LASTBUFFER = POSITIONCOUNT - 2
        ELSEIF ACTIVEDISPLAYPOSITION = DISPLAYCOUNT - 1 THEN
            SHOWLEFTARROW = TRUE
            FIRSTBUFFER = DISPLAYCOUNT - POSITIONCOUNT + 1
        ELSEIF POSITIONCOUNT >= 3 THEN
            SHOWLEFTARROW = TRUE
            SHOWRIGHTARROW = TRUE
            DIM BUFFERPOSITIONS AS INTEGER = POSITIONCOUNT - 2
            FIRSTBUFFER = ACTIVEDISPLAYPOSITION - ((BUFFERPOSITIONS - 1) \ 2)
            IF FIRSTBUFFER < 1 THEN FIRSTBUFFER = 1
            DIM MAXFIRSTBUFFER AS INTEGER = DISPLAYCOUNT - BUFFERPOSITIONS - 1
            IF FIRSTBUFFER > MAXFIRSTBUFFER THEN FIRSTBUFFER = MAXFIRSTBUFFER
            LASTBUFFER = FIRSTBUFFER + BUFFERPOSITIONS - 1
        ELSE
            FIRSTBUFFER = ACTIVEDISPLAYPOSITION
            LASTBUFFER = ACTIVEDISPLAYPOSITION
        END IF
    END IF
    DIM POSITIONS AS STRING
    IF SHOWLEFTARROW THEN POSITIONS = BLA
    FOR DISPLAYPOSITION AS INTEGER = FIRSTBUFFER TO LASTBUFFER
        IF POSITIONS <> "" THEN POSITIONS &= "|"
        DIM BUFFERINDEX AS INTEGER = DISPLAYORDER(DISPLAYPOSITION)
        IF BUFFERINDEX = INDICATORBUFFERINDEX THEN POSITIONS &= BAM ELSE POSITIONS &= " "
    NEXT DISPLAYPOSITION
    IF SHOWRIGHTARROW THEN
        IF POSITIONS <> "" THEN POSITIONS &= "|"
        POSITIONS &= BRA
    END IF
    DIM RESULT AS STRING = "  [BUFFER:" & POSITIONS & "]  "
    IF LEN(RESULT) > AVAILABLEWIDTH THEN RETURN ""
    READONLYMASK = STRING(LEN(RESULT), "0")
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
'                                                             ONLY CONTROL PREVIEW KEYS PRESSED
'--------------------------------------------------------------------------------------------------
FUNCTION ONLYCONTROLPREVIEWKEYSPRESSED() AS BOOLEAN
    IF NOT CTRLHOTKEYPREVIEWENABLED THEN RETURN FALSE
    IF NOT MULTIKEY(SCCONTROL) THEN RETURN FALSE
    FOR SCANCODE AS INTEGER = 1 TO &H7F
        IF SCANCODE <> SCCONTROL ANDALSO SCANCODE <> SCLSHIFT ANDALSO _
           SCANCODE <> SCRSHIFT ANDALSO SCANCODE <> SCI ANDALSO _
           MULTIKEY(SCANCODE) THEN RETURN FALSE
    NEXT SCANCODE
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                DRAW STATUSBAR
'--------------------------------------------------------------------------------------------------
SUB DRAWSTATUSBAR()
    IF CTRLHOTKEYPREVIEWENABLED ANDALSO CTRLHOTKEYPREVIEWACTIVE THEN
        DIM FKEYPREVIEW AS STRING = _
            "F1 HELP | F3/CTRL+F FIND | F4/CTRL+R REPLACE | F5 RUN | SHIFT+F5 LOG | F10 LOG"
        DIM CONTROLPREVIEW AS STRING = _
            "CTRL+D DEF | CTRL+I ICOMP:" & _
            IIF(IDENTIFIERCOMPLETIONENABLED, "ON", "OFF") & _
            " | CTRL+SHIFT+I ICACHE"
        DIM HOTKEYPREVIEW AS STRING = FKEYPREVIEW & " | " & CONTROLPREVIEW
        IF LEN(HOTKEYPREVIEW) > SCREENCOLS THEN
            HOTKEYPREVIEW = FKEYPREVIEW & " | ^D | ^I:" & _
                            IIF(IDENTIFIERCOMPLETIONENABLED, "ON", "OFF") & " | ^S+I"
        END IF
        IF LEN(HOTKEYPREVIEW) > SCREENCOLS THEN HOTKEYPREVIEW = FKEYPREVIEW
        IF LEN(HOTKEYPREVIEW) > SCREENCOLS THEN _
            HOTKEYPREVIEW = "F1 | F3/^F FIND | F4/^R REPL | F5 RUN | S+F5 LOG | F10 LOG"
        DIM HOTKEYPREVIEWLEFTPAD AS INTEGER = (SCREENCOLS - LEN(HOTKEYPREVIEW)) \ 2
        IF HOTKEYPREVIEWLEFTPAD < 0 THEN HOTKEYPREVIEWLEFTPAD = 0
        DIM PREVIEWSTATUSTEXT AS STRING = SPACE(HOTKEYPREVIEWLEFTPAD) & HOTKEYPREVIEW
        IF LEN(PREVIEWSTATUSTEXT) < SCREENCOLS THEN _
            PREVIEWSTATUSTEXT &= SPACE(SCREENCOLS - LEN(PREVIEWSTATUSTEXT))
        SETCURSORTOSTATUSBAR()
        COLOR STATUSBARFG, STATUSBARBG
        PRINT LEFT(PREVIEWSTATUSTEXT, SCREENCOLS);
        COLOR NORMALFG, NORMALBG
        PLACECURSOR(1)
        EXIT SUB
    END IF
    DIM STATUSMAXWIDTH AS INTEGER = IIF(BUFFERREADONLY, SCREENCOLS \ 4, SCREENCOLS \ 2)
    DIM BUFFERMAXWIDTH AS INTEGER = SCREENCOLS \ 4
    DIM STATUSFIELD AS STRING
    DIM STATUSPART AS STRING
    IF NOT BUFFERREADONLY THEN
        STATUSPART = "  [" & FILEENCODING & "]"
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
        STATUSPART = "  [TAB:" & LTRIM(STR(TABSPACES)) & "]"
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
        STATUSPART = "  [" & IIF(INSERTMODE, "INS", "OVR") & "]"
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
        STATUSPART = "  [" & IIF(SELECTMODE = "BLK", "BLK", "LIN") & "]"
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
        STATUSPART = IIF(IDENTIFIERCOMPLETIONENABLED, "  [ICOMP: ON]", "  [ICOMP:OFF]")
        IF LEN(STATUSFIELD) + LEN(STATUSPART) <= STATUSMAXWIDTH THEN STATUSFIELD &= STATUSPART
    END IF
    DIM BUFFERREADONLYMASK AS STRING
    DIM BUFFERFIELD AS STRING
    IF NOT BUFFERREADONLY THEN _
        BUFFERFIELD = BUILDBUFFERINDICATOR(BUFFERMAXWIDTH, BUFFERREADONLYMASK)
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
    SETCURSORTOSTATUSBAR()
    COLOR STATUSBARFG, STATUSBARBG
    PRINT STATUSFIELD & POSITIONFIELD;
    FOR BUFFERCHARACTER AS INTEGER = 1 TO LEN(BUFFERFIELD)
        IF MID(BUFFERREADONLYMASK, BUFFERCHARACTER, 1) = "1" THEN _
            COLOR READONLYMARKFG, STATUSBARBG ELSE COLOR STATUSBARFG, STATUSBARBG
        PRINT MID(BUFFERFIELD, BUFFERCHARACTER, 1);
    NEXT BUFFERCHARACTER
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
        COLOR SCROLLARROWFG, ITEMBG                         ' USE SCROLLARROW FOREGROUND
        PRINT SCROLLARROW;
        COLOR ITEMFG, ITEMBG                                ' USE COLOR DEPENDING ON SELECTION
        PRINT OUTPUTTEXT;
        COLOR SCROLLARROWFG, ITEMBG                         ' USE SCROLLARROW FOREGROUND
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
              COMPLETIONMODE         AS BOOLEAN = FALSE, _
              RETURNVERTICALKEYS      AS BOOLEAN = FALSE, _
              RETURNHORIZONTALKEYS    AS BOOLEAN = FALSE, _
              RETURNALTTOGGLE         AS BOOLEAN = FALSE)                                           ' REPORTING A TAPPED ALT KEY AS ALTTOGGLE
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
    DIM ALTWASDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCALT))                                              ' A HELD ALT FROM BEFORE DOES NOT COUNT AS A TAP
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
        IF RETURNALTTOGGLE THEN                                                                     ' ONLY WHEN THE CALLER WANTS THE TOGGLE
            DIM ALTNOWDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCALT))                                      ' TAP = ALT PRESS EDGE
            IF ALTNOWDOWN ANDALSO NOT ALTWASDOWN THEN
                FOLLOWUPKEY = "ALTTOGGLE"                                                           ' ASKING THE CALLER TO TOGGLE
                FINISHED = TRUE
            END IF
            ALTWASDOWN = ALTNOWDOWN                                                                 ' REMEMBERING THE ALT STATE
        END IF
        FILTERINPUTCHANGED = FALSE
        DIM CTRLDN AS BOOLEAN = (MULTIKEY(SCCONTROL) <> 0)
        DIM SHIFTDN AS BOOLEAN = (MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0)
        DIM IALLOWED AS BOOLEAN = KEYCANTRIGGER(SCI, NOT CBOOL(MULTIKEY(SCI)), FALSE)
        DIM CALLOWED AS BOOLEAN = KEYCANTRIGGER(SCC, NOT CBOOL(MULTIKEY(SCC)), FALSE)
        DIM XALLOWED AS BOOLEAN = KEYCANTRIGGER(SCX, NOT CBOOL(MULTIKEY(SCX)), FALSE)
        DIM VALLOWED AS BOOLEAN = KEYCANTRIGGER(SCV, NOT CBOOL(MULTIKEY(SCV)), FALSE)
        IF COMPLETIONMODE AND CTRLDN THEN
            IF CBOOL(MULTIKEY(SCI)) ANDALSO IALLOWED THEN
                FOLLOWUPKEY = IIF(SHIFTDN, "REBUILDIDENTIFIERCACHE", "TOGGLECOMPLETION")
                FINISHED = TRUE
            END IF
        END IF
        IF FINISHED THEN
            CONTINUE DO
        ELSEIF CTRLDN AND CBOOL(MULTIKEY(SCC)) ANDALSO CALLOWED THEN
            COPYINPUTSELECTION(INPUTTEXT, INPUTCURSOR, INPUTANCHOR)
        ELSEIF CTRLDN AND CBOOL(MULTIKEY(SCX)) ANDALSO XALLOWED THEN
            IF CUTINPUTSELECTION(INPUTTEXT, INPUTCURSOR, INPUTANCHOR) THEN
                IF INPUTCURSOR < INITIALINPUTLENGTH THEN INPUTCURSOR = INITIALINPUTLENGTH
                INPUTANCHOR = INPUTCURSOR
                REDRAWBOX = TRUE
                REDRAWINPUT = TRUE
                FILTERINPUTCHANGED = TRUE
            END IF
        ELSEIF CTRLDN AND CBOOL(MULTIKEY(SCV)) ANDALSO VALLOWED THEN
            IF PASTESINGLELINEINPUT(INPUTTEXT, INPUTCURSOR, INPUTANCHOR) THEN
                REDRAWBOX = TRUE
                REDRAWINPUT = TRUE
                FILTERINPUTCHANGED = TRUE
            END IF
        ELSEIF LEN(SCROLLBOXKEY) = 2 THEN
            SELECT CASE ASC(RIGHT(SCROLLBOXKEY, 1))
                CASE SCUP                                                               ' UP
                    IF RETURNVERTICALKEYS THEN
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    ELSE
                        IF SELECTEDITEM > LBOUND(ITEMS) THEN SELECTEDITEM -= 1
                        IF SYNCARROWINPUT THEN
                            INPUTTEXT = ITEMS(SELECTEDITEM)
                            INPUTCURSOR = LEN(INPUTTEXT)
                            INPUTANCHOR = INPUTCURSOR
                            FILTERSTART = 1
                            REDRAWINPUT = TRUE
                        END IF
                        REDRAWBOX = TRUE
                    END IF
                CASE SCDOWN                                                             ' DOWN
                    IF RETURNVERTICALKEYS THEN
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    ELSE
                        IF SELECTEDITEM < UBOUND(ITEMS) THEN SELECTEDITEM += 1
                        IF SYNCARROWINPUT THEN
                            INPUTTEXT = ITEMS(SELECTEDITEM)
                            INPUTCURSOR = LEN(INPUTTEXT)
                            INPUTANCHOR = INPUTCURSOR
                            FILTERSTART = 1
                            REDRAWINPUT = TRUE
                        END IF
                        REDRAWBOX = TRUE
                    END IF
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
                    IF RETURNHORIZONTALKEYS THEN
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    ELSEIF COMPLETIONMODE THEN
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
                    IF RETURNHORIZONTALKEYS THEN
                        FOLLOWUPKEY = SCROLLBOXKEY
                        FINISHED = TRUE
                    ELSEIF COMPLETIONMODE THEN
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
            IF ASC(SCROLLBOXKEY) = ASCTAB THEN                                           ' TAB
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
            ELSEIF ASC(SCROLLBOXKEY) = ASCENTER THEN                                     ' ENTER
                SELECTEDITEMNAME = ITEMS(SELECTEDITEM)
                FINISHED = TRUE
            ELSEIF ASC(SCROLLBOXKEY) = ASCBACKSPACE THEN                                 ' BACKSPACE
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
            ELSEIF ASC(SCROLLBOXKEY) = ASCESCAPE THEN                                    ' ESCAPE
                IF SYNCARROWINPUT THEN
                    INPUTTEXT = ""
                    INPUTCURSOR = 0
                    INPUTANCHOR = 0
                END IF
                IF COMPLETIONMODE THEN FOLLOWUPKEY = "CANCELCOMPLETION"
                FINISHED = TRUE
            ELSEIF ASC(SCROLLBOXKEY) = ASCSPACE THEN                                     ' SPACE
                IF COMPLETIONMODE THEN
                    FOLLOWUPKEY = SCROLLBOXKEY
                    FINISHED = TRUE
                ELSE
                    SELECTEDITEMNAME = ITEMS(SELECTEDITEM)
                    FINISHED = TRUE
                END IF
            ELSEIF ASC(SCROLLBOXKEY) > ASCSPACE ANDALSO _
                   ASC(SCROLLBOXKEY) <> ASCDELETE THEN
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
        IF NOT FINISHED AND LEN(SCROLLBOXKEY) = 0 THEN SLEEP 10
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
'                                                                   SKIP RECEIVER ARRAY INDEXES
'--------------------------------------------------------------------------------------------------
FUNCTION SKIPRECEIVERARRAYINDEXES(BYREF RECEIVER AS STRING, _
                                  BYREF POSITION AS INTEGER) AS BOOLEAN
    DO
        DO WHILE POSITION < LEN(RECEIVER) ANDALSO _
                 (RECEIVER[POSITION] = ASCTAB OR _
                  RECEIVER[POSITION] = ASCSPACE)
            POSITION += 1
        LOOP
        IF POSITION >= LEN(RECEIVER) ORELSE _
           RECEIVER[POSITION] <> ASCOPENPAREN THEN RETURN TRUE
        DIM PARENDEPTH AS INTEGER
        DIM INSTRING AS BOOLEAN
        DO WHILE POSITION < LEN(RECEIVER)
            DIM TEXTBYTE AS UBYTE = RECEIVER[POSITION]
            IF TEXTBYTE = ASCQUOTES THEN
                IF INSTRING ANDALSO POSITION + 1 < LEN(RECEIVER) ANDALSO _
                   RECEIVER[POSITION + 1] = ASCQUOTES THEN
                    POSITION += 2
                    CONTINUE DO
                END IF
                INSTRING = NOT INSTRING
            ELSEIF NOT INSTRING THEN
                IF TEXTBYTE = ASCOPENPAREN THEN
                    PARENDEPTH += 1
                ELSEIF TEXTBYTE = ASCCLOSEPAREN THEN
                    PARENDEPTH -= 1
                    IF PARENDEPTH = 0 THEN
                        POSITION += 1
                        EXIT DO
                    END IF
                END IF
            END IF
            POSITION += 1
        LOOP
        IF PARENDEPTH <> 0 OR INSTRING THEN RETURN FALSE
    LOOP
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      NEXT RECEIVER IDENTIFIER
'--------------------------------------------------------------------------------------------------
FUNCTION NEXTRECEIVERIDENTIFIER(BYREF RECEIVER AS STRING, BYREF POSITION AS INTEGER, _
                                BYREF IDENTIFIER AS STRING) AS BOOLEAN
    DO WHILE POSITION < LEN(RECEIVER) ANDALSO _
             (RECEIVER[POSITION] = ASCTAB OR RECEIVER[POSITION] = ASCSPACE)
        POSITION += 1
    LOOP
    IF POSITION >= LEN(RECEIVER) ORELSE _
       NOT ISIDENTIFIERSTART(RECEIVER[POSITION]) THEN RETURN FALSE
    DIM STARTPOSITION AS INTEGER = POSITION
    POSITION += 1
    DO WHILE POSITION < LEN(RECEIVER) ANDALSO ISIDENTIFIERCHAR(RECEIVER[POSITION])
        POSITION += 1
    LOOP
    IDENTIFIER = MID(RECEIVER, STARTPOSITION + 1, POSITION - STARTPOSITION)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   ACTIVE PROCEDURE OWNER TYPE
'--------------------------------------------------------------------------------------------------
FUNCTION ACTIVEPROCEDUREOWNERTYPE() AS STRING
    DIM OWNERTYPE AS STRING
    FOR ROW AS INTEGER = 0 TO BUFFERROW - 1
        DIM CODETEXT AS STRING = LTRIM(DECLARATIONCODETEXT(BUFFERTEXT(ROW)))
        DIM STATEMENTSTART AS INTEGER
        DO WHILE STATEMENTSTART <= LEN(CODETEXT)
            DIM STATEMENTEND AS INTEGER = INSTR(STATEMENTSTART + 1, CODETEXT, ":")
            IF STATEMENTEND = 0 THEN STATEMENTEND = LEN(CODETEXT) + 1
            DIM STATEMENT AS STRING = _
                LTRIM(MID(CODETEXT, STATEMENTSTART + 1, _
                           STATEMENTEND - STATEMENTSTART - 1))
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
                        TOKENKEY = UCASE(TOKEN)
                        IF TOKENKEY = "SUB" OR TOKENKEY = "FUNCTION" OR _
                           TOKENKEY = "PROPERTY" OR TOKENKEY = "CONSTRUCTOR" OR _
                           TOKENKEY = "DESTRUCTOR" OR TOKENKEY = "OPERATOR" THEN OWNERTYPE = ""
                    END IF
                ELSEIF TOKENKEY = "SUB" OR TOKENKEY = "FUNCTION" OR _
                       TOKENKEY = "PROPERTY" OR TOKENKEY = "CONSTRUCTOR" OR _
                       TOKENKEY = "DESTRUCTOR" OR TOKENKEY = "OPERATOR" THEN
                    OWNERTYPE = ""
                    IF NEXTDECLARATIONTOKEN(STATEMENT, POSITION, TOKEN) THEN
                        DIM NEXTCOL AS INTEGER = POSITION
                        DO WHILE NEXTCOL < LEN(STATEMENT) ANDALSO _
                                 (STATEMENT[NEXTCOL] = ASCTAB OR _
                                  STATEMENT[NEXTCOL] = ASCSPACE)
                            NEXTCOL += 1
                        LOOP
                        IF TOKENKEY = "CONSTRUCTOR" OR TOKENKEY = "DESTRUCTOR" OR _
                           (NEXTCOL < LEN(STATEMENT) ANDALSO _
                            STATEMENT[NEXTCOL] = ASCFULLSTOP) THEN OWNERTYPE = TOKEN
                    END IF
                END IF
            END IF
            STATEMENTSTART = STATEMENTEND
        LOOP
    NEXT ROW
    RETURN OWNERTYPE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         RESOLVE RECEIVER TYPE
'--------------------------------------------------------------------------------------------------
FUNCTION RESOLVERECEIVERTYPE(BYVAL RECEIVER AS STRING, _
                             BYVAL IMPLICITTYPE AS STRING = "") AS STRING
    RECEIVER = TRIM(RECEIVER)
    IF RECEIVER = "" THEN RETURN IMPLICITTYPE
    DIM POSITION AS INTEGER
    DIM CURRENTTYPE AS STRING
    DIM IDENTIFIER AS STRING
    IF RECEIVER[0] = ASCFULLSTOP THEN
        CURRENTTYPE = IMPLICITTYPE
        POSITION = 0
    ELSE
        IF NOT NEXTRECEIVERIDENTIFIER(RECEIVER, POSITION, IDENTIFIER) THEN RETURN ""
        CURRENTTYPE = FINDVARIABLETYPE(IDENTIFIER)
        IF CURRENTTYPE = "" THEN _
            CURRENTTYPE = FINDTYPEMEMBERTYPE(ACTIVEPROCEDUREOWNERTYPE(), IDENTIFIER)
        IF CURRENTTYPE = "" OR _
           NOT SKIPRECEIVERARRAYINDEXES(RECEIVER, POSITION) THEN RETURN ""
    END IF
    DO WHILE POSITION < LEN(RECEIVER)
        DO WHILE POSITION < LEN(RECEIVER) ANDALSO _
                 (RECEIVER[POSITION] = ASCTAB OR _
                  RECEIVER[POSITION] = ASCSPACE)
            POSITION += 1
        LOOP
        IF POSITION >= LEN(RECEIVER) THEN EXIT DO
        IF RECEIVER[POSITION] <> ASCFULLSTOP THEN RETURN ""
        POSITION += 1
        IF NOT NEXTRECEIVERIDENTIFIER(RECEIVER, POSITION, IDENTIFIER) THEN RETURN ""
        CURRENTTYPE = FINDTYPEMEMBERTYPE(CURRENTTYPE, IDENTIFIER)
        IF CURRENTTYPE = "" OR _
           NOT SKIPRECEIVERARRAYINDEXES(RECEIVER, POSITION) THEN RETURN ""
    LOOP
    RETURN CURRENTTYPE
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
                    DIM RECEIVERTYPE AS STRING
                    DIM IMPLICITTYPE AS STRING
                    IF WITHDEPTH > 0 THEN IMPLICITTYPE = WITHTYPES(WITHDEPTH - 1)
                    RECEIVERTYPE = RESOLVERECEIVERTYPE(MID(STATEMENT, POSITION + 1), _
                                                       IMPLICITTYPE)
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
'                                                                MEMBER IMPLEMENTATION OWNER TYPE
'--------------------------------------------------------------------------------------------------
FUNCTION MEMBERIMPLEMENTATIONOWNERTYPE(BYREF RECEIVER AS STRING, _
                                       BYREF STATEMENTPREFIX AS STRING) AS BOOLEAN
    DIM RECEIVERPOSITION AS INTEGER                                                                ' NEW: OWNER CHECK
    DIM RECEIVERNAME AS STRING                                                                     ' NEW: OWNER CHECK
    IF NOT NEXTRECEIVERIDENTIFIER(RECEIVER, RECEIVERPOSITION, RECEIVERNAME) ORELSE _
       RECEIVERPOSITION < LEN(RECEIVER) THEN                                           RETURN FALSE' NEW: OWNER CHECK
    DIM STATEMENTKEY AS STRING = UCASE(TRIM(STATEMENTPREFIX))                                      ' NEW: OWNER CHECK
    DIM MODIFIERFOUND AS BOOLEAN = TRUE                                                            ' NEW: OWNER CHECK
    DO WHILE MODIFIERFOUND                                                                         ' NEW: OWNER CHECK
        MODIFIERFOUND = FALSE                                                                      ' NEW: OWNER CHECK
        FOR MODIFIERINDEX AS INTEGER = 0 TO 2                                                      ' NEW: OWNER CHECK
            DIM MODIFIER AS STRING = IIF(MODIFIERINDEX = 0, "PUBLIC ", _
                                     IIF(MODIFIERINDEX = 1, "PRIVATE ", "STATIC "))                ' NEW: OWNER CHECK
            IF LEFT(STATEMENTKEY, LEN(MODIFIER)) = MODIFIER THEN                                   ' NEW: OWNER CHECK
                STATEMENTKEY = LTRIM(MID(STATEMENTKEY, LEN(MODIFIER) + 1))                         ' NEW: OWNER CHECK
                MODIFIERFOUND = TRUE                                                               ' NEW: OWNER CHECK
            END IF                                                                                 ' NEW: OWNER CHECK
        NEXT MODIFIERINDEX                                                                         ' NEW: OWNER CHECK
    LOOP                                                                                           ' NEW: OWNER CHECK
    IF STATEMENTKEY <> "SUB" AND STATEMENTKEY <> "FUNCTION" AND _
       STATEMENTKEY <> "PROPERTY" THEN                                                 RETURN FALSE' NEW: OWNER CHECK
    DIM TYPEKEY AS STRING = UCASE(RECEIVERNAME)                                                    ' NEW: OWNER CHECK
    FOR INDEX AS INTEGER = 0 TO ACTIVETYPEMEMBERCOUNT - 1                                          ' NEW: OWNER CHECK
        IF UCASE(ACTIVETYPEMEMBEROWNERS(INDEX)) = TYPEKEY THEN                         RETURN TRUE ' NEW: OWNER CHECK
    NEXT INDEX                                                                                     ' NEW: OWNER CHECK
    FOR INDEX AS INTEGER = 0 TO INCLUDEDTYPEMEMBERCOUNT - 1                                        ' NEW: OWNER CHECK
        IF UCASE(INCLUDEDTYPEMEMBEROWNERS(INDEX)) = TYPEKEY THEN                       RETURN TRUE ' NEW: OWNER CHECK
    NEXT INDEX                                                                                     ' NEW: OWNER CHECK
    RETURN FALSE                                                                                   ' NEW: OWNER CHECK
END FUNCTION                                                                                       ' NEW: OWNER CHECK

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
    IF IDENTIFIERSTARTCOL <= 0 OR _
       ROWPTR[IDENTIFIERSTARTCOL - 1] <> ASCFULLSTOP THEN RETURN FALSE
    DIM RECEIVEREND AS INTEGER = IDENTIFIERSTARTCOL - 1
    DIM RECEIVERSTART AS INTEGER = RECEIVEREND
    DIM PARENDEPTH AS INTEGER
    DO WHILE RECEIVERSTART > 0
        DIM TEXTBYTE AS UBYTE = ROWPTR[RECEIVERSTART - 1]
        IF TEXTBYTE = ASCCLOSEPAREN THEN
            PARENDEPTH += 1
        ELSEIF TEXTBYTE = ASCOPENPAREN THEN
            IF PARENDEPTH = 0 THEN EXIT DO
            PARENDEPTH -= 1
        ELSEIF PARENDEPTH = 0 ANDALSO _
               NOT ISIDENTIFIERCHAR(TEXTBYTE) ANDALSO TEXTBYTE <> ASCFULLSTOP THEN
            EXIT DO
        END IF
        RECEIVERSTART -= 1
    LOOP
    IF PARENDEPTH <> 0 THEN RETURN FALSE
    DIM RECEIVER AS STRING = MID(BUFFERTEXT(BUFFERROW), RECEIVERSTART + 1, _
                                 RECEIVEREND - RECEIVERSTART)
    IF MEMBERIMPLEMENTATIONOWNERTYPE(RECEIVER, LEFT(BUFFERTEXT(BUFFERROW), RECEIVERSTART)) _
        THEN TYPENAME = RECEIVER _
        ELSE TYPENAME = RESOLVERECEIVERTYPE(RECEIVER, ACTIVEWITHCONTEXTTYPE())
    RETURN TYPENAME <> ""                                                                          ' TYPE NAME IN SUB/FUNCTION TYPE. LIST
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
DECLARE FUNCTION MATCHINGCLOSINGSTATEMENT(BYREF ROWTEXT AS STRING, BYVAL CURSORCOL AS INTEGER) AS STRING ' NEEDED TO CONTINUE WITH THE CLOSER AFTER THEN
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
            IF UCASE(SELECTEDITEMNAME) = "THEN" ANDALSO NOT BUFFERREADONLY ANDALSO _
               MATCHINGCLOSINGSTATEMENT(BUFFERTEXT(BUFFERROW), BUFFERCOL) = "IF" THEN _
                HANDLEEDITKEYS(CHR(ASCENTER), TRUE, FALSE)                                          ' ACCEPTING THEN CONTINUES DIRECTLY WITH THE CLOSER PREVIEW
            EXIT SUB
        END IF
        IF FOLLOWUPKEY = "REFILTER" THEN
            IF LEN(INPUTTEXT) = LEN(PREFIX) + 1 ANDALSO _
               LEFT(INPUTTEXT, LEN(PREFIX)) = PREFIX THEN
                HANDLEEDITKEYS(RIGHT(INPUTTEXT, 1), TRUE, FALSE)
            ELSEIF LEN(INPUTTEXT) + 1 = LEN(PREFIX) ANDALSO _
                   LEFT(PREFIX, LEN(INPUTTEXT)) = INPUTTEXT THEN
                HANDLEEDITKEYS(CHR(ASCBACKSPACE), TRUE, FALSE)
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
        ELSEIF LEN(FOLLOWUPKEY) = 1 ANDALSO ASC(FOLLOWUPKEY) >= ASCSPACE THEN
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
    IF TABISSPACE AND CHARACTER = CHR(ASCTAB) THEN RETURN CHARACTERSPACE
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
    BLOCKSELECTIONPRIMED = FALSE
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
'                                                     SYNCHRONIZE SHIFT+ALT SELECTION GEOMETRY
'--------------------------------------------------------------------------------------------------
SUB SYNCHRONIZEMODIFIERSELECTIONMODE()                                                              ' TOGGLING LIN/BLK WITH ALT DURING SHIFT SELECTION
    DIM SHIFTDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCLSHIFT)) OR CBOOL(MULTIKEY(SCRSHIFT))
    DIM ALTDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCALT))
    DIM ALTALLOWED AS BOOLEAN = KEYCANTRIGGER(SCALT, NOT ALTDOWN, FALSE)
    IF BUFFERREADONLY THEN EXIT SUB
    IF NOT SHIFTDOWN THEN
        IF BLOCKSELECTIONPRIMED THEN
            BUFFERROW = SELANCHORROW
            BUFFERCOL = SELANCHORCOL
            TARGETCOL = BUFFERCOL
            CLEARSELECTION()
            SELECTMODE = "LIN"
            REDRAWALL()
        END IF
        EXIT SUB
    END IF
    IF NOT ALTALLOWED THEN EXIT SUB
    IF SELECTMODE = "BLK" THEN
        IF BLOCKSELECTIONPRIMED THEN
            BUFFERROW = SELANCHORROW
            BUFFERCOL = SELANCHORCOL
            TARGETCOL = BUFFERCOL
            CLEARSELECTION()
            SELECTMODE = "LIN"
            REDRAWALL()
            EXIT SUB
        END IF
        IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN _
            BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
        IF SELANCHORCOL > LEN(BUFFERTEXT(SELANCHORROW)) THEN _
            SELANCHORCOL = LEN(BUFFERTEXT(SELANCHORROW))
        TARGETCOL = BUFFERCOL
        IF BUFFERLEFT > BUFFERCOL THEN BUFFERLEFT = BUFFERCOL
        SELECTMODE = "LIN"
    ELSE
        SELECTMODE = "BLK"
        IF NOT SELECTING THEN
            STARTSELECTION()
            IF NOT SELECTING THEN EXIT SUB
            BUFFERCOL += 1
            TARGETCOL = BUFFERCOL
            BLOCKSELECTIONPRIMED = TRUE
        ELSEIF BUFFERCOL = SELANCHORCOL THEN
            BUFFERCOL += 1
            TARGETCOL = BUFFERCOL
        END IF
    END IF
    UPDATESELECTION()
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  FINISH CURSOR SELECTION MOVE
'--------------------------------------------------------------------------------------------------
SUB FINISHCURSORSELECTIONMOVE()
    IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN
        BLOCKSELECTIONPRIMED = FALSE
        UPDATESELECTION()
    ELSEIF SELECTING AND NOT MOUSEDRAGGING THEN
        CLEARSELECTION()
        SELECTMODE = "LIN"
    END IF
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                        PRESERVE HORIZONTAL BLOCK SELECTION WIDTH
'--------------------------------------------------------------------------------------------------
SUB PRESERVEHORIZONTALBLOCKSELECTIONWIDTH(BYVAL DIRECTION AS INTEGER)                               ' PREVENTING HORIZONTAL BLK SELECTION COLLAPSE
    IF NOT CBOOL(MULTIKEY(SCLSHIFT)) ANDALSO NOT CBOOL(MULTIKEY(SCRSHIFT)) THEN EXIT SUB
    IF SELECTMODE <> "BLK" OR NOT SELECTING OR BUFFERCOL <> SELANCHORCOL THEN EXIT SUB
    IF DIRECTION < 0 ANDALSO SELANCHORCOL > 0 THEN
        BUFFERCOL = SELANCHORCOL - 1
    ELSE
        BUFFERCOL = SELANCHORCOL + 1
    END IF
    TARGETCOL = BUFFERCOL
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
        DIM BLOCKWIDTH AS INTEGER = SELECTRIGHT - SELECTLEFT
        FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM      ' GO THROUGH THE SELECTED ROWS
            DIM BLOCKROW AS STRING = MID(BUFFERTEXT(ROW), _                                         ' ACCUMULATE THE SELECTED COLUMNS
                                            SELECTLEFT + 1, BLOCKWIDTH)
            IF LEN(BLOCKROW) < BLOCKWIDTH THEN _
                BLOCKROW &= SPACE(BLOCKWIDTH - LEN(BLOCKROW))
            RESULT &= BLOCKROW
            IF ROW < SELECTBOTTOM THEN _                    ' PLUS LINEBREAKS EXCEPT THE LAST ROW
                RESULT &= CHR(ASCENTER) & CHR(ASCLINEFEED)
        NEXT ROW
    ELSE                                                    ' IN LINE SELECTION MODE (NO MULTI YET)
        IF SELECTTOP = SELECTBOTTOM THEN                    ' IF IT'S A SINGLE LINE ONLY
            RESULT = MID(BUFFERTEXT(SELECTTOP), _           ' JUST GET THE SELECTED COLUMNS
                         SELECTLEFT + 1, _
                         SELECTRIGHT - SELECTLEFT)
        ELSE                                                ' IF IT'S A MULTILINE SELECTION
            RESULT = MID(BUFFERTEXT(SELECTTOP), _           ' GET HEAD UNTIL FIRST LINEBREAK
                         SELECTLEFT + 1) & CHR(ASCENTER) & CHR(ASCLINEFEED)
            FOR ROW AS INTEGER = SELECTTOP + 1 TO SELECTBOTTOM - 1
                RESULT &= BUFFERTEXT(ROW) & CHR(ASCENTER) & CHR(ASCLINEFEED) ' ACCUMULATE FULL MIDDLE LINES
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
    EDITHISTORYDIRTY = TRUE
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
    EDITHISTORYDIRTY = TRUE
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
        IF ROW > 0 THEN RESULT &= CHR(ASCLINEFEED)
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
            DIM SEPARATORPOS AS INTEGER = INSTR(TEXTPOS, INSERTLINES, CHR(ASCLINEFEED))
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
       FIRSTOFFSET = EDITAFTERLINECOUNT THEN
        DIM SELECTIONONLYCUT AS BOOLEAN
        IF KIND = "CUT" THEN
            IF EDITBEFORESELECTING THEN
                IF NOT SELECTING THEN SELECTIONONLYCUT = TRUE
            END IF
        END IF
        IF NOT SELECTIONONLYCUT THEN RETURN FALSE
    END IF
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
        IF NOT INCLUDECHANGED THEN
            SYNTAXROWREFRESHPENDING = TRUE                                                         ' TYPING ONLY REFRESHES THE EDITED ROW
            SYNTAXROWREFRESHROW = BEFORECURSORROW
            IF BRACKETCHANGED ORELSE ROWDECLARESTYPE(PREVIOUSROWTEXT) ORELSE _
               ROWDECLARESTYPE(CURRENTROWTEXT) THEN SYNTAXREBUILDOWEDROW = BEFORECURSORROW         ' STRUCTURAL CHANGE: REBUILD ALL WHEN LEAVING THE ROW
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
    IF NOT INCLUDECHANGED THEN                                                                     ' ONE-ROW BACKSPACE/DELETE: REFRESH THE ROW ONLY
        IF ROWDECLARESTYPE(PREVIOUSROWTEXT) ORELSE ROWDECLARESTYPE(CURRENTROWTEXT) THEN
            DEFERSYNTAXCACHEREBUILD(ROW)                                                           ' STRUCTURAL CHANGE: REBUILD ALL WHEN LEAVING THE ROW
        ELSE
            REQUESTSYNTAXROWREFRESH(ROW)                                                           ' PLAIN CHANGE: ONLY THIS ROW IS REFRESHED
        END IF
    END IF
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          LEADING INDENT WIDTH
'--------------------------------------------------------------------------------------------------
FUNCTION LEADINGINDENTWIDTH(BYREF ROWTEXT AS STRING) AS INTEGER
    DIM INDENTWIDTH AS INTEGER
    FOR TEXTINDEX AS INTEGER = 0 TO LEN(ROWTEXT) - 1
        IF ROWTEXT[TEXTINDEX] = ASCSPACE THEN
            INDENTWIDTH += 1
        ELSEIF ROWTEXT[TEXTINDEX] = ASCTAB THEN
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
    DIM SOURCECODETEXT AS STRING = TRIM(LEFT(ROWTEXT, CURSORCOL))                                   ' DEFERRING COMPLETE CLOSER OWNERS TO ENTER
    DIM CODETEXT AS STRING = TRIM(DECLARATIONCODETEXT(SOURCECODETEXT))
    IF CODETEXT = "" OR LEFT(CODETEXT, 1) = "#" OR RIGHT(CODETEXT, 1) = "_" THEN RETURN ""
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN ""
    DIM TOKENKEY AS STRING = UCASE(TOKEN)
    DO WHILE TOKENKEY = "PUBLIC" OR TOKENKEY = "PRIVATE" OR TOKENKEY = "STATIC"
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN ""
        TOKENKEY = UCASE(TOKEN)
    LOOP
    IF TOKENKEY = "ELSE" OR TOKENKEY = "CASE" THEN RETURN ""                                        ' KEEPING BRANCH ROWS FROM OWNING CLOSERS
    IF TOKENKEY = "IF" OR TOKENKEY = "ELSEIF" THEN                                                  ' ELSEIF THEN TRIGGERS LIKE IF THEN
        DIM LASTTOKENKEY AS STRING = TOKENKEY
        DO WHILE NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN)
            LASTTOKENKEY = UCASE(TOKEN)
        LOOP
        IF LASTTOKENKEY = "THEN" ANDALSO RIGHT(UCASE(CODETEXT), 4) = "THEN" THEN RETURN "IF"
        RETURN ""
    END IF
    IF TOKENKEY = "FOR" THEN
        DIM ITERATOR AS STRING
        IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, ITERATOR) THEN RETURN ""
        IF NOT ISIDENTIFIERSTART(ITERATOR[0]) THEN RETURN ""
        IF INSTR(POSITION + 1, CODETEXT, "=") = 0 THEN RETURN ""
        DIM HASTO AS BOOLEAN
        DIM EXTRATOKEN AS STRING
        DO WHILE NEXTDECLARATIONTOKEN(CODETEXT, POSITION, EXTRATOKEN)
            IF UCASE(EXTRATOKEN) = "TO" THEN HASTO = TRUE
        LOOP
        IF NOT HASTO THEN RETURN ""
        RETURN "NEXT " & ITERATOR
    END IF
    DIM REMAINDER AS STRING = TRIM(MID(CODETEXT, POSITION + 1))
    DIM SOURCEREMAINDER AS STRING = TRIM(MID(SOURCECODETEXT, POSITION + 1))
    SELECT CASE TOKENKEY
        CASE "WITH"
            IF REMAINDER <> "" OR LEFT(SOURCEREMAINDER, 1) = CHR(ASCQUOTES) THEN RETURN "END WITH"
        CASE "TYPE"
            IF REMAINDER <> "" ANDALSO LEFT(REMAINDER, 1) <> "<" THEN RETURN "END TYPE"
        CASE "UNION"
            IF REMAINDER <> "" THEN RETURN "END UNION"
        CASE "ENUM"
            IF REMAINDER <> "" THEN RETURN "END ENUM"
        CASE "DO"
            IF REMAINDER = "" THEN RETURN "LOOP"
            DIM DOCONDITIONPOSITION AS INTEGER
            DIM DOCONDITIONTOKEN AS STRING
            IF NEXTDECLARATIONTOKEN(REMAINDER, DOCONDITIONPOSITION, DOCONDITIONTOKEN) THEN
                DIM DOCONDITIONKEY AS STRING = UCASE(DOCONDITIONTOKEN)
                IF (DOCONDITIONKEY = "WHILE" OR DOCONDITIONKEY = "UNTIL") ANDALSO _
                   (TRIM(MID(REMAINDER, DOCONDITIONPOSITION + 1)) <> "" OR _
                    INSTR(SOURCEREMAINDER, CHR(ASCQUOTES)) > 0) THEN RETURN "LOOP"
            END IF
        CASE "WHILE"
            IF REMAINDER <> "" OR LEFT(SOURCEREMAINDER, 1) = CHR(ASCQUOTES) THEN RETURN "WEND"
        CASE "SELECT"
            DIM SELECTPOSITION AS INTEGER
            DIM SELECTTOKEN AS STRING
            IF NEXTDECLARATIONTOKEN(REMAINDER, SELECTPOSITION, SELECTTOKEN) THEN
                IF UCASE(SELECTTOKEN) = "CASE" ANDALSO _
                   (TRIM(MID(REMAINDER, SELECTPOSITION + 1)) <> "" OR _
                    INSTR(SOURCEREMAINDER, CHR(ASCQUOTES)) > 0) THEN RETURN "END SELECT"
            END IF
        CASE "SUB"
            IF REMAINDER <> "" THEN RETURN "END SUB"
        CASE "FUNCTION"
            IF REMAINDER <> "" THEN RETURN "END FUNCTION"
        CASE "PROPERTY"
            IF REMAINDER <> "" THEN RETURN "END PROPERTY"
        CASE "CONSTRUCTOR"
            IF REMAINDER <> "" THEN RETURN "END CONSTRUCTOR"
        CASE "DESTRUCTOR"
            IF REMAINDER <> "" THEN RETURN "END DESTRUCTOR"
        CASE "OPERATOR"
            IF REMAINDER <> "" THEN RETURN "END OPERATOR"
        CASE "SCOPE"
            IF REMAINDER = "" THEN RETURN "END SCOPE"
        CASE "NAMESPACE"
            IF REMAINDER <> "" THEN RETURN "END NAMESPACE"
        CASE "EXTERN"
            IF LEFT(SOURCEREMAINDER, 1) = CHR(ASCQUOTES) THEN RETURN "END EXTERN"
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
    IF TOKENKEY = "IF" OR TOKENKEY = "ELSEIF" THEN
        IF RIGHT(CODETEXT, 1) = "_" THEN RETURN TRUE
        DIM LASTTOKENKEY AS STRING = TOKENKEY
        DO WHILE NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN)
            LASTTOKENKEY = UCASE(TOKEN)
        LOOP
        RETURN LASTTOKENKEY = "THEN"
    END IF
    IF TOKENKEY = "ELSE" THEN RETURN TRIM(MID(CODETEXT, POSITION + 1)) = ""
    IF TOKENKEY = "CASE" THEN
        RETURN TRIM(MID(CODETEXT, POSITION + 1)) <> ""
    END IF
    RETURN MATCHINGCLOSINGSTATEMENT(ROWTEXT, LEN(ROWTEXT)) <> ""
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
'                                                               ROW IS STRUCTURAL BLOCK BOUNDARY
'--------------------------------------------------------------------------------------------------
FUNCTION ROWISSTRUCTURALBLOCKBOUNDARY(BYREF ROWTEXT AS STRING) AS BOOLEAN
    DIM CODETEXT AS STRING = TRIM(DECLARATIONCODETEXT(ROWTEXT))
    DIM POSITION AS INTEGER
    DIM TOKEN AS STRING
    IF NOT NEXTDECLARATIONTOKEN(CODETEXT, POSITION, TOKEN) THEN RETURN FALSE
    SELECT CASE UCASE(TOKEN)
        CASE "END", "ENDIF", "NEXT", "LOOP", "WEND", "ELSE", "ELSEIF", "CASE"
            RETURN TRUE
    END SELECT
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                         FIND POTENTIAL CLOSING STATEMENT ROWS
'--------------------------------------------------------------------------------------------------
SUB FINDCLOSINGSTATEMENTROWS(BYVAL OPENINGROW AS INTEGER, BYREF BOUNDARYROW AS INTEGER, _
                             BYREF INSERTROW AS INTEGER)
    DIM OPENINGINDENT AS INTEGER = LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW))
    BOUNDARYROW = UBOUND(BUFFERTEXT) + 1
    FOR ROW AS INTEGER = OPENINGROW + 1 TO UBOUND(BUFFERTEXT)
        IF TRIM(BUFFERTEXT(ROW)) = "" THEN CONTINUE FOR
        IF LEADINGINDENTWIDTH(BUFFERTEXT(ROW)) <= OPENINGINDENT THEN
            BOUNDARYROW = ROW
            EXIT FOR
        END IF
    NEXT ROW
    INSERTROW = BOUNDARYROW
    DO WHILE INSERTROW > OPENINGROW + 1
        IF TRIM(BUFFERTEXT(INSERTROW - 1)) <> "" THEN EXIT DO
        INSERTROW -= 1
    LOOP
END SUB

'--------------------------------------------------------------------------------------------------
'                                                        MAXIMUM CLOSING STATEMENT INSERTION ROW
'--------------------------------------------------------------------------------------------------
FUNCTION MAXIMUMCLOSINGSTATEMENTINSERTROW(BYVAL OPENINGROW AS INTEGER) AS INTEGER
    DIM OPENINGINDENT AS INTEGER = LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW))
    FOR ROW AS INTEGER = OPENINGROW + 1 TO UBOUND(BUFFERTEXT)
        IF TRIM(BUFFERTEXT(ROW)) = "" THEN CONTINUE FOR
        IF LEADINGINDENTWIDTH(BUFFERTEXT(ROW)) < OPENINGINDENT THEN RETURN ROW
    NEXT ROW
    RETURN UBOUND(BUFFERTEXT) + 1
END FUNCTION

DECLARE SUB INDENTENCLOSEDSAMEINDENTROWS(BYVAL OPENINGROW AS INTEGER, _
                                         BYVAL INSERTROW AS INTEGER, _
                                         BYVAL FIRSTROW AS INTEGER = -1, _
                                         BYVAL KEEPELSEIFBLOCK AS BOOLEAN = FALSE)                  ' FIRSTROW LIMITS ROWS, KEEPELSEIFBLOCK LEAVES THE FIRST ELSEIF AND ITS FOLLOWERS

'--------------------------------------------------------------------------------------------------
'                                                                     MERGE BODY ROW WITH BLANK
'--------------------------------------------------------------------------------------------------
FUNCTION MERGEBODYROWWITHBLANK(BYVAL OPENINGROW AS INTEGER, BYREF EDITBEGUN AS BOOLEAN, _
                               BYREF CLOSERROW AS INTEGER) AS BOOLEAN                               ' REUSING A CORRECTLY INDENTED BLANK ROW BELOW ENTER'S BODY ROW
    IF OPENINGROW + 2 > UBOUND(BUFFERTEXT) OR CLOSERROW <= OPENINGROW + 2 THEN RETURN FALSE
    IF TRIM(BUFFERTEXT(OPENINGROW + 1)) <> "" OR TRIM(BUFFERTEXT(OPENINGROW + 2)) <> "" THEN RETURN FALSE
    IF LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW + 1)) <> _
       LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW + 2)) THEN RETURN FALSE
    IF NOT EDITBEGUN THEN
        BEGINBUFFEREDIT(OPENINGROW + 1, 2, 2)                                                       ' NOTHING MOVED YET, ONLY THE MERGE CHANGES ROWS
        EDITBEGUN = TRUE
    END IF
    EDITAFTERLINECOUNT -= 1                                                                         ' ONE ROW LESS THAN PLANNED
    FOR ROW AS INTEGER = OPENINGROW + 1 TO UBOUND(BUFFERTEXT) - 1
        BUFFERTEXT(ROW) = BUFFERTEXT(ROW + 1)
    NEXT ROW
    REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) - 1)
    CLOSERROW -= 1
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                           EXISTING CLOSER ROW
'--------------------------------------------------------------------------------------------------
FUNCTION EXISTINGCLOSERROW(BYVAL OPENINGROW AS INTEGER, BYREF CLOSINGSTATEMENT AS STRING) AS INTEGER
    IF CLOSINGSTATEMENT = "ELSEIF" THEN RETURN -1
    DIM BOUNDARYROW AS INTEGER
    DIM INSERTROW AS INTEGER
    FINDCLOSINGSTATEMENTROWS(OPENINGROW, BOUNDARYROW, INSERTROW)
    IF BOUNDARYROW > UBOUND(BUFFERTEXT) THEN RETURN -1
    IF LEADINGINDENTWIDTH(BUFFERTEXT(BOUNDARYROW)) <> _
       LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW)) THEN RETURN -1
    IF ROWISMATCHINGCLOSER(BUFFERTEXT(BOUNDARYROW), CLOSINGSTATEMENT) THEN RETURN BOUNDARYROW
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                             INSERT MATCHING CLOSING STATEMENT
'--------------------------------------------------------------------------------------------------
FUNCTION INSERTMATCHINGCLOSINGSTATEMENT(BYREF CLOSINGSTATEMENT AS STRING, _
                                        BYVAL OPENINGROW AS INTEGER, _
                                        BYVAL MINIMUMINSERTROW AS INTEGER = -1, _
                                        BYVAL REQUESTEDINSERTROW AS INTEGER = -1, _
                                        BYVAL PREVIEWONLY AS BOOLEAN = FALSE, _
                                        BYVAL APPLIEDROW AS INTEGER PTR = 0, _
                                        BYVAL KEEPELSEIFBLOCK AS BOOLEAN = FALSE) AS BOOLEAN        ' ADDING LIVE PREVIEW MODE, APPLIED ROW OUTPUT AND ELSEIF INDENT TOGGLE
    IF CLOSINGSTATEMENT = "" OR OPENINGROW < 0 OR OPENINGROW > UBOUND(BUFFERTEXT) THEN _
        RETURN FALSE
    DIM INDENTTEXT AS STRING = LEFT(BUFFERTEXT(OPENINGROW), _
                                    LEN(BUFFERTEXT(OPENINGROW)) - _
                                    LEN(LTRIM(BUFFERTEXT(OPENINGROW))))
    DIM BOUNDARYROW AS INTEGER
    DIM INSERTROW AS INTEGER
    FINDCLOSINGSTATEMENTROWS(OPENINGROW, BOUNDARYROW, INSERTROW)
    IF INSERTROW < MINIMUMINSERTROW THEN INSERTROW = MINIMUMINSERTROW
    IF REQUESTEDINSERTROW >= 0 THEN INSERTROW = REQUESTEDINSERTROW
    DIM EXISTINGROW AS INTEGER = EXISTINGCLOSERROW(OPENINGROW, CLOSINGSTATEMENT)                    ' AN EXISTING CLOSER IS MOVED INSTEAD OF INSERTED
    IF EXISTINGROW >= 0 ANDALSO REQUESTEDINSERTROW < 0 THEN INSERTROW = EXISTINGROW
    IF INSERTROW < OPENINGROW + 2 THEN INSERTROW = OPENINGROW + 2                                   ' ENTER'S BODY ROW STAYS ABOVE THE CLOSER
    DIM REPLACEFOLLOWINGIF AS BOOLEAN                                                               ' REUSING A FOLLOWING SAME-INDENT IF AS ELSEIF
    IF CLOSINGSTATEMENT = "ELSEIF" ANDALSO BOUNDARYROW <= UBOUND(BUFFERTEXT) ANDALSO _
       INSERTROW = BOUNDARYROW THEN                                                                 ' ONLY REUSING THE IF WHEN THE CLOSER SITS ON IT
        IF LEADINGINDENTWIDTH(BUFFERTEXT(BOUNDARYROW)) = _
           LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW)) ANDALSO _
           MATCHINGCLOSINGSTATEMENT(BUFFERTEXT(BOUNDARYROW), _
                                    LEN(BUFFERTEXT(BOUNDARYROW))) = "IF" THEN
            REPLACEFOLLOWINGIF = TRUE
            INSERTROW = BOUNDARYROW
        END IF
    END IF
    IF INSERTROW <= UBOUND(BUFFERTEXT) ANDALSO NOT REPLACEFOLLOWINGIF ANDALSO EXISTINGROW < 0 THEN
        IF LEADINGINDENTWIDTH(BUFFERTEXT(INSERTROW)) = _
           LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW)) THEN
            IF ROWISMATCHINGCLOSER(BUFFERTEXT(INSERTROW), _
                                   CLOSINGSTATEMENT) THEN RETURN FALSE
        END IF
    END IF
    IF APPLIEDROW <> 0 THEN *APPLIEDROW = INSERTROW ' REPORTING THE ROW THE CLOSER LANDS ON
    DIM SAVEDROW AS INTEGER = BUFFERROW
    DIM SAVEDCOL AS INTEGER = BUFFERCOL
    DIM SAVEDTARGETCOL AS INTEGER = TARGETCOL
    DIM SAVEDTOP AS INTEGER = BUFFERTOP
    DIM SAVEDLEFT AS INTEGER = BUFFERLEFT
    IF EXISTINGROW >= 0 THEN
        IF INSERTROW > UBOUND(BUFFERTEXT) THEN INSERTROW = UBOUND(BUFFERTEXT)
        DIM EDITBEGUN AS BOOLEAN
        IF INSERTROW <> EXISTINGROW THEN
            ' KEEPING THE EXISTING CLOSER ROW AS IT IS
            DIM CLOSERTEXT AS STRING = BUFFERTEXT(EXISTINGROW)
            DIM LASTMOVEDROW AS INTEGER = IIF(INSERTROW > EXISTINGROW, INSERTROW, EXISTINGROW)
            DIM MOVEDROWCOUNT AS INTEGER = LASTMOVEDROW - OPENINGROW
            ' GROUPING MOVE AND INDENTATION INTO ONE UNDO
            BEGINBUFFEREDIT(OPENINGROW + 1, MOVEDROWCOUNT, MOVEDROWCOUNT)
            EDITBEGUN = TRUE
            IF INSERTROW < EXISTINGROW THEN
                FOR ROW AS INTEGER = EXISTINGROW TO INSERTROW + 1 STEP -1
                    BUFFERTEXT(ROW) = BUFFERTEXT(ROW - 1)
                NEXT ROW
                DIM OPENINGINDENT AS INTEGER = LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW))
                ' DEDENTING ROWS NOW OUTSIDE THE BLOCK
                FOR ROW AS INTEGER = INSERTROW + 1 TO EXISTINGROW
                    DIM ROWINDENT AS INTEGER = LEN(BUFFERTEXT(ROW)) - LEN(LTRIM(BUFFERTEXT(ROW)))
                    DIM REMOVECOUNT AS INTEGER = ROWINDENT
                    IF REMOVECOUNT > TABSPACES THEN REMOVECOUNT = TABSPACES
                    IF ROWINDENT - REMOVECOUNT < OPENINGINDENT THEN REMOVECOUNT = ROWINDENT - OPENINGINDENT
                    IF REMOVECOUNT > 0 THEN BUFFERTEXT(ROW) = MID(BUFFERTEXT(ROW), REMOVECOUNT + 1)
                NEXT ROW
            ELSE
                FOR ROW AS INTEGER = EXISTINGROW TO INSERTROW - 1
                    BUFFERTEXT(ROW) = BUFFERTEXT(ROW + 1)
                NEXT ROW
                INDENTENCLOSEDSAMEINDENTROWS(OPENINGROW, INSERTROW, EXISTINGROW) ' INDENTING ROWS NOW INSIDE THE BLOCK
            END IF
            BUFFERTEXT(INSERTROW) = CLOSERTEXT
        END IF
        IF MERGEBODYROWWITHBLANK(OPENINGROW, EDITBEGUN, INSERTROW) THEN
            IF APPLIEDROW <> 0 THEN *APPLIEDROW = INSERTROW ' NO SECOND BLANK ROW, CURSOR GOES INTO THE EXISTING ONE
        END IF
        IF PREVIEWONLY THEN
            BUFFERROW = INSERTROW           ' CURRENT LINE CARRIES THE CLOSER WHILE PREVIEWING
            BUFFERCOL = LEN(BUFFERTEXT(INSERTROW))
            TARGETCOL = BUFFERCOL
        ELSE
            BUFFERROW = SAVEDROW
            BUFFERCOL = SAVEDCOL
            TARGETCOL = SAVEDTARGETCOL
        END IF
        BUFFERTOP = SAVEDTOP
        BUFFERLEFT = SAVEDLEFT
        IF EDITBEGUN ANDALSO NOT PREVIEWONLY THEN COMMITBUFFEREDIT("CLOSESTATEMENT")
        RETURN TRUE
    END IF
    DIM EDITSTARTROW AS INTEGER = OPENINGROW + 1
    DIM EDITBEFORECOUNT AS INTEGER = INSERTROW - EDITSTARTROW + 1
    DIM AVAILABLEEDITROWS AS INTEGER = UBOUND(BUFFERTEXT) - EDITSTARTROW + 1
    IF EDITBEFORECOUNT > AVAILABLEEDITROWS THEN EDITBEFORECOUNT = AVAILABLEEDITROWS
    IF EDITBEFORECOUNT < 1 THEN EDITBEFORECOUNT = 1
    DIM EDITAFTERCOUNT AS INTEGER = EDITBEFORECOUNT
    IF NOT REPLACEFOLLOWINGIF THEN EDITAFTERCOUNT += 1
    ' GROUPING INDENTATION AND CLOSER INTO ONE UNDO
    BEGINBUFFEREDIT(EDITSTARTROW, EDITBEFORECOUNT, EDITAFTERCOUNT)
    INDENTENCLOSEDSAMEINDENTROWS(OPENINGROW, INSERTROW, -1, KEEPELSEIFBLOCK ANDALSO CLOSINGSTATEMENT = "ELSEIF")
    IF REPLACEFOLLOWINGIF THEN
        DIM IFSTART AS INTEGER = LEN(BUFFERTEXT(INSERTROW)) - LEN(LTRIM(BUFFERTEXT(INSERTROW)))
        BUFFERTEXT(INSERTROW) = LEFT(BUFFERTEXT(INSERTROW), IFSTART) & "ELSEIF" & _
                                MID(BUFFERTEXT(INSERTROW), IFSTART + 3)
    ELSE
        REDIM PRESERVE BUFFERTEXT(UBOUND(BUFFERTEXT) + 1)
        FOR ROW AS INTEGER = UBOUND(BUFFERTEXT) TO INSERTROW + 1 STEP -1
            BUFFERTEXT(ROW) = BUFFERTEXT(ROW - 1)
        NEXT ROW
        ' ENTER'S BODY ROW STAYS DIRECTLY BELOW THE OPENER
        BUFFERTEXT(INSERTROW) = INDENTTEXT & CLOSINGSTATEMENT
    END IF
    DIM INSERTEDITBEGUN AS BOOLEAN = TRUE
    IF MERGEBODYROWWITHBLANK(OPENINGROW, INSERTEDITBEGUN, INSERTROW) THEN
        ' NO SECOND BLANK ROW, CURSOR GOES INTO THE EXISTING ONE
        IF APPLIEDROW <> 0 THEN *APPLIEDROW = INSERTROW
    END IF
    IF PREVIEWONLY THEN
        BUFFERROW = INSERTROW               ' CURRENT LINE CARRIES THE CLOSER WHILE PREVIEWING
        BUFFERCOL = LEN(BUFFERTEXT(INSERTROW))
        TARGETCOL = BUFFERCOL
    ELSE
        BUFFERROW = SAVEDROW
        BUFFERCOL = SAVEDCOL
        TARGETCOL = SAVEDTARGETCOL
    END IF
    BUFFERTOP = SAVEDTOP
    BUFFERLEFT = SAVEDLEFT
    ' SKIPPING UNDO RECORD WHILE PREVIEWING
    IF NOT PREVIEWONLY THEN COMMITBUFFEREDIT("CLOSESTATEMENT")
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                              INDENT ENCLOSED SAME-INDENT ROWS
'--------------------------------------------------------------------------------------------------
SUB INDENTENCLOSEDSAMEINDENTROWS(BYVAL OPENINGROW AS INTEGER, BYVAL INSERTROW AS INTEGER, _
                                 BYVAL FIRSTROW AS INTEGER = -1, _
                                 BYVAL KEEPELSEIFBLOCK AS BOOLEAN = FALSE)
    IF FIRSTROW < 0 THEN FIRSTROW = OPENINGROW + 2          ' SKIPPING ENTER'S BODY ROW BY DEFAULT
    DIM LASTROW AS INTEGER = INSERTROW - 1
    IF LASTROW > UBOUND(BUFFERTEXT) THEN LASTROW = UBOUND(BUFFERTEXT)
    IF LASTROW < FIRSTROW THEN EXIT SUB
    DIM OPENINGINDENT AS INTEGER = LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW))
    DIM SHIFTWIDTH AS INTEGER                  ' KEEPING RELATIVE INDENTATION OF THE ENCLOSED BLOCK
    FOR ROW AS INTEGER = FIRSTROW TO LASTROW
        IF TRIM(BUFFERTEXT(ROW)) <> "" ANDALSO _
           LEADINGINDENTWIDTH(BUFFERTEXT(ROW)) <= OPENINGINDENT THEN
            SHIFTWIDTH = TABSPACES
            EXIT FOR
        END IF
    NEXT ROW
    DIM SHIFTLASTROW AS INTEGER = LASTROW      ' ROWS FROM THE FIRST SAME-INDENT ELSEIF ON STAY PUT
    IF KEEPELSEIFBLOCK THEN                     ' LOOKING FOR THE FIRST ELSEIF OF THE ENCLOSED ROWS
        FOR ROW AS INTEGER = FIRSTROW TO LASTROW
            IF LEADINGINDENTWIDTH(BUFFERTEXT(ROW)) = OPENINGINDENT ANDALSO _
               UCASE(LEFT(LTRIM(BUFFERTEXT(ROW)), 7)) = "ELSEIF " THEN
                SHIFTLASTROW = ROW - 1                    ' LEAVING THAT ROW AND ALL FOLLOWING ROWS
                EXIT FOR
            END IF
        NEXT ROW
    END IF
    DIM PREVIOUSINDENT AS INTEGER = -1
    FOR ROW AS INTEGER = FIRSTROW TO SHIFTLASTROW
        IF TRIM(BUFFERTEXT(ROW)) <> "" THEN
            PREVIOUSINDENT = LEADINGINDENTWIDTH(BUFFERTEXT(ROW))
            ' SHIFTING WHOLE BLOCK INSTEAD OF SAME-INDENT ROWS
            IF SHIFTWIDTH > 0 THEN BUFFERTEXT(ROW) = SPACE(SHIFTWIDTH) & BUFFERTEXT(ROW)
        ELSE
            DIM NEXTINDENT AS INTEGER = -1
            FOR LOOKROW AS INTEGER = ROW + 1 TO SHIFTLASTROW
                IF TRIM(BUFFERTEXT(LOOKROW)) <> "" THEN
                    NEXTINDENT = LEADINGINDENTWIDTH(BUFFERTEXT(LOOKROW))
                    EXIT FOR
                END IF
            NEXT LOOKROW
            DIM BLANKINDENT AS INTEGER = LEADINGINDENTWIDTH(BUFFERTEXT(ROW))
            ' FALLING BACK TO THE BODY INDENT
            DIM TARGETBLANKINDENT AS INTEGER = OPENINGINDENT + TABSPACES
            IF NEXTINDENT >= 0 THEN
                TARGETBLANKINDENT = NEXTINDENT + SHIFTWIDTH
            ELSEIF PREVIOUSINDENT >= 0 THEN
                TARGETBLANKINDENT = PREVIOUSINDENT + SHIFTWIDTH
            END IF
            IF BLANKINDENT = NEXTINDENT ORELSE BLANKINDENT = PREVIOUSINDENT THEN _
                TARGETBLANKINDENT = BLANKINDENT + SHIFTWIDTH   ' KEEPING ALREADY CORRECT BLANK ROWS
            BUFFERTEXT(ROW) = SPACE(TARGETBLANKINDENT)         ' FIXING WRONGLY INDENTED BLANK ROWS
        END IF
    NEXT ROW
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    CLOSER PREVIEW BUFFER STATE
'--------------------------------------------------------------------------------------------------
TYPE CLOSERPREVIEWTYPE                                                                              ' HOLDING THE STATE BEFORE THE PREVIEW
    TEXTROWS(ANY) AS STRING
    CURSORROW     AS INTEGER
    CURSORCOL     AS INTEGER
    TARGETCOLUMN  AS INTEGER
    VIEWTOP       AS INTEGER
    VIEWLEFT      AS INTEGER
END TYPE

SUB CAPTURECLOSERPREVIEW(BYREF STATE AS CLOSERPREVIEWTYPE)                                          ' STORING BUFFER AND VIEW FOR RESTORING
    REDIM STATE.TEXTROWS(UBOUND(BUFFERTEXT))
    FOR ROW AS INTEGER = 0 TO UBOUND(BUFFERTEXT)
        STATE.TEXTROWS(ROW) = BUFFERTEXT(ROW)
    NEXT ROW
    STATE.CURSORROW = BUFFERROW
    STATE.CURSORCOL = BUFFERCOL
    STATE.TARGETCOLUMN = TARGETCOL
    STATE.VIEWTOP = BUFFERTOP
    STATE.VIEWLEFT = BUFFERLEFT
END SUB

SUB RESTORECLOSERPREVIEW(BYREF STATE AS CLOSERPREVIEWTYPE)                                          ' DISCARDING ANY PREVIEWED CLOSER
    REDIM BUFFERTEXT(UBOUND(STATE.TEXTROWS))
    FOR ROW AS INTEGER = 0 TO UBOUND(STATE.TEXTROWS)
        BUFFERTEXT(ROW) = STATE.TEXTROWS(ROW)
    NEXT ROW
    BUFFERROW = STATE.CURSORROW
    BUFFERCOL = STATE.CURSORCOL
    TARGETCOL = STATE.TARGETCOLUMN
    BUFFERTOP = STATE.VIEWTOP
    BUFFERLEFT = STATE.VIEWLEFT
    INVALIDATESYNTAXCACHE()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       PREVIEW CLOSING STATEMENT
'--------------------------------------------------------------------------------------------------
FUNCTION PREVIEWCLOSINGSTATEMENT(BYREF STATE AS CLOSERPREVIEWTYPE, _
                                 BYREF CLOSINGSTATEMENT AS STRING, _
                                 BYVAL OPENINGROW AS INTEGER, _
                                 BYVAL MINIMUMINSERTROW AS INTEGER, _
                                 BYVAL INSERTROW AS INTEGER, _
                                 BYVAL KEEPELSEIFBLOCK AS BOOLEAN = FALSE) AS INTEGER               ' KEEPING THE ELSEIF BLOCK UNINDENTED ON REQUEST
    RESTORECLOSERPREVIEW(STATE)
    DIM PREVIEWROW AS INTEGER = INSERTROW
    INSERTMATCHINGCLOSINGSTATEMENT(CLOSINGSTATEMENT, OPENINGROW, MINIMUMINSERTROW, _
                                   INSERTROW, TRUE, @PREVIEWROW, KEEPELSEIFBLOCK)                   ' APPLYING INDENTATION AND FOLLOWING ROW WITHOUT UNDO
    DIM LASTSHOWNROW AS INTEGER = PREVIEWROW + 1                                                    ' SHOWING THE ROW AFTER THE CLOSER TOO
    IF LASTSHOWNROW > UBOUND(BUFFERTEXT) THEN LASTSHOWNROW = UBOUND(BUFFERTEXT)
    IF PREVIEWROW < BUFFERTOP THEN BUFFERTOP = PREVIEWROW                                           ' SCROLLING ALONG WITH THE CLOSER
    IF LASTSHOWNROW > BUFFERTOP + VISIBLEROWS - 1 THEN BUFFERTOP = LASTSHOWNROW - VISIBLEROWS + 1
    IF BUFFERTOP > PREVIEWROW THEN BUFFERTOP = PREVIEWROW
    IF BUFFERTOP < 0 THEN BUFFERTOP = 0
    IF BUFFERTOP > MAXIMUMBUFFERTOP() THEN BUFFERTOP = MAXIMUMBUFFERTOP()                           ' KEEPING THE VIEWPORT INSIDE THE BUFFER
    INVALIDATESYNTAXCACHE()
    RETURN PREVIEWROW
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                               CHOOSE SINGLE CLOSING STATEMENT
'--------------------------------------------------------------------------------------------------
FUNCTION CHOOSESINGLECLOSINGSTATEMENT(BYREF CLOSINGSTATEMENT AS STRING, _
                                      BYVAL OPENINGROW AS INTEGER) AS BOOLEAN
    DIM BOUNDARYROW AS INTEGER
    DIM INSERTROW AS INTEGER
    FINDCLOSINGSTATEMENTROWS(OPENINGROW, BOUNDARYROW, INSERTROW)
    DIM MINIMUMINSERTROW AS INTEGER = OPENINGROW + 2        ' CLOSER GOES BELOW ENTER'S BODY ROW
    ' KEEPING THE CLOSER INSIDE ITS OPENER SCOPE
    DIM MAXIMUMINSERTROW AS INTEGER = MAXIMUMCLOSINGSTATEMENTINSERTROW(OPENINGROW)
    IF INSERTROW < MINIMUMINSERTROW THEN INSERTROW = MINIMUMINSERTROW
    IF INSERTROW > MAXIMUMINSERTROW THEN INSERTROW = MAXIMUMINSERTROW
    ' STARTING ON AN ALREADY EXISTING CLOSER
    DIM EXISTINGROW AS INTEGER = EXISTINGCLOSERROW(OPENINGROW, CLOSINGSTATEMENT)
    IF EXISTINGROW >= 0 THEN
        INSERTROW = EXISTINGROW
        IF MAXIMUMINSERTROW - 1 > EXISTINGROW THEN MAXIMUMINSERTROW -= 1 ELSE MAXIMUMINSERTROW = EXISTINGROW
    END IF
    DIM ITEMS(0) AS STRING
    ITEMS(0) = CLOSINGSTATEMENT
    DIM PREVIEWSTATE AS CLOSERPREVIEWTYPE
    CAPTURECLOSERPREVIEW(PREVIEWSTATE)                  ' KEEPING THE STATE FOR CANCEL AND COMMIT
    DO
        DIM PREVIEWROW AS INTEGER = PREVIEWCLOSINGSTATEMENT(PREVIEWSTATE, CLOSINGSTATEMENT, _
                                                            OPENINGROW, MINIMUMINSERTROW, _
                                                            INSERTROW)
        REDRAWALL()                                     ' SHOWING THE LIVE PREVIEW BEHIND THE BOX
        DIM BOXROW AS INTEGER = PREVIEWROW - BUFFERTOP + 2
        DIM BOXCOL AS INTEGER = GUTTERCOLS + _
            LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW)) - BUFFERLEFT
        DIM SELECTEDITEMNAME AS STRING
        DIM FOLLOWUPKEY AS STRING
        DIM INPUTTEXT AS STRING
        SCROLLBOX(BOXROW, BOXCOL, LEN(CLOSINGSTATEMENT) + 2, 1, ITEMS(), _
                  SELECTEDITEMNAME, FOLLOWUPKEY, INPUTTEXT, 1, -1, -1, 0, _
                  FALSE, FALSE, TRUE, TRUE)
        RESTORECLOSERPREVIEW(PREVIEWSTATE)              ' LEAVING THE PREVIEW BEFORE COMMIT OR CANCEL
        IF SELECTEDITEMNAME <> "" THEN
            RETURN INSERTMATCHINGCLOSINGSTATEMENT(CLOSINGSTATEMENT, OPENINGROW, _
                                                   MINIMUMINSERTROW, INSERTROW)
        END IF
        IF LEN(FOLLOWUPKEY) <> 2 THEN RETURN FALSE
        SELECT CASE ASC(RIGHT(FOLLOWUPKEY, 1))
            CASE SCUP
                IF INSERTROW > MINIMUMINSERTROW THEN INSERTROW -= 1
            CASE SCDOWN
                IF INSERTROW < MAXIMUMINSERTROW THEN INSERTROW += 1
            CASE SCLEFT, SCRIGHT
            CASE ELSE
                RETURN FALSE
        END SELECT
    LOOP
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 COMPLETE IF CLOSING STATEMENT
'--------------------------------------------------------------------------------------------------
FUNCTION COMPLETEIFCLOSINGSTATEMENT(BYVAL OPENINGROW AS INTEGER) AS BOOLEAN
    DIM BOUNDARYROW AS INTEGER
    DIM INSERTROW AS INTEGER
    FINDCLOSINGSTATEMENTROWS(OPENINGROW, BOUNDARYROW, INSERTROW)
    DIM MINIMUMINSERTROW AS INTEGER = OPENINGROW + 2                                                ' CLOSER GOES BELOW ENTER'S BODY ROW
    DIM MAXIMUMINSERTROW AS INTEGER = MAXIMUMCLOSINGSTATEMENTINSERTROW(OPENINGROW)
    IF MAXIMUMINSERTROW < MINIMUMINSERTROW THEN MAXIMUMINSERTROW = MINIMUMINSERTROW
    IF INSERTROW < MINIMUMINSERTROW THEN INSERTROW = MINIMUMINSERTROW
    IF INSERTROW > MAXIMUMINSERTROW THEN INSERTROW = MAXIMUMINSERTROW
    ' STARTING ON AN ALREADY EXISTING END IF
    DIM EXISTINGROW AS INTEGER = EXISTINGCLOSERROW(OPENINGROW, "END IF")
    DIM MOVEMAXIMUMROW AS INTEGER = MAXIMUMINSERTROW
    IF EXISTINGROW >= 0 THEN
        INSERTROW = EXISTINGROW
        IF MAXIMUMINSERTROW - 1 > EXISTINGROW THEN MOVEMAXIMUMROW = MAXIMUMINSERTROW - 1 ELSE MOVEMAXIMUMROW = EXISTINGROW
    END IF
    DIM ELSEIFMAXIMUMROW AS INTEGER = MAXIMUMINSERTROW  ' ELSEIF MAY NOT PASS AN END IF OF THE SAME IF
    FOR ROW AS INTEGER = MINIMUMINSERTROW TO MAXIMUMINSERTROW - 1
        IF LEADINGINDENTWIDTH(BUFFERTEXT(ROW)) = LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW)) ANDALSO _
           ROWISMATCHINGCLOSER(BUFFERTEXT(ROW), "END IF") THEN
            ELSEIFMAXIMUMROW = ROW
            EXIT FOR
        END IF
    NEXT ROW
    DIM SUGGESTIONS(1) AS STRING
    SUGGESTIONS(0) = "END IF"
    SUGGESTIONS(1) = "ELSEIF"
    DIM SUGGESTIONINDEX AS INTEGER
    DIM KEEPELSEIFBLOCK AS BOOLEAN                      ' ALT TOGGLES THE ELSEIF BLOCK INDENTATION
    DIM ITEMS(0) AS STRING
    DIM PREVIEWSTATE AS CLOSERPREVIEWTYPE
    CAPTURECLOSERPREVIEW(PREVIEWSTATE)                  ' KEEPING THE STATE FOR CANCEL AND COMMIT
    DO
        ITEMS(0) = SUGGESTIONS(SUGGESTIONINDEX)
        DIM CURRENTMAXIMUMROW AS INTEGER = IIF(ITEMS(0) = "ELSEIF", ELSEIFMAXIMUMROW, MOVEMAXIMUMROW)
        ' PULLING THE ROW BACK WHEN SWITCHING TO ELSEIF
        IF INSERTROW > CURRENTMAXIMUMROW THEN INSERTROW = CURRENTMAXIMUMROW
        DIM PREVIEWROW AS INTEGER = PREVIEWCLOSINGSTATEMENT(PREVIEWSTATE, ITEMS(0), _
                                                            OPENINGROW, MINIMUMINSERTROW, _
                                                            INSERTROW, KEEPELSEIFBLOCK)
        REDRAWALL()                                     ' SHOWING THE LIVE PREVIEW BEHIND THE BOX
        DIM BOXROW AS INTEGER = PREVIEWROW - BUFFERTOP + 2
        DIM BOXCOL AS INTEGER = GUTTERCOLS + _
            LEADINGINDENTWIDTH(BUFFERTEXT(OPENINGROW)) - BUFFERLEFT
        DIM SELECTEDITEMNAME AS STRING
        DIM FOLLOWUPKEY AS STRING
        DIM INPUTTEXT AS STRING
        SCROLLBOX(BOXROW, BOXCOL, LEN(ITEMS(0)) + 2, 1, ITEMS(), _
                  SELECTEDITEMNAME, FOLLOWUPKEY, INPUTTEXT, 1, -1, -1, 0, _
                  FALSE, FALSE, TRUE, TRUE, TRUE)       ' ALT TOGGLE IS RETURNED AS FOLLOW-UP KEY
        RESTORECLOSERPREVIEW(PREVIEWSTATE)              ' LEAVING THE PREVIEW BEFORE COMMIT OR CANCEL
        IF SELECTEDITEMNAME <> "" THEN
            RETURN INSERTMATCHINGCLOSINGSTATEMENT(SELECTEDITEMNAME, OPENINGROW, _
                                                   MINIMUMINSERTROW, INSERTROW, FALSE, 0, _
                                                   KEEPELSEIFBLOCK)
        END IF
        IF FOLLOWUPKEY = "ALTTOGGLE" THEN               ' ALT TAP SWITCHES ELSEIF BLOCK INDENTATION
            KEEPELSEIFBLOCK = NOT KEEPELSEIFBLOCK       ' PREVIEW IS REBUILT ON THE NEXT PASS
            CONTINUE DO
        END IF
        IF LEN(FOLLOWUPKEY) <> 2 THEN RETURN FALSE
        SELECT CASE ASC(RIGHT(FOLLOWUPKEY, 1))
            CASE SCUP
                IF INSERTROW > MINIMUMINSERTROW THEN INSERTROW -= 1
            CASE SCDOWN
                IF INSERTROW < CURRENTMAXIMUMROW THEN INSERTROW += 1
            CASE SCLEFT
                SUGGESTIONINDEX -= 1
                IF SUGGESTIONINDEX < LBOUND(SUGGESTIONS) THEN _
                    SUGGESTIONINDEX = UBOUND(SUGGESTIONS)
            CASE SCRIGHT
                SUGGESTIONINDEX += 1
                IF SUGGESTIONINDEX > UBOUND(SUGGESTIONS) THEN _
                    SUGGESTIONINDEX = LBOUND(SUGGESTIONS)
            CASE ELSE
                RETURN FALSE
        END SELECT
    LOOP
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   APPLY HISTORY SELECTION STATE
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
             "TYPESELECTION", "COMPLETE", "CLOSESTATEMENT", "ELSEIF", _
             "CUT", "PASTE", "PASTEBLOCK", "REPLACE"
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
    DIM SINGLEROWRECORD AS BOOLEAN = RECORD.BEFORELINECOUNT = 1 ANDALSO RECORD.AFTERLINECOUNT = 1  ' RECORD REPLACES EXACTLY ONE ROW
    IF RECORD.KIND = "TYPE" ORELSE SINGLEROWRECORD THEN
        DEFERSYNTAXCACHEREBUILD(RECORD.STARTROW)                                                   ' ONE-ROW UNDO: REBUILD ALL WHEN LEAVING THE ROW
    ELSE
        INVALIDATESYNTAXCACHE()
    END IF
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                REDO NEXT EDIT
'--------------------------------------------------------------------------------------------------
SUB REDOEDIT()
    IF BUFFERREADONLY THEN EXIT SUB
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
             "TYPESELECTION", "COMPLETE", "CLOSESTATEMENT", "ELSEIF", _
             "CUT", "PASTE", "PASTEBLOCK", "REPLACE"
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
    DIM SINGLEROWRECORD AS BOOLEAN = RECORD.BEFORELINECOUNT = 1 ANDALSO RECORD.AFTERLINECOUNT = 1  ' RECORD REPLACES EXACTLY ONE ROW
    IF RECORD.KIND = "TYPE" ORELSE SINGLEROWRECORD THEN
        DEFERSYNTAXCACHEREBUILD(RECORD.STARTROW)                                                   ' ONE-ROW REDO: REBUILD ALL WHEN LEAVING THE ROW
    ELSE
        INVALIDATESYNTAXCACHE()
    END IF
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
    MEMORY[LEN(TEXT)] = ASCNUL
    GLOBALUNLOCK(MEMORYHANDLE)
    IF SETCLIPBOARDDATA(CF_TEXT, MEMORYHANDLE) = NULL THEN
        GLOBALFREE(MEMORYHANDLE)
        CLOSECLIPBOARD()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    CLOSECLIPBOARD()
    BLOCKCLIPBOARDTEXT = ""
    BLOCKCLIPBOARDWIDTH = 0
    BLOCKCLIPBOARDHEIGHT = 0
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
'                                                        EXPAND TABS FROM ZERO-BASED START COLUMN
'--------------------------------------------------------------------------------------------------
FUNCTION EXPANDTABSATCOLUMN(BYREF TEXT AS STRING, BYVAL STARTCOL AS INTEGER) AS STRING
    IF INSTR(TEXT, CHR(ASCTAB)) = 0 THEN RETURN TEXT
    IF STARTCOL < 0 THEN STARTCOL = 0
    DIM EXPANDEDLENGTH AS INTEGER
    DIM CURRENTCOL AS INTEGER = STARTCOL
    FOR TEXTINDEX AS INTEGER = 0 TO LEN(TEXT) - 1
        IF TEXT[TEXTINDEX] = ASCTAB THEN
            DIM EXPANSIONWIDTH AS INTEGER = TABSPACES - (CURRENTCOL MOD TABSPACES)
            EXPANDEDLENGTH += EXPANSIONWIDTH
            CURRENTCOL += EXPANSIONWIDTH
        ELSE
            EXPANDEDLENGTH += 1
            CURRENTCOL += 1
        END IF
    NEXT TEXTINDEX
    DIM RESULT AS STRING = SPACE(EXPANDEDLENGTH)
    DIM OUTPUTINDEX AS INTEGER = 1
    CURRENTCOL = STARTCOL
    FOR TEXTINDEX AS INTEGER = 0 TO LEN(TEXT) - 1
        IF TEXT[TEXTINDEX] = ASCTAB THEN
            DIM EXPANSIONWIDTH AS INTEGER = TABSPACES - (CURRENTCOL MOD TABSPACES)
            OUTPUTINDEX += EXPANSIONWIDTH
            CURRENTCOL += EXPANSIONWIDTH
        ELSE
            MID(RESULT, OUTPUTINDEX, 1) = MID(TEXT, TEXTINDEX + 1, 1)
            OUTPUTINDEX += 1
            CURRENTCOL += 1
        END IF
    NEXT TEXTINDEX
    RETURN RESULT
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
    IF INSTR(CLIPBOARDTEXT, CHR(ASCENTER)) > 0 OR INSTR(CLIPBOARDTEXT, CHR(ASCLINEFEED)) > 0 THEN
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
    CLIPBOARDTEXT = EXPANDTABSATCOLUMN(CLIPBOARDTEXT, CURSOR)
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
    IF SELECTMODE = "BLK" THEN
        BLOCKCLIPBOARDTEXT = TEXT
        BLOCKCLIPBOARDWIDTH = SELECTRIGHT - SELECTLEFT
        BLOCKCLIPBOARDHEIGHT = SELECTBOTTOM - SELECTTOP + 1
    END IF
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
    FOR ROW AS INTEGER = TOPROW TO BOTTOMROW
        IF UCASE(PARSEINCLUDE(EDITBEFOREBUFFER(ROW - TOPROW))) <> _
           UCASE(PARSEINCLUDE(BUFFERTEXT(ROW))) THEN
            DEACTIVATEIDENTIFIERCACHE(FALSE)
            IDENTIFIERCACHESYNCPENDING = TRUE
            EXIT FOR
        END IF
    NEXT ROW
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
'                                                        BLOCK SELECTION IS IN INDENTATION AREA
'--------------------------------------------------------------------------------------------------
FUNCTION BLOCKSELECTIONININDENTAREA() AS BOOLEAN
    IF SELECTMODE <> "BLK" OR NOT HASNONEMPTYSELECTION() THEN RETURN FALSE
    FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM
        IF TRIM(LEFT(BUFFERTEXT(ROW), SELECTLEFT)) <> "" THEN RETURN FALSE
    NEXT ROW
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                          MOVE BLOCK SELECTION INSIDE ROWS
'--------------------------------------------------------------------------------------------------
FUNCTION MOVEBLOCKSELECTIONINLINE(BYVAL DIRECTION AS INTEGER, _
                                  BYVAL MOVEWIDTH AS INTEGER) AS BOOLEAN
    IF BUFFERREADONLY ORELSE CBOOL(SELECTMODE <> "BLK") ORELSE _
       NOT HASNONEMPTYSELECTION() THEN RETURN FALSE
    IF CBOOL(SELECTLEFT >= SELECTRIGHT) ORELSE CBOOL(MOVEWIDTH <= 0) ORELSE _
       CBOOL(DIRECTION = 0) THEN RETURN FALSE
    IF DIRECTION < 0 ANDALSO MOVEWIDTH > SELECTLEFT THEN RETURN FALSE
    DIM SELECTEDWIDTH AS INTEGER = SELECTRIGHT - SELECTLEFT
    DIM SELECTEDROWCOUNT AS INTEGER = SELECTBOTTOM - SELECTTOP + 1
    BEGINBUFFEREDIT(SELECTTOP, SELECTEDROWCOUNT, SELECTEDROWCOUNT)
    FOR ROW AS INTEGER = SELECTTOP TO SELECTBOTTOM
        DIM REQUIREDLENGTH AS INTEGER = SELECTRIGHT
        IF DIRECTION > 0 THEN REQUIREDLENGTH += MOVEWIDTH
        IF LEN(BUFFERTEXT(ROW)) < REQUIREDLENGTH THEN _
            BUFFERTEXT(ROW) &= SPACE(REQUIREDLENGTH - LEN(BUFFERTEXT(ROW)))
        DIM BLOCKTEXT AS STRING = MID(BUFFERTEXT(ROW), SELECTLEFT + 1, SELECTEDWIDTH)
        IF DIRECTION > 0 THEN
            DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(ROW), SELECTLEFT)
            DIM CROSSEDTEXT AS STRING = MID(BUFFERTEXT(ROW), SELECTRIGHT + 1, MOVEWIDTH)
            DIM RIGHTPART AS STRING = MID(BUFFERTEXT(ROW), SELECTRIGHT + MOVEWIDTH + 1)
            BUFFERTEXT(ROW) = LEFTPART & CROSSEDTEXT & BLOCKTEXT & RIGHTPART
        ELSE
            DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(ROW), SELECTLEFT - MOVEWIDTH)
            DIM CROSSEDTEXT AS STRING = MID(BUFFERTEXT(ROW), _
                                               SELECTLEFT - MOVEWIDTH + 1, MOVEWIDTH)
            DIM RIGHTPART AS STRING = MID(BUFFERTEXT(ROW), SELECTRIGHT + 1)
            BUFFERTEXT(ROW) = LEFTPART & BLOCKTEXT & CROSSEDTEXT & RIGHTPART
        END IF
    NEXT ROW
    INVALIDATEBLOCKEDITIDENTIFIERS(SELECTTOP, SELECTBOTTOM)
    DIM COLUMNDELTA AS INTEGER = IIF(DIRECTION < 0, -MOVEWIDTH, MOVEWIDTH)
    SELANCHORCOL += COLUMNDELTA
    BUFFERCOL += COLUMNDELTA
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
'                                                              INSERT RECTANGULAR CLIPBOARD TEXT
'--------------------------------------------------------------------------------------------------
FUNCTION INSERTBLOCKCLIPBOARDTEXT(BYREF TEXT AS STRING, BYVAL BLOCKWIDTH AS INTEGER, _
                                  BYVAL BLOCKHEIGHT AS INTEGER) AS BOOLEAN
    IF BUFFERREADONLY OR TEXT = "" OR BLOCKWIDTH < 1 OR BLOCKHEIGHT < 1 THEN RETURN FALSE
    DIM BLOCKLINES() AS STRING
    REDIM BLOCKLINES(BLOCKHEIGHT - 1)
    DIM LINEINDEX AS INTEGER
    DIM TEXTINDEX AS INTEGER = 1
    DO WHILE TEXTINDEX <= LEN(TEXT) ANDALSO LINEINDEX < BLOCKHEIGHT
        DIM CHARACTER AS STRING = MID(TEXT, TEXTINDEX, 1)
        IF CHARACTER = CHR(ASCENTER) OR CHARACTER = CHR(ASCLINEFEED) THEN
            LINEINDEX += 1
            IF CHARACTER = CHR(ASCENTER) ANDALSO _
               MID(TEXT, TEXTINDEX + 1, 1) = CHR(ASCLINEFEED) THEN TEXTINDEX += 1
        ELSE
            BLOCKLINES(LINEINDEX) &= CHARACTER
        END IF
        TEXTINDEX += 1
    LOOP
    DIM REPLACEBLOCK AS BOOLEAN = HASNONEMPTYSELECTION() ANDALSO SELECTMODE = "BLK"
    DIM TARGETROW AS INTEGER = IIF(REPLACEBLOCK, SELECTTOP, BUFFERROW)
    DIM TARGETCOL AS INTEGER = IIF(REPLACEBLOCK, SELECTLEFT, BUFFERCOL)
    FOR LINEINDEX = 0 TO BLOCKHEIGHT - 1
        BLOCKLINES(LINEINDEX) = EXPANDTABSATCOLUMN(BLOCKLINES(LINEINDEX), TARGETCOL)
        IF LEN(BLOCKLINES(LINEINDEX)) > BLOCKWIDTH THEN BLOCKWIDTH = LEN(BLOCKLINES(LINEINDEX))
    NEXT LINEINDEX
    FOR LINEINDEX = 0 TO BLOCKHEIGHT - 1
        IF LEN(BLOCKLINES(LINEINDEX)) > BLOCKWIDTH THEN _
            BLOCKLINES(LINEINDEX) = LEFT(BLOCKLINES(LINEINDEX), BLOCKWIDTH)
        IF LEN(BLOCKLINES(LINEINDEX)) < BLOCKWIDTH THEN _
            BLOCKLINES(LINEINDEX) &= SPACE(BLOCKWIDTH - LEN(BLOCKLINES(LINEINDEX)))
    NEXT LINEINDEX
    DIM REPLACEROWCOUNT AS INTEGER = IIF(REPLACEBLOCK, _
                                         SELECTBOTTOM - SELECTTOP + 1, 0)
    DIM AFFECTEDROWCOUNT AS INTEGER = BLOCKHEIGHT
    IF REPLACEROWCOUNT > AFFECTEDROWCOUNT THEN AFFECTEDROWCOUNT = REPLACEROWCOUNT
    DIM OLDLASTROW AS INTEGER = UBOUND(BUFFERTEXT)
    DIM BEFORECOUNT AS INTEGER
    IF REPLACEBLOCK THEN
        BEFORECOUNT = REPLACEROWCOUNT
    ELSE
        BEFORECOUNT = OLDLASTROW - TARGETROW + 1
        IF BEFORECOUNT > AFFECTEDROWCOUNT THEN BEFORECOUNT = AFFECTEDROWCOUNT
    END IF
    IF BEFORECOUNT < 1 THEN BEFORECOUNT = 1
    BEGINBUFFEREDIT(TARGETROW, BEFORECOUNT, AFFECTEDROWCOUNT)
    DIM SURPLUSROWCOUNT AS INTEGER
    IF REPLACEBLOCK ANDALSO BLOCKHEIGHT > REPLACEROWCOUNT THEN _
        SURPLUSROWCOUNT = BLOCKHEIGHT - REPLACEROWCOUNT
    IF SURPLUSROWCOUNT > 0 THEN
        REDIM PRESERVE BUFFERTEXT(OLDLASTROW + SURPLUSROWCOUNT)
        FOR ROW AS INTEGER = OLDLASTROW TO TARGETROW + REPLACEROWCOUNT STEP -1
            BUFFERTEXT(ROW + SURPLUSROWCOUNT) = BUFFERTEXT(ROW)
        NEXT ROW
        FOR ROWOFFSET AS INTEGER = REPLACEROWCOUNT TO BLOCKHEIGHT - 1
            BUFFERTEXT(TARGETROW + ROWOFFSET) = SPACE(TARGETCOL) & _
                                                RTRIM(BLOCKLINES(ROWOFFSET), " ")
        NEXT ROWOFFSET
    ELSE
        DIM REQUIREDLASTROW AS INTEGER = TARGETROW + AFFECTEDROWCOUNT - 1
        IF REQUIREDLASTROW > OLDLASTROW THEN REDIM PRESERVE BUFFERTEXT(REQUIREDLASTROW)
    END IF
    DIM EDITEDROWCOUNT AS INTEGER = AFFECTEDROWCOUNT - SURPLUSROWCOUNT
    FOR ROWOFFSET AS INTEGER = 0 TO EDITEDROWCOUNT - 1
        DIM ROW AS INTEGER = TARGETROW + ROWOFFSET
        IF LEN(BUFFERTEXT(ROW)) < TARGETCOL THEN _
            BUFFERTEXT(ROW) &= SPACE(TARGETCOL - LEN(BUFFERTEXT(ROW)))
        DIM LEFTPART AS STRING = LEFT(BUFFERTEXT(ROW), TARGETCOL)
        DIM RIGHTSTARTCOL AS INTEGER = TARGETCOL
        IF REPLACEBLOCK ANDALSO ROWOFFSET < REPLACEROWCOUNT THEN _
            RIGHTSTARTCOL = SELECTRIGHT
        DIM RIGHTPART AS STRING = MID(BUFFERTEXT(ROW), RIGHTSTARTCOL + 1)
        DIM INSERTEDROW AS STRING
        IF ROWOFFSET < BLOCKHEIGHT THEN INSERTEDROW = BLOCKLINES(ROWOFFSET)
        IF ROWOFFSET < BLOCKHEIGHT ANDALSO RIGHTPART = "" THEN
            BUFFERTEXT(ROW) = LEFTPART & RTRIM(INSERTEDROW, " ")
        ELSE
            BUFFERTEXT(ROW) = LEFTPART & INSERTEDROW & RIGHTPART
        END IF
    NEXT ROWOFFSET
    CLEARSELECTION()
    BUFFERROW = TARGETROW
    BUFFERCOL = TARGETCOL + BLOCKWIDTH
    TARGETCOL = BUFFERCOL
    CLAMPBUFFERVIEWPORT()
    REVEALCURSORVERTICALLY()
    REVEALCURSORHORIZONTALLY()
    COMMITBUFFEREDIT("PASTEBLOCK")
    REDRAWALL()
    RETURN TRUE
END FUNCTION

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
        IF CHARACTER = CHR(ASCENTER) OR CHARACTER = CHR(ASCLINEFEED) THEN ' IF IT'S CR OR LB
            LINEINDEX += 1                                  ' COUNT LINES UP
            REDIM PRESERVE PASTELINES(LINEINDEX)            ' EXPAND THE ARRAY
            IF CHARACTER = CHR(ASCENTER) AND _
                MID(TEXT, INDEX + 1, 1) = CHR(ASCLINEFEED) THEN ' IF IT'S CR+LB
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
    FOR LINEINDEX = 0 TO LINECOUNT - 1
        DIM PASTESTARTCOL AS INTEGER = IIF(LINEINDEX = 0, BUFFERCOL, 0)
        PASTELINES(LINEINDEX) = EXPANDTABSATCOLUMN(PASTELINES(LINEINDEX), PASTESTARTCOL)
    NEXT LINEINDEX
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
    IF BLOCKCLIPBOARDWIDTH > 0 ANDALSO BLOCKCLIPBOARDHEIGHT > 0 ANDALSO _
       TEXT = BLOCKCLIPBOARDTEXT THEN
        INSERTBLOCKCLIPBOARDTEXT(TEXT, BLOCKCLIPBOARDWIDTH, BLOCKCLIPBOARDHEIGHT)
    ELSE
        INSERTCLIPBOARDTEXT(TEXT)                           ' CALL THE LINEAR INSERT FUNCTION ABOVE
    END IF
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
    IF INSTR(";" & UCASE(VALIDFILEEXTENSIONS) & ";", ";*.*;") > 0 THEN RETURN TRUE                 ' WILDCARD LIST ALLOWS ANY FILE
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
        IF LEN(PATHENTRY) >= 2 AND LEFT(PATHENTRY, 1) = CHR(ASCQUOTES) AND _
           RIGHT(PATHENTRY, 1) = CHR(ASCQUOTES) THEN _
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
'                                                   DRAW FIND/REPLACE MODIFIER PREVIEW
'--------------------------------------------------------------------------------------------------
SUB DRAWFINDMODIFIERPREVIEW(BYVAL REPLACEACTIVE AS BOOLEAN)
    IF NOT CTRLHOTKEYPREVIEWENABLED THEN EXIT SUB
    DIM PREVIEWTEXT AS STRING
    IF REPLACEACTIVE THEN
        PREVIEWTEXT = "CTRL+R NEXT | CTRL+SHIFT+R PREVIOUS | CTRL+F FIND | ALT+R REPLACE:" & _
                      REPLACEMETHOD
    ELSE
        PREVIEWTEXT = "CTRL+F NEXT | CTRL+SHIFT+F PREVIOUS | CTRL+R REPLACE | ALT+F FIND:" & _
                      IIF(FINDMETHOD = "WRD", "WORDS", "PARTS")
    END IF
    DIM LEFTPAD AS INTEGER = (SCREENCOLS - LEN(PREVIEWTEXT)) \ 2
    IF LEFTPAD < 0 THEN LEFTPAD = 0
    SETCURSORTOSTATUSBAR()
    COLOR STATUSBARFG, STATUSBARBG
    PRINT LEFT(SPACE(LEFTPAD) & PREVIEWTEXT & SPACE(SCREENCOLS), SCREENCOLS);
    COLOR NORMALFG, NORMALBG
    PLACECURSOR(1)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                                     FIND TEXT
'--------------------------------------------------------------------------------------------------
SUB FINDTEXT(STARTINREPLACE AS BOOLEAN = FALSE, _
             BYVAL FUNCTIONKEYSCANCODE AS INTEGER = 0)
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
    DIM FINDMODIFIERPREVIEWACTIVE AS BOOLEAN
    DIM FINDMODIFIERPREVIEWARMED AS BOOLEAN = _
        (MULTIKEY(SCCONTROL) = 0 ANDALSO MULTIKEY(SCALT) = 0)
    DIM FINDENTRYSCANCODE AS INTEGER = IIF(FUNCTIONKEYSCANCODE <> 0, _
                                              FUNCTIONKEYSCANCODE, _
                                              IIF(REQUESTEDREPLACE, SCR, SCF))
    DIM FINDENTRYKEYHELD AS BOOLEAN = _
        (MULTIKEY(FINDENTRYSCANCODE) <> 0)
    DIM FUNCTIONKEYPREVIOUSPENDING AS BOOLEAN = _
        (FUNCTIONKEYSCANCODE <> 0 ANDALSO _
         (MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0))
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
    END IF
    DO
        IF REDRAWFIND ANDALSO NOT FINDMODIFIERPREVIEWACTIVE THEN
            IF REDRAWFINDGUTTER THEN DRAWGUTTER()
            DRAWEDITOR()
            DRAWFINDPROMPT(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR, _
                           REPLACETEXT, REPLACECURSOR, REPLACEANCHOR, _
                           SHOWREPLACEFIELDS, REPLACEMODE)
            REDRAWFIND = FALSE
            REDRAWFINDGUTTER = FALSE
        ELSEIF REDRAWFIND THEN
            IF REDRAWFINDGUTTER THEN DRAWGUTTER()
            DRAWEDITOR()
            DRAWFINDMODIFIERPREVIEW(REPLACEMODE)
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
        DIM F3DN    AS BOOLEAN = (MULTIKEY(SCF3) <> 0)
        DIM F4DN    AS BOOLEAN = (MULTIKEY(SCF4) <> 0)
        DIM RDN     AS BOOLEAN = (MULTIKEY(SCR) <> 0)
        DIM VDN     AS BOOLEAN = (MULTIKEY(SCV) <> 0)
        DIM XDN     AS BOOLEAN = (MULTIKEY(SCX) <> 0)
        DIM TABDN   AS BOOLEAN = CBOOL(MULTIKEY(SCTAB))
        DIM UPDN    AS BOOLEAN = CBOOL(MULTIKEY(SCUP))
        DIM DOWNDN  AS BOOLEAN = CBOOL(MULTIKEY(SCDOWN))
        DIM LEFTDN  AS BOOLEAN = CBOOL(MULTIKEY(SCLEFT))
        DIM RIGHTDN AS BOOLEAN = CBOOL(MULTIKEY(SCRIGHT))
        DIM HOMEDN  AS BOOLEAN = CBOOL(MULTIKEY(SCHOME))
        DIM ENDDN   AS BOOLEAN = CBOOL(MULTIKEY(SCEND))
        DIM CALLOWED AS BOOLEAN = KEYCANTRIGGER(SCC, NOT CDN, FALSE)
        DIM FALLOWED AS BOOLEAN = KEYCANTRIGGER(SCF, NOT FDN, FALSE)
        DIM F3ALLOWED AS BOOLEAN = KEYCANTRIGGER(SCF3, NOT F3DN)
        DIM F4ALLOWED AS BOOLEAN = KEYCANTRIGGER(SCF4, NOT F4DN)
        DIM RALLOWED AS BOOLEAN = KEYCANTRIGGER(SCR, NOT RDN, FALSE)
        DIM VALLOWED AS BOOLEAN = KEYCANTRIGGER(SCV, NOT VDN, FALSE)
        DIM XALLOWED AS BOOLEAN = KEYCANTRIGGER(SCX, NOT XDN, FALSE)
        DIM TABALLOWED AS BOOLEAN = KEYCANTRIGGER(SCTAB, NOT TABDN, FALSE)
        DIM UPALLOWED AS BOOLEAN = KEYCANTRIGGER(SCUP, NOT UPDN)
        DIM DOWNALLOWED AS BOOLEAN = KEYCANTRIGGER(SCDOWN, NOT DOWNDN)
        DIM LEFTALLOWED AS BOOLEAN = KEYCANTRIGGER(SCLEFT, NOT LEFTDN)
        DIM RIGHTALLOWED AS BOOLEAN = KEYCANTRIGGER(SCRIGHT, NOT RIGHTDN)
        DIM HOMEALLOWED AS BOOLEAN = KEYCANTRIGGER(SCHOME, NOT HOMEDN, FALSE)
        DIM ENDALLOWED AS BOOLEAN = KEYCANTRIGGER(SCEND, NOT ENDDN, FALSE)
        DIM HASMATCHES AS BOOLEAN = (MULTISELECTIONCOUNT > 0)
        DIM CURRENTCAPSLOCKSTATE AS BOOLEAN = LOCKKEYACTIVE(VK_CAPITAL)
        DIM FINDMODIFIERPREVIEWREQUESTED AS BOOLEAN = _
            CTRLHOTKEYPREVIEWENABLED ANDALSO (CTRLDN OR ALTDN)
        IF FINDENTRYKEYHELD THEN
            IF MULTIKEY(FINDENTRYSCANCODE) <> 0 THEN
                FDN = FALSE
                F3DN = FALSE
                F4DN = FALSE
                RDN = FALSE
            ELSE
                FINDENTRYKEYHELD = FALSE
            END IF
        END IF
        IF NOT FINDMODIFIERPREVIEWARMED THEN
            IF NOT CTRLDN ANDALSO NOT ALTDN THEN FINDMODIFIERPREVIEWARMED = TRUE
        ELSEIF FINDMODIFIERPREVIEWREQUESTED THEN
            IF NOT FINDMODIFIERPREVIEWACTIVE THEN
                FINDMODIFIERPREVIEWACTIVE = TRUE
                DRAWFINDMODIFIERPREVIEW(REPLACEMODE)
            END IF
        ELSEIF FINDMODIFIERPREVIEWACTIVE THEN
            FINDMODIFIERPREVIEWACTIVE = FALSE
            REDRAWFIND = TRUE
        END IF
        CAPSLOCKCHANGED = (CURRENTCAPSLOCKSTATE <> LASTCAPSLOCKSTATE)
        IF CAPSLOCKCHANGED THEN LASTCAPSLOCKSTATE = CURRENTCAPSLOCKSTATE
        ENTERREPLACE     = NOT REPLACEMODE AND CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND _
                           RDN ANDALSO RALLOWED
        ENTERFIND        = SHOWREPLACEFIELDS AND CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND _
                           FDN ANDALSO FALLOWED
        TOGGLEREPLACEMETHOD = SHOWREPLACEFIELDS AND _
                              NOT CTRLDN AND NOT SHIFTDN AND ALTDN AND RDN ANDALSO RALLOWED
        TOGGLEFINDMETHOD = NOT CTRLDN AND NOT SHIFTDN AND ALTDN AND FDN ANDALSO FALLOWED
        TOGGLECASESENSITIVITY = NOT CTRLDN AND NOT SHIFTDN AND ALTDN AND _
                                CDN ANDALSO CALLOWED
        TOGGLEMODE       = SHOWREPLACEFIELDS AND TABDN ANDALSO TABALLOWED
        NEXTMATCH        = (CTRLDN AND NOT ALTDN AND NOT SHIFTDN AND _
                            ((NOT REPLACEMODE AND FDN ANDALSO FALLOWED) OR _
                             (REPLACEMODE AND RDN ANDALSO RALLOWED))) OR _
                           (NOT CTRLDN AND NOT ALTDN AND NOT SHIFTDN AND _
                            ((NOT REPLACEMODE AND F3DN ANDALSO F3ALLOWED) OR _
                             (REPLACEMODE AND F4DN ANDALSO F4ALLOWED)))
        PREVIOUSMATCH    = (CTRLDN AND NOT ALTDN AND SHIFTDN AND _
                            ((NOT REPLACEMODE AND FDN ANDALSO FALLOWED) OR _
                             (REPLACEMODE AND RDN ANDALSO RALLOWED))) OR _
                           (NOT CTRLDN AND NOT ALTDN AND SHIFTDN AND _
                            ((NOT REPLACEMODE AND F3DN ANDALSO F3ALLOWED) OR _
                             (REPLACEMODE AND F4DN ANDALSO F4ALLOWED)))
        IF FUNCTIONKEYPREVIOUSPENDING ANDALSO NOT FINDENTRYKEYHELD ANDALSO HASMATCHES THEN
            PREVIOUSMATCH = TRUE
            FUNCTIONKEYPREVIOUSPENDING = FALSE
        END IF
        IF REPLACEMODE THEN
            IF LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASCESCAPE THEN CANCELREPLACE = TRUE
        END IF
        DIM CONTROLSCROLLUP AS BOOLEAN
        DIM CONTROLSCROLLDOWN AS BOOLEAN
        DIM CONTROLSCROLLLEFT AS BOOLEAN
        DIM CONTROLSCROLLRIGHT AS BOOLEAN
        DIM CONTROLFIRSTMATCH AS BOOLEAN
        DIM CONTROLLASTMATCH AS BOOLEAN
        CONTROLSCROLLUP = CTRLDN AND UPDN ANDALSO UPALLOWED
        CONTROLSCROLLDOWN = CTRLDN AND DOWNDN ANDALSO DOWNALLOWED
        CONTROLSCROLLLEFT = CTRLDN AND LEFTDN ANDALSO LEFTALLOWED
        CONTROLSCROLLRIGHT = CTRLDN AND RIGHTDN ANDALSO RIGHTALLOWED
        CONTROLFIRSTMATCH = CTRLDN AND HOMEDN ANDALSO HOMEALLOWED
        CONTROLLASTMATCH = CTRLDN AND ENDDN ANDALSO ENDALLOWED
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
        ELSEIF CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND CDN ANDALSO CALLOWED THEN
            IF REPLACEMODE THEN
                COPYINPUTSELECTION(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR)
            ELSE
                COPYINPUTSELECTION(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR)
            END IF
        ELSEIF CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND XDN ANDALSO XALLOWED THEN
            IF REPLACEMODE THEN
                IF CUTINPUTSELECTION(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR) THEN _
                    REPLACEMENTCHANGED = TRUE
            ELSEIF CUTINPUTSELECTION(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR) THEN
                SEARCHCHANGED = TRUE
                REFRESHFINDMATCHES(SEARCHTEXT, BUFFERROW, BUFFERCOL, SHOWREPLACEFIELDS, _
                                   REDRAWFIND, REDRAWFINDGUTTER)
            END IF
        ELSEIF CTRLDN AND NOT SHIFTDN AND NOT ALTDN AND VDN ANDALSO VALLOWED THEN
            IF REPLACEMODE THEN
                IF PASTESINGLELINEINPUT(REPLACETEXT, REPLACECURSOR, REPLACEANCHOR) THEN _
                    REPLACEMENTCHANGED = TRUE
            ELSEIF PASTESINGLELINEINPUT(SEARCHTEXT, SEARCHCURSOR, SEARCHANCHOR) THEN
                SEARCHCHANGED = TRUE
                REFRESHFINDMATCHES(SEARCHTEXT, BUFFERROW, BUFFERCOL, SHOWREPLACEFIELDS, _
                                   REDRAWFIND, REDRAWFINDGUTTER)
            END IF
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
            IF CTRLDN THEN DRAWFINDMODIFIERPREVIEW(REPLACEMODE)
            SEARCHANCHOR = SEARCHCURSOR
            IF ENTERFIND THEN
                SHOWREPLACEFIELDS = FALSE
                FINDREPLACEWORKFLOW = FALSE
            END IF
            UPDATEMULTISELECTIONS(SEARCHTEXT, FINDANCHORROW, FINDANCHORCOL, SHOWREPLACEFIELDS)
            REDRAWFIND = TRUE
            REDRAWFINDGUTTER = TRUE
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
        ELSEIF TOGGLEFINDMETHOD THEN
            FINDMETHOD = IIF(FINDMETHOD = "PRT", "WRD", "PRT")
            DRAWFINDMODIFIERPREVIEW(REPLACEMODE)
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
            DRAWFINDMODIFIERPREVIEW(REPLACEMODE)
            REDRAWFIND = TRUE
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
            DRAWFINDMODIFIERPREVIEW(REPLACEMODE)
            FILECHANGED = ORIGINALFILECHANGED
            UPDATEMULTISELECTIONS(SEARCHTEXT, SCOPEANCHORROW, SCOPEANCHORCOL, SHOWREPLACEFIELDS)
            CAPTUREFINDMATCHES(ORIGINALMATCHES())
            REPLACEMENTCHANGED = TRUE
            REDRAWFIND = TRUE
            REDRAWFINDGUTTER = TRUE
        ELSEIF (ENTERREPLACE OR (TOGGLEMODE AND NOT REPLACEMODE)) AND _
            LEN(SEARCHTEXT) = 0 THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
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
            IF CTRLDN THEN DRAWFINDMODIFIERPREVIEW(REPLACEMODE)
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
        ELSEIF CONTROLSCROLLUP THEN
            IF BUFFERTOP > 0 THEN
                BUFFERTOP -= 1
                REDRAWFIND = TRUE
                REDRAWFINDGUTTER = TRUE
            END IF
        ELSEIF CONTROLSCROLLDOWN THEN
            DIM BOTTOMSCROLLROW AS INTEGER = MAXIMUMBUFFERTOP()
            IF BUFFERTOP < BOTTOMSCROLLROW THEN
                BUFFERTOP += 1
                REDRAWFIND = TRUE
                REDRAWFINDGUTTER = TRUE
            END IF
        ELSEIF CONTROLSCROLLLEFT THEN
            IF BUFFERLEFT > 0 THEN
                BUFFERLEFT -= 1
                REDRAWFIND = TRUE
            END IF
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
        ELSEIF LEN(FINDKEY) = 0 THEN
            SLEEP 10
        ELSEIF REPLACEMODE AND LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASCENTER THEN
            FINISHED = TRUE
        ELSEIF LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASCESCAPE THEN
            FINISHED = TRUE
        ELSEIF LEN(FINDKEY) = 1 AND ASC(FINDKEY) = ASCBACKSPACE THEN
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
        ELSEIF LEN(FINDKEY) = 1 ANDALSO ASC(FINDKEY) >= ASCSPACE ANDALSO _
               ASC(FINDKEY) <> ASCDELETE THEN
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
    IF LEN(COMPLETIONKEY) = 1 AND ASC(COMPLETIONKEY) = ASCTAB THEN COMPLETEINPUTKEY = TRUE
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
        DIM CALLOWED AS BOOLEAN = KEYCANTRIGGER(SCC, NOT CDN, FALSE)
        DIM XALLOWED AS BOOLEAN = KEYCANTRIGGER(SCX, NOT XDN, FALSE)
        DIM VALLOWED AS BOOLEAN = KEYCANTRIGGER(SCV, NOT VDN, FALSE)
        IF CTRLDN AND CDN ANDALSO CALLOWED THEN
            COPYINPUTSELECTION(USERINPUT, INPUTCURSOR, INPUTANCHOR)
        ELSEIF CTRLDN AND XDN ANDALSO XALLOWED THEN
            IF CUTINPUTSELECTION(USERINPUT, INPUTCURSOR, INPUTANCHOR) THEN _
                REDRAWPROMPT = TRUE
        ELSEIF CTRLDN AND VDN ANDALSO VALLOWED THEN
            IF PASTESINGLELINEINPUT(USERINPUT, INPUTCURSOR, INPUTANCHOR, NUMERICONLY) THEN _
                REDRAWPROMPT = TRUE
        ELSEIF LEN(INPUTKEY) = 0 THEN
            SLEEP 10
        ELSEIF LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASCENTER THEN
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
        ELSEIF LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASCESCAPE THEN
            USERINPUT = ""
            IF FILEBROWSERMODE THEN FILEPATH = ORIGINALFILEPATH
            INPUTFINISHED = TRUE
        ELSEIF LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASCBACKSPACE THEN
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
        ELSEIF (LEN(INPUTKEY) = 1 AND ASC(INPUTKEY) = ASCTAB) OR _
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
        ELSEIF LEN(INPUTKEY) = 1 ANDALSO ASC(INPUTKEY) >= ASCSPACE ANDALSO _
               ASC(INPUTKEY) <> ASCDELETE THEN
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
                                           ALLOWANYFILETYPE, REDRAWPROMPT, CHR(ASCTAB), _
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
'                                                               CONFIRM WITH YES/NO SCROLLBOX
'--------------------------------------------------------------------------------------------------
FUNCTION CONFIRMYESNO(BYVAL MESSAGE AS STRING) AS BOOLEAN
    DIM CHOICES(1) AS STRING
    CHOICES(0) = "NO"
    CHOICES(1) = "YES"
    DIM BOXWIDTH AS INTEGER = 5
    DIM BOXHEIGHT AS INTEGER = 2
    DIM PROMPTDISPLAY AS STRING = LEFT(MESSAGE, SCREENCOLS - BOXWIDTH)
    DIM BOXCOL AS INTEGER = LEN(PROMPTDISPLAY) + 1
    DIM BOXROW AS INTEGER = SCREENROWS - BOXHEIGHT
    DIM SELECTEDINDEX AS INTEGER
    DIM INPUTTEXT AS STRING = CHOICES(SELECTEDINDEX)
    DO
        SETCURSORTOSTATUSBAR()
        COLOR STATUSBARFG, STATUSBARBG
        PRINT SPACE(SCREENCOLS);
        SETCURSORTOSTATUSBAR()
        PRINT PROMPTDISPLAY;
        COLOR PROMPTINPUTFG, PROMPTINPUTBG
        PRINT SPACE(BOXWIDTH);
        LOCATE SCREENROWS, LEN(PROMPTDISPLAY) + 2, 1
        PRINT INPUTTEXT;
        DIM SELECTEDITEMNAME AS STRING
        DIM FOLLOWUPKEY AS STRING
        SCROLLBOX(BOXROW, BOXCOL, BOXWIDTH, BOXHEIGHT, CHOICES(), _
                  SELECTEDITEMNAME, FOLLOWUPKEY, INPUTTEXT, 1, SELECTEDINDEX, _
                  LEN(PROMPTDISPLAY) + 2, BOXWIDTH - 2, TRUE, FALSE, FALSE, TRUE)
        IF SELECTEDITEMNAME <> "" THEN
            COLOR NORMALFG, NORMALBG
            REDRAWALL()
            RETURN UCASE(SELECTEDITEMNAME) = "YES"
        END IF
        IF LEN(FOLLOWUPKEY) <> 2 THEN EXIT DO
        IF UCASE(INPUTTEXT) = "YES" THEN SELECTEDINDEX = 1 ELSE SELECTEDINDEX = 0
        SELECT CASE ASC(RIGHT(FOLLOWUPKEY, 1))
            CASE SCLEFT
                SELECTEDINDEX -= 1
            CASE SCRIGHT
                SELECTEDINDEX += 1
            CASE ELSE
                EXIT DO
        END SELECT
        IF SELECTEDINDEX < LBOUND(CHOICES) THEN SELECTEDINDEX = UBOUND(CHOICES)
        IF SELECTEDINDEX > UBOUND(CHOICES) THEN SELECTEDINDEX = LBOUND(CHOICES)
        INPUTTEXT = CHOICES(SELECTEDINDEX)
    LOOP
    COLOR NORMALFG, NORMALBG
    REDRAWALL()
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                               SHOW FILE ERROR
'--------------------------------------------------------------------------------------------------
SUB SHOWFILEERROR(BYVAL MESSAGE AS STRING)                                                         ' STATUS BAR ERROR, KEY ACKNOWLEDGES
    MESSAGEBEEP(MB_ICONEXCLAMATION)
    DRAWWAITSTATUS(LEFT(MESSAGE, SCREENCOLS - 22) & "  (PRESS ANY KEY)")
    FLUSHCONSOLEINPUTBUFFER(CONSOLEINPUTHANDLE)
    DO WHILE LEN(INKEY) > 0 : LOOP
    DO
        SLEEP 10
    LOOP UNTIL LEN(INKEY) > 0
    FLUSHCONSOLEINPUTBUFFER(CONSOLEINPUTHANDLE)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                             GET FILE ENCODING
'--------------------------------------------------------------------------------------------------
FUNCTION GETFILEENCODING(ABSPATH AS STRING) AS STRING
    IF ABSPATH = "" THEN RETURN FILEENCODING                ' NO FILENAME PROVIDED, RETURN DEFAULT
    DIM FILEHANDLE AS INTEGER = FREEFILE
    IF OPEN(ABSPATH FOR BINARY ACCESS READ AS #FILEHANDLE) <> 0 THEN RETURN ""
    DIM SAMPLELENGTH AS INTEGER = LOF(FILEHANDLE)                                                  ' SAMPLE FOR BOM AND BINARY CHECK
    IF SAMPLELENGTH > 8192 THEN SAMPLELENGTH = 8192
    DIM SAMPLE AS STRING = SPACE(SAMPLELENGTH)
    IF SAMPLELENGTH > 0 THEN GET #FILEHANDLE, , SAMPLE
    CLOSE #FILEHANDLE
    DIM BOM AS STRING = LEFT(SAMPLE, 4)                                                            ' BOM IS AT MOST 4 BYTES
    DIM DETECTEDENCODING AS STRING
    IF LEN(BOM) >= 3 ANDALSO _
       BOM[0] = UTF8BOMBYTE1 AND BOM[1] = UTF8BOMBYTE2 AND BOM[2] = UTF8BOMBYTE3 THEN
        DETECTEDENCODING = "UTF-8"                          ' FOUND UTF-8,  UPDATE FOR STATUS BAR
    ELSEIF LEN(BOM) >= 4 ANDALSO _
      ((BOM[0] = UTF16LEBOMBYTE1 AND BOM[1] = UTF16LEBOMBYTE2 AND _
        BOM[2] = UTFBOMZEROBYTE AND BOM[3] = UTFBOMZEROBYTE) OR _
       (BOM[0] = UTFBOMZEROBYTE AND BOM[1] = UTFBOMZEROBYTE AND _
        BOM[2] = UTF16BEBOMBYTE1 AND BOM[3] = UTF16BEBOMBYTE2)) THEN
        DETECTEDENCODING = "UTF-32"                         ' FOUND UTF-32, UPDATE FOR STATUS BAR
    ELSEIF LEN(BOM) >= 2 ANDALSO _
           BOM[0] = UTF16LEBOMBYTE1 AND BOM[1] = UTF16LEBOMBYTE2 THEN
        DETECTEDENCODING = "UTF-16"                         ' FOUND UTF-16, UPDATE FOR STATUS BAR
    ELSE
        IF INSTR(SAMPLE, CHR(ASCNUL)) > 0 THEN RETURN ""                                           ' NUL BYTE MEANS NO READABLE TEXT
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
    FILEENCODING = "ASCII" : FILEPATH = CURDIR : FILENAME = "" : FILECHANGED = FALSE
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
    EDITHISTORYDIRTY = TRUE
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
    IF BLOCKSELECTIONPRIMED THEN
        BUFFERROW = SELANCHORROW
        BUFFERCOL = SELANCHORCOL
        TARGETCOL = BUFFERCOL
        CLEARSELECTION()
        SELECTMODE = "LIN"
    END IF
    RETURN CAPTUREBUFFERSTATE(OPENBUFFERS(ACTIVEBUFFERINDEX))
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      PARK ACTIVE BUFFER ARRAYS
'--------------------------------------------------------------------------------------------------
FUNCTION PARKACTIVEBUFFER() AS BOOLEAN
    IF NOT CAPTUREACTIVEBUFFER() THEN RETURN FALSE
    SWAPBUFFERSTATEARRAYS(OPENBUFFERS(ACTIVEBUFFERINDEX))
    RETURN TRUE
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
    DIM SOURCEBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    IF NOT PARKACTIVEBUFFER() THEN RETURN FALSE
    IF NOT RESTOREBUFFERINDEX(BUFFERINDEX) THEN
        RESTOREBUFFERINDEX(SOURCEBUFFERINDEX)
        RETURN FALSE
    END IF
    REDRAWALL()
    RETURN TRUE
END FUNCTION

DECLARE FUNCTION CLOSECURRENTBUFFER() AS BOOLEAN

'--------------------------------------------------------------------------------------------------
'                                                               BUILD LIVE BUFFER SWITCHER DATA
'--------------------------------------------------------------------------------------------------
SUB BUILDBUFFERLISTDATA(DISPLAYORDER() AS INTEGER, ITEMS() AS STRING, _
                        BYREF ACTIVEDISPLAYPOSITION AS INTEGER, BYREF BOXWIDTH AS INTEGER, _
                        BYREF BOXHEIGHT AS INTEGER, BYREF BOXROW AS INTEGER, _
                        BYREF BOXCOL AS INTEGER, BYREF DISPLAYCOUNT AS INTEGER)
    BUILDBUFFERDISPLAYORDER(DISPLAYORDER(), DISPLAYCOUNT)
    IF DISPLAYCOUNT > 0 THEN REDIM ITEMS(DISPLAYCOUNT - 1) ELSE REDIM ITEMS(0)
    BOXWIDTH = 20
    ACTIVEDISPLAYPOSITION = 0
    DIM INDICATORBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
    FOR DISPLAYPOSITION AS INTEGER = 0 TO DISPLAYCOUNT - 1
        DIM BUFFERINDEX AS INTEGER = DISPLAYORDER(DISPLAYPOSITION)
        IF BUFFERINDEX = INDICATORBUFFERINDEX THEN ACTIVEDISPLAYPOSITION = DISPLAYPOSITION
        DIM DISPLAYNAME AS STRING = OPENBUFFERS(BUFFERINDEX).FILENAME
        IF DISPLAYNAME = "" THEN DISPLAYNAME = "UNNAMED"
        ITEMS(DISPLAYPOSITION) = LTRIM(STR(DISPLAYPOSITION + 1)) & ":" & DISPLAYNAME
        IF OPENBUFFERS(BUFFERINDEX).FILENAME <> "" THEN _
            ITEMS(DISPLAYPOSITION) &= " - " & OPENBUFFERS(BUFFERINDEX).FILEPATH
        IF OPENBUFFERS(BUFFERINDEX).FILECHANGED THEN ITEMS(DISPLAYPOSITION) &= " [UNSAVED]"
        IF LEN(ITEMS(DISPLAYPOSITION)) + 2 > BOXWIDTH THEN _
            BOXWIDTH = LEN(ITEMS(DISPLAYPOSITION)) + 2
    NEXT DISPLAYPOSITION
    IF BOXWIDTH > SCREENCOLS THEN BOXWIDTH = SCREENCOLS
    BOXHEIGHT = DISPLAYCOUNT
    IF BOXHEIGHT > SCREENROWS - 2 THEN BOXHEIGHT = SCREENROWS - 2
    IF BOXHEIGHT < 1 THEN BOXHEIGHT = 1
    BOXCOL = SCREENCOLS - BOXWIDTH + 1
    BOXROW = SCREENROWS - BOXHEIGHT
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                     SHOW LIVE BUFFER SWITCHER
'--------------------------------------------------------------------------------------------------
FUNCTION SHOWBUFFERLIST(BYVAL DIRECTION AS INTEGER, BYREF EXITREQUESTED AS BOOLEAN) AS BOOLEAN
    EXITREQUESTED = FALSE
    IF NOT ACTIVEBUFFERISVALID() THEN RETURN FALSE
    DIM DISPLAYORDER() AS INTEGER
    DIM ITEMS() AS STRING
    DIM BOXWIDTH AS INTEGER
    DIM BOXHEIGHT AS INTEGER
    DIM BOXROW AS INTEGER
    DIM BOXCOL AS INTEGER
    DIM ACTIVEDISPLAYPOSITION AS INTEGER
    DIM DISPLAYCOUNT AS INTEGER
    BUILDBUFFERLISTDATA(DISPLAYORDER(), ITEMS(), ACTIVEDISPLAYPOSITION, BOXWIDTH, _
                        BOXHEIGHT, BOXROW, BOXCOL, DISPLAYCOUNT)
    IF DISPLAYCOUNT < 2 THEN RETURN FALSE
    DIM SELECTEDITEM AS INTEGER = ACTIVEDISPLAYPOSITION + DIRECTION
    IF SELECTEDITEM < 0 THEN SELECTEDITEM = DISPLAYCOUNT - 1
    IF SELECTEDITEM >= DISPLAYCOUNT THEN SELECTEDITEM = 0
    CTRLHOTKEYPREVIEWACTIVE = FALSE
    IF NOT SWITCHBUFFERINDEX(DISPLAYORDER(SELECTEDITEM)) THEN
        DRAWSTATUSBAR()
        RETURN FALSE
    END IF
    DIM FIRSTVISIBLE AS INTEGER
    IF SELECTEDITEM >= BOXHEIGHT THEN FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
    KEYCANTRIGGER(SCTAB, TRUE)
    KEYCANTRIGGER(SCTAB)
    DIM REDRAWBOX AS BOOLEAN = TRUE
    DO WHILE MULTIKEY(SCCONTROL)
        IF REDRAWBOX THEN
            DRAWSCROLLBOX(BOXROW, BOXCOL, BOXWIDTH, BOXHEIGHT, _
                          FIRSTVISIBLE, SELECTEDITEM, ITEMS())
            REDRAWBOX = FALSE
        END IF
        DIM TABDOWN AS BOOLEAN = (MULTIKEY(SCTAB) <> 0)
        DIM TABALLOWED AS BOOLEAN = KEYCANTRIGGER(SCTAB, NOT TABDOWN)
        IF TABDOWN ANDALSO TABALLOWED THEN
            DIRECTION = IIF(MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT), -1, 1)
            DIM NEXTITEM AS INTEGER = SELECTEDITEM + DIRECTION
            IF NEXTITEM < 0 THEN NEXTITEM = DISPLAYCOUNT - 1
            IF NEXTITEM >= DISPLAYCOUNT THEN NEXTITEM = 0
            IF SWITCHBUFFERINDEX(DISPLAYORDER(NEXTITEM)) THEN
                SELECTEDITEM = NEXTITEM
                IF SELECTEDITEM < FIRSTVISIBLE THEN FIRSTVISIBLE = SELECTEDITEM
                IF SELECTEDITEM > FIRSTVISIBLE + BOXHEIGHT - 1 THEN _
                    FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
                REDRAWBOX = TRUE
            END IF
        END IF
        DIM QDOWN AS BOOLEAN = (MULTIKEY(SCQ) <> 0)
        DIM QALLOWED AS BOOLEAN = KEYCANTRIGGER(SCQ, NOT QDOWN, FALSE)
        IF QDOWN ANDALSO QALLOWED THEN
            DIM PREVIOUSBUFFERCOUNT AS INTEGER = OPENBUFFERCOUNT
            IF CLOSECURRENTBUFFER() THEN
                EXITREQUESTED = TRUE
                FLUSHCONSOLEINPUTBUFFER(CONSOLEINPUTHANDLE)
                RETURN TRUE
            END IF
            IF OPENBUFFERCOUNT < PREVIOUSBUFFERCOUNT THEN
                BUILDBUFFERLISTDATA(DISPLAYORDER(), ITEMS(), ACTIVEDISPLAYPOSITION, BOXWIDTH, _
                                    BOXHEIGHT, BOXROW, BOXCOL, DISPLAYCOUNT)
                SELECTEDITEM = ACTIVEDISPLAYPOSITION
                FIRSTVISIBLE = 0
                IF SELECTEDITEM >= BOXHEIGHT THEN FIRSTVISIBLE = SELECTEDITEM - BOXHEIGHT + 1
            ELSE
                REDRAWALL()
            END IF
            REDRAWBOX = TRUE
        END IF
        DIM DISCARDEDKEY AS STRING = INKEY
        SLEEP 10
    LOOP
    FLUSHCONSOLEINPUTBUFFER(CONSOLEINPUTHANDLE)
    REDRAWALL()
    RETURN TRUE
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
            TABPOS = INSTR(TABSEARCHSTART, RESULT(ROW), CHR(ASCTAB))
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
        IF NOT CONFIRMYESNO("  DISCARD UNSAVED CHANGES AND CONTINUE? ") THEN RETURN FALSE
    END IF
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                      NEW FILE
'--------------------------------------------------------------------------------------------------
FUNCTION NEWFILE() AS BOOLEAN
    DIM ORIGINALBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    IF ACTIVEBUFFERISVALID() THEN
        IF NOT PARKACTIVEBUFFER() THEN RETURN FALSE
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
'                                                                    HAS WRITABLE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION HASWRITABLEBUFFER() AS BOOLEAN
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF BUFFERINDEX = ACTIVEBUFFERINDEX THEN
            IF NOT BUFFERREADONLY THEN RETURN TRUE
        ELSEIF NOT OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY THEN
            RETURN TRUE
        END IF
    NEXT BUFFERINDEX
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 ENSURE WRITABLE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION ENSUREWRITABLEBUFFER() AS BOOLEAN
    IF HASWRITABLEBUFFER() THEN RETURN TRUE
    RETURN NEWFILE()
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                     LOAD FILE
'--------------------------------------------------------------------------------------------------
FUNCTION LOADFILE(PATHNAME AS STRING = "", _
                  BYVAL OPENINNEWBUFFER AS BOOLEAN = FALSE, _
                  BYVAL ALLOWANYFILETYPE AS BOOLEAN = FALSE, _
                  BYVAL READONLYBUFFER AS BOOLEAN = FALSE) AS BOOLEAN
    IF ACTIVEBUFFERISVALID() ANDALSO BUFFERREADONLY THEN OPENINNEWBUFFER = TRUE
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
            DIM ERRORNAME AS STRING = MID(ABSPATH, INSTRREV(ABSPATH, "\") + 1)
            SHOWFILEERROR("CANNOT OPEN " & ERRORNAME & ": NOT A READABLE TEXT FILE")
            IF ACTIVEBUFFERISVALID() THEN REDRAWALL()
            RETURN FALSE
        END IF
    ELSE
        REDIM LOADEDTEXT(0)
        LOADEDTEXT(0) = ""
        LOADEDENCODING = "ASCII"
    END IF
    DIM ORIGINALBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    IF (OPENINNEWBUFFER OR NOT ACTIVEBUFFERISVALID()) ANDALSO ACTIVEBUFFERISVALID() THEN
        IF NOT PARKACTIVEBUFFER() THEN RETURN FALSE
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
        IF DISPLAYITEM[CHARACTERINDEX] = ASCSLASH THEN _
            DISPLAYITEM[CHARACTERINDEX] = ASCBACKSLASH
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
    IF LEN(TEXT) > 7 AND INSTR(" " & CHR(ASCTAB), MID(TEXT, 8, 1)) = 0 THEN RETURN ""
    TEXT = LTRIM(MID(TEXT, 8))
    IF UCASE(LEFT(TEXT, 4)) = "ONCE" AND _
       (LEN(TEXT) = 4 OR INSTR(" " & CHR(ASCTAB), MID(TEXT, 5, 1)) > 0) THEN _
        TEXT = LTRIM(MID(TEXT, 5))
    IF LEFT(TEXT, 1) <> CHR(ASCQUOTES) THEN RETURN ""
    DIM CLOSINGQUOTE AS INTEGER = INSTR(2, TEXT, CHR(ASCQUOTES))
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
        COPYSTRINGARRAY(OPENBUFFERS(BUFFERINDEX).TEXTROWARRAY(), RESULT())
        RETURN TRUE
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
    DIM FAILUREKEY AS STRING = UCASE(SOURCEDIRECTORY) & CHR(ASCSTARTOFHEADING) & UCASE(INCLUDENAME)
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
'                                                               FINISH INCLUDE CACHE COMMAND
'--------------------------------------------------------------------------------------------------
SUB FINISHINCLUDECACHECOMMAND()
    DIM PRESERVECONTROLPREVIEW AS BOOLEAN = _
        CTRLHOTKEYPREVIEWENABLED ANDALSO (MULTIKEY(SCCONTROL) <> 0)
    DRAININCLUDECACHEKEYS(PRESERVECONTROLPREVIEW)
    CTRLHOTKEYPREVIEWACTIVE = FALSE
    IF PRESERVECONTROLPREVIEW THEN
        IF MULTIKEY(SCCONTROL) <> 0 ANDALSO BUFFERREADONLY = FALSE THEN _
            CTRLHOTKEYPREVIEWACTIVE = TRUE
    END IF
    REDRAWALL()
    IF CTRLHOTKEYPREVIEWACTIVE THEN DRAWSTATUSBAR()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                 REBUILD IDENTIFIER CACHE FILE
'--------------------------------------------------------------------------------------------------
SUB REBUILDIDENTIFIERCACHEFILE()
    IF NOT SYNTAXHIGHLIGHTINGENABLED() THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        FINISHINCLUDECACHECOMMAND()
        EXIT SUB
    END IF
    IF IDENTIFIERCACHESYNCPENDING THEN SYNCHRONIZEACTIVEIDENTIFIERCACHE()
    DIM CACHEFILEEXISTED AS BOOLEAN = FILEPATHISFILE(IDENTIFIERCACHEFILEPATH())
    IF NOT LOADIDENTIFIERCACHEFILE() ANDALSO CACHEFILEEXISTED THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        FINISHINCLUDECACHECOMMAND()
        EXIT SUB
    END IF
    DIM SIGNATURE AS STRING = CURRENTDIRECTINCLUDESIGNATURE()
    IF NOT COLLECTANDPERSISTACTIVEIDENTIFIERCACHE(SIGNATURE) THEN _
        MESSAGEBEEP(MB_ICONEXCLAMATION)
    IF IDENTIFIERCOMPLETIONENABLED THEN
        INVALIDATEACTIVEIDENTIFIERCOLLECTION()
        REBUILDKNOWNIDENTIFIERSATCURSOR()
    ELSE
        KNOWNIDENTIFIERSINITIALIZED = FALSE
        KNOWNIDENTIFIERSBUFFERID = 0
        KNOWNIDENTIFIERSLASTDECLARATIONROW = -2
        INVALIDATESYNTAXCACHE()
    END IF
    INCLUDEIDENTIFIERCOLLECTIONPENDING = FALSE
    FINISHINCLUDECACHECOMMAND()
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
                    SWITCHBUFFERINDEX(BUFFERINDEX)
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
        IF NOT CONFIRMYESNO("  OVERWRITE EXISTING FILE? ") THEN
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
    DIM ORIGINALBUFFERINDEX AS INTEGER = ACTIVEBUFFERINDEX
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY THEN CONTINUE FOR
        IF NOT SWITCHBUFFERINDEX(BUFFERINDEX) THEN
            SWITCHBUFFERINDEX(ORIGINALBUFFERINDEX)
            RETURN FALSE
        END IF
        REDRAWALL()
        IF NOT SAVEFILE() THEN
            SWITCHBUFFERINDEX(ORIGINALBUFFERINDEX)
            REDRAWALL()
            RETURN FALSE
        END IF
    NEXT BUFFERINDEX
    IF NOT SWITCHBUFFERINDEX(ORIGINALBUFFERINDEX) THEN RETURN FALSE
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   QUOTE COMMAND-LINE ARGUMENT
'--------------------------------------------------------------------------------------------------
FUNCTION QUOTECOMMANDARGUMENT(BYREF ARGUMENT AS STRING) AS STRING
    RETURN CHR(ASCQUOTES) & ARGUMENT & CHR(ASCQUOTES)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                        FORMAT COMMAND PROGRAM
'--------------------------------------------------------------------------------------------------
FUNCTION FORMATCOMMANDPROGRAM(BYREF PROGRAM AS STRING) AS STRING
    RETURN "powershell.exe -NoProfile -Command ^& " & _
           QUOTECOMMANDARGUMENT(PROGRAM)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                     PARSE COMPILER ERROR LINE
'--------------------------------------------------------------------------------------------------
FUNCTION PARSECOMPILERERRORLINE(BYREF DIAGNOSTICLINE AS STRING, _
                                BYREF SOURCEFILE AS STRING, _
                                BYREF ERRORROW AS INTEGER, _
                                BYREF ERRORMESSAGE AS STRING) AS BOOLEAN
    DIM DIAGNOSTICKEY AS STRING = UCASE(DIAGNOSTICLINE)
    DIM ERRORPOSITION AS INTEGER = INSTR(DIAGNOSTICKEY, ") ERROR ")
    IF ERRORPOSITION = 0 THEN ERRORPOSITION = INSTR(DIAGNOSTICKEY, ") WARNING ")                     ' WARNINGS JUMP TOO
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
                SOURCEFILE = TRIM(LEFT(DIAGNOSTICLINE, OPENPOSITION - 1))                              ' FILE NAME FOR THE JUMP
                RETURN SOURCEFILE <> ""
            END IF
        END IF
    END IF
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                              SPLIT LOG OUTPUT
'--------------------------------------------------------------------------------------------------
SUB SPLITLOGOUTPUT(BYREF LOGOUTPUT AS STRING, OUTPUTLINES() AS STRING, _
                   BYREF OUTPUTLINECOUNT AS INTEGER)
    OUTPUTLINECOUNT = 0
    REDIM OUTPUTLINES(0)
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(LOGOUTPUT)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, LOGOUTPUT, CHR(ASCLINEFEED))
        IF LINEEND = 0 THEN LINEEND = LEN(LOGOUTPUT) + 1
        IF LOGOUTPUT[LINESTART - 1] <> LOGHIDDENMARK THEN                                           ' COLLAPSED INCLUDE LINES STAY OUT
            IF OUTPUTLINECOUNT > 0 THEN REDIM PRESERVE OUTPUTLINES(OUTPUTLINECOUNT)
            OUTPUTLINES(OUTPUTLINECOUNT) = _
                RTRIM(MID(LOGOUTPUT, LINESTART, LINEEND - LINESTART), CHR(ASCENTER))
            OUTPUTLINECOUNT += 1
        END IF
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
'                                                                             UPDATE LOG BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION UPDATELOGBUFFER() AS BOOLEAN
    DIM OUTPUTLINES() AS STRING
    DIM OUTPUTLINECOUNT AS INTEGER
    SPLITLOGOUTPUT(LASTLOGOUTPUT, OUTPUTLINES(), OUTPUTLINECOUNT)
    IF OUTPUTLINECOUNT = 0 THEN
        REDIM OUTPUTLINES(0)
        OUTPUTLINES(0) = ""
        OUTPUTLINECOUNT = 1
    END IF
    DIM LOGBUFFERINDEX AS INTEGER = FINDCOMPILERLOGBUFFER()
    IF LOGBUFFERINDEX >= 0 THEN
        IF LOGBUFFERINDEX = ACTIVEBUFFERINDEX THEN
            REDIM BUFFERTEXT(OUTPUTLINECOUNT - 1)
            FOR LINEINDEX AS INTEGER = 0 TO OUTPUTLINECOUNT - 1
                BUFFERTEXT(LINEINDEX) = OUTPUTLINES(LINEINDEX)
            NEXT LINEINDEX
            FILEENCODING = "ASCII"
            FILECHANGED = FALSE
            BUFFERREADONLY = TRUE
            BUFFERTOP = 0 : BUFFERLEFT = 0
            BUFFERROW = 0 : BUFFERCOL = 0 : TARGETCOL = 0
            SELECTING = FALSE : SELECTLINE = FALSE : SELECTCHANGED = FALSE
            SELECTTOP = 0 : SELECTLEFT = 0 : SELECTBOTTOM = 0 : SELECTRIGHT = 0
            SELANCHORROW = 0 : SELANCHORCOL = 0
            INVALIDATESYNTAXCACHE()
            RETURN CAPTUREACTIVEBUFFER()
        END IF
        COPYSTRINGARRAY(OUTPUTLINES(), OPENBUFFERS(LOGBUFFERINDEX).TEXTROWARRAY())
        REDIM (OPENBUFFERS(LOGBUFFERINDEX).SYNTAXSTYLEROWARRAY)(0)
        OPENBUFFERS(LOGBUFFERINDEX).SYNTAXSTYLEROWARRAY(0) = ""
        REDIM (OPENBUFFERS(LOGBUFFERINDEX).BRACKETPAIRARRAY)(0)
        WITH OPENBUFFERS(LOGBUFFERINDEX)
            .CACHEDBRACKETPAIRCOUNT = 0
            .SYNTAXCACHEVALID = FALSE
            .FILEENCODING = "ASCII"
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
        IF NOT PARKACTIVEBUFFER() THEN RETURN FALSE
    END IF
    RESETBUFFERWORKINGSTATE()
    REDIM BUFFERTEXT(OUTPUTLINECOUNT - 1)
    FOR LINEINDEX AS INTEGER = 0 TO OUTPUTLINECOUNT - 1
        BUFFERTEXT(LINEINDEX) = OUTPUTLINES(LINEINDEX)
    NEXT LINEINDEX
    FILEPATH = ""
    FILENAME = "EXECUTION LOG"
    FILEENCODING = "ASCII"
    BUFFERREADONLY = TRUE
    IF NOT APPENDCURRENTBUFFER() THEN
        IF ORIGINALBUFFERINDEX >= 0 THEN RESTOREBUFFERINDEX(ORIGINALBUFFERINDEX)
        RETURN FALSE
    END IF
    COMPILERLOGBUFFERID = ACTIVEBUFFERID()
    IF ORIGINALBUFFERINDEX >= 0 THEN
        IF NOT SWITCHBUFFERINDEX(ORIGINALBUFFERINDEX) THEN RETURN FALSE
    END IF
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                       OPEN EXECUTION LOG PAGE
'--------------------------------------------------------------------------------------------------
FUNCTION OPENCOMPILERLOG(BYVAL REMEMBERORIGIN AS BOOLEAN = FALSE) AS BOOLEAN
    DIM LOGBUFFERINDEX AS INTEGER = FINDCOMPILERLOGBUFFER()
    IF LOGBUFFERINDEX < 0 THEN
        IF NOT UPDATELOGBUFFER() THEN RETURN FALSE
        LOGBUFFERINDEX = FINDCOMPILERLOGBUFFER()
    END IF
    IF LOGBUFFERINDEX < 0 THEN RETURN FALSE
    IF REMEMBERORIGIN ANDALSO LOGBUFFERINDEX <> ACTIVEBUFFERINDEX THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
        IF ORIGINBUFFERINDEX >= 0 THEN _
            LOGTOGGLEORIGINBUFFERID = OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERID
    END IF
    RETURN SWITCHBUFFERINDEX(LOGBUFFERINDEX)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   TOGGLE EXECUTION LOG PAGE
'--------------------------------------------------------------------------------------------------
FUNCTION TOGGLECOMPILERLOG() AS BOOLEAN
    DIM LOGBUFFERINDEX AS INTEGER = FINDCOMPILERLOGBUFFER()
    IF LOGBUFFERINDEX >= 0 ANDALSO LOGBUFFERINDEX = ACTIVEBUFFERINDEX THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = FINDBUFFERBYID(LOGTOGGLEORIGINBUFFERID)
        IF ORIGINBUFFERINDEX < 0 THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            RETURN FALSE
        END IF
        LOGTOGGLEORIGINBUFFERID = 0
        RETURN SWITCHBUFFERINDEX(ORIGINBUFFERINDEX)
    END IF
    RETURN OPENCOMPILERLOG(TRUE)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                          APPEND LOG LINE TEXT
'--------------------------------------------------------------------------------------------------
SUB APPENDLOGTEXT(BYREF TEXT AS STRING, BYVAL STARTNEWLINE AS BOOLEAN = FALSE)
    IF STARTNEWLINE ANDALSO LEN(LASTLOGOUTPUT) > 0 ANDALSO _
       RIGHT(LASTLOGOUTPUT, 1) <> CHR(ASCLINEFEED) THEN LASTLOGOUTPUT &= CHR(ASCLINEFEED)             ' HEADERS START A LINE
    DIM CLEANTEXT AS STRING = TEXT
    DIM RETURNPOSITION AS INTEGER = INSTR(CLEANTEXT, CHR(ASCENTER))
    DO WHILE RETURNPOSITION > 0
        CLEANTEXT = LEFT(CLEANTEXT, RETURNPOSITION - 1) & MID(CLEANTEXT, RETURNPOSITION + 1)
        RETURNPOSITION = INSTR(RETURNPOSITION, CLEANTEXT, CHR(ASCENTER))
    LOOP
    LASTLOGOUTPUT &= CLEANTEXT
    IF STARTNEWLINE THEN LASTLOGOUTPUT &= CHR(ASCLINEFEED)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                       REFRESH EXECUTION LOG
'--------------------------------------------------------------------------------------------------
SUB REFRESHLOGPAGE()
    UPDATELOGBUFFER()
    IF ACTIVEBUFFERINDEX >= 0 ANDALSO FINDCOMPILERLOGBUFFER() = ACTIVEBUFFERINDEX THEN
        SCROLLTO(UBOUND(BUFFERTEXT) - VISIBLEROWS + 1, UBOUND(BUFFERTEXT))                          ' FOLLOW THE NEWEST LINE
        CAPTUREACTIVEBUFFER()
    END IF
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          DESCRIBE EXIT CODE
'--------------------------------------------------------------------------------------------------
FUNCTION DESCRIBEEXITCODE(BYVAL EXITCODE AS ULONG) AS STRING
    SELECT CASE EXITCODE
        CASE &HC0000005UL : RETURN "ACCESS VIOLATION (INVALID MEMORY ACCESS)"
        CASE &HC00000FDUL : RETURN "STACK OVERFLOW"
        CASE &HC0000094UL : RETURN "INTEGER DIVISION BY ZERO"
        CASE &HC000008CUL : RETURN "ARRAY BOUNDS EXCEEDED"
        CASE &HC000001DUL : RETURN "ILLEGAL INSTRUCTION"
        CASE &HC0000096UL : RETURN "PRIVILEGED INSTRUCTION"
        CASE &HC0000409UL : RETURN "STACK BUFFER OVERRUN (FAST FAIL)"
        CASE &HC0000135UL : RETURN "DLL NOT FOUND"
        CASE &HC0000142UL : RETURN "DLL INITIALIZATION FAILED"
        CASE &HC000013AUL : RETURN "TERMINATED BY CTRL+C"
        CASE &H80000003UL : RETURN "BREAKPOINT"
    END SELECT
    RETURN ""
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    COMPILER STEP TABLE HELPERS
'--------------------------------------------------------------------------------------------------
FUNCTION FIRSTQUOTEDTEXT(BYREF TEXT AS STRING) AS STRING
    DIM OPENQUOTE AS INTEGER = INSTR(TEXT, CHR(ASCQUOTES))
    IF OPENQUOTE = 0 THEN RETURN ""
    DIM CLOSEQUOTE AS INTEGER = INSTR(OPENQUOTE + 1, TEXT, CHR(ASCQUOTES))
    IF CLOSEQUOTE = 0 THEN RETURN ""
    RETURN MID(TEXT, OPENQUOTE + 1, CLOSEQUOTE - OPENQUOTE - 1)
END FUNCTION

FUNCTION LASTQUOTEDTEXT(BYREF TEXT AS STRING) AS STRING
    DIM CLOSEQUOTE AS INTEGER = INSTRREV(TEXT, CHR(ASCQUOTES))
    IF CLOSEQUOTE < 2 THEN RETURN ""
    DIM OPENQUOTE AS INTEGER = INSTRREV(TEXT, CHR(ASCQUOTES), CLOSEQUOTE - 1)
    IF OPENQUOTE = 0 THEN RETURN ""
    RETURN MID(TEXT, OPENQUOTE + 1, CLOSEQUOTE - OPENQUOTE - 1)
END FUNCTION

FUNCTION PATHFILENAME(BYREF PATHTEXT AS STRING) AS STRING
    DIM SEPARATOR AS INTEGER = INSTRREV(PATHTEXT, "\")
    IF INSTRREV(PATHTEXT, "/") > SEPARATOR THEN SEPARATOR = INSTRREV(PATHTEXT, "/")
    RETURN MID(PATHTEXT, SEPARATOR + 1)
END FUNCTION

FUNCTION STEPCOLUMN(BYREF TEXT AS STRING, BYVAL COLUMNWIDTH AS INTEGER) AS STRING
    IF LEN(TEXT) >= COLUMNWIDTH THEN RETURN TEXT & " "
    RETURN TEXT & SPACE(COLUMNWIDTH - LEN(TEXT))
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    PARSE VERBOSE COMPILER STEP
'--------------------------------------------------------------------------------------------------
FUNCTION PARSECOMPILERSTEP(BYREF LINETEXT AS STRING, BYREF ROWTEXT AS STRING) AS BOOLEAN
    DIM LABELEND AS INTEGER = INSTR(LINETEXT, ":")
    IF LABELEND < 7 ORELSE LABELEND > 13 ORELSE MID(LINETEXT, LABELEND + 1, 1) <> " " THEN RETURN FALSE
    DIM STAGE AS STRING
    DIM TOOL AS STRING
    DIM INPUTTEXT AS STRING
    DIM OUTPUTTEXT AS STRING
    DIM REST AS STRING = LTRIM(MID(LINETEXT, LABELEND + 1))
    SELECT CASE LEFT(LINETEXT, LABELEND - 1)
        CASE "compiling" : STAGE = "FBC"
        CASE "compiling C" : STAGE = "GCC"
        CASE "assembling" : STAGE = "AS"
        CASE "linking" : STAGE = "LD"
        CASE ELSE : RETURN FALSE
    END SELECT
    IF STAGE = "FBC" THEN
        TOOL = "fbc"
        DIM OUTPUTMARK AS INTEGER = INSTR(REST, " -o ")
        IF OUTPUTMARK = 0 THEN RETURN FALSE
        INPUTTEXT = LEFT(REST, OUTPUTMARK - 1)
        OUTPUTTEXT = MID(REST, OUTPUTMARK + 4)
        DIM MODULEMARK AS INTEGER = INSTR(OUTPUTTEXT, " (")
        IF MODULEMARK > 0 THEN OUTPUTTEXT = LEFT(OUTPUTTEXT, MODULEMARK - 1)
    ELSE
        DIM TOOLEND AS INTEGER = INSTR(REST, " -")
        TOOL = IIF(TOOLEND > 0, LEFT(REST, TOOLEND - 1), REST)
        TOOL = PATHFILENAME(TOOL)
        IF LCASE(RIGHT(TOOL, 4)) = ".exe" THEN TOOL = LEFT(TOOL, LEN(TOOL) - 4)
        IF STAGE = "LD" THEN
            DIM LINKMARK AS INTEGER = INSTR(REST, " -o ")
            IF LINKMARK = 0 THEN RETURN FALSE
            OUTPUTTEXT = FIRSTQUOTEDTEXT(MID(REST, LINKMARK + 4))
            DIM SCANPOS AS INTEGER = 1
            DO
                DIM OPENQUOTE AS INTEGER = INSTR(SCANPOS, REST, CHR(ASCQUOTES))
                IF OPENQUOTE = 0 THEN EXIT DO
                DIM CLOSEQUOTE AS INTEGER = INSTR(OPENQUOTE + 1, REST, CHR(ASCQUOTES))
                IF CLOSEQUOTE = 0 THEN EXIT DO
                DIM OBJECTTEXT AS STRING = MID(REST, OPENQUOTE + 1, CLOSEQUOTE - OPENQUOTE - 1)
                SCANPOS = CLOSEQUOTE + 1
                IF LCASE(RIGHT(OBJECTTEXT, 2)) = ".o" ANDALSO INSTR(OBJECTTEXT, "\") = 0 ANDALSO _
                   INSTR(OBJECTTEXT, "/") = 0 THEN INPUTTEXT &= IIF(INPUTTEXT = "", "", ", ") & OBJECTTEXT
            LOOP
        ELSE
            DIM COMPILEMARK AS INTEGER = INSTRREV(REST, " -o ")
            IF COMPILEMARK = 0 THEN RETURN FALSE
            OUTPUTTEXT = FIRSTQUOTEDTEXT(MID(REST, COMPILEMARK + 4))
            INPUTTEXT = LASTQUOTEDTEXT(LEFT(REST, COMPILEMARK - 1))
        END IF
    END IF
    ROWTEXT = STEPCOLUMN(STAGE, 10) & STEPCOLUMN(TOOL, 9) & STEPCOLUMN(PATHFILENAME(INPUTTEXT), 19) & _
              STEPCOLUMN(PATHFILENAME(OUTPUTTEXT), 19)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    FINISH STEP ROW WITH ELAPSED
'--------------------------------------------------------------------------------------------------
SUB FINISHSTEPROW(BYREF TIMEOFFSET AS INTEGER, BYVAL STARTTICK AS DWORD)
    IF TIMEOFFSET <= 0 THEN EXIT SUB
    DIM ELAPSED AS INTEGER = CINT(GETTICKCOUNT() - STARTTICK)
    DIM HUNDREDTHS AS INTEGER = (ELAPSED MOD 1000) \ 10
    DIM TIMETEXT AS STRING = (ELAPSED \ 1000) & "." & RIGHT("0" & HUNDREDTHS, 2) & " s"
    MID(LASTLOGOUTPUT, TIMEOFFSET, 8) = LEFT(TIMETEXT & SPACE(8), 8)
    TIMEOFFSET = 0
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    THROBBER FOR RUNNING STEP
'--------------------------------------------------------------------------------------------------
SUB TICKSTEPROW(BYVAL TIMEOFFSET AS INTEGER, BYVAL STARTTICK AS DWORD, BYREF LASTFRAME AS INTEGER, _
                BYREF CHANGED AS BOOLEAN)
    IF TIMEOFFSET <= 0 THEN EXIT SUB
    DIM ELAPSED AS INTEGER = CINT(GETTICKCOUNT() - STARTTICK)
    DIM FRAME AS INTEGER = ELAPSED \ 100
    IF FRAME = LASTFRAME THEN EXIT SUB
    LASTFRAME = FRAME
    DIM SPINNER AS STRING = MID("|/-\", (FRAME MOD 4) + 1, 1)
    DIM TIMETEXT AS STRING = SPINNER & " " & (ELAPSED \ 1000) & "." & ((ELAPSED MOD 1000) \ 100) & "s"
    MID(LASTLOGOUTPUT, TIMEOFFSET, 8) = LEFT(TIMETEXT & SPACE(8), 8)
    CHANGED = TRUE
END SUB

'--------------------------------------------------------------------------------------------------
'                                          RUN PROCESS AND STREAM ITS OUTPUT INTO EXECUTION LOG
'--------------------------------------------------------------------------------------------------
FUNCTION RUNLOGGEDPROCESS(BYREF COMMANDLINE AS STRING, BYREF WORKINGDIRECTORY AS STRING, _
                          BYREF EXITCODE AS ULONG, BYREF ABORTED AS BOOLEAN, _
                          BYVAL STEPTABLE AS BOOLEAN = FALSE, _
                          BYVAL HELDINCLUDES AS STRING PTR = 0, BYREF ROOTFILE AS STRING = "") AS BOOLEAN
    ABORTED = FALSE
    EXITCODE = 0
    DIM SECURITY AS SECURITY_ATTRIBUTES
    SECURITY.NLENGTH = SIZEOF(SECURITY_ATTRIBUTES)
    SECURITY.LPSECURITYDESCRIPTOR = NULL
    SECURITY.BINHERITHANDLE = TRUE
    DIM READHANDLE AS HANDLE
    DIM WRITEHANDLE AS HANDLE
    IF CREATEPIPE(@READHANDLE, @WRITEHANDLE, @SECURITY, 0) = 0 THEN RETURN FALSE
    SETHANDLEINFORMATION(READHANDLE, HANDLE_FLAG_INHERIT, 0)
    DIM NULLHANDLE AS HANDLE = CREATEFILEA("NUL", GENERIC_READ, _
        FILE_SHARE_READ OR FILE_SHARE_WRITE, @SECURITY, OPEN_EXISTING, 0, NULL)                     ' CHILD GETS NO KEYBOARD INPUT
    DIM STARTUP AS STARTUPINFOA
    STARTUP.CB = SIZEOF(STARTUPINFOA)
    STARTUP.DWFLAGS = STARTF_USESTDHANDLES
    STARTUP.HSTDINPUT = NULLHANDLE
    STARTUP.HSTDOUTPUT = WRITEHANDLE
    STARTUP.HSTDERROR = WRITEHANDLE
    DIM PROCESSINFO AS PROCESS_INFORMATION
    DIM COMMANDBUFFER AS STRING = COMMANDLINE
    DIM STARTED AS BOOLEAN = (CREATEPROCESSA(NULL, STRPTR(COMMANDBUFFER), NULL, NULL, TRUE, _
        CREATE_NO_WINDOW, NULL, STRPTR(WORKINGDIRECTORY), @STARTUP, @PROCESSINFO) <> 0)
    CLOSEHANDLE(WRITEHANDLE)
    IF NULLHANDLE <> INVALID_HANDLE_VALUE THEN CLOSEHANDLE(NULLHANDLE)
    IF NOT STARTED THEN
        CLOSEHANDLE(READHANDLE)
        RETURN FALSE
    END IF
    DIM CHUNK AS STRING = SPACE(4096)
    DIM LASTREFRESH AS DWORD = 0
    DIM PENDINGREFRESH AS BOOLEAN = FALSE
    DIM PROCESSDONE AS BOOLEAN = FALSE
    DIM PARTIALLINE AS STRING                                                                       ' STEP TABLE: INCOMPLETE LINE
    DIM STEPTIMEOFFSET AS INTEGER
    DIM STEPSTARTTICK AS DWORD
    DIM STEPHEADERSHOWN AS BOOLEAN
    DIM HELDTREESEEN AS BOOLEAN
    DIM THROBBERFRAME AS INTEGER = -1
    DO
        DIM AVAILABLEBYTES AS DWORD = 0
        PEEKNAMEDPIPE(READHANDLE, NULL, 0, NULL, @AVAILABLEBYTES, NULL)
        IF AVAILABLEBYTES > 0 THEN
            DIM BYTESREAD AS DWORD = 0
            IF READFILE(READHANDLE, STRPTR(CHUNK), 4096, @BYTESREAD, NULL) <> 0 ANDALSO _
               BYTESREAD > 0 THEN
                IF STEPTABLE THEN
                    PARTIALLINE &= LEFT(CHUNK, BYTESREAD)
                    DIM LINEBREAK AS INTEGER = INSTR(PARTIALLINE, CHR(ASCLINEFEED))
                    DO WHILE LINEBREAK > 0
                        DIM LINETEXT AS STRING = LEFT(PARTIALLINE, LINEBREAK - 1)
                        PARTIALLINE = MID(PARTIALLINE, LINEBREAK + 1)
                        IF RIGHT(LINETEXT, 1) = CHR(ASCENTER) THEN LINETEXT = LEFT(LINETEXT, LEN(LINETEXT) - 1)
                        DIM STEPROW AS STRING
                        IF PARSECOMPILERSTEP(LINETEXT, STEPROW) THEN
                            FINISHSTEPROW(STEPTIMEOFFSET, STEPSTARTTICK)
                            IF NOT STEPHEADERSHOWN THEN
                                APPENDLOGTEXT("", TRUE)                                             ' BLANK LINE BEFORE THE TABLE
                                APPENDLOGTEXT(STEPCOLUMN("STAGE", 10) & STEPCOLUMN("TOOL", 9) & _
                                              STEPCOLUMN("INPUT", 19) & STEPCOLUMN("OUTPUT", 19) & "TIME", TRUE)
                                APPENDLOGTEXT(STRING(10 + 9 + 19 + 19 + 8, "-"), TRUE)
                                STEPHEADERSHOWN = TRUE
                            END IF
                            IF LEN(LASTLOGOUTPUT) > 0 ANDALSO RIGHT(LASTLOGOUTPUT, 1) <> CHR(ASCLINEFEED) THEN _
                                LASTLOGOUTPUT &= CHR(ASCLINEFEED)
                            STEPTIMEOFFSET = LEN(LASTLOGOUTPUT) + LEN(STEPROW) + 1
                            LASTLOGOUTPUT &= STEPROW & "...     " & CHR(ASCLINEFEED)
                            STEPSTARTTICK = GETTICKCOUNT()
                        ELSEIF HELDINCLUDES <> 0 ANDALSO _
                               ((NOT HELDTREESEEN ANDALSO UCASE(LINETEXT) = UCASE(ROOTFILE)) ORELSE _
                                (HELDTREESEEN ANDALSO LEFT(LINETEXT, 2) = " |")) THEN
                            HELDTREESEEN = TRUE                                                     ' RAW -SHOWINCLUDES LINES ARE HELD BACK
                            *HELDINCLUDES &= LINETEXT & CHR(ASCLINEFEED)
                        ELSE
                            APPENDLOGTEXT(LINETEXT, TRUE)
                        END IF
                        LINEBREAK = INSTR(PARTIALLINE, CHR(ASCLINEFEED))
                    LOOP
                ELSE
                    APPENDLOGTEXT(LEFT(CHUNK, BYTESREAD))
                END IF
                PENDINGREFRESH = TRUE
            END IF
        ELSEIF PROCESSDONE THEN
            EXIT DO
        ELSEIF WAITFORSINGLEOBJECT(PROCESSINFO.HPROCESS, 0) = WAIT_OBJECT_0 THEN
            PROCESSDONE = TRUE                                                                      ' ONE MORE PASS DRAINS THE PIPE
        END IF
        DIM ABORTKEY AS STRING = INKEY
        DO WHILE LEN(ABORTKEY) > 0
            IF ABORTKEY = CHR(ASCESCAPE) ANDALSO NOT PROCESSDONE THEN
                TERMINATEPROCESS(PROCESSINFO.HPROCESS, 1)
                ABORTED = TRUE
            END IF
            ABORTKEY = INKEY
        LOOP
        DIM NOW AS DWORD = GETTICKCOUNT()
        IF STEPTABLE THEN TICKSTEPROW(STEPTIMEOFFSET, STEPSTARTTICK, THROBBERFRAME, PENDINGREFRESH)
        IF PENDINGREFRESH ANDALSO NOW - LASTREFRESH >= 80 THEN
            REFRESHLOGPAGE()
            LASTREFRESH = NOW
            PENDINGREFRESH = FALSE
        END IF
        IF AVAILABLEBYTES = 0 THEN SLEEP 10
    LOOP
    IF STEPTABLE THEN
        IF PARTIALLINE <> "" THEN APPENDLOGTEXT(PARTIALLINE, TRUE)
        FINISHSTEPROW(STEPTIMEOFFSET, STEPSTARTTICK)
        IF STEPHEADERSHOWN THEN                                                                     ' BLANK LINE AFTER THE TABLE
            APPENDLOGTEXT("", TRUE)                                                                ' BLANK LINE BEFORE THE HACKIT BLURB
            APPENDLOGTEXT(DISPLAYTITLE, TRUE)                                                      ' HACKIT BLURB AS IN --VERSION
            APPENDLOGTEXT("Copyright (C) 2026 StarshipCaptainNemo", TRUE)                          ' HACKIT COPYRIGHT LINE
            APPENDLOGTEXT("", TRUE)                                                                ' BLANK LINE BEFORE THE INCLUDE TREE
            PENDINGREFRESH = TRUE
        END IF
    END IF
    IF PENDINGREFRESH THEN REFRESHLOGPAGE()
    GETEXITCODEPROCESS(PROCESSINFO.HPROCESS, @EXITCODE)
    CLOSEHANDLE(PROCESSINFO.HPROCESS)
    CLOSEHANDLE(PROCESSINFO.HTHREAD)
    CLOSEHANDLE(READHANDLE)
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                      JUMP TO LOG DIAGNOSTIC
'--------------------------------------------------------------------------------------------------
FUNCTION JUMPTOLOGDIAGNOSTIC(BYVAL LOGROW AS INTEGER) AS BOOLEAN
    IF NOT ACTIVEBUFFERISVALID() THEN RETURN FALSE
    IF COMPILERLOGBUFFERID = 0 ORELSE ACTIVEBUFFERID() <> COMPILERLOGBUFFERID THEN RETURN FALSE
    IF LOGROW < 0 OR LOGROW > UBOUND(BUFFERTEXT) THEN RETURN FALSE
    IF TOGGLEINCLUDENODE(LOGROW) THEN RETURN TRUE                                                   ' CLICK ON [+] / [-] OPENS OR CLOSES
    DIM BUILDLINE AS STRING = BUFFERTEXT(LOGROW)
    IF LEFT(BUILDLINE, 14) = "=== BUILD OK: " ANDALSO RIGHT(BUILDLINE, 4) = " ===" THEN                ' CLICK ON BUILD OK STARTS THE EXE
        DIM BUILTPATH AS STRING = MID(BUILDLINE, 15, LEN(BUILDLINE) - 18)
        IF NOT FILEPATHISFILE(BUILTPATH) THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            RETURN TRUE
        END IF
        DIM BUILTSEPARATOR AS INTEGER = INSTRREV(BUILTPATH, "\")
        DIM BUILTDIRECTORY AS STRING = LEFT(BUILTPATH, BUILTSEPARATOR - 1)
        DIM STARTDIRECTORY AS STRING = CURDIR
        CHDIR BUILTDIRECTORY
        DIM BUILTSTATUS AS INTEGER = SHELL(FORMATCOMMANDPROGRAM(".\" & MID(BUILTPATH, BUILTSEPARATOR + 1)) & _
                                           "; exit $LASTEXITCODE")
        RESTOREEDITORCONSOLEMODES()
        CHDIR STARTDIRECTORY
        IF BUILTSTATUS = -1 THEN
            PROMPT("  PROGRAM COULD NOT BE STARTED. ENTER TO CONTINUE: ")
        ELSEIF BUILTSTATUS <> 0 THEN
            PROMPT("  PROGRAM EXIT CODE " & BUILTSTATUS & ". ENTER TO CONTINUE: ")
        END IF
        REDRAWALL()
        RETURN TRUE
    END IF
    DIM SOURCEFILE AS STRING
    DIM ERRORROW AS INTEGER
    DIM ERRORMESSAGE AS STRING
    IF NOT PARSECOMPILERERRORLINE(BUFFERTEXT(LOGROW), SOURCEFILE, ERRORROW, ERRORMESSAGE) THEN _
        RETURN FALSE
    DIM LOGDIRECTORY AS STRING
    FOR HEADERROW AS INTEGER = LOGROW TO 0 STEP -1
        IF LEFT(BUFFERTEXT(HEADERROW), 11) = "=== COMPILE" THEN
            DIM HEADERPATH AS STRING = MID(BUFFERTEXT(HEADERROW), 13)
            IF RIGHT(HEADERPATH, 4) = " ===" THEN HEADERPATH = LEFT(HEADERPATH, LEN(HEADERPATH) - 4)
            LOGDIRECTORY = LEFT(HEADERPATH, INSTRREV(HEADERPATH, "\") - 1)
            EXIT FOR
        END IF
    NEXT HEADERROW
    DIM TARGETPATH AS STRING = SOURCEFILE
    IF MID(TARGETPATH, 2, 1) <> ":" ANDALSO LEFT(TARGETPATH, 2) <> "\\" THEN _
        TARGETPATH = LOGDIRECTORY & "\" & TARGETPATH
    IF NOT FILEPATHISFILE(TARGETPATH) THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN TRUE
    END IF
    TARGETPATH = NORMALIZEEXISTINGPATH(TARGETPATH)
    DIM TARGETINDEX AS INTEGER = FINDBUFFERBYPATH(TARGETPATH)
    IF TARGETINDEX >= 0 THEN
        IF NOT SWITCHBUFFERINDEX(TARGETINDEX) THEN RETURN TRUE
    ELSEIF NOT LOADFILE(TARGETPATH, TRUE, TRUE) THEN
        RETURN TRUE
    END IF
    LOGTOGGLEORIGINBUFFERID = ACTIVEBUFFERID()                                                      ' F10 RETURNS TO THIS FILE
    IF ERRORROW > UBOUND(BUFFERTEXT) THEN ERRORROW = UBOUND(BUFFERTEXT)
    IF ERRORROW < 0 THEN ERRORROW = 0
    CLEARSELECTION()
    TARGETCOL = 0
    SCROLLTO(ERRORROW - (VISIBLEROWS \ 2), ERRORROW)
    SELECTLINEAT(ERRORROW)
    REVEALCURSORHORIZONTALLY()
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                       INCLUDE TYPE STRUCTURE
'--------------------------------------------------------------------------------------------------
TYPE INCLUDETYPEINFO
    DEFINEDNAME AS STRING                                                                           ' TYPE NAME
    BASENAME    AS STRING                                                                           ' EXTENDS TARGET OR EMPTY
    FILEINDEX   AS INTEGER                                                                          ' INCLUDE ENTRY DEFINING IT
    USEDNAMES   AS STRING                                                                           ' "|A|B|" WORDS INSIDE THE TYPE BLOCK
END TYPE

FUNCTION READFILETEXT(BYREF FILEPATH AS STRING, BYREF FILETEXT AS STRING) AS BOOLEAN
    DIM FILENUMBER AS INTEGER = FREEFILE
    IF OPEN(FILEPATH FOR BINARY ACCESS READ AS #FILENUMBER) <> 0 THEN RETURN FALSE
    FILETEXT = SPACE(LOF(FILENUMBER))
    IF LEN(FILETEXT) > 0 THEN GET #FILENUMBER, , FILETEXT
    CLOSE #FILENUMBER
    RETURN TRUE
END FUNCTION

FUNCTION COUNTTEXTLINES(BYREF FILETEXT AS STRING) AS INTEGER
    DIM LINECOUNT AS INTEGER
    IF LEN(FILETEXT) > 0 THEN LINECOUNT = 1
    FOR CHARINDEX AS INTEGER = 0 TO LEN(FILETEXT) - 2
        IF FILETEXT[CHARINDEX] = ASCLINEFEED THEN LINECOUNT += 1
    NEXT CHARINDEX
    RETURN LINECOUNT
END FUNCTION

FUNCTION CLEANCODELINE(BYREF LINETEXT AS STRING) AS STRING                                          ' UPPERCASE, NO STRINGS/COMMENTS
    DIM CLEANED AS STRING
    DIM INSTRING AS BOOLEAN
    FOR CHARINDEX AS INTEGER = 0 TO LEN(LINETEXT) - 1
        DIM CHARCODE AS INTEGER = LINETEXT[CHARINDEX]
        IF CHARCODE = 34 THEN
            INSTRING = NOT INSTRING
            CLEANED &= " "
        ELSEIF INSTRING OR CHARCODE < 32 THEN
            CLEANED &= " "
        ELSEIF CHARCODE = 39 THEN
            EXIT FOR
        ELSE
            CLEANED &= CHR(CHARCODE)
        END IF
    NEXT CHARINDEX
    RETURN UCASE(CLEANED)
END FUNCTION

FUNCTION LEADINGIDENTIFIER(BYREF TEXT AS STRING) AS STRING
    DIM IDENTIFIERLENGTH AS INTEGER
    DO WHILE IDENTIFIERLENGTH < LEN(TEXT) ANDALSO ISIDENTIFIERCHAR(TEXT[IDENTIFIERLENGTH])
        IDENTIFIERLENGTH += 1
    LOOP
    RETURN LEFT(TEXT, IDENTIFIERLENGTH)
END FUNCTION

SUB PARSEINCLUDETYPES(BYREF FILETEXT AS STRING, BYVAL FILEINDEX AS INTEGER, _
                      TYPES() AS INCLUDETYPEINFO, BYREF TYPECOUNT AS INTEGER)
    DIM INTYPE AS BOOLEAN
    DIM CURRENT AS INTEGER
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(FILETEXT)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, FILETEXT, CHR(ASCLINEFEED))
        IF LINEEND = 0 THEN LINEEND = LEN(FILETEXT) + 1
        DIM CODELINE AS STRING = TRIM(CLEANCODELINE(MID(FILETEXT, LINESTART, LINEEND - LINESTART)))
        LINESTART = LINEEND + 1
        IF CODELINE = "" THEN CONTINUE DO
        IF NOT INTYPE THEN
            IF LEFT(CODELINE, 5) = "TYPE " THEN
                DIM HEADREST AS STRING = LTRIM(MID(CODELINE, 6))
                DIM DEFINEDNAME AS STRING = LEADINGIDENTIFIER(HEADREST)
                DIM AFTERNAME AS STRING = TRIM(MID(HEADREST, LEN(DEFINEDNAME) + 1))
                IF DEFINEDNAME <> "" ANDALSO LEFT(AFTERNAME, 3) <> "AS " THEN                       ' "TYPE X AS Y" IS ONLY AN ALIAS
                    TYPECOUNT += 1
                    REDIM PRESERVE TYPES(0 TO TYPECOUNT - 1)
                    CURRENT = TYPECOUNT - 1
                    TYPES(CURRENT).DEFINEDNAME = DEFINEDNAME
                    TYPES(CURRENT).BASENAME = ""
                    TYPES(CURRENT).FILEINDEX = FILEINDEX
                    TYPES(CURRENT).USEDNAMES = "|"
                    IF LEFT(AFTERNAME, 8) = "EXTENDS " THEN _
                        TYPES(CURRENT).BASENAME = LEADINGIDENTIFIER(LTRIM(MID(AFTERNAME, 9)))
                    INTYPE = TRUE
                END IF
            END IF
        ELSEIF LEFT(CODELINE, 8) = "END TYPE" THEN
            INTYPE = FALSE
        ELSE
            DIM TOKENSTART AS INTEGER = -1
            FOR CHARINDEX AS INTEGER = 0 TO LEN(CODELINE)                                           ' ONE PAST THE END FLUSHES
                IF CHARINDEX < LEN(CODELINE) ANDALSO ISIDENTIFIERCHAR(CODELINE[CHARINDEX]) THEN
                    IF TOKENSTART < 0 THEN TOKENSTART = CHARINDEX
                ELSEIF TOKENSTART >= 0 THEN
                    DIM TOKEN AS STRING = MID(CODELINE, TOKENSTART + 1, CHARINDEX - TOKENSTART)
                    IF INSTR(TYPES(CURRENT).USEDNAMES, "|" & TOKEN & "|") = 0 THEN _
                        TYPES(CURRENT).USEDNAMES &= TOKEN & "|"
                    TOKENSTART = -1
                END IF
            NEXT CHARINDEX
        END IF
    LOOP
END SUB

FUNCTION FINDINCLUDETYPE(BYREF TYPENAME AS STRING, TYPES() AS INCLUDETYPEINFO, _
                         BYVAL TYPECOUNT AS INTEGER) AS INTEGER
    FOR TYPEINDEX AS INTEGER = 0 TO TYPECOUNT - 1
        IF TYPES(TYPEINDEX).DEFINEDNAME = TYPENAME THEN RETURN TYPEINDEX
    NEXT TYPEINDEX
    RETURN -1
END FUNCTION

FUNCTION EXTENDSTYPEINSAMEFILE(BYVAL TYPEINDEX AS INTEGER, TYPES() AS INCLUDETYPEINFO, _
                               BYVAL TYPECOUNT AS INTEGER) AS BOOLEAN
    IF TYPES(TYPEINDEX).BASENAME = "" THEN RETURN FALSE
    FOR OTHERINDEX AS INTEGER = 0 TO TYPECOUNT - 1
        IF OTHERINDEX <> TYPEINDEX ANDALSO TYPES(OTHERINDEX).FILEINDEX = TYPES(TYPEINDEX).FILEINDEX ANDALSO _
           TYPES(OTHERINDEX).DEFINEDNAME = TYPES(TYPEINDEX).BASENAME THEN RETURN TRUE
    NEXT OTHERINDEX
    RETURN FALSE
END FUNCTION

SUB APPENDINCLUDETYPENODE(BYVAL NODE AS INTEGER, TYPES() AS INCLUDETYPEINFO, BYVAL TYPECOUNT AS INTEGER, _
                          FILENAMES() AS STRING, BYREF OUTTEXT AS STRING, BYREF INDENT AS STRING, _
                          BYREF PARENTCONT AS STRING, BYVAL ISROOT AS BOOLEAN, BYVAL ISLAST AS BOOLEAN)
    DIM NODENAME AS STRING = TYPES(NODE).DEFINEDNAME
    DIM NODEFILE AS INTEGER = TYPES(NODE).FILEINDEX
    DIM NAMEPREFIX AS STRING = IIF(ISROOT, "", PARENTCONT & "+-- ")
    DIM CONT AS STRING = IIF(ISROOT, "", PARENTCONT & IIF(ISLAST, "    ", "|   "))
    DIM CHILDCOUNT AS INTEGER
    DIM LASTCHILD AS INTEGER = -1
    FOR CHILDINDEX AS INTEGER = 0 TO TYPECOUNT - 1
        IF CHILDINDEX <> NODE ANDALSO TYPES(CHILDINDEX).FILEINDEX = NODEFILE ANDALSO _
           TYPES(CHILDINDEX).BASENAME = NODENAME THEN
            CHILDCOUNT += 1
            LASTCHILD = CHILDINDEX
        END IF
    NEXT CHILDINDEX
    DIM RELATIONS(0 TO 255) AS STRING
    DIM RELATIONCOUNT AS INTEGER
    DIM FOREIGNMARK AS STRING = "<" & CHR(250) & CHR(250) & " "                                     ' MIDDLE DOT PAIR (OEM)
    DIM BASEINDEX AS INTEGER = -1
    IF TYPES(NODE).BASENAME <> "" THEN BASEINDEX = FINDINCLUDETYPE(TYPES(NODE).BASENAME, TYPES(), TYPECOUNT)
    IF BASEINDEX >= 0 THEN                                                                          ' EXTENDED TYPE COMES FIRST
        IF TYPES(BASEINDEX).FILEINDEX <> NODEFILE THEN                                             ' FROM ANOTHER FILE: <::
            RELATIONS(RELATIONCOUNT) = "<:: " & TYPES(BASEINDEX).DEFINEDNAME & _
                                       " (" & FILENAMES(TYPES(BASEINDEX).FILEINDEX) & ")"
        ELSE
            RELATIONS(RELATIONCOUNT) = "<== " & TYPES(BASEINDEX).DEFINEDNAME                       ' SAME FILE: <==
        END IF
        RELATIONCOUNT += 1                                                                         ' ONE MORE RELATION
    END IF
    FOR PASSNUMBER AS INTEGER = 0 TO 1                                                              ' 0 = SAME FILE, 1 = OTHER FILES
        DIM WORDSTART AS INTEGER = 2
        DO WHILE WORDSTART < LEN(TYPES(NODE).USEDNAMES)
            DIM WORDEND AS INTEGER = INSTR(WORDSTART, TYPES(NODE).USEDNAMES, "|")
            DIM USEDWORD AS STRING = MID(TYPES(NODE).USEDNAMES, WORDSTART, WORDEND - WORDSTART)
            WORDSTART = WORDEND + 1
            DIM USEDINDEX AS INTEGER = FINDINCLUDETYPE(USEDWORD, TYPES(), TYPECOUNT)
            IF USEDINDEX < 0 ORELSE USEDINDEX = NODE ORELSE USEDWORD = TYPES(NODE).BASENAME THEN CONTINUE DO
            IF RELATIONCOUNT > 255 THEN EXIT DO
            IF PASSNUMBER = 0 ANDALSO TYPES(USEDINDEX).FILEINDEX = NODEFILE THEN
                RELATIONS(RELATIONCOUNT) = "<-- " & USEDWORD
                RELATIONCOUNT += 1
            ELSEIF PASSNUMBER = 1 ANDALSO TYPES(USEDINDEX).FILEINDEX <> NODEFILE THEN
                RELATIONS(RELATIONCOUNT) = FOREIGNMARK & USEDWORD & " (" & FILENAMES(TYPES(USEDINDEX).FILEINDEX) & ")"
                RELATIONCOUNT += 1
            END IF
        LOOP
    NEXT PASSNUMBER
    OUTTEXT &= INDENT & NAMEPREFIX & NODENAME & IIF(RELATIONCOUNT > 0, " " & RELATIONS(0), "") & CHR(ASCLINEFEED)
    FOR RELATIONINDEX AS INTEGER = 1 TO RELATIONCOUNT - 1
        OUTTEXT &= INDENT & CONT & IIF(CHILDCOUNT > 0, "|", " ") & SPACE(LEN(NODENAME)) & _
                   RELATIONS(RELATIONINDEX) & CHR(ASCLINEFEED)
    NEXT RELATIONINDEX
    FOR CHILDINDEX AS INTEGER = 0 TO TYPECOUNT - 1
        IF CHILDINDEX <> NODE ANDALSO TYPES(CHILDINDEX).FILEINDEX = NODEFILE ANDALSO _
           TYPES(CHILDINDEX).BASENAME = NODENAME THEN
            APPENDINCLUDETYPENODE(CHILDINDEX, TYPES(), TYPECOUNT, FILENAMES(), OUTTEXT, INDENT, CONT, _
                                  FALSE, (CHILDINDEX = LASTCHILD))
        END IF
    NEXT CHILDINDEX
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                          HIDE LOG LINES
'--------------------------------------------------------------------------------------------------
FUNCTION HIDELOGLINES(BYREF LINESTEXT AS STRING) AS STRING
    DIM HIDDENTEXT AS STRING
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(LINESTEXT)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, LINESTEXT, CHR(ASCLINEFEED))
        IF LINEEND = 0 THEN LINEEND = LEN(LINESTEXT)
        HIDDENTEXT &= CHR(LOGHIDDENMARK) & MID(LINESTEXT, LINESTART, LINEEND - LINESTART + 1)
        LINESTART = LINEEND + 1
    LOOP
    RETURN HIDDENTEXT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                   EXPAND OR COLLAPSE INCLUDE NODE
'--------------------------------------------------------------------------------------------------
FUNCTION TOGGLEINCLUDENODE(BYVAL LOGROW AS INTEGER) AS BOOLEAN
    IF LOGROW < 0 ORELSE LOGROW > UBOUND(BUFFERTEXT) THEN RETURN FALSE
    DIM NODETEXT AS STRING = BUFFERTEXT(LOGROW)
    DIM NODEINDENT AS INTEGER = LEN(NODETEXT) - LEN(LTRIM(NODETEXT))
    DIM NODEMARK AS STRING = MID(NODETEXT, NODEINDENT + 1, 4)
    IF NODEMARK <> "[+] " ANDALSO NODEMARK <> "[-] " THEN RETURN FALSE
    IF NOT LOGROWININCLUDEBLOCK(LOGROW) THEN RETURN FALSE
    DIM LOGLINES() AS STRING                                                                        ' ALL LINES, HIDDEN ONES INCLUDED
    DIM LINECOUNT AS INTEGER
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(LASTLOGOUTPUT)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, LASTLOGOUTPUT, CHR(ASCLINEFEED))
        IF LINEEND = 0 THEN LINEEND = LEN(LASTLOGOUTPUT) + 1
        REDIM PRESERVE LOGLINES(0 TO LINECOUNT)
        LOGLINES(LINECOUNT) = MID(LASTLOGOUTPUT, LINESTART, LINEEND - LINESTART)
        LINECOUNT += 1
        LINESTART = LINEEND + 1
    LOOP
    DIM NODELINE AS INTEGER = -1
    DIM VISIBLEROW AS INTEGER = -1
    FOR LINEINDEX AS INTEGER = 0 TO LINECOUNT - 1
        IF LEN(LOGLINES(LINEINDEX)) = 0 ORELSE LOGLINES(LINEINDEX)[0] <> LOGHIDDENMARK THEN VISIBLEROW += 1
        IF VISIBLEROW = LOGROW THEN
            NODELINE = LINEINDEX
            EXIT FOR
        END IF
    NEXT LINEINDEX
    IF NODELINE < 0 THEN RETURN FALSE
    DIM EXPANDING AS BOOLEAN = (NODEMARK = "[+] ")
    LOGLINES(NODELINE) = LEFT(LOGLINES(NODELINE), NODEINDENT) & IIF(EXPANDING, "[-] ", "[+] ") & _
                         MID(LOGLINES(NODELINE), NODEINDENT + 5)
    DIM COLLAPSEDINDENT AS INTEGER = -1                                                             ' NESTED COLLAPSED NODES STAY CLOSED
    FOR LINEINDEX AS INTEGER = NODELINE + 1 TO LINECOUNT - 1
        DIM BODY AS STRING = LOGLINES(LINEINDEX)
        IF LEN(BODY) > 0 ANDALSO BODY[0] = LOGHIDDENMARK THEN BODY = MID(BODY, 2)
        IF LEN(BODY) = 0 THEN EXIT FOR
        DIM BODYINDENT AS INTEGER = LEN(BODY) - LEN(LTRIM(BODY))
        IF BODYINDENT <= NODEINDENT THEN EXIT FOR
        DIM HIDEBODY AS BOOLEAN = TRUE
        IF EXPANDING THEN
            IF COLLAPSEDINDENT >= 0 ANDALSO BODYINDENT > COLLAPSEDINDENT THEN
                HIDEBODY = TRUE
            ELSE
                HIDEBODY = FALSE
                COLLAPSEDINDENT = IIF(MID(BODY, BODYINDENT + 1, 4) = "[+] ", BODYINDENT, -1)
            END IF
        END IF
        LOGLINES(LINEINDEX) = IIF(HIDEBODY, CHR(LOGHIDDENMARK), "") & BODY
    NEXT LINEINDEX
    DIM REBUILT AS STRING
    FOR LINEINDEX AS INTEGER = 0 TO LINECOUNT - 1
        REBUILT &= LOGLINES(LINEINDEX) & CHR(ASCLINEFEED)
    NEXT LINEINDEX
    LASTLOGOUTPUT = REBUILT
    DIM KEEPROW AS INTEGER = BUFFERROW
    DIM KEEPTOP AS INTEGER = BUFFERTOP
    UPDATELOGBUFFER()
    BUFFERROW = KEEPROW
    BUFFERCOL = 0
    TARGETCOL = 0
    BUFFERTOP = KEEPTOP
    IF BUFFERTOP > BUFFERROW THEN BUFFERTOP = BUFFERROW
    CAPTUREACTIVEBUFFER()
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         FORMAT INCLUDE TREE
'--------------------------------------------------------------------------------------------------
SUB FORMATINCLUDETREE(BYREF TREELINES AS STRING, BYREF SOURCEDIRECTORY AS STRING, _
                      BYREF SOURCEFILENAME AS STRING)
    DIM SEGMENT AS STRING = TREELINES                                                               ' RAW LINES HELD BACK DURING THE COMPILE
    DIM DIRECTORYSTACK(0 TO 63) AS STRING
    REDIM ENTRYNAMES(0 TO 0) AS STRING                                                              ' ONE ENTRY PER TREE LINE
    REDIM ENTRYPATHS(0 TO 0) AS STRING
    REDIM ENTRYDEPTHS(0 TO 0) AS INTEGER
    REDIM ENTRYREPEATS(0 TO 0) AS BOOLEAN
    DIM ENTRYCOUNT AS INTEGER
    DIM TREESEEN AS BOOLEAN
    DIM LINESTART AS INTEGER = 1
    DO WHILE LINESTART <= LEN(SEGMENT)
        DIM LINEEND AS INTEGER = INSTR(LINESTART, SEGMENT, CHR(ASCLINEFEED))
        DIM LINEENDED AS BOOLEAN = (LINEEND > 0)
        IF NOT LINEENDED THEN LINEEND = LEN(SEGMENT) + 1
        DIM LINETEXT AS STRING = MID(SEGMENT, LINESTART, LINEEND - LINESTART)
        LINESTART = LINEEND + 1
        DIM ISROOT AS BOOLEAN = (NOT TREESEEN) ANDALSO (UCASE(LINETEXT) = UCASE(SOURCEFILENAME))   ' FIRST LINE OF THE TREE
        DIM ISBRANCH AS BOOLEAN = TREESEEN ANDALSO (LEFT(LINETEXT, 2) = " |")
        IF ISROOT ORELSE ISBRANCH THEN
            DIM DEPTH AS INTEGER = 0
            DIM INCLUDENAME AS STRING = LINETEXT
            IF ISBRANCH THEN
                DIM NAMESTART AS INTEGER = 1
                DO WHILE NAMESTART <= LEN(LINETEXT) ANDALSO (MID(LINETEXT, NAMESTART, 1) = " " OR _
                                                             MID(LINETEXT, NAMESTART, 1) = "|")
                    IF MID(LINETEXT, NAMESTART, 1) = "|" THEN DEPTH += 1
                    NAMESTART += 1
                LOOP
                INCLUDENAME = TRIM(MID(LINETEXT, NAMESTART))
            END IF
            IF DEPTH > 63 THEN DEPTH = 63
            DIM ISREPEAT AS BOOLEAN = (LEFT(INCLUDENAME, 1) = "(")
            DIM INCLUDEPATH AS STRING = INCLUDENAME
            IF ISREPEAT THEN INCLUDEPATH = MID(INCLUDENAME, 2, LEN(INCLUDENAME) - 2)
            FOR SLASHPOSITION AS INTEGER = 1 TO LEN(INCLUDEPATH)
                IF INCLUDEPATH[SLASHPOSITION - 1] = ASC("/") THEN MID(INCLUDEPATH, SLASHPOSITION, 1) = "\"
            NEXT SLASHPOSITION
            IF ISROOT THEN
                INCLUDEPATH = SOURCEDIRECTORY & "\" & SOURCEFILENAME
            ELSEIF NOT ISREPEAT ANDALSO MID(INCLUDEPATH, 2, 1) <> ":" ANDALSO LEFT(INCLUDEPATH, 2) <> "\\" THEN
                IF FILEPATHISFILE(DIRECTORYSTACK(DEPTH - 1) & "\" & INCLUDEPATH) THEN
                    INCLUDEPATH = DIRECTORYSTACK(DEPTH - 1) & "\" & INCLUDEPATH
                ELSE
                    INCLUDEPATH = SOURCEDIRECTORY & "\" & INCLUDEPATH
                END IF
            END IF
            IF NOT ISREPEAT THEN DIRECTORYSTACK(DEPTH) = LEFT(INCLUDEPATH, INSTRREV(INCLUDEPATH, "\") - 1)
            TREESEEN = TRUE
            REDIM PRESERVE ENTRYNAMES(0 TO ENTRYCOUNT)
            REDIM PRESERVE ENTRYPATHS(0 TO ENTRYCOUNT)
            REDIM PRESERVE ENTRYDEPTHS(0 TO ENTRYCOUNT)
            REDIM PRESERVE ENTRYREPEATS(0 TO ENTRYCOUNT)
            ENTRYNAMES(ENTRYCOUNT) = INCLUDENAME
            ENTRYPATHS(ENTRYCOUNT) = INCLUDEPATH
            ENTRYDEPTHS(ENTRYCOUNT) = DEPTH
            ENTRYREPEATS(ENTRYCOUNT) = ISREPEAT
            ENTRYCOUNT += 1
        END IF
    LOOP
    IF NOT TREESEEN THEN EXIT SUB                                                                   ' NOTHING TO REFORMAT
    DIM PROJECTPREFIX AS STRING = UCASE(SOURCEDIRECTORY) & "\"
    REDIM TYPES(0 TO 0) AS INCLUDETYPEINFO
    REDIM FILENAMES(0 TO ENTRYCOUNT - 1) AS STRING
    REDIM LINECOUNTS(0 TO ENTRYCOUNT - 1) AS INTEGER
    DIM TYPECOUNT AS INTEGER
    DIM INCLUDECOUNT AS INTEGER
    FOR ENTRYINDEX AS INTEGER = 0 TO ENTRYCOUNT - 1
        DIM NAMESEPARATOR AS INTEGER = INSTRREV(ENTRYNAMES(ENTRYINDEX), "\")
        IF INSTRREV(ENTRYNAMES(ENTRYINDEX), "/") > NAMESEPARATOR THEN NAMESEPARATOR = INSTRREV(ENTRYNAMES(ENTRYINDEX), "/")
        FILENAMES(ENTRYINDEX) = MID(ENTRYNAMES(ENTRYINDEX), NAMESEPARATOR + 1)
        LINECOUNTS(ENTRYINDEX) = -1
        IF ENTRYINDEX > 0 ANDALSO NOT ENTRYREPEATS(ENTRYINDEX) THEN INCLUDECOUNT += 1
        IF ENTRYREPEATS(ENTRYINDEX) ORELSE LEFT(UCASE(ENTRYPATHS(ENTRYINDEX)), LEN(PROJECTPREFIX)) <> PROJECTPREFIX THEN _
            CONTINUE FOR                                                                            ' ONLY PROJECT FILES ARE READ
        DIM FILETEXT AS STRING
        IF READFILETEXT(ENTRYPATHS(ENTRYINDEX), FILETEXT) THEN
            LINECOUNTS(ENTRYINDEX) = COUNTTEXTLINES(FILETEXT)
            PARSEINCLUDETYPES(FILETEXT, ENTRYINDEX, TYPES(), TYPECOUNT)
        END IF
    NEXT ENTRYINDEX
    DIM TREEBLOCK AS STRING
    DIM COLLAPSEDDEPTH AS INTEGER = -1                                                              ' ENTRIES BELOW A COLLAPSED NODE ARE HIDDEN
    FOR ENTRYINDEX AS INTEGER = 0 TO ENTRYCOUNT - 1
        DIM ENTRYINDENT AS STRING = SPACE(4 * ENTRYDEPTHS(ENTRYINDEX))
        DIM ENTRYTYPES AS STRING = ""
        DIM TYPEINDENT AS STRING = ENTRYINDENT & "    "
        DIM NOCONT AS STRING = ""
        FOR TYPEINDEX AS INTEGER = 0 TO TYPECOUNT - 1
            IF TYPES(TYPEINDEX).FILEINDEX = ENTRYINDEX ANDALSO NOT EXTENDSTYPEINSAMEFILE(TYPEINDEX, TYPES(), TYPECOUNT) THEN _
                APPENDINCLUDETYPENODE(TYPEINDEX, TYPES(), TYPECOUNT, FILENAMES(), ENTRYTYPES, TYPEINDENT, NOCONT, TRUE, TRUE)
        NEXT TYPEINDEX
        DIM HASCHILDREN AS BOOLEAN = (ENTRYTYPES <> "")
        IF ENTRYINDEX + 1 < ENTRYCOUNT THEN
            IF ENTRYDEPTHS(ENTRYINDEX + 1) > ENTRYDEPTHS(ENTRYINDEX) THEN HASCHILDREN = TRUE
        END IF
        DIM HIDDEN AS BOOLEAN = (COLLAPSEDDEPTH >= 0 ANDALSO ENTRYDEPTHS(ENTRYINDEX) > COLLAPSEDDEPTH)
        IF NOT HIDDEN THEN COLLAPSEDDEPTH = -1
        DIM NODEMARK AS STRING = "    "
        DIM COLLAPSED AS BOOLEAN = FALSE
        IF HASCHILDREN THEN
            COLLAPSED = TRUE                                                                        ' EVERYTHING STARTS COLLAPSED
            NODEMARK = IIF(COLLAPSED, "[+] ", "[-] ")
            IF COLLAPSED ANDALSO NOT HIDDEN THEN COLLAPSEDDEPTH = ENTRYDEPTHS(ENTRYINDEX)
        END IF
        DIM ENTRYTEXT AS STRING = ENTRYINDENT & NODEMARK & ENTRYNAMES(ENTRYINDEX) & _
                                  IIF(LINECOUNTS(ENTRYINDEX) >= 0, "  (" & LINECOUNTS(ENTRYINDEX) & " LINES)", "") & _
                                  CHR(ASCLINEFEED)
        IF HIDDEN THEN
            TREEBLOCK &= HIDELOGLINES(ENTRYTEXT & ENTRYTYPES)
        ELSEIF COLLAPSED THEN
            TREEBLOCK &= ENTRYTEXT & HIDELOGLINES(ENTRYTYPES)
        ELSE
            TREEBLOCK &= ENTRYTEXT & ENTRYTYPES
        END IF
    NEXT ENTRYINDEX
    IF LEN(LASTLOGOUTPUT) > 0 ANDALSO RIGHT(LASTLOGOUTPUT, 1) <> CHR(ASCLINEFEED) THEN _
        LASTLOGOUTPUT &= CHR(ASCLINEFEED)
    LASTLOGOUTPUT &= "=== INCLUDES: " & INCLUDECOUNT & " FILES ===" & CHR(ASCLINEFEED) & TREEBLOCK & CHR(ASCLINEFEED)
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                  PATH IN ITS ON-DISK SPELLING
'--------------------------------------------------------------------------------------------------
FUNCTION DISKSPELLEDPATH(BYVAL ABSPATH AS STRING) AS STRING                                        ' ACTUAL CASE FOR THE BUILD LOG
    DIM SPELLED AS STRING = SPACE(MAX_PATH * 2)                                                    ' BUFFER FOR THE WINDOWS ANSWER
    DIM SPELLEDLENGTH AS ULONG = GetLongPathNameA(STRPTR(ABSPATH), STRPTR(SPELLED), LEN(SPELLED))  ' RESTORES STORED SPELLING
    IF SPELLEDLENGTH = 0 OR SPELLEDLENGTH >= LEN(SPELLED) THEN RETURN ABSPATH                      ' KEEP INPUT ON FAILURE
    RETURN LEFT(SPELLED, SPELLEDLENGTH)                                                            ' TRIMMED RESULT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 COMPILE AND RUN ACTIVE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION COMPILEANDRUNINNER(BYVAL RUNTIMELOGGING AS BOOLEAN = FALSE, _
                            BYVAL EXTRACHECKS AS BOOLEAN = FALSE, _
                            BYVAL BUILDONLY AS BOOLEAN = FALSE) AS BOOLEAN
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
    DIM SOURCEFILENAME AS STRING = FILENAME
    DIM ORIGINALDIRECTORY AS STRING = CURDIR
    LASTLOGOUTPUT = ""                                                                              ' EVERY RUN STARTS ON A CLEAN LOG
    APPENDLOGTEXT("=== COMPILE " & DISKSPELLEDPATH(SOURCEPATH) & " ===", TRUE)                     ' PATHS SHOWN IN ON-DISK SPELLING
    IF NOT OPENCOMPILERLOG(TRUE) THEN MESSAGEBEEP(MB_ICONEXCLAMATION)                               ' SHOW LOG WHILE COMPILING
    REFRESHLOGPAGE()
    DIM COMPILECOMMAND AS STRING = QUOTECOMMANDARGUMENT(COMPILERPATH) & " -v " & _
                                   QUOTECOMMANDARGUMENT(SOURCEFILENAME) & " -x " & _
                                   QUOTECOMMANDARGUMENT(EXECUTABLENAME) & _
                                   IIF(EXTRACHECKS, " -exx", "") & _
                                   IIF(BUILDONLY, " -showincludes", "")                             ' -EXX FOR LOGX, INCLUDE TREE FOR BUILD
    DIM COMPILERFILENAME AS STRING = MID(COMPILERPATH, INSTRREV(COMPILERPATH, "\") + 1)            ' COMPILER SHOWN BY NAME ONLY
    APPENDLOGTEXT("PROJECT ROOT: " & DISKSPELLEDPATH(SOURCEDIRECTORY), TRUE)                       ' FOLDER OF THE SOURCE FILE
    APPENDLOGTEXT("COMPILER LOCATION: " & DISKSPELLEDPATH(COMPILERPATH), TRUE)                     ' FULL COMPILER PATH ON ITS OWN LINE
    APPENDLOGTEXT("EXECUTING COMMAND: " & QUOTECOMMANDARGUMENT(COMPILERFILENAME) & _
                  MID(COMPILECOMMAND, LEN(QUOTECOMMANDARGUMENT(COMPILERPATH)) + 1), TRUE)          ' NAME ONLY, FLAGS UNCHANGED
    APPENDLOGTEXT("", TRUE)                                                                        ' BLANK LINE BEFORE THE FBC BLURB
    REFRESHLOGPAGE()
    DIM COMPILERESULTSTART AS INTEGER = LEN(LASTLOGOUTPUT)                                          ' TO DETECT WARNINGS OF THIS COMPILE
    DIM COMPILESTATUS AS ULONG
    DIM ABORTED AS BOOLEAN
    DIM HELDINCLUDES AS STRING
    DIM HOLDPOINTER AS STRING PTR = 0
    IF BUILDONLY THEN HOLDPOINTER = @HELDINCLUDES
    IF NOT RUNLOGGEDPROCESS(COMPILECOMMAND, SOURCEDIRECTORY, COMPILESTATUS, ABORTED, TRUE, _
                            HOLDPOINTER, SOURCEFILENAME) THEN
        APPENDLOGTEXT("=== COMPILER COULD NOT BE STARTED ===", TRUE)
        REFRESHLOGPAGE()
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    IF BUILDONLY ANDALSO NOT ABORTED THEN _
        FORMATINCLUDETREE(HELDINCLUDES, SOURCEDIRECTORY, SOURCEFILENAME)                            ' TIDY THE -SHOWINCLUDES TREE
    IF ABORTED THEN
        APPENDLOGTEXT("=== COMPILATION ABORTED ===", TRUE)
    ELSEIF COMPILESTATUS <> 0 THEN
        APPENDLOGTEXT("=== COMPILATION FAILED (EXIT CODE " & COMPILESTATUS & ") ===", TRUE)
    ELSE
        APPENDLOGTEXT("=== COMPILATION OK ===", TRUE)
    END IF
    REFRESHLOGPAGE()
    IF COMPILESTATUS <> 0 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        RETURN FALSE
    END IF
    IF BUILDONLY THEN
        DIM OUTPUTDIRECTORY AS STRING = SOURCEDIRECTORY & "\output"                                 ' BUILD MOVES THE EXE TO .\OUTPUT\
        CreateDirectoryA(STRPTR(OUTPUTDIRECTORY), NULL)
        DIM OUTPUTPATH AS STRING = OUTPUTDIRECTORY & "\" & EXECUTABLENAME
        IF MoveFileExA(STRPTR(EXECUTABLEPATH), STRPTR(OUTPUTPATH), MOVEFILE_REPLACE_EXISTING) <> 0 THEN
            APPENDLOGTEXT("=== BUILD OK: " & DISKSPELLEDPATH(OUTPUTPATH) & " ===", TRUE)           ' PATHS SHOWN IN ON-DISK SPELLING
        ELSE
            APPENDLOGTEXT("=== BUILD FAILED: COULD NOT MOVE EXECUTABLE TO " & _
                          DISKSPELLEDPATH(OUTPUTDIRECTORY) & "\" & EXECUTABLENAME & " ===", TRUE)
            MESSAGEBEEP(MB_ICONEXCLAMATION)
        END IF
        REFRESHLOGPAGE()
        RETURN TRUE
    END IF
    DIM RUNPROGRAM AS STRING = ".\" & EXECUTABLENAME
    DIM RUNSTATUS AS INTEGER
    DIM RUNEXITCODE AS ULONG
    IF RUNTIMELOGGING THEN
        APPENDLOGTEXT("=== RUN " & DISKSPELLEDPATH(EXECUTABLEPATH) & " (ESC = ABORT) ===", TRUE)   ' PATHS SHOWN IN ON-DISK SPELLING
        APPENDLOGTEXT("EXECUTING COMMAND: " & QUOTECOMMANDARGUMENT(DISKSPELLEDPATH(EXECUTABLEPATH)), TRUE)
        REFRESHLOGPAGE()
        DIM RUNSTARTED AS BOOLEAN = RUNLOGGEDPROCESS(QUOTECOMMANDARGUMENT(EXECUTABLEPATH), _
                                                     SOURCEDIRECTORY, RUNEXITCODE, ABORTED)
        IF NOT RUNSTARTED THEN
            RUNSTATUS = -1
        ELSE
            RUNSTATUS = CINT(RUNEXITCODE)
            DIM EXITTEXT AS STRING = "=== EXIT CODE " & RUNEXITCODE
            IF RUNEXITCODE > &H7FFFFFFFUL THEN EXITTEXT &= " (0x" & HEX(RUNEXITCODE) & ")"
            DIM EXITREASON AS STRING = DESCRIBEEXITCODE(RUNEXITCODE)
            IF EXITREASON <> "" THEN EXITTEXT &= " " & EXITREASON
            IF ABORTED THEN EXITTEXT &= " - ABORTED BY ESC"
            APPENDLOGTEXT(EXITTEXT & " ===", TRUE)
        END IF
        REFRESHLOGPAGE()
    ELSE
        DIM HADWARNINGS AS BOOLEAN = _
            (INSTR(UCASE(MID(LASTLOGOUTPUT, COMPILERESULTSTART + 1)), ") WARNING ") > 0)           ' KEEP LOG OPEN AFTER WARNINGS
        DIM ORIGINBUFFERINDEX AS INTEGER = FINDBUFFERBYID(LOGTOGGLEORIGINBUFFERID)
        IF ORIGINBUFFERINDEX >= 0 AND NOT HADWARNINGS THEN SWITCHBUFFERINDEX(ORIGINBUFFERINDEX)     ' BACK TO THE SOURCE FOR RUN
        CHDIR SOURCEDIRECTORY
        RUNSTATUS = SHELL(FORMATCOMMANDPROGRAM(RUNPROGRAM) & _
                          "; exit $LASTEXITCODE")
        RESTOREEDITORCONSOLEMODES()
    END IF
    DIM EXECUTABLEDELETED AS BOOLEAN = TRUE
    IF FILEPATHISFILE(EXECUTABLEPATH) THEN _
        EXECUTABLEDELETED = (DELETEFILEA(STRPTR(EXECUTABLEPATH)) <> 0)
    CHDIR ORIGINALDIRECTORY
    IF RUNSTATUS = -1 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        IF RUNTIMELOGGING THEN
            APPENDLOGTEXT("=== PROGRAM COULD NOT BE STARTED ===", TRUE)
            REFRESHLOGPAGE()
        ELSE
            PROMPT("  PROGRAM COULD NOT BE STARTED. ENTER TO CONTINUE: ")
            REDRAWALL()
        END IF
        RETURN FALSE
    END IF
    IF NOT EXECUTABLEDELETED THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        IF RUNTIMELOGGING THEN
            APPENDLOGTEXT("=== GENERATED EXECUTABLE COULD NOT BE DELETED ===", TRUE)
            REFRESHLOGPAGE()
        ELSE
            PROMPT("  PROGRAM EXIT CODE " & RUNSTATUS & _
                   ". GENERATED EXECUTABLE COULD NOT BE DELETED. ENTER TO CONTINUE: ")
            REDRAWALL()
        END IF
        RETURN FALSE
    END IF
    IF RUNSTATUS <> 0 ANDALSO NOT RUNTIMELOGGING THEN _
        PROMPT("  PROGRAM EXIT CODE " & RUNSTATUS & ". ENTER TO CONTINUE: ")
    REDRAWALL()
    RETURN TRUE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                         COMPILE AND RUN WITH LOG SEPARATOR
'--------------------------------------------------------------------------------------------------
FUNCTION COMPILEANDRUNACTIVEBUFFER(BYVAL RUNTIMELOGGING AS BOOLEAN = FALSE, _
                                   BYVAL EXTRACHECKS AS BOOLEAN = FALSE, _
                                   BYVAL BUILDONLY AS BOOLEAN = FALSE) AS BOOLEAN
    RETURN COMPILEANDRUNINNER(RUNTIMELOGGING, EXTRACHECKS, BUILDONLY)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                                  LINT ONE ROW
'--------------------------------------------------------------------------------------------------
FUNCTION LINTCOMMENTROW(BYVAL ROWTEXT AS STRING, BYVAL ABOVETEXT AS STRING, _                      ' NEW LINT HELPER FOR ONE ROW
                        BYVAL BELOWTEXT AS STRING) AS STRING
    DIM INDENT AS INTEGER = LEN(ROWTEXT) - LEN(LTRIM(ROWTEXT))                                     ' INDENT IN SPACES BEFORE THE TRIM
    DIM TRIMMEDTEXT AS STRING = TRIM(ROWTEXT)                                                      ' TRIMMED ROW
    IF LEFT(TRIMMEDTEXT, 1) <> "'" THEN RETURN ROWTEXT                                             ' ONLY COMMENT ROWS ARE LINTED
    DIM COMMENTTEXT AS STRING = MID(TRIMMEDTEXT, 2)                                                ' COMMENT WITHOUT THE LEADING APOSTROPHE
    DIM STRIPPEDTEXT AS STRING = LTRIM(COMMENTTEXT)                                                ' COMMENT WITHOUT LEADING SPACES
    IF LEFT(COMMENTTEXT, 1) = "=" ANDALSO RIGHT(COMMENTTEXT, 1) = ")" ANDALSO INDENT = 0 THEN      ' RULE 1: '= ... ) BOOKMARK ROW
        IF LEN(COMMENTTEXT) > 98 THEN COMMENTTEXT = RIGHT(COMMENTTEXT, 98)                         ' CUT TO 98 CHARACTERS
        RETURN "'" & STRING(98 - LEN(COMMENTTEXT), "=") & COMMENTTEXT                              ' FILL LEFT WITH = TO 99 CHARACTERS
    END IF
    IF LEFT(COMMENTTEXT, 2) = "  " ANDALSO LEFT(STRIPPEDTEXT, 3) = "---" ANDALSO INDENT <= 47 THEN ' RULE 2: '  --- LABEL BOOKMARK ROW
        IF LEN(STRIPPEDTEXT) > 51 THEN STRIPPEDTEXT = RIGHT(STRIPPEDTEXT, 51)                      ' CUT TO 51 CHARACTERS
        RETURN SPACE(INDENT) & "'" & SPACE(47 - INDENT) & _                                        ' DASHES START IN COLUMN 49
               STRING(51 - LEN(STRIPPEDTEXT), "-") & STRIPPEDTEXT                                  ' LABEL ENDS IN COLUMN 99
    END IF
    IF LEFT(COMMENTTEXT, 2) = "  " ANDALSO INSTR(TRIMMEDTEXT, "---") = 0 ANDALSO _                 ' RULE 3: TYPE HEADER TITLE
       INDENT = 0 ANDALSO LEFT(TRIM(ABOVETEXT), 2) = "'=" ANDALSO _                                ' ONLY BETWEEN TWO '= ROWS
       LEFT(TRIM(BELOWTEXT), 2) = "'=" ANDALSO LEN(STRIPPEDTEXT) <= 94 THEN
        RETURN "'" & SPACE(94 - LEN(STRIPPEDTEXT)) & STRIPPEDTEXT                                  ' TITLE ENDS 4 COLUMNS BEFORE THE = ROWS
    END IF
    RETURN ROWTEXT
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         LINT THEN RETURN ROW
'--------------------------------------------------------------------------------------------------
FUNCTION LINTRETURNROW(BYVAL ROWTEXT AS STRING) AS STRING                                          ' NEW LINT RULE 4 FOR ONE ROW
    DIM CODETEXT AS STRING = RTRIM(ROWTEXT)                                                        ' ROW WITHOUT TRAILING SPACES, INDENT KEPT
    IF LEFT(LTRIM(CODETEXT), 1) = "'" THEN RETURN ROWTEXT                                          ' COMMENT ROWS ARE NOT TOUCHED
    DIM THENPOS AS INTEGER = INSTRREV(UCASE(CODETEXT), " THEN ")                                   ' LAST THEN WITH A SPACE IN FRONT
    IF THENPOS = 0 THEN RETURN ROWTEXT
    DIM LEFTPART AS STRING = RTRIM(LEFT(CODETEXT, THENPOS - 1))                                    ' EXPRESSION BEFORE THEN
    IF LEN(TRIM(LEFTPART)) = 0 THEN RETURN ROWTEXT                                                 ' THEN MUST FOLLOW AN EXPRESSION
    DIM RIGHTPART AS STRING = LTRIM(MID(CODETEXT, THENPOS + 6))                                    ' STATEMENT AFTER THEN
    DIM UPPERRIGHT AS STRING = UCASE(RIGHTPART)
    IF INSTR(RIGHTPART, "'") > 0 THEN RETURN ROWTEXT                                               ' NO TRAILING COMMENT OR STRING TRICKS
    IF UPPERRIGHT <> "EXIT SUB" ANDALSO LEFT(UPPERRIGHT, 7) <> "RETURN " THEN RETURN ROWTEXT       ' ONLY EXIT SUB OR RETURN
    IF 87 + LEN(RIGHTPART) > 99 THEN RETURN ROWTEXT                                                ' THE STATEMENT STARTS IN COLUMN 88 AND MUST END BY 99
    DIM RETURNVALUE AS STRING = TRIM(MID(RIGHTPART, 8))                                            ' VALUE AFTER RETURN
    IF LEN(RETURNVALUE) > 2 ANDALSO LEFT(RETURNVALUE, 1) = CHR(34) ANDALSO _                       ' NON-EMPTY STRING LITERALS ARE NOT LINTED
       RIGHT(RETURNVALUE, 1) = CHR(34) THEN RETURN ROWTEXT
    LEFTPART &= " " & MID(CODETEXT, THENPOS + 1, 4)                                                ' THEN WITH ONE SPACE BEFORE IT
    IF LEN(LEFTPART) > 86 THEN RETURN ROWTEXT                                                      ' NO ROOM FOR A SPACE BEFORE COLUMN 88
    RETURN LEFTPART & SPACE(87 - LEN(LEFTPART)) & RIGHTPART                                        ' THE STATEMENT STARTS IN COLUMN 88
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         LINT COLON RETURN ROW
'--------------------------------------------------------------------------------------------------
FUNCTION LINTCOLONROW(BYVAL ROWTEXT AS STRING) AS STRING                                           ' NEW LINT RULE 5 FOR ONE ROW
    DIM CODETEXT AS STRING = RTRIM(ROWTEXT)                                                        ' ROW WITHOUT TRAILING SPACES, INDENT KEPT
    IF LEFT(LTRIM(CODETEXT), 1) = "'" THEN RETURN ROWTEXT                                          ' COMMENT ROWS ARE NOT TOUCHED
    DIM COLONPOS AS INTEGER = INSTRREV(CODETEXT, ":")                                              ' LAST COLON OF THE ROW
    IF COLONPOS < 2 THEN RETURN ROWTEXT
    DIM LEFTPART AS STRING = LEFT(CODETEXT, COLONPOS)                                              ' EVERYTHING UP TO AND INCLUDING THE COLON
    IF LEN(TRIM(LEFT(LEFTPART, COLONPOS - 1))) = 0 THEN RETURN ROWTEXT                             ' THE COLON MUST FOLLOW A STATEMENT
    DIM INSTRING AS BOOLEAN
    FOR CHARPOS AS INTEGER = 1 TO LEN(LEFTPART)
        IF MID(LEFTPART, CHARPOS, 1) = CHR(34) THEN
            INSTRING = NOT INSTRING
        ELSEIF MID(LEFTPART, CHARPOS, 1) = "'" ANDALSO NOT INSTRING THEN
            RETURN ROWTEXT                                                                         ' THE COLON IS PART OF A COMMENT
        END IF
    NEXT CHARPOS
    DIM RIGHTPART AS STRING = LTRIM(MID(CODETEXT, COLONPOS + 1))                                   ' STATEMENT AFTER THE COLON
    DIM UPPERRIGHT AS STRING = UCASE(RIGHTPART)
    IF INSTR(RIGHTPART, "'") > 0 THEN RETURN ROWTEXT                                               ' NO TRAILING COMMENT
    IF UPPERRIGHT <> "EXIT SUB" ANDALSO LEFT(UPPERRIGHT, 7) <> "RETURN " THEN RETURN ROWTEXT       ' ONLY EXIT SUB OR RETURN
    IF 87 + LEN(RIGHTPART) > 99 THEN RETURN ROWTEXT                                                ' THE STATEMENT STARTS IN COLUMN 88 AND MUST END BY 99
    DIM RETURNVALUE AS STRING = TRIM(MID(RIGHTPART, 8))                                            ' VALUE AFTER RETURN
    IF LEN(RETURNVALUE) > 2 ANDALSO LEFT(RETURNVALUE, 1) = CHR(34) ANDALSO _                       ' NON-EMPTY STRING LITERALS ARE NOT LINTED
       RIGHT(RETURNVALUE, 1) = CHR(34) THEN RETURN ROWTEXT
    DIM GAPSIZE AS INTEGER = 87 - LEN(LEFTPART)                                                    ' SPACES BETWEEN THE COLON AND COLUMN 88
    IF GAPSIZE < 1 THEN RETURN ROWTEXT                                                             ' NO ROOM FOR A SPACE BEFORE COLUMN 88
    RETURN LEFTPART & SPACE(GAPSIZE) & RIGHTPART                                                   ' THE STATEMENT STARTS IN COLUMN 88
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                              LINT ACTIVE BUFFER
'--------------------------------------------------------------------------------------------------
SUB LINTACTIVEBUFFER()                                                                             ' NEW LINT COMMAND
    IF BUFFERREADONLY THEN                                                                         ' NO LINT FOR READ-ONLY PAGES
        MESSAGEBEEP(MB_ICONEXCLAMATION)
        EXIT SUB
    END IF
    DIM ROWCOUNT AS INTEGER = UBOUND(BUFFERTEXT) + 1
    DIM ORIGINALTEXT() AS STRING                                                                   ' ROWS BEFORE LINT, USED BY ESCAPE
    DIM ORIGINALFILECHANGED AS BOOLEAN
    DIM LINTEDROWS(UBOUND(BUFFERTEXT)) AS STRING                                                   ' LINTED TEXT OF EACH PENDING CHANGE
    DIM SHOWORIGINAL(UBOUND(BUFFERTEXT)) AS BOOLEAN                                                ' TRUE WHILE A CHANGE SHOWS ITS ORIGINAL ROW
    CAPTUREFINDSOURCETEXT(ORIGINALTEXT(), ORIGINALFILECHANGED)
    DIM OLDROW AS INTEGER = BUFFERROW                                                              ' CURSOR BEFORE LINT
    DIM OLDCOL AS INTEGER = BUFFERCOL
    CLEARMULTISELECTIONS()
    REDIM MULTISELECTIONS(ROWCOUNT - 1)                                                            ' ONE POSSIBLE SELECTION PER ROW
    BEGINBUFFEREDIT(0, ROWCOUNT, ROWCOUNT)                                                         ' ONE UNDO STEP FOR THE WHOLE BUFFER
    FOR ROW AS INTEGER = 0 TO ROWCOUNT - 1
        DIM LINTEDTEXT AS STRING = LINTCOLONROW(LINTRETURNROW(LINTCOMMENTROW(BUFFERTEXT(ROW), _    ' ALSO ALIGNS THEN RETURN AND : RETURN
                                   IIF(ROW > 0, BUFFERTEXT(ROW - 1), ""), _
                                   IIF(ROW < ROWCOUNT - 1, BUFFERTEXT(ROW + 1), ""))))
        IF LINTEDTEXT <> BUFFERTEXT(ROW) THEN
            BUFFERTEXT(ROW) = LINTEDTEXT                                                           ' THE CHANGE IS PREVIEWED IN THE BUFFER
            LINTEDROWS(MULTISELECTIONCOUNT) = LINTEDTEXT                                           ' KEEPS THE LINTED TEXT FOR TAB
            SHOWORIGINAL(MULTISELECTIONCOUNT) = FALSE
            MULTISELECTIONS(MULTISELECTIONCOUNT).BUFFERROW = ROW                                   ' EVERY CHANGED ROW BECOMES A SELECTION
            MULTISELECTIONS(MULTISELECTIONCOUNT).LEFTCOL = 0
            MULTISELECTIONS(MULTISELECTIONCOUNT).RIGHTCOL = LEN(LINTEDTEXT)
            MULTISELECTIONCOUNT += 1
        END IF
    NEXT ROW
    IF MULTISELECTIONCOUNT = 0 THEN
        MESSAGEBEEP(MB_ICONEXCLAMATION)                                                            ' NOTHING TO LINT
        EXIT SUB
    END IF
    REDIM PRESERVE MULTISELECTIONS(MULTISELECTIONCOUNT - 1)
    ACTIVEMULTISELECTION = 0                                                                       ' THE FIRST CHANGE AT OR BELOW THE CURSOR IS ACTIVE
    FOR CHANGEINDEX AS INTEGER = 0 TO MULTISELECTIONCOUNT - 1
        IF MULTISELECTIONS(CHANGEINDEX).BUFFERROW >= OLDROW THEN
            ACTIVEMULTISELECTION = CHANGEINDEX
            EXIT FOR
        END IF
    NEXT CHANGEINDEX
    SELECTMODE = "MUL"
    SELECTING = TRUE
    INVALIDATESYNTAXCACHE()
    CENTERACTIVEMULTISELECTION()
    DO WHILE LEN(INKEY) > 0 : LOOP                                                                 ' DROPS KEYS PRESSED BEFORE THE PREVIEW
    DIM REDRAWLINT AS BOOLEAN = TRUE
    DIM FINISHED AS BOOLEAN
    DIM UNUSEDCHANGE AS BOOLEAN
    DO
        IF REDRAWLINT THEN
            DRAWGUTTER()
            DRAWEDITOR()
            DIM LINTPROMPT AS STRING = "LINT " & (ACTIVEMULTISELECTION + 1) & " OF " & _           ' STATUS BAR SHOWS THE KEYS
                MULTISELECTIONCOUNT & "  UP/DOWN/PGUP/PGDN BROWSE  TAB BEFORE/AFTER" & _
                "  ENTER ACCEPT ONE  SHIFT+ENTER ACCEPT ALL  ESC DISCARD"
            SETCURSORTOSTATUSBAR()
            COLOR STATUSBARFG, STATUSBARBG
            PRINT LEFT(SPACE(1) & LINTPROMPT & SPACE(SCREENCOLS), SCREENCOLS);
            COLOR NORMALFG, NORMALBG
            PLACECURSOR(1)
            REDRAWLINT = FALSE
        END IF
        DIM LINTKEY AS STRING = INKEY
        IF LEN(LINTKEY) = 0 THEN
            SLEEP 10
        ELSEIF LEN(LINTKEY) = 1 ANDALSO ASC(LINTKEY) = ASCENTER THEN
            IF MULTIKEY(SCLSHIFT) <> 0 OR MULTIKEY(SCRSHIFT) <> 0 THEN                             ' SHIFT+ENTER ACCEPTS ALL AS SHOWN
                FINISHED = TRUE
            ELSE
                FOR CHANGEINDEX AS INTEGER = ACTIVEMULTISELECTION TO MULTISELECTIONCOUNT - 2       ' ENTER ACCEPTS THE ACTIVE CHANGE AS SHOWN
                    LINTEDROWS(CHANGEINDEX) = LINTEDROWS(CHANGEINDEX + 1)
                    SHOWORIGINAL(CHANGEINDEX) = SHOWORIGINAL(CHANGEINDEX + 1)
                    MULTISELECTIONS(CHANGEINDEX) = MULTISELECTIONS(CHANGEINDEX + 1)
                NEXT CHANGEINDEX
                MULTISELECTIONCOUNT -= 1
                IF MULTISELECTIONCOUNT = 0 THEN
                    FINISHED = TRUE
                ELSE
                    IF ACTIVEMULTISELECTION >= MULTISELECTIONCOUNT THEN _
                        ACTIVEMULTISELECTION = MULTISELECTIONCOUNT - 1
                    CENTERACTIVEMULTISELECTION()
                    REDRAWLINT = TRUE
                END IF
            END IF
        ELSEIF LEN(LINTKEY) = 1 ANDALSO ASC(LINTKEY) = ASCTAB THEN                                 ' TAB TOGGLES BEFORE / AFTER
            SHOWORIGINAL(ACTIVEMULTISELECTION) = NOT SHOWORIGINAL(ACTIVEMULTISELECTION)
            DIM TOGGLEROW AS INTEGER = MULTISELECTIONS(ACTIVEMULTISELECTION).BUFFERROW
            BUFFERTEXT(TOGGLEROW) = IIF(SHOWORIGINAL(ACTIVEMULTISELECTION), ORIGINALTEXT(TOGGLEROW), _
                                        LINTEDROWS(ACTIVEMULTISELECTION))
            MULTISELECTIONS(ACTIVEMULTISELECTION).RIGHTCOL = LEN(BUFFERTEXT(TOGGLEROW))
            INVALIDATESYNTAXCACHE()
            REDRAWLINT = TRUE
        ELSEIF LEN(LINTKEY) = 1 ANDALSO ASC(LINTKEY) = ASCESCAPE THEN
            BUFFERROW = MULTISELECTIONS(ACTIVEMULTISELECTION).BUFFERROW                           ' CURSOR AND VIEW STAY AT THE ACTIVE CHANGE
            FOR CHANGEINDEX AS INTEGER = 0 TO MULTISELECTIONCOUNT - 1                              ' ESCAPE RESTORES ALL STILL PENDING ROWS
                DIM DISCARDROW AS INTEGER = MULTISELECTIONS(CHANGEINDEX).BUFFERROW
                BUFFERTEXT(DISCARDROW) = ORIGINALTEXT(DISCARDROW)
            NEXT CHANGEINDEX
            BUFFERCOL = OLDCOL
            FINISHED = TRUE
        ELSEIF LEN(LINTKEY) = 2 THEN
            DIM TARGETMATCH AS INTEGER = -1                                                        ' NEW TARGET OF THE NAVIGATION KEY
            SELECT CASE ASC(RIGHT(LINTKEY, 1))
                CASE SCUP
                    IF ACTIVEMULTISELECTION > 0 THEN TARGETMATCH = ACTIVEMULTISELECTION - 1
                CASE SCDOWN
                    IF ACTIVEMULTISELECTION < MULTISELECTIONCOUNT - 1 THEN _
                        TARGETMATCH = ACTIVEMULTISELECTION + 1
                CASE SCPAGEUP                                                                      ' SAME PAGE NAVIGATION AS FIND/REPLACE
                    FOR CHANGEINDEX AS INTEGER = MULTISELECTIONCOUNT - 1 TO 0 STEP -1
                        IF MULTISELECTIONS(CHANGEINDEX).BUFFERROW < BUFFERTOP THEN
                            TARGETMATCH = CHANGEINDEX
                            EXIT FOR
                        END IF
                    NEXT CHANGEINDEX
                CASE SCPAGEDOWN
                    FOR CHANGEINDEX AS INTEGER = 0 TO MULTISELECTIONCOUNT - 1
                        IF MULTISELECTIONS(CHANGEINDEX).BUFFERROW >= BUFFERTOP + VISIBLEROWS THEN
                            TARGETMATCH = CHANGEINDEX
                            EXIT FOR
                        END IF
                    NEXT CHANGEINDEX
            END SELECT
            IF TARGETMATCH >= 0 THEN _
                ACTIVATEFINDMATCH(TARGETMATCH, FALSE, UNUSEDCHANGE, REDRAWLINT)
        END IF
    LOOP UNTIL FINISHED
    IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))          ' KEEP THE CURSOR INSIDE ITS ROW
    TARGETCOL = BUFFERCOL
    CLEARSELECTION()                                                                               ' DROPS THE REMAINING SELECTIONS
    INVALIDATESYNTAXCACHE()
    IF COMMITBUFFEREDIT("REPLACE") THEN                                                            ' RECORDS THE UNDO STEP, FALSE IF NOTHING STAYED CHANGED
        IF IDENTIFIERCOMPLETIONENABLED THEN IDENTIFIERCACHESYNCPENDING = TRUE
    END IF
    REDRAWALL()
END SUB

'--------------------------------------------------------------------------------------------------
'                                                                    EXECUTE PREDEFINED COMMAND
'--------------------------------------------------------------------------------------------------
SUB EXECUTEPREDEFINEDCOMMAND()
    DIM COMMANDTEXT AS STRING = UCASE(TRIM(PROMPT(" EXECUTE COMMAND: ")))
    IF COMMANDTEXT = "" THEN EXIT SUB
    SELECT CASE COMMANDTEXT
        CASE "RUN"
            COMPILEANDRUNACTIVEBUFFER()
        CASE "LOG"
            COMPILEANDRUNACTIVEBUFFER(TRUE)
            OPENCOMPILERLOG(TRUE)
        CASE "LOGX"
            COMPILEANDRUNACTIVEBUFFER(TRUE, TRUE)
            OPENCOMPILERLOG(TRUE)
        CASE "BUILD"
            COMPILEANDRUNACTIVEBUFFER(FALSE, FALSE, TRUE)                                           ' BUILD WITHOUT -EXX
        CASE "LINT"                                                                                 ' EXECUTE LINT FIXES COMMENT HEADERS
            LINTACTIVEBUFFER()
        CASE "CLS"
            LASTLOGOUTPUT = ""                                                                      ' EXECUTE CLS CLEARS THE LOG
            REFRESHLOGPAGE()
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
    DIM ORIGINALBUFFERID AS ULONGINT = ACTIVEBUFFERID()
    DIM ORIGINALBUFFERREADONLY AS BOOLEAN = BUFFERREADONLY
    DIM CLOSINGBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
    IF CLOSINGBUFFERINDEX < 0 THEN RETURN TRUE
    IF CLOSINGBUFFERINDEX <> ACTIVEBUFFERINDEX THEN
        IF NOT SWITCHBUFFERINDEX(CLOSINGBUFFERINDEX) THEN RETURN FALSE
    END IF
    IF NOT CONFIRMBUFFERCLEAR() THEN
        IF ORIGINALBUFFERREADONLY THEN
            DIM ORIGINALBUFFERINDEX AS INTEGER = FINDBUFFERBYID(ORIGINALBUFFERID)
            IF ORIGINALBUFFERINDEX >= 0 THEN SWITCHBUFFERINDEX(ORIGINALBUFFERINDEX)
        END IF
        RETURN FALSE
    END IF
    CLOSINGBUFFERINDEX = ACTIVEBUFFERINDEX
    DIM CLOSINGBUFFERID AS ULONGINT = ACTIVEBUFFERID()
    DIM DESTINATIONINDEX AS INTEGER = -1
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF BUFFERINDEX <> CLOSINGBUFFERINDEX ANDALSO _
           NOT OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY THEN
            DESTINATIONINDEX = BUFFERINDEX
            EXIT FOR
        END IF
    NEXT BUFFERINDEX
    IF DESTINATIONINDEX < 0 THEN RETURN TRUE
    DIM DESTINATIONBUFFERID AS ULONGINT = OPENBUFFERS(DESTINATIONINDEX).BUFFERID
    IF NOT SWITCHBUFFERINDEX(DESTINATIONINDEX) THEN RETURN FALSE
    REMOVEBUFFERSTATE(CLOSINGBUFFERINDEX)
    ACTIVEBUFFERINDEX = FINDBUFFERBYID(DESTINATIONBUFFERID)
    RETARGETPAGEORIGINS(CLOSINGBUFFERID, DESTINATIONBUFFERID)
    IF ORIGINALBUFFERREADONLY THEN
        DIM ORIGINALBUFFERINDEX AS INTEGER = FINDBUFFERBYID(ORIGINALBUFFERID)
        IF ORIGINALBUFFERINDEX >= 0 THEN
            IF NOT SWITCHBUFFERINDEX(ORIGINALBUFFERINDEX) THEN RETURN FALSE
        END IF
    END IF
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
        IF NOT OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY ANDALSO _
           OPENBUFFERS(BUFFERINDEX).FILECHANGED THEN UNSAVEDCOUNT += 1
    NEXT BUFFERINDEX
    DIM MESSAGE AS STRING = "  CLOSE ALL BUFFERS AND EXIT"
    IF UNSAVEDCOUNT > 0 THEN
        MESSAGE &= " (" & UNSAVEDCOUNT & " UNSAVED)"
    END IF
    MESSAGE &= "? "
    RETURN CONFIRMYESNO(MESSAGE)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                FIND READ-ONLY DOCUMENT BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION FINDREADONLYDOCUMENTBUFFER(BYVAL DOCUMENTNAME AS STRING) AS INTEGER
    DIM MODULEPATH AS ZSTRING * 32768
    GETMODULEFILENAMEA(NULL, @MODULEPATH, 32768)
    DIM DOCUMENTPATH AS STRING = MODULEPATH
    DOCUMENTPATH = LEFT(DOCUMENTPATH, INSTRREV(DOCUMENTPATH, "\")) & _
                   DOCUMENTNAME
    FOR BUFFERINDEX AS INTEGER = 0 TO OPENBUFFERCOUNT - 1
        IF OPENBUFFERS(BUFFERINDEX).BUFFERREADONLY AND _
           BUFFERABSPATH(BUFFERINDEX) = UCASE(DOCUMENTPATH) THEN
            RETURN BUFFERINDEX
        END IF
    NEXT BUFFERINDEX
    RETURN -1
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                OPEN READ-ONLY DOCUMENT BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENREADONLYDOCUMENT(BYVAL DOCUMENTNAME AS STRING) AS BOOLEAN
    IF NOT ENSUREWRITABLEBUFFER() THEN RETURN FALSE
    DIM BUFFERINDEX AS INTEGER = FINDREADONLYDOCUMENTBUFFER(DOCUMENTNAME)
    IF BUFFERINDEX >= 0 THEN RETURN SWITCHBUFFERINDEX(BUFFERINDEX)
    DIM MODULEPATH AS ZSTRING * 32768
    GETMODULEFILENAMEA(NULL, @MODULEPATH, 32768)
    DIM DOCUMENTPATH AS STRING = MODULEPATH
    DOCUMENTPATH = LEFT(DOCUMENTPATH, INSTRREV(DOCUMENTPATH, "\")) & _
                   DOCUMENTNAME
    RETURN LOADFILE(DOCUMENTPATH, ACTIVEBUFFERISVALID(), FALSE, TRUE)
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                    OPEN READ-ONLY HELP BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENHELP() AS BOOLEAN
    RETURN OPENREADONLYDOCUMENT("hackit-help.txt")
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                              TOGGLE HELP PAGE
'--------------------------------------------------------------------------------------------------
FUNCTION TOGGLEHELP() AS BOOLEAN
    DIM HELPBUFFERINDEX AS INTEGER = FINDREADONLYDOCUMENTBUFFER("hackit-help.txt")
    IF HELPBUFFERINDEX >= 0 ANDALSO HELPBUFFERINDEX = ACTIVEBUFFERINDEX THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = FINDBUFFERBYID(HELPTOGGLEORIGINBUFFERID)
        IF ORIGINBUFFERINDEX < 0 THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            RETURN FALSE
        END IF
        HELPTOGGLEORIGINBUFFERID = 0
        RETURN SWITCHBUFFERINDEX(ORIGINBUFFERINDEX)
    END IF
    DIM ORIGINBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
    IF ORIGINBUFFERINDEX < 0 THEN RETURN FALSE
    HELPTOGGLEORIGINBUFFERID = OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERID
    IF OPENHELP() THEN RETURN TRUE
    HELPTOGGLEORIGINBUFFERID = 0
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                               OPEN READ-ONLY CHANGELOG BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENCHANGELOG() AS BOOLEAN
    RETURN OPENREADONLYDOCUMENT("changelog.md")
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                         TOGGLE CHANGELOG PAGE
'--------------------------------------------------------------------------------------------------
FUNCTION TOGGLECHANGELOG() AS BOOLEAN
    DIM CHANGELOGBUFFERINDEX AS INTEGER = FINDREADONLYDOCUMENTBUFFER("changelog.md")
    IF CHANGELOGBUFFERINDEX >= 0 ANDALSO CHANGELOGBUFFERINDEX = ACTIVEBUFFERINDEX THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = FINDBUFFERBYID(CHANGELOGTOGGLEORIGINBUFFERID)
        IF ORIGINBUFFERINDEX < 0 THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            RETURN FALSE
        END IF
        CHANGELOGTOGGLEORIGINBUFFERID = 0
        RETURN SWITCHBUFFERINDEX(ORIGINBUFFERINDEX)
    END IF
    DIM ORIGINBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
    IF ORIGINBUFFERINDEX < 0 THEN RETURN FALSE
    CHANGELOGTOGGLEORIGINBUFFERID = OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERID
    IF OPENCHANGELOG() THEN RETURN TRUE
    CHANGELOGTOGGLEORIGINBUFFERID = 0
    RETURN FALSE
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                 OPEN READ-ONLY LICENSE BUFFER
'--------------------------------------------------------------------------------------------------
FUNCTION OPENLICENSE() AS BOOLEAN
    RETURN OPENREADONLYDOCUMENT("LICENSE.TXT")
END FUNCTION

'--------------------------------------------------------------------------------------------------
'                                                                           TOGGLE LICENSE PAGE
'--------------------------------------------------------------------------------------------------
FUNCTION TOGGLELICENSE() AS BOOLEAN
    DIM LICENSEBUFFERINDEX AS INTEGER = FINDREADONLYDOCUMENTBUFFER("LICENSE.TXT")
    IF LICENSEBUFFERINDEX >= 0 ANDALSO LICENSEBUFFERINDEX = ACTIVEBUFFERINDEX THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = FINDBUFFERBYID(LICENSETOGGLEORIGINBUFFERID)
        IF ORIGINBUFFERINDEX < 0 THEN
            MESSAGEBEEP(MB_ICONEXCLAMATION)
            RETURN FALSE
        END IF
        LICENSETOGGLEORIGINBUFFERID = 0
        RETURN SWITCHBUFFERINDEX(ORIGINBUFFERINDEX)
    END IF
    DIM ORIGINBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
    IF ORIGINBUFFERINDEX < 0 THEN RETURN FALSE
    LICENSETOGGLEORIGINBUFFERID = OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERID
    IF OPENLICENSE() THEN RETURN TRUE
    LICENSETOGGLEORIGINBUFFERID = 0
    RETURN FALSE
END FUNCTION

'==================================================================================================
'                                                                      HANDLE MAIN COMMAND KEYS
'==================================================================================================
DIM SHARED FILECOMMANDHANDLED       AS BOOLEAN
DIM SHARED DEFINITIONCOMMANDHANDLED AS BOOLEAN
DIM SHARED EXECUTECOMMANDHANDLED    AS BOOLEAN
DIM SHARED HELPCOMMANDHANDLED       AS BOOLEAN
DIM SHARED CHANGELOGCOMMANDHANDLED  AS BOOLEAN
DIM SHARED SEARCHCOMMANDHANDLED     AS BOOLEAN
DIM SHARED RUNCOMMANDHANDLED        AS BOOLEAN
DIM SHARED LINTCOMMANDHANDLED       AS BOOLEAN                                                      ' DEBOUNCES F7 AND CTRL+L
DIM SHARED LOGPAGECOMMANDHANDLED    AS BOOLEAN
FUNCTION HANDLEMAINCOMMANDKEYS() AS BOOLEAN
    '----------------------------------------------------------------------------------------------
    '                                          CTRL+TAB / CTRL+SHIFT+TAB (LIVE BUFFER SWITCHER)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCTAB) THEN
        DIM BUFFERLISTEXITREQUESTED AS BOOLEAN
        SHOWBUFFERLIST(IIF(MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT), -1, 1), _
                       BUFFERLISTEXITREQUESTED)
        IF BUFFERLISTEXITREQUESTED THEN RETURN TRUE
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                           F2 (READ-ONLY CHANGELOG BUFFER)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF2) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) THEN
        IF NOT CHANGELOGCOMMANDHANDLED THEN
            TOGGLECHANGELOG()
            CHANGELOGCOMMANDHANDLED = TRUE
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
            END IF
            COMPLETIONCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                           F1 / SHIFT+F1 (READ-ONLY HELP / LICENSE BUFFER)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF1) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) THEN
        IF NOT HELPCOMMANDHANDLED THEN
            IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN
                TOGGLELICENSE()
            ELSE
                TOGGLEHELP()
            END IF
            HELPCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                      F3 / SHIFT+F3 (FIND NEXT / PREVIOUS)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF3) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) THEN
        IF NOT SEARCHCOMMANDHANDLED THEN
            FINDTEXT(FALSE, SCF3)
            SEARCHCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                   F4 / SHIFT+F4 (REPLACE NEXT / PREVIOUS)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF4) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) THEN
        IF NOT SEARCHCOMMANDHANDLED THEN
            FINDTEXT(TRUE, SCF4)
            SEARCHCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                  F5 (EXECUTE COMMAND RUN)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF5) AND _
        NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) AND _
        NOT (MULTIKEY(SCCONTROL) OR MULTIKEY(SCALT)) THEN
        IF NOT RUNCOMMANDHANDLED THEN
            COMPILEANDRUNACTIVEBUFFER()
            RUNCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                            SHIFT+F5 (EXECUTE COMMAND LOG)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF5) AND _
            (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) AND _
        NOT (MULTIKEY(SCCONTROL) OR MULTIKEY(SCALT)) THEN
        IF NOT RUNCOMMANDHANDLED THEN
            COMPILEANDRUNACTIVEBUFFER(TRUE)
            OPENCOMPILERLOG(TRUE)
            RUNCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                             ALT+F5 (EXECUTE COMMAND LOGX)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF5) AND MULTIKEY(SCALT) AND NOT MULTIKEY(SCCONTROL) AND _
        NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) THEN
        IF NOT RUNCOMMANDHANDLED THEN
            COMPILEANDRUNACTIVEBUFFER(TRUE, TRUE)
            OPENCOMPILERLOG(TRUE)
            RUNCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                            CTRL+F5 (EXECUTE COMMAND BUILD)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF5) AND MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND _
        NOT (MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT)) THEN
        IF NOT RUNCOMMANDHANDLED THEN
            COMPILEANDRUNACTIVEBUFFER(FALSE, FALSE, TRUE)                                           ' CTRL+F5 BUILD WITHOUT -EXX
            RUNCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                  F7 / CTRL+L (EXECUTE LINT)
    '----------------------------------------------------------------------------------------------
    IF (MULTIKEY(SCF7) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT)) OR _                    ' F7 OR CTRL+L RUNS LINT
       (MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) AND MULTIKEY(SCL)) THEN
        IF NOT LINTCOMMANDHANDLED THEN
            DISCARDCURRENTINPUTKEY = TRUE
            LINTACTIVEBUFFER()
            LINTCOMMANDHANDLED = TRUE
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                             F10 (READ-ONLY EXECUTION LOG)
    '----------------------------------------------------------------------------------------------
    IF MULTIKEY(SCF10) AND NOT MULTIKEY(SCCONTROL) AND NOT MULTIKEY(SCALT) THEN
        IF NOT LOGPAGECOMMANDHANDLED THEN
            TOGGLECOMPILERLOG()
            LOGPAGECOMMANDHANDLED = TRUE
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
            DIM BUFFERISCLEANANDEMPTY AS BOOLEAN
            BUFFERISCLEANANDEMPTY = (UBOUND(BUFFERTEXT) = 0 AND BUFFERTEXT(0) = "")
            LOADFILE("", NOT ((MULTIKEY(SCLSHIFT) <> 0) OR (MULTIKEY(SCRSHIFT) <> 0) OR _
                              BUFFERISCLEANANDEMPTY <> 0))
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

'--------------------------------------------------------------------------------------------------
'                                                     ROW HAS CONTENT AT ZERO-BASED COLUMN
'--------------------------------------------------------------------------------------------------
FUNCTION ROWHASCONTENTATCOLUMN(BYVAL ROW AS INTEGER, BYVAL COL AS INTEGER) AS BOOLEAN               ' FINDING ALT VERTICAL NAVIGATION TARGETS
    IF ROW < 0 OR ROW > UBOUND(BUFFERTEXT) OR COL < 0 THEN RETURN FALSE
    DIM ROWLENGTH AS INTEGER = LEN(BUFFERTEXT(ROW))
    IF ROWLENGTH < COL OR ROWLENGTH = 0 THEN RETURN FALSE
    IF ROWLENGTH = COL THEN _
        RETURN ASC(MID(BUFFERTEXT(ROW), COL, 1)) > ASCSPACE
    RETURN ASC(MID(BUFFERTEXT(ROW), COL + 1, 1)) > ASCSPACE
END FUNCTION

SUB HANDLENAVIGATIONKEYS(BYVAL NAVKEY AS STRING, BYVAL NAVTEXTKEY AS BOOLEAN, _
                         BYVAL NAVEXTENDEDKEY AS BOOLEAN)
    DIM SCROLLLOCKNAVIGATION AS INTEGER = IIF(LOCKKEYACTIVE(VK_SCROLL), -1, 0)
    DIM ALTDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCALT))
    DIM CONTROLDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCCONTROL))
    DIM SHIFTDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCLSHIFT)) OR CBOOL(MULTIKEY(SCRSHIFT))
    DIM UPDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCUP))
    DIM DOWNDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCDOWN))
    DIM LEFTDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCLEFT))
    DIM RIGHTDOWN AS BOOLEAN = CBOOL(MULTIKEY(SCRIGHT))
    DIM ALTUPDOWN AS BOOLEAN = ALTDOWN ANDALSO VIRTUALKEYDOWN(VK_UP)
    DIM ALTARROWDOWN AS BOOLEAN = ALTDOWN ANDALSO VIRTUALKEYDOWN(VK_DOWN)
    DIM ALTLEFTDOWN AS BOOLEAN = ALTDOWN ANDALSO VIRTUALKEYDOWN(VK_LEFT)
    DIM ALTRIGHTDOWN AS BOOLEAN = ALTDOWN ANDALSO VIRTUALKEYDOWN(VK_RIGHT)
    DIM ALTUPALLOWED AS BOOLEAN
    DIM ALTDOWNALLOWED AS BOOLEAN
    DIM ALTLEFTALLOWED AS BOOLEAN
    DIM ALTRIGHTALLOWED AS BOOLEAN
    IF NOT ((CONTROLDOWN ANDALSO UPDOWN) ORELSE ALTUPDOWN) THEN
        KEYCANTRIGGER(SCUP, TRUE)
    ELSE
        ALTUPALLOWED = KEYCANTRIGGER(SCUP)
    END IF
    IF NOT ((CONTROLDOWN ANDALSO DOWNDOWN) ORELSE ALTARROWDOWN) THEN
        KEYCANTRIGGER(SCDOWN, TRUE)
    ELSE
        ALTDOWNALLOWED = KEYCANTRIGGER(SCDOWN)
    END IF
    IF NOT ((CONTROLDOWN ANDALSO LEFTDOWN) ORELSE ALTLEFTDOWN) THEN
        KEYCANTRIGGER(SCLEFT, TRUE)
    ELSE
        ALTLEFTALLOWED = KEYCANTRIGGER(SCLEFT)
    END IF
    IF NOT ((CONTROLDOWN ANDALSO RIGHTDOWN) ORELSE ALTRIGHTDOWN) THEN
        KEYCANTRIGGER(SCRIGHT, TRUE)
    ELSE
        ALTRIGHTALLOWED = KEYCANTRIGGER(SCRIGHT)
    END IF
    DIM DIRECTALTLEFT AS BOOLEAN = SHIFTDOWN ANDALSO ALTLEFTDOWN ANDALSO ALTLEFTALLOWED
    DIM DIRECTALTRIGHT AS BOOLEAN = SHIFTDOWN ANDALSO ALTRIGHTDOWN ANDALSO ALTRIGHTALLOWED
    DIM DIRECTALTUP AS BOOLEAN = SHIFTDOWN ANDALSO ALTUPDOWN ANDALSO ALTUPALLOWED
    DIM DIRECTALTDOWN AS BOOLEAN = SHIFTDOWN ANDALSO ALTARROWDOWN ANDALSO ALTDOWNALLOWED
    IF BLOCKSELECTIONPRIMED ANDALSO SHIFTDOWN ANDALSO ALTRIGHTDOWN THEN
        BUFFERCOL = SELANCHORCOL
        TARGETCOL = BUFFERCOL
        BLOCKSELECTIONPRIMED = FALSE
    END IF
    IF SELECTMODE = "BLK" THEN
        IF HASNONEMPTYSELECTION() ANDALSO NOT SHIFTDOWN ANDALSO NOT CONTROLDOWN THEN
            IF ALTLEFTDOWN ANDALSO ALTLEFTALLOWED THEN
                MOVEBLOCKSELECTIONINLINE(-1, 1)
                EXIT SUB
            ELSEIF ALTRIGHTDOWN ANDALSO ALTRIGHTALLOWED THEN
                MOVEBLOCKSELECTIONINLINE(1, 1)
                EXIT SUB
            END IF
        END IF
    END IF
    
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
    IF NOT BUFFERREADONLY ANDALSO NOT CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       ((CBOOL(NAVEXTENDEDKEY) ANDALSO CBOOL(ASC(RIGHT(NAVKEY, 1)) = SCLEFT)) ORELSE _
        DIRECTALTLEFT) THEN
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
        PRESERVEHORIZONTALBLOCKSELECTIONWIDTH(-1)
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                          CTRL + CURSOR LEFT (SCROLL LEFT)
    '----------------------------------------------------------------------------------------------
    IF CONTROLDOWN ANDALSO LEFTDOWN ANDALSO CBOOL(SCROLLLOCKNAVIGATION) ANDALSO _
       ALTLEFTALLOWED THEN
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
                PRESERVEHORIZONTALBLOCKSELECTIONWIDTH(-1)
                TARGETCOL = BUFFERCOL
                LEFTSCROLLCURSORMOVED = TRUE
                IF LEFTSCROLLSELECT THEN UPDATESELECTION()
            END IF
            DRAWEDITOR()
            IF LEFTSCROLLCURSORMOVED THEN DRAWSTATUSBAR()
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                            CTRL + CURSOR LEFT (WORD LEFT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY ANDALSO CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       NOT CBOOL(SCROLLLOCKNAVIGATION) ANDALSO _
       ((CBOOL(LEN(NAVKEY) = 2) ANDALSO CBOOL(MULTIKEY(SCLEFT))) ORELSE _
        DIRECTALTLEFT) THEN                                                                         ' SUPPORTING CTRL+SHIFT+ALT WORD SELECTION
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        DIM LEFTWORDSTARTROW AS INTEGER = BUFFERROW
        DIM LEFTWORDSTARTCOL AS INTEGER = BUFFERCOL
        DIM LEFTBLOCKWORDSELECTION AS BOOLEAN
        IF SELECTMODE = "BLK" ANDALSO SELECTING THEN
            IF CBOOL(MULTIKEY(SCLSHIFT)) OR CBOOL(MULTIKEY(SCRSHIFT)) THEN _
                LEFTBLOCKWORDSELECTION = TRUE
        END IF
        IF LEFTBLOCKWORDSELECTION THEN
            IF BUFFERCOL > LEN(BUFFERTEXT(BUFFERROW)) THEN
                BUFFERCOL -= 1
            ELSEIF BUFFERCOL > 0 THEN
                BUFFERCOL = WORDLEFTCOLUMN(BUFFERTEXT(BUFFERROW), BUFFERCOL)
            END IF
        ELSE
            IF BUFFERCOL = 0 ANDALSO BUFFERROW > 0 THEN
                BUFFERROW -= 1
                BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW))
            END IF
            BUFFERCOL = WORDLEFTCOLUMN(BUFFERTEXT(BUFFERROW), BUFFERCOL)
        END IF
        IF BUFFERROW <> LEFTWORDSTARTROW OR BUFFERCOL <> LEFTWORDSTARTCOL THEN _
            PRESERVEHORIZONTALBLOCKSELECTIONWIDTH(-1)
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        REVEALCURSORVERTICALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                              CURSOR RIGHT
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY ANDALSO NOT CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       ((CBOOL(NAVEXTENDEDKEY) ANDALSO CBOOL(ASC(RIGHT(NAVKEY, 1)) = SCRIGHT)) ORELSE _
        DIRECTALTRIGHT) THEN                                                                        ' READING SHIFT+ALT+RIGHT DIRECTLY FROM KEY STATE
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
        PRESERVEHORIZONTALBLOCKSELECTIONWIDTH(1)
        TARGETCOL = BUFFERCOL
        REVEALCURSORHORIZONTALLY()
        FINISHCURSORSELECTIONMOVE()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                        CTRL + CURSOR RIGHT (SCROLL RIGHT)
    '----------------------------------------------------------------------------------------------
    IF CONTROLDOWN ANDALSO RIGHTDOWN ANDALSO CBOOL(SCROLLLOCKNAVIGATION) ANDALSO _
       ALTRIGHTALLOWED THEN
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
                PRESERVEHORIZONTALBLOCKSELECTIONWIDTH(1)
                TARGETCOL = BUFFERCOL
                RIGHTSCROLLCURSORMOVED = TRUE
                IF RIGHTSCROLLSELECT THEN UPDATESELECTION()
            END IF
            DRAWEDITOR()
            IF RIGHTSCROLLCURSORMOVED THEN DRAWSTATUSBAR()
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                          CTRL + CURSOR RIGHT (WORD RIGHT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY ANDALSO CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       NOT CBOOL(SCROLLLOCKNAVIGATION) ANDALSO _
       ((CBOOL(LEN(NAVKEY) = 2) ANDALSO CBOOL(MULTIKEY(SCRIGHT))) ORELSE _
        DIRECTALTRIGHT) THEN                                                                        ' SUPPORTING CTRL+SHIFT+ALT WORD SELECTION
        IF MULTIKEY(SCLSHIFT) OR MULTIKEY(SCRSHIFT) THEN STARTSELECTION()
        DIM RIGHTWORDSTARTROW AS INTEGER = BUFFERROW
        DIM RIGHTWORDSTARTCOL AS INTEGER = BUFFERCOL
        DIM RIGHTBLOCKWORDSELECTION AS BOOLEAN
        IF SELECTMODE = "BLK" ANDALSO SELECTING THEN
            IF CBOOL(MULTIKEY(SCLSHIFT)) OR CBOOL(MULTIKEY(SCRSHIFT)) THEN _
                RIGHTBLOCKWORDSELECTION = TRUE
        END IF
        IF RIGHTBLOCKWORDSELECTION THEN
            IF BUFFERCOL >= LEN(BUFFERTEXT(BUFFERROW)) THEN
                BUFFERCOL += 1
            ELSE
                BUFFERCOL = WORDRIGHTCOLUMN(BUFFERTEXT(BUFFERROW), BUFFERCOL)
            END IF
        ELSE
            IF BUFFERCOL = LEN(BUFFERTEXT(BUFFERROW)) ANDALSO _
               BUFFERROW < UBOUND(BUFFERTEXT) THEN
                BUFFERROW += 1
                DIM TEXTSTART AS INTEGER
                TEXTSTART = LEN(BUFFERTEXT(BUFFERROW)) - LEN(LTRIM(BUFFERTEXT(BUFFERROW)))
                BUFFERCOL = TEXTSTART
            END IF
            BUFFERCOL = WORDRIGHTCOLUMN(BUFFERTEXT(BUFFERROW), BUFFERCOL)
        END IF
        IF BUFFERROW <> RIGHTWORDSTARTROW OR BUFFERCOL <> RIGHTWORDSTARTCOL THEN _
            PRESERVEHORIZONTALBLOCKSELECTIONWIDTH(1)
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
        DIM LINEEND AS INTEGER = LEN(BUFFERTEXT(BUFFERROW))
        IF BUFFERCOL = LINEEND THEN
            BUFFERCOL = TEXTEND
        ELSE
            BUFFERCOL = LINEEND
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
    '                                                    ALT + CURSOR UP (PREVIOUS CONTENT ROW)
    '----------------------------------------------------------------------------------------------
    IF ALTUPDOWN ANDALSO NOT SHIFTDOWN ANDALSO _
       NOT CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       ALTUPALLOWED THEN
        DIM TARGETROW AS INTEGER = BUFFERROW - 1
        DO WHILE TARGETROW >= 0
            IF ROWHASCONTENTATCOLUMN(TARGETROW, BUFFERCOL) THEN EXIT DO
            TARGETROW -= 1
        LOOP
        IF TARGETROW >= 0 THEN
            IF CBOOL(MULTIKEY(SCLSHIFT)) OR CBOOL(MULTIKEY(SCRSHIFT)) THEN _
                STARTSELECTION()
            BUFFERROW = TARGETROW
            TARGETCOL = BUFFERCOL
            IF BUFFERROW < BUFFERTOP THEN BUFFERTOP = BUFFERROW
            REVEALCURSORHORIZONTALLY()
            FINISHCURSORSELECTIONMOVE()
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                                 CURSOR UP
    '----------------------------------------------------------------------------------------------
    IF NOT CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       ((CBOOL(NAVEXTENDEDKEY) ANDALSO CBOOL(ASC(RIGHT(NAVKEY, 1)) = SCUP) ANDALSO _
         NOT ALTDOWN) ORELSE DIRECTALTUP) THEN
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
    IF (CONTROLDOWN ANDALSO UPDOWN ANDALSO ALTUPALLOWED) OR (MOUSEWHLUP = TRUE) THEN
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
    '                                                  ALT + CURSOR DOWN (NEXT CONTENT ROW)
    '----------------------------------------------------------------------------------------------
    IF ALTARROWDOWN ANDALSO NOT SHIFTDOWN ANDALSO _
       NOT CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       ALTDOWNALLOWED THEN
        DIM TARGETROW AS INTEGER = BUFFERROW + 1
        DO WHILE TARGETROW <= UBOUND(BUFFERTEXT)
            IF ROWHASCONTENTATCOLUMN(TARGETROW, BUFFERCOL) THEN EXIT DO
            TARGETROW += 1
        LOOP
        IF TARGETROW <= UBOUND(BUFFERTEXT) THEN
            IF CBOOL(MULTIKEY(SCLSHIFT)) OR CBOOL(MULTIKEY(SCRSHIFT)) THEN _
                STARTSELECTION()
            BUFFERROW = TARGETROW
            TARGETCOL = BUFFERCOL
            IF BUFFERROW > BUFFERTOP + VISIBLEROWS - 1 THEN _
                BUFFERTOP = BUFFERROW - VISIBLEROWS + 1
            REVEALCURSORHORIZONTALLY()
            FINISHCURSORSELECTIONMOVE()
        END IF
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                               CURSOR DOWN
    '----------------------------------------------------------------------------------------------
    IF NOT CBOOL(MULTIKEY(SCCONTROL)) ANDALSO _
       ((CBOOL(NAVEXTENDEDKEY) ANDALSO CBOOL(ASC(RIGHT(NAVKEY, 1)) = SCDOWN) ANDALSO _
         NOT ALTDOWN) ORELSE DIRECTALTDOWN) THEN                                                    ' REPEATING SHIFT+ALT+DOWN BLOCK SELECTION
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
    IF (CONTROLDOWN ANDALSO DOWNDOWN ANDALSO ALTDOWNALLOWED) OR _
       (MOUSEWHLDOWN = TRUE) THEN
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
    IF EDITTEXTKEY ANDALSO ASC(EDITKEY) = ASCDELETE THEN EXIT SUB
    
    '----------------------------------------------------------------------------------------------
    '                                                                                     ENTER
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) = ASCENTER THEN
        DIM ENTERSELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
        DIM ENTEROPENINGROW AS INTEGER = BUFFERROW
        DIM ENTERCLOSINGSTATEMENT AS STRING                                                         ' CLASSIFYING THE FINISHED OPENER BEFORE SPLITTING
        IF IDENTIFIERCOMPLETIONENABLED ANDALSO NOT ENTERSELECTION THEN _
            ENTERCLOSINGSTATEMENT = _
                MATCHINGCLOSINGSTATEMENT(BUFFERTEXT(BUFFERROW), BUFFERCOL)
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
        IF IDENTIFIERCOMPLETIONENABLED ANDALSO NOT ENTERSELECTION ANDALSO _
           ROWOPENSINDENTEDSTATEMENT(LEFTPART) THEN _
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
        IF ENTERCLOSINGSTATEMENT = "IF" THEN
            COMPLETEIFCLOSINGSTATEMENT(ENTEROPENINGROW)
        ELSEIF ENTERCLOSINGSTATEMENT <> "" THEN
            CHOOSESINGLECLOSINGSTATEMENT(ENTERCLOSINGSTATEMENT, ENTEROPENINGROW)
        END IF
        REDRAWALL()
    END IF
    
    '----------------------------------------------------------------------------------------------
    '                                                                  BACKSPACE (INCL. DEDENT)
    '----------------------------------------------------------------------------------------------
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) = ASCBACKSPACE THEN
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
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) = ASCTAB AND NOT MULTIKEY(SCCONTROL) THEN
        DIM BLOCKTABSPACES AS INTEGER = TABSPACES - (SELECTLEFT MOD TABSPACES)
        IF SELECTMODE = "BLK" THEN
            IF HASNONEMPTYSELECTION() ANDALSO NOT BLOCKSELECTIONININDENTAREA() THEN
                IF MOVEBLOCKSELECTIONINLINE(1, BLOCKTABSPACES) THEN EXIT SUB
            END IF
        END IF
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
        IF SELECTMODE = "BLK" THEN
            IF HASNONEMPTYSELECTION() ANDALSO NOT BLOCKSELECTIONININDENTAREA() THEN
                DIM BLOCKBACKSPACES AS INTEGER = SELECTLEFT MOD TABSPACES
                IF BLOCKBACKSPACES = 0 THEN BLOCKBACKSPACES = TABSPACES
                IF BLOCKBACKSPACES > SELECTLEFT THEN BLOCKBACKSPACES = SELECTLEFT
                IF MOVEBLOCKSELECTIONINLINE(-1, BLOCKBACKSPACES) THEN EXIT SUB
            END IF
        END IF
        DIM DEDENTSELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
        DIM DEDENTSTARTROW AS INTEGER = IIF(DEDENTSELECTION, SELECTTOP, BUFFERROW)
        DIM DEDENTROWCOUNT AS INTEGER = IIF(DEDENTSELECTION, _
                                            SELECTBOTTOM - SELECTTOP + 1, 1)
        BEGINBUFFEREDIT(DEDENTSTARTROW, DEDENTROWCOUNT, DEDENTROWCOUNT)
        IF (SELECTING <> 0) ANDALSO (SELECTMODE = "LIN" ORELSE SELECTMODE = "BLK") ANDALSO _
           SELECTTOP < SELECTBOTTOM THEN
            DIM DEDENTBOTTOM AS INTEGER = SELECTBOTTOM
            IF SELECTMODE = "LIN" THEN _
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
    IF NOT BUFFERREADONLY AND EDITTEXTKEY AND ASC(EDITKEY) >= ASCSPACE THEN
        IF EDITKEY = " " ANDALSO SHIFTBLOCKSELECTIONRIGHT(1) THEN EXIT SUB
        IF EDITKEY <> " " ANDALSO INSERTTEXTLEFTBLOCKSELECTION(EDITKEY) THEN EXIT SUB
        DIM TYPINGSELECTION AS BOOLEAN = HASNONEMPTYSELECTION()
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
        IF NOT NORMALKEYSELECTION ANDALSO BUFFERTOP = TYPINGTOP ANDALSO _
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
                IF BUFFERREADONLY ANDALSO JUMPTOLOGDIAGNOSTIC(NEWROW) THEN                          ' CLICK ON A LOG DIAGNOSTIC
                    MOUSEDRAGGING = TRUE
                    EXIT SUB
                END IF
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
                IF SELECTMODE = "BLK" THEN
                    SELANCHORCOL = MOUSEDRAGANCHORCOL
                    IF BUFFERROW <> SELANCHORROW ANDALSO BUFFERCOL = SELANCHORCOL THEN _            ' ENFORCING ONE-COLUMN MOUSE BLOCK WIDTH
                        BUFFERCOL += 1
                    TARGETCOL = BUFFERCOL
                END IF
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
DIM BUILTINPAGEARGUMENT AS BOOLEAN
DIM STARTUPREADONLY AS BOOLEAN
FOR ARG AS INTEGER = 1 TO ARGCOUNT
    DIM PAGEARGUMENT AS STRING = UCASE(COMMAND(ARG))
    IF PAGEARGUMENT = "--READONLY" THEN STARTUPREADONLY = TRUE                                     ' OPEN FILE ARGUMENTS AS VIEWER
    IF PAGEARGUMENT = "--HELP" OR PAGEARGUMENT = "-H" OR PAGEARGUMENT = "-?" OR _
       PAGEARGUMENT = "/H" OR PAGEARGUMENT = "/?" OR _
       PAGEARGUMENT = "--CHANGELOG" OR PAGEARGUMENT = "--LICENSE" THEN
        BUILTINPAGEARGUMENT = TRUE
    END IF
NEXT ARG
IF BUILTINPAGEARGUMENT THEN STARTUPBUFFEROPENED = NEWFILE()
FOR ARG AS INTEGER = 1 TO ARGCOUNT
    DIM STARTUPARGUMENT AS STRING = COMMAND(ARG)
    DIM UPPERSTARTUPARGUMENT AS STRING = UCASE(STARTUPARGUMENT)
    DIM ARGUMENTOPENED AS BOOLEAN
    IF UPPERSTARTUPARGUMENT = "--HELP" OR _
       UPPERSTARTUPARGUMENT = "-H" OR _
       UPPERSTARTUPARGUMENT = "-?" OR _
       UPPERSTARTUPARGUMENT = "/H" OR _
       UPPERSTARTUPARGUMENT = "/?" THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
        IF ORIGINBUFFERINDEX >= 0 THEN _
            HELPTOGGLEORIGINBUFFERID = OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERID
        ARGUMENTOPENED = OPENHELP()
    ELSEIF UPPERSTARTUPARGUMENT = "--CHANGELOG" THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
        IF ORIGINBUFFERINDEX >= 0 THEN _
            CHANGELOGTOGGLEORIGINBUFFERID = OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERID
        ARGUMENTOPENED = OPENCHANGELOG()
    ELSEIF UPPERSTARTUPARGUMENT = "--LICENSE" THEN
        DIM ORIGINBUFFERINDEX AS INTEGER = WRITABLECONTEXTBUFFERINDEX()
        IF ORIGINBUFFERINDEX >= 0 THEN _
            LICENSETOGGLEORIGINBUFFERID = OPENBUFFERS(ORIGINBUFFERINDEX).BUFFERID
        ARGUMENTOPENED = OPENLICENSE()
    ELSEIF UPPERSTARTUPARGUMENT = "--VERSION" THEN
        ARGUMENTOPENED = FALSE
    ELSEIF UPPERSTARTUPARGUMENT = "--READONLY" THEN
        ARGUMENTOPENED = FALSE
    ELSEIF ISVALIDFILETYPE(STARTUPARGUMENT) THEN
        FOR CHARACTERINDEX AS INTEGER = 0 TO LEN(STARTUPARGUMENT) - 1                              ' ACCEPT / AS PATH SEPARATOR
            IF STARTUPARGUMENT[CHARACTERINDEX] = ASCSLASH THEN _
                STARTUPARGUMENT[CHARACTERINDEX] = ASCBACKSLASH
        NEXT CHARACTERINDEX
        ARGUMENTOPENED = LOADFILE(STARTUPARGUMENT, ACTIVEBUFFERISVALID(), _
                                  FALSE, STARTUPREADONLY)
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
    IF (SHOWMOUSESTATUS AND MOUSECHANGED) OR _
        CAPSLOCKSTATUS <> LASTCAPSLOCKSTATUS OR _
        NUMLOCKSTATUS <> LASTNUMLOCKSTATUS THEN _
            DRAWSTATUSBAR()                                 ' UPDATE MOUSE AND CAPSLOCK STATUS
    LASTCAPSLOCKSTATUS = CAPSLOCKSTATUS
    LASTNUMLOCKSTATUS = NUMLOCKSTATUS
    KEY = INKEY                                             ' GET KEY FROM KEYBOARD BUFFER
    DIM CONTROLKEYDOWN AS BOOLEAN = (MULTIKEY(SCCONTROL) <> 0)
    DIM CONTROLPREVIEWKEYSDOWN AS BOOLEAN = _
        CTRLHOTKEYPREVIEWENABLED ANDALSO ONLYCONTROLPREVIEWKEYSPRESSED()
    IF NOT CONTROLKEYDOWN THEN
        IF CTRLHOTKEYPREVIEWACTIVE THEN
            CTRLHOTKEYPREVIEWACTIVE = FALSE
            DRAWSTATUSBAR()
        END IF
    ELSEIF NOT CONTROLPREVIEWKEYSDOWN THEN
        IF CTRLHOTKEYPREVIEWACTIVE THEN
            CTRLHOTKEYPREVIEWACTIVE = FALSE
            DRAWSTATUSBAR()
        END IF
    ELSEIF NOT BUFFERREADONLY THEN
        IF NOT CTRLHOTKEYPREVIEWACTIVE THEN
            CTRLHOTKEYPREVIEWACTIVE = TRUE
            DRAWSTATUSBAR()
        END IF
    END IF
    EXTENDEDKEY = (LEN(KEY) = 2 AND _
                   (ASC(LEFT(KEY, 1)) = 0 OR _
                    ASC(LEFT(KEY, 1)) = 255))               ' EXTENDED KEYS START WITH &H0 OR &HF
    TEXTKEY     = (LEN(KEY) > 0 AND NOT EXTENDEDKEY)        ' TEXT KEYS DON'T
    IF LEN(KEY) > 1 THEN                                    ' IF IT IS NOT A SINGLE TEXT CHARACTER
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
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCD)) THEN DEFINITIONCOMMANDHANDLED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCE)) THEN EXECUTECOMMANDHANDLED = FALSE
    IF NOT (MULTIKEY(SCCONTROL) AND MULTIKEY(SCI)) THEN COMPLETIONCOMMANDHANDLED = FALSE
    IF NOT MULTIKEY(SCF1) THEN HELPCOMMANDHANDLED = FALSE
    IF NOT MULTIKEY(SCF2) THEN CHANGELOGCOMMANDHANDLED = FALSE
    IF NOT MULTIKEY(SCF3) AND NOT MULTIKEY(SCF4) THEN SEARCHCOMMANDHANDLED = FALSE
    IF NOT MULTIKEY(SCF5) THEN RUNCOMMANDHANDLED = FALSE
    IF NOT (MULTIKEY(SCF7) OR (MULTIKEY(SCCONTROL) AND MULTIKEY(SCL))) THEN _                       ' RE-ARMS F7 AND CTRL+L
        LINTCOMMANDHANDLED = FALSE
    IF NOT MULTIKEY(SCF10) THEN LOGPAGECOMMANDHANDLED = FALSE
    IF LEN(KEY) > 0 THEN
        DIM ENDTYPINGWITHKEY AS BOOLEAN = NOT (TEXTKEY ANDALSO ASC(KEY) >= ASCSPACE)
        IF IDENTIFIERDECLARATIONEDITBUFFERID = ACTIVEBUFFERID() ANDALSO _
           IDENTIFIERDECLARATIONEDITROW >= 0 THEN
            DIM RELEASEDECLARATIONEDIT AS BOOLEAN
            IF EXTENDEDKEY THEN
                RELEASEDECLARATIONEDIT = _
                    ASC(RIGHT(KEY, 1)) <> SCDELETE
            ELSEIF TEXTKEY THEN
                IF ASC(KEY) < ASCSPACE ANDALSO _
                   ASC(KEY) <> ASCBACKSPACE ANDALSO ASC(KEY) <> ASCTAB ANDALSO _
                   ASC(KEY) <> ASCDELETE THEN _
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

    IF TEXTKEY AND ASC(KEY) = ASCESCAPE THEN
        CLEARSELECTION()
        REDRAWALL()
        KEY = ""
        TEXTKEY = FALSE
    END IF
    
    SYNCHRONIZEMODIFIERSELECTIONMODE()
    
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
    
    IF BUFFERREADONLY THEN
        IF TEXTKEY ANDALSO LEN(KEY) = 1 THEN
            IF ASC(KEY) = ASCENTER THEN
                IF JUMPTOLOGDIAGNOSTIC(BUFFERROW) THEN                                              ' ENTER ON A LOG DIAGNOSTIC
                    KEY = ""
                    TEXTKEY = FALSE
                END IF
            END IF
        END IF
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
