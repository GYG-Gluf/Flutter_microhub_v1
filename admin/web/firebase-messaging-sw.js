importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

// Admin app – Firebase project: easy-book-710ee
firebase.initializeApp({
  apiKey: "AIzaSyCHjznqhlyVsh8V6D2J43CMMrWU7QeUaBM",
  appId: "1:591946211018:web:457e26c1137938bfa51e33",
  messagingSenderId: "591946211018",
  projectId: "easy-book-710ee",
  authDomain: "easy-book-710ee.firebaseapp.com",
  storageBucket: "easy-book-710ee.firebasestorage.app",
  measurementId: "G-HKPCS6QW8Y",
});

const messaging = firebase.messaging();

// Arabic notification content map for data-only messages
const arabicTitles = {
  new_booking:       "حجز جديد",
  booking_completed: "تم تنفيذ الحجز",
  completed:         "تم تنفيذ الحجز",
  booking_canceled:  "تم إلغاء الحجز",
  canceled:          "تم إلغاء الحجز",
  client_arrived:    "العميلة وصلت",
  working:           "العميلة عند الأرتيست",
};

messaging.onBackgroundMessage(function (payload) {
  const type  = payload.data && payload.data.type;
  const title = (payload.notification && payload.notification.title)
              || arabicTitles[type]
              || "إشعار جديد";
  const body  = (payload.notification && payload.notification.body)
              || (payload.data && payload.data.body)
              || "";

  return self.registration.showNotification(title, {
    body:  body,
    icon:  "/icons/Icon-192.png",
    badge: "/icons/Icon-192.png",
    dir:   "rtl",
    lang:  "ar",
    data:  payload.data || {},
  });
});
