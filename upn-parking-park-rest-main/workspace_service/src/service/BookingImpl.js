
const dbconnection = require('../config/db');
const IBooking = require('./IBooking');
const BookingEnabled = require('../models/bookingEnabled');
const FloorEnabled = require('../models/bookingEnabled').FloorEnabled;
const ParkingEnabled = require('../models/bookingEnabled').ParkingEnabled;

const UserViewsEnabled = require('../models/UserViewsEnabled');
const UserEnabled = require('../models/UserEnabled');
const ViewsEnabled = require('../models/ViewsEnabled');
const RoleEnabled = require('../models/RoleEnabled');
const ShowViewsEnabled = require('../models/showViewsEnabled');
const RecordBookingDto = require('../models/RecordBooking');
const ParkingLot = require('../models/ParkingLot');
const { LIME_TIMEZONE } = require('../utils/const');
const Utilities = require('../utils/Utilities');
const RecordBooking = require('../models/RecordBooking');
const BookingSEcurityEnabled = require('../models/BookingSecurityEnabled');
class BookingImpl extends IBooking {
    
    createBooking(data) {
        // Implementación real aquí
        return `Reserva creada para: ${data.nombre}`;
    }

    cancelBooking(id) {
        // Implementación real aquí
        return `Reserva con ID ${id} cancelada`;
    }

    async getLastBookingsForUser(people_id, people_code){
        return new Promise((resolve,reject)=>{
            const statements = "call getLastBookingsForUser(?,?,?)";
            const params = [people_id, people_code,Utilities.getCurrentDatetime(LIME_TIMEZONE)];
            dbconnection.query(statements,params,(error,results)=>{
                if(error){
                    reject(error);
                }
                return resolve(results[0].map(row => new RecordBooking(row)));
            })
        })
    }
    
    async getDataForUser(userName,userCredential){
        return new Promise((resolve, reject) => {
            const statements = "call getDataForUser(?,?)";
            const params = [userName, userCredential];
            dbconnection.query(statements, params, (error, results) => {
                if (error) {
                    return reject(error);
                } else if (results == null || results.length == 0) {
                    return resolve(null);
                } else {
                    const lista = results[0].map(row => {
                        return new UserViewsEnabled(
                            row
                        );
                    });
                    if (lista.length > 0) {
                        const uersViewEnabled = lista[0];
                        const userEnabled = new UserEnabled(
                            uersViewEnabled.people_id,
                            uersViewEnabled.people_name,
                            uersViewEnabled.people_lastname,
                            uersViewEnabled.people_code,
                            uersViewEnabled.people_phone_number,
                            uersViewEnabled.people_email,
                            uersViewEnabled.gender_name,
                            uersViewEnabled.sede_name,
                            uersViewEnabled.number_plate
                        );
         
                        const views = lista.map(item => {
                           return new ViewsEnabled(
                            item.view_id,
                            item.view_name
                        );
                        });
                        const role = new RoleEnabled(
                            uersViewEnabled.role_name,
                            views
                        );
                        const showEnabledViews = new ShowViewsEnabled(
                            userEnabled,
                            role
                        );
                        return resolve(showEnabledViews);
                    }
                    return resolve(lista);
                }
            });
        });
    }

    async getParkingLotEnabled() {
        return new Promise((resolve, reject) => {
            const statements = "call getParkingLotEnabled()";
            dbconnection.query(statements, (error, results) => {
                if (error) {
                    return reject(error);
                } else if (results == null || results.length == 0) {
                    return resolve(null);
                } else {
                    const lista = results[0].map(row => {
                        row.parking_lot_used = !!row.parking_lot_used[0];
                        return new BookingEnabled(row);
                    });
                    return resolve(lista);
                }
            });
        });
    }

    async getAllFloorEnabled(){
        return new Promise((resolve,reject)=>{
            const statements = "call getFloorEnabled()"
            dbconnection.query(statements,(error,results)=>{
                if(error){
                    return reject(error);
                }
                else if(results==null || results.length==0){
                    return resolve(null);
                }
                else{
                    return resolve(results[0].map(row => new FloorEnabled(row.pf_id,row.pf_name)));
            }})
        })
    }

