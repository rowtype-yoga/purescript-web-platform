-- | The browser's animation from one look of the page to the next: within the page, or from one
-- | page to the next (`@view-transition { navigation: auto; }`).
-- | https://developer.mozilla.org/en-US/docs/Web/API/ViewTransition
module Web.ViewTransition
  ( ViewTransition
  , pageReveal
  , pageSwap
  , viewTransitionOf
  , ready
  , finished
  , updateCallbackDone
  , skipTransition
  ) where

import Prelude

import Data.Maybe (Maybe)
import Data.Nullable (Nullable, toMaybe)
import Effect (Effect)
import Effect.Uncurried (EffectFn1, runEffectFn1)
import Promise (Promise)
import Web.Event.Event (Event, EventType(..))

foreign import data ViewTransition :: Type

-- | The event a page gets when it is first shown, with the transition from the page before, if any.
-- | https://developer.mozilla.org/en-US/docs/Web/API/Window/pagereveal_event
pageReveal :: EventType
pageReveal = EventType "pagereveal"

-- | The event a page gets as the next page takes its place, with the transition to it, if any.
-- | https://developer.mozilla.org/en-US/docs/Web/API/Window/pageswap_event
pageSwap :: EventType
pageSwap = EventType "pageswap"

-- | The transition a `pagereveal` or `pageswap` event comes with; nothing without one.
viewTransitionOf :: Event -> Effect (Maybe ViewTransition)
viewTransitionOf event = runEffectFn1 viewTransitionOfImpl event <#> toMaybe

foreign import viewTransitionOfImpl :: EffectFn1 Event (Nullable ViewTransition)

-- | Settles once the animation is about to start; rejects when the transition is skipped.
ready :: ViewTransition -> Effect (Promise Unit)
ready = runEffectFn1 readyImpl

foreign import readyImpl :: EffectFn1 ViewTransition (Promise Unit)

-- | Settles once the animation is over and the new look is shown.
finished :: ViewTransition -> Effect (Promise Unit)
finished = runEffectFn1 finishedImpl

foreign import finishedImpl :: EffectFn1 ViewTransition (Promise Unit)

-- | Settles once the page has changed to its new look.
updateCallbackDone :: ViewTransition -> Effect (Promise Unit)
updateCallbackDone = runEffectFn1 updateCallbackDoneImpl

foreign import updateCallbackDoneImpl :: EffectFn1 ViewTransition (Promise Unit)

-- | Shows the new look at once, without the animation.
skipTransition :: ViewTransition -> Effect Unit
skipTransition = runEffectFn1 skipTransitionImpl

foreign import skipTransitionImpl :: EffectFn1 ViewTransition Unit
