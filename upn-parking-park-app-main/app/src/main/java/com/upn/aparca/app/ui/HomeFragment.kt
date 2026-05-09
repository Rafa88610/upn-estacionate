package com.upn.aparca.app.ui

import android.content.Context
import android.os.Bundle
import android.util.Log
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.TextView
import androidx.fragment.app.Fragment
import androidx.lifecycle.lifecycleScope
import com.google.gson.JsonArray
import com.google.gson.JsonObject
import com.upn.aparca.app.R
import com.upn.aparca.app.datastore.SessionRepository
import com.upn.aparca.app.util.Utilities
import com.upn.aparca.data.res.IApiAparcaRepository
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@AndroidEntryPoint
class HomeFragment : Fragment() {
    //Inyección de dependencias para acceder a la API
    @Inject
    lateinit var aparcaRepository: IApiAparcaRepository

    //Guardar los datos del usuario en el memoria
    @Inject
    lateinit var sessionRepository: SessionRepository

    // Variable de los inputs
    private lateinit var txtBookingNumber: TextView
    private lateinit var txtBookingDate: TextView
    private lateinit var txtBookingTime: TextView
    private lateinit var txtBookingPlate: TextView
    private lateinit var txtBookingCampus: TextView
    private lateinit var btnVerDetalle: Button


    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.activity_home, container, false)
    }


    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        //Referenciar inputs
        txtBookingNumber = view.findViewById(R.id.txt_booking_number)
        txtBookingDate = view.findViewById(R.id.txt_booking_date)
        txtBookingTime = view.findViewById(R.id.txt_booking_time)
        txtBookingPlate = view.findViewById(R.id.txt_booking_plate)
        txtBookingCampus = view.findViewById(R.id.txt_booking_campus)
        btnVerDetalle = view.findViewById(R.id.btn_view_detail)

        // Obtener la placa del ususario y lo guarda en segundo plano
        viewLifecycleOwner.lifecycleScope.launch {
            sessionRepository.placaFlow.collect { placa ->
                if (placa.isNotEmpty()) {
                    txtBookingPlate.text = "Placa: $placa"
                }
            }
        }

        // Obtener la sede del ususario y lo guarda en segundo plano
        viewLifecycleOwner.lifecycleScope.launch {
            sessionRepository.sedeFlow.collect { sede ->
                if (sede.isNotEmpty()) {
                    txtBookingCampus.text = "Sede: $sede"
                }
            }
        }

        //Obtener datos de la reserva
        getBookingData()

        btnVerDetalle.setOnClickListener {
            // Open Dialog detalle de la reserva
            val dialogView = LayoutInflater.from(context)
                .inflate(R.layout.activity_security_dialog_confirm, null)


            val txtBookingNumber = dialogView.findViewById<TextView>(R.id.txtValueHeaderBooking)
            val txtBookingDate = dialogView.findViewById<TextView>(R.id.txtBookingDate)
            val txtBookingTime = dialogView.findViewById<TextView>(R.id.txtBookingTime)
            val txtParkingUbication = dialogView.findViewById<TextView>(R.id.txtParkingUbication)
            val txtParkingFloor = dialogView.findViewById<TextView>(R.id.txtParkingFloor)
            val txtSedeName = dialogView.findViewById<TextView>(R.id.txtSedeName)
            val txtNumberPlate = dialogView.findViewById<TextView>(R.id.txtNumberPlate)

            val btnConfirmInside = dialogView.findViewById<Button>(R.id.btnAgreeBooking)
            val btnConfirmOutside = dialogView.findViewById<Button>(R.id.btnRefuseBooking)

            btnConfirmInside.visibility = View.GONE
            btnConfirmOutside.visibility = View.GONE

            viewLifecycleOwner.lifecycleScope.launch {
                sessionRepository.lastBookingNumberFlow.collect { numReserva ->
                    if (numReserva.isNotEmpty()) {
                        txtBookingNumber.text = numReserva
                    }
                }
            }

            viewLifecycleOwner.lifecycleScope.launch {
                sessionRepository.lastBookingDateFlow.collect { fecha ->
                    if (fecha.isNotEmpty()) {
                        txtBookingDate.text = fecha
                    }
                }
            }

            viewLifecycleOwner.lifecycleScope.launch {
                sessionRepository.lastBookingTimeFlow.collect { hora ->
                    if (hora.isNotEmpty()) {
                        txtBookingTime.text = hora
                    }
                }
            }

            viewLifecycleOwner.lifecycleScope.launch {
                sessionRepository.lastBookingParkingLotFlow.collect { parkingLot ->
                    if (parkingLot.isNotEmpty()) {
                        txtParkingUbication.text = parkingLot
                    }
                }
            }
            viewLifecycleOwner.lifecycleScope.launch {
                sessionRepository.lastBookingParkingNumberFlow.collect { parkingNumber ->
                    if (parkingNumber.isNotEmpty()) {
                        txtParkingFloor.text = parkingNumber
                    }
                }
            }

            viewLifecycleOwner.lifecycleScope.launch {
                sessionRepository.sedeFlow.collect { sede ->
                    if (sede.isNotEmpty()) {
                        txtSedeName.text = sede
                    }
                }
            }
            viewLifecycleOwner.lifecycleScope.launch {
                sessionRepository.placaFlow.collect { placa ->
                    if (placa.isNotEmpty()) {
                        txtNumberPlate.text = placa
                    }
                }
            }

            Utilities.showDialogInView(requireContext(), dialogView)

        }

    }

    private fun getBookingData() {

        viewLifecycleOwner.lifecycleScope.launch {
            try {

                var fecha = ""
                var hora = ""

                val id = sessionRepository.peopleIdFlow.first()
                val code = sessionRepository.peopleCodelow.first()


                val lastBookingResponse: JsonArray =
                    aparcaRepository.getBookinsForUser(id.toLong(), code)
                val lastBooking = lastBookingResponse.get(0).asJsonObject
                val numReserva = lastBooking?.get("booking_id")?.asString ?: " "
                val fechaReserva = lastBooking?.get("booking_record_datetime")?.asString ?: " "
                val parkingLot = lastBooking?.get("parking_lot_code")?.asString ?: " "
                val parkingNumber = lastBooking?.get("parking_lot_number")?.asString ?: " "

                txtBookingNumber.text = "Reserva N°: $numReserva"

                if (fechaReserva.isNotEmpty()) {
                    fecha = fechaReserva.substring(0, 10)
                    hora = fechaReserva.substring(11, 16)

                    txtBookingDate.text = "Fecha: $fecha"
                    txtBookingTime.text = "Hora: $hora"
                }

                sessionRepository.saveLastBooking(
                    fecha,
                    hora,
                    numReserva,
                    parkingLot,
                    parkingNumber
                )

            } catch (e: Exception) {
                txtBookingNumber.text = "No hay reservas"
            }
        }
    }
}

