FROM jasonrivers/nagios:latest

# Copy custom PrepHub monitoring configuration into objects folder
COPY conf.d/prephub.cfg /opt/nagios/etc/objects/prephub.cfg

# Ensure clean Unix line endings, correct permissions, and register in nagios.cfg
RUN sed -i 's/\r$//' /opt/nagios/etc/objects/prephub.cfg && \
    chmod 644 /opt/nagios/etc/objects/prephub.cfg && \
    echo "cfg_file=/opt/nagios/etc/objects/prephub.cfg" >> /opt/nagios/etc/nagios.cfg

EXPOSE 80
