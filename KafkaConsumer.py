from kafka import KafkaConsumer
import json

consumer = KafkaConsumer(
    'dbserver1.public.person', #### From This Table From PostGreSQL
    bootstrap_servers=['localhost:29092'], ### localhost
    auto_offset_reset='earliest',
    enable_auto_commit=True,
    group_id='person-consumer-group',
    value_deserializer=lambda x: json.loads(x.decode('utf-8'))
)

for message in consumer:
    msg = message.value

    # Debezium envelope check
    if isinstance(msg, dict) and 'payload' in msg:
        payload = msg['payload']

        operation = payload.get('op')
        after = payload.get('after')

        print("========== CDC EVENT ==========")
        print("Operation:", operation)
        print("Data:", after)

    else:
        print("RAW:", msg)
