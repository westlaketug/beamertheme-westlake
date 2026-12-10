--[==========================================[--
        L3BUILD FILE FOR BEAMER-WESTLAKE
--]==========================================]--

--[==========================================[--
               Basic Information
             Do Check Before Push
--]==========================================]--

module              = "beamertheme-westlake"
version             = "v0.2B"
date                = "2026-11-20"
maintainer          = "Mingyu Xia"
uploader            = "Mingyu Xia"
maintainid          = "myhsia"
email               = "myhsia@outlook.com"
repository          = "https://github.com/" .. maintainid .. "/" .. module
summary             = "A beamer theme inspired by West Lake and Westlake University."
description         = "The `westlake` Beamer Theme is inspired by West Lake, a famous freshwater lake in Hangzhou, China, and also inspired by Westlake University"

--[==========================================[--
          Build, Pack, Tag, and Upload
         Do not Modify Unless Necessary
--]==========================================]--

ctanzip             = module
cleanfiles          = {"*.log", "*.pdf", "*.zip", "*.curlopt"}
docsuppdirs         = {"media"}
excludefiles        = {"*~"}
typesetdemofiles    = {module .. "-demo.tex", module .. "-poster-demo.tex"}
textfiles           = {"README.md", "LICENSE", "*.lua"}
typesetexe          = "latexmk -pdflatex"
typesetruns         = 1
uploadconfig  = {
  pkg               = module,
  version           = version .. " " .. date,
  author            = maintainer,
  uploader          = uploader,
  email             = email,
  summary           = summary,
  description       = description,
  license           = "lppl1.3c",  
  ctanPath          = "/macros/latex/contrib/beamer-contrib/themes/" .. module,
  bugtracker        = repository .. "/issues",
  repository        = repository,
  development       = "https://github.com/" .. maintainid,
  update            = true
}
function update_tag(file, content, tagname, tagdate)
  tagname = version
  tagdate = date
  if string.match(file, "%.dtx$") then
    content = string.gsub(content,
      "\\def \\westlake@date    %{[^}]+%}",
      "\\def \\westlake@date    {" .. tagdate .. "}")
    content = string.gsub(content,
      "\\def \\westlake@version %{[^}]+%}",
      "\\def \\westlake@version {" .. tagname .. "}")
    content = string.gsub(content,
      "\\date{Released %d+%-%d+%-%d+\\quad \\texttt{v([%d%.A-Z]+)}}",
      "\\date{Released " .. tagdate .. "\\quad \\texttt{" .. tagname .. "}}")
  end
  return content
end

--[== "Hacks" to `l3build` | Do not Modify ==]--

function docinit_hook()
  cp(ctanreadme, unpackdir, currentdir)
  for _,glob in pairs(docsuppdirs) do
    run(currentdir, "cp -r " .. glob .. " " .. typesetdir)
  end
  return 0
end
function tex(file,dir,cmd)
  dir = dir or "."
  cmd = cmd or typesetexe
  if os.getenv("WINDIR") ~= nil or os.getenv("COMSPEC") ~= nil then
    upretex_aux = "-usepretex=\"" .. typesetcmds .. "\""
    makeidx_aux = "-e \"$makeindex=q/makeindex -s " .. indexstyle .. " %O %S/\""
    sandbox_aux = "set \"TEXINPUTS=../unpacked;%TEXINPUTS%;\" &&"
  else
    upretex_aux = "-usepretex=\'" .. typesetcmds .. "\'"
    makeidx_aux = "-e \'$makeindex=q/makeindex -s " .. indexstyle .. " %O %S/\'"
    sandbox_aux = "TEXINPUTS=\"../unpacked:$(kpsewhich -var-value=TEXINPUTS):\""
  end
  return run(dir, sandbox_aux .. " " .. cmd         .. " " ..
                  upretex_aux .. " " .. makeidx_aux .. " " .. file)
end

--[==========================================[--
      Changelog: Regenerated from the dtx `\changes` entries
--]==========================================]--