    async validateUserCredential(username,userCredential){
        return new Promise((resolve,reject)=>{
            const statements= "call identifierUser(?,?,@condition_query)"
            const params = [username, userCredential];
            dbconnection.query(statements,params,(error,results)=>{
                if(error){
                    return reject(error);
                }else if(results==null || results.length==0){
                    return resolve(null)
                }else{
                    dbconnection.query("select @condition_query as result",(error,rows)=>{
                        if(error){
                            return reject(error);
                        }else{
                            return resolve(rows[0].result);
                        }
                    })
                }
            })  
        })
    }

    async recordBooking(data) {
        return new Promise((resolve, reject)=>{
            const statements= "call orchestratorBookingForUser(?,?,?,?,?,?,?,?,?,?)";
            const params = [data.people_id, data.people_code, data.people_name, data.people_lastname,
                data.people_email,data.parking_lot_id, data.parking_lot_code, data.parking_lot_number,
                data.booking_cond_id,Utilities.getCurrentDatetime(LIME_TIMEZONE)];
            dbconnection.query(statements,params,(error,results)=>{
                if(error){
                    reject(error);
                }
                return resolve(results[0][0]);
            }
        )});
    }

    async usedParkingByUser(data){
        return new Promise((resolve,reject)=>{
            const statements = "call usedParkingByUser(?,?,?)";
            const params = [data.parking_lot_id, data.parking_lot_code, data.parking_lot_used];
            dbconnection.query(statements,params,(error,results)=>{
                if(error){
                    reject(error)
                }
                return resolve(results[0][0]);
            })
        });
    }

    async validateUsedParkingLot(parking_lot_id, parking_lot_code) {
    return new Promise((resolve, reject) => {
        const statements = "call validateUsedParkingLot(?,?)";
        const params = [parking_lot_id, parking_lot_code];  
        dbconnection.query(statements, params, (error, results) => {
            if (error) {
                reject(error);
            }
            const response = new ParkingLot(results[0][0]);
            response.parking_lot_used = !!response.parking_lot_used;
            return resolve(response);
        });
    });
    }

    async getHistoryBookings(people_id,people_code){
        return new Promise((resolve,reject)=>{
            const statements = "call getHistoryBookingByUser(?,?)";
            const params = [people_id, people_code];
            dbconnection.query(statements,params,(error,results)=>{
                if(error){
                    reject(error)
                }
                const repsonse = results[0].map(row => {
                        row.booking_record_datetime = Utilities.parseToFormatDatetime(row.booking_record_datetime,"DD-MM-YYYY HH:mm:ss A");
                        return new RecordBookingDto(
                            row
                        );
                    });
                return resolve(repsonse);
            })  
        })
    }

    async getAllBookingsForSecurity(){
        return new Promise((resolve,reject)=>{
            const statements ="call getAllBookingsForSecurity()";
            dbconnection.query(statements,(error,results)=>{ 
                if(error){
                    reject(error)
                }
                const response = results[0].map(row => {
                    row.booking_record_datetime = Utilities.parseToFormatDatetime(row.booking_record_datetime,"DD-MM-YYYY HH:mm:ss A");
                    return new BookingSEcurityEnabled(row);
            })
            return resolve(response);
        })
    })    
}

    async validateBookingBySecurity(data){
        return new Promise((resolve,reject)=>{
            const statements = "call validateBookingBySecurity(?,?,?,?,?)";
            const params = [data.booking_id,data.people_id,data.people_code,data.booking_cond_id,Utilities.getCurrentDatetime(LIME_TIMEZONE)]
            dbconnection.query(statements,params,(error,results)=>{
                if(error){
                    reject(error)
                }
                return resolve(results[0][0]);
            })
        })
    }
}

module.exports = BookingImpl;
