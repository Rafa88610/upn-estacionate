
class BookingSEcurityEnabled {

    constructor(row){
        this.booking_id = row.booking_id;
        this.people_id = row.people_id;
        this.people_code = row.people_code;
        this.parking_lot_id = row.parking_lot_id;
        this.parking_lot_code = row.parking_lot_code;
        this.booking_cond_id = row.booking_cond_id;
        this.booking_cond_name = row.booking_cond_name;
        this.number_plate = row.number_plate;
        this.sede_name = row.sede_name;
        this.pf_name = row.pf_name;
        this.parking_lot_number = row.parking_lot_number;
        this.booking_record_datetime = row.booking_record_datetime;
    }

}

module.exports = BookingSEcurityEnabled;