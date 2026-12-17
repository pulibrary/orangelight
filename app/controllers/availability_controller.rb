# frozen_string_literal: true

class AvailabilityController < ApplicationController
  include Requests::Bibdata

  def availability
    ids = params[:bib_ids]
    results = get_availability(ids, params[:deep])

    respond_to do |wants|
      wants.json { render json: results }
    end
  end

  def scsb_availability
    barcodes = params[:barcodes]
    scsb_ids = params[:scsb_id]

    if barcodes.present?
      results = get_scsb_availability_from_barcodes(barcodes)
    else
      results = get_scsb_availability_from_ids(scsb_ids)
    end

    respond_to do |wants|
      wants.json { render json: results }
    end
  end
end
