from kafka import KafkaConsumer
import json

consumer = KafkaConsumer(
    'dbserver1.public.person',
    bootstrap_servers=['localhost:29092'],
    auto_offset_reset='earliest',
    enable_auto_commit=True,
    group_id='person-consumer-group',
    value_deserializer=lambda x: json.loads(x.decode('utf-8')) if x else None
)

for message in consumer:
    msg = message.value

    # ✅ HANDLE TOMBSTONE
    if msg is None:
        print("\n⚫ TOMBSTONE EVENT (hard delete for compaction)")
        continue

    if isinstance(msg, dict) and 'payload' in msg:
        payload = msg['payload']

        op = payload.get('op')
        before = payload.get('before')
        after = payload.get('after')

        print("\n========== CDC EVENT ==========")

        if op == 'c':
            print("🟢 INSERT")
            print("New Data:", after)

        elif op == 'u':
            print("🟡 UPDATE")
            print("Before:", before)
            print("After:", after)

        elif op == 'd':
            print("🔴 DELETE")
            print("Deleted Data:", before)

        elif op == 'r':
            print("🔵 SNAPSHOT")
            print("Data:", after)

        else:
            print("UNKNOWN OP:", op)

    else:
        print("RAW:", msg)
