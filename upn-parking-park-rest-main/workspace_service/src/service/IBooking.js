// IBooking.js
// Esta es una interfaz simulada para Node.js (JavaScript puro)

class IBooking {
  createBooking(data) {
    throw new Error('Method not implemented');
  }
  cancelBooking(id){
    throw new Error('Method not implemented');
  }
  
  
  getLastBookingsForUser(people_id,people_code){
    throw new Error('Method not implemented');
  }

  getParkingLotEnabled() {
  throw new Error('Method not implemented');
  }

  getDataForUser(userName,userCredential){
  throw new Error('Method not implemented');
  }

  validateUserCredential(userName,userCredential){
    throw new Error('Method not implemented');
  }

  recordBooking(data){
    throw new Error('Method not implemented');
  }

  usedParkingByUser(data){
    throw new Error('Method not implemented');
  }

  getHistoryBookings(people_id,people_code){
    throw new Error('Method not implemented');
  }

  validateUsedParkingLot(parking_lot_id,parking_lot_code){
    throw new Error('Method not implemented');
  }
}

module.exports = IBooking;
