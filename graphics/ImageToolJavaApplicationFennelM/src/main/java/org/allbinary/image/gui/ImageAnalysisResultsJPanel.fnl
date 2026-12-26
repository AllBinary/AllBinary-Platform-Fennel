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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageAnalysisResultsJPanel {})
(tset package.loaded "org.allbinary.image.gui.ImageAnalysisResultsJPanel" ImageAnalysisResultsJPanel)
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
(var ImageAnalysisResults (java_lazy "org.allbinary.media.image.analysis.ImageAnalysisResults"))
(var ImageColorRangeResults (java_lazy "org.allbinary.media.image.analysis.ImageColorRangeResults"))
(var ImageColorResults (java_lazy "org.allbinary.media.image.analysis.ImageColorResults"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
(set ImageAnalysisResultsJPanel.__index ImageAnalysisResultsJPanel)
(set ImageAnalysisResultsJPanel.className "ImageAnalysisResultsJPanel")
(set ImageAnalysisResultsJPanel.javaClassName "org.allbinary.image.gui.ImageAnalysisResultsJPanel")
(setmetatable ImageAnalysisResultsJPanel {"__index" JPanel})
(fn ImageAnalysisResultsJPanel._init_fields [self]
  (if (= self.avgBlueJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.avgBlueJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.avgGreenJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.avgGreenJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.avgRedJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.avgRedJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.jComboBox1_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jComboBox1_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel1_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel1_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel10_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel10_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel11_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel11_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel12_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel12_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel13_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel13_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel2_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel2_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel3_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel3_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel4_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel4_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel5_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel5_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel6_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel6_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel7_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel7_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel8_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel8_pImageAnalysisResultsJPanel nil)))
  (if (= self.jLabel9_pImageAnalysisResultsJPanel nil)
    (do
      (set self.jLabel9_pImageAnalysisResultsJPanel nil)))
  (if (= self.matchingPixelsJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.matchingPixelsJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.maxBlueJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.maxBlueJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.maxGreenJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.maxGreenJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.maxRedJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.maxRedJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.minBlueJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.minBlueJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.minGreenJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.minGreenJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.minRedJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.minRedJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.percentMatchingJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.percentMatchingJTextField_pImageAnalysisResultsJPanel nil)))
  (if (= self.totalPixelsJTextField_pImageAnalysisResultsJPanel nil)
    (do
      (set self.totalPixelsJTextField_pImageAnalysisResultsJPanel nil))))
(fn ImageAnalysisResultsJPanel._jinit [self imageAnalysisResultsArray]
  (java_super_init JPanel self)
  (ImageAnalysisResultsJPanel._init_fields self)
  (self:initComponents)
  (var imageAnalysisResults (. imageAnalysisResultsArray 1))
  (self:updateImageColorRangeResults imageAnalysisResults)
  self)
(fn ImageAnalysisResultsJPanel.new [...]
  (var self (setmetatable {} ImageAnalysisResultsJPanel))
  (ImageAnalysisResultsJPanel._jinit self ...)
  self)
