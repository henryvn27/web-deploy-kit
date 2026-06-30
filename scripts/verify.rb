#!/usr/bin/env ruby
require 'json'
JSON.parse(File.read('orca-tool.json'))
missing = []
missing << 'skills/orca-vercel-deploy/SKILL.md' unless File.file?('skills/orca-vercel-deploy/SKILL.md')
missing << 'skills/orca-integrations/SKILL.md' unless File.file?('skills/orca-integrations/SKILL.md')
missing << 'README.md' unless File.file?('README.md')
missing << 'PROOF.md' unless File.file?('PROOF.md')
if missing.any?
  warn "missing: #{missing.join(', ')}"
  exit 1
end
puts 'web-deploy-kit: ok'
