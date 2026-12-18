# frozen_string_literal: true

# This controller passes through data from Bibdata and allows us
# to control who can access that data to prevent bots from
# overwhelming the Alma API
class AvailabilityController < ApplicationController
  include Requests::Bibdata

  def availability
    ids = params[:bib_ids]
    results = get_availability(ids, deep: params[:deep])

    respond_to do |wants|
      wants.json { render json: results }
    end
  end

  def scsb_availability
    barcodes = params[:barcodes]
    scsb_ids = params[:scsb_id]

    results = if barcodes.present?
                get_scsb_availability_from_barcodes(barcodes)
              else
                get_scsb_availability_from_ids(scsb_ids)
              end

    respond_to do |wants|
      wants.json { render json: results }
    end
  end
end
