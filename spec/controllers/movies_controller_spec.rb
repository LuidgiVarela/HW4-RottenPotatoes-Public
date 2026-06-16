require "rails_helper"

RSpec.describe MoviesController, type: :controller do
  render_views

  let(:movie_params) do
    {
      title: "Star Wars",
      rating: "PG",
      release_date: "1977-05-25",
      director: "George Lucas",
      description: "Space opera"
    }
  end

  describe "GET #index" do
    before do
      Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25")
      Movie.create!(title: "Alien", rating: "R", release_date: "1979-05-25")
    end

    it "shows all ratings by default" do
      get :index

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Star Wars", "Alien")
    end

    it "filters by selected ratings" do
      get :index, params: { ratings_submitted: "1", ratings: { "PG" => "1" } }

      expect(response.body).to include("Star Wars")
      expect(response.body).not_to include("Alien")
    end

    it "sorts by title" do
      get :index, params: { sort: "title" }

      expect(response.body.index("Alien")).to be < response.body.index("Star Wars")
    end

    it "sorts by release date" do
      get :index, params: { sort: "release_date" }

      expect(response.body.index("Star Wars")).to be < response.body.index("Alien")
    end
  end

  describe "GET #find_by_same_director" do
    it "shows movies with the same director when the movie has director info" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25", director: "George Lucas")
      Movie.create!(title: "THX-1138", rating: "R", release_date: "1971-03-11", director: "George Lucas")
      Movie.create!(title: "Blade Runner", rating: "R", release_date: "1982-06-25", director: "Ridley Scott")

      get :find_by_same_director, params: { id: movie.id }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Star Wars", "THX-1138")
      expect(response.body).not_to include("Blade Runner")
    end

    it "redirects to the movies list when the movie has no director info" do
      movie = Movie.create!(title: "Mystery Movie", rating: "PG", release_date: "2000-01-01", director: "")

      get :find_by_same_director, params: { id: movie.id }

      expect(response).to redirect_to(movies_path)
      expect(flash[:notice]).to eq("'Mystery Movie' has no director info")
    end
  end

  describe "GET #new" do
    it "builds a new movie" do
      get :new

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Salvar filme")
    end
  end

  describe "POST #create" do
    it "creates a movie from permitted params" do
      expect {
        post :create, params: { movie: movie_params }
      }.to change(Movie, :count).by(1)

      expect(Movie.last.director).to eq("George Lucas")
      expect(response).to redirect_to(movie_path(Movie.last))
    end

    it "renders the form when the movie cannot be saved" do
      allow_any_instance_of(Movie).to receive(:save).and_return(false)

      post :create, params: { movie: movie_params }

      expect(response).to have_http_status(422)
      expect(response.body).to include("Salvar filme")
    end

    it "renders JSON for failed creates" do
      allow_any_instance_of(Movie).to receive(:save).and_return(false)

      post :create, params: { movie: movie_params }, format: :json

      expect(response).to have_http_status(422)
    end
  end

  describe "PATCH #update" do
    it "updates director info" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25")

      patch :update, params: { id: movie.id, movie: movie_params }

      expect(movie.reload.director).to eq("George Lucas")
      expect(response).to redirect_to(movie_path(movie))
    end

    it "renders the edit page when update fails" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25")
      allow_any_instance_of(Movie).to receive(:update).and_return(false)

      patch :update, params: { id: movie.id, movie: movie_params }

      expect(response).to have_http_status(422)
      expect(response.body).to include("Salvar filme")
    end

    it "renders JSON for failed updates" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25")
      allow_any_instance_of(Movie).to receive(:update).and_return(false)

      patch :update, params: { id: movie.id, movie: movie_params }, format: :json

      expect(response).to have_http_status(422)
    end
  end

  describe "DELETE #destroy" do
    it "removes a movie" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25")

      expect {
        delete :destroy, params: { id: movie.id }
      }.to change(Movie, :count).by(-1)
      expect(response).to redirect_to(movies_path)
    end

    it "returns no content for JSON deletes" do
      movie = Movie.create!(title: "Star Wars", rating: "PG", release_date: "1977-05-25")

      delete :destroy, params: { id: movie.id }, format: :json

      expect(response).to have_http_status(:no_content)
    end
  end
end
