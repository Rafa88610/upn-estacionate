package com.upn.aparca.app.ui

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Spinner
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.gson.JsonArray
import com.upn.aparca.app.R
import com.upn.aparca.app.adapters.ParkingFloorAdapter
import com.upn.aparca.app.adapters.ParkingSpotAdapter
import com.upn.aparca.app.datastore.SessionRepository
import com.upn.aparca.app.util.Utilities
import com.upn.aparca.data.res.IApiAparcaRepository
import com.upn.aparca.domain.dto.ParkingFloorData
import com.upn.aparca.domain.dto.ParkingLotData
import com.upn.aparca.domain.dto.RecordBooking
import com.upn.aparca.domain.dto.UsedParking
import com.upn.aparca.domain.dto.ValidateBookingStatus
import com.upn.aparca.domain.enums.BookingConditionEnum
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@AndroidEntryPoint
class BookingFragment : Fragment() {

    @Inject
    lateinit var sessionRepository: SessionRepository

    @Inject
    lateinit var aparcaRepository: IApiAparcaRepository
    private lateinit var recycleView: RecyclerView
    private lateinit var spinnerFloor: Spinner


    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.activity_booking, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        getAllBookingLots(view)

    }
    private suspend fun initializeListViews(listSpinnerFloor: ArrayList<ParkingFloorData>,
                                            listParkingLots: ArrayList<ParkingLotData>, bookingsResponse: JsonArray){
        try {
            val responseArray: JsonArray = bookingsResponse

            for (floorElement in responseArray){
                val floorObject = floorElement.asJsonObject
                val floorEnabledObject = floorObject.getAsJsonObject("floorEnabled")
                val floorId = floorEnabledObject.get("pf_id").asLong
                val floorName = floorEnabledObject.get("pf_name").asString

                /* Almacena los pisos que tenga la institución habilitado para estacionamiento */
                listSpinnerFloor.add(ParkingFloorData(floorId, floorName))
                for (lotElement in floorObject.getAsJsonArray("listParking")){
                    val parkingObject = lotElement.asJsonObject
                    val parkingId = parkingObject.get("parking_lot_id").asLong
                    val parkingNumber = parkingObject.get("parking_lot_number").asString
                    val parkingUsed = parkingObject.get("parking_lot_used").asBoolean
                    val parkingLotcode = parkingObject.get("parking_lot_code").asString
                    /* Almacena las ubicaciones disponibles por piso */
                    listParkingLots.add(ParkingLotData(parkingId, floorName, parkingNumber, parkingUsed,parkingLotcode))
                }
            }
        }catch (e: Exception){
            println(e.message)
            withContext(Dispatchers.Main){
                Toast.makeText(requireContext(), "${e.message}", Toast.LENGTH_LONG).show()
            }
        }
    }
    fun getAllBookingLots(view: View) {
        recycleView = view.findViewById(R.id.parking_spots_recycler_view)
        spinnerFloor = view.findViewById(R.id.spinner_floor)

        // ¡CORRECCIÓN #1! Usa el scope del ciclo de vida del fragmento.
        // Esto asegura que si el usuario sale de la pantalla, todo el bloque se cancela.
        viewLifecycleOwner.lifecycleScope.launch {
            try {
                val listSpinnerFloor = ArrayList<ParkingFloorData>()
                val listParkingLots = ArrayList<ParkingLotData>()

                // Ejecuta la llamada de red en un hilo de fondo de forma segura
                val bookingsResponse = withContext(Dispatchers.IO) {
                    aparcaRepository.getAllParkingLots()
                }

                // Esta función es suspend, por lo que debe llamarse desde una corutina.
                // Es seguro llamarla aquí.
                initializeListViews(listSpinnerFloor, listParkingLots, bookingsResponse)

                // El resto del código se ejecuta en el hilo principal (Main) por defecto

                /* Adaptador del spinner para mostrar los pisos disponibles */
                val adapterSpinnerFloor = ParkingFloorAdapter(requireContext(), listSpinnerFloor)
                adapterSpinnerFloor.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item)
                spinnerFloor.adapter = adapterSpinnerFloor

                /* Adaptador del recyclerview para mostrar las reservas disponibles */
                val adapterParking = ParkingSpotAdapter(listParkingLots, parentFragmentManager, requireContext()) { parkingLotData, selectDate, selectTime ->

                    // Lanza una nueva corutina segura para manejar la acción del click
                    lifecycleScope.launch {
                        try {
                            // ¡CORRECCIÓN #2! Usa .first() para obtener el valor actual del Flow UNA SOLA VEZ
                            val sessionPeopleID = sessionRepository.peopleIdFlow.first()
                            val sessionPeopleCode = sessionRepository.peopleCodelow.first()
                            val fullName = sessionRepository.fullNameFlow.first()
                            val sessionPeopleEmail = sessionRepository.emailFlow.first()

                            // Comprueba que los datos de sesión no estén vacíos
                            if (sessionPeopleID.isEmpty() || sessionPeopleCode.isEmpty()) {
                                Toast.makeText(requireContext(), "Error: Datos de sesión no encontrados.", Toast.LENGTH_LONG).show()
                                return@launch // Aborta la corutina si no hay datos
                            }

                            val fullNameSplit = fullName.split(" ")
                            val sessionPeopleName = fullNameSplit.getOrElse(0) { "" }
                            val sessionPeopleLastName = fullNameSplit.getOrElse(1) { "" }


                            val noEnabledBookingResponse = withContext(Dispatchers.IO) {
                                aparcaRepository.validateBookingUsed(parkingLotData.id,parkingLotData.parkingLotCode);

                            }
                            if (noEnabledBookingResponse.get("parking_lot_used").asBoolean){
                                Toast.makeText(requireContext(), "No se encuentra disponible.", Toast.LENGTH_LONG).show()
                            }else{
                                // Cambiar a un hilo de fondo para la llamada a la API
                                val recordBookingResponse = withContext(Dispatchers.IO) {
                                    aparcaRepository.recordBookingForUser(
                                        RecordBooking(
                                            sessionPeopleID.toLong(), sessionPeopleCode,
                                            sessionPeopleName, sessionPeopleLastName, sessionPeopleEmail,
                                            parkingLotData.id, parkingLotData.parkingLotCode,
                                            parkingLotData.numLot, BookingConditionEnum.PENDING.id
                                        )
                                    )
                                }

                                // Ya estamos de vuelta en el hilo principal
                                if (recordBookingResponse.get("status").asString.equals("OK")) {
                                    val updateParking = aparcaRepository.usedParkingByUser(UsedParking(parkingLotData.id,parkingLotData.parkingLotCode,true))
                                    if (updateParking.get("status").asString.equals("OK")){
                                        Toast.makeText(requireContext(), "Reserva creada con éxito. Refrescando...", Toast.LENGTH_SHORT).show()
                                        getAllBookingLots(view) // Refrescamos
                                        Utilities.hideDialog()
                                    }
                                } else {
                                    val errorMessage = recordBookingResponse.get("message")?.asString ?: "Error al crear la reserva."
                                    Toast.makeText(requireContext(), errorMessage, Toast.LENGTH_LONG).show()
                                }
                            }




                        } catch (e: Exception) {
                            // Captura cualquier error (red, parseo, etc.) y muéstralo de forma segura.
                            Toast.makeText(requireContext(), "Error: ${e.message}", Toast.LENGTH_LONG).show()
                        }
                    }
                }
                recycleView.adapter = adapterParking
                recycleView.layoutManager = LinearLayoutManager(requireContext())

            } catch (e: Exception) {
                // Este catch captura errores de la llamada principal (getAllParkingLots)
                Toast.makeText(requireContext(), "Error al cargar los estacionamientos: ${e.message}", Toast.LENGTH_LONG).show()
            }
        }
    }


}

