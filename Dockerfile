FROM eeacms/plone-backend:6.1.7-4
#ENV PROFILES="eea.insitu.policy:default"

COPY requirements.txt constraints.txt /app/
COPY ./etc/zodbpack.conf /app/etc/zodbpack.conf
# Disable Zope's built-in XML-RPC support (enable-xmlrpc, Zope >= 5.13): it is
# not used. Set at build time in every Zope configuration the entrypoint may
# pick, because etc/zope.conf.d is appended at runtime and the root
# filesystem is read-only in Kubernetes.
RUN ./bin/pip install -r requirements.txt -c constraints.txt ${PIP_PARAMS} \
 && sed -i '/^default-zpublisher-encoding /a enable-xmlrpc off' /app/etc/*.conf \
 && grep -L '^enable-xmlrpc off' $(grep -l '^default-zpublisher-encoding ' /app/etc/*.conf) | (! grep .) \
 && find /app -not -user plone -exec chown plone:plone {} \+

USER 500:500
