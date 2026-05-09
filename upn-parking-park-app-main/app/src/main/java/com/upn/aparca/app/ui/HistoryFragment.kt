package com.upn.aparca.app.ui

import android.content.Context
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.ImageView
import android.widget.TextView
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.gson.JsonArray
import com.upn.aparca.app.R
import com.upn.aparca.app.adapters.HistoryAdapter
import com.upn.aparca.app.util.Utilities
import com.upn.aparca.data.res.IApiAparcaRepository
import com.upn.aparca.domain.dto.HistoryBookingData
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@AndroidEntryPoint
class HistoryFragment : Fragment() {

    @Inject
    lateinit var aparcaRepository: IApiAparcaRepository
    private lateinit var recyclerViewHistory : RecyclerView
    private lateinit var btnSelectedDate: ImageView
    private lateinit var btnSelectedTime: ImageView
    private lateinit var txtShowDateBooking: TextView
    private lateinit var txtShowTimeBooking: TextView
    private lateinit var btnSearch: Button

    private lateinit var context: Context

    override fun onCreateView(
        inflater: LayoutInflater,
        container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.activiy_history, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initComponent(view)
        getAllHistory(view)
    }

    private suspend fun initializeListHistoryViews(listHistoryView: ArrayList<HistoryBookingData>,
                                                   bookingsResponse: JsonArray){
        try {
            val responseArray: JsonArray = bookingsResponse

            for (historyElement in responseArray){
                val historyObject = historyElement.asJsonObject
                val historyId = historyObject.get("booking_detail_id").asLong
                val historyDateTime = historyObject.get("booking_record_datetime").asString
                val historyStatus = historyObject.get("booking_cond_name").asString
                val numberPlate = historyObject.get("number_plate").asString
                val sedeName = historyObject.get("sede_name").asString
                listHistoryView.add(HistoryBookingData(historyId,historyDateTime,historyStatus,numberPlate,sedeName))
            }
        }catch (e: Exception){
            println(e.message)
            withContext(Dispatchers.Main){
                Toast.makeText(requireContext(), "${e.message}", Toast.LENGTH_LONG).show()
            }
        }
    }
    private fun getAllHistory(view: View){

        recyclerViewHistory = view.findViewById(R.id.recyclerHistory)
        val listHistoryBookings = ArrayList<HistoryBookingData>();
        CoroutineScope(Dispatchers.IO).launch{
            /* Devuelve todas las reservas disponibles para los usuarios */
            val bookingsResponse = aparcaRepository.getHistoryBookingsForUser(5,"EMP005")
            initializeListHistoryViews(listHistoryBookings,bookingsResponse)
            withContext(Dispatchers.Main) {
                /* Adaptador del recyclerview para mostrar el historial de reserva */
                val adapterHistory = HistoryAdapter(listHistoryBookings,context)
                recyclerViewHistory.adapter = adapterHistory
                recyclerViewHistory.layoutManager = LinearLayoutManager(context)

            }
        }
    }

    private fun initComponent(view: View){
        context = requireContext()

        // Infla la vista del diálogo usando el contexto
        btnSelectedDate = view.findViewById(R.id.securitybtnSelectedDateInit)
        btnSelectedTime = view.findViewById(R.id.securitybtnSelectedDateEnd)
        txtShowDateBooking = view.findViewById(R.id.txtSecurityDateInit)
        txtShowTimeBooking = view.findViewById(R.id.txtSecurityDateEnd)
        // Inicializa el selector de fecha y el selector de hora.
        val datePicker = Utilities.initDatePicket()
        val timePicker = Utilities.initTimePicker()

        // Inicializar datepicket, timepicker para capturar su valor y mostrarlo en el textView
        Utilities.configDateAndTimePicker(context, datePicker, timePicker,
            btnSelectedDate, btnSelectedTime, txtShowDateBooking, txtShowTimeBooking, parentFragmentManager)

        /* Inicializar evento del boton para buscar por fechas*/
        btnSearch = view.findViewById(R.id.btnSearch)
        btnSearch.setOnClickListener {
            Utilities.compareDatetimeAndShowResult(context,txtShowDateBooking.text.toString(),
                txtShowTimeBooking.text.toString(),R.string.message_success.toString())
        }



    }
}

