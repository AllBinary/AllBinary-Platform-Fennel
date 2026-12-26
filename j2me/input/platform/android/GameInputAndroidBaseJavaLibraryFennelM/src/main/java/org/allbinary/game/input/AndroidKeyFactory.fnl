;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AndroidKeyFactory {})
(tset package.loaded "org.allbinary.game.input.AndroidKeyFactory" AndroidKeyFactory)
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
(var KeyEvent (java_lazy "android.view.KeyEvent"))
(var ActivityFractureUtil (require "org.allbinary.android.ActivityFractureUtil"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AndroidGameKey (java_lazy "org.allbinary.game.input.AndroidGameKey"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set AndroidKeyFactory.__index AndroidKeyFactory)
(set AndroidKeyFactory.className "AndroidKeyFactory")
(set AndroidKeyFactory.javaClassName "org.allbinary.game.input.AndroidKeyFactory")
(setmetatable AndroidKeyFactory {"__index" ActivityFractureUtil})
(fn AndroidKeyFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.UNKNOWN (AndroidGameKey.new KeyEvent.KEYCODE_UNKNOWN "UNKNOWN"))
  (set self.KEYCODE_BUTTON_L1 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_R1 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_THUMBR self.UNKNOWN)
  (set self.KEYCODE_BUTTON_THUMBL self.UNKNOWN)
  (set self.KEYCODE_BUTTON_START self.UNKNOWN)
  (set self.KEYCODE_BUTTON_MODE self.UNKNOWN)
  (set self.KEYCODE_BUTTON_B self.UNKNOWN)
  (set self.KEYCODE_BUTTON_A self.UNKNOWN)
  (set self.KEYCODE_BUTTON_X self.UNKNOWN)
  (set self.KEYCODE_BUTTON_Y self.UNKNOWN)
  (set self.KEYCODE_BUTTON_L2 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_R2 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_SELECT self.UNKNOWN)
  (set self.KEYCODE_BUTTON_C self.UNKNOWN)
  (set self.KEYCODE_BUTTON_Z self.UNKNOWN)
  (set self.KEYCODE_BUTTON_1 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_10 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_11 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_12 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_13 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_14 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_15 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_16 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_2 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_3 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_4 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_5 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_6 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_7 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_8 self.UNKNOWN)
  (set self.KEYCODE_BUTTON_9 self.UNKNOWN)
  (set self.SOFT_LEFT (AndroidGameKey.new KeyEvent.KEYCODE_SOFT_LEFT "SOFT_LEFT"))
  (set self.SOFT_RIGHT (AndroidGameKey.new KeyEvent.KEYCODE_SOFT_RIGHT "SOFT_RIGHT"))
  (set self.HOME (AndroidGameKey.new KeyEvent.KEYCODE_HOME "HOME"))
  (set self.BACK (AndroidGameKey.new KeyEvent.KEYCODE_BACK "BACK"))
  (set self.CALL (AndroidGameKey.new KeyEvent.KEYCODE_CALL "CALL"))
  (set self.ENDCALL (AndroidGameKey.new KeyEvent.KEYCODE_ENDCALL "ENDCALL"))
  (set self.ZERO (AndroidGameKey.new KeyEvent.KEYCODE_0 (. (CommonPhoneStrings.getInstance) "ZERO")))
  (set self.ONE (AndroidGameKey.new KeyEvent.KEYCODE_1 (. (CommonPhoneStrings.getInstance) "ONE")))
  (set self.TWO (AndroidGameKey.new KeyEvent.KEYCODE_2 (. (CommonPhoneStrings.getInstance) "TWO")))
  (set self.THREE (AndroidGameKey.new KeyEvent.KEYCODE_3 (. (CommonPhoneStrings.getInstance) "THREE")))
  (set self.FOUR (AndroidGameKey.new KeyEvent.KEYCODE_4 (. (CommonPhoneStrings.getInstance) "FOUR")))
  (set self.FIVE (AndroidGameKey.new KeyEvent.KEYCODE_5 (. (CommonPhoneStrings.getInstance) "FIVE")))
  (set self.SIX (AndroidGameKey.new KeyEvent.KEYCODE_6 (. (CommonPhoneStrings.getInstance) "SIX")))
  (set self.SEVEN (AndroidGameKey.new KeyEvent.KEYCODE_7 (. (CommonPhoneStrings.getInstance) "SEVEN")))
  (set self.EIGHT (AndroidGameKey.new KeyEvent.KEYCODE_8 (. (CommonPhoneStrings.getInstance) "EIGHT")))
  (set self.NINE (AndroidGameKey.new KeyEvent.KEYCODE_9 (. (CommonPhoneStrings.getInstance) "NINE")))
  (set self.STAR (AndroidGameKey.new KeyEvent.KEYCODE_STAR (. (CommonPhoneStrings.getInstance) "STAR")))
  (set self.POUND (AndroidGameKey.new KeyEvent.KEYCODE_POUND (. (CommonPhoneStrings.getInstance) "POUND")))
  (set self.DPAD_UP (AndroidGameKey.new KeyEvent.KEYCODE_DPAD_UP "UP"))
  (set self.DPAD_DOWN (AndroidGameKey.new KeyEvent.KEYCODE_DPAD_DOWN "DOWN"))
  (set self.DPAD_LEFT (AndroidGameKey.new KeyEvent.KEYCODE_DPAD_LEFT "LEFT"))
  (set self.DPAD_RIGHT (AndroidGameKey.new KeyEvent.KEYCODE_DPAD_RIGHT "RIGHT"))
  (set self.DPAD_CENTER (AndroidGameKey.new KeyEvent.KEYCODE_DPAD_CENTER "CENTER"))
  (set self.VOLUME_UP (AndroidGameKey.new KeyEvent.KEYCODE_VOLUME_UP "VOLUME_UP"))
  (set self.VOLUME_DOWN (AndroidGameKey.new KeyEvent.KEYCODE_VOLUME_DOWN "VOLUME_DOWN"))
  (set self.POWER (AndroidGameKey.new KeyEvent.KEYCODE_POWER "POWER"))
  (set self.CAMERA (AndroidGameKey.new KeyEvent.KEYCODE_CAMERA "CAMERA"))
  (set self.CLEAR (AndroidGameKey.new KeyEvent.KEYCODE_CLEAR "CLEAR"))
  (set self.A (AndroidGameKey.new KeyEvent.KEYCODE_A "A"))
  (set self.B (AndroidGameKey.new KeyEvent.KEYCODE_B "B"))
  (set self.C (AndroidGameKey.new KeyEvent.KEYCODE_C "C"))
  (set self.D (AndroidGameKey.new KeyEvent.KEYCODE_D "D"))
  (set self.E (AndroidGameKey.new KeyEvent.KEYCODE_E "E"))
  (set self.F (AndroidGameKey.new KeyEvent.KEYCODE_F "F"))
  (set self.G (AndroidGameKey.new KeyEvent.KEYCODE_G "G"))
  (set self.H (AndroidGameKey.new KeyEvent.KEYCODE_H "H"))
  (set self.I (AndroidGameKey.new KeyEvent.KEYCODE_I "I"))
  (set self.J (AndroidGameKey.new KeyEvent.KEYCODE_J "J"))
  (set self.K (AndroidGameKey.new KeyEvent.KEYCODE_K "K"))
  (set self.L (AndroidGameKey.new KeyEvent.KEYCODE_L "L"))
  (set self.M (AndroidGameKey.new KeyEvent.KEYCODE_M "M"))
  (set self.N (AndroidGameKey.new KeyEvent.KEYCODE_N "N"))
  (set self.O (AndroidGameKey.new KeyEvent.KEYCODE_O "O"))
  (set self.P (AndroidGameKey.new KeyEvent.KEYCODE_P "P"))
  (set self.Q (AndroidGameKey.new KeyEvent.KEYCODE_Q "Q"))
  (set self.R (AndroidGameKey.new KeyEvent.KEYCODE_R "R"))
  (set self.S (AndroidGameKey.new KeyEvent.KEYCODE_S "S"))
  (set self.T (AndroidGameKey.new KeyEvent.KEYCODE_T "T"))
  (set self.U (AndroidGameKey.new KeyEvent.KEYCODE_U "U"))
  (set self.V (AndroidGameKey.new KeyEvent.KEYCODE_V "V"))
  (set self.W (AndroidGameKey.new KeyEvent.KEYCODE_W "W"))
  (set self.X (AndroidGameKey.new KeyEvent.KEYCODE_X "X"))
  (set self.Y (AndroidGameKey.new KeyEvent.KEYCODE_Y "Y"))
  (set self.Z (AndroidGameKey.new KeyEvent.KEYCODE_Z "Z"))
  (set self.COMMA (AndroidGameKey.new KeyEvent.KEYCODE_COMMA "COMMA"))
  (set self.PERIOD (AndroidGameKey.new KeyEvent.KEYCODE_PERIOD (. (AbPathData.getInstance) "EXTENSION_SEP")))
  (set self.ALT_LEFT (AndroidGameKey.new KeyEvent.KEYCODE_ALT_LEFT "ALT_LEFT"))
  (set self.ALT_RIGHT (AndroidGameKey.new KeyEvent.KEYCODE_ALT_RIGHT "ALT_RIGHT"))
  (set self.SHIFT_LEFT (AndroidGameKey.new KeyEvent.KEYCODE_SHIFT_LEFT "SHIFT_LEFT"))
  (set self.SHIFT_RIGHT (AndroidGameKey.new KeyEvent.KEYCODE_SHIFT_RIGHT "SHIFT_RIGHT"))
  (set self.TAB (AndroidGameKey.new KeyEvent.KEYCODE_TAB "TAB"))
  (set self.SPACE (AndroidGameKey.new KeyEvent.KEYCODE_SPACE "SPACE"))
  (set self.SYM (AndroidGameKey.new KeyEvent.KEYCODE_SYM "SYM"))
  (set self.EXPLORER (AndroidGameKey.new KeyEvent.KEYCODE_EXPLORER "EXPLORER"))
  (set self.ENVELOPE (AndroidGameKey.new KeyEvent.KEYCODE_ENVELOPE "ENVELOPE"))
  (set self.ENTER (AndroidGameKey.new KeyEvent.KEYCODE_ENTER "ENTER"))
  (set self.DEL (AndroidGameKey.new KeyEvent.KEYCODE_DEL "DEL"))
  (set self.GRAVE (AndroidGameKey.new KeyEvent.KEYCODE_GRAVE "GRAVE"))
  (set self.MINUS (AndroidGameKey.new KeyEvent.KEYCODE_MINUS "MINUS"))
  (set self.EQUALS (AndroidGameKey.new KeyEvent.KEYCODE_EQUALS "EQUALS"))
  (set self.LEFT_BRACKET (AndroidGameKey.new KeyEvent.KEYCODE_LEFT_BRACKET "LEFT_BRACKET"))
  (set self.RIGHT_BRACKET (AndroidGameKey.new KeyEvent.KEYCODE_RIGHT_BRACKET "RIGHT_BRACKET"))
  (set self.BACKSLASH (AndroidGameKey.new KeyEvent.KEYCODE_BACKSLASH "BACKSLASH"))
  (set self.SEMICOLON (AndroidGameKey.new KeyEvent.KEYCODE_SEMICOLON "SEMICOLON"))
  (set self.APOSTROPHE (AndroidGameKey.new KeyEvent.KEYCODE_APOSTROPHE "APOSTROPHE"))
  (set self.SLASH (AndroidGameKey.new KeyEvent.KEYCODE_SLASH "SLASH"))
  (set self.AT (AndroidGameKey.new KeyEvent.KEYCODE_AT "AT"))
  (set self.NUM (AndroidGameKey.new KeyEvent.KEYCODE_NUM "NUM"))
  (set self.HEADSETHOOK (AndroidGameKey.new KeyEvent.KEYCODE_HEADSETHOOK "HEADSETHOOK"))
  (set self.FOCUS (AndroidGameKey.new KeyEvent.KEYCODE_FOCUS "FOCUS"))
  (set self.PLUS (AndroidGameKey.new KeyEvent.KEYCODE_PLUS "PLUS"))
  (set self.MENU (AndroidGameKey.new KeyEvent.KEYCODE_MENU "MENU"))
  (set self.NOTIFICATION (AndroidGameKey.new KeyEvent.KEYCODE_NOTIFICATION "NOTIFICATION"))
  (set self.SEARCH (AndroidGameKey.new KeyEvent.KEYCODE_SEARCH "SEARCH")))
(fn AndroidKeyFactory._jinit [self]
  (java_super_init ActivityFractureUtil self)
  (AndroidKeyFactory._init_fields self)
  self)
(fn AndroidKeyFactory.new []
  (AndroidKeyFactory._jinit (setmetatable {} AndroidKeyFactory)))
(fn AndroidKeyFactory.init [self]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF "Start/End" self commonStrings.INIT)
  (values))
