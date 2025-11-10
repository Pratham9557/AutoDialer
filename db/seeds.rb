# db/seeds.rb

def random_indian_number
  # Indian numbers: +91 9XXXXXXXXX (10 digits starting with 9)
  "+91" + (9000000000 + rand(1000000000)).to_s
end

100.times do
  PhoneNumber.create(number: random_indian_number, status: "pending")
end
