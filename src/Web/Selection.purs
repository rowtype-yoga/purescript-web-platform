-- | What the reader has selected on the page: the Selection API.
-- | https://developer.mozilla.org/en-US/docs/Web/API/Selection
module Web.Selection
  ( Selection
  , getSelection
  , isCollapsed
  , rangeCount
  , rangeAt
  , selectedText
  , selectAllChildren
  ) where

import Prelude

import Data.Maybe (Maybe(..))
import Data.Nullable (Nullable, toMaybe)
import Effect (Effect)
import Effect.Uncurried (EffectFn1, EffectFn2, runEffectFn1, runEffectFn2)
import Web.HTML (Window)
import Web.DOM (Node)
import Web.Range (Range)

foreign import data Selection :: Type

-- | The window's selection; nothing in a frame that isn't shown.
getSelection :: Window -> Effect (Maybe Selection)
getSelection window = runEffectFn1 getSelectionImpl window <#> toMaybe

foreign import getSelectionImpl :: EffectFn1 Window (Nullable Selection)

-- | Whether the selection starts where it ends, selecting nothing.
isCollapsed :: Selection -> Effect Boolean
isCollapsed = runEffectFn1 isCollapsedImpl

foreign import isCollapsedImpl :: EffectFn1 Selection Boolean

rangeCount :: Selection -> Effect Int
rangeCount = runEffectFn1 rangeCountImpl

foreign import rangeCountImpl :: EffectFn1 Selection Int

-- | One of the selection's ranges, counted from 0; browsers other than Firefox have at most one.
rangeAt :: Int -> Selection -> Effect (Maybe Range)
rangeAt index selection = do
  count <- rangeCount selection
  if index >= 0 && index < count then Just <$> runEffectFn2 getRangeAtImpl selection index else pure Nothing

foreign import getRangeAtImpl :: EffectFn2 Selection Int Range

-- | The selected text, as the reader sees it.
selectedText :: Selection -> Effect String
selectedText = runEffectFn1 selectedTextImpl

foreign import selectedTextImpl :: EffectFn1 Selection String

-- | Selects everything inside the node, in place of what was selected.
selectAllChildren :: Node -> Selection -> Effect Unit
selectAllChildren node selection = runEffectFn2 selectAllChildrenImpl selection node

foreign import selectAllChildrenImpl :: EffectFn2 Selection Node Unit
