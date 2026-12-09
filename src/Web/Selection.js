export const getSelectionImpl = (window) => window.getSelection();

export const isCollapsedImpl = (selection) => selection.isCollapsed;

export const rangeCountImpl = (selection) => selection.rangeCount;

export const getRangeAtImpl = (selection, index) => selection.getRangeAt(index);

export const selectedTextImpl = (selection) => selection.toString();

export const selectAllChildrenImpl = (selection, node) => selection.selectAllChildren(node);
