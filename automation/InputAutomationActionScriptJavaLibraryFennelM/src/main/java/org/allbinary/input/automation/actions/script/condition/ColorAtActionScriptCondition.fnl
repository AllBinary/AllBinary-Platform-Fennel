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
;; package org.allbinary.input.automation.actions.script.condition
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ColorAtActionScriptCondition {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition" ColorAtActionScriptCondition)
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
(var Color (java_lazy "java.awt.Color"))
(var Point (java_lazy "java.awt.Point"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var ColorCacheFactory (java_lazy "org.allbinary.graphics.color.ColorCacheFactory"))
(var ColorCacheable (java_lazy "org.allbinary.graphics.color.ColorCacheable"))
(var CapturedBufferedImagesCacheSingleton (java_lazy "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
(var ColorRange (java_lazy "org.allbinary.media.image.analysis.ColorRange"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
(var BufferedImageFrameCacheable (java_lazy "org.allbinary.media.image.cache.BufferedImageFrameCacheable"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var BasicProfileActionScriptCondition (require "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition"))
(var ColorAtActionScriptConditionInterface (require "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface"))
(var ColorAtActionScriptConditionData (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData"))
(var ColorAtActionScriptConditionJPanel (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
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
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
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
(set ColorAtActionScriptCondition.__index ColorAtActionScriptCondition)
(set ColorAtActionScriptCondition.className "ColorAtActionScriptCondition")
(set ColorAtActionScriptCondition.javaClassName "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition")
(setmetatable ColorAtActionScriptCondition {"__index" BasicProfileActionScriptCondition})
(set ColorAtActionScriptCondition.java_implements " ColorAtActionScriptConditionInterface ")
(do
  (set ColorAtActionScriptCondition.java_interfaces (fn []
      [ColorAtActionScriptConditionInterface])))
(fn ColorAtActionScriptCondition._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.colorAtActionScriptConditionJPanel_pColorAtActionScriptCondition nil)
    (do
      (set self.colorAtActionScriptConditionJPanel_pColorAtActionScriptCondition nil)))
  (if (= self.point_pColorAtActionScriptCondition nil)
    (do
      (set self.point_pColorAtActionScriptCondition nil)))
  (set self.colorRangeInterface_pColorAtActionScriptCondition (ColorRange.new)))
(fn ColorAtActionScriptCondition._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (ColorAtActionScriptCondition._new1 self ...)) (= count 0)
    (do
      (ColorAtActionScriptCondition._new0 self ...))
    (do
      (error (.. "No constructor of ColorAtActionScriptCondition takes " (.. count " arguments")))
      (values))))
(fn ColorAtActionScriptCondition.new [...]
  (var self (setmetatable {} ColorAtActionScriptCondition))
  (ColorAtActionScriptCondition._jinit self ...)
  self)
(fn ColorAtActionScriptCondition._new1 [self node]
  (java_super_init BasicProfileActionScriptCondition self ColorAtActionScriptCondition.NAME node)
  (ColorAtActionScriptCondition._init_fields self)
  (set self.point_pColorAtActionScriptCondition (Point.new 0 0))
  (var actionNode (DomSearchHelper.getNode ColorAtActionScriptConditionData.NAME (node:getChildNodes)))
  (if (not (rawequal actionNode nil))
    (do
      (var nodeList (actionNode:getChildNodes))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var childNode (nodeList:item index))
        (if (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.LOCATION_X) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.LOCATION_X) 1)) 0) 0)
          (do
            (var locationX (DomNodeHelper.getTextNodeValue childNode))
            (set self.point_pColorAtActionScriptCondition.x ((. (require "java.lang.Integer") "valueOf") locationX))) (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.LOCATION_Y) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.LOCATION_Y) 1)) 0) 0)
          (do
            (var locationY (DomNodeHelper.getTextNodeValue childNode))
            (set self.point_pColorAtActionScriptCondition.y ((. (require "java.lang.Integer") "valueOf") locationY))) (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.MIN_RED) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.MIN_RED) 1)) 0) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMinRed" ((. (require "java.lang.Integer") "valueOf") string_))) (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.MAX_RED) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.MAX_RED) 1)) 0) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMaxRed" ((. (require "java.lang.Integer") "valueOf") string_))) (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.MIN_GREEN) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.MIN_GREEN) 1)) 0) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMinGreen" ((. (require "java.lang.Integer") "valueOf") string_))) (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.MAX_GREEN) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.MAX_GREEN) 1)) 0) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMaxGreen" ((. (require "java.lang.Integer") "valueOf") string_))) (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.MIN_BLUE) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.MIN_BLUE) 1)) 0) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMinBlue" ((. (require "java.lang.Integer") "valueOf") string_))) (rawequal (or (or (and (< (childNode:getNodeName) ColorAtActionScriptConditionData.MAX_BLUE) (- 1)) (and (> (childNode:getNodeName) ColorAtActionScriptConditionData.MAX_BLUE) 1)) 0) 0)
          (do
            (var string_ (DomNodeHelper.getTextNodeValue childNode))
            (: (self:getColorRangeInterface) "setMaxBlue" ((. (require "java.lang.Integer") "valueOf") string_))))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Color At Action Script Condition Node Null") 0)))
  (self:init)
  self)
