package com.upn.aparca.app.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.ImageView
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import androidx.core.content.ContextCompat
import androidx.recyclerview.widget.RecyclerView
import com.upn.aparca.app.R
import com.upn.aparca.app.util.Utilities
import com.upn.aparca.domain.dto.HistorySecurityBookingData
import com.upn.aparca.domain.dto.ParkingLotData



class ParkingSpotAdapter(
    private val parkingSpots: List<ParkingLotData>,
    private val fragmentManager: androidx.fragment.app.FragmentManager,
    private val context: Context,
    private val onActionCompleted: (ParkingLotData, selectDate:String , selectTime:String) -> Unit


) : RecyclerView.Adapter<ParkingSpotAdapter.ParkingSpotViewHolder>() {

    private lateinit var btnAgree: Button
    private lateinit var btnRefuse: Button
    private lateinit var btnSelectedDate: ImageView
    private lateinit var btnSelectedTime: ImageView
    private lateinit var txtShowDateBooking: TextView
    private lateinit var txtShowTimeBooking: TextView
    private lateinit var auxCurrentData : ParkingLotData

    /*Este método se llama cuando el RecyclerView necesita un nuevo ViewHolder para representar un elemento.
              Un ViewHolder es un contenedor para la vista de un solo elemento de la lista. En este método,
              se crea la vista del elemento y se devuelve un nuevo ViewHolder que la contiene.*/
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ParkingSpotViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_parking_spot, parent, false)
        return ParkingSpotViewHolder(view)
    }

    /*Este método se llama después de que se ha creado un ViewHolder. Su propósito es
               vincular los datos a la vista que contiene el ViewHolder.*/
    override fun onBindViewHolder(holder: ParkingSpotViewHolder, position: Int) {
        val spot = parkingSpots[position]
        holder.bind(spot)
    }

    override fun getItemCount(): Int = parkingSpots.size

    inner class ParkingSpotViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
        private val nameTextView: TextView = itemView.findViewById(R.id.txt_info_floor)
        private val reserveButton: TextView = itemView.findViewById(R.id.btn_reservar)



        fun bind(spot: ParkingLotData) {
            nameTextView.text = itemView.context.getString(R.string.parking_spot_info, spot.floor, spot.numLot)

            // Lógica para cambiar la apariencia del botón según la disponibilidad
            if (!spot.isAvailable) {
                reserveButton.text = itemView.context.getString(R.string.reserve_isAvailable)
                reserveButton.setTextColor(ContextCompat.getColor(itemView.context,R.color.white))
                reserveButton.setBackgroundColor(ContextCompat.getColor(itemView.context,R.color.upn_color))
                reserveButton.isEnabled = true

                reserveButton.setOnClickListener {
                    val dialogView = LayoutInflater.from(context).inflate(R.layout.activity_dialog_booking, null)
                    if (dialogView!=null){
                        showDialogBooking(dialogView)
                    }
                    auxCurrentData = spot;
                }
            } else {
                reserveButton.text = itemView.context.getString(R.string.reserve_not_available)
                reserveButton.isEnabled = false
                reserveButton.background = ContextCompat.getDrawable(itemView.context, R.drawable.btn_disabled_background)
            }
        }

        fun initButtonsDialogBooking(dialogView:View,alertDialog: AlertDialog){

            btnAgree = dialogView.findViewById(R.id.btnAgree);
            btnRefuse = dialogView.findViewById(R.id.btnCancel);
            btnAgree.setOnClickListener {
                Utilities.compareDatetimeAndShowResult(
                    context,
                    txtShowDateBooking.text.toString(),
                    txtShowTimeBooking.text.toString(),
                    context.getString(R.string.message_success))

                onActionCompleted(auxCurrentData,txtShowDateBooking.text.toString(),txtShowTimeBooking.text.toString())

            }
            btnRefuse.setOnClickListener {
                alertDialog.dismiss()
            }
        }
        fun showDialogBooking(dialogView:View) {
            // Infla la vista del diálogo usando el contexto
            btnSelectedDate = dialogView.findViewById(R.id.imgResultImage)
            btnSelectedTime = dialogView.findViewById(R.id.btnSelectedTime)
            txtShowDateBooking = dialogView.findViewById(R.id.txtSelectedDate)
            txtShowTimeBooking = dialogView.findViewById(R.id.txtSelectedTime)
            // Inicializa el selector de fecha y el selector de hora. Es crucial que se inicialicen
            // después de que se haya llamado a la vista principal para asegurarse de que el contexto no sea nulo.
            val datePicker = Utilities.initDatePicket()
            val timePicker = Utilities.initTimePicker()
            // Inicializar datepicket, timepicker para capturar su valor y mostrarlo en el textView
            Utilities.configDateAndTimePicker(context, datePicker, timePicker,
                btnSelectedDate, btnSelectedTime, txtShowDateBooking, txtShowTimeBooking, fragmentManager)
            // Configura y muestra el AlertDialog
            /*val alertDialog = AlertDialog.Builder(context)
                .setView(dialogView)
                .setCancelable(false)
                .create()*/
            val alertDialog = Utilities.showDialogInView(context,dialogView)
            initButtonsDialogBooking(dialogView,alertDialog)
            //alertDialog.show()
        }

    }
}
