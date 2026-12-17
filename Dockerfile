FROM eeacms/plone-backend:6.1.7-3
#ENV PROFILES="eea.insitu.policy:default"

COPY requirements.txt constraints.txt /app/
COPY ./etc/zodbpack.conf /app/etc/zodbpack.conf
RUN ./bin/pip install -r requirements.txt -c constraints.txt ${PIP_PARAMS} \
 && find /app -not -user plone -exec chown plone:plone {} \+

USER 500:500
