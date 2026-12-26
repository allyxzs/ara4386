# Command-line demo for ARA 4386 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4386"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4386.summary(lang)
puts Ara4386.privacy_note(lang)
puts
puts "== Ideas =="
Ara4386::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4386.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4386.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4386.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4386::Task.new("venue", true), Ara4386::Task.new("cake")]
guests = [Ara4386::Guest.new("Ana", 1, true), Ara4386::Guest.new("Bob", 1)]
moments = [Ara4386::Moment.new("19:00", "arrival"), Ara4386::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4386.tasks_done(tasks)}/#{tasks.size} (#{Ara4386.progress(Ara4386.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4386.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4386.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4386.budget_share(195.5, guests.size)}"
puts Ara4386.retrospective(moments, lang)
puts Ara4386.welcome("Allyson", lang)