(java_overload AndroidKeyFactory "init" 0 nil "")
(fn AndroidKeyFactory.isSubmission [self input]
  (if (rawequal input self.ENTER)
    (do
      true) (rawequal input self.DPAD_CENTER)
    (do
      true)
    (do
      false)))
(do
  (java_overload AndroidKeyFactory "isSubmission" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
(fn AndroidKeyFactory.isDelete [self input]
  false)
(do
  (java_overload AndroidKeyFactory "isDelete" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
(fn AndroidKeyFactory.isBackSpace [self input]
  (if (rawequal input self.DEL)
    (do
      true)
    (do
      false)))
(do
  (java_overload AndroidKeyFactory "isBackSpace" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
(fn AndroidKeyFactory.isLeft [self input]
  (if (rawequal input self.DPAD_LEFT)
    (do
      true)
    (do
      false)))
(do
  (java_overload AndroidKeyFactory "isLeft" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
(fn AndroidKeyFactory.isRight [self input]
  (if (rawequal input self.DPAD_RIGHT)
    (do
      true)
    (do
      false)))
(do
  (java_overload AndroidKeyFactory "isRight" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
(fn AndroidKeyFactory.isUp [self input]
  (if (rawequal input self.DPAD_UP)
    (do
      true)
    (do
      false)))
(do
  (java_overload AndroidKeyFactory "isUp" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
(fn AndroidKeyFactory.isDown [self input]
  (if (rawequal input self.DPAD_DOWN)
    (do
      true)
    (do
      false)))
(do
  (java_overload AndroidKeyFactory "isDown" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
(fn AndroidKeyFactory.isEnter [self input]
  (if (rawequal input self.DPAD_CENTER)
    (do
      true) (rawequal input self.ENTER)
    (do
      true) (rawequal input self.CALL)
    (do
      true)
    (do
      false)))
(do
  (java_overload AndroidKeyFactory "isEnter" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Input")))) "ClassOrInterfaceType:Input"))
AndroidKeyFactory

