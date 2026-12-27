# Command-line demo for ARA 5315 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5315"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5315.summary(lang)
puts Ara5315.privacy_note(lang)
puts
puts "== Ideas =="
Ara5315::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5315.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5315.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5315.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5315::Task.new("venue", true), Ara5315::Task.new("cake")]
guests = [Ara5315::Guest.new("Ana", 1, true), Ara5315::Guest.new("Bob", 1)]
moments = [Ara5315::Moment.new("19:00", "arrival"), Ara5315::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5315.tasks_done(tasks)}/#{tasks.size} (#{Ara5315.progress(Ara5315.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5315.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5315.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5315.budget_share(195.5, guests.size)}"
puts Ara5315.retrospective(moments, lang)
puts Ara5315.welcome("Allyson", lang)
