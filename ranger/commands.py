from ranger.api.commands import Command


class terminal(Command):
    """Open Konsole in Ranger’s current directory."""

    def execute(self):
        self.fm.run("konsole", flags="f")
