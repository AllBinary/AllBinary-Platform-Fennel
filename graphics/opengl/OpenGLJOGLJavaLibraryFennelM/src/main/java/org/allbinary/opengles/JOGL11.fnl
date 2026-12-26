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
;; package org.allbinary.opengles
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var JOGL11 {})
(tset package.loaded "org.allbinary.opengles.JOGL11" JOGL11)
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
(var GL (java_lazy "com.jogamp.opengl.GL"))
(var GL2 (java_lazy "com.jogamp.opengl.GL2"))
(var Buffer (java_lazy "java.nio.Buffer"))
(var FloatBuffer (java_lazy "java.nio.FloatBuffer"))
(var IntBuffer (java_lazy "java.nio.IntBuffer"))
(var GL11 (java_lazy "javax.microedition.khronos.opengles.GL11"))
(var JOGL10 (require "org.allbinary.opengles.JOGL10"))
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
(set JOGL11.__index JOGL11)
(set JOGL11.className "JOGL11")
(set JOGL11.javaClassName "org.allbinary.opengles.JOGL11")
(setmetatable JOGL11 {"__index" JOGL10})
(set JOGL11.java_implements " GL11 ")
(do
  (set JOGL11.java_interfaces (fn []
      [GL11])))
(fn JOGL11._init_fields [self]
  (if (= self.gl11_pJOGL11 nil)
    (do
      (set self.gl11_pJOGL11 nil))))
(fn JOGL11._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (JOGL11._new1 self ...)) (= count 2)
    (do
      (JOGL11._new2 self ...))
    (do
      (error (.. "No constructor of JOGL11 takes " (.. count " arguments")))
      (values))))
(fn JOGL11.new [...]
  (var self (setmetatable {} JOGL11))
  (JOGL11._jinit self ...)
  self)
(fn JOGL11._new1 [self gl]
  (JOGL11._jinit self gl gl)
  self)
(fn JOGL11._new2 [self gl gl2]
  (java_super_init JOGL10 self gl gl2)
  (JOGL11._init_fields self)
  (set self.gl11_pJOGL11 (self:getJOGLGL))
  self)
(fn JOGL11.glBindBuffer [self target buffer]
  (self.gl11_pJOGL11:glBindBuffer target buffer)
  (values))
(do
  (java_overload JOGL11 "glBindBuffer" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn JOGL11.glBufferData [self target size data usage]
  (self.gl11_pJOGL11:glBufferData target size data usage)
  (values))
(do
  (java_overload JOGL11 "glBufferData" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "Buffer"))) (= (type java_a4) "number"))) "INT:,INT:,ClassOrInterfaceType:Buffer,INT:"))
(fn JOGL11.glBufferSubData [self target offset size data]
  (self.gl11_pJOGL11:glBufferSubData target offset size data)
  (values))
(do
  (java_overload JOGL11 "glBufferSubData" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (or (= java_a4 nil) (java_is java_a4 "Buffer")))) "INT:,INT:,INT:,ClassOrInterfaceType:Buffer"))
(fn JOGL11.glClipPlanef_j3 [self plane equation offset]
  (self.gl11_pJOGL11:glClipPlanef plane equation offset)
  (values))
(fn JOGL11.glClipPlanef_j2 [self plane equation]
  (self.gl11_pJOGL11:glClipPlanef plane equation)
  (values))
