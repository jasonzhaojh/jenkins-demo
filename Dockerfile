FROM docker.m.daocloud.io/library/alpine:3.20

LABEL maintainer="zhao"
LABEL purpose="jenkins-learn-demo"

RUN echo "构建这个镜像时执行的命令"

CMD echo "Hello from my Docker image! 构建时间: $(date)"
