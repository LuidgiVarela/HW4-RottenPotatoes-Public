module NavigationHelpers
  def path_to(page_name)
    case page_name
    when /^the home\s?page$/
      "/"
    when /^the RottenPotatoes home page/
      "/movies"
    when /^the Create New Movie page/
      "/movies/new"
    when /^the edit page for "([^"]*)"$/
      edit_movie_path(Movie.find_by!(title: $1))
    when /^the details page for "([^"]*)"$/
      movie_path(Movie.find_by!(title: $1))
    else
      begin
        page_name =~ /^the (.*) page$/
        path_components = $1.split(/\s+/)
        send(path_components.push("path").join("_").to_sym)
      rescue NoMethodError, ArgumentError
        raise "Can't find mapping from \"#{page_name}\" to a path."
      end
    end
  end
end

World(NavigationHelpers)