(fn JOGL11.glClipPlanef [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glClipPlanef_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glClipPlanef_j2 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glClipPlanef
            (do
              (parent.glClipPlanef self ...))
            (do
              (error (.. "No method glClipPlanef takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glClipPlanef__jdispatcher JOGL11.glClipPlanef)
(fn JOGL11.glColor4ub [self red green blue alpha]
  (self.gl11_pJOGL11:glColor4ub red green blue alpha)
  (values))
(do
  (java_overload JOGL11 "glColor4ub" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "BYTE:,BYTE:,BYTE:,BYTE:"))
(fn JOGL11.glColorPointer [self size type stride offset]
  (self.gl11_pJOGL11:glColorPointer size type stride offset)
  (values))
(do
  (java_overload JOGL11 "glColorPointer" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,INT:,INT:,INT:"))
(fn JOGL11.glDeleteBuffers_j3 [self n buffers offset]
  (self.gl11_pJOGL11:glDeleteBuffers n buffers offset)
  (values))
(fn JOGL11.glDeleteBuffers_j2 [self n buffers]
  (self.gl11_pJOGL11:glDeleteBuffers n buffers)
  (values))
(fn JOGL11.glDeleteBuffers [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glDeleteBuffers_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glDeleteBuffers_j2 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glDeleteBuffers
            (do
              (parent.glDeleteBuffers self ...))
            (do
              (error (.. "No method glDeleteBuffers takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glDeleteBuffers__jdispatcher JOGL11.glDeleteBuffers)
(fn JOGL11.glDrawElements [self mode count type offset]
  (self.gl11_pJOGL11:glDrawElements mode count type offset)
  (values))
(do
  (java_overload JOGL11 "glDrawElements" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,INT:,INT:,INT:"))
(fn JOGL11.glGenBuffers_j3 [self n buffers offset]
  (self.gl11_pJOGL11:glGenBuffers n buffers offset)
  (values))
(fn JOGL11.glGenBuffers_j2 [self n buffers]
  (self.gl11_pJOGL11:glGenBuffers n buffers)
  (values))
(fn JOGL11.glGenBuffers [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGenBuffers_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGenBuffers_j2 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGenBuffers
            (do
              (parent.glGenBuffers self ...))
            (do
              (error (.. "No method glGenBuffers takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGenBuffers__jdispatcher JOGL11.glGenBuffers)
(fn JOGL11.glGetBufferParameteriv_j4 [self target pname params offset]
  (self.gl11_pJOGL11:glGetBufferParameteriv target pname params offset)
  (values))
(fn JOGL11.glGetBufferParameteriv_j3 [self target pname params]
  (self.gl11_pJOGL11:glGetBufferParameteriv target pname params)
  (values))
(fn JOGL11.glGetBufferParameteriv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetBufferParameteriv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetBufferParameteriv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetBufferParameteriv
            (do
              (parent.glGetBufferParameteriv self ...))
            (do
              (error (.. "No method glGetBufferParameteriv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetBufferParameteriv__jdispatcher JOGL11.glGetBufferParameteriv)
(fn JOGL11.glGetClipPlanef_j3 [self pname eqn offset]
  (self.gl11_pJOGL11:glGetClipPlanef pname eqn offset)
  (values))
(fn JOGL11.glGetClipPlanef_j2 [self pname eqn]
  (self.gl11_pJOGL11:glGetClipPlanef pname eqn)
  (values))
(fn JOGL11.glGetClipPlanef [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGetClipPlanef_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGetClipPlanef_j2 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetClipPlanef
            (do
              (parent.glGetClipPlanef self ...))
            (do
              (error (.. "No method glGetClipPlanef takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetClipPlanef__jdispatcher JOGL11.glGetClipPlanef)
(fn JOGL11.glGetFloatv_j3 [self pname params offset]
  (self.gl11_pJOGL11:glGetFloatv pname params offset)
  (values))
(fn JOGL11.glGetFloatv_j2 [self pname params]
  (self.gl11_pJOGL11:glGetFloatv pname params)
  (values))
(fn JOGL11.glGetFloatv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glGetFloatv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glGetFloatv_j2 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetFloatv
            (do
              (parent.glGetFloatv self ...))
            (do
              (error (.. "No method glGetFloatv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetFloatv__jdispatcher JOGL11.glGetFloatv)
(fn JOGL11.glGetLightfv_j4 [self light pname params offset]
  (self.gl11_pJOGL11:glGetLightfv light pname params offset)
  (values))
(fn JOGL11.glGetLightfv_j3 [self light pname params]
  (self.gl11_pJOGL11:glGetLightfv light pname params)
  (values))
(fn JOGL11.glGetLightfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetLightfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetLightfv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetLightfv
            (do
              (parent.glGetLightfv self ...))
            (do
              (error (.. "No method glGetLightfv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetLightfv__jdispatcher JOGL11.glGetLightfv)
(fn JOGL11.glGetMaterialfv_j4 [self face pname params offset]
  (self.gl11_pJOGL11:glGetMaterialfv face pname params offset)
  (values))
(fn JOGL11.glGetMaterialfv_j3 [self face pname params]
  (self.gl11_pJOGL11:glGetMaterialfv face pname params)
  (values))
(fn JOGL11.glGetMaterialfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetMaterialfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetMaterialfv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetMaterialfv
            (do
              (parent.glGetMaterialfv self ...))
            (do
              (error (.. "No method glGetMaterialfv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetMaterialfv__jdispatcher JOGL11.glGetMaterialfv)
(fn JOGL11.glGetTexEnviv_j4 [self env pname params offset]
  (self.gl11_pJOGL11:glGetTexEnviv env pname params offset)
  (values))
(fn JOGL11.glGetTexEnviv_j3 [self env pname params]
  (self.gl11_pJOGL11:glGetTexEnviv env pname params)
  (values))
(fn JOGL11.glGetTexEnviv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetTexEnviv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetTexEnviv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetTexEnviv
            (do
              (parent.glGetTexEnviv self ...))
            (do
              (error (.. "No method glGetTexEnviv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetTexEnviv__jdispatcher JOGL11.glGetTexEnviv)
(fn JOGL11.glGetTexParameterfv_j4 [self target pname params offset]
  (self.gl11_pJOGL11:glGetTexParameterfv target pname params offset)
  (values))
(fn JOGL11.glGetTexParameterfv_j3 [self target pname params]
  (self.gl11_pJOGL11:glGetTexParameterfv target pname params)
  (values))
(fn JOGL11.glGetTexParameterfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetTexParameterfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetTexParameterfv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetTexParameterfv
            (do
              (parent.glGetTexParameterfv self ...))
            (do
              (error (.. "No method glGetTexParameterfv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetTexParameterfv__jdispatcher JOGL11.glGetTexParameterfv)
(fn JOGL11.glGetTexParameteriv_j4 [self target pname params offset]
  (self.gl11_pJOGL11:glGetTexParameteriv target pname params offset)
  (values))
(fn JOGL11.glGetTexParameteriv_j3 [self target pname params]
  (self.gl11_pJOGL11:glGetTexParameteriv target pname params)
  (values))
(fn JOGL11.glGetTexParameteriv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glGetTexParameteriv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glGetTexParameteriv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glGetTexParameteriv
            (do
              (parent.glGetTexParameteriv self ...))
            (do
              (error (.. "No method glGetTexParameteriv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glGetTexParameteriv__jdispatcher JOGL11.glGetTexParameteriv)
(fn JOGL11.glIsBuffer [self buffer]
  (self.gl11_pJOGL11:glIsBuffer buffer))
(do
  (java_overload JOGL11 "glIsBuffer" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn JOGL11.glIsEnabled [self cap]
  (self.gl11_pJOGL11:glIsEnabled cap))
(do
  (java_overload JOGL11 "glIsEnabled" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn JOGL11.glIsTexture [self texture]
  (self.gl11_pJOGL11:glIsTexture texture))
(do
  (java_overload JOGL11 "glIsTexture" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn JOGL11.glNormalPointer [self type stride offset]
  (self.gl11_pJOGL11:glNormalPointer type stride offset)
  (values))
(do
  (java_overload JOGL11 "glNormalPointer" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn JOGL11.glPointParameterf [self pname param]
  (var param param)
  (set param (+ param 0.0))
  (self.gl11_pJOGL11:glPointParameterf pname param)
  (values))
(do
  (java_overload JOGL11 "glPointParameterf" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,FLOAT:"))
(fn JOGL11.glPointParameterfv_j3 [self pname params offset]
  (self.gl11_pJOGL11:glPointParameterfv pname params offset)
  (values))
(fn JOGL11.glPointParameterfv_j2 [self pname params]
  (self.gl11_pJOGL11:glPointParameterfv pname params)
  (values))
(fn JOGL11.glPointParameterfv [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:glPointParameterfv_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:glPointParameterfv_j2 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glPointParameterfv
            (do
              (parent.glPointParameterfv self ...))
            (do
              (error (.. "No method glPointParameterfv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glPointParameterfv__jdispatcher JOGL11.glPointParameterfv)
(fn JOGL11.glTexCoordPointer [self size type stride offset]
  (self.gl11_pJOGL11:glTexCoordPointer size type stride offset)
  (values))
(do
  (java_overload JOGL11 "glTexCoordPointer" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,INT:,INT:,INT:"))
(fn JOGL11.glTexEnvi [self target pname param]
  (self.gl11_pJOGL11:glTexEnvi target pname param)
  (values))
(do
  (java_overload JOGL11 "glTexEnvi" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn JOGL11.glTexEnviv_j4 [self target pname params offset]
  (self.gl11_pJOGL11:glTexEnviv target pname params offset)
  (values))
(fn JOGL11.glTexEnviv_j3 [self target pname params]
  (self.gl11_pJOGL11:glTexEnviv target pname params)
  (values))
(fn JOGL11.glTexEnviv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexEnviv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexEnviv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glTexEnviv
            (do
              (parent.glTexEnviv self ...))
            (do
              (error (.. "No method glTexEnviv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glTexEnviv__jdispatcher JOGL11.glTexEnviv)
(fn JOGL11.glTexParameterfv_j4 [self target pname params offset]
  (self.gl11_pJOGL11:glTexParameterfv target pname params offset)
  (values))
(fn JOGL11.glTexParameterfv_j3 [self target pname params]
  (self.gl11_pJOGL11:glTexParameterfv target pname params)
  (values))
(fn JOGL11.glTexParameterfv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexParameterfv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexParameterfv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glTexParameterfv
            (do
              (parent.glTexParameterfv self ...))
            (do
              (error (.. "No method glTexParameterfv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glTexParameterfv__jdispatcher JOGL11.glTexParameterfv)
(fn JOGL11.glTexParameteri [self target pname param]
  (self.gl11_pJOGL11:glTexParameteri target pname param)
  (values))
(do
  (java_overload JOGL11 "glTexParameteri" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn JOGL11.glTexParameteriv_j4 [self target pname params offset]
  (self.gl11_pJOGL11:glTexParameteriv target pname params offset)
  (values))
(fn JOGL11.glTexParameteriv_j3 [self target pname params]
  (self.gl11_pJOGL11:glTexParameteriv target pname params)
  (values))
(fn JOGL11.glTexParameteriv [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:glTexParameteriv_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:glTexParameteriv_j3 ...))
        (do
          (var parent (. (getmetatable JOGL11) "__index"))
          (if parent.glTexParameteriv
            (do
              (parent.glTexParameteriv self ...))
            (do
              (error (.. "No method glTexParameteriv takes " (.. count " arguments")))
              (values))))))))
(set JOGL11.glTexParameteriv__jdispatcher JOGL11.glTexParameteriv)
(fn JOGL11.glTexParameterxv [self target pname params offset]
  (self.gl11_pJOGL11:glTexParameteriv target pname params offset)
  (values))
(do
  (java_overload JOGL11 "glTexParameterxv" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (or (= java_a3 nil) (and (and (and (= (type java_a3) "table") (= (getmetatable java_a3) nil)) (or (= java_a3.jt nil) (= java_a3.jt "I"))) (or (= (. java_a3 1) nil) (= (math.type (. java_a3 1)) "integer"))))) (= (type java_a4) "number"))) "INT:,INT:,ArrayType:[INT:,INT:"))
(fn JOGL11.glVertexPointer [self size type stride offset]
  (self.gl11_pJOGL11:glVertexPointer size type stride offset)
  (values))
(do
  (java_overload JOGL11 "glVertexPointer" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "INT:,INT:,INT:,INT:"))
JOGL11

