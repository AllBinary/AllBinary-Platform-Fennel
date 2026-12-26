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
;; package org.allbinary.game.input.mapping
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InputToGameKeyMapping {})
(tset package.loaded "org.allbinary.game.input.mapping.InputToGameKeyMapping" InputToGameKeyMapping)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var InputMapping (require "org.allbinary.game.input.mapping.InputMapping"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
      (var jf_brk_29 false)
      (while (and (not jf_brk_29) (= (type current) "table"))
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
            (set jf_brk_29 true)))
        (when (not jf_brk_29)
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
(set InputToGameKeyMapping.__index InputToGameKeyMapping)
(set InputToGameKeyMapping.className "InputToGameKeyMapping")
(set InputToGameKeyMapping.javaClassName "org.allbinary.game.input.mapping.InputToGameKeyMapping")
(setmetatable InputToGameKeyMapping {"__index" InputMapping})
(fn InputToGameKeyMapping._init_fields [self]
  (set self.gameKeyFactory_pInputToGameKeyMapping (GameKeyFactory.getInstance))
  (set self.mappedGameKeys_pInputToGameKeyMapping [self.gameKeyFactory_pInputToGameKeyMapping.UP self.gameKeyFactory_pInputToGameKeyMapping.DOWN self.gameKeyFactory_pInputToGameKeyMapping.LEFT self.gameKeyFactory_pInputToGameKeyMapping.RIGHT])
  (set self.platformToGameKeyMapping_pInputToGameKeyMapping (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.negativePlatformToGameKeyMapping (java_new_array nil 0)))
(fn InputToGameKeyMapping.getNullInstance []
  (if (rawequal InputToGameKeyMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set InputToGameKeyMapping.instance_f (InputToGameKeyMapping.new))))
  InputToGameKeyMapping.instance_f)
(fn InputToGameKeyMapping._jinit [self]
  (java_super_init InputMapping self)
  (InputToGameKeyMapping._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:clear)
  self)
(fn InputToGameKeyMapping.new [...]
  (var self (setmetatable {} InputToGameKeyMapping))
  (InputToGameKeyMapping._jinit self ...)
  self)
(fn InputToGameKeyMapping.clear [self]
  (for [index (- (or self.platformToGameKeyMapping_pInputToGameKeyMapping.n (length self.platformToGameKeyMapping_pInputToGameKeyMapping)) 1) 0 (- 1)]
    (tset self.platformToGameKeyMapping_pInputToGameKeyMapping (+ index 1) self.gameKeyFactory_pInputToGameKeyMapping.NONE)))
(java_overload InputToGameKeyMapping "clear" 0 nil "")
(fn InputToGameKeyMapping.removeAll [self]
  ((java_super InputMapping "removeAll" 0) self)
  (self:clear)
  (values))
(java_overload InputToGameKeyMapping "removeAll" 0 nil "")
(fn InputToGameKeyMapping.addMapping [self inputToGameKeyMapping]
  (for [index (- (band (+ (- (inputToGameKeyMapping:getMaxMappable) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 (- 1)]
    (var input (inputToGameKeyMapping:getInstance index))
    (if (not (rawequal input self.gameKeyFactory_pInputToGameKeyMapping.NONE))
      (do
        (self:addAll input (inputToGameKeyMapping:getMappedInput input))))))
(do
  (java_overload InputToGameKeyMapping "addMapping" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "InputToGameKeyMapping")))) "ClassOrInterfaceType:InputToGameKeyMapping"))
(fn InputToGameKeyMapping.addAll [self input list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var mappedToInput (. list_jf.objectArray (+ index 1)))
    (self:add input mappedToInput)))
(do
  (java_overload InputToGameKeyMapping "addAll" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList")))) "ClassOrInterfaceType:Input,ClassOrInterfaceType:BasicArrayList"))
(fn InputToGameKeyMapping.add [self input mappedToInput]
  ((java_super InputMapping "add" 2) self input mappedToInput)
  (: self "set" input mappedToInput)
  (values))
(do
  (java_overload InputToGameKeyMapping "add" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "Input")))) "ClassOrInterfaceType:Input,ClassOrInterfaceType:Input"))
(fn InputToGameKeyMapping.remove [self input mappedToInput]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" (: (StringUtil.getInstance) "toString" input)) "append" " == ") "append" (: (StringUtil.getInstance) "toString" mappedToInput))) self "InputToGameKeyMapping::remove")
  ((java_super InputMapping "remove" 2) self input mappedToInput)
  (: self "set" input self.gameKeyFactory_pInputToGameKeyMapping.NONE)
  (values))
(do
  (java_overload InputToGameKeyMapping "remove" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "Input")))) "ClassOrInterfaceType:Input,ClassOrInterfaceType:Input"))
(tset InputToGameKeyMapping "set" (fn [self input mappedToInput]
  (var id (mappedToInput:getId))
  (if (and (>= id 0) (< id (or self.platformToGameKeyMapping_pInputToGameKeyMapping.n (length self.platformToGameKeyMapping_pInputToGameKeyMapping))))
    (do
      (tset self.platformToGameKeyMapping_pInputToGameKeyMapping (+ id 1) input)))))
(do
  (java_overload InputToGameKeyMapping "set" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "Input")))) "ClassOrInterfaceType:Input,ClassOrInterfaceType:Input"))
(fn InputToGameKeyMapping.getMaxMappable [self]
  (or self.platformToGameKeyMapping_pInputToGameKeyMapping.n (length self.platformToGameKeyMapping_pInputToGameKeyMapping)))
