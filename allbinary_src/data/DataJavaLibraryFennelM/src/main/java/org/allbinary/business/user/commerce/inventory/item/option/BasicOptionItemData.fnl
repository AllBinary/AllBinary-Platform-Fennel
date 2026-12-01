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
;; package org.allbinary.business.user.commerce.inventory.item.option
(var BasicOptionItemData {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData" BasicOptionItemData)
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
(set BasicOptionItemData.__index BasicOptionItemData)
(set BasicOptionItemData.className "BasicOptionItemData")
(set BasicOptionItemData.javaClassName "org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData")
(fn BasicOptionItemData._jinit [self]
  self)
(fn BasicOptionItemData.new []
  (BasicOptionItemData._jinit (setmetatable {} BasicOptionItemData)))
(set BasicOptionItemData.OPTION_ONE_TITLE "BASICOPTIONITEM_OPTION_ONE_TITLE")
(set BasicOptionItemData.DEFAULT_OPTION_ITEM "BASICOPTIONITEM_DEFAULT_OPTION_ITEM")
(set BasicOptionItemData.DEFAULT_OPTION_VALUE "BASICOPTIONITEM_DEFAULT_OPTION_VALUE")
(set BasicOptionItemData.OPTION_ONE_ONE_ITEM "BASICOPTIONITEM_OPTION_ONE_ONE_ITEM")
(set BasicOptionItemData.OPTION_ONE_ONE_VALUE "BASICOPTIONITEM_OPTION_ONE_ONE_VALUE")
(set BasicOptionItemData.OPTION_ONE_TWO_ITEM "BASICOPTIONITEM_OPTION_ONE_TWO_ITEM")
(set BasicOptionItemData.OPTION_ONE_TWO_VALUE "BASICOPTIONITEM_OPTION_ONE_TWO_VALUE")
(set BasicOptionItemData.OPTION_ONE_THREE_ITEM "BASICOPTIONITEM_OPTION_ONE_THREE_ITEM")
(set BasicOptionItemData.OPTION_ONE_THREE_VALUE "BASICOPTIONITEM_OPTION_ONE_THREE_VALUE")
(set BasicOptionItemData.OPTION_ONE_FOUR_ITEM "BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM")
(set BasicOptionItemData.OPTION_ONE_FOUR_VALUE "BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE")
(set BasicOptionItemData.OPTION_ONE_FIVE_ITEM "BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM")
(set BasicOptionItemData.OPTION_ONE_FIVE_VALUE "BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE")
(set BasicOptionItemData.OPTION_ONE_SIX_ITEM "BASICOPTIONITEM_OPTION_ONE_SIX_ITEM")
(set BasicOptionItemData.OPTION_ONE_SIX_VALUE "BASICOPTIONITEM_OPTION_ONE_SIX_VALUE")
(set BasicOptionItemData.OPTION_ONE_SEVEN_ITEM "BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM")
(set BasicOptionItemData.OPTION_ONE_SEVEN_VALUE "BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE")
(set BasicOptionItemData.OPTION_ONE_EIGHT_ITEM "BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM")
(set BasicOptionItemData.OPTION_ONE_EIGHT_VALUE "BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE")
(set BasicOptionItemData.OPTION_ONE_NINE_ITEM "BASICOPTIONITEM_OPTION_ONE_NINE_ITEM")
(set BasicOptionItemData.OPTION_ONE_NINE_VALUE "BASICOPTIONITEM_OPTION_ONE_NINE_VALUE")
BasicOptionItemData

