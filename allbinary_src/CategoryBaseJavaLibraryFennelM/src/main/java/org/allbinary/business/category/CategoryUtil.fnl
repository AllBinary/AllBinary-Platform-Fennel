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
;; package org.allbinary.business.category
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CategoryUtil {})
(tset package.loaded "org.allbinary.business.category.CategoryUtil" CategoryUtil)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var StringUtils (java_lazy "org.apache.commons.lang3.StringUtils"))
(var Attr (java_lazy "org.w3c.dom.Attr"))
(var NamedNodeMap (java_lazy "org.w3c.dom.NamedNodeMap"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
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
(set CategoryUtil.__index CategoryUtil)
(set CategoryUtil.className "CategoryUtil")
(set CategoryUtil.javaClassName "org.allbinary.business.category.CategoryUtil")
(fn CategoryUtil._jinit [self]
  self)
(fn CategoryUtil.new [...]
  (var self (setmetatable {} CategoryUtil))
  (CategoryUtil._jinit self ...)
  self)
(fn CategoryUtil.getPathLevel [categoryPath]
  (do
    (if (= CategoryUtil.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var count (StringUtils.countMatches ((. (require "allbinary_java") "to_string") categoryPath) (. (AbPathData.getInstance) "SEPARATOR")))
    count))
(fn CategoryUtil.getNameFromNode [node]
  (var jf_ret_18 false)
  (var jf_pack_18 nil)
  (do
    (if (= CategoryUtil.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var attributes (node:getAttributes))
    (var attrNode (attributes:getNamedItem (. (CategoryData.getInstance) "LABEL")))
    (if (not (rawequal attrNode nil))
      (do
        (set jf_ret_18 true) (set jf_pack_18 (table.pack (attrNode:getValue))))
      (do
        (var labelNode (DomSearchHelper.getNodeNoThrow (. (CategoryData.getInstance) "LABEL") (node:getChildNodes)))
        (if (not (rawequal labelNode nil))
          (do
            (set jf_ret_18 true) (set jf_pack_18 (table.pack (DomNodeHelper.getTextNodeValue labelNode)))))))
    (if jf_ret_18 (if jf_pack_18 (table.unpack jf_pack_18 1 jf_pack_18.n))
      (do
      (. (StringUtil.getInstance) "EMPTY_STRING")))))
(set CategoryUtil.CLASS_LOCK_OBJECT (SynchObject.new))
CategoryUtil

