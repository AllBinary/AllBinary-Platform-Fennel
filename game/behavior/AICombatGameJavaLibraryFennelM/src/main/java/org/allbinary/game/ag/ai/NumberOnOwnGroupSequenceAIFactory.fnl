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
;; package org.allbinary.game.ag.ai
(var NumberOnOwnGroupSequenceAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAIFactory" NumberOnOwnGroupSequenceAIFactory)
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
(var ArtificialIntelligenceInterface (java_lazy "org.allbinary.ai.ArtificialIntelligenceInterface"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var NumberInSameGroupSequence (java_lazy "org.allbinary.game.ag.ai.NumberInSameGroupSequence"))
(var NumberOnOwnGroupSequenceAI (java_lazy "org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI"))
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
(set NumberOnOwnGroupSequenceAIFactory.__index NumberOnOwnGroupSequenceAIFactory)
(set NumberOnOwnGroupSequenceAIFactory.className "NumberOnOwnGroupSequenceAIFactory")
(set NumberOnOwnGroupSequenceAIFactory.javaClassName "org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAIFactory")
(fn NumberOnOwnGroupSequenceAIFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn NumberOnOwnGroupSequenceAIFactory._jinit [self]
  (NumberOnOwnGroupSequenceAIFactory._init_fields self)
  self)
(fn NumberOnOwnGroupSequenceAIFactory.new []
  (NumberOnOwnGroupSequenceAIFactory._jinit (setmetatable {} NumberOnOwnGroupSequenceAIFactory)))
(fn NumberOnOwnGroupSequenceAIFactory.getInstance [self hashtable artificialIntelligenceInterface ownerLayerInterface gameInput]
  (var integerArray (. (NumberInSameGroupSequence.getInstance) "NUMBER_ON_SAME_TEAM_SEQUENCE"))
  (var list_jf (BasicArrayListD.new))
  (var jf_brk_20 false)
  (for [index 0 (- (or integerArray.n (length integerArray)) 1) &until jf_brk_20]
    (var integerCanBeNull (hashtable:get (. integerArray (+ index 1))))
    (if (rawequal integerCanBeNull nil)
      (do
        (set jf_brk_20 true)))
    (when (not jf_brk_20)
      (list_jf:add integerCanBeNull)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Total AI Properties: ")
  (stringBuffer:appendint (list_jf:size))
  (stringBuffer:append " == Total AI: ")
  (stringBuffer:appendint (or artificialIntelligenceInterface.n (length artificialIntelligenceInterface)))
  (stringBuffer:append " + 1")
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (tostring stringBuffer) self commonStrings.GET_INSTANCE)
  (if (> (- (or artificialIntelligenceInterface.n (length artificialIntelligenceInterface)) 1) (list_jf:size))
    (do
      (error ((. (require "java.lang.Exception") "new") "Not enough AI properties.") 0)))
  (if (< (- (or artificialIntelligenceInterface.n (length artificialIntelligenceInterface)) 1) (list_jf:size))
    (do
      (error ((. (require "java.lang.Exception") "new") "Too Many AI properties.") 0)))
  (var numberOnSameTeam (java_new_array nil (list_jf:size)))
  (for [index 0 (- (or numberOnSameTeam.n (length numberOnSameTeam)) 1)]
    (tset numberOnSameTeam (+ index 1) (. list_jf.objectArray (+ index 1))))
  (NumberOnOwnGroupSequenceAI.new numberOnSameTeam artificialIntelligenceInterface ownerLayerInterface gameInput))
NumberOnOwnGroupSequenceAIFactory

