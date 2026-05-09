class RecordBooking {

    constructor(data) {
        if (data.booking_id) {
            this.booking_id = data.booking_id;
        }
        if(data.booking_detail_id){
            this.booking_detail_id = data.booking_detail_id;
        }
        this.people_id = data.people_id;
        this.people_code = data.people_code;
        this.people_name = data.people_name;
        this.people_lastname = data.people_lastname;
        this.people_email = data.people_email;
            
        this.parking_lot_id = data.parking_lot_id;
        this.parking_lot_code = data.parking_lot_code;
        this.parking_lot_number = data.parking_lot_number;
        this.booking_cond_id = data.booking_cond_id;
        if(data.booking_cond_name){
            this.booking_cond_name = data.booking_cond_name;
        }
        this.booking_record_datetime = data.booking_record_datetime;
        this.number_plate = data.number_plate;
        this.sede_name = data.sede_name;
    }
}

module.exports = RecordBooking;