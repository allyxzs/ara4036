# Command-line demo for ARA 4036 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4036"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4036.summary(lang)
puts Ara4036.privacy_note(lang)
puts
puts "== Ideas =="
Ara4036::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4036.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4036.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4036.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4036::Task.new("venue", true), Ara4036::Task.new("cake")]
guests = [Ara4036::Guest.new("Ana", 1, true), Ara4036::Guest.new("Bob", 1)]
moments = [Ara4036::Moment.new("19:00", "arrival"), Ara4036::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4036.tasks_done(tasks)}/#{tasks.size} (#{Ara4036.progress(Ara4036.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4036.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4036.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4036.budget_share(195.5, guests.size)}"
puts Ara4036.retrospective(moments, lang)
puts Ara4036.welcome("Allyson", lang)
