# Command-line demo for ARA 4147 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4147"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4147.summary(lang)
puts Ara4147.privacy_note(lang)
puts
puts "== Ideas =="
Ara4147::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4147.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4147.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4147.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4147::Task.new("venue", true), Ara4147::Task.new("cake")]
guests = [Ara4147::Guest.new("Ana", 1, true), Ara4147::Guest.new("Bob", 1)]
moments = [Ara4147::Moment.new("19:00", "arrival"), Ara4147::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4147.tasks_done(tasks)}/#{tasks.size} (#{Ara4147.progress(Ara4147.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4147.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4147.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4147.budget_share(195.5, guests.size)}"
puts Ara4147.retrospective(moments, lang)
puts Ara4147.welcome("Allyson", lang)
