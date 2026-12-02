;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.paint.help
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InputMappingHelpPaintable {})
(tset package.loaded "org.allbinary.game.paint.help.InputMappingHelpPaintable" InputMappingHelpPaintable)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var PlatformInputMappingFactory (java_lazy "org.allbinary.game.input.PlatformInputMappingFactory"))
(var GameInputMapping (java_lazy "org.allbinary.game.input.mapping.GameInputMapping"))
(var PersistentInputMapping (java_lazy "org.allbinary.game.input.mapping.PersistentInputMapping"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorUtil (java_lazy "org.allbinary.graphics.color.BasicColorUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var HelpPaintable (require "org.allbinary.game.paint.help.HelpPaintable"))
(var UpdateMyFontProperties (java_lazy "org.allbinary.game.paint.help.UpdateMyFontProperties"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
    (do
    (. class name))))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set InputMappingHelpPaintable.__index InputMappingHelpPaintable)
(set InputMappingHelpPaintable.className "InputMappingHelpPaintable")
(set InputMappingHelpPaintable.javaClassName "org.allbinary.game.paint.help.InputMappingHelpPaintable")
(setmetatable InputMappingHelpPaintable {"__index" HelpPaintable})
(fn InputMappingHelpPaintable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.basicColorFactory (BasicColorFactory.getInstance))
  (set self.NONE (. (GameKeyFactory.getInstance) "NONE"))
  (set self.EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (= self.gameInputMappingArray nil)
    (do
      (set self.gameInputMappingArray nil)))
  (set self.keyMappingArray (java_new_array nil 0))
  (set self.actionBasicColor (. (BasicColorUtil.getInstance) "ZERO_ARRAY"))
  (set self.inputBasicColorArray (java_new_array nil 0 0))
  (if (= self.selectedBasicColor nil)
    (do
      (set self.selectedBasicColor nil)))
  (set self.updateMyFontProperties (UpdateMyFontProperties.new)))
(fn InputMappingHelpPaintable._jinit [self gameInputMappingArray backgroundBasicColor basicColor]
  (java_super_init HelpPaintable self "Input Mapping" backgroundBasicColor basicColor)
  (InputMappingHelpPaintable._init_fields self)
  (set self.gameInputMappingArray gameInputMappingArray)
  (self:update self.NONE self.NONE)
  (if (or (rawequal backgroundBasicColor self.basicColorFactory.WHITE) (rawequal basicColor self.basicColorFactory.WHITE))
    (do
      (set self.selectedBasicColor self.basicColorFactory.RED))
    (do
      (set self.selectedBasicColor self.basicColorFactory.WHITE)))
  self)
(fn InputMappingHelpPaintable.new [...]
  (var self (setmetatable {} InputMappingHelpPaintable))
  (InputMappingHelpPaintable._jinit self ...)
  self)
(fn InputMappingHelpPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (var updateMyFontProperties (UpdateMyFontProperties.new))
  (set updateMyFontProperties.charHeight (font:getHeight))
  (var stringMaker (StringMaker.new))
  (var inputInfo self.inputInfo)
  (var size (or inputInfo.n (length inputInfo)))
  (set updateMyFontProperties.actionStringArray (java_new_array nil size))
  (set updateMyFontProperties.keymappingBeginWidthArray (java_typed_array "I" (java_new_array 0 size)))
  (set updateMyFontProperties.actionStringDeltaXArray (java_typed_array "I" (java_new_array 0 size)))
  (set updateMyFontProperties.inputDeltaXArray (java_new_array 0 size 0))
  (set updateMyFontProperties.sepArray (java_new_array nil size 0))
  (set updateMyFontProperties.sepWidthArray (java_new_array 0 size 0))
  (var list_jf nil)
  (var keyMappings nil)
  (var actionString nil)
  (var input nil)
  (var size2 0)
  (for [index 0 (- size 1)]
    (set list_jf (. self.keyMappingArray (+ index 1)))
    (set keyMappings (self:get list_jf))
    (stringMaker:delete 0 (: stringMaker "length"))
    (set actionString (tostring (: (: (: (stringMaker:append (. inputInfo (+ index 1))) "append" self.commonSeps.COLON) "append" self.commonSeps.SPACE) "append" self.commonSeps.SPACE)))
    (tset updateMyFontProperties.actionStringArray (+ index 1) actionString)
    (stringMaker:delete 0 (: stringMaker "length"))
    (tset updateMyFontProperties.keymappingBeginWidthArray (+ index 1) (// (pick-values 1 (font:stringWidth (tostring (: (stringMaker:append (. updateMyFontProperties.actionStringArray (+ index 1))) "append" keyMappings)))) (lshift 1 1)))
    (tset updateMyFontProperties.actionStringDeltaXArray (+ index 1) (font:stringWidth actionString))
    (set size2 (list_jf:size))
    (tset updateMyFontProperties.inputDeltaXArray (+ index 1) (java_typed_array "I" (java_new_array 0 size2)))
    (tset updateMyFontProperties.sepArray (+ index 1) (java_new_array nil size2))
    (tset updateMyFontProperties.sepWidthArray (+ index 1) (java_typed_array "I" (java_new_array 0 size2)))
    (for [index2 0 (- size2 1)]
      (set input (. list_jf.objectArray (+ index2 1)))
      (tset (. updateMyFontProperties.inputDeltaXArray (+ index 1)) (+ index2 1) (font:stringWidth (input:getName)))
      (tset (. updateMyFontProperties.sepArray (+ index 1)) (+ index2 1) self.EMPTY_STRING)
      (if (< (+ index2 1) (list_jf:size))
        (do
          (if (rawequal (list_jf:size) 2)
            (do
              (tset (. updateMyFontProperties.sepArray (+ index 1)) (+ index2 1) InputMappingHelpPaintable.AND))
            (do
              (if (rawequal (+ index2 2) (list_jf:size))
                (do
                  (tset (. updateMyFontProperties.sepArray (+ index 1)) (+ index2 1) InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND))
                (do
                  (tset (. updateMyFontProperties.sepArray (+ index 1)) (+ index2 1) InputMappingHelpPaintable.SEP)))))))
      (if (not (rawequal (. (. updateMyFontProperties.sepArray (+ index 1)) (+ index2 1)) self.EMPTY_STRING))
        (do
          (tset (. updateMyFontProperties.sepWidthArray (+ index 1)) (+ index2 1) (font:stringWidth (. (. updateMyFontProperties.sepArray (+ index 1)) (+ index2 1))))))))
  (set self.updateMyFontProperties updateMyFontProperties)
  ((java_super HelpPaintable "updateMeasurement" 1) self graphics)
  (values))
(do
  (java_overload InputMappingHelpPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn InputMappingHelpPaintable.update [self selectedGameKey selectedInput]
  (var stringMaker (StringMaker.new))
  (self.logUtil:putF (tostring (: (: (: (: (stringMaker:append (. (CommonLabels.getInstance) "START_LABEL")) "append" "selected GameKey: ") "append" (self.stringUtil:toString selectedGameKey)) "append" " Input: ") "append" (self.stringUtil:toString selectedInput))) self self.commonStrings.UPDATE)
  (var gameKeyMapping (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance"))
  (var size (or self.gameInputMappingArray.n (length self.gameInputMappingArray)))
  (var keyInfo (java_new_array nil size))
  (var keyMappingArray (java_new_array nil size))
  (var actionBasicColor (java_new_array nil size))
  (var inputBasicColorArray (java_new_array nil size))
  (var gameInputMapping nil)
  (var gameKey nil)
  (var list_jf nil)
  (for [index 0 (- size 1)]
    (set gameInputMapping (. self.gameInputMappingArray (+ index 1)))
    (set gameKey (gameInputMapping:getGameKey))
    (set list_jf (: (gameKeyMapping:getInputMapping) "getMappedInput" gameKey))
    (var size2 (list_jf:size))
    (tset inputBasicColorArray (+ index 1) (java_new_array nil size2))
    (for [index2 0 (- size2 1)]
      (tset (. inputBasicColorArray (+ index 1)) (+ index2 1) self.basicColor))
    (if (rawequal gameKey selectedGameKey)
      (do
        (stringMaker:delete 0 (: stringMaker "length"))
        (self.logUtil:putF (tostring (: (stringMaker:append "Found: selected GameKey: ") "append" (self.stringUtil:toString selectedGameKey))) self self.commonStrings.UPDATE)
        (tset actionBasicColor (+ index 1) self.selectedBasicColor)
        (var indexOfSelectedInput (list_jf:indexOf selectedInput))
        (if (>= indexOfSelectedInput 0)
          (do
            (stringMaker:delete 0 (: stringMaker "length"))
            (self.logUtil:putF (tostring (: (stringMaker:append "Found: selected Input: ") "append" (self.stringUtil:toString selectedInput))) self self.commonStrings.UPDATE)
            (tset (. inputBasicColorArray (+ index 1)) (+ indexOfSelectedInput 1) self.selectedBasicColor))))
      (do
        (tset actionBasicColor (+ index 1) self.basicColor)))
    (tset keyInfo (+ index 1) (gameInputMapping:getName))
    (tset keyMappingArray (+ index 1) list_jf))
  (set self.keyMappingArray keyMappingArray)
  (set self.actionBasicColor actionBasicColor)
  (set self.inputBasicColorArray inputBasicColorArray)
  ((java_super HelpPaintable "setInputInfoP" 1) self keyInfo)
  (set self.myFontProcessor self.updateMyFontProcessor))
(do
  (java_overload InputMappingHelpPaintable "update" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GameKey"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(fn InputMappingHelpPaintable.get [self keyList]
  (var stringBuffer (StringMaker.new))
  (var key nil)
  (var size (keyList:size))
  (for [index 0 (- size 1)]
    (set key (. keyList.objectArray (+ index 1)))
    (stringBuffer:append (key:getName))
    (if (< (+ index 1) (keyList:size))
      (do
        (if (rawequal (keyList:size) 2)
          (do
            (stringBuffer:append InputMappingHelpPaintable.AND))
          (do
            (if (rawequal (+ index 2) (keyList:size))
              (do
                (stringBuffer:append InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND))
              (do
                (stringBuffer:append InputMappingHelpPaintable.SEP))))))))
  (tostring stringBuffer))
(do
  (java_overload InputMappingHelpPaintable "get" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn InputMappingHelpPaintable.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (var halfWidth (self.displayInfo:getLastHalfWidth))
  (graphics:setColor ((. (require "allbinary_java") "number_value") self.basicColor "intValue"))
  (graphics:drawString self.title (- halfWidth self.titleBeginWidth) self.updateMyFontProperties.charHeight self.anchor)
  (var inputInfo self.inputInfo)
  (var size (or inputInfo.n (length inputInfo)))
  (var y 0)
  (var deltaX 0)
  (var size2 0)
  (var actionString nil)
  (var input nil)
  (var list_jf nil)
  (var sep nil)
  (var beginWidth 0)
  (for [index 0 (- size 1)]
    (set y (* (+ index 3) self.updateMyFontProperties.charHeight))
    (set deltaX 0)
    (set list_jf (. self.keyMappingArray (+ index 1)))
    (set size2 (list_jf:size))
    (set beginWidth (. self.updateMyFontProperties.keymappingBeginWidthArray (+ index 1)))
    (graphics:setColor ((. (require "allbinary_java") "number_value") (. self.actionBasicColor (+ index 1)) "intValue"))
    (set actionString (. self.updateMyFontProperties.actionStringArray (+ index 1)))
    (graphics:drawString actionString (+ (- halfWidth beginWidth) deltaX) y self.anchor)
    (set deltaX (+ deltaX (. self.updateMyFontProperties.actionStringDeltaXArray (+ index 1))))
    (for [index2 0 (- size2 1)]
      (set input (. list_jf.objectArray (+ index2 1)))
      (graphics:setColor ((. (require "allbinary_java") "number_value") (. (. self.inputBasicColorArray (+ index 1)) (+ index2 1)) "intValue"))
      (graphics:drawString (input:getName) (+ (- halfWidth beginWidth) deltaX) y self.anchor)
      (set deltaX (+ deltaX (. (. self.updateMyFontProperties.inputDeltaXArray (+ index 1)) (+ index2 1))))
      (set sep (. (. self.updateMyFontProperties.sepArray (+ index 1)) (+ index2 1)))
      (graphics:setColor ((. (require "allbinary_java") "number_value") self.basicColor "intValue"))
      (graphics:drawString sep (+ (- halfWidth beginWidth) deltaX) y self.anchor)
      (set deltaX (+ deltaX (. (. self.updateMyFontProperties.sepWidthArray (+ index 1)) (+ index2 1)))))))
(do
  (java_overload InputMappingHelpPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(set InputMappingHelpPaintable.AND " and ")
(set InputMappingHelpPaintable.SEP ", ")
(set InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND ", and ")
InputMappingHelpPaintable

