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
;; package org.allbinary.game.configuration
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GameDifficultyOptions {})
(tset package.loaded "org.allbinary.game.configuration.GameDifficultyOptions" GameDifficultyOptions)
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
(var Choice (java_lazy "javax.microedition.lcdui.Choice"))
(var ChoiceGroup (java_lazy "javax.microedition.lcdui.ChoiceGroup"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var MIDPUtil (java_lazy "org.allbinary.MIDPUtil"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var GameDifficultyFactory (java_lazy "org.allbinary.game.configuration.persistance.GameDifficultyFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CommandForm (require "org.allbinary.graphics.displayable.screen.CommandForm"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set GameDifficultyOptions.__index GameDifficultyOptions)
(set GameDifficultyOptions.className "GameDifficultyOptions")
(set GameDifficultyOptions.javaClassName "org.allbinary.game.configuration.GameDifficultyOptions")
(setmetatable GameDifficultyOptions {"__index" CommandForm})
(fn GameDifficultyOptions._init_fields [self]
  (set self.meUtil_pGameDifficultyOptions (MIDPUtil.getInstance))
  (if (= self.list_pGameDifficultyOptions nil)
    (do
      (set self.list_pGameDifficultyOptions nil))))
(fn GameDifficultyOptions._jinit [self commandListener title list_jf backgrounBasicColor foregroundBasicColor]
  (java_super_init CommandForm self commandListener title backgrounBasicColor foregroundBasicColor)
  (GameDifficultyOptions._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.list_pGameDifficultyOptions list_jf)
  (self:update)
  (self:initCommands commandListener)
  (var gameDifficultyFactory (GameDifficultyFactory.getInstance))
  (self:setSelectedId (gameDifficultyFactory:getLevel))
  self)
(fn GameDifficultyOptions.new [...]
  (var self (setmetatable {} GameDifficultyOptions))
  (GameDifficultyOptions._jinit self ...)
  self)
(fn GameDifficultyOptions.open [self]
  ((java_super CommandForm "open" 0) self)
  (values))
(java_overload GameDifficultyOptions "open" 0 nil "")
(fn GameDifficultyOptions.close [self]
  ((java_super CommandForm "close" 0) self)
  (self:save)
  (values))
(java_overload GameDifficultyOptions "close" 0 nil "")
(fn GameDifficultyOptions.save [self]
  (var gameDifficultyFactory (GameDifficultyFactory.getInstance))
  (gameDifficultyFactory:setLevel (self:getSelectedId))
  (values))
(java_overload GameDifficultyOptions "save" 0 nil "")
(fn GameDifficultyOptions.initCommands [self cmdListener]
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (self:removeAllCommands)
  (self:addCommand gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload GameDifficultyOptions "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn GameDifficultyOptions.update [self]
  (self:deleteAll)
  (self:add self.list_pGameDifficultyOptions "Difficulty" Choice.EXCLUSIVE)
  ((java_super CommandForm "update" 0) self)
  (values))
(java_overload GameDifficultyOptions "update" 0 nil "")
(fn GameDifficultyOptions.add [self list_jf name option]
  (var choiceGroup (self:getChoiceGroup list_jf name option))
  (if (> (list_jf:size) 0)
    (do
      (choiceGroup:setSelectedIndex 0 true)))
  (self.meUtil_pGameDifficultyOptions:appendItem self choiceGroup)
  (values))
(do
  (java_overload GameDifficultyOptions "add" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:String,INT:"))
(fn GameDifficultyOptions.getChoiceGroup [self list_jf name option]
  (var METHOD_NAME "addChoiceGroup")
  (var NAME "Adding Choice: ")
  (var choiceGroup (ChoiceGroup.new name option (: (StringUtil.getInstance) "getArrayInstance") NullImage.NULL_IMAGE_ARRAY))
  (var size (list_jf:size))
  (var anyType nil)
  (for [index 0 (- size 1)]
    (set anyType (. list_jf.objectArray (+ index 1)))
    (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" NAME) "append" ((. (require "allbinary_java") "to_string") anyType))) self METHOD_NAME)
    (choiceGroup:append ((. (require "allbinary_java") "to_string") anyType) NullImage.NULL_IMAGE))
  choiceGroup)
(do
  (java_overload GameDifficultyOptions "getChoiceGroup" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:String,INT:"))
(fn GameDifficultyOptions.setSelectedId [self id]
  (var choiceGroup (self:get 0))
  (choiceGroup:setSelectedIndex id true)
  (values))
(do
  (java_overload GameDifficultyOptions "setSelectedId" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GameDifficultyOptions.getSelectedId [self]
  (var choiceGroup (self:get 0))
  (choiceGroup:getSelectedIndex))
(java_overload GameDifficultyOptions "getSelectedId" 0 nil "")
(fn GameDifficultyOptions.getSelectedText [self]
  (var choiceGroup (self:get 0))
  (var value ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (choiceGroup:getString (choiceGroup:getSelectedIndex))) "intValue"))
  value)
(java_overload GameDifficultyOptions "getSelectedText" 0 nil "")
GameDifficultyOptions

