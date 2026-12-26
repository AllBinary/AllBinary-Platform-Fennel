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
;; package org.allbinary.logic.visual.dhtml.html.table
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HtmlTable {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.html.table.HtmlTable" HtmlTable)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var HtmlTag (require "org.allbinary.logic.visual.dhtml.html.HtmlTag"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var HtmlRow (java_lazy "org.allbinary.logic.visual.dhtml.html.table.HtmlRow"))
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
(set HtmlTable.__index HtmlTable)
(set HtmlTable.className "HtmlTable")
(set HtmlTable.javaClassName "org.allbinary.logic.visual.dhtml.html.table.HtmlTable")
(setmetatable HtmlTable {"__index" HtmlTag})
(fn HtmlTable._init_fields [self]
  (set self.END_pHtmlTable ">")
  (set self.START_pHtmlTable "<table ")
  (set self.ENDTAG_pHtmlTable "</table>")
  (set self.CLASS_pHtmlTable "class")
  (set self.DIRECTION_pHtmlTable "dir")
  (set self.ID_pHtmlTable "id")
  (set self.LANG_pHtmlTable "lang")
  (set self.UNITS_pHtmlTable "units")
  (set self.BORDER_pHtmlTable "border")
  (set self.CELLPADDING_pHtmlTable "cellpadding")
  (set self.CELLSPACING_pHtmlTable "cellspacing")
  (set self.COLS_pHtmlTable "cols")
  (set self.FLOAT_pHtmlTable "float")
  (set self.FRAME_pHtmlTable "frame")
  (set self.RULES_pHtmlTable "rules")
  (set self.STYLE_pHtmlTable "style")
  (set self.BORDERCOLLAPSE "border-collapse: collapse")
  (set self.numberOfColumns_pHtmlTable 0)
  (if (= self.before_pHtmlTable nil)
    (do
      (set self.before_pHtmlTable nil)))
  (if (= self.border_pHtmlTable nil)
    (do
      (set self.border_pHtmlTable nil)))
  (if (= self.cellpadding_pHtmlTable nil)
    (do
      (set self.cellpadding_pHtmlTable nil)))
  (if (= self.cellspacing_pHtmlTable nil)
    (do
      (set self.cellspacing_pHtmlTable nil)))
  (if (= self.style_pHtmlTable nil)
    (do
      (set self.style_pHtmlTable nil)))
  (if (= self.name_f_pHtmlTable nil)
    (do
      (set self.name_f_pHtmlTable nil)))
  (if (= self.after_pHtmlTable nil)
    (do
      (set self.after_pHtmlTable nil)))
  (if (= self.htmlRowsVector_pHtmlTable nil)
    (do
      (set self.htmlRowsVector_pHtmlTable nil))))
(fn HtmlTable._jinit [self before cellpadding cellspacing after]
  (java_super_init HtmlTag self)
  (HtmlTable._init_fields self)
  (set self.before_pHtmlTable before)
  (set self.cellpadding_pHtmlTable cellpadding)
  (set self.cellspacing_pHtmlTable cellspacing)
  (set self.after_pHtmlTable after)
  (set self.htmlRowsVector_pHtmlTable (BasicArrayListD.new))
  (self:addAttribute self.BORDER_pHtmlTable (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self:addAttribute self.CELLPADDING_pHtmlTable self.cellpadding_pHtmlTable)
  (self:addAttribute self.CELLSPACING_pHtmlTable self.cellspacing_pHtmlTable)
  (self:addAttribute self.STYLE_pHtmlTable self.BORDERCOLLAPSE)
  self)
(fn HtmlTable.new [...]
  (var self (setmetatable {} HtmlTable))
  (HtmlTable._jinit self ...)
  self)
(fn HtmlTable.addRow [self htmlRow]
  (if (< self.numberOfColumns_pHtmlTable (htmlRow:getNumberOfColumns))
    (do
      (set self.numberOfColumns_pHtmlTable (htmlRow:getNumberOfColumns))))
  (self.htmlRowsVector_pHtmlTable:add htmlRow)
  (values))
(do
  (java_overload HtmlTable "addRow" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HtmlRow")))) "ClassOrInterfaceType:HtmlRow"))
(fn HtmlTable.toString [self]
  (var stringUtil (StringUtil.getInstance))
  (var result stringUtil.EMPTY_STRING)
  (var attributeKeys (: (self.otherAttributes:keySet) "toArray"))
  (set result self.before_pHtmlTable)
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.START_pHtmlTable)))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") " ")))
  (for [i 0 (- (or attributeKeys.n (length attributeKeys)) 1)]
    (var key (. attributeKeys (+ i 1)))
    (var value (self.otherAttributes:get key))
    (if (and (not (rawequal value nil)) (not (rawequal (or (or (and (< value stringUtil.EMPTY_STRING) (- 1)) (and (> value stringUtil.EMPTY_STRING) 1)) 0) 0)))
      (do
        (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") key)))
        (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") "=\"")))
        (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") value)))
        (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") "\" "))))))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.END_pHtmlTable)))
  (var size (self.htmlRowsVector_pHtmlTable:size))
  (for [i 0 (- size 1)]
    (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") (pick-values 1 ((. (require "allbinary_java") "to_string") (self.htmlRowsVector_pHtmlTable:get i))))))
    (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") " "))))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.ENDTAG_pHtmlTable)))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.after_pHtmlTable)))
  result)
(java_overload HtmlTable "toString" 0 nil "")
(do
  (set HtmlTable.__tostring (fn [self]
      (self:toString))))
HtmlTable

