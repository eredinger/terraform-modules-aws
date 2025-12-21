# Instructions for Agents

This repository uses conventional commits only. All commit messages must follow the conventional commit format.

For more information on conventional commits, see [https://conventionalcommits.org](https://conventionalcommits.org)

## Provider Updates

Always use the latest version of the AWS Terraform provider to prevent the use of deprecated resources. Regularly review the [AWS Provider Changelog](https://github.com/hashicorp/terraform-provider-aws/blob/main/CHANGELOG.md) for any deprecations, breaking changes, or new features. Update provider versions promptly and test configurations after updates.

## Code Organization

Always sort variables and outputs alphabetically by name in their respective files to maintain consistency and ease of navigation.