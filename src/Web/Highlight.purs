-- | Named highlights over ranges of the document, styled with `::highlight(name)`: the CSS Custom
-- | Highlight API. Highlights only paint; the text they cover is laid out and shaped as it is.
-- | https://developer.mozilla.org/en-US/docs/Web/API/CSS_Custom_Highlight_API
module Web.Highlight
  ( highlightsSupported
  , setHighlight
  , deleteHighlight
  ) where

import Prelude

import Effect (Effect)
import Effect.Uncurried (EffectFn1, EffectFn2, runEffectFn1, runEffectFn2)
import Web.Range (Range)

-- | Whether the browser has the API (`CSS.highlights`).
foreign import highlightsSupported :: Effect Boolean

-- | The highlight `name` covers exactly these ranges now.
setHighlight :: String -> Array Range -> Effect Unit
setHighlight = runEffectFn2 setHighlightImpl

foreign import setHighlightImpl :: EffectFn2 String (Array Range) Unit

-- | The highlight `name` is gone.
deleteHighlight :: String -> Effect Unit
deleteHighlight = runEffectFn1 deleteHighlightImpl

foreign import deleteHighlightImpl :: EffectFn1 String Unit
