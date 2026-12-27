# Command-line demo for ARA 5279 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5279"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5279.summary(lang)
puts Ara5279.privacy_note(lang)
puts
puts "== Ideas =="
Ara5279::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5279.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5279.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5279.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5279::Task.new("venue", true), Ara5279::Task.new("cake")]
guests = [Ara5279::Guest.new("Ana", 1, true), Ara5279::Guest.new("Bob", 1)]
moments = [Ara5279::Moment.new("19:00", "arrival"), Ara5279::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5279.tasks_done(tasks)}/#{tasks.size} (#{Ara5279.progress(Ara5279.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5279.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5279.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5279.budget_share(195.5, guests.size)}"
puts Ara5279.retrospective(moments, lang)
puts Ara5279.welcome("Allyson", lang)