(fn ColorAtActionScriptCondition._new0 [self]
  (java_super_init BasicProfileActionScriptCondition self ColorAtActionScriptCondition.NAME)
  (ColorAtActionScriptCondition._init_fields self)
  (set self.point_pColorAtActionScriptCondition (Point.new 0 0))
  (self:init)
  self)
(fn ColorAtActionScriptCondition.init [self]
  (set self.colorAtActionScriptConditionJPanel_pColorAtActionScriptCondition (ColorAtActionScriptConditionJPanel.new self)))
(java_overload ColorAtActionScriptCondition "init" 0 nil "")
(fn ColorAtActionScriptCondition.getPoint [self]
  self.point_pColorAtActionScriptCondition)
(java_overload ColorAtActionScriptCondition "getPoint" 0 nil "")
(fn ColorAtActionScriptCondition.setPoint [self point]
  (set self.point_pColorAtActionScriptCondition point))
(do
  (java_overload ColorAtActionScriptCondition "setPoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Point")))) "ClassOrInterfaceType:Point"))
(fn ColorAtActionScriptCondition.showDialog [self]
  (: (self.colorAtActionScriptConditionJPanel_pColorAtActionScriptCondition:getColorAtActionJDialog) "setVisible" true)
  (values))
(java_overload ColorAtActionScriptCondition "showDialog" 0 nil "")
(fn ColorAtActionScriptCondition.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put ColorAtActionScriptConditionData.LOCATION_X ((. (require "java.lang.Integer") "toString") (. (self:getPoint) "x")))
  (hashMap:put ColorAtActionScriptConditionData.LOCATION_Y ((. (require "java.lang.Integer") "toString") (. (self:getPoint) "y")))
  (hashMap:put ColorAtActionScriptConditionData.MIN_RED ((. (require "java.lang.Integer") "toString") (: (self:getColorRangeInterface) "getMinRed")))
  (hashMap:put ColorAtActionScriptConditionData.MAX_RED ((. (require "java.lang.Integer") "toString") (: (self:getColorRangeInterface) "getMaxRed")))
  (hashMap:put ColorAtActionScriptConditionData.MIN_GREEN ((. (require "java.lang.Integer") "toString") (: (self:getColorRangeInterface) "getMinGreen")))
  (hashMap:put ColorAtActionScriptConditionData.MAX_GREEN ((. (require "java.lang.Integer") "toString") (: (self:getColorRangeInterface) "getMaxGreen")))
  (hashMap:put ColorAtActionScriptConditionData.MIN_BLUE ((. (require "java.lang.Integer") "toString") (: (self:getColorRangeInterface) "getMinBlue")))
  (hashMap:put ColorAtActionScriptConditionData.MAX_BLUE ((. (require "java.lang.Integer") "toString") (: (self:getColorRangeInterface) "getMaxBlue")))
  (self.logUtil:putF (.. "HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") hashMap))) self "toHashMap()")
  hashMap)
(java_overload ColorAtActionScriptCondition "toHashMap" 0 nil "")
(fn ColorAtActionScriptCondition.toXmlNode [self document]
  (var node ((java_super BasicProfileActionScriptCondition "toXmlNode" 1) self document))
  (node:appendChild (ModDomHelper.createNodeWithValueNodes document ColorAtActionScriptConditionData.NAME (self:toHashMap)))
  node)
(do
  (java_overload ColorAtActionScriptCondition "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn ColorAtActionScriptCondition.shouldProcess [self frame]
  (var capturedBufferedImageCacheable (: (pick-values 1 (CapturedBufferedImagesCacheSingleton.getInstance)) "get" ((. (require "java.lang.Long") "valueOf") frame)))
  (var bufferedImage (capturedBufferedImageCacheable:getBufferedImage))
  (var automaticCacheInterface (ColorCacheFactory.getInstance))
  (var colorInteger ((. (require "java.lang.Integer") "valueOf") (bufferedImage:getRGB (. (self:getPoint) "x") (. (self:getPoint) "y"))))
  (var colorCacheable (automaticCacheInterface:get colorInteger))
  (var color (colorCacheable:getColor))
  (if (self.colorRangeInterface_pColorAtActionScriptCondition:isInRange color)
    (do
      ((java_super BasicProfileActionScriptCondition "shouldProcess" 1) self frame))
    (do
      false)))
(do
  (java_overload ColorAtActionScriptCondition "shouldProcess" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "LONG:"))
(fn ColorAtActionScriptCondition.log [self]
  (var message ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "getPoint(): ") "append" ((. (require "allbinary_java") "to_string") (self:getPoint))) "append" (. (CommonSeps.getInstance) "NEW_LINE")) "append" ((. (require "allbinary_java") "to_string") (self:getColorRangeInterface)))))
  (self.logUtil:putF message self "log")
  (values))
(java_overload ColorAtActionScriptCondition "log" 0 nil "")
(fn ColorAtActionScriptCondition.getColorRangeInterface [self]
  self.colorRangeInterface_pColorAtActionScriptCondition)
(java_overload ColorAtActionScriptCondition "getColorRangeInterface" 0 nil "")
(fn ColorAtActionScriptCondition.setColorRangeInterface [self colorRangeInterface]
  (set self.colorRangeInterface_pColorAtActionScriptCondition colorRangeInterface))
(do
  (java_overload ColorAtActionScriptCondition "setColorRangeInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ColorRangeInterface")))) "ClassOrInterfaceType:ColorRangeInterface"))
(set ColorAtActionScriptCondition.NAME "If Color At")
ColorAtActionScriptCondition