(java_overload InputToGameKeyMapping "getMaxMappable" 0 nil "")
(fn InputToGameKeyMapping.getReverseInstance [self id]
  (var list_jf (BasicArrayListD.new))
  (var inputFactory (InputFactory.getInstance))
  (for [index 0 (- (or self.platformToGameKeyMapping_pInputToGameKeyMapping.n (length self.platformToGameKeyMapping_pInputToGameKeyMapping)) 1)]
    (if (rawequal (: (. self.platformToGameKeyMapping_pInputToGameKeyMapping (+ index 1)) "getId") id)
      (do
        (var input (inputFactory:getInstanceById index))
        (if (not (rawequal input nil))
          (do
            (list_jf:add input))))))
  list_jf)
(do
  (java_overload InputToGameKeyMapping "getReverseInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn InputToGameKeyMapping.initGameKey [self canvas gameKey]
  (var key (canvas:getKeyCode (gameKey:getId)))
  (if (and (< key 0) (< (- (band (+ (- key) 0x80000000) 0xFFFFFFFF) 0x80000000) (or self.negativePlatformToGameKeyMapping.n (length self.negativePlatformToGameKeyMapping))))
    (do
      (tset self.negativePlatformToGameKeyMapping (+ (- key) 1) gameKey)) (> key 0)
    (do
      (if (rawequal (. self.platformToGameKeyMapping_pInputToGameKeyMapping (+ key 1)) self.gameKeyFactory_pInputToGameKeyMapping.NONE)
        (do
          (tset self.platformToGameKeyMapping_pInputToGameKeyMapping (+ key 1) gameKey))))
    (do
      (PreLogUtil.putOE ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" ((. (require "allbinary_java") "to_string") gameKey)) "append" (. (CommonSeps.getInstance) "COLON_SEP")) "appendint" key)) self self.commonStrings.INIT ((. (require "java.lang.Exception") "new"))))))
(do
  (java_overload InputToGameKeyMapping "initGameKey" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))) (or (= java_a2 nil) (java_is java_a2 "GameKey")))) "ClassOrInterfaceType:Canvas,ClassOrInterfaceType:GameKey"))
(fn InputToGameKeyMapping.getSmallestCanvasGameKeyCode [self canvas]
  (var nextKey 0)
  (var smallestKey 0)
  (do
    (var index (or self.mappedGameKeys_pInputToGameKeyMapping.n (length self.mappedGameKeys_pInputToGameKeyMapping)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (set nextKey (canvas:getKeyCode (: (. self.mappedGameKeys_pInputToGameKeyMapping (+ index 1)) "getId")))
      (if (< nextKey smallestKey)
        (do
          (set smallestKey nextKey)))))
  smallestKey)
(do
  (java_overload InputToGameKeyMapping "getSmallestCanvasGameKeyCode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Canvas")))) "ClassOrInterfaceType:Canvas"))
(fn InputToGameKeyMapping.init [self canvas]
  (var (try_ok try_error try_value) (pcall (fn []
      (var negativePlatformToGameKeyMapping (java_new_array nil 0))
      (var smallestKey (self:getSmallestCanvasGameKeyCode canvas))
      (if (< smallestKey 0)
        (do
          (set smallestKey (- (band (+ (- smallestKey 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (< smallestKey (- 256))
            (do
              (set smallestKey (- 256))))
          (set negativePlatformToGameKeyMapping (java_new_array nil (- (band (+ (- smallestKey) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (do
            (var index (or negativePlatformToGameKeyMapping.n (length negativePlatformToGameKeyMapping)))
            (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
              (tset negativePlatformToGameKeyMapping (+ index 1) self.gameKeyFactory_pInputToGameKeyMapping.NONE)))
          (set self.negativePlatformToGameKeyMapping negativePlatformToGameKeyMapping)))
      (do
        (var index (or self.mappedGameKeys_pInputToGameKeyMapping.n (length self.mappedGameKeys_pInputToGameKeyMapping)))
        (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
          (self:initGameKey canvas (. self.mappedGameKeys_pInputToGameKeyMapping (+ index 1))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Throwable")
        (do
          (set try_ok true)
          (var t try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT t)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputToGameKeyMapping "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Canvas")))) "ClassOrInterfaceType:Canvas"))
(fn InputToGameKeyMapping.getInstanceForCanvas [self canvas id]
  (if (and (>= id 0) (< id (or self.platformToGameKeyMapping_pInputToGameKeyMapping.n (length self.platformToGameKeyMapping_pInputToGameKeyMapping))))
    (do
      (. self.platformToGameKeyMapping_pInputToGameKeyMapping (+ id 1))) (and (< id 0) (< (- (band (+ (- id) 0x80000000) 0xFFFFFFFF) 0x80000000) (or self.negativePlatformToGameKeyMapping.n (length self.negativePlatformToGameKeyMapping))))
    (do
      (. self.negativePlatformToGameKeyMapping (+ (- id) 1)))
    (do
      self.gameKeyFactory_pInputToGameKeyMapping.NONE)))
(do
  (java_overload InputToGameKeyMapping "getInstanceForCanvas" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:Canvas,INT:"))
(fn InputToGameKeyMapping.getInstance [self id]
  (if (and (>= id 0) (< id (or self.platformToGameKeyMapping_pInputToGameKeyMapping.n (length self.platformToGameKeyMapping_pInputToGameKeyMapping))))
    (do
      (. self.platformToGameKeyMapping_pInputToGameKeyMapping (+ id 1))) (and (< id 0) (< (- (band (+ (- id) 0x80000000) 0xFFFFFFFF) 0x80000000) (or self.negativePlatformToGameKeyMapping.n (length self.negativePlatformToGameKeyMapping))))
    (do
      (. self.negativePlatformToGameKeyMapping (+ (- id) 1)))
    (do
      self.gameKeyFactory_pInputToGameKeyMapping.NONE)))
(do
  (java_overload InputToGameKeyMapping "getInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(set InputToGameKeyMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
InputToGameKeyMapping

