package com.upn.aparca.app.ui

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.gson.JsonArray
import com.upn.aparca.app.R
import com.upn.aparca.app.adapters.SecurityHistoryAdapter
import com.upn.aparca.app.util.Utilities
import com.upn.aparca.data.res.IApiAparcaRepository
import com.upn.aparca.domain.dto.HistorySecurityBookingData
import com.upn.aparca.domain.dto.ValidateBookingStatus
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@AndroidEntryPoint
class SecurityValidateFragment : Fragment() {

    @Inject
    lateinit var aparcaRepository: IApiAparcaRepository
    private lateinit var  recyclerViewSecurity: RecyclerView

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.activity_security_validate, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        getAllSecurityHistory(view)
    }

    private suspend fun initializeListSecurityViews(listSecurityView: ArrayList<HistorySecurityBookingData>,
                                                   bookingsResponse: JsonArray){
        try {
            val responseArray: JsonArray = bookingsResponse

            for (historyElement in responseArray){
                val historyObject = historyElement.asJsonObject
                val historyId = historyObject.get("booking_id").asLong
                val historyStatus = historyObject.get("booking_cond_name").asString
                val numberPlate = historyObject.get("number_plate").asString
                val sedeName = historyObject.get("sede_name").asString
                val ubicationNumber = historyObject.get("pf_name").asString
                val subUbicationNumber = historyObject.get("parking_lot_number").asString
                val bookingDate = historyObject.get("booking_record_datetime").asString;
                val bookingPeopleId =  historyObject.get("people_id").asLong
                val bookingPeopleCode = historyObject.get("people_code").asString
                val bookingParkingLotId = historyObject.get("parking_lot_id").asLong
                val bookingParkingLotCode = historyObject.get("parking_lot_code").asString
                val bookingConditionId = historyObject.get("booking_cond_id").asLong
                listSecurityView.add(HistorySecurityBookingData(
                    historyId,historyStatus,numberPlate,historyId.toString(),
                    sedeName,bookingDate,ubicationNumber,subUbicationNumber,
                    bookingPeopleId,bookingPeopleCode,bookingParkingLotId,
                    bookingParkingLotCode,bookingConditionId))
            }
        }catch (e: Exception){
            println(e.message)
            withContext(Dispatchers.Main){
                Toast.makeText(requireContext(), "${e.message}", Toast.LENGTH_LONG).show()
            }
        }
    }

    private fun getAllSecurityHistory(view: View) {

        recyclerViewSecurity = view.findViewById(R.id.recyclerRecords)
        val listBookingSecurity = ArrayList<HistorySecurityBookingData>();
        CoroutineScope(Dispatchers.IO).launch{
            /* Devuelve todas las reservas disponibles para los usuarios */
            val bookingSecurityresponse = aparcaRepository.getAllBookingsForSecurity();
            initializeListSecurityViews(listBookingSecurity,bookingSecurityresponse);

            withContext(Dispatchers.Main) {
                val adapterSecurity = SecurityHistoryAdapter(listBookingSecurity, requireContext()) { historyItem, bookingCondId ->
                    // Usa lifecycleScope para que la corutina se cancele si el fragmento se destruye.
                    lifecycleScope.launch {
                        try {
                            // Cambiar a un hilo distinto para hacer la petición
                            val validateBookingResponse = withContext(Dispatchers.IO) {
                                aparcaRepository.validateUsedParkingLot(
                                    ValidateBookingStatus(
                                        historyItem.id,
                                        historyItem.bookingPeopleId,
                                        historyItem.bookingPeopleCode,
                                        bookingCondId
                                    )
                                )
                            }
                            if (validateBookingResponse.get("status").asString.equals("OK")) {
                                Toast.makeText(requireContext(), "Refrescando historial...", Toast.LENGTH_SHORT).show()
                                getAllSecurityHistory(view)
                                // cerrar el dialogo de visualización de detalle
                                Utilities.hideDialog()
                            } else {
                                // Es buena idea notificar al usuario si la API devuelve un error.
                                Toast.makeText(requireContext(), "Error al validar la reserva.", Toast.LENGTH_SHORT).show()
                            }

                        } catch (e: Exception) {
                            // Captura cualquier error de red o de parseo y muéstralo de forma segura.
                            Toast.makeText(requireContext(), "Error: ${e.message}", Toast.LENGTH_LONG).show()
                        }
                    }
                }
                recyclerViewSecurity.adapter = adapterSecurity
                recyclerViewSecurity.layoutManager = LinearLayoutManager(requireContext())
            }

        }
    }



}