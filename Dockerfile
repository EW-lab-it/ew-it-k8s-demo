FROM nginx:alpine
ENV REPO_URL=https://raw.githubusercontent.com/kubernetes/website/main/index.html
ADD https://$REPO_URL /usr/share/nginx/html/index.html
RUN echo '<html><body>Health OK</body></html>' > /usr/share/nginx/html/healthz.html
HEALTHCHECK --interval=10s --timeout=3s CMD wget --no-verbose --tries=1 --spider http://localhost/healthz.html || exit 1
EXPOSE 80
