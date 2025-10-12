require "rails_helper"

RSpec.describe TempsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/temps").to route_to("temps#index")
    end

    it "routes to #new" do
      expect(get: "/temps/new").to route_to("temps#new")
    end

    it "routes to #show" do
      expect(get: "/temps/1").to route_to("temps#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/temps/1/edit").to route_to("temps#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/temps").to route_to("temps#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/temps/1").to route_to("temps#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/temps/1").to route_to("temps#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/temps/1").to route_to("temps#destroy", id: "1")
    end
  end
end
