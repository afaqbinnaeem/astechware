# frozen_string_literal: true

# Reserves one submission id on local disk before mail is sent.
# Production is one web container (docker-compose.production.yml) with
# WEB_CONCURRENCY=1 and several Puma threads. flock covers those threads
# and any workers that share this container's filesystem.
# A second container or server does not share the lock.
class ContactSubmission
  UUID = /\A[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\z/i

  RETENTION = 14.days

  def self.prune(directory)
    cutoff = Time.now - RETENTION
    directory.each_child do |path|
      next unless path.file?
      next if path.mtime > cutoff

      contents = path.read
      path.delete if contents.start_with?("accepted") || contents.empty?
    end
  rescue StandardError
    nil
  end

  def self.reserve(submission_id)
    return :invalid unless submission_id.to_s.match?(UUID)

    directory = Rails.root.join("tmp/contact_submissions")
    FileUtils.mkdir_p(directory)
    prune(directory)
    file = File.open(directory.join(submission_id), File::RDWR | File::CREAT, 0o644)
    file.flock(File::LOCK_EX)
    state = file.read.to_s
    if state.start_with?("accepted")
      file.flock(File::LOCK_UN)
      file.close
      return :duplicate
    end
    if state == "reserved"
      file.flock(File::LOCK_UN)
      file.close
      return :uncertain
    end

    file.rewind
    file.truncate(0)
    file.write("reserved")
    file.flush
    new(file)
  end

  def initialize(file)
    @file = file
  end

  def complete
    @file.rewind
    @file.truncate(0)
    @file.write("accepted")
    @file.flush
  ensure
    unlock
  end

  def release
    @file.rewind
    @file.truncate(0)
    @file.flush
  ensure
    unlock
  end

  private

  def unlock
    @file.flock(File::LOCK_UN)
    @file.close
  rescue StandardError
    nil
  end
end
