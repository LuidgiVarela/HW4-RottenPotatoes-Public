class Movie < ApplicationRecord
  def self.all_ratings
    %w[G PG PG-13 R NC-17]
  end

  def self.with_same_director_as(movie)
    where(director: movie.director)
  end
end
