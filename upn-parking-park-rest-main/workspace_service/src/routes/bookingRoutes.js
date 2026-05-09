
const express = require('express');
const router = express.Router();
const bookingController = require('../controllers/bookingController');
const { GET_BOOKINGS_ENABLED, GET_DATA_USER, VALIDATE_USER_CREDENTIAL,RECORD_BOOING,USED_PARKING_BY_USER,GET_HISTORY_BOOOKINGS, VALIDATE_USED_PARKING_LOT,GET_FLOOR_PARKING_LOT, GET_LAST_BOOKINGS_FOR_USER, GET_BOOKINGS_SECURITY_ENABLED, VALIDATE_USED_BOOKING } = require('../utils/const');

router.get(GET_BOOKINGS_ENABLED, bookingController.getParkingEnabledByFloor);
router.get(GET_DATA_USER, bookingController.getDataForUser);
router.get(VALIDATE_USER_CREDENTIAL, bookingController.validateUserCredential); 
router.post(RECORD_BOOING, bookingController.recordBooking);
router.put(USED_PARKING_BY_USER, bookingController.usedParkingByUser);
router.get(GET_HISTORY_BOOOKINGS, bookingController.getHistoryBookings);
router.get(VALIDATE_USED_PARKING_LOT, bookingController.validateUsedParkingLot);
router.get(GET_FLOOR_PARKING_LOT,bookingController.getAllFloorEnabled);
router.get(GET_LAST_BOOKINGS_FOR_USER,bookingController.getLastBookingsForUser);
router.get(GET_BOOKINGS_SECURITY_ENABLED,bookingController.getAllBookingsForSecurity);
router.put(VALIDATE_USED_BOOKING,bookingController.validateBookingBySecurity)

module.exports = router;    