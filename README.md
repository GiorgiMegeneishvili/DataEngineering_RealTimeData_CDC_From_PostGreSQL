# DataEngineering_RealTimeData_CDC_From_PostGreSQL

![Pipeline](CDC1Diagram.png)



first we need to install Docker Desktop
seoncd we need to crearte (docker-compose.yaml and debezium.json) files
and after this connect to you loaclhost and create table 
and install kakfka and write kafka (KafkaConsumer.py)code

to run this all insert in one file and runn in Powershal 
1) docker compose up -d

2) curl.exe -X POST http://localhost:8083/connectors `
-H "Content-Type: application/json" `
--data-binary "@debezium.json"

3) curl.exe http://localhost:8083/connectors/pg-connector/status



after all off this insert data and  python will get data from PostgreSQL
