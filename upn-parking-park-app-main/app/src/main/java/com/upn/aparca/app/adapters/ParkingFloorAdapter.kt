package com.upn.aparca.app.adapters

import android.content.Context
import android.view.View
import android.view.ViewGroup
import android.widget.ArrayAdapter
import android.widget.TextView
import com.upn.aparca.domain.dto.ParkingFloorData

class ParkingFloorAdapter (
   context: Context,
   private val spinnerOptions : List<ParkingFloorData>
) : ArrayAdapter<ParkingFloorData>(context,android.R.layout.simple_spinner_dropdown_item, spinnerOptions) {
    override fun getItem(position: Int): ParkingFloorData? {
        return spinnerOptions[position]
    }

    override fun getCount(): Int {
        return spinnerOptions.size
    }

    override fun getItemId(position: Int): Long {

        return spinnerOptions[position].id
    }

    override fun getView(position: Int, convertView: View?, parent: ViewGroup): View {
        val view = super.getView(position, convertView, parent) as TextView
        view.text = spinnerOptions[position].name
        return view
    }

    override fun getDropDownView(position: Int, convertView: View?, parent: ViewGroup): View {
        val view = super.getDropDownView(position, convertView, parent) as TextView
        view.text = spinnerOptions[position].name
        view.id = spinnerOptions[position].id.toInt()
        return view
    }



}