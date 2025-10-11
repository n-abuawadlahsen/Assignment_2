# Clear existing data
puts "Clearing existing data..."
UserBadge.destroy_all
ProgressEntry.destroy_all
ChallengeParticipant.destroy_all
Challenge.destroy_all
Badge.destroy_all
User.destroy_all

puts "Creating users..."
# Create admin user
admin = User.create!(
  name: "Admin User",
  email: "admin@fitnessapp.com",
  password: "password123",
  password_confirmation: "password123",
  is_admin: true
)

# Create regular users
users = []
users_data = [
  { name: "John Smith", email: "john@example.com" },
  { name: "Emma Johnson", email: "emma@example.com" },
  { name: "Michael Brown", email: "michael@example.com" },
  { name: "Sarah Davis", email: "sarah@example.com" },
  { name: "James Wilson", email: "james@example.com" },
  { name: "Lisa Anderson", email: "lisa@example.com" },
  { name: "David Martinez", email: "david@example.com" },
  { name: "Jennifer Garcia", email: "jennifer@example.com" },
  { name: "Robert Rodriguez", email: "robert@example.com" },
  { name: "Maria Lopez", email: "maria@example.com" },
  { name: "William Taylor", email: "william@example.com" },
  { name: "Jessica Thomas", email: "jessica@example.com" },
  { name: "Christopher Lee", email: "christopher@example.com" },
  { name: "Amanda White", email: "amanda@example.com" }
]

users_data.each do |user_data|
  users << User.create!(
    name: user_data[:name],
    email: user_data[:email],
    password: "password123",
    password_confirmation: "password123",
    is_admin: false
  )
end

puts "Created #{users.count + 1} users (including admin)"

puts "Creating badges..."
badges = []
badges_data = [
  { name: "First Steps", description: "Join your first challenge" },
  { name: "Consistency Champion", description: "Log progress for 7 consecutive days" },
  { name: "100 Points", description: "Earn 100 total points across all challenges" },
  { name: "Challenge Winner", description: "Win first place in a challenge" },
  { name: "Social Butterfly", description: "Join 5 different challenges" },
  { name: "Dedication Award", description: "Complete a 30-day challenge" },
  { name: "Point Master", description: "Earn 500 total points" },
  { name: "Early Bird", description: "Log progress before 8 AM" }
]

badges_data.each do |badge_data|
  badges << Badge.create!(badge_data)
end

puts "Created #{badges.count} badges"

puts "Creating challenges..."
challenges = []

# Active challenges
challenges << Challenge.create!(
  title: "10,000 Steps Daily",
  description: "Walk 10,000 steps every day for 30 days. Track your daily steps and stay consistent!",
  category: "Fitness",
  start_date: 20.days.ago,
  end_date: 10.days.from_now,
  point_rule: "10 points per day when you reach 10,000 steps",
  creator: admin
)

challenges << Challenge.create!(
  title: "Morning Meditation",
  description: "Start your day with 10 minutes of meditation. Build a mindful morning routine.",
  category: "Wellness",
  start_date: 15.days.ago,
  end_date: 15.days.from_now,
  point_rule: "5 points for each meditation session completed",
  creator: users[0]
)

challenges << Challenge.create!(
  title: "Hydration Challenge",
  description: "Drink 8 glasses of water daily. Stay hydrated and feel energized!",
  category: "Health",
  start_date: 10.days.ago,
  end_date: 20.days.from_now,
  point_rule: "1 point per glass of water (max 8 points/day)",
  creator: users[1]
)

challenges << Challenge.create!(
  title: "30-Day Plank Challenge",
  description: "Build core strength with daily planks. Start with 30 seconds and work your way up!",
  category: "Fitness",
  start_date: 25.days.ago,
  end_date: 5.days.from_now,
  point_rule: "Points based on plank duration: 30s=5pts, 60s=10pts, 90s+=15pts",
  creator: users[2]
)

challenges << Challenge.create!(
  title: "Digital Detox Evening",
  description: "No screens for 2 hours before bedtime. Improve your sleep quality!",
  category: "Wellness",
  start_date: 12.days.ago,
  end_date: 18.days.from_now,
  point_rule: "10 points for each screen-free evening",
  creator: users[3]
)

# Upcoming challenges
challenges << Challenge.create!(
  title: "Healthy Eating Week",
  description: "Eat 5 servings of fruits and vegetables daily for one week.",
  category: "Nutrition",
  start_date: 5.days.from_now,
  end_date: 12.days.from_now,
  point_rule: "2 points per serving (max 10 points/day)",
  creator: users[4]
)

challenges << Challenge.create!(
  title: "Yoga Journey",
  description: "Practice yoga for 20 minutes, 4 times per week.",
  category: "Fitness",
  start_date: 7.days.from_now,
  end_date: 37.days.from_now,
  point_rule: "15 points per yoga session",
  creator: users[5]
)

# Completed challenges
challenges << Challenge.create!(
  title: "January Step Challenge",
  description: "Walk 5,000 steps daily throughout January.",
  category: "Fitness",
  start_date: 60.days.ago,
  end_date: 30.days.ago,
  point_rule: "5 points per day when goal is reached",
  creator: users[6]
)

challenges << Challenge.create!(
  title: "Gratitude Journal",
  description: "Write three things you're grateful for each day.",
  category: "Wellness",
  start_date: 45.days.ago,
  end_date: 25.days.ago,
  point_rule: "3 points per daily entry",
  creator: users[7]
)

