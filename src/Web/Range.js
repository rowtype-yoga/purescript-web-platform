export const startContainerImpl = (range) => range.startContainer;

export const startOffsetImpl = (range) => range.startOffset;

export const endContainerImpl = (range) => range.endContainer;

export const endOffsetImpl = (range) => range.endOffset;

export const getBoundingClientRectImpl = (range) => range.getBoundingClientRect();

export const getClientRectsImpl = (range) => Array.from(range.getClientRects());

export const newRangeImpl = () => new Range();

export const setStartImpl = (range, node, offset) => range.setStart(node, offset);

export const setEndImpl = (range, node, offset) => range.setEnd(node, offset);
