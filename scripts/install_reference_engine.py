#!/usr/bin/env python3
"""Explicit maintainer/CI build of official PHREEQC; never invoked by package import."""
import argparse, hashlib, json, os, shutil, subprocess, tarfile, urllib.request
from pathlib import Path
URL='https://water.usgs.gov/water-resources/software/PHREEQC/phreeqc-3.8.6-17100.tar.gz'
ARCHIVE_SHA256='b5c4a6dfea1a6bb6a3436857a50346bb943904a49582714494b4f1b1e54e64e1'
DATABASE_SHA256='59373961d648dfbf68a40744060c1d64f57ecbec98f4f5fb89f3a1b4213ccd10'

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--prefix',required=True)
    parser.add_argument('--cache',required=True)
    args=parser.parse_args();prefix=Path(args.prefix).resolve();cache=Path(args.cache).resolve()
    cache.mkdir(parents=True,exist_ok=True);archive=cache/'phreeqc.tar.gz'
    if not archive.exists():
        with urllib.request.urlopen(URL,timeout=60) as response:archive.write_bytes(response.read())
    if hashlib.sha256(archive.read_bytes()).hexdigest()!=ARCHIVE_SHA256:
        raise ValueError('Official source fingerprint mismatch; refusing build')
    build=cache/'reference-source';build.mkdir(exist_ok=True)
    with tarfile.open(archive) as tar:tar.extractall(build,filter='data')
    source=build/'phreeqc-3.8.6-17100'
    subprocess.run(['./configure','--prefix='+str(prefix)],cwd=source,check=True)
    subprocess.run(['make','-j2'],cwd=source,check=True)
    (prefix/'bin').mkdir(parents=True,exist_ok=True)
    shutil.copy2(source/'src/phreeqc',prefix/'bin/phreeqc')
    shutil.copytree(source/'database',prefix/'database',dirs_exist_ok=True)
    db=prefix/'database/phreeqc.dat';exe=prefix/'bin/phreeqc'
    if hashlib.sha256(db.read_bytes()).hexdigest()!=DATABASE_SHA256:
        raise ValueError('Built reference database differs from locked database')
    receipt={'source_url':URL,'source_sha256':ARCHIVE_SHA256,'database_sha256':DATABASE_SHA256,
             'executable_sha256':hashlib.sha256(exe.read_bytes()).hexdigest(),
             'note':'Fresh build identity; not asserted identical to archived v0.8.1 executable'}
    (prefix/'BUILD_PROVENANCE.json').write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps({'executable':str(exe),'database':str(db),**receipt},indent=2))
if __name__=='__main__':main()
