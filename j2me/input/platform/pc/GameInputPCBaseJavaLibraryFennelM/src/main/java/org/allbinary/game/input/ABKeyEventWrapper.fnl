;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var ABKeyEventWrapper {})
(tset package.loaded "org.allbinary.game.input.ABKeyEventWrapper" ABKeyEventWrapper)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set ABKeyEventWrapper.__index ABKeyEventWrapper)
(set ABKeyEventWrapper.className "ABKeyEventWrapper")
(set ABKeyEventWrapper.javaClassName "org.allbinary.game.input.ABKeyEventWrapper")
(fn ABKeyEventWrapper._init_fields [self]
  (set self.VK_ENTER 10)
  (set self.VK_BACK_SPACE 8)
  (set self.VK_TAB 9)
  (set self.VK_CANCEL 3)
  (set self.VK_CLEAR 12)
  (set self.VK_SHIFT 16)
  (set self.VK_CONTROL 17)
  (set self.VK_ALT 18)
  (set self.VK_PAUSE 19)
  (set self.VK_CAPS_LOCK 20)
  (set self.VK_ESCAPE 27)
  (set self.VK_SPACE 32)
  (set self.VK_PAGE_UP 33)
  (set self.VK_PAGE_DOWN 34)
  (set self.VK_END 35)
  (set self.VK_HOME 36)
  (set self.VK_LEFT 37)
  (set self.VK_UP 38)
  (set self.VK_RIGHT 39)
  (set self.VK_DOWN 40)
  (set self.VK_COMMA 44)
  (set self.VK_MINUS 45)
  (set self.VK_PERIOD 46)
  (set self.VK_SLASH 47)
  (set self.VK_0 48)
  (set self.VK_1 49)
  (set self.VK_2 50)
  (set self.VK_3 51)
  (set self.VK_4 52)
  (set self.VK_5 53)
  (set self.VK_6 54)
  (set self.VK_7 55)
  (set self.VK_8 56)
  (set self.VK_9 57)
  (set self.VK_SEMICOLON 59)
  (set self.VK_EQUALS 61)
  (set self.VK_A 65)
  (set self.VK_B 66)
  (set self.VK_C 67)
  (set self.VK_D 68)
  (set self.VK_E 69)
  (set self.VK_F 70)
  (set self.VK_G 71)
  (set self.VK_H 72)
  (set self.VK_I 73)
  (set self.VK_J 74)
  (set self.VK_K 75)
  (set self.VK_L 76)
  (set self.VK_M 77)
  (set self.VK_N 78)
  (set self.VK_O 79)
  (set self.VK_P 80)
  (set self.VK_Q 81)
  (set self.VK_R 82)
  (set self.VK_S 83)
  (set self.VK_T 84)
  (set self.VK_U 85)
  (set self.VK_V 86)
  (set self.VK_W 87)
  (set self.VK_X 88)
  (set self.VK_Y 89)
  (set self.VK_Z 90)
  (set self.VK_OPEN_BRACKET 91)
  (set self.VK_BACK_SLASH 92)
  (set self.VK_CLOSE_BRACKET 93)
  (set self.VK_NUMPAD0 96)
  (set self.VK_NUMPAD1 97)
  (set self.VK_NUMPAD2 98)
  (set self.VK_NUMPAD3 99)
  (set self.VK_NUMPAD4 100)
  (set self.VK_NUMPAD5 101)
  (set self.VK_NUMPAD6 102)
  (set self.VK_NUMPAD7 103)
  (set self.VK_NUMPAD8 104)
  (set self.VK_NUMPAD9 105)
  (set self.VK_MULTIPLY 106)
  (set self.VK_ADD 107)
  (set self.VK_SEPARATER 108)
  (set self.VK_SEPARATOR 108)
  (set self.VK_SUBTRACT 109)
  (set self.VK_DECIMAL 110)
  (set self.VK_DIVIDE 111)
  (set self.VK_DELETE 127)
  (set self.VK_NUM_LOCK 144)
  (set self.VK_SCROLL_LOCK 145)
  (set self.VK_F1 112)
  (set self.VK_F2 113)
  (set self.VK_F3 114)
  (set self.VK_F4 115)
  (set self.VK_F5 116)
  (set self.VK_F6 117)
  (set self.VK_F7 118)
  (set self.VK_F8 119)
  (set self.VK_F9 120)
  (set self.VK_F10 121)
  (set self.VK_F11 122)
  (set self.VK_F12 123)
  (set self.VK_F13 61440)
  (set self.VK_F14 61441)
  (set self.VK_F15 61442)
  (set self.VK_F16 61443)
  (set self.VK_F17 61444)
  (set self.VK_F18 61445)
  (set self.VK_F19 61446)
  (set self.VK_F20 61447)
  (set self.VK_F21 61448)
  (set self.VK_F22 61449)
  (set self.VK_F23 61450)
  (set self.VK_F24 61451)
  (set self.VK_PRINTSCREEN 154)
  (set self.VK_INSERT 155)
  (set self.VK_HELP 156)
  (set self.VK_META 157)
  (set self.VK_BACK_QUOTE 192)
  (set self.VK_QUOTE 222)
  (set self.VK_KP_UP 224)
  (set self.VK_KP_DOWN 225)
  (set self.VK_KP_LEFT 226)
  (set self.VK_KP_RIGHT 227)
  (set self.VK_DEAD_GRAVE 128)
  (set self.VK_DEAD_ACUTE 129)
  (set self.VK_DEAD_CIRCUMFLEX 130)
  (set self.VK_DEAD_TILDE 131)
  (set self.VK_DEAD_MACRON 132)
  (set self.VK_DEAD_BREVE 133)
  (set self.VK_DEAD_ABOVEDOT 134)
  (set self.VK_DEAD_DIAERESIS 135)
  (set self.VK_DEAD_ABOVERING 136)
  (set self.VK_DEAD_DOUBLEACUTE 137)
  (set self.VK_DEAD_CARON 138)
  (set self.VK_DEAD_CEDILLA 139)
  (set self.VK_DEAD_OGONEK 140)
  (set self.VK_DEAD_IOTA 141)
  (set self.VK_DEAD_VOICED_SOUND 142)
  (set self.VK_DEAD_SEMIVOICED_SOUND 143)
  (set self.VK_AMPERSAND 150)
  (set self.VK_ASTERISK 151)
  (set self.VK_QUOTEDBL 152)
  (set self.VK_LESS 153)
  (set self.VK_GREATER 160)
  (set self.VK_BRACELEFT 161)
  (set self.VK_BRACERIGHT 162)
  (set self.VK_AT 512)
  (set self.VK_COLON 513)
  (set self.VK_CIRCUMFLEX 514)
  (set self.VK_DOLLAR 515)
  (set self.VK_EURO_SIGN 516)
  (set self.VK_EXCLAMATION_MARK 517)
  (set self.VK_INVERTED_EXCLAMATION_MARK 518)
  (set self.VK_LEFT_PARENTHESIS 519)
  (set self.VK_NUMBER_SIGN 520)
  (set self.VK_PLUS 521)
  (set self.VK_RIGHT_PARENTHESIS 522)
  (set self.VK_UNDERSCORE 523)
  (set self.VK_WINDOWS 524)
  (set self.VK_CONTEXT_MENU 525)
  (set self.VK_FINAL 24)
  (set self.VK_CONVERT 28)
  (set self.VK_NONCONVERT 29)
  (set self.VK_ACCEPT 30)
  (set self.VK_MODECHANGE 31)
  (set self.VK_KANA 21)
  (set self.VK_KANJI 25)
  (set self.VK_ALPHANUMERIC 240)
  (set self.VK_KATAKANA 241)
  (set self.VK_HIRAGANA 242)
  (set self.VK_FULL_WIDTH 243)
  (set self.VK_HALF_WIDTH 244)
  (set self.VK_ROMAN_CHARACTERS 245)
  (set self.VK_ALL_CANDIDATES 256)
  (set self.VK_PREVIOUS_CANDIDATE 257)
  (set self.VK_CODE_INPUT 258)
  (set self.VK_JAPANESE_KATAKANA 259)
  (set self.VK_JAPANESE_HIRAGANA 260)
  (set self.VK_JAPANESE_ROMAN 261)
  (set self.VK_KANA_LOCK 262)
  (set self.VK_INPUT_METHOD_ON_OFF 263)
  (set self.VK_CUT 65489)
  (set self.VK_COPY 65485)
  (set self.VK_PASTE 65487)
  (set self.VK_UNDO 65483)
  (set self.VK_AGAIN 65481)
  (set self.VK_FIND 65488)
  (set self.VK_PROPS 65482)
  (set self.VK_STOP 65480)
  (set self.VK_COMPOSE 65312)
  (set self.VK_ALT_GRAPH 65406)
  (set self.VK_BEGIN 65368)
  (set self.VK_UNDEFINED 0))
(fn ABKeyEventWrapper._jinit [self]
  (ABKeyEventWrapper._init_fields self)
  self)
(fn ABKeyEventWrapper.new []
  (ABKeyEventWrapper._jinit (setmetatable {} ABKeyEventWrapper)))
(fn ABKeyEventWrapper.getInstance []
  ABKeyEventWrapper.instance_f)
(set ABKeyEventWrapper.instance_f (ABKeyEventWrapper.new))
ABKeyEventWrapper

