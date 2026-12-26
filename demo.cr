# Command-line demo for ARA 4471 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4471"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4471.summary(lang)
puts Ara4471.privacy_note(lang)
puts
puts "== Ideas =="
Ara4471::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4471.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4471.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4471.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4471::Task.new("venue", true), Ara4471::Task.new("cake")]
guests = [Ara4471::Guest.new("Ana", 1, true), Ara4471::Guest.new("Bob", 1)]
moments = [Ara4471::Moment.new("19:00", "arrival"), Ara4471::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4471.tasks_done(tasks)}/#{tasks.size} (#{Ara4471.progress(Ara4471.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4471.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4471.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4471.budget_share(195.5, guests.size)}"
puts Ara4471.retrospective(moments, lang)
puts Ara4471.welcome("Allyson", lang)
