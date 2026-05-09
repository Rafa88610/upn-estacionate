package com.upn.aparca.app.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.upn.aparca.app.R
import com.upn.aparca.app.util.Utilities
import com.upn.aparca.domain.dto.HistorySecurityBookingData
import com.upn.aparca.domain.enums.BookingConditionEnum

class SecurityHistoryAdapter(
    private val listSecurityHistory: List<HistorySecurityBookingData>,
    private val context: Context,
    private val onActionCompleted: (HistorySecurityBookingData, bookingCondId: Long) -> Unit
) : RecyclerView.Adapter<SecurityHistoryAdapter.MyViewHolder>() {

    override fun onCreateViewHolder(
        parent: ViewGroup,
        viewType: Int
    ) = MyViewHolder (
        LayoutInflater.from(parent.context).inflate(R.layout.activity_security_item,parent,false)
    )

    inner class MyViewHolder (viewItemSecurity: View): RecyclerView.ViewHolder(viewItemSecurity){
        private  var txtNumBooking = viewItemSecurity.findViewById<TextView>(R.id.txtValueBooking)
        private  var txtNumberPlate = viewItemSecurity.findViewById<TextView>(R.id.txtNumberPlate)
        private  var txtStatus = viewItemSecurity.findViewById<TextView>(R.id.txtValueStatus)
        private var txtSede = viewItemSecurity.findViewById<TextView>(R.id.txtSedeName)
        private  var btnSecuritySearch = viewItemSecurity.findViewById<Button>(R.id.btnSecuritySearch)


        fun getSecurityHistory(historySecurity: HistorySecurityBookingData){
            txtNumBooking.text = historySecurity.numberBookin
            txtNumberPlate.text = historySecurity.numberPlate
            txtStatus.text = historySecurity.status
            txtSede.text = historySecurity.sedeName

            btnSecuritySearch.setOnClickListener {
                // acción al hacer click en el boton
                val dialogView = LayoutInflater.from(context).inflate(R.layout.activity_security_dialog_confirm, null)
                if (dialogView!=null){
                    showValidateDialogBooking(dialogView,historySecurity)
                }
            }
        }

    }

    private fun showValidateDialogBooking(dialogView: View,historySecurity: HistorySecurityBookingData){
        val btnConfirmInside = dialogView.findViewById<Button>(R.id.btnAgreeBooking)
        val btnConfirmOutside = dialogView.findViewById<Button>(R.id.btnRefuseBooking)

        val txtBookingDate = dialogView.findViewById<TextView>(R.id.txtBookingDate)
        val txtBookingTime = dialogView.findViewById<TextView>(R.id.txtBookingTime)
        val txtParkingUbication = dialogView.findViewById<TextView>(R.id.txtParkingUbication)
        val txtParkingFloor = dialogView.findViewById<TextView>(R.id.txtParkingFloor)
        val txtSedeName = dialogView.findViewById<TextView>(R.id.txtSedeName)
        val txtNumberPlate = dialogView.findViewById<TextView>(R.id.txtNumberPlate)

        val date = historySecurity.bookingDate.split(" ")
        if(txtBookingDate != null){
            txtBookingDate.text = date[0]
        }
        if(txtBookingTime != null){
            txtBookingTime.text = date[1]
        }
        if(txtParkingUbication != null){
            txtParkingUbication.text = historySecurity.ubicationNumber
        }
        if(txtParkingFloor != null){
            txtParkingFloor.text = historySecurity.subUbicationNumber
        }
        if(txtSedeName != null){
            txtSedeName.text = historySecurity.sedeName
        }
        if(txtNumberPlate != null){
            txtNumberPlate.text = historySecurity.numberPlate
        }

        val currentCondition = BookingConditionEnum.fromConditionId(historySecurity.bookingConditionId);
        when(currentCondition){
            BookingConditionEnum.PENDING -> {
                btnConfirmInside.visibility = View.VISIBLE
                btnConfirmOutside.visibility = View.GONE

                btnConfirmInside.setOnClickListener {
                    // llamar al método que confirme el ingreso
                    Utilities.showDialogResultComponents(context,context.getString(R.string.message_success_security_inside))
                    historySecurity
                    onActionCompleted(historySecurity,2)
                }

            }
            BookingConditionEnum.INSIDE_OK -> {
                btnConfirmInside.visibility = View.GONE
                btnConfirmOutside.visibility = View.VISIBLE


                btnConfirmOutside.setOnClickListener {
                    // llamar al método que confirme la salida
                    Utilities.showDialogResultComponents(context,context.getString(R.string.message_success_security_outside))
                    onActionCompleted(historySecurity,3)

                }
            }
            BookingConditionEnum.OUTSIDE_OK -> {
                btnConfirmInside.visibility = View.GONE
                btnConfirmOutside.visibility = View.GONE
            }
            null -> {
                // Si llega un ID desconocido desde la API, ocultamos todo para evitar errores.
                btnConfirmInside.visibility = View.GONE
                btnConfirmOutside.visibility = View.GONE
            }
        }

        Utilities.showDialogInView(context,dialogView)
    }


    override fun onBindViewHolder(
        holder: MyViewHolder,
        position: Int
    ) {
        val history = listSecurityHistory[position]
        holder.getSecurityHistory(history)
    }

    override fun getItemCount(): Int {
        return listSecurityHistory.size
    }


}