# Changelog

## [0.307.0](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel/v0.300.0...state_machines-activemodel/v0.307.0) (2026-12-31)


### Bug Fixes

* pass all arguments to the superclass's initializer ([#62](https://github.com/state-machines/state_machines-activemodel/issues/62)) ([037df03](https://github.com/state-machines/state_machines-activemodel/commit/037df0359bd8a00544d1c9386629a3bb23ecacd1))


### Miscellaneous Chores

* drop the leftover release-as and align the version with the core ([471679b](https://github.com/state-machines/state_machines-activemodel/commit/471679b3c78887d435a9fbf0f6f1a4d3b4f5867b))

## [0.300.0](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel/v0.200.0...state_machines-activemodel/v0.300.0) (2026-11-15)


### ⚠ BREAKING CHANGES

* require state_machines >= 0.300.0
* ActiveModel 8.0+ is now required.

### Features

* drop Rails 7.2 support ([2fd0ee8](https://github.com/state-machines/state_machines-activemodel/commit/2fd0ee86c443d850581303fd93f385ce4205e520))
* require state_machines &gt;= 0.300.0 ([bf52ef5](https://github.com/state-machines/state_machines-activemodel/commit/bf52ef51ac9dcc955d57f3456a6022f211853f87))
* run tests with padded_cell on CRuby ([#60](https://github.com/state-machines/state_machines-activemodel/issues/60)) ([352712d](https://github.com/state-machines/state_machines-activemodel/commit/352712d5763daa60b846e4574981f45aa14cb7e1))

## [0.200.0](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel/v0.102.0...state_machines-activemodel/v0.200.0) (2026-06-11)


### Features

* extract shared human name translation for states and events ([2187144](https://github.com/state-machines/state_machines-activemodel/commit/21871449a9639d37ef39ba02f375779d695a4ba0))
* extract shared human name translation for states and events ([56c35d6](https://github.com/state-machines/state_machines-activemodel/commit/56c35d6304ebab6b0601448062d7aba49f687d52))

## [0.102.0](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel/v0.101.0...state_machines-activemodel/v0.102.0) (2026-03-22)


### Bug Fixes

* bump state_machines min to 0.101.0 and update checkout to v6 ([d8b72c9](https://github.com/state-machines/state_machines-activemodel/commit/d8b72c9f123bf8b62086e4490c3af3ac475c310b))
* remove bump-patch-for-minor-pre-major ([7eff50d](https://github.com/state-machines/state_machines-activemodel/commit/7eff50d10fc50906a4fdc8645922a9decc96fff4))

## [0.101.0](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel-v0.100.0...state_machines-activemodel/v0.101.0) (2025-11-03)


### Features

* modernize ActiveModel integration with backward compatibility ([a0a6c5f](https://github.com/state-machines/state_machines-activemodel/commit/a0a6c5f033687913b669fbc78e0f42c782502c83))
* modernize ActiveModel integration with backward compatibility ([8b6a779](https://github.com/state-machines/state_machines-activemodel/commit/8b6a779e5683dcdef18f2e082f261c581e2a9d32))
* modernize ActiveModel integration with Ruby 3+ patterns ([6a15719](https://github.com/state-machines/state_machines-activemodel/commit/6a15719013d2a734ff33e60482e624c37022c8ba))
* modernize ActiveModel integration with Ruby 3+ patterns ([f3ee659](https://github.com/state-machines/state_machines-activemodel/commit/f3ee6592f5fa49878885eebc927844ca1ab91038))
* remove EOL version of ruby and rails ([865e3e2](https://github.com/state-machines/state_machines-activemodel/commit/865e3e2e42ef16dbe3abe99aa46e9eb4b5870543))
* reset version to 0.100.0 for proper semantic versioning ([55277f8](https://github.com/state-machines/state_machines-activemodel/commit/55277f8a1ef544bc07b41b4455d6546f9a2bece3)), closes [#49](https://github.com/state-machines/state_machines-activemodel/issues/49)
* upgrade to Rails 8.1.0 stable and state_machines 0.100.4 ([#51](https://github.com/state-machines/state_machines-activemodel/issues/51)) ([eba0dd1](https://github.com/state-machines/state_machines-activemodel/commit/eba0dd10354015d10e59b6f55b2c543524dc50af))


### Bug Fixes

* prepare to release ([8d06fb0](https://github.com/state-machines/state_machines-activemodel/commit/8d06fb049c01aca1b9d45e8c01abaaceaa3f77f9))
* prepare to release 0.10.0 ([43dd535](https://github.com/state-machines/state_machines-activemodel/commit/43dd5352c16911f683e6b411e4ffd64fafeff3c4))
* preserve custom human_name for both states and events ([3e19695](https://github.com/state-machines/state_machines-activemodel/commit/3e196956f050a85e1074bc4c108eb77b27a16b07))
* preserve custom human_name for both states and events ([d7a41ba](https://github.com/state-machines/state_machines-activemodel/commit/d7a41bad420f0e999089fa87b0c00bc34f7b93f6)), closes [#37](https://github.com/state-machines/state_machines-activemodel/issues/37) [#38](https://github.com/state-machines/state_machines-activemodel/issues/38)
* update tests to avoid warning syntax ([#47](https://github.com/state-machines/state_machines-activemodel/issues/47)) ([51fe6fc](https://github.com/state-machines/state_machines-activemodel/commit/51fe6fc2dc6977b40b733aa940faba4db3dc48d6))

## [0.31.2](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel/v0.31.1...state_machines-activemodel/v0.31.2) (2025-11-03)


### Features

* upgrade to Rails 8.1.0 stable and state_machines 0.100.4 ([#51](https://github.com/state-machines/state_machines-activemodel/issues/51)) ([eba0dd1](https://github.com/state-machines/state_machines-activemodel/commit/eba0dd10354015d10e59b6f55b2c543524dc50af))

## [0.31.1](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel/v0.31.0...state_machines-activemodel/v0.31.1) (2025-07-25)


### Bug Fixes

* update tests to avoid warning syntax ([#47](https://github.com/state-machines/state_machines-activemodel/issues/47)) ([51fe6fc](https://github.com/state-machines/state_machines-activemodel/commit/51fe6fc2dc6977b40b733aa940faba4db3dc48d6))

## [0.31.0](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel/v0.10.0...state_machines-activemodel/v0.31.0) (2025-06-29)


### Features

* modernize ActiveModel integration with backward compatibility ([a0a6c5f](https://github.com/state-machines/state_machines-activemodel/commit/a0a6c5f033687913b669fbc78e0f42c782502c83))
* modernize ActiveModel integration with backward compatibility ([8b6a779](https://github.com/state-machines/state_machines-activemodel/commit/8b6a779e5683dcdef18f2e082f261c581e2a9d32))
* modernize ActiveModel integration with Ruby 3+ patterns ([6a15719](https://github.com/state-machines/state_machines-activemodel/commit/6a15719013d2a734ff33e60482e624c37022c8ba))
* modernize ActiveModel integration with Ruby 3+ patterns ([f3ee659](https://github.com/state-machines/state_machines-activemodel/commit/f3ee6592f5fa49878885eebc927844ca1ab91038))


### Bug Fixes

* preserve custom human_name for both states and events ([3e19695](https://github.com/state-machines/state_machines-activemodel/commit/3e196956f050a85e1074bc4c108eb77b27a16b07))
* preserve custom human_name for both states and events ([d7a41ba](https://github.com/state-machines/state_machines-activemodel/commit/d7a41bad420f0e999089fa87b0c00bc34f7b93f6)), closes [#37](https://github.com/state-machines/state_machines-activemodel/issues/37) [#38](https://github.com/state-machines/state_machines-activemodel/issues/38)

## [0.10.0](https://github.com/state-machines/state_machines-activemodel/compare/state_machines-activemodel-v0.9.0...state_machines-activemodel/v0.10.0) (2025-06-12)


### Features

* remove EOL version of ruby and rails ([865e3e2](https://github.com/state-machines/state_machines-activemodel/commit/865e3e2e42ef16dbe3abe99aa46e9eb4b5870543))


### Bug Fixes

* prepare to release ([8d06fb0](https://github.com/state-machines/state_machines-activemodel/commit/8d06fb049c01aca1b9d45e8c01abaaceaa3f77f9))
* prepare to release 0.10.0 ([43dd535](https://github.com/state-machines/state_machines-activemodel/commit/43dd5352c16911f683e6b411e4ffd64fafeff3c4))
