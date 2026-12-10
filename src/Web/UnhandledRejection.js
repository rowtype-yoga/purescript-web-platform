export const rejectedWithImpl = (event) => (event.reason instanceof Error ? event.reason : null);
