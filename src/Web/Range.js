export const startContainerImpl = (range) => range.startContainer;

export const startOffsetImpl = (range) => range.startOffset;

export const endContainerImpl = (range) => range.endContainer;

export const endOffsetImpl = (range) => range.endOffset;

export const getBoundingClientRectImpl = (range) => range.getBoundingClientRect();

export const getClientRectsImpl = (range) => Array.from(range.getClientRects());
