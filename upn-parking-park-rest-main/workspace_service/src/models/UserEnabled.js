
class UserEnabled {
    constructor(
        people_id,
        people_name,
        people_lastname,
        people_code,
        people_phone_number,
        people_email,
        gender_name,
        sede_name,
        number_plate) {

        this.people_id = people_id;
        this.people_name = people_name;
        this.people_lastname = people_lastname;
        this.people_code = people_code;
        this.people_phone_number = people_phone_number;
        this.people_email = people_email;
        this.gender_name = gender_name;
        this.sede_name = sede_name;
        this.number_plate=number_plate;
    }
}

module.exports = UserEnabled;