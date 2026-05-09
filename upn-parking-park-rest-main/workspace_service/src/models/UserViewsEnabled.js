
class UserViewsEnabled {
    constructor(
        row) {

        this.people_id = row.people_id;
        this.people_name = row.people_name;
        this.people_lastname = row.people_lastname;
        this.people_code = row.people_code;
        this.people_phone_number = row.people_phone_number;
        this.people_email = row.people_email;
        this.gender_name = row.gender_name;
        this.sede_name = row.sede_name;
        this.number_plate=row.number_plate;
        this.role_name = row.role_name;
        this.view_id = row.view_id;
        this.view_name = row.view_name; 
    }

}


module.exports = UserViewsEnabled;