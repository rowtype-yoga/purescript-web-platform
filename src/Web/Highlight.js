export const highlightsSupported = () => typeof CSS !== "undefined" && typeof CSS.highlights !== "undefined" && typeof Highlight === "function";

export const setHighlightImpl = (name, ranges) => CSS.highlights.set(name, new Highlight(...ranges));

export const deleteHighlightImpl = (name) => CSS.highlights.delete(name);
