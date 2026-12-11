-- | A stretch of the document between two boundary points: the Range API.
-- | https://developer.mozilla.org/en-US/docs/Web/API/Range
module Web.Range
  ( Range
  , startContainer
  , startOffset
  , endContainer
  , endOffset
  , getBoundingClientRect
  , getClientRects
  , newRange
  , setStart
  , setEnd
  ) where

import Prelude (Unit)

import Effect (Effect)
import Effect.Uncurried (EffectFn1, EffectFn3, runEffectFn1, runEffectFn3)
import Web.DOM (Node)
import Web.DOM.Element (DOMRect)

foreign import data Range :: Type

-- | The node the range starts in.
startContainer :: Range -> Effect Node
startContainer = runEffectFn1 startContainerImpl

foreign import startContainerImpl :: EffectFn1 Range Node

-- | Where in its start node the range starts: a UTF-16 index into a text node, a child index otherwise.
startOffset :: Range -> Effect Int
startOffset = runEffectFn1 startOffsetImpl

foreign import startOffsetImpl :: EffectFn1 Range Int

endContainer :: Range -> Effect Node
endContainer = runEffectFn1 endContainerImpl

foreign import endContainerImpl :: EffectFn1 Range Node

endOffset :: Range -> Effect Int
endOffset = runEffectFn1 endOffsetImpl

foreign import endOffsetImpl :: EffectFn1 Range Int

-- | The box the range covers in the viewport.
getBoundingClientRect :: Range -> Effect DOMRect
getBoundingClientRect = runEffectFn1 getBoundingClientRectImpl

foreign import getBoundingClientRectImpl :: EffectFn1 Range DOMRect

-- | The boxes the range covers in the viewport, one per line it runs over.
getClientRects :: Range -> Effect (Array DOMRect)
getClientRects = runEffectFn1 getClientRectsImpl

foreign import getClientRectsImpl :: EffectFn1 Range (Array DOMRect)

-- | A new range, collapsed at the start of the document.
newRange :: Effect Range
newRange = newRangeImpl

foreign import newRangeImpl :: Effect Range

-- | Starts the range in `node`, `offset` into it: UTF-16 units into a text node, children otherwise.
setStart :: Node -> Int -> Range -> Effect Unit
setStart node offset range = runEffectFn3 setStartImpl range node offset

foreign import setStartImpl :: EffectFn3 Range Node Int Unit

-- | Ends the range in `node`, `offset` into it: UTF-16 units into a text node, children otherwise.
setEnd :: Node -> Int -> Range -> Effect Unit
setEnd node offset range = runEffectFn3 setEndImpl range node offset

foreign import setEndImpl :: EffectFn3 Range Node Int Unit
