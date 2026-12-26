```{=html}
<ul class="list post-list">
<% if (items.length === 0) { %>
  <li class="post empty">아직 게시한 글이 없습니다.</li>
<% } %>
<% for (const item of items) { %>
  <li class="post" <%= metadataAttrs(item) %>>
    <a class="post-title" href="<%- item.path %>"><%= item.title %></a>
    <span class="post-meta"><%= item.venue ? item.venue : "" %></span>
    <% if (item.subtitle || item.description) { %>
    <p class="post-desc"><%= item.subtitle ? item.subtitle : item.description %></p>
    <% } %>
    <% if (item.categories && item.categories.length) { %>
    <p class="post-tags"><% for (const c of item.categories) { %><span><%= c %></span><% } %></p>
    <% } %>
  </li>
<% } %>
</ul>
```
