package com.upn.aparca.app.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.upn.aparca.app.R
import com.upn.aparca.domain.dto.HistoryBookingData

class HistoryAdapter(
    private val historyList : List<HistoryBookingData>,
    private val context: Context
) : RecyclerView.Adapter<HistoryAdapter.MyViewHolder>() {


    class MyViewHolder (viewItem: View) : RecyclerView.ViewHolder(viewItem){
        private var txtDate = viewItem.findViewById<TextView>(R.id.txtDate)
        private var txtStatus = viewItem.findViewById<TextView>(R.id.txtStatus)
        private var txtNumberPlate = viewItem.findViewById<TextView>(R.id.txtNumberPlate)
        private var txtCampus = viewItem.findViewById<TextView>(R.id.txtSede)

        fun getHistory(history: HistoryBookingData){
            txtDate.text = history.date
            txtStatus.text = history.status
            txtNumberPlate.text = history.numberPlate
            txtCampus.text = history.campus


        }

    }

    override fun onCreateViewHolder(
        parent: ViewGroup,
        viewType: Int
    )= MyViewHolder (
        LayoutInflater.from(parent.context).inflate(R.layout.activity_history_item,parent,false)
    )

    override fun onBindViewHolder(
        holder: MyViewHolder,
        position: Int
    ) {
        val history = historyList[position]
        holder.getHistory(history)
    }

    override fun getItemCount(): Int {
        return historyList.size
    }


}