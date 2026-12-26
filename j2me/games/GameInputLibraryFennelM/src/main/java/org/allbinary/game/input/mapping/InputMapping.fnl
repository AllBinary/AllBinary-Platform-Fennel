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
(var InputMapping {})
(tset package.loaded "org.allbinary.game.input.mapping.InputMapping" InputMapping)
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
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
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
(set InputMapping.__index InputMapping)
(set InputMapping.className "InputMapping")
(set InputMapping.javaClassName "org.allbinary.game.input.mapping.InputMapping")
(fn InputMapping._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.hashtable_pInputMapping (: (StdUtil.getInstance) "createHashtable"))
  (set self.mappedList_pInputMapping (BasicArrayListD.new)))
(fn InputMapping._jinit [self]
  (InputMapping._init_fields self)
  self)
(fn InputMapping.new [...]
  (var self (setmetatable {} InputMapping))
  (InputMapping._jinit self ...)
  self)
(fn InputMapping.getTotalMapped [self]
  (self.hashtable_pInputMapping:size))
(fn InputMapping.isDefaultNew [self]
  false)
(fn InputMapping.getDefault [self]
  (InputToGameKeyMapping.getNullInstance))
(fn InputMapping.removeAll [self]
  (self.hashtable_pInputMapping:clear)
  (self.mappedList_pInputMapping:clear)
  (values))
(fn InputMapping.remove [self input mappedToInput]
  (var stringBuffer (StringMaker.new))
  (var stringUtil (StringUtil.getInstance))
  (stringBuffer:append (. (CommonLabels.getInstance) "START_LABEL"))
  (stringBuffer:append (stringUtil:toString input))
  (stringBuffer:append " == ")
  (stringBuffer:append (stringUtil:toString mappedToInput))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "InputMapping::remove")
  (var list_jf (self:getMappedInput input))
  (if (list_jf:contains mappedToInput)
    (do
      (list_jf:remove mappedToInput)
      (self.mappedList_pInputMapping:remove mappedToInput)
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append "Removed: ")
      (stringBuffer:append (stringUtil:toString input))
      (stringBuffer:append " == ")
      (stringBuffer:append (stringUtil:toString mappedToInput))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "InputMapping::remove"))
    (do
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append "Not Deleted: ")
      (stringBuffer:append (stringUtil:toString input))
      (stringBuffer:append " == ")
      (stringBuffer:append (stringUtil:toString mappedToInput))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "InputMapping::remove"))))
(fn InputMapping.addMapping [self inputToGameKeyMapping]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn InputMapping.add [self input mappedToInput]
  (var list_jf (self:getMappedInput input))
  (if (not (pick-values 1 (list_jf:contains mappedToInput)))
    (do
      (list_jf:add mappedToInput)
      (self.mappedList_pInputMapping:add mappedToInput))))
(fn InputMapping.isMapped [self input]
  (self.mappedList_pInputMapping:contains input))
(fn InputMapping.getMappedInput [self id]
  (var mappingInputCanBeNullList (self.hashtable_pInputMapping:get id))
  (if (rawequal mappingInputCanBeNullList nil)
    (do
      (var list_jf (BasicArrayListD.new))
      (self.hashtable_pInputMapping:put id list_jf)
      list_jf)
    (do
      mappingInputCanBeNullList)))
(fn InputMapping.getHashtable [self]
  self.hashtable_pInputMapping)
InputMapping