challenges << Challenge.create!(
  title: "Strength Training Basics",
  description: "Complete 3 strength training sessions per week.",
  category: "Fitness",
  start_date: 50.days.ago,
  end_date: 20.days.ago,
  point_rule: "20 points per workout session",
  creator: users[8]
)

puts "Created #{challenges.count} challenges"

puts "Creating challenge participants..."
participants_count = 0

# Add participants to active challenges
active_challenges = challenges.first(5)
active_challenges.each_with_index do |challenge, index|
  # Each active challenge has 6-10 participants
  num_participants = rand(6..10)
  selected_users = users.sample(num_participants)

  selected_users.each do |user|
    ChallengeParticipant.create!(
      challenge: challenge,
      user: user,
      join_date: challenge.start_date + rand(0..5).days
    )
    participants_count += 1
  end
end

# Add participants to completed challenges
completed_challenges = challenges.last(3)
completed_challenges.each do |challenge|
  num_participants = rand(5..8)
  selected_users = users.sample(num_participants)

  selected_users.each do |user|
    ChallengeParticipant.create!(
      challenge: challenge,
      user: user,
      join_date: challenge.start_date + rand(0..3).days
    )
    participants_count += 1
  end
end

puts "Created #{participants_count} challenge participants"

puts "Creating progress entries..."
progress_count = 0

# Create progress entries for active challenges
active_challenges.each do |challenge|
  challenge.challenge_participants.each do |participant|
    # Each participant has logged progress between 5-15 times
    num_entries = rand(5..15)

    num_entries.times do |i|
      entry_date = participant.join_date + (i + 1).days
      next if entry_date > Time.current || entry_date > challenge.end_date

      # Vary points based on challenge
      points = case challenge.category
      when "Fitness"
        rand(5..15)
      when "Wellness"
        rand(3..10)
      when "Health"
        rand(1..8)
      else
        rand(5..10)
      end

      ProgressEntry.create!(
        challenge: challenge,
        user: participant.user,
        entry_date: entry_date,
        points: points
      )
      progress_count += 1
    end
  end
end

# Create progress entries for completed challenges
completed_challenges.each do |challenge|
  challenge.challenge_participants.each do |participant|
    # Completed challenges have full history
    days = (challenge.end_date.to_date - participant.join_date.to_date).to_i
    num_entries = [days, rand(15..25)].min

    num_entries.times do |i|
      entry_date = participant.join_date + (i + 1).days
      next if entry_date > challenge.end_date

      points = rand(5..20)

      ProgressEntry.create!(
        challenge: challenge,
        user: participant.user,
        entry_date: entry_date,
        points: points
      )
      progress_count += 1
    end
  end
end

puts "Created #{progress_count} progress entries"

puts "Awarding badges to users..."
user_badges_count = 0

# Award "First Steps" badge to all participants
ChallengeParticipant.select(:user_id).distinct.each do |participant|
  UserBadge.create!(
    user_id: participant.user_id,
    badge: badges.find { |b| b.name == "First Steps" },
    awarded_at: User.find(participant.user_id).challenge_participants.minimum(:join_date)
  )
  user_badges_count += 1
end

# Award "Social Butterfly" to users who joined 5+ challenges
users_with_many_challenges = ChallengeParticipant.group(:user_id).having("COUNT(*) >= 5").count
users_with_many_challenges.each do |user_id, _count|
  UserBadge.create!(
    user_id: user_id,
    badge: badges.find { |b| b.name == "Social Butterfly" },
    awarded_at: 5.days.ago
  )
  user_badges_count += 1
end

# Award "100 Points" to users with 100+ points
ChallengeParticipant.where("points >= 100").each do |participant|
  next if UserBadge.exists?(user_id: participant.user_id, badge_id: badges.find { |b| b.name == "100 Points" }.id)

  UserBadge.create!(
    user_id: participant.user_id,
    badge: badges.find { |b| b.name == "100 Points" },
    awarded_at: 3.days.ago
  )
  user_badges_count += 1
end

# Award "Challenge Winner" to top scorer in each completed challenge
completed_challenges.each do |challenge|
  winner = challenge.challenge_participants.order(points: :desc).first
  next unless winner

  UserBadge.create!(
    user_id: winner.user_id,
    badge: badges.find { |b| b.name == "Challenge Winner" },
    awarded_at: challenge.end_date + 1.day
  )
  user_badges_count += 1
end

puts "Awarded #{user_badges_count} badges"

puts "\n" + "=" * 50
puts "Seed data created successfully!"
puts "=" * 50
puts "Users: #{User.count} (1 admin, #{User.count - 1} regular users)"
puts "Challenges: #{Challenge.count}"
puts "  - Active: #{Challenge.active.count}"
puts "  - Upcoming: #{Challenge.upcoming.count}"
puts "  - Completed: #{Challenge.completed.count}"
puts "Challenge Participants: #{ChallengeParticipant.count}"
puts "Progress Entries: #{ProgressEntry.count}"
puts "Badges: #{Badge.count}"
puts "User Badges Earned: #{UserBadge.count}"
puts "=" * 50
puts "\nLogin credentials:"
puts "Admin - Email: admin@fitnessapp.com, Password: password123"
puts "Users - Email: any user email above, Password: password123"
puts "=" * 50
