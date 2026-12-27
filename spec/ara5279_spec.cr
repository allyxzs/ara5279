require "spec"
require "../src/ara5279"

describe Ara5279 do
  it "identifies itself in three languages" do
    Ara5279.summary("en").should contain("ARA 5279")
    Ara5279.summary("pt").should contain("ARA 5279")
    Ara5279.summary("es").should contain("ARA 5279")
  end

  it "has ideas in EN, PT and ES" do
    Ara5279::IDEAS.size.should eq(4)
    Ara5279::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5279.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5279::Task.new("a", true), Ara5279::Task.new("b")]
    Ara5279.tasks_done(tasks).should eq(1)
    guests = [Ara5279::Guest.new("Ana", 1, true), Ara5279::Guest.new("Bob", 2)]
    Ara5279.confirmed_count(guests).should eq(1)
    Ara5279.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5279.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5279::Moment.new("20:00", "toast"), Ara5279::Moment.new("19:00", "arrival")]
    Ara5279.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5279.search_ideas("", "en").size.should eq(4)
    Ara5279.privacy_note("en").should contain("device")
    Ara5279.privacy_note("pt").should contain("aparelho")
    Ara5279.privacy_note("es").should contain("dispositivo")
  end
end
