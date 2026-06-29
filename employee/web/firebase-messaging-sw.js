importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

// Employee app – Firebase project: easy-book-850e6
firebase.initializeApp({
  apiKey: "AIzaSyAGniMtVesRSpACHsZyXJUTewT-SawuQjk",
  appId: "1:424082800565:web:fd0bdc994f8533b5b863fc",
  messagingSenderId: "424082800565",
  projectId: "easy-book-850e6",
  authDomain: "easy-book-850e6.firebaseapp.com",
  storageBucket: "easy-book-850e6.appspot.com",
  measurementId: "G-1X505P2RWY",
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
