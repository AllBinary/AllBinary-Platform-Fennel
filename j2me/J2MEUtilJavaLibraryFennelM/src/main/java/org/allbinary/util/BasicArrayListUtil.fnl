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
;; package org.allbinary.util
(var BasicArrayListUtil {})
(tset package.loaded "org.allbinary.util.BasicArrayListUtil" BasicArrayListUtil)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ImmutableBasicArrayList (java_lazy "org.allbinary.util.ImmutableBasicArrayList"))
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
(set BasicArrayListUtil.__index BasicArrayListUtil)
(set BasicArrayListUtil.className "BasicArrayListUtil")
(set BasicArrayListUtil.javaClassName "org.allbinary.util.BasicArrayListUtil")
(fn BasicArrayListUtil._init_fields [self]
  (set self.NULL_ARRAY_OF_ARRAY (java_new_array nil 0 0))
  (set self.myRandomFactory (MyRandomFactory.getInstance))
  (set self.immutableInstance (ImmutableBasicArrayList.new "Immutable" 0)))
(fn BasicArrayListUtil._jinit [self]
  (BasicArrayListUtil._init_fields self)
  self)
(fn BasicArrayListUtil.new []
  (BasicArrayListUtil._jinit (setmetatable {} BasicArrayListUtil)))
(fn BasicArrayListUtil.getInstance []
  BasicArrayListUtil.instance_f)
(fn BasicArrayListUtil.getRandom [self list_jf]
  (var i_random (self:getRandomIndex list_jf))
  (. list_jf.objectArray (+ i_random 1)))
(fn BasicArrayListUtil.getRandomIndex [self list_jf]
  (self.myRandomFactory:getAbsoluteNextInt (list_jf:size)))
(fn BasicArrayListUtil.reverse [self list_jf]
  (var lastMinusOneIndex (- (list_jf:size) 2))
  (var temp nil)
  (var size (java_idiv lastMinusOneIndex 2))
  (var secondSwapIndex 0)
  (for [index 0 size]
    (set secondSwapIndex (- lastMinusOneIndex index))
    (set temp (list_jf:removeAt index))
    (list_jf:addAt index (list_jf:removeAt secondSwapIndex))
    (list_jf:addAt (+ secondSwapIndex 1) temp)))
(fn BasicArrayListUtil.log [self list_jf]
  (var S_LABEL " s: ")
  (var size (list_jf:size))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (. (CommonLabels.getInstance) "TOTAL_LABEL"))
  (stringBuffer:appendint size)
  (for [index (- size 1) 0 (- 1)]
    (var usedList (. list_jf.objectArray (+ index 1)))
    (stringBuffer:append S_LABEL)
    (stringBuffer:appendint (usedList:size)))
  (tostring stringBuffer))
(fn BasicArrayListUtil.getImmutableInstance [self]
  self.immutableInstance)
(fn BasicArrayListUtil.main [args]
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (var list_jf (BasicArrayListD.new))
  (list_jf:add commonPhoneStrings.ONE)
  (list_jf:add commonPhoneStrings.TWO)
  (list_jf:add commonPhoneStrings.THREE)
  (list_jf:add commonPhoneStrings.FOUR)
  (list_jf:add commonPhoneStrings.FIVE)
  (list_jf:add commonPhoneStrings.SIX)
  (list_jf:add commonPhoneStrings.SEVEN)
  (list_jf:add commonPhoneStrings.EIGHT)
  (list_jf:add commonPhoneStrings.NINE)
  (: (BasicArrayListUtil.getInstance) "reverse" list_jf)
  (print (tostring list_jf))
  (values))
(set BasicArrayListUtil.instance_f (BasicArrayListUtil.new))
BasicArrayListUtil

