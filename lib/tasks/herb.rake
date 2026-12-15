# frozen_string_literal: true

# These tasks shell out to Herb and do not need the Rails environment loaded.
# rubocop:disable-next Rails/RakeEnvironment
namespace :herb do
  desc "Format ERB templates using Herb"
  task :format do
    sh "bin/herb format"
  end

  namespace :format do
    desc "Check that ERB templates are formatted using Herb"
    task :check do
      sh "bin/herb format --check"
    end
  end

  desc "Lint ERB templates using Herb"
  task :lint do
    sh "bin/herb lint"
  end

  namespace :lint do
    desc "Lint ERB templates using Herb and fix auto-correctable offenses"
    task :fix do
      sh "bin/herb lint --fix"
    end
  end
end
