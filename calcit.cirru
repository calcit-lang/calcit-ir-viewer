
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/
      :type-slots $ {} $ :dispatch-op 'app.types/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'calcit-fn? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-fn? (x) (kind-tag? x :fn)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-import? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-import? (x) (kind-tag? x :import)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-literal? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-literal? (x)
            match x
              (Number _) true
              (String _) true
              (Bool _) true
              _ $ or (kind-tag? x :symbol) (kind-tag? x :number) (calcit-tag? x) (kind-tag? x :proc) (kind-tag? x :syntax) (kind-tag? x :local) (kind-tag? x :registered)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-local? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-local? (x) (kind-tag? x :local)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-macro? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-macro? (x) (kind-tag? x :macro)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-method? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-method? (x) (kind-tag? x :method)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-proc? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-proc? (x) (kind-tag? x :proc)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-raw-code? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-raw-code? (x) (kind-tag? x :raw-code)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-registered? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-registered? (x) (kind-tag? x :registered)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-symbol? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-symbol? (x) (kind-tag? x :symbol)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-syntax? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-syntax? (x) (kind-tag? x :syntax)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'calcit-tag? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn calcit-tag? (x) (kind-string? x |tag)
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> Bool)
        'comp-bookmarks $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-bookmarks (bookmarks pointer)
            keyed->
              {} (:class-name css/column)
                :style $ {} (:overflow-y :auto) (:width 300)
                  :border-right $ str "|1px solid " $ hsl 0 0 90
              -> bookmarks $ map-indexed $ fn (idx b)
                keyed-element idx $ match b $
                  :bookmark ns definition
                  div
                    {}
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn types/Op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        d! $ app.types/Op :point-to idx
                      :class-name $ str-spaced style-bookmark $ if (= pointer idx) style-bookmark-selected |
                    <> $ str ns |/ definition
                    let
                        on-remove $ Some $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn types/Op (-> Unit) (:features :io :state)
                            -> Unit
                            :features :io :state
                          d! $ app.types/Op :remove-bookmark idx
                      comp-close $ Some $ respo-ui.schema/ButtonOptions :kind None :type None :disabled None :on-click on-remove :class-name (Some style-close) :style None
          :examples $ []
          :schema $ quote $ Fn (List types/Bookmark) Number (-> respo.schema/Component) (:features :io :state)
        'comp-code $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-code (expr last?)
            match expr
              (Tag _)
                respo.schema/RenderNode :element $ <> (str expr) css-code-tag
              (List items)
                respo.schema/RenderNode :element $ div
                  {}
                    :class-name $ str-spaced css-expr-area css-code-expr
                    :style $ merge
                      if
                        and
                          <= (.len items) 3
                          every? items calcit-literal?
                        {} $ :display :inline-flex
                        {}
                      if last?
                        {} $ :display :inline-block
                        {}
                  , & $ let
                      size $ .len items
                    map-indexed items $ fn (idx x)
                      comp-code x $ = (inc idx) size
              (Map m)
                cond
                    calcit-tag? expr
                    respo.schema/RenderNode :element $ <>
                      str |: $ .unwrap-or
                        .map (get m :val) str
                        , |
                      , css-code-tag
                  (calcit-import? expr)
                    respo.schema/RenderNode :component $ comp-import m
                  (calcit-local? expr)
                    respo.schema/RenderNode :component $ comp-local m
                  (calcit-registered? expr)
                    respo.schema/RenderNode :component $ comp-registered m
                  (calcit-symbol? expr)
                    respo.schema/RenderNode :component $ comp-symbol m
                  (calcit-proc? expr)
                    respo.schema/RenderNode :component $ comp-proc m
                  (calcit-fn? expr)
                    respo.schema/RenderNode :element $ <>
                      .unwrap-or
                        .map (get m :name) str
                        , |
                      , css-code-fn
                  (calcit-syntax? expr)
                    respo.schema/RenderNode :component $ comp-syntax $ .unwrap-or
                      .map (get m :name) str
                      , |
                  (calcit-method? expr)
                    respo.schema/RenderNode :component $ comp-method m
                  (calcit-raw-code? expr)
                    respo.schema/RenderNode :component $ comp-raw-code $ .unwrap-or
                      .map (get m :code) str
                      , |
                  true $ match (preview-kind expr)
                    (:some kind)
                      respo.schema/RenderNode :component $ comp-ir-kind m kind
                    (:none)
                      respo.schema/RenderNode :element $ pre
                        {} $ :class-name css-code-default
                        <> $ to-lispy-string expr
              _ $ respo.schema/RenderNode :element $ pre
                {} $ :class-name css-code-default
                <> $ to-lispy-string expr
          :examples $ []
          :schema $ quote $ Fn types/IrValue Bool (-> respo.schema/RenderNode)
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ :states store
                pointer $ :pointer store
                bookmarks $ :bookmarks store
                files $ match (:ir store)
                  (:some ir-map)
                    match (get ir-map :files)
                      (:some files-val)
                        match files-val
                          (Map m) m
                          _ $ {}
                      (:none) ({})
                  (:none) ({})
              div
                {} $ :class-name $ str-spaced css/global css/fullscreen css/column
                div
                  {} $ :class-name $ str-spaced css/row css/expand
                  comp-file-entry (>> states :file-entry) files
                  comp-bookmarks bookmarks pointer
                  if-let
                    bookmark $ get bookmarks pointer
                    match bookmark
                      (:bookmark ns definition)
                        div
                          {} (:class-name css/expand)
                            :style $ {} $ :padding-bottom 120
                          let
                              decl-opt $ match (get files ns)
                                (:some file-val)
                                  match file-val
                                    (Map file-map)
                                      match (get file-map :defs)
                                        (:some defs-val)
                                          match defs-val
                                            (Map defs-map) (get defs-map definition)
                                            _ None
                                        (:none) None
                                    _ None
                                (:none) None
                            match decl-opt
                              (:some declaration)
                                match declaration
                                  (Map decl-map)
                                    cond
                                        calcit-fn? declaration
                                        respo.schema/RenderNode :component $ comp-fn decl-map
                                      (calcit-macro? declaration)
                                        respo.schema/RenderNode :component $ comp-macro decl-map
                                      true $ respo.schema/RenderNode :element $ div
                                        {} $ :class-name css-pad8
                                        comp-code declaration false
                                  _ $ respo.schema/RenderNode :element $ div
                                    {} $ :class-name css-pad8
                                    comp-code declaration false
                              (:none)
                                respo.schema/RenderNode :element $ <> "|Bookmarked definition is no longer available" css-pad8
                      _ $ div ({})
                        <> $ str "|unknown bookmark data: " bookmark
                    div
                      {} $ :class-name css/expand
                      <> "|No bookmark selected"
                comp-preview $ :preview store
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
                if dev?
                  Some $ comp-inspect |Store store $ {} (:bottom 0)
                  , None
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State types/Op types/StoreData)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :state
        'comp-file $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-file (ns file selected-def)
            div
              {} $ :class-name $ str-spaced css/column
              let
                  defs-map $ match (get file :defs)
                    (:some v)
                      match v
                        (Map m) m
                        _ $ {}
                    (:none) ({})
                  def-names $ let
                      init $ assert-type ([]) (List String)
                    foldl
                      &set:to-list $ keys defs-map
                      , init $ fn (acc k)
                        match k
                          (String s) (.append acc s)
                          _ acc
                keyed->
                  {} $ :class-name $ str-spaced css/column
                  -> def-names (sort &compare)
                    map $ fn (name)
                      keyed-element name $ div
                        {}
                          :class-name $ str-spaced css-pad8 css-hover-item css/font-code!
                          :style $ if (= name selected-def)
                            {} $ :background-color $ hsl 0 0 95
                            {}
                          :on-click $ fn (e d!)
                            fn-type $ Fn respo.schema/RespoEvent
                              Fn types/Op (-> Unit) (:features :io :state)
                              -> Unit
                              :features :io :state
                            d! $ app.types/Op :new-bookmark $ app.types/Bookmark :bookmark ns name
                        <> name
          :examples $ []
          :schema $ quote $ Fn String (Map types/IrValue types/IrValue) String (-> respo.schema/Component)
        'comp-file-entry $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-file-entry (states files)
            let
                cursor $ extract-cursor states
                state $ match (get states :data)
                  (:some value)
                    match value
                      (Map m) m
                      _ $ {} (:selected |) (:query |)
                  (:none)
                    {} (:selected |) (:query |)
                selected $ match (get state :selected)
                  (:some v)
                    match v
                      (String s) s
                      _ |
                  (:none) |
                query $ match (get state :query)
                  (:some v)
                    match v
                      (String s) s
                      _ |
                  (:none) |
              div
                {}
                  :class-name $ str-spaced css/column
                  :style $ {} (:width 400) (:overflow :hidden)
                    :border-right $ str "|1px solid " $ hsl 0 0 90
                div
                  {} $ :style $ {} (:padding 4)
                  input $ {} (:value query) (:placeholder "|Search ns...") (:class-name css/input)
                    :style $ {} $ :width |100%
                    :on-input $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn types/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.types/Op :states cursor $ assoc state :query (event-value e)
                div
                  {} (:class-name css/expand)
                    :style $ {} (:overflow-y :auto) (:max-height |40%)
                      :border-bottom $ str "|1px solid " $ hsl 0 0 95
                  let
                      ns-names $ let
                          init $ assert-type ([]) (List String)
                        foldl
                          &set:to-list $ keys files
                          , init $ fn (acc k)
                            match k
                              (String s) (.append acc s)
                              _ acc
                    keyed-> ({})
                      -> ns-names (sort &compare)
                        filter $ fn (name) (includes? name query)
                        map $ fn (name)
                          keyed-element name $ div
                            {}
                              :on-click $ fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn types/Op (-> Unit) (:features :io :state)
                                  -> Unit
                                  :features :io :state
                                d! $ app.types/Op :states cursor $ assoc state :selected name
                              :style $ if (= name selected)
                                {} $ :background-color $ hsl 0 0 94
                                {}
                              :class-name $ str-spaced css-pad8 css-hover-item css/font-code!
                            <> name
                div
                  {} (:class-name css/expand)
                    :style $ {} (:overflow-y :auto) (:min-height 0)
                  if
                    not $ blank? selected
                    let
                        selected-file $ match (get files selected)
                          (:some v)
                            match v
                              (Map m) m
                              _ $ {}
                          (:none) ({})
                      respo.schema/RenderNode :component $ comp-file selected selected-file |
                    respo.schema/RenderNode :element $ div
                      {} $ :class-name $ str-spaced css-pad8 css/font-fancy
                      <> "|No NS selected"
                div
                  {} $ :style $ {} (:padding 16)
                    :border-top $ str "|1px solid " $ hsl 0 0 90
                  respo.core/create-element :label
                    {} $ :class-name css-file-button
                    input $ {} (:type |file)
                      :style $ {} (:opacity 0.2) (:width 0) (:top 0) (:position :absolute) (:pointer-events :none)
                      :on-change $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn types/Op (-> Unit) (:features :io :state)
                          -> Unit
                          :async
                          :features :io :js-ffi :state
                        match
                          try-js $ let
                              event-host $ :original-event e
                              target $ js-cast
                                .unwrap $ js-nullish->option $ event-host :target
                                , 'app.types/FileInputHost
                              files-host $ .unwrap $ js-nullish->option (target :files)
                              file-host $ .unwrap $ js-nullish->option (files-host .item 0)
                            calcit.js/js-set target :value |
                            contract/expect-string "|IR file text" $ calcit.js/js-await $ file-host .text
                          (:err message)
                            d! $ app.types/Op :import-failed message
                          (:ok text)
                            match (types/parse-raw-edn text)
                              (:err message)
                                d! $ app.types/Op :import-failed message
                              (:ok raw)
                                match (types/raw-edn->ir-map raw)
                                  (:err message)
                                    d! $ app.types/Op :import-failed message
                                  (:ok ir)
                                    d! $ app.types/Op :ir-data ir
                    div ({}) (<> "|Pick IR file")
          :examples $ []
          :schema $ quote $ Fn respo.schema/States (Map types/IrValue types/IrValue) (-> respo.schema/Element) (:features :js-ffi)
        'comp-fn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-fn (f)
            div
              {} $ :class-name css-pad8
              div ({})
                <> $ str "|Name: "
                  .unwrap-or
                    .map (get f :ns) str
                    , |
                  , |/ $ .unwrap-or
                    .map (get f :name) str
                    , |
              div ({})
                <> $ str |Args:
                comp-code
                  .unwrap-or (get f :args) (assert-type None types/IrValue)
                  , false
              div ({})
                <> $ str |Code:
                comp-code
                  .unwrap-or (get f :code) (assert-type None types/IrValue)
                  , false
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-import $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-import (expr)
            div
              {}
                :class-name $ str-spaced css/column css-code-symbol
                :style $ merge $ {} (:display :inline-flex)
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn types/Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ app.types/Op :preview expr
              <> $ .unwrap-or
                .map (get expr :def) str
                , |
              div
                {} $ :class-name css/row-middle
                <>
                  .unwrap-or
                    .map (get expr :ns) str
                    , |
                  , style-import-ns
                match (get expr :ns)
                  (:some ns)
                    match (get expr :def)
                      (:some definition)
                        match ns
                          (String ns-text)
                            match definition
                              (String def-text)
                                Some $ a $ {} (:class-name css/link) (:inner-text |goto)
                                  :style $ {} $ :font-size 10
                                  :on-click $ fn (e d!)
                                    fn-type $ Fn respo.schema/RespoEvent
                                      Fn types/Op (-> Unit) (:features :io :state)
                                      -> Unit
                                      :features :io :state
                                    d! $ app.types/Op :new-bookmark $ app.types/Bookmark :bookmark ns-text def-text
                              _ None
                          _ None
                      (:none) None
                  (:none) None
              match (get expr :info)
                (:some info)
                  match info
                    (Map info-map)
                      match (get info-map :kind)
                        (:some info-kind)
                          Some $ <>
                            str "|import " $ label-to-string info-kind
                            , style-tiny-hint
                        (:none) None
                    _ None
                (:none) None
              match (get expr :type-hint)
                (:some t)
                  Some $ div
                    {} $ :class-name css/row-middle
                    <>
                      str |type: $ format-type-display $ format-type-info t |
                      , style-tiny-hint
                (:none) None
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-ir-kind $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-ir-kind (expr kind)
            div
              {} (:class-name css/column)
                :style $ {} $ :display :inline-flex
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn types/Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ app.types/Op :preview expr
              <> (str "|ir " kind) style-tiny-hint
              <> (to-lispy-string expr) css-code-default
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) Tag (-> respo.schema/Component)
        'comp-local $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-local (expr)
            div
              {}
                :class-name $ str-spaced css/column css-code-symbol
                :style $ merge $ {} (:display :inline-flex)
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn types/Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ app.types/Op :preview expr
              <> $ .unwrap-or
                .map (get expr :val) str
                , |
              <> |local style-tiny-hint
              <>
                str |type: $ let
                    t $ .unwrap-or (get expr :type-info) (assert-type |unknown types/IrValue)
                  format-type-display $ format-type-info t |
                , style-tiny-hint
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-macro $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-macro (f)
            div
              {} $ :class-name css-pad8
              div ({})
                <> $ str "|Macro name: "
                  .unwrap-or
                    .map (get f :ns) str
                    , |
                  , |/ $ .unwrap-or
                    .map (get f :name) str
                    , |
              div ({})
                <> $ str |Args:
                comp-code
                  .unwrap-or (get f :args) (assert-type None types/IrValue)
                  , false
              div ({})
                <> $ str |Code:
                comp-code
                  .unwrap-or (get f :code) (assert-type None types/IrValue)
                  , false
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-method $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-method (expr)
            div
              {} (:class-name css/column)
                :style $ {} (:display :inline-flex) (:line-height |1.2)
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn types/Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ app.types/Op :preview expr
              <>
                str |. $ .unwrap-or
                  .map (get expr :method) str
                  , |
                , css-code-method
              <>
                str "|method " $ .unwrap-or
                  .map (get expr :behavior) str
                  , |
                , style-tiny-hint
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-preview $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-preview (data)
            match data
              (:some preview)
                div
                  {} $ :class-name css-preview-tip
                  div $ {} $ :inner-text
                    trim $ format-cirru-edn preview
                  div $ {} (:inner-text "|×") (:class-name css-preview-close)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn types/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.types/Op :close-preview
              (:none)
                div $ {}
          :examples $ []
          :schema $ quote $ Fn
            Option $ Map types/IrValue types/IrValue
            -> respo.schema/Component
        'comp-proc $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-proc (expr)
            div
              {} (:class-name css/column)
                :style $ {} (:display :inline-flex) (:line-height |1.2)
              <>
                .unwrap-or
                  .map (get expr :name) str
                  , |
                , css-code-proc
              <> |proc style-tiny-hint
              if
                or
                  .some? $ get expr :arg-types
                  .some? $ get expr :return-type
                <>
                  str
                    match (get expr :arg-types)
                      (:some arg-types)
                        format-type-display $ [] |args: $ format-type-info arg-types |
                      (:none) |
                    match (get expr :return-type)
                      (:some ret-type)
                        str
                          if
                            .some? $ get expr :arg-types
                            , &newline |
                          format-type-display $ [] |return: $ format-type-info ret-type |
                      (:none) |
                  , style-tiny-hint
                <> |
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-raw-code $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-raw-code (label)
            div
              {} (:class-name css/column)
                :style $ {} (:display :inline-flex) (:line-height |1.2)
              <> label
              <> "|js raw" style-tiny-hint
          :examples $ []
          :schema $ quote $ Fn String (-> respo.schema/Component)
        'comp-registered $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-registered (expr)
            div
              {} $ :class-name $ str-spaced css/column css-code-symbol
              div
                {}
                  :style $ merge $ {} (:display :inline-block)
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn types/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.types/Op :preview expr
                <> $ .unwrap-or
                  .map (get expr :alias) str
                  , |
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-symbol $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-symbol (expr)
            div
              {}
                :class-name $ str-spaced css/column css-code-symbol
                :style $ merge $ {} (:display :inline-flex)
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn types/Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ app.types/Op :preview expr
              <> $ .unwrap-or
                .map (get expr :val) str
                , |
              div ({})
                <>
                  .unwrap-or
                    .map (get expr :ns) str
                    , |
                  , css-code-symbol-ns
          :examples $ []
          :schema $ quote $ Fn (Map types/IrValue types/IrValue) (-> respo.schema/Component)
        'comp-syntax $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-syntax (label)
            div
              {} (:class-name css/column)
                :style $ {} (:display :inline-flex) (:line-height |1.2)
              <> label css-code-syntax
              <> |syntax style-tiny-hint
          :examples $ []
          :schema $ quote $ Fn String (-> respo.schema/Component)
        'css-code-default $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-default
            {} $ |$0 $ {}
              :color $ hsl 200 80 60
              :margin "|0 4px"
              :white-space :pre
              :display :inline-block
          :examples $ []
          :schema $ quote String
        'css-code-expr $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-expr
            {} $ |$0 $ {} (:border-width "|1px 0 0 1px") (:margin-left |14px) (:padding-left |2px) (:font-family ui/font-code) (:margin-bottom |2px) (:margin-top |4px) (:vertical-align :top) (:border-style :solid) (:border-radius |8px)
          :examples $ []
          :schema $ quote String
        'css-code-fn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-fn
            {} $ |$0 $ {}
              :color $ hsl 0 80 50
              :margin "|0 4px"
              :white-space :pre-line
              :display :inline-block
          :examples $ []
          :schema $ quote String
        'css-code-method $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-method
            {} $ |$0 $ {}
              :color $ hsl 300 90 40
              :margin "|0 4px"
              :white-space :pre-line
              :display :inline-block
          :examples $ []
          :schema $ quote String
        'css-code-proc $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-proc
            {} $ |$0 $ {}
              :color $ hsl 0 80 50
              :margin "|0 4px"
              :white-space :pre-line
              :display :inline-block
          :examples $ []
          :schema $ quote String
        'css-code-symbol $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-symbol
            {} $ |$0 $ {} (:display :inline-flex) (:margin "|0px 4px") (:padding "|0 4px") (:line-height |1.2)
          :examples $ []
          :schema $ quote String
        'css-code-symbol-ns $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-symbol-ns
            {} $ |$0 $ {} (:font-size 8)
              :color $ hsl 0 0 80
              :font-family ui/font-normal
          :examples $ []
          :schema $ quote String
        'css-code-symbol-resolved-ns $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-symbol-resolved-ns
            {} $ |$0 $ {} (:font-size |8px) (:white-space :nowrap) (:font-family ui/font-normal)
              :color $ hsl 0 80 70
          :examples $ []
          :schema $ quote String
        'css-code-syntax $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-syntax
            {} $ |$0 $ {}
              :color $ hsl 0 80 50
              :margin "|0 4px"
              :white-space :pre-line
              :display :inline-block
          :examples $ []
          :schema $ quote String
        'css-code-tag $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-tag
            {} $ |$0 $ {}
              :color $ hsl 200 80 40
              :margin "|0 4px"
              :white-space :pre-line
              :display :inline-block
          :examples $ []
          :schema $ quote String
        'css-expr-area $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-expr-area
            {}
              |& $ {} $ :border-color "|hsl(0,0%,92%)"
              |&:hover $ {} $ :border-color "|hsl(0,0%,70%)"
              (str "|&:has(." css-code-expr "|:hover)")
                {} $ :border-color "|hsl(0,0%,92%)"
          :examples $ []
          :schema $ quote String
        'css-file-button $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-file-button
            {}
              |$0 $ {} (:width 120) (:position :relative) (:border-radius 8)
                :background-color $ hsl 200 90 72
                :text-align :center
                :color :white
                :font-family ui/font-fancy
                :font-size 18
                :line-height |32px
                :cursor :pointer
                :transition-duration |300ms
              |$0:hover $ {}
                :box-shadow $ str "|1px 1px 4px " $ hsl 0 0 0 0.2
                :background-color $ hsl 200 90 76
              |$0:active $ {} (:transition-duration |0ms) (:transform "|scale(1.02)")
          :examples $ []
          :schema $ quote String
        'css-hover-item $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-hover-item
            {}
              |& $ {} (:font-size 12) (:cursor :pointer)
              |&:hover $ {} $ :background-color "|hsl(350,0%,95%)"
          :examples $ []
          :schema $ quote String
        'css-pad8 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-pad8
            {} $ |& $ {} (:padding "|0 8px")
          :examples $ []
          :schema $ quote String
        'css-preview-close $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-preview-close
            {} $ |$0 $ {} (:position :absolute) (:top 4) (:right 4)
              :color $ hsl 0 80 60
              :cursor :pointer
              :font-size 14
          :examples $ []
          :schema $ quote String
        'css-preview-tip $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-preview-tip
            {} $ |$0 $ {} (:position :absolute) (:bottom 0) (:right 0)
              :background-color $ hsl 0 0 100 0.6
              :font-family ui/font-code
              :white-space :pre
              :border $ str "|1px solid " $ hsl 0 0 90
              :font-size 12
              :line-height |20px
              :padding 8
          :examples $ []
          :schema $ quote String
        'extract-cursor $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn extract-cursor (states)
            match (get states :cursor)
              (:some value)
                match value
                  (List items)
                    let
                        init $ assert-type ([]) (List types/CursorKey)
                      foldl items init $ fn (acc item)
                        match item
                          (Tag t) (.append acc t)
                          (String s) (.append acc s)
                          (Number n) (.append acc n)
                          _ $ raise "|Invalid CursorKey in states :cursor"
                  _ $ raise "|Expected List for states :cursor"
              (:none) ([])
          :examples $ []
          :schema $ quote $ Fn respo.schema/States
            -> $ List types/CursorKey
        'format-type-display $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn format-type-display (t)
            match t
              (Option opt)
                match opt
                  (:none) |nil
                  (:some inner) (format-type-display inner)
              (String text) text
              _ $ trim $ format-cirru-edn t
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> String)
        'format-type-info $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn format-type-info (t indent)
            match t
              (Option opt)
                match opt
                  (:none) |nil
                  (:some inner) (format-type-info inner indent)
              (Tag _) t
              (Symbol _) t
              (List _) t
              (Map m)
                cond
                    kind-tag? t :fn
                    let
                        args-entry $ match (get m :args)
                          (:some v)
                            assert-type
                              [] |:args $ format-type-info v indent
                              , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                        ret-opt $ match (get m :return)
                          (:some v) (Some v)
                          (:none) (get m :return-type)
                        ret-entry $ match ret-opt
                          (:some ret-v)
                            match ret-v
                              (Option inner-opt)
                                match inner-opt
                                  (:none) (assert-type |nil types/IrValue)
                                  (:some inner)
                                    assert-type
                                      [] |:return $ format-type-info inner indent
                                      , types/IrValue
                              _ $ assert-type
                                [] |:return $ format-type-info ret-v indent
                                , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                      [] |fn args-entry ret-entry
                  (kind-tag? t :tuple)
                    let
                        tag-entry $ match (get m :tag)
                          (:some label)
                            assert-type
                              [] |:tag $ label-to-string label
                              , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                        payload-entry $ match (get m :payload)
                          (:some v)
                            assert-type
                              [] |:payload $ format-type-info v indent
                              , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                      [] |tuple tag-entry payload-entry
                  (kind-tag? t :record)
                    let
                        name-entry $ match (get m :name)
                          (:some label)
                            assert-type
                              [] |:name $ label-to-string label
                              , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                        fields-entry $ match (get m :fields)
                          (:some v)
                            assert-type
                              [] |:fields $ format-type-info v indent
                              , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                      [] |record name-entry fields-entry
                  (kind-tag? t :optional)
                    let
                        inner-entry $ match (get m :inner)
                          (:some v)
                            assert-type
                              [] |:inner $ format-type-info v indent
                              , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                      [] |optional inner-entry
                  (kind-tag? t :variadic)
                    let
                        inner-entry $ match (get m :inner)
                          (:some v)
                            assert-type
                              [] |:inner $ format-type-info v indent
                              , types/IrValue
                          (:none) (assert-type |nil types/IrValue)
                      [] |variadic inner-entry
                  true $ trim $ format-cirru-edn t
              _ $ trim $ format-cirru-edn t
          :examples $ []
          :schema $ quote $ Fn types/IrValue String (-> types/IrValue)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-type-labels)
            :code $ quote $ do
              assert=
                [] |tuple ([] |:tag |ready) |nil
                format-type-info
                  {} (:kind :tuple) (:tag :ready)
                  , |
              assert=
                [] |record ([] |:name |Thing) |nil
                format-type-info
                  {} (:kind :record) (:name 'Thing)
                  , |
              assert=
                [] |fn |nil $ [] |:return "|do false"
                format-type-info
                  {} (:kind :fn) (:return false)
                  , |
            :tags $ #{} :unit
        'kind-string? $ %{} 'CodeEntry
          :doc "|Validate a string discriminator read from an open Calcit IR map."
          :code $ quote $ defn kind-string? (x expected)
            match x
              (Map m)
                match (get m :kind)
                  (:some value)
                    match value
                      (String s) (= s expected)
                      _ false
                  (:none) false
              _ false
          :examples $ []
          :schema $ quote $ Fn types/IrValue String (-> Bool)
        'kind-tag? $ %{} 'CodeEntry
          :doc "|Validate a tag discriminator read from an open Calcit IR map."
          :code $ quote $ defn kind-tag? (x expected)
            match x
              (Map m)
                match (get m :kind)
                  (:some value)
                    match value
                      (Tag t) (= t expected)
                      _ false
                  (:none) false
              _ false
          :examples $ []
          :schema $ quote $ Fn types/IrValue Tag (-> Bool)
        'label-to-string $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn label-to-string (label)
            match label
              (String s) s
              (Tag t) (.to-string t)
              (Symbol s) (.to-string s)
              _ $ format-type-display label
          :examples $ []
          :schema $ quote $ Fn types/IrValue (-> String)
        'preview-kind $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn preview-kind (x)
            match x
              (Map m)
                match (get m :kind)
                  (:some value)
                    match value
                      (Tag kind)
                        if
                          contains? (#{} :cirru-quote :tuple :struct :enum :record) kind
                          Some kind
                          , None
                      _ None
                  (:none) None
              _ None
          :examples $ []
          :schema $ quote $ Fn types/IrValue
            -> $ Option Tag
        'style-bookmark $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-bookmark
            {}
              |& $ {} (:cursor :pointer) (:padding "|0 8px") (:position :relative)
              |&:hover $ {} $ :background-color (hsl 0 0 98)
              (str "|&:hover ." style-close)
                {} $ :opacity 1
          :examples $ []
          :schema $ quote String
        'style-bookmark-selected $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-bookmark-selected
            {} $ |& $ {}
              :background-color $ hsl 0 0 96
          :examples $ []
          :schema $ quote String
        'style-close $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-close
            {} $ |& $ {} (:position :absolute) (:opacity 0) (:right 4) (:top 6) (:font-size 12) (:font-weight |100)
          :examples $ []
          :schema $ quote String
        'style-import-ns $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-import-ns
            {} $ |& $ {} (:font-size 10)
              :color $ hsl 0 0 80
              :margin-left 4
          :examples $ []
          :schema $ quote String
        'style-tiny-hint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-tiny-hint
            {} $ |& $ {} (:font-size 10) (:margin-left 8) (:line-height |16px) (:white-space :pre-wrap)
              :color $ hsl 0 0 80
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require (respo-ui.core :as ui)
            respo.core :refer $ defcomp defeffect <> >> div button textarea span input pre keyed-> keyed-element a event-value
            respo.comp.space :refer $ =<
            respo.comp.inspect :refer $ comp-inspect
            reel.comp.reel :refer $ comp-typed-reel
            app.config :refer $ dev?
            respo.util.format :refer $ hsl
            respo.css :refer $ defstyle
            respo-ui.css :as css
            respo-ui.comp :refer $ comp-close
            app.types :as types
            js-ffi.contract :as contract
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:title |Calcit) (:icon |http://cdn.tiye.me/logo/mvc-works.png) (:storage-key |calcit-ir-viewer)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*mounted? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *mounted? false
          :examples $ []
          :schema $ quote $ Ref Bool
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :examples $ []
          :schema $ quote $ Ref (typed/State types/Op types/StoreData)
        '*storage-ready? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *storage-ready? false
          :examples $ []
          :schema $ quote $ Ref Bool
        'apply-op! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn apply-op! (op)
            when config/dev? $ println |Dispatch: op
            let
                updated? $ match op
                  (reel.typed/Control control)
                    do
                      reset! *reel $ typed/apply-control updater @*reel control
                      , true
                  (app.types/Op action)
                    match action
                      (:import-failed message)
                        do
                          show-hud! |error $ str "|IR import failed: " message
                          , false
                      _ $ do
                        reset! *reel $ typed/record-op updater @*reel action (generate-id!)
                          :timestamp $ shared/date-now-snapshot
                        , true
              when (and updated? @*mounted?) (render-app!) (schedule-storage!)
            , &unit
          :examples $ []
          :schema $ quote $ Fn types/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op) (apply-op! op)
          :examples $ []
          :schema $ quote $ Fn types/Op (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!)
            println "|Running mode:" $ if config/dev? |dev |release
            app.storage/load!
              .unwrap $ get config/site :storage-key
              fn () $ js-nullish->option $ .get-item (browser/window-local-storage)
                .unwrap $ get config/site :storage-key
              fn (restored)
                match restored
                  (:ok state)
                    do
                      match state
                        (:some stored)
                          dispatch! $ types/Op :hydrate-storage stored
                        (:none) &unit
                      reset! *storage-ready? true
                  (:err message)
                    do (reset! *storage-ready? false)
                      show-hud! |error $ str "|Restore failed; automatic saving is paused to protect saved data. " message
                      , &unit
                render-app!
                reset! *mounted? true
                listen-devtools! |a on-control!
                browser/set-before-unload! $ fn (event) (persist-storage!)
                browser/set-interval! persist-storage! 60000
                schedule-storage!
                persist-storage!
                println "|App started."
                , &unit
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            .unwrap $ respo.ffi.browser/query-selector |.app
          :examples $ []
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control) (apply-op! control)
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            when @*storage-ready? $ app.storage/flush-save!
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                schedule-storage!
                show-hud! |ok~ |Ok
              show-hud-js! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'repeat! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn repeat! (duration cb)
            browser/set-interval! cb $ * 1000 duration
            , &unit
          :examples $ []
          :schema $ quote $ Fn Number
            Fn $ -> Unit
            -> Unit
            :features :js-ffi
        'schedule-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn schedule-storage! ()
            when @*storage-ready? $ app.storage/queue-save!
              .unwrap $ get config/site :storage-key
              :store @*reel
              fn (result)
                match result
                  (:ok _) &unit
                  (:err message)
                    do
                      show-hud! |error $ str "|Could not save locally; keep the IR file. " message
                      , &unit
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'show-hud! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn show-hud! (kind message)
            let
                hud-fn! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
              hud-fn! kind message
          :examples $ []
          :schema $ quote $ Fn String String (-> Unit) (:features :io :js-ffi)
        'show-hud-js! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn show-hud-js! (kind message)
            let
                hud-fn! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
              hud-fn! kind message
          :examples $ []
          :schema $ quote $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render-with! clear-cache!
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            app.types :as types
            reel.typed :as typed
            app.config :as config
            js-ffi.browser :as browser
            js-ffi.shared :as shared
            |./calcit.build-errors.mjs :default build-errors
            |bottom-tip :default hud!
            reel.util :refer $ listen-devtools!
    'app.schema $ %{} 'FileEntry
      :defs $ {} $ 'store
        %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            app.types/StoreData :states
              {} $ :cursor $ []
              , :ir None :preview None :bookmarks ([]) :pointer 0
          :examples $ []
          :schema $ quote app.types/StoreData
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.storage $ %{} 'FileEntry
      :defs $ {}
        '*pending-save $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *pending-save None
          :examples $ []
          :schema $ quote $ Ref (Option SaveRequest)
        '*save-timer $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *save-timer None
          :examples $ []
          :schema $ quote $ Ref (Option Number)
        '*saving? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *saving? false
          :examples $ []
          :schema $ quote $ Ref Bool
        'SaveRequest $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct SaveRequest (:key String) (:stored types/StoreData)
            :complete! $ Fn (Result Unit String) (-> Unit) (:features :io :js-ffi :state)
          :examples $ []
          :schema $ quote StructDef
        'arm-save! $ %{} 'CodeEntry (:doc "|重置自动保存的 1 秒尾沿定时器；计时结束仅刷新待存请求，不在用户每次输入时序列化完整 IR。")
          :code $ quote $ defn arm-save! ()
            match @*save-timer
              (:some timer) (browser/clear-timeout! timer)
              (:none) &unit
            reset! *save-timer $ Some $ browser/set-timeout!
              fn () (reset! *save-timer None) (flush-save!)
              , 1000
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'decode-saved $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-saved (text)
            match (types/parse-raw-edn text)
              (:err msg)
                Result :err $ str "|Invalid saved IR Viewer state: " msg
              (:ok raw)
                match (types/decode-store-raw raw)
                  (:some stored)
                    Result :ok $ Some stored
                  (:none) (Result :err "|Invalid saved IR Viewer state")
          :examples $ []
          :schema $ quote $ Fn String
            -> $ Result (Option types/StoreData) String
        'flush-save! $ %{} 'CodeEntry
          :doc "|仅在有待存请求且无写入在途时序列化并提交，最多同时写入一次。期间的新编辑保留为最新待存快照；失败不覆盖更新的请求、不自旋重试，留待后续操作或周期刷新。页面关闭时异步提交仍只能尽力完成。"
          :code $ quote $ defn flush-save! ()
            match @*save-timer
              (:some timer) (browser/clear-timeout! timer)
              (:none) &unit
            reset! *save-timer None
            when (not @*saving?)
              match @*pending-save
                (:none) &unit
                (:some request)
                  do (reset! *pending-save None) (reset! *saving? true)
                    save! (:key request) (:stored request)
                      fn (result) (reset! *saving? false)
                        match result
                          (:ok _)
                            match @*pending-save
                              (:some _) (arm-save!)
                              (:none) &unit
                          (:err message)
                            match @*pending-save
                              (:none)
                                reset! *pending-save $ Some request
                              (:some _) &unit
                        (:complete! request) result
                        , &unit
                    , &unit
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'load! $ %{} 'CodeEntry
          :doc "|异步优先读取 IndexedDB；无记录时才调用旧 localStorage 读取回调。Result 错误不删除或覆盖原记录。"
          :code $ quote $ defn load! (key read-legacy! complete!)
            let
                get-fn $ js-cast idb/get $ Fn String (-> JsObject) (:features :js-ffi)
              match
                try-js $ get-fn key
                (:err message)
                  do
                    complete! $ Result :err message
                    , &unit
                (:ok promise)
                  do
                    shared/promise-observe! promise
                      fn (raw)
                        let
                            result $ if (js-nullish? raw)
                              match
                                try-js $ read-legacy!
                                (:err message) (Result :err message)
                                (:ok opt-text)
                                  match opt-text
                                    (:some text) (decode-saved text)
                                    (:none) (Result :ok None)
                              match
                                try-js $ contract/expect-string "|IndexedDB snapshot" raw
                                (:err message) (Result :err message)
                                (:ok text) (decode-saved text)
                          complete! result
                          , &unit
                      fn (error)
                        complete! $ Result :err $ :message (shared/normalize-error error)
                        , &unit
                    , &unit
          :examples $ []
          :schema $ quote $ Fn String
            Fn
              -> $ Option String
              :features :js-ffi
            Fn
              Result (Option types/StoreData) String
              -> Unit
              :features :io :js-ffi :state
            -> Unit
            :features :io :js-ffi :state
        'queue-save! $ %{} 'CodeEntry
          :doc "|为当前单存档排入最新不可变快照引用，重置 1 秒延迟；此处不序列化。被合并替换的待存请求不回调，仅实际提交的请求收到 Result。"
          :code $ quote $ defn queue-save! (key stored complete!)
            reset! *pending-save $ Some $ SaveRequest :key key :stored stored :complete! complete!
            arm-save!
            , &unit
          :examples $ []
          :schema $ quote $ Fn String types/StoreData
            Fn (Result Unit String) (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :features :io :js-ffi :state
        'save! $ %{} 'CodeEntry
          :doc "|把完整 StoreData 序列化并异步提交到 IndexedDB；事务完成后回调 Result，不把写入失败当作成功。"
          :code $ quote $ defn save! (key stored complete!)
            let
                set-fn $ js-cast idb/set $ Fn String String (-> JsObject) (:features :js-ffi)
              match
                try-js $ set-fn key $ format-cirru-edn stored
                (:err message)
                  do
                    complete! $ Result :err message
                    , &unit
                (:ok promise)
                  do
                    shared/promise-observe! promise
                      fn (_)
                        complete! $ Result :ok &unit
                        , &unit
                      fn (error)
                        complete! $ Result :err $ :message (shared/normalize-error error)
                        , &unit
                    , &unit
          :examples $ []
          :schema $ quote $ Fn String types/StoreData
            Fn (Result Unit String) (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.storage
          :require (|idb-keyval :as idb) (app.types :as types) (js-ffi.shared :as shared) (js-ffi.contract :as contract) (js-ffi.browser :as browser)
    'app.types $ %{} 'FileEntry
      :defs $ {}
        'Bookmark $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Bookmark (:bookmark String String)
          :examples $ []
          :schema $ quote EnumDef
        'CursorKey $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion CursorKey Tag String Number
          :examples $ []
          :schema $ quote UnionDef
        'EdnEntry $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct EdnEntry (:key RawEdn) (:val RawEdn)
          :examples $ []
          :schema $ quote StructDef
        'FileHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FileHost (:name 'String) (:size 'Number) (:mime-type 'String) (:last-modified 'Number)
            .text $ Fn app.types/FileHost $ -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:last-modified |lastModified) (:mime-type |type)
          :schema $ quote Trait
          :tags $ #{} :ffi :js-host
        'FileInputHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FileInputHost (:value 'String)
            :files $ JsNullish app.types/FileListHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {}
            :writable $ #{} :value
          :schema $ quote Trait
          :tags $ #{} :ffi :js-host
        'FileListHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FileListHost (:length 'Number)
            .item $ Fn app.types/FileListHost Number $ -> (JsNullish app.types/FileHost)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {}
          :schema $ quote Trait
          :tags $ #{} :ffi :js-host
        'IrValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion IrValue Bool Number String Tag Symbol Buffer (Option app.types/IrValue) (List app.types/IrValue) (Set app.types/IrValue) (Map app.types/IrValue app.types/IrValue)
          :examples $ []
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List app.types/CursorKey) respo.schema/StateValue
            :ir-data $ Map Tag app.types/IrValue
            :import-failed String
            :preview $ Map app.types/IrValue app.types/IrValue
            :close-preview
            :hydrate-storage app.types/StoreData
            :new-bookmark app.types/Bookmark
            :point-to Number
            :remove-bookmark Number
          :examples $ []
          :schema $ quote EnumDef
        'RawEdn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum RawEdn (:nil) (:bool Bool) (:num Number) (:str String) (:tag String) (:sym String)
            :list $ List RawEdn
            :set $ List RawEdn
            :map $ List EdnEntry
            :record String $ List EdnEntry
            :tuple $ List RawEdn
            :enum String String $ List RawEdn
            :quote CirruNode
          :examples $ []
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ResolvedOp app.types/Op reel.typed/Control
          :examples $ []
          :schema $ quote UnionDef
        'StoreData $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct StoreData (:states respo.schema/States)
            :ir $ Option $ Map Tag app.types/IrValue
            :preview $ Option $ Map app.types/IrValue app.types/IrValue
            :bookmarks $ List app.types/Bookmark
            :pointer Number
          :examples $ []
          :schema $ quote StructDef
        'decode-bookmark-raw $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-bookmark-raw (raw)
            match raw
              (:enum enum-name tag-name items)
                if
                  and (= enum-name |Bookmark) (= tag-name |bookmark)
                    = (.len items) 2
                  match
                    .unwrap $ .get items 0
                    (:str ns)
                      match
                        .unwrap $ .get items 1
                        (:str def-name)
                          Some $ Bookmark :bookmark ns def-name
                        _ None
                    _ None
                  , None
              (:tuple items)
                if
                  = (.len items) 3
                  match
                    .unwrap $ .get items 0
                    (:tag tag-name)
                      if (= tag-name |bookmark)
                        match
                          .unwrap $ .get items 1
                          (:str ns)
                            match
                              .unwrap $ .get items 2
                              (:str def-name)
                                Some $ Bookmark :bookmark ns def-name
                              _ None
                          _ None
                        , None
                    (:sym sym-name)
                      if (= sym-name |bookmark)
                        match
                          .unwrap $ .get items 1
                          (:str ns)
                            match
                              .unwrap $ .get items 2
                              (:str def-name)
                                Some $ Bookmark :bookmark ns def-name
                              _ None
                          _ None
                        , None
                    _ None
                  , None
              _ None
          :examples $ []
          :schema $ quote $ Fn RawEdn
            -> $ Option Bookmark
        'decode-edn-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-edn-list (items)
            let
                init $ Result :ok $ []
              foldl items init $ fn (acc item)
                match acc
                  (:err msg) (Result :err msg)
                  (:ok out)
                    if (edn-comment? item) (Result :ok out)
                      match (decode-edn-node item)
                        (:err msg) (Result :err msg)
                        (:ok v)
                          Result :ok $ .append out v
          :examples $ []
          :schema $ quote $ Fn (List CirruNode)
            -> $ Result (List RawEdn) String
        'decode-edn-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-edn-node (node)
            match node
              (String leaf)
                cond
                    = leaf |nil
                    Result :ok $ RawEdn :nil
                  (= leaf |true)
                    Result :ok $ RawEdn :bool true
                  (= leaf |false)
                    Result :ok $ RawEdn :bool false
                  (.starts-with? leaf ||)
                    Result :ok $ RawEdn :str $ .slice leaf 1
                  (.starts-with? leaf |:)
                    Result :ok $ RawEdn :tag $ .slice leaf 1
                  (.starts-with? leaf |')
                    Result :ok $ RawEdn :sym $ .slice leaf 1
                  true $ match (parse-float leaf)
                    (:ok n)
                      Result :ok $ RawEdn :num n
                    (:err _)
                      Result :err $ str "|Unknown Cirru EDN token: " leaf
              (List xs)
                match (.first xs)
                  (:none) (Result :err "|Empty Cirru EDN list")
                  (:some head)
                    match head
                      (List _) (Result :err "|Expected operator leaf in Cirru EDN")
                      (String op)
                        cond
                            = op |do
                            let
                                body $ .filter (.slice xs 1)
                                  fn (item)
                                    not $ edn-comment? item
                              if
                                = (.len body) 1
                                decode-edn-node $ .unwrap $ .get body 0
                                Result :err "|do expects 1 expression"
                          (= op |quote)
                            if
                              = (.len xs) 2
                              Result :ok $ RawEdn :quote $ .unwrap (.get xs 1)
                              Result :err "|quote expects 1 argument"
                          (= op |[])
                            match
                              decode-edn-list $ .slice xs 1
                              (:ok out)
                                Result :ok $ RawEdn :list out
                              (:err msg) (Result :err msg)
                          (= op |#{})
                            match
                              decode-edn-list $ .slice xs 1
                              (:ok out)
                                Result :ok $ RawEdn :set out
                              (:err msg) (Result :err msg)
                          (= op |{})
                            match
                              decode-edn-pairs $ .slice xs 1
                              (:ok out)
                                Result :ok $ RawEdn :map out
                              (:err msg) (Result :err msg)
                          (= op |%{})
                            if
                              >= (.len xs) 2
                              match
                                edn-name-text $ .unwrap $ .get xs 1
                                (:err msg) (Result :err msg)
                                (:ok rec-name)
                                  match
                                    decode-edn-pairs $ .slice xs 2
                                    (:ok out)
                                      Result :ok $ RawEdn :record rec-name out
                                    (:err msg) (Result :err msg)
                              Result :err "|%{} expects record name"
                          (= op |::)
                            match
                              decode-edn-list $ .slice xs 1
                              (:ok out)
                                Result :ok $ RawEdn :tuple out
                              (:err msg) (Result :err msg)
                          (= op |%::)
                            if
                              >= (.len xs) 3
                              match
                                edn-name-text $ .unwrap $ .get xs 1
                                (:err msg) (Result :err msg)
                                (:ok enum-name)
                                  match
                                    edn-name-text $ .unwrap $ .get xs 2
                                    (:err msg) (Result :err msg)
                                    (:ok tag-name)
                                      match
                                        decode-edn-list $ .slice xs 3
                                        (:ok out)
                                          Result :ok $ RawEdn :enum enum-name tag-name out
                                        (:err msg) (Result :err msg)
                              Result :err "|%:: expects enum name and variant"
                          (= op |buf)
                            Result :ok $ RawEdn :list $ []
                          true $ Result :err $ str "|Unknown Cirru EDN operator: " op
          :examples $ []
          :schema $ quote $ Fn CirruNode
            -> $ Result RawEdn String
        'decode-edn-pairs $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-edn-pairs (items)
            let
                init $ Result :ok $ []
              foldl items init $ fn (acc item)
                match acc
                  (:err msg) (Result :err msg)
                  (:ok out)
                    if (edn-comment? item) (Result :ok out)
                      match item
                        (String _) (Result :err "|Expected map entry pair")
                        (List pair)
                          if
                            = (.len pair) 2
                            match
                              decode-edn-node $ .unwrap $ .get pair 0
                              (:err msg) (Result :err msg)
                              (:ok k)
                                match
                                  decode-edn-node $ .unwrap $ .get pair 1
                                  (:err msg) (Result :err msg)
                                  (:ok v)
                                    Result :ok $ .append out $ EdnEntry :key k :val v
                            Result :err "|Expected 2-element map entry pair"
          :examples $ []
          :schema $ quote $ Fn (List CirruNode)
            -> $ Result (List EdnEntry) String
        'decode-ir-option $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-ir-option (raw)
            match raw
              (:nil) (Some None)
              (:enum enum-name tag-name items)
                if (= enum-name |Option)
                  cond
                      and (= tag-name |none)
                        = (.len items) 0
                      Some None
                    (and (= tag-name |some) (= (.len items) 1))
                      match
                        .unwrap $ .get items 0
                        (:map entries)
                          let
                              init $ Some $ assert-type ({}) (Map Tag IrValue)
                            match
                              foldl entries init $ fn (acc entry)
                                match acc
                                  (:none) None
                                  (:some out)
                                    match (:key entry)
                                      (:tag k)
                                        Some $ assoc out (to-tag k)
                                          raw-edn->ir-value $ :val entry
                                      _ None
                              (:some m)
                                Some $ Some m
                              (:none) None
                        _ None
                    true None
                  , None
              (:map entries)
                let
                    init $ Some $ assert-type ({}) (Map Tag IrValue)
                  match
                    foldl entries init $ fn (acc entry)
                      match acc
                        (:none) None
                        (:some out)
                          match (:key entry)
                            (:tag k)
                              Some $ assoc out (to-tag k)
                                raw-edn->ir-value $ :val entry
                            _ None
                    (:some m)
                      Some $ Some m
                    (:none) None
              _ None
          :examples $ []
          :schema $ quote $ Fn RawEdn
            -> $ Option $ Option (Map Tag IrValue)
        'decode-preview-option $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-preview-option (raw)
            match raw
              (:nil) (Some None)
              (:enum enum-name tag-name items)
                if (= enum-name |Option)
                  cond
                      and (= tag-name |none)
                        = (.len items) 0
                      Some None
                    (and (= tag-name |some) (= (.len items) 1))
                      match
                        .unwrap $ .get items 0
                        (:map _)
                          match
                            raw-edn->ir-value $ .unwrap $ .get items 0
                            (Map m)
                              Some $ Some m
                            _ None
                        _ None
                    true None
                  , None
              (:map _)
                match (raw-edn->ir-value raw)
                  (Map m)
                    Some $ Some m
                  _ None
              _ None
          :examples $ []
          :schema $ quote $ Fn RawEdn
            -> $ Option $ Option (Map IrValue IrValue)
        'decode-store $ %{} 'CodeEntry
          :doc "|验证存档字段并规范化历史匿名书签，返回具有当前 StoreData/Bookmark 身份的受检值；不承诺保持输入对象身份。"
          :code $ quote $ defn decode-store (data)
            let
                states $ :states data
                cursor-ok? $ match (get states :cursor)
                  (:none) true
                  (:some cursor-val)
                    match cursor-val
                      (List items)
                        foldl items true $ fn (ok item)
                          if ok
                            match item
                              (Tag _) true
                              (String _) true
                              (Number _) true
                              _ false
                            , false
                      _ false
              if cursor-ok? (Some data) None
          :examples $ []
          :schema $ quote $ Fn StoreData
            -> $ Option StoreData
        'decode-store-raw $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-store-raw (data)
            let
                entries? $ match data
                  (:map entries) (Some entries)
                  (:record name entries)
                    if (= name |StoreData) (Some entries) None
                  _ None
              match entries?
                (:none) None
                (:some entries)
                  let
                      states? $ match
                        entries-get entries $ RawEdn :tag |states
                        (:some states-raw)
                          match states-raw
                            (:map state-entries)
                              let
                                  cursor-ok? $ match
                                    entries-get state-entries $ RawEdn :tag |cursor
                                    (:none) true
                                    (:some cursor-raw)
                                      match cursor-raw
                                        (:list items)
                                          foldl items true $ fn (ok item)
                                            if ok
                                              match item
                                                (:tag _) true
                                                (:str _) true
                                                (:num _) true
                                                _ false
                                              , false
                                        _ false
                                if cursor-ok?
                                  match (raw-edn->state-value states-raw)
                                    (:some sv)
                                      match sv
                                        (Map m) (Some m)
                                        _ None
                                    (:none) None
                                  , None
                            _ None
                        (:none) None
                      ir? $ match
                        entries-get entries $ RawEdn :tag |ir
                        (:some ir-raw) (decode-ir-option ir-raw)
                        (:none) (Some None)
                      preview? $ match
                        entries-get entries $ RawEdn :tag |preview
                        (:some preview-raw) (decode-preview-option preview-raw)
                        (:none) (Some None)
                      bookmarks? $ match
                        entries-get entries $ RawEdn :tag |bookmarks
                        (:some bm-raw)
                          match bm-raw
                            (:list items)
                              let
                                  init $ Some $ assert-type ([]) (List Bookmark)
                                foldl items init $ fn (acc item)
                                  match acc
                                    (:none) None
                                    (:some out)
                                      match (decode-bookmark-raw item)
                                        (:some bm)
                                          Some $ .append out bm
                                        (:none) None
                            _ None
                        (:none) None
                      pointer? $ match
                        entries-get entries $ RawEdn :tag |pointer
                        (:some ptr-raw)
                          match ptr-raw
                            (:num n) (Some n)
                            _ None
                        (:none) None
                    match states?
                      (:none) None
                      (:some states)
                        match ir?
                          (:none) None
                          (:some ir)
                            match preview?
                              (:none) None
                              (:some preview)
                                match bookmarks?
                                  (:none) None
                                  (:some bookmarks)
                                    match pointer?
                                      (:none) None
                                      (:some pointer)
                                        Some $ StoreData :states states :ir ir :preview preview :bookmarks bookmarks :pointer pointer
          :examples $ []
          :schema $ quote $ Fn RawEdn
            -> $ Option StoreData
        'decode-store-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-store-text (text)
            match (parse-raw-edn text)
              (:ok raw) (decode-store-raw raw)
              (:err _) None
          :examples $ []
          :schema $ quote $ Fn String
            -> $ Option StoreData
        'edn-comment? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn-comment? (node)
            match node
              (String _) false
              (List xs)
                match (.first xs)
                  (:some head)
                    match head
                      (String s) (= s |;)
                      (List _) false
                  (:none) false
          :examples $ []
          :schema $ quote $ Fn CirruNode (-> Bool)
        'edn-name-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn edn-name-text (node)
            match node
              (String s)
                cond
                    .starts-with? s |'
                    Result :ok $ .slice s 1
                  (.starts-with? s |:)
                    Result :ok $ .slice s 1
                  (.starts-with? s ||)
                    Result :ok $ .slice s 1
                  true $ Result :ok s
              (List _) (Result :err "|Expected name leaf")
          :examples $ []
          :schema $ quote $ Fn CirruNode
            -> $ Result String String
        'entries-get $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn entries-get (entries target-key)
            let
                init None
              foldl entries init $ fn (acc entry)
                if
                  = (:key entry) target-key
                  Some $ :val entry
                  , acc
          :examples $ []
          :schema $ quote $ Fn (List EdnEntry) RawEdn
            -> $ Option RawEdn
        'parse-raw-edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn parse-raw-edn (text)
            match (try-parse-cirru-list text)
              (:err msg) (Result :err msg)
              (:ok nodes)
                let
                    forms $ .filter nodes $ fn (node)
                      not $ edn-comment? node
                  if
                    = (.len forms) 1
                    decode-edn-node $ .unwrap $ .get forms 0
                    Result :err "|Expected single Cirru EDN expression"
          :examples $ []
          :schema $ quote $ Fn String
            -> $ Result RawEdn String
        'raw-edn->ir-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn raw-edn->ir-map (value)
            match value
              (:map entries)
                match
                  entries-get entries $ RawEdn :tag |files
                  (:some files-raw)
                    match files-raw
                      (:map _)
                        let
                            init $ Result :ok $ assert-type ({}) (Map Tag IrValue)
                          foldl entries init $ fn (acc entry)
                            match acc
                              (:err msg) (Result :err msg)
                              (:ok out)
                                match (:key entry)
                                  (:tag k)
                                    Result :ok $ assoc out (to-tag k)
                                      raw-edn->ir-value $ :val entry
                                  _ $ Result :err "|Unsupported IR: expected tag keys at root"
                      _ $ Result :err "|Unsupported IR: expected a full IR with a files map"
                  (:none)
                    Result :err "|Unsupported IR: expected a full IR with a files map"
              _ $ Result :err "|Unsupported IR: expected a full IR with a files map"
          :examples $ []
          :schema $ quote $ Fn RawEdn
            -> $ Result (Map Tag IrValue) String
        'raw-edn->ir-value $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn raw-edn->ir-value (value)
            match value
              (:nil) None
              (:bool b) b
              (:num n) n
              (:str s) s
              (:tag s) (to-tag s)
              (:sym s) (turn-symbol s)
              (:list items) (map items raw-edn->ir-value)
              (:set items)
                let
                    init $ assert-type (#{}) (Set IrValue)
                  foldl items init $ fn (acc item)
                    include acc $ raw-edn->ir-value item
              (:map entries)
                let
                    init $ assert-type ({}) (Map IrValue IrValue)
                  foldl entries init $ fn (acc entry)
                    assoc acc
                      raw-edn->ir-value $ :key entry
                      raw-edn->ir-value $ :val entry
              (:record _ entries)
                let
                    init $ assert-type ({}) (Map IrValue IrValue)
                  foldl entries init $ fn (acc entry)
                    assoc acc
                      raw-edn->ir-value $ :key entry
                      raw-edn->ir-value $ :val entry
              (:tuple items) (map items raw-edn->ir-value)
              (:enum enum-name tag-name items)
                if (= enum-name |Option)
                  cond
                      and (= tag-name |none)
                        = (.len items) 0
                      , None
                    (and (= tag-name |some) (= (.len items) 1))
                      Some $ raw-edn->ir-value $ .unwrap (.get items 0)
                    true $ map items raw-edn->ir-value
                  .prepend (map items raw-edn->ir-value) (to-tag tag-name)
              (:quote node)
                format-cirru ([] node) true
          :examples $ []
          :schema $ quote $ Fn RawEdn (-> IrValue)
        'raw-edn->state-value $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn raw-edn->state-value (value)
            match value
              (:nil) (Some None)
              (:bool b) (Some b)
              (:num n) (Some n)
              (:str s) (Some s)
              (:tag s)
                Some $ to-tag s
              (:sym s)
                Some $ turn-symbol s
              (:list items)
                let
                    init $ Some $ assert-type ([]) (List respo.schema/StateValue)
                  foldl items init $ fn (acc item)
                    match acc
                      (:none) None
                      (:some out)
                        match (raw-edn->state-value item)
                          (:some converted)
                            Some $ .append out converted
                          (:none) None
              (:set items)
                let
                    init $ Some $ assert-type (#{}) (Set respo.schema/StateValue)
                  foldl items init $ fn (acc item)
                    match acc
                      (:none) None
                      (:some out)
                        match (raw-edn->state-value item)
                          (:some converted)
                            Some $ include out converted
                          (:none) None
              (:map entries)
                let
                    init $ Some $ assert-type ({}) respo.schema/States
                  foldl entries init $ fn (acc entry)
                    match acc
                      (:none) None
                      (:some out)
                        match
                          raw-edn->state-value $ :key entry
                          (:none) None
                          (:some k)
                            match
                              raw-edn->state-value $ :val entry
                              (:none) None
                              (:some v)
                                Some $ assoc out k v
              (:enum enum-name tag-name items)
                if (= enum-name |Option)
                  cond
                      and (= tag-name |none)
                        = (.len items) 0
                      Some None
                    (and (= tag-name |some) (= (.len items) 1))
                      match
                        raw-edn->state-value $ .unwrap $ .get items 0
                        (:some inner)
                          Some $ Some inner
                        (:none) None
                    true None
                  , None
              _ None
          :examples $ []
          :schema $ quote $ Fn RawEdn
            -> $ Option respo.schema/StateValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.types
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                let
                    next-tree $ update-state-tree (:states store) cursor data
                  assoc store :states $ match next-tree
                    (Map checked) checked
                    _ $ raise "|Expected map state tree"
              (:ir-data data)
                -> store
                  assoc :ir $ Some data
                  assoc :bookmarks $ []
                  assoc :pointer 0
              (:preview data)
                assoc store :preview $ Some data
              (:close-preview) (assoc store :preview None)
              (:hydrate-storage data) data
              (:new-bookmark bookmark)
                -> store
                  assoc :bookmarks $ prepend (:bookmarks store) bookmark
                  assoc :pointer 0
              (:point-to index) (assoc store :pointer index)
              (:remove-bookmark index)
                let
                    bookmarks $ dissoc (:bookmarks store) index
                    pointer $ if
                      < index $ :pointer store
                      dec $ :pointer store
                      :pointer store
                    max-index $ dec $ .len bookmarks
                    next-pointer $ cond
                        empty? bookmarks
                        , 0
                      (< pointer 0) 0
                      (> pointer max-index) max-index
                      true pointer
                  -> store (assoc :bookmarks bookmarks) (assoc :pointer next-pointer)
              _ store
          :examples $ []
          :schema $ quote $ Fn app.types/StoreData app.types/Op String Number (-> app.types/StoreData)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ respo.cursor :refer $ update-state-tree
