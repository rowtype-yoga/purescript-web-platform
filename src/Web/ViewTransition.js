export const viewTransitionOfImpl = (event) => event.viewTransition ?? null;

export const readyImpl = (transition) => transition.ready;

export const finishedImpl = (transition) => transition.finished;

export const updateCallbackDoneImpl = (transition) => transition.updateCallbackDone;

export const skipTransitionImpl = (transition) => transition.skipTransition();
