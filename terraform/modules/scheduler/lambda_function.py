import os
import json
import boto3
from datetime import datetime, timezone

s3 = boto3.client("s3")

def lambda_handler(event, context):
    bucket_name = os.environ["BUCKET_NAME"]

    now = datetime.now(timezone.utc)
    timestamp = now.strftime("%Y-%m-%d_%H-%M-%S")
    file_name = f"{timestamp}.txt"

    content = {
        "message": "Daily scheduler execution successful",
        "executed_at_utc": now.isoformat(),
        "file_name": file_name
    }

    s3.put_object(
        Bucket=bucket_name,
        Key=file_name,
        Body=json.dumps(content, indent=2),
        ContentType="application/json"
    )

    return {
        "statusCode": 200,
        "body": json.dumps({
            "message": "File created successfully in S3",
            "bucket": bucket_name,
            "file_name": file_name,
            "executed_at_utc": now.isoformat()
        })
    }