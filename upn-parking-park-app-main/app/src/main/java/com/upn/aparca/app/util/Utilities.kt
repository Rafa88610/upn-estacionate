package com.upn.aparca.app.util

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.widget.Button
import android.widget.ImageView
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import com.google.android.material.datepicker.MaterialDatePicker
import com.google.android.material.timepicker.MaterialTimePicker
import com.upn.aparca.app.R
import com.upn.aparca.domain.constante.Constants
import com.upn.aparca.domain.constante.Constants.DATE_FORMAT
import com.upn.aparca.domain.constante.Constants.TIME_FORMAT
import com.upn.aparca.domain.constante.Constants.TIME_ZONE
import org.threeten.bp.Instant
import org.threeten.bp.LocalDate
import org.threeten.bp.LocalTime
import org.threeten.bp.ZoneId
import org.threeten.bp.ZonedDateTime
import org.threeten.bp.format.DateTimeFormatter

object Utilities {
    private var currentDialog: AlertDialog? = null

    /**
     * Convierte un timestamp (en milisegundos) a una fecha formateada como String.
     */
    fun toFormattedDateOrTimeString(selection: Long,format:String): String {
        val dateTime = Instant.ofEpochMilli(selection)
            .atZone(ZoneId.of(TIME_ZONE)) // Usa la zona horaria correcta
        val formatter = DateTimeFormatter.ofPattern(format)
        return dateTime.format(formatter)
    }

    fun validateSelectedDateAndTime(selectedDate:String, selectedTime:String):Boolean{
        return selectedDate.isNotEmpty() && selectedTime.isNotEmpty()
    }

    fun validateLessThanCurrentDate(selectedDate:String, selectedTime:String):Boolean{
        val dateFormatter = DateTimeFormatter.ofPattern(DATE_FORMAT)
        val timeFormatter = DateTimeFormatter.ofPattern(TIME_FORMAT)

        val parseDate = LocalDate.parse(selectedDate, dateFormatter)
        val parseTime = LocalTime.parse(selectedTime,timeFormatter)

        val selectedCurrentDateTime = ZonedDateTime.of(
            parseDate,
            parseTime ,
            ZoneId.of(TIME_ZONE)
        )

        val currentZonedDateTime = ZonedDateTime.now(ZoneId.of(TIME_ZONE))
        return selectedCurrentDateTime.isBefore(currentZonedDateTime)
    }

    fun showGenericMessage(context: Context,dialog: View, btnClose: Button){
        // Configura y muestra el AlertDialog
        val alerMessage = AlertDialog.Builder(context)
            .setView(dialog)
            .setCancelable(false)
            .create()
        alerMessage.create();

        btnClose.setOnClickListener {
            alerMessage.dismiss()
        }
        alerMessage.show()
    }


    fun compareDatetimeAndShowResult(context:Context,txtShowDateBooking: String,txtShowTimeBooking: String, message:String){
        val dialogViewError = LayoutInflater.from(context).inflate(R.layout.activity_dialog_result, null)
        val textResult = dialogViewError.findViewById<TextView>(R.id.txtResultMessage)
        val logoMessage = dialogViewError.findViewById<ImageView>(R.id.imgResultIcon)
        //val btnOk = dialogViewError.findViewById<Button>(R.id.btnOk)

        logoMessage.setImageResource(R.drawable.errorresult)
        if(validateSelectedDateAndTime(
                txtShowDateBooking,txtShowTimeBooking)){
            if(!validateLessThanCurrentDate(txtShowDateBooking,txtShowTimeBooking)){
                textResult.text = message
                logoMessage.setImageResource(R.drawable.successresult)

            }else{
                textResult.text = context.getString(R.string.message_error_datetime)
            }
        }else{
            textResult.text = context.getString(R.string.message_error_not_empty_datetime)
        }
        //showGenericMessage(context,dialogViewError,btnOk)

    }

    fun initDatePicket(): MaterialDatePicker<Long> {
        return MaterialDatePicker.Builder.datePicker()
            .setTitleText("Seleccione una fecha")
            .build()


    }


    fun initTimePicker(): MaterialTimePicker {
        return MaterialTimePicker.Builder()
            .setTimeFormat(com.google.android.material.timepicker.TimeFormat.CLOCK_24H)
            .setInputMode(MaterialTimePicker.INPUT_MODE_CLOCK)
            .setTitleText("Seleccione una hora")
            .build()
    }

    fun configDateAndTimePicker(
        context: Context,
        datePicker: MaterialDatePicker<Long>,
        timePicker: MaterialTimePicker,
        btnSelectedDate: View,
        btnSelectedTime: View,
        txtShowDateBooking: TextView,
        txtShowTimeBooking: TextView,
        fragmentManager: androidx.fragment.app.FragmentManager
    ) {
        // Configura el listener para mostrar el DatePicker
        btnSelectedDate.setOnClickListener {
            datePicker.show(fragmentManager, "DATE_PICKER_TAG")
        }

        // Cuando el usuario selecciona una fecha, muestra el TimePicker
        datePicker.addOnPositiveButtonClickListener { selection ->
            txtShowDateBooking.text = toFormattedDateOrTimeString(selection, Constants.DATE_FORMAT)
        }

        btnSelectedTime.setOnClickListener {
            timePicker.show(fragmentManager, "TIME_PICKER_TAG")
        }
        // Cuando el usuario selecciona una hora, actualiza el TextView
        timePicker.addOnPositiveButtonClickListener {
            txtShowTimeBooking.text =
                String.format("%02d:%02d", timePicker.hour, timePicker.minute)
        }
    }

    fun hideDialog() {
        currentDialog?.dismiss()
        currentDialog = null // Limpia la referencia después de cerrarlo
    }
    fun showDialogInView(context: Context, dialogView: View): AlertDialog {
        val alertDialog = AlertDialog.Builder(context)
            .setView(dialogView)
            .setCancelable(true)
            .create()
        // Guarda la referencia al nuevo diálogo
        currentDialog = alertDialog
        alertDialog.show()
        return alertDialog
    }

    fun showDialogResultComponents(context: Context, message:String){
        val dialogViewMessage = LayoutInflater.from(context).inflate(R.layout.activity_dialog_result, null)
        val btnOk = dialogViewMessage.findViewById<Button>(R.id.btnOk)
        val textResult = dialogViewMessage.findViewById<TextView>(R.id.txtResultMessage)
        textResult.text = message
        showGenericMessage(context,dialogViewMessage,btnOk)
    }
   }