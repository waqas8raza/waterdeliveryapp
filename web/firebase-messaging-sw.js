// // Import the Firebase scripts
// importScripts("https://www.gstatic.com/firebasejs/9.23.0/firebase-app-compat.js");
// importScripts("https://www.gstatic.com/firebasejs/9.23.0/firebase-messaging-compat.js");

// // Your Firebase config (same as in your Flutter app)
// firebase.initializeApp({

//     apiKey: 'AIzaSyBom7AcwELDUyNZXKJVCPC-9Co1sKEEk6Q',
//     appId: '1:873857053510:web:e79904eeaf5e5550da2b47',
//     messagingSenderId: '873857053510',
//     projectId: 'waterdelivery-cac14',
//     authDomain: 'waterdelivery-cac14.firebaseapp.com',
//     storageBucket: 'waterdelivery-cac14.firebasestorage.app',
//     measurementId: 'G-7L447QKG9Q',
// });

// // Initialize messaging
// const messaging = firebase.messaging();

// // Handle background messages
// messaging.onBackgroundMessage((payload) => {
//     console.log('[firebase-messaging-sw.js] Received background message ', payload);

//     const notificationTitle = payload.notification.title;
//     const notificationOptions = {
//         body: payload.notification.body,
//         icon: "assets/appLogoRb.png", // Make sure you have an icon in your web folder
//     };

//     self.registration.showNotification(notificationTitle, notificationOptions);
// });
