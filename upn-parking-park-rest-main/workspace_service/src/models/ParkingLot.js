
class ParkingLot{
    constructor(data){
        this.parking_lot_id = data.parking_lot_id;
        this.parking_lot_code = data.parking_lot_code;
        this.parking_lot_used = data.parking_lot_used?.[0] === 1;
        if (this.parking_lot_used){
            this.parking_lot_used_description = "Ocupado";
            this.parking_lot_used = true;
        }else{
            this.parking_lot_used_description = "Disponible";
            this.parking_lot_used = false;
        }
        
    }
}

module.exports = ParkingLot;