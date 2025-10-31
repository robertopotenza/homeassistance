# Contributing to Home Assistant AI Mastery

Thank you for your interest in contributing to this project! This guide will help you get started.

## 🎯 How to Contribute

### Types of Contributions Welcome
- 🐛 Bug fixes
- 📝 Documentation improvements
- ✨ New automation examples
- 🎨 Dashboard designs
- 🔧 Helper scripts
- 🧪 Test improvements
- 💡 Feature suggestions

## 🚀 Getting Started

### 1. Fork and Clone
```bash
# Fork the repository on GitHub
# Then clone your fork
git clone https://github.com/YOUR-USERNAME/homeassistance.git
cd homeassistance
```

### 2. Create a Branch
```bash
# Create a descriptive branch name
git checkout -b feature/your-feature-name
# or
git checkout -b fix/bug-description
```

### 3. Make Your Changes
Follow the repository structure and conventions (see AI_AGENT_GUIDE.md).

### 4. Test Your Changes
- Validate YAML files in Home Assistant
- Test automations with Developer Tools
- Run scripts to ensure they work
- Check markdown rendering

### 5. Commit and Push
```bash
git add .
git commit -m "Clear description of changes"
git push origin your-branch-name
```

### 6. Create a Pull Request
- Go to GitHub and create a PR
- Describe what you changed and why
- Reference any related issues

## 📋 Contribution Guidelines

### Code Style

#### YAML Files
- Use 2 spaces for indentation
- Add comments for complex logic
- Follow Home Assistant naming conventions
- Validate syntax before committing

#### Python Scripts
- Follow PEP 8 style guide
- Add docstrings to functions
- Include error handling
- Make scripts executable with shebang

#### Bash Scripts
- Use descriptive variable names
- Add comments for complex operations
- Include usage examples
- Test with shellcheck

#### Markdown Documentation
- Use clear headings (##, ###)
- Add code blocks with language tags
- Include examples where helpful
- Keep lines readable (wrap at ~100 chars)

### File Organization

#### Adding New Files
- Place in appropriate directory (see structure in README.md)
- Add entry to directory's README.md
- Use consistent naming conventions
- Include comments/documentation

#### Modifying Existing Files
- Maintain existing style
- Update related documentation
- Test changes thoroughly
- Explain changes in commit message

### Commit Messages

Use clear, descriptive commit messages:

✅ Good:
```
Add media skip automation for podcasts
Fix Ollama connection timeout issue
Update dashboard with energy monitoring
```

❌ Avoid:
```
Update file
Fix bug
Changes
```

### Documentation

When contributing:
- Update relevant README files
- Add inline comments for complex code
- Update setup-guide.md if needed
- Keep AI_AGENT_GUIDE.md in sync

## 🔍 Testing Checklist

Before submitting a PR, verify:

### For Configuration Files
- [ ] YAML syntax is valid
- [ ] Entity IDs are updated/documented
- [ ] Comments explain purpose
- [ ] Tested in Home Assistant

### For Automations
- [ ] Triggers work as expected
- [ ] Conditions are logical
- [ ] Actions execute correctly
- [ ] Mode is appropriate
- [ ] Tested with automation traces

### For Dashboards
- [ ] Required custom cards documented
- [ ] Entity IDs are placeholders/documented
- [ ] Layout works on mobile and desktop
- [ ] Instructions included for installation

### For Scripts
- [ ] Executable permissions set
- [ ] Usage documented in README
- [ ] Error handling included
- [ ] Tested in target environment

### For Documentation
- [ ] Markdown renders correctly
- [ ] Links work
- [ ] Examples are accurate
- [ ] No typos or grammar issues

## 🐛 Reporting Issues

### Bug Reports
Include:
- Clear description of the bug
- Steps to reproduce
- Expected vs actual behavior
- Home Assistant version
- Relevant logs or error messages

### Feature Requests
Include:
- Clear description of the feature
- Use case / why it's needed
- Example implementation (if applicable)
- Integration requirements

## 💡 Best Practices

### Security
- Never commit secrets, tokens, or passwords
- Use placeholders for sensitive data
- Document where users should add their credentials
- Check .gitignore before committing

### Compatibility
- Test with latest Home Assistant version
- Note any version requirements
- Consider backward compatibility
- Document breaking changes

### User Experience
- Make setup as simple as possible
- Provide clear error messages
- Include helpful comments
- Write beginner-friendly documentation

## 📚 Resources

### Home Assistant
- [Official Documentation](https://www.home-assistant.io/docs/)
- [Community Forums](https://community.home-assistant.io/)
- [Developer Docs](https://developers.home-assistant.io/)

### YAML
- [YAML Syntax](https://yaml.org/spec/1.2/spec.html)
- [HA YAML Configuration](https://www.home-assistant.io/docs/configuration/yaml/)

### Custom Cards
- [HACS](https://www.hacs.xyz/)
- [Mushroom Cards](https://github.com/piitaya/lovelace-mushroom)
- [Bubble Card](https://github.com/Clooos/Bubble-Card)

## 🤝 Code Review Process

1. **Automated Checks**: PRs may run automated tests
2. **Peer Review**: Maintainers will review your code
3. **Feedback**: Address any requested changes
4. **Merge**: Once approved, PR will be merged

## 📞 Getting Help

Need help with your contribution?
- Open a GitHub issue with questions
- Check existing issues and PRs
- Review documentation first
- Ask in Home Assistant community forums

## 🎓 Learning Resources

New to contributing?
- Read `setup-guide.md` for project overview
- Check `AI_AGENT_GUIDE.md` for structure details
- Review existing files for examples
- Start with small changes

## 📄 License

By contributing, you agree that your contributions will be licensed under the MIT License.

## 🙏 Thank You!

Your contributions help make this project better for everyone. We appreciate your time and effort!

---

**Questions?** Open an issue or reach out to the maintainers.
