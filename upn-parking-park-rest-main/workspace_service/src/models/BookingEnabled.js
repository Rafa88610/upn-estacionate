
class FloorEnabled{
    constructor(pf_id,pf_name){
        this.pf_id=pf_id;
        this.pf_name=pf_name;
    }
}

class BookingEnabled {
    constructor(
        data) {
    
        this.pf_id = data.pf_id;
        this.pf_name = data.pf_name;
        this.parking_lot_id = data.parking_lot_id;       
        this.parking_lot_code = data.parking_lot_code;
        this.parking_lot_number = data.parking_lot_number;
        this.parking_lot_used = data.parking_lot_used;
        
    }

}

class BokkingFilterEnabled{
    constructor(data){
        this.parking_lot_id = data.parking_lot_id;       
        this.parking_lot_code = data.parking_lot_code;
        this.parking_lot_number = data.parking_lot_number;
        this.parking_lot_used = data.parking_lot_used;
    }
}

class ParkingEnabled{
    constructor(floorEnabled, listParking){
        this.floorEnabled = floorEnabled;
        this.listParking = listParking;
    }
}

module.exports = BookingEnabled;
module.exports.FloorEnabled = FloorEnabled;
module.exports.ParkingEnabled = ParkingEnabled;
module.exports.BokkingFilterEnabled = BokkingFilterEnabled;