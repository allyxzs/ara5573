require "spec"
require "../src/ara5573"

describe Ara5573 do
  it "identifies itself in three languages" do
    Ara5573.summary("en").should contain("ARA 5573")
    Ara5573.summary("pt").should contain("ARA 5573")
    Ara5573.summary("es").should contain("ARA 5573")
  end

  it "has ideas in EN, PT and ES" do
    Ara5573::IDEAS.size.should eq(4)
    Ara5573::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5573.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5573::Task.new("a", true), Ara5573::Task.new("b")]
    Ara5573.tasks_done(tasks).should eq(1)
    guests = [Ara5573::Guest.new("Ana", 1, true), Ara5573::Guest.new("Bob", 2)]
    Ara5573.confirmed_count(guests).should eq(1)
    Ara5573.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5573.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5573::Moment.new("20:00", "toast"), Ara5573::Moment.new("19:00", "arrival")]
    Ara5573.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5573.search_ideas("", "en").size.should eq(4)
    Ara5573.privacy_note("en").should contain("device")
    Ara5573.privacy_note("pt").should contain("aparelho")
    Ara5573.privacy_note("es").should contain("dispositivo")
  end
end
