# config valid for current version and patch releases of Capistrano
lock '~> 3.10.1'

set :default_env,   { MIX_ENV: 'prod', PORT: 4000 }

set :application, 'awesome_api_v2'
set :repo_url, 'git@git.mlsdev.com:smr/awesome_api_v2.git'

set :log_level, :info

# Default branch is :master
# ask :branch, `git rev-parse --abbrev-ref HEAD`.chomp

# Default deploy_to directory is /var/www/my_app_name
# set :deploy_to, "/var/www/my_app_name"
set :deploy_to, '/srv/nginx/awesome_api_v2'

# Default value for :format is :airbrussh.
# set :format, :airbrussh

# You can configure the Airbrussh format using :format_options.
# These are the defaults.
# set :format_options, command_output: true, log_file: "log/capistrano.log", color: :auto, truncate: :auto

# Default value for :pty is false
# set :pty, true

# Default value for :linked_files is []
append :linked_files, "config/prod.secret.exs"

# Default value for linked_dirs is []
append :linked_dirs, 'deps', 'rel', 'rel', '_build'

# Default value for default_env is {}
# set :default_env, { path: "/opt/ruby/bin:$PATH" }

# Default value for local_user is ENV['USER']
# set :local_user, -> { `git config user.name`.chomp }

# Default value for keep_releases is 5
set :keep_releases, 3

# Uncomment the following to require manually verifying the host key before first deploy.
# set :ssh_options, verify_host_key: :secure

set :slackistrano, {
  channel: ENV['SLACK_CHANNEL_NAME'],
  webhook: ENV['WEBHOOK_URL'],
  icon_emoji: ENV['SLACKISTRANO_ICON_EMOJI'],
  username: ENV['SLACKISTRANO_USERNAME']
}

# --->

namespace :dependencies do
  # --force is used to try and force the install.
  # If this 'takes too long' try manually first on server as deploy.
  task :phoenix do
    on roles(:app) do |host|
      within(release_path) do
        execute(:mix, 'deps.get', '--force')
      end
    end
  end

  # task :npm do
  #   on roles(:app) do |host|
  #     within(release_path) do
  #       execute(:npm, "install")
  #     end
  #   end
  # end
end

# --->

namespace :phoenix do
  # task :brunch do
  #   on roles(:app) do |host|
  #     within(release_path) do
  #       execute(:brunch, 'build', '--production')
  #     end
  #   end
  # end

  # task :digest do
  #   on roles(:app) do |host|
  #     within(release_path) do
  #       execute(:mix, 'phoenix.digest')
  #     end
  #   end
  # end

  #Requires use of exrm!
  task :release do
    on roles(:app) do |host|
      within(release_path) do
        # execute(:mix, 'release.init')
        execute(:mix, 'release', '--env=prod')
      end
    end
  end

  #requires use of exrm!
  task :cleanup do
    on roles(:app) do |host|
      within(release_path) do
        execute(:mix, 'deps.clean', '--all')
      end
    end
  end

  # task :migrations do
  # on roles(:app) do |host|
  #   within(release_path) do
  #     execute(:mix, "ecto.migrate")
  #   end
  # end
# end

  # task :serve do
  #   on roles(:app) do |host|
  #     invoke('phoenix:stop')
  #     invoke('phoenix:start')
  #   end
  # end

  task :ping do
    on roles(:app) do |host|
      within("#{ current_path }/_build/prod/rel/awesome_api_v2/bin") do
        execute('./awesome_api_v2', 'ping')
      end
    end
  end

  task :describe do
    on roles(:app) do |host|
      within("#{ current_path }/_build/prod/rel/awesome_api_v2/bin") do
        execute('./awesome_api_v2', 'describe')
      end
    end
  end

  # task :stop do
  #   on roles(:app) do |host|
  #     within("#{ current_path }/_build/prod/rel/awesome_api_v2/bin") do
  #       begin
  #         execute('./awesome_api_v2', 'stop')
  #       rescue
  #         puts "?"*25
  #         puts "#{ host } was not serving Phoenix |> sad"
  #         puts "-"*25
  #       end
  #     end
  #   end
  # end

  # task :start do
  #   on roles(:app) do |host|
  #     within("#{ current_path }/_build/prod/rel/awesome_api_v2/bin") do
  #       begin
  #         execute('./awesome_api_v2', 'start')
  #       rescue
  #         puts "!"*25
  #         puts "#{ host } didn't start serving Phoenix |> concern"
  #         puts "-"*25
  #       end
  #     end
  #   end
  # end

  # task :restart do
  #   on roles(:app) do |host|
  #     within("#{ current_path }/_build/prod/rel/awesome_api_v2/bin") do
  #       begin
  #         execute('./awesome_api_v2', 'restart')
  #       rescue
  #         puts "!"*25
  #         puts "#{ host } didn't start serving Phoenix |> concern"
  #         puts "-"*25
  #       end
  #     end
  #   end
  # end
end

#
# --->
#

namespace :systemd do
  desc 'Stop backend'
  task :stop do
    on roles(:app), in: :sequence, wait: 5 do
      within current_path do
        execute 'sudo service awesome-api stop'
      end
    end
  end

  desc 'Start backend'
  task :start do
    on roles(:app), in: :sequence, wait: 5 do
      within current_path do
        execute 'sudo service awesome-api start'
      end
    end
  end

  desc 'Restart backend'
  task :restart do
    on roles(:app), in: :sequence, wait: 5 do
      within current_path do
        execute 'sudo service awesome-api stop'
        execute 'sudo service awesome-api start'
      end
    end
  end
end

#
# --->
#

namespace :deploy do
  before :starting, 'systemd:stop'

  task :build do
    invoke('dependencies:phoenix')
    # invoke('dependencies:npm')
    # invoke('phoenix:brunch')
    # invoke('phoenix:digest')
    # invoke('phoenix:stop')
    invoke('phoenix:release')
    invoke('phoenix:describe')
    # invoke('phoenix:start')
  end

  before :publishing, :build

  #Restart, hopefully not a restart in the future.
  # after :published, 'phoenix:serve'

  after :finishing, 'systemd:start'

  #cleandups
  after :finishing, 'phoenix:cleanup'

  after :restart, :clear_cache do
    on roles(:web), in: :groups, limit: 3, wait: 10 do
      # Here we can do anything such as:
      # within release_path do
      #   execute :rake, 'cache:clear'
      # end
    end
  end
end
