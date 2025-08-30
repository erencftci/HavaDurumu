const axios = require('axios');
const admin = require('firebase-admin');
const bodyParser = require('body-parser');
const mongoose = require('mongoose');
const express = require('express');
const cron = require('node-cron');
const moment = require('moment'); // Use moment.js to format time


// Load Firebase Admin SDK
const serviceAccount = require('./service-account-key.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

//Bura mongo kısmı
const MONGODB_URI = 'Your MongoDB URI';
mongoose.connect(MONGODB_URI, { useNewUrlParser: true, useUnifiedTopology: true });

mongoose.connection.on('connected', () => {
  console.log('Connected to MongoDB');
});

mongoose.connection.on('error', (err) => {
  console.log('Error connecting to MongoDB:', err);
});

// Define a schema and model for storing user data
const userSchema = new mongoose.Schema({
  location: String,
  token: String,
  notificationTime: String, // Format: "HH:mm"
  date: { type: Date, default: Date.now }
});

const User = mongoose.model('User', userSchema);

// Define a schema and model for storing notification data
const notificationSchema = new mongoose.Schema({
  city: String,
  token: String,
  weatherData: Object,
  date: { type: Date, default: Date.now }
});

const Notification = mongoose.model('Notification', notificationSchema);

const app = express();
const PORT = process.env.PORT || 3000;
const WEATHER_API_URL = 'Your Weather API URL';
const RAPIDAPI_KEY = 'Your RapidAPI Key';
const RAPIDAPI_HOST = 'Your RapidAPI Host';

app.use(bodyParser.json());

app.post('/send-notification', async (req, res) => {
  const { city, token } = req.body;

  if (!city || !token) {
    return res.status(400).send({ 'msg': 'City and token are required' });
  }

  try {
    // Fetch weather data using Axios
    const forecastResponse = await axios.get(WEATHER_API_URL, {
      params: {
        q: city,
        days: '3',
        lang: 'TR'
      },
      headers: {
        'X-RapidAPI-Key': RAPIDAPI_KEY,
        'X-RapidAPI-Host': RAPIDAPI_HOST
      }
    });

    const weatherData = forecastResponse.data;
    let advise = "";
    if (weatherData.current.condition.text === "Açık") {
      advise = "Güneş kremini ve gözlüğünü unutma!";
    }
    if (weatherData.current.condition.text === "Sisli") {
      advise = "Otoyollardan uzak dur!";
    }
    if (weatherData.current.condition.text === "Karlı") {
      advise = "Buzlanmaya dikkat et,mont ve eldivenlerini unutma!";
    }
    if (weatherData.current.condition.text === "Fırtına") {
      advise = "Çatılardan ve ağaçlardan uzak dur!";
    }
    if (weatherData.current.condition.text === "Kum_fırtınası") {
      advise = "Gözlerini ve yüzünü örtmeyi unutma!";
    }
    if (weatherData.current.condition.text === "Yağmurlu") {
      advise = "Şemsiye ve Mont giyebilirsin!";
    }
    const message = {
      notification: {
        title: `Hava durumu güncellemesi. ${city}`,
        body: `Hava Durumu: ${weatherData.current.temp_c}°C, ${weatherData.current.condition.text} ${advise}`
      },
      token: token
    };

    // Send notification using Firebase
    const response = await admin.messaging().send(message);
    console.log('Successfully sent message:', response);

    // Save the notification to MongoDB
    const newNotification = new Notification({
      city: city,
      token: token,
      weatherData: weatherData,
    });
    await newNotification.save();

    res.status(200).send({ 'message': 'Notification sent successfully' });
  } catch (error) {
    console.error('Error sending message:', error);
    res.status(500).send({ 'message': 'Error sending notification' });
  }
});

// Endpoint to save user token and location
app.post('/setUserCurrentLocation', async (req, res) => {
  const { location, token } = req.body;

  if (!location || !token) {
    return res.status(400).send({ 'msg': 'Location and token are required' });
  }

  try {
    // Check if the token already exists
    const existingUser = await User.findOne({ token: token });
    if (existingUser) {
      return res.status(400).send({ 'msg': 'Token already exists' });
    }

    // Save new user
    const newUser = new User({
      location: location,
      token: token,
    });

    await newUser.save();
    res.status(200).send({ 'message': 'User location and token saved successfully' });
  } catch (error) {
    console.error('Error saving user data:', error);
    res.status(500).send({ 'message': 'Error saving user data' });
  }
});

// Endpoint to set notification time
app.post('/setNotificationTime', async (req, res) => {
  const { token, notificationTime } = req.body;

  if (!token || !notificationTime) {
    return res.status(400).send({ 'msg': 'Token and notificationTime are required' });
  }

  try {
    // Find the user by token
    const user = await User.findOne({ token: token });
    if (!user) {
      return res.status(404).send({ 'msg': 'User not found' });
    }

    // Update the notification time
    user.notificationTime = notificationTime;
    await user.save();

    res.status(200).send({ 'message': 'Notification time updated successfully' });
  } catch (error) {
    console.error('Error updating notification time:', error);
    res.status(500).send({ 'message': 'Error updating notification time' });
  }
});

// Schedule a task to check for notifications every minute
cron.schedule('* * * * *', async () => {
  console.log('Checking for notifications to send');

  const currentTime = moment().format('HH:mm');

  try {
    const users = await User.find({ notificationTime: currentTime });
    users.forEach(async (user) => {
      // Fetch weather data using Axios
      const forecastResponse = await axios.get(WEATHER_API_URL, {
        params: {
          q: user.location,
          days: '3',
          lang: 'TR'
        },
        headers: {
          'X-RapidAPI-Key': RAPIDAPI_KEY,
          'X-RapidAPI-Host': RAPIDAPI_HOST
        }
      });

      const weatherData = forecastResponse.data;
      let advise = "";
      if (weatherData.current.condition.text === "Açık") {
        advise = "Güneş kremini ve gözlüğünü unutma!";
      }
      if (weatherData.current.condition.text === "Sisli") {
        advise = "Otoyollardan uzak dur!";
      }
      if (weatherData.current.condition.text === "Karlı") {
        advise = "Buzlanmaya dikkat et,mont ve eldivenlerini unutma!";
      }
      if (weatherData.current.condition.text === "Fırtına") {
        advise = "Çatılardan ve ağaçlardan uzak dur!";
      }
      if (weatherData.current.condition.text === "Kum_fırtınası") {
        advise = "Gözlerini ve yüzünü örtmeyi unutma!";
      }
      if (weatherData.current.condition.text === "Yağmurlu") {
        advise = "Şemsiye ve Mont giyebilirsin!";
      }
      const message = {
        notification: {
          title: `Güneş kremini ve gözlüğünü unutma! ${user.location}`,
          body: `Hava Durumu: ${weatherData.current.temp_c}°C, ${weatherData.current.condition.text} ${advise}`
        },
        token: user.token
      };

      // Send notification using Firebase
      await admin.messaging().send(message);
      console.log(`Successfully sent message to ${user.token}`);
    });
  } catch (error) {
    console.error('Error sending scheduled notifications:', error);
  }
});

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
