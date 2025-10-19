FROM ubuntu:22.04
USER root
RUN apt-get update && apt-get install -y curl python3 python3-pip nano
RUN pip install jupyter notebook
USER 1000  # Switch to non-root for Jupyter
EXPOSE 8888
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
