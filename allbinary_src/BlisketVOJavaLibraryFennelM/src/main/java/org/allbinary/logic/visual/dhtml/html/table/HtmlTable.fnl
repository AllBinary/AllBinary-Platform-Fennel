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
(var HtmlTable {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.html.table.HtmlTable" HtmlTable)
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
(set HtmlTable.__index HtmlTable)
(set HtmlTable.className "HtmlTable")
(set HtmlTable.javaClassName "org.allbinary.logic.visual.dhtml.html.table.HtmlTable")
(setmetatable HtmlTable {"__index" HtmlTag})
(fn HtmlTable._init_fields [self]
  (set self.END ">")
  (set self.START "<table ")
  (set self.ENDTAG "</table>")
  (set self.CLASS "class")
  (set self.DIRECTION "dir")
  (set self.ID "id")
  (set self.LANG "lang")
  (set self.UNITS "units")
  (set self.BORDER "border")
  (set self.CELLPADDING "cellpadding")
  (set self.CELLSPACING "cellspacing")
  (set self.COLS "cols")
  (set self.FLOAT "float")
  (set self.FRAME "frame")
  (set self.RULES "rules")
  (set self.STYLE "style")
  (set self.BORDERCOLLAPSE "border-collapse: collapse")
  (set self.numberOfColumns 0)
  (if (= self.before nil)
    (do
      (set self.before nil)))
  (if (= self.border nil)
    (do
      (set self.border nil)))
  (if (= self.cellpadding nil)
    (do
      (set self.cellpadding nil)))
  (if (= self.cellspacing nil)
    (do
      (set self.cellspacing nil)))
  (if (= self.style nil)
    (do
      (set self.style nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.after nil)
    (do
      (set self.after nil)))
  (if (= self.htmlRowsVector nil)
    (do
      (set self.htmlRowsVector nil))))
(fn HtmlTable._jinit [self before cellpadding cellspacing after]
  (java_super_init HtmlTag self)
  (HtmlTable._init_fields self)
  (set self.before before)
  (set self.cellpadding cellpadding)
  (set self.cellspacing cellspacing)
  (set self.after after)
  (set self.htmlRowsVector (BasicArrayListD.new))
  (self:addAttribute self.BORDER (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self:addAttribute self.CELLPADDING self.cellpadding)
  (self:addAttribute self.CELLSPACING self.cellspacing)
  (self:addAttribute self.STYLE self.BORDERCOLLAPSE)
  self)
(fn HtmlTable.new [...]
  (var self (setmetatable {} HtmlTable))
  (HtmlTable._jinit self ...)
  self)
(fn HtmlTable.addRow [self htmlRow]
  (if (< self.numberOfColumns (htmlRow:getNumberOfColumns))
    (do
      (set self.numberOfColumns (htmlRow:getNumberOfColumns))))
  (self.htmlRowsVector:add htmlRow)
  (values))
(do
  (java_overload HtmlTable "addRow" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HtmlRow"))))))
(fn HtmlTable.toString [self]
  (var stringUtil (StringUtil.getInstance))
  (var result stringUtil.EMPTY_STRING)
  (var attributeKeys (: (self.otherAttributes:keySet) "toArray"))
  (set result self.before)
  (set result (.. result (tostring self.START)))
  (set result (.. result (tostring " ")))
  (for [i 0 (- (or attributeKeys.n (length attributeKeys)) 1)]
    (var key (. attributeKeys (+ i 1)))
    (var value (self.otherAttributes:get key))
    (if (and (not (rawequal value nil)) (not (rawequal (or (or (and (< value stringUtil.EMPTY_STRING) (- 1)) (and (> value stringUtil.EMPTY_STRING) 1)) 0) 0)))
      (do
        (set result (.. result (tostring key)))
        (set result (.. result (tostring "=\"")))
        (set result (.. result (tostring value)))
        (set result (.. result (tostring "\" "))))))
  (set result (.. result (tostring self.END)))
  (var size (self.htmlRowsVector:size))
  (for [i 0 (- size 1)]
    (set result (.. result (tostring (tostring (self.htmlRowsVector:get i)))))
    (set result (.. result (tostring " "))))
  (set result (.. result (tostring self.ENDTAG)))
  (set result (.. result (tostring self.after)))
  result)
(java_overload HtmlTable "toString" 0)
(do
  (set HtmlTable.__tostring (fn [self]
      (self:toString))))
HtmlTable

