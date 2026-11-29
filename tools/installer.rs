//! `victory-setup.exe`: a tiny, self-contained wrapper around `install.ps1`.
//!
//! It embeds the good `victory.exe`, the sanitized profile templates and the
//! installer script at build time, writes them to a temporary folder and runs
//! the installer. It never starts the game.

use std::{env, fs, process::Command};

const INSTALL_PS1: &str = include_str!("../install.ps1");
const PROFILE_GOOD: &str = include_str!("../profiles/templates/camp-all-three-fixes-fg6-dlss.json");
const PROFILE_ROOTVIEW: &str = include_str!("../profiles/templates/rootview-cache.json");
const PROFILE_IABIND: &str = include_str!("../profiles/templates/iabind-cache.json");
const PROFILE_TABLEPREFIX: &str = include_str!("../profiles/templates/tableprefix-cache.json");
const PROFILE_TABLEHASH: &str = include_str!("../profiles/templates/tablehash-cache.json");
const VICTORY_EXE: &[u8] = include_bytes!("../release/victory.exe");

fn main() {
    let assets = env::temp_dir().join(format!("victory-nvidia-3060-setup-{}", std::process::id()));
    if let Err(error) = fs::create_dir_all(&assets) {
        eprintln!("Cannot create temp folder: {error}");
        std::process::exit(1);
    }

    let files: [(&str, &str); 5] = [
        ("camp-all-three-fixes-fg6-dlss.json", PROFILE_GOOD),
        ("rootview-cache.json", PROFILE_ROOTVIEW),
        ("iabind-cache.json", PROFILE_IABIND),
        ("tableprefix-cache.json", PROFILE_TABLEPREFIX),
        ("tablehash-cache.json", PROFILE_TABLEHASH),
    ];
    for (name, content) in files {
        if let Err(error) = fs::write(assets.join(name), content) {
            eprintln!("Cannot write {name}: {error}");
            std::process::exit(1);
        }
    }
    if let Err(error) = fs::write(assets.join("victory.exe"), VICTORY_EXE) {
        eprintln!("Cannot write victory.exe: {error}");
        std::process::exit(1);
    }
    let script = assets.join("install.ps1");
    if let Err(error) = fs::write(&script, INSTALL_PS1) {
        eprintln!("Cannot write install.ps1: {error}");
        std::process::exit(1);
    }

    let mut command = Command::new("powershell.exe");
    command
        .arg("-NoProfile")
        .arg("-ExecutionPolicy")
        .arg("Bypass")
        .arg("-File")
        .arg(&script)
        .arg("-AssetsRoot")
        .arg(&assets);
    for argument in env::args().skip(1) {
        command.arg(argument);
    }

    let status = command.status();
    let _ = fs::remove_dir_all(&assets);
    match status {
        Ok(status) => std::process::exit(status.code().unwrap_or(1)),
        Err(error) => {
            eprintln!("Cannot start PowerShell: {error}");
            std::process::exit(1);
        }
    }
}
