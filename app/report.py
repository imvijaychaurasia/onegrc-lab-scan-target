"""Faulty on purpose: a target for scanners. Never run it."""

import sqlite3
import subprocess
import sys

import yaml


def archive(folder):
    subprocess.call("tar czf /tmp/report.tgz " + folder, shell=True)


def find(connection: sqlite3.Connection, name):
    return connection.execute("SELECT * FROM report WHERE name = '%s'" % name).fetchall()


def load(text):
    return yaml.load(text, Loader=yaml.Loader)


if __name__ == "__main__":
    archive(sys.argv[1])
