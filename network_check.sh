#!/bin/bash

# 检查参数
if [ "$#" -ne 1 ]; then
    echo "使用方法: $0 <ping|curl|telnet>"
    exit 1
fi

METHOD=$1

# 检查配置文件是否存在
CONFIG_FILE="ipconf"
if [ ! -f "$CONFIG_FILE" ]; then
    echo "配置文件 $CONFIG_FILE 不存在"
    exit 1
fi

# 读取配置文件并检测
while IFS= read -r line; do
    # 跳过空行和注释
    [[ "$line" =~ ^#.*$ || -z "$line" ]] && continue

    # 检测是否是带协议的URL
    if [[ "$line" =~ ^http ]]; then
        url="$line"
        host=$(echo "$line" | awk -F[/:] '{print $4}')
        port=$(echo "$line" | awk -F[/:] '{print $5}')
    else
        # 提取IP/域名和端口
        IFS=':' read -r host port <<< "$line"
    fi

    echo "检测 $host"

    if [ "$METHOD" == "ping" ]; then
        # 使用 ping 检测
        if ping -c 1 -W 1 "$host" &> /dev/null; then
            echo "Ping: $host 可达"
        else
            echo "Ping: $host 不可达"
        fi
    elif [ "$METHOD" == "curl" ]; then
        # 使用 curl 检测
        if curl -s --head "$url" --max-time 5 &> /dev/null; then
            echo "Curl: $url 可访问"
        else
            echo "Curl: $url 不可访问"
        fi
    elif [ "$METHOD" == "telnet" ]; then
        # 使用 nc 检测
        if [ -n "$port" ]; then
            echo "检测 $host:$port"
            if nc -z "$host" "$port" &> /dev/null; then
                echo "Telnet: $host:$port 连接成功"
            else
                echo "Telnet: $host:$port 连接失败"
            fi
        else
            echo "Telnet: $host 未指定端口"
        fi
    else
        echo "未知方法: $METHOD"
        exit 1
    fi

    echo "-------------------------"

done < "$CONFIG_FILE"

