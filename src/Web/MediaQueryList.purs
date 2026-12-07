-- | Whether the page matches a media query, like `(prefers-color-scheme: dark)`.
-- | https://developer.mozilla.org/en-US/docs/Web/API/Window/matchMedia
module Web.MediaQueryList
  ( MediaQueryList
  , MediaQuery(..)
  , matchMedia
  , matches
  ) where

import Prelude

import Data.Newtype (class Newtype)
import Effect (Effect)
import Effect.Uncurried (EffectFn1, EffectFn2, runEffectFn1, runEffectFn2)
import Web.HTML (Window)

foreign import data MediaQueryList :: Type

newtype MediaQuery = MediaQuery String

derive instance Newtype MediaQuery _
derive newtype instance Eq MediaQuery
derive newtype instance Show MediaQuery

matchMedia :: MediaQuery -> Window -> Effect MediaQueryList
matchMedia = runEffectFn2 matchMediaImpl

foreign import matchMediaImpl :: EffectFn2 MediaQuery Window MediaQueryList

-- | Whether the page matches the query now.
matches :: MediaQueryList -> Effect Boolean
matches = runEffectFn1 matchesImpl

foreign import matchesImpl :: EffectFn1 MediaQueryList Boolean
