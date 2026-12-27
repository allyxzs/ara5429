# Command-line demo for ARA 5429 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5429"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5429.summary(lang)
puts Ara5429.privacy_note(lang)
puts
puts "== Ideas =="
Ara5429::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5429.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5429.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5429.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5429::Task.new("venue", true), Ara5429::Task.new("cake")]
guests = [Ara5429::Guest.new("Ana", 1, true), Ara5429::Guest.new("Bob", 1)]
moments = [Ara5429::Moment.new("19:00", "arrival"), Ara5429::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5429.tasks_done(tasks)}/#{tasks.size} (#{Ara5429.progress(Ara5429.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5429.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5429.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5429.budget_share(195.5, guests.size)}"
puts Ara5429.retrospective(moments, lang)
puts Ara5429.welcome("Allyson", lang)