changelog_repo = "Westlake-TUG/beamertheme-westlake"

-- The release tags of this theme are dates, while a changelog heading names the
-- version.  The map keeps the heading `beamertheme-westlake-vX` and points its
-- link at the date tag the release carries; add one line at each release.
local changelog_tags = {
  ["v0.1A"] = "2026-03-02",
  ["v0.1B"] = "2026-03-04",
  ["v0.2A"] = "2026-03-06",
  ["v0.2B"] = "2026-11-20",
}

local extract_changes
local function changes_module()
  if extract_changes then return extract_changes end
  local ok, changes = pcall(dofile, "scripts/docext-extract-changes.lua")
  if not ok then
    print("cannot load scripts/docext-extract-changes.lua; "
      .. "run scripts/get-extract-changes.sh")
    return nil
  end
  extract_changes = changes
  return extract_changes
end

local function readfile(path)
  local handle = assert(io.open(path, "rb"))
  local content = handle:read("*a")
  handle:close()
  return content
end

-- The announcement is built on first access from the newest CHANGELOG.md
-- section, so `check`, `doc` and `ctan` do not need the extractor; `upload`
-- does.
setmetatable(uploadconfig, {
  __index = function(form, key)
    if key ~= "announcement" then return nil end
    local changes = changes_module()
    if not changes then return nil end
    local value = changes.announcement{
      changelog = readfile("CHANGELOG.md"),
      subject   = module .. " " .. version .. ": " .. summary,
      url       = "https://github.com/" .. changelog_repo
                  .. "/blob/main/CHANGELOG.md",
      limit     = 8192,
    }
    rawset(form, key, value)
    return value
  end,
})

local function changelog(names)
  local changes = changes_module()
  if not changes then return 1 end
  local errorlevel = changes.write{
    files  = {module .. ".dtx"},
    target = "all",
    repo   = changelog_repo,
    tags   = changelog_tags,
    output = "CHANGELOG.md",
  }
  if errorlevel ~= 0 then return errorlevel end
  local content = readfile("CHANGELOG.md")
  for byte = 0, 5 do
    if content:find(string.char(byte), 1, true) then
      print("CHANGELOG.md still contains an extractor placeholder")
      return 1
    end
  end
  local tag = changelog_tags[version] or (module .. "-" .. version)
  local heading = "## [" .. module .. "-" .. version .. "](" ..
                  "https://github.com/" .. changelog_repo ..
                  "/releases/tag/" .. tag .. ")"
  if content:sub(1, #heading) ~= heading then
    print("CHANGELOG.md does not start with the release heading")
    return 1
  end
  local source = readfile(module .. ".dtx")
  local stamped = version:gsub("%p", "%%%0")
  local latest
  for line in (source .. "\n"):gmatch("(.-)\n") do
    if line:find("\\changes{", 1, true)
       and line:match("^%%%s*\\changes") then
      if not line:match("^%%%s*\\changes{v[%w%.]+}{%d%d%d%d/%d%d/%d%d}{") then
        print("a \\changes entry does not keep its version and date on one line")
        return 1
      end
    end
    local entry_date = line:match("\\changes{" .. stamped .. "}{([%d/]+)}")
    if entry_date and (not latest or entry_date > latest) then
      latest = entry_date
    end
  end
  if latest and latest:gsub("/", "-") > date then
    print("a \\changes entry of " .. version .. " is later than the release date")
    return 1
  end
  print("Wrote CHANGELOG.md")
  return 0
end

target_list.changelog =
  {
    desc = "Regenerates CHANGELOG.md from the \\changes entries",
    func = changelog
  }

local function release_notes(names)
  local changes = changes_module()
  if not changes then return 1 end
  io.write(changes.newest(readfile("CHANGELOG.md")), "\n")
  return 0
end

target_list["release-notes"] =
  {
    desc = "Prints the newest CHANGELOG.md section for the GitHub release",
    func = release_notes
  }
