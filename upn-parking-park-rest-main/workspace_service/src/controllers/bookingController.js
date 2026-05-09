const { ParkingEnabled, FloorEnabled, BokkingFilterEnabled } = require('../models/bookingEnabled');
const BookingImpl = require('../service/BookingImpl');
const bookingService = new BookingImpl();

exports.getLastBookingsForUser = async (req,res)=>{
    try {
        const response = await bookingService.getLastBookingsForUser(req.query.people_id,req.query.people_code,req.query.booking_record_datetime);
        if(!response){
            return res.status(403).json({message:"No se encontraron datos"})
        }
        return res.status(200).json({response});
    } catch (error) {
        console.log(error);
        return res.status(500).json({error:'Error al obtener los datos'});
    }
}

exports.getAllBookingsEnabled = async (req, res) => {

    try {
        const response = await bookingService.getAllBookingsEnabled();
        console.log(response);
        if (!response) {
            return res.status(403).json({ message: "No se encontraron datos" });
        }

        return res.status(200).json({ response });
    } catch (error) {
        console.error(error);
        return res.status(500).json({ error: 'Error al obtener los datos' });

    }

};

exports.getAllFloorEnabled = async (req, res) => {
    try {
        const response = await bookingService.getAllFloorEnabled();
        if (!response) {
            return res.status(403).json({ message: "No se encontraron datos" });
        }
        return res.status(200).json({ response });
    } catch (error) {
        console.error(error);
        return res.status(500).json({ error: 'Error al obtener los datos' });
    }
}

exports.getParkingEnabledByFloor = async (req, res) => {
    try {
        const floorEnabled = await bookingService.getAllFloorEnabled();
        const bookingEnabled = await bookingService.getParkingLotEnabled();
        const response = floorEnabled.map(parking => {
            return new ParkingEnabled(
                new FloorEnabled(parking.pf_id, parking.pf_name),
                bookingEnabled.filter(fil => fil.pf_id == parking.pf_id)
                    .map(parking => {
                        return new BokkingFilterEnabled(parking);
                    })
            );
        })
        return res.status(200).json({ response });
    } catch (error) {
        console.error(error);
        return res.status(500).json({ error: 'Error al obtener los datos' });
    }
}

exports.getDataForUser = async (req, res) => {
    const { userName, userCredential } = req.query; // Asegúrate de que estos campos estén en el cuerpo de la solicitud
    try {
        const response = await bookingService.getDataForUser(userName, userCredential);
        if (!response) {
            return res.status(403).json({ message: "No se encontraron datos del usuario" });
        }
        return res.status(200).json({ response });
    } catch (error) {
        console.error(error);
        return res.status(500).json({ error: 'Error al obtener los datos del usuario' });
    }
};

exports.validateUserCredential = async (req, res) => {
    const { userName, userCredential } = req.query; // Asegúrate de que estos campos estén en el cuerpo de la solicitud
    try {
        const response = await bookingService.validateUserCredential(userName, userCredential)
        if (!response) {
            return res.status(403).json({ message: "No se encontraron datos del usuario" })
        }
        return res.status(200).json({ response: { isValid: response == 1 ? true : false } });
    } catch (error) {
        console.error(error);
        return res.status(500).json({ error: 'Error al validar las credenciales del usuario' });
    }
};

exports.recordBooking = async (req, res) => {
    const data = req.body;
    try {
        const response = await bookingService.recordBooking(data);
        if (!response) {
            return res.status(403).json({ message: "No se pudo registrar la reserva" })
        }
        return res.status(200).json({ response })
    } catch (error) {
        console.log(error);
        return res.status(500).json({ error: printMessage(error) });
    }
}

exports.usedParkingByUser = async (req, res) => {
    const data = req.body;
    try {
        const response = await bookingService.usedParkingByUser(data);
        if (!response) {
            return res.status(403).json({ message: "No se pudo actualizar el estado del parqueo" })
        }
        return res.status(200).json({ response })
    } catch (error) {
        return res.status(500).json({ error: printMessage(error) });
    }
}

exports.getHistoryBookings = async (req, res) => {
    const { people_id, people_code } = req.query;
    try {
        const response = await bookingService.getHistoryBookings(people_id, people_code);
        if (!response) {
            return res.status(403).json({ message: "No se encontraron datos de reservas" })
        }
        return res.status(200).json({ response })
    } catch (error) {
        return res.status(500).json({ error: printMessage(error) });
    }
}

exports.validateUsedParkingLot = async (req, res) => {
    const { parking_lot_id, parking_lot_code } = req.query;
    try {
        const response = await bookingService.validateUsedParkingLot(parking_lot_id, parking_lot_code);
        if (!response) {
            return res.status(403).json({ message: "No se encontraron datos del parqueo" })
        }
        return res.status(200).json({ response })
    } catch (error) {
        return res.status(500).json({ error: printMessage(error) });
    }
}


exports.getAllBookingsForSecurity = async(req,res)=>{
    try {
        const response = await bookingService.getAllBookingsForSecurity();
        if(!response){
            return res.status(403).json({message:"No se encontraron datos"})
        }
        return res.status(200).json({response});
    } catch (error) {
        console.log(error);
        return res.status(500).json({ error: 'Error al obtener los datos' });
    }
}

exports.validateBookingBySecurity = async(req,res)=>{
    try {
        const data = req.body;
        const response = await bookingService.validateBookingBySecurity(data)
        return res.status(200).json({ response })
    } catch (error) {
        console.log(error)
        return res.status(500).json({ error: 'Error al obtener los datos' });
    }
}

printMessage = (error) => {
    if ('sqlMessage' in error) {
        return error.sqlMessage;
    }
    return error.message;
}