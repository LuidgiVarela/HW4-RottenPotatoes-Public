require "rails_helper"

RSpec.describe Movie, type: :model do
  describe ".with_same_director_as" do
    it "finds movies by the same director" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25", director: "George Lucas")
      same_director = Movie.create!(title: "THX-1138", rating: "R", release_date: "1971-03-11", director: "George Lucas")

      expect(Movie.with_same_director_as(movie)).to include(movie, same_director)
    end

    it "does not find movies by different directors" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25", director: "George Lucas")
      other_director = Movie.create!(title: "Blade Runner", rating: "R", release_date: "1982-06-25", director: "Ridley Scott")

      expect(Movie.with_same_director_as(movie)).not_to include(other_director)
    end
  end
end
