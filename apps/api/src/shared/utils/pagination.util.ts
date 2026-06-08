export function getPagination(page = 1, limit = 20) {
  const normalizedPage = Math.max(page, 1);
  const normalizedLimit = Math.min(Math.max(limit, 1), 100);

  return {
    skip: (normalizedPage - 1) * normalizedLimit,
    take: normalizedLimit
  };
}
