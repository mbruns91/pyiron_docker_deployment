ARG BASE_IMAGE=quay.io/jupyter/minimal-notebook

# Optional build metadata for OCI labels (pass via --build-arg)
ARG BUILD_DATE
ARG VCS_REF
ARG IMAGE_SOURCE
ARG IMAGE_TITLE="pyiron_workflow"
ARG IMAGE_DESCRIPTION="Jupyter minimal-notebook image, populated with the pyiron_workflow workflow management system, dependencies and related packages"

FROM ${BASE_IMAGE}

LABEL org.opencontainers.image.authors="m.bruns@mpi-susmat.de" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.revision="${VCS_REF}" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.title="${IMAGE_TITLE}" \
      org.opencontainers.image.description="${IMAGE_DESCRIPTION}"


# build condaenv
USER root

WORKDIR /tmp/build
COPY --chown=${NB_UID}:${NB_GID} environment.yml /tmp/build/environment.yml

RUN mamba clean --all -f -y
RUN mamba env update -n base -f /tmp/build/environment.yml
RUN mamba clean --all -f -y
RUN rm -rf /tmp/build

# copy runtime 

# Fix permissions on /etc/jupyter as root
#USER root
#ENV NOTEBOOK_DIR=${HOME}/notebooks
#RUN chmod +x ${HOME}/include_notebooks.sh && \
#    /bin/bash include_notebooks.sh &&\
#    fix-permissions /etc/jupyter/ &&\
#    fix-permissions ${HOME} && \
#    fix-permissions $CONDA_DIR

USER $DOCKER_UID

WORKDIR $HOME
