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
;; package org.allbinary.graphics.j2me.workarea.tools
(var MouseStrings {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.MouseStrings" MouseStrings)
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set MouseStrings.__index MouseStrings)
(set MouseStrings.className "MouseStrings")
(set MouseStrings.javaClassName "org.allbinary.graphics.j2me.workarea.tools.MouseStrings")
(fn MouseStrings._init_fields [self]
  (set self.MOUSE_PRESSED "mousePressed")
  (set self.MOUSE_RELEASED "mouseReleased")
  (set self.MOUSE_CLICKED "mouseClicked")
  (set self.MOUSE_DRAGGED "mouseDragged")
  (set self.MOUSE_MOVED "mouseMoved")
  (set self.MOUSE_PRESSED_LABEL (.. ((. (require "allbinary_java") "to_string") "MousePressed") ((. (require "allbinary_java") "to_string") (. (CommonSeps.getInstance) "COLON_SEP"))))
  (set self.MOUSE_RELEASED_LABEL (.. ((. (require "allbinary_java") "to_string") "MouseReleased") ((. (require "allbinary_java") "to_string") (. (CommonSeps.getInstance) "COLON_SEP"))))
  (set self.MOUSE_CLICKED_LABEL (.. ((. (require "allbinary_java") "to_string") "MouseClicked") ((. (require "allbinary_java") "to_string") (. (CommonSeps.getInstance) "COLON_SEP"))))
  (set self.MOUSE_DRAGGED_LABEL (.. ((. (require "allbinary_java") "to_string") "MouseDragged") ((. (require "allbinary_java") "to_string") (. (CommonSeps.getInstance) "COLON_SEP"))))
  (set self.MOUSE_MOVED_LABEL (.. ((. (require "allbinary_java") "to_string") "MouseMoved") ((. (require "allbinary_java") "to_string") (. (CommonSeps.getInstance) "COLON_SEP")))))
(fn MouseStrings._jinit [self]
  (MouseStrings._init_fields self)
  self)
(fn MouseStrings.new []
  (MouseStrings._jinit (setmetatable {} MouseStrings)))
(fn MouseStrings.getInstance []
  MouseStrings.instance_f)
(set MouseStrings.instance_f (MouseStrings.new))
MouseStrings

