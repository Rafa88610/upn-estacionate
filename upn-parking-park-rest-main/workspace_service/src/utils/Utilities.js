
const moment = require('moment-timezone');
const { LIME_TIMEZONE } = require('./const');

class Utilities {

    static getCurrentDatetime(timezone) {
        const currentDatetime = moment().tz(timezone).format('YYYY-MM-DD HH:mm:ss');
        return currentDatetime;
    }

    static parseToFormatDatetime(datetime,format){
        return moment(datetime).tz(LIME_TIMEZONE).format(format);
    }
}

module.exports = Utilities