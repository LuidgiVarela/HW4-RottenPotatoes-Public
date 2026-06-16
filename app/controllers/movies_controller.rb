class MoviesController < ApplicationController
  before_action :set_movie, only: %i[ show edit update destroy find_by_same_director ]

  # GET /movies or /movies.json
  def index
    @sort = params[:sort]
    @all_ratings = Movie.all_ratings
    @selected_ratings =
      if params.key?(:ratings_submitted)
        params.fetch(:ratings, {}).keys
      else
        @all_ratings
      end

    movies = Movie.where(rating: @selected_ratings)

    @movies =
      case @sort
      when "title"
        movies.order(:title)
      when "release_date"
        movies.order(:release_date)
      else
        movies
      end
  end

  # GET /movies/1 or /movies/1.json
  def show
  end

  def find_by_same_director
    if @movie.director.blank?
      redirect_to movies_path, notice: "'#{@movie.title}' has no director info"
      return
    end

    @movies = Movie.with_same_director_as(@movie)
  end

  # GET /movies/new
  def new
    @movie = Movie.new
  end

  # GET /movies/1/edit
  def edit
  end

  # POST /movies or /movies.json
  def create
    @movie = Movie.new(movie_params)

    respond_to do |format|
      if @movie.save
        format.html { redirect_to @movie, notice: "Filme criado com sucesso." }
        format.json { render :show, status: :created, location: @movie }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @movie.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /movies/1 or /movies/1.json
  def update
    respond_to do |format|
      if @movie.update(movie_params)
        format.html { redirect_to @movie, notice: "Filme atualizado com sucesso.", status: :see_other }
        format.json { render :show, status: :ok, location: @movie }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @movie.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /movies/1 or /movies/1.json
  def destroy
    @movie.destroy!

    respond_to do |format|
      format.html { redirect_to movies_path, notice: "Filme removido com sucesso.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup between RESTful actions.
    def set_movie
      @movie = Movie.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def movie_params
      params.expect(movie: [ :title, :rating, :release_date, :description, :director ])
    end
end
