// Exact host list and degree routes for this replay only.
export default {
  hosts: ['unsw.edu.au', 'www.unsw.edu.au', 'www.handbook.unsw.edu.au', 'handbook.unsw.edu.au'],
  routes: [/^\/study\/(?:undergraduate|postgraduate)\/[a-z0-9-]+\/?$/i,
           /^\/(?:undergraduate|postgraduate|research)\/programs\/(?:20\d\d|current)\/\d{4}\/?$/i],
  domestic: /[?&]studentType=(dom|domestic)(&|$)/i,
  rejectTitle: /\b(?:not found|search results|access denied|page unavailable|error 404)\b/i
};