(fn ImageAnalysisResultsJPanel.initComponents [self]
  (set self.jLabel1_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel2_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel3_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.percentMatchingJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.totalPixelsJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.matchingPixelsJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.jComboBox1_pImageAnalysisResultsJPanel (JComboBox.new))
  (set self.jLabel4_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel5_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel6_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel7_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.avgRedJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.avgGreenJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.avgBlueJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.minGreenJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.jLabel8_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel9_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel10_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.minRedJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.minBlueJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.jLabel11_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel12_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.jLabel13_pImageAnalysisResultsJPanel (JLabel.new))
  (set self.maxRedJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.maxGreenJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (set self.maxBlueJTextField_pImageAnalysisResultsJPanel (JTextField.new))
  (self.jLabel1_pImageAnalysisResultsJPanel:setText "Matching Pixels:")
  (self.jLabel2_pImageAnalysisResultsJPanel:setText "Total Pixels:")
  (self.jLabel3_pImageAnalysisResultsJPanel:setText "Percent Matching:")
  (self.percentMatchingJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.totalPixelsJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.matchingPixelsJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.jComboBox1_pImageAnalysisResultsJPanel:setModel (DefaultComboBoxModel.new [(. (CommonPhoneStrings.getInstance) "ONE")]))
  (self.jComboBox1_pImageAnalysisResultsJPanel:setEnabled false)
  (self.jLabel4_pImageAnalysisResultsJPanel:setText "Image:")
  (self.jLabel5_pImageAnalysisResultsJPanel:setText "Average Red:")
  (self.jLabel6_pImageAnalysisResultsJPanel:setText "Average Green:")
  (self.jLabel7_pImageAnalysisResultsJPanel:setText "Average Blue:")
  (self.avgRedJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.avgGreenJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.avgBlueJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.minGreenJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.jLabel8_pImageAnalysisResultsJPanel:setText "Min Red:")
  (self.jLabel9_pImageAnalysisResultsJPanel:setText "Min Green:")
  (self.jLabel10_pImageAnalysisResultsJPanel:setText "Min Blue:")
  (self.minRedJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.minBlueJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.jLabel11_pImageAnalysisResultsJPanel:setText "Max Red:")
  (self.jLabel12_pImageAnalysisResultsJPanel:setText "Max Green:")
  (self.jLabel13_pImageAnalysisResultsJPanel:setText "Max Blue:")
  (self.maxRedJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.maxGreenJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (self.maxBlueJTextField_pImageAnalysisResultsJPanel:setEditable false)
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel3_pImageAnalysisResultsJPanel) "addComponent" self.jLabel2_pImageAnalysisResultsJPanel) "addComponent" self.jLabel1_pImageAnalysisResultsJPanel) "addComponent" self.jLabel5_pImageAnalysisResultsJPanel) "addComponent" self.jLabel6_pImageAnalysisResultsJPanel) "addComponent" self.jLabel7_pImageAnalysisResultsJPanel) "addComponent" self.jLabel4_pImageAnalysisResultsJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jComboBox1_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE 81 GroupLayout.PREFERRED_SIZE) "addComponent" self.avgBlueJTextField_pImageAnalysisResultsJPanel GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.avgGreenJTextField_pImageAnalysisResultsJPanel GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.avgRedJTextField_pImageAnalysisResultsJPanel GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.totalPixelsJTextField_pImageAnalysisResultsJPanel GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.percentMatchingJTextField_pImageAnalysisResultsJPanel GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.matchingPixelsJTextField_pImageAnalysisResultsJPanel GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE"))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel12_pImageAnalysisResultsJPanel) "addComponent" self.jLabel13_pImageAnalysisResultsJPanel) "addComponent" self.jLabel8_pImageAnalysisResultsJPanel) "addComponent" self.jLabel9_pImageAnalysisResultsJPanel) "addComponent" self.jLabel10_pImageAnalysisResultsJPanel) "addComponent" self.jLabel11_pImageAnalysisResultsJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.minRedJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.maxGreenJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.minGreenJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.minBlueJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.maxRedJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.maxBlueJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE)) "addContainerGap" 18 (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel4_pImageAnalysisResultsJPanel) "addComponent" self.jComboBox1_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pImageAnalysisResultsJPanel) "addComponent" self.matchingPixelsJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel8_pImageAnalysisResultsJPanel) "addComponent" self.minRedJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel2_pImageAnalysisResultsJPanel) "addComponent" self.totalPixelsJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel9_pImageAnalysisResultsJPanel) "addComponent" self.minGreenJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel3_pImageAnalysisResultsJPanel) "addComponent" self.percentMatchingJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel10_pImageAnalysisResultsJPanel) "addComponent" self.minBlueJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel5_pImageAnalysisResultsJPanel) "addComponent" self.avgRedJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel11_pImageAnalysisResultsJPanel) "addComponent" self.maxRedJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel6_pImageAnalysisResultsJPanel) "addComponent" self.avgGreenJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.maxGreenJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel12_pImageAnalysisResultsJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel7_pImageAnalysisResultsJPanel) "addComponent" self.avgBlueJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel13_pImageAnalysisResultsJPanel) "addComponent" self.maxBlueJTextField_pImageAnalysisResultsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))))
  (values))
(java_overload ImageAnalysisResultsJPanel "initComponents" 0 nil "")
(fn ImageAnalysisResultsJPanel.updateImageColorRangeResults [self imageAnalysisResults]
  (var imageColorRangeResults (imageAnalysisResults:getImageColorRangeResults))
  (self.matchingPixelsJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (imageColorRangeResults:getMatchingPixelsChecked)))
  (self.totalPixelsJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (imageColorRangeResults:getTotalPixelsChecked)))
  (self.percentMatchingJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (imageColorRangeResults:getPercent)))
  (var imageColorResults (imageAnalysisResults:getImageColorResults))
  (self.avgRedJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorAverage) "getAvgRed")))
  (self.avgGreenJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorAverage) "getAvgGreen")))
  (self.avgBlueJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorAverage) "getAvgBlue")))
  (self.minRedJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorRange) "getMinRed")))
  (self.minGreenJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorRange) "getMinGreen")))
  (self.minBlueJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorRange) "getMinBlue")))
  (self.maxRedJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorRange) "getMaxRed")))
  (self.maxGreenJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorRange) "getMaxGreen")))
  (self.maxBlueJTextField_pImageAnalysisResultsJPanel:setText ((. (require "allbinary_java") "to_string") (: (imageColorResults:getColorRange) "getMaxBlue")))
  (values))
(do
  (java_overload ImageAnalysisResultsJPanel "updateImageColorRangeResults" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageAnalysisResults")))) "ClassOrInterfaceType:ImageAnalysisResults"))
ImageAnalysisResultsJPanel

