# Command-line demo for ARA 5550 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5550"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5550.summary(lang)
puts Ara5550.privacy_note(lang)
puts
puts "== Ideas =="
Ara5550::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5550.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5550.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5550.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5550::Task.new("venue", true), Ara5550::Task.new("cake")]
guests = [Ara5550::Guest.new("Ana", 1, true), Ara5550::Guest.new("Bob", 1)]
moments = [Ara5550::Moment.new("19:00", "arrival"), Ara5550::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5550.tasks_done(tasks)}/#{tasks.size} (#{Ara5550.progress(Ara5550.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5550.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5550.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5550.budget_share(195.5, guests.size)}"
puts Ara5550.retrospective(moments, lang)
puts Ara5550.welcome("Allyson", lang)
