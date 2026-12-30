<div align="center">

# asdf-ansible [![Build](https://github.com/lakshanwd/asdf-ansible/actions/workflows/build.yml/badge.svg)](https://github.com/lakshanwd/asdf-ansible/actions/workflows/build.yml) [![Lint](https://github.com/lakshanwd/asdf-ansible/actions/workflows/lint.yml/badge.svg)](https://github.com/lakshanwd/asdf-ansible/actions/workflows/lint.yml)

[ansible](https://www.ansible.com/) plugin for the [asdf version manager](https://asdf-vm.com).

</div>

# Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

# Dependencies

- `bash`, `curl`, `python3` (with `venv` and `pip`), and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).
- Python 3.13 or newer is required for the latest Ansible releases; older Ansible versions may work with older Python versions.

# Install

Plugin:

```shell
asdf plugin add ansible https://github.com/lakshanwd/asdf-ansible.git
```

For pre-0.16.0 asdf versions:

```shell
asdf plugin-add ansible https://github.com/lakshanwd/asdf-ansible.git
```

ansible:

```shell
# Show all installable versions
asdf list all ansible

# Install specific version
asdf install ansible latest

# Set a version globally (on your ~/.tool-versions file)
asdf set -u ansible latest

# Now ansible commands are available
ansible --version
```

For pre-0.16.0 asdf versions:

```shell
# Show all installable versions
asdf list-all ansible

# Install specific version
asdf install ansible latest

# Set a version globally (on your ~/.tool-versions file)
asdf global ansible latest

# Now ansible commands are available
ansible --version
```

Check [asdf](https://github.com/asdf-vm/asdf) readme for more instructions on how to
install & manage versions.

# Contributing

Contributions of any kind welcome! See the [contributing guide](contributing.md).

[Thanks goes to these contributors](https://github.com/lakshanwd/asdf-ansible/graphs/contributors)!

# License

See [LICENSE](LICENSE) © [Lakshan Dissanayake](https://github.com/lakshanwd/)
