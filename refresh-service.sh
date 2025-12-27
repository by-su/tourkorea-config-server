# 서비스 URL 목록
SERVICES=(
  "http://localhost:8000/user-service/actuator/refresh"
  "http://localhost:8000/notification-service/actuator/refresh"
  "http://localhost:8000/article-service/actuator/refresh"
  "http://localhost:8000/actuator/refresh"
  "http://localhost:8761/actuator/refresh"
)

# 각 서비스에 /actuator/refresh 호출
for SERVICE in "${SERVICES[@]}"; do
  echo "Refreshing $SERVICE"
  curl -X POST $SERVICE
  echo
done

echo "All services refreshed."
