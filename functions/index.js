const {onRequest} = require("firebase-functions/v2/https");
const admin = require("firebase-admin");

admin.initializeApp();

exports.sendPush = onRequest(async (req, res) => {
  try {
    const {token, title, body, clickAction} = req.body;

    const message = {
      token,
      notification: {
        title,
        body,
      },
      data: {
        clickAction: clickAction || "/home", // ✅ camelCase
      },
    };

    const response = await admin.messaging().send(message);
    res.json({success: true, response});
  } catch (error) {
    console.error("❌ Error sending notification:", error);
    res.status(500).json({success: false, error: error.message});
  }
});
