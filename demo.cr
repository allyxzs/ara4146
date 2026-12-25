# Command-line demo for ARA 4146 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4146"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4146.summary(lang)
puts Ara4146.privacy_note(lang)
puts
puts "== Ideas =="
Ara4146::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4146.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4146.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4146.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4146::Task.new("venue", true), Ara4146::Task.new("cake")]
guests = [Ara4146::Guest.new("Ana", 1, true), Ara4146::Guest.new("Bob", 1)]
moments = [Ara4146::Moment.new("19:00", "arrival"), Ara4146::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4146.tasks_done(tasks)}/#{tasks.size} (#{Ara4146.progress(Ara4146.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4146.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4146.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4146.budget_share(195.5, guests.size)}"
puts Ara4146.retrospective(moments, lang)
puts Ara4146.welcome("Allyson", lang)
