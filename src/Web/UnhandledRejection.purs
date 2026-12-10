-- | A promise rejected with nothing to handle it, as the window hears of it. Calling
-- | `preventDefault` on the event keeps it from being reported as an error.
-- | https://developer.mozilla.org/en-US/docs/Web/API/Window/unhandledrejection_event
module Web.UnhandledRejection
  ( unhandledRejection
  , rejectedWith
  ) where

import Prelude

import Data.Maybe (Maybe)
import Data.Nullable (Nullable, toMaybe)
import Effect (Effect)
import Effect.Exception (Error)
import Effect.Uncurried (EffectFn1, runEffectFn1)
import Web.Event.Event (Event, EventType(..))

-- | The event the window gets for a promise rejected with nothing to handle it.
unhandledRejection :: EventType
unhandledRejection = EventType "unhandledrejection"

-- | The error the promise was rejected with (a `DOMException` is one too); nothing when it was
-- | rejected with something else, or the event is another.
rejectedWith :: Event -> Effect (Maybe Error)
rejectedWith event = runEffectFn1 rejectedWithImpl event <#> toMaybe

foreign import rejectedWithImpl :: EffectFn1 Event (Nullable Error)
