# Command-line demo for ARA 5573 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5573"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5573.summary(lang)
puts Ara5573.privacy_note(lang)
puts
puts "== Ideas =="
Ara5573::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5573.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5573.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5573.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5573::Task.new("venue", true), Ara5573::Task.new("cake")]
guests = [Ara5573::Guest.new("Ana", 1, true), Ara5573::Guest.new("Bob", 1)]
moments = [Ara5573::Moment.new("19:00", "arrival"), Ara5573::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5573.tasks_done(tasks)}/#{tasks.size} (#{Ara5573.progress(Ara5573.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5573.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5573.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5573.budget_share(195.5, guests.size)}"
puts Ara5573.retrospective(moments, lang)
puts Ara5573.welcome("Allyson", lang)
