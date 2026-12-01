from firebase_admin import messaging
import logging

logger = logging.getLogger(__name__)

class FirebaseMessagingService:
    @staticmethod
    def send_notification(token: str, title: str, body: str, data: dict = None):
        """Sends a push notification to a specific device token."""
        try:
            message = messaging.Message(
                notification=messaging.Notification(
                    title=title,
                    body=body,
                ),
                data=data or {},
                token=token,
            )
            response = messaging.send(message)
            logger.info(f"Successfully sent message: {response}")
            return response
        except Exception as e:
            logger.error(f"Error sending Firebase message: {e}")
            return None

    @staticmethod
    def send_to_topic(topic: str, title: str, body: str, data: dict = None):
        """Sends a notification to a specific topic."""
        try:
            message = messaging.Message(
                notification=messaging.Notification(
                    title=title,
                    body=body,
                ),
                data=data or {},
                topic=topic,
            )
            response = messaging.send(message)
            logger.info(f"Successfully sent message to topic {topic}: {response}")
            return response
        except Exception as e:
            logger.error(f"Error sending topic message: {e}")
            return None
