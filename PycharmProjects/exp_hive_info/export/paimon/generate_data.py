import requests

gateway_url = "http://10.1.49.180:8083"

# 1. 创建 session
resp = requests.post(f"{gateway_url}/sessions", json={
    "session_name": "paimon_session",
    "execution_type": "streaming",
    "planner": "blink",
    "configuration": {
        "pipeline.jars": "file:///home/paimon/flink-1.17.2_paimon/lib/paimon-flink-1.17-0.8.1.jar"
    }
})

print("Status:", resp.status_code)
print("Response:", resp.text)

if resp.status_code == 200:
    session_id = resp.json()["session_id"]
    print("✅ Session 创建成功:", session_id)
else:
    print("❌ 创建失败，请检查 JAR 路径和 JSON 格式")
