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
  ) where

import Effect (Effect)
import Effect.Uncurried (EffectFn1, runEffectFn1)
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
