# Changelog


## [6.1.7-9](https://github.com/eea/insitu-backend/releases/tag/6.1.7-9) - 2026-12-25T00:55:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-5 ~ 6.1.7-6 

##### eeacms/plone-backend:[6.1.7-6](https://github.com/eea/plone-backend/releases/tag/6.1.7-6)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.7 ~ 1.8


## [6.1.7-8](https://github.com/eea/insitu-backend/releases/tag/6.1.7-8) - 2026-12-23T19:11:04Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-4 ~ 6.1.7-5 

##### eeacms/plone-backend:[6.1.7-5](https://github.com/eea/plone-backend/releases/tag/6.1.7-5)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.4 ~ 1.5

* Fix: Replace ``pkg_resources`` with ``importlib.metadata`` in ``@system``
 endpoint for Python 3.13 / setuptools compatibility.
 [avoinea]
* Change: Bump ``betterleaks-action`` to ``v0.3.0``.
 [avoinea]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.5 ~ 9.0

* Breaking: Remove legacy captcha browser views and REST API endpoints and add
 upgrade step to clean up legacy captcha registry records.
 [jladage, avoinea]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.3 ~ 14.4

* Bug fix: working copies of folderish content get a complete "Initial
 version". Reverting a working copy to it no longer empties it and no longer
 makes Apply fail with "Unauthorized" - refs #311249
 [dobri1408]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 14.0 ~ 15.0

* Breaking: Move Flourish visualization browser views and FTI to ``eea.website.policy``.
  [jladage, avoinea]


## [6.1.7-7](https://github.com/eea/insitu-backend/releases/tag/6.1.7-7) - 2026-12-23T01:30:21Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-3 ~ 6.1.7-4 

##### eeacms/plone-backend:[6.1.7-4](https://github.com/eea/plone-backend/releases/tag/6.1.7-4)
###### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 - [`a936721`](https://github.com/eea/plone-backend/commit/a9367219cf93758c8e87a1cc483427b1724c104f)]

### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 -  [`f10d716`](https://github.com/eea/insitu-backend/commit/f10d7162d23a2f640ee28b758d93ccdd03634d4e)]

## [6.1.7-6](https://github.com/eea/insitu-backend/releases/tag/6.1.7-6) - 2026-12-22T18:26:07Z

### Internal

- chore: build and push amd64+arm64 images from Jenkins on one agent

One docker agent for the whole job, no Rancher 1 upgrade stage, and the
devel image (when DEVEL_IMAGE is set) pushed multi-arch as :latest. - [valentinab25 -  [`24cf754`](https://github.com/eea/insitu-backend/commit/24cf754d516c935a340f76f39245f9fc82c2373c)]

## [6.1.7-5](https://github.com/eea/insitu-backend/releases/tag/6.1.7-5) - 2026-12-18T00:41:57Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 13.0 ~ 14.0

* Fix: Move the ``eea-dataconnector-virtual-ids`` ZCML feature into
  ``meta.zcml`` (included from ``configure.zcml``), reject non-dict/empty/
  multi-statement parsed SQL with ``ValueError`` across connector execution
  and distinct refresh, use unqualified column names on outer ``UNION``
  ``WHERE`` filters, and warn on undeclared stored filters during distinct
  refresh - refs #310349
  [eea]
* Fix: Match numeric cells against string candidates via canonical number text
  in ``queryfilter`` (and format integral floats as integers in
  ``distinct_column_values``), return empty results on CSV virtual pages when
  the pinned ID column is absent, wrap ``GROUP BY``/``HAVING`` and guard empty
  SQL in ``_build_distinct_sql``, apply stored non-ID filters during distinct
  value queries, log dropped pinned-ID overrides, omit upstream endpoint URLs
  from public ``BadGateway``/``GatewayTimeout`` messages, and declare the
  ``eea-dataconnector-virtual-ids`` ZCML feature - refs #310349
  [eea]
* Feature: Merge stored ``data_query`` presets with request filters on virtual
  containers and virtual pages (contexts with ``virtual_id_parameter``):
  ``@connector-data`` endpoints drop the container's ID default while keeping
  other stored presets, request filters add or replace by index except the
  pinned virtual ID on virtual pages, and page expansions keep all stored
  filters including the ID default. Note for IED: this changes stored-filter
  handling on the ``facility`` virtual container while leaving non-virtual
  connector pages unchanged - refs #310349
  [eea]
* Fix: Omit the empty ``data`` placeholder from unexpanded ``connector-data``
  component responses (return ``@id``, ``path``, and ``payload`` only) so
  ``volto-datablocks`` does not cache an empty result and suppress its own
  fetch - refs #310349
  [eea]
* Fix: Pin the virtual page's own ``virtual_id_parameter`` row in canonical
  ``data_query`` (dropping request filters for that index) for both Discodata
  and CSV/file providers so callers can add filters without replacing or
  removing the virtual ID - refs #310349
  [eea]
* Feature: Add public ``distinct_column_values`` helper in
  ``eea.api.dataconnector.adapter`` to fetch paged distinct column values from
  a connector's SQL reusing Discodata timeouts and circuit breakers -
  refs #310349
  [eea]
* Feature: Treat a virtual container's ``virtual_id_parameter`` as an
  implicitly declared parameter for SQL filtering and the ``@connector-data``
  cache key (with explicit ``table*param`` declarations winning), and require
  it on virtual pages while keeping it optional on the container itself -
  refs #310349
  [eea]
* Fix: Allow-list ``@connector-data`` request parameters per provider type
  (declared ``parameters``, ``p``, ``nrOfHits``, and conditional
  ``db_version`` for Discodata; CSV header columns, ``p``, and ``nrOfHits``
  for File/CSV) for execution, cache key, and echoed ``payload``, normalize
  the cache key independently of the echoed payload, and log a one-time
  warning per provider path and parameter name when a dropped Discodata name
  matches a result column - refs #310348
  [razvanMiu]
* Change: Discodata providers with no declared ``parameters`` no longer
  filter by URL or request-body names - refs #310348
  [razvanMiu]
* Change: An undeclared request name that matches a result column no longer
  filters rows - refs #310348
  [razvanMiu]
* Fix: Typed ``name:float`` filters now apply, and parameter names containing
  ``float`` are no longer mangled - refs #310348
  [razvanMiu]
* Fix: File/CSV providers now paginate from URL ``p`` and ``nrOfHits``
  parameters - refs #310348
  [razvanMiu]
* Change: The echoed ``payload`` omits names that are not allowed, except
  ``db_version`` which is always echoed (the client's valid value or
  ``latest``), as before this release. Until ``eea/volto-datablocks#167``
  ships, SSR preload misses (one extra POST per datablock, same backend cache
  entry, no extra Discodata load) for visitors whose URL carries an unallowed
  name and for blocks whose config form carries an undeclared name - refs
  #310348
  [razvanMiu]
* Change: ``extra_conditions`` is no longer accepted from requests (no
  released frontend sent it) - refs #310348
  [razvanMiu]
* Change: The connector's stored ``data_query`` (editor-saved filter) now also
  applies on the classic ``@@provided_data`` table and the
  ``@@download-provider-data`` xlsx export, so they match what the charts
  show - refs #310348
  [razvanMiu]
* Fix: ``db_version`` is accepted only as a single identifier token (letters,
  digits, underscore); non-string, repeated, and other invalid values no
  longer answer 500 and fall back to ``latest`` - refs #310348
  [razvanMiu]
* Fix: Discodata requests use a 5.0s connect and 30.0s read timeout, tuned by
  ``DISCODATA_CONNECT_TIMEOUT``, ``DISCODATA_READ_TIMEOUT`` and
  ``DISCODATA_TIMEOUT``; failures answer 502 and timeouts answer 504 instead
  of returning empty data - refs #310184
  [razvanMiu]
* Fix: A SQL error answered with ``{"errors": ...}`` is logged as a warning and
  cached as empty results - refs #310184
  [razvanMiu]
* Change: provider ``results`` is always an object keyed by column and ``{}``
  when empty - refs #310184
  [razvanMiu]
* Fix: Discodata transport failures and HTTP 5xx answers open a per-endpoint or
  per-statement circuit breaker for 15.0 seconds, tuned by
  ``DISCODATA_CIRCUIT_COOLDOWN`` (``0`` disables them), so one slow statement
  cannot exhaust every connector - refs #310184
  [razvanMiu]


## [6.1.7-3](https://github.com/eea/insitu-backend/releases/tag/6.1.7-3) - 2026-12-17T01:09:12Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-2 ~ 6.1.7-3 

##### eeacms/plone-backend:[6.1.7-3](https://github.com/eea/plone-backend/releases/tag/6.1.7-3)
###### Internal

- chore: build and push amd64+arm64 images from Jenkins

Jenkins builds with buildx, tests the amd64 image, then pushes one
multi-arch tag (latest on master, the git tag on tags) reusing the
tested amd64 layers. The GitHub Actions arm64 workflow is removed. - [valentinab25 - [`141d9a2`](https://github.com/eea/plone-backend/commit/141d9a2b8273bce1ceb6ea222324c4a3176e05c1)]
- chore: drop QEMU install from Jenkinsfile, the agent registers it - [valentinab25 - [`63ad1a3`](https://github.com/eea/plone-backend/commit/63ad1a3a149ceb2ccc5f9503c808575405933b58)]


## [6.1.7-2](https://github.com/eea/insitu-backend/releases/tag/6.1.7-2) - 2026-12-16T09:54:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-1 ~ 6.1.7-2 

##### eeacms/plone-backend:[6.1.7-2](https://github.com/eea/plone-backend/releases/tag/6.1.7-2)
###### Internal

- chore(docker): disable runtime zope.i18n .mo compilation for read-only rootfs (#15) - [Alin Voinea - [`292b5cc`](https://github.com/eea/plone-backend/commit/292b5ccf57fd36842edc2e52883dfade80b16452)]


## [6.1.7-1](https://github.com/eea/insitu-backend/releases/tag/6.1.7-1) - 2026-12-15T16:01:48Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-3 ~ 6.1.7-1 

##### eeacms/plone-backend:[6.1.7-1](https://github.com/eea/plone-backend/releases/tag/6.1.7-1)
###### Plone

###### Upgrade 6.1.6 ~ 6.1.7 

* Plone [6.1.7](https://plone.org/download/releases/6.1.7)

###### Internal

- Upgrade Plone backend to 6.1.7

Base image plone/plone-backend:6.1.7, fixing the 20261215 security
advisories. Verified on the built image: Products.CMFPlone 6.1.7,
Products.CMFEditions 4.0.8, Products.CMFDiffTool 4.0.6, AccessControl 7.9.

Full container test suite: 11/11 passed on the built image. - [Alin Voinea - [`8be5647`](https://github.com/eea/plone-backend/commit/8be5647b877122a3cb9646e60c710f04e9b49546)]


## [6.1.6-4](https://github.com/eea/insitu-backend/releases/tag/6.1.6-4) - 2026-12-15T14:31:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-2 ~ 6.1.6-3 

##### eeacms/plone-backend:[6.1.6-3](https://github.com/eea/plone-backend/releases/tag/6.1.6-3)
###### Internal

- ci(jenkins): build, test and push plone-backend image to Docker Hub from Jenkins

On master push eeacms/plone-backend:latest, on tag builds push the git tag,
only after the tests pass. - [valentinab25 - [`627f99c`](https://github.com/eea/plone-backend/commit/627f99c9670813c5c7da9e77f9cd34de414d2a02)]


## [6.1.6-2](https://github.com/eea/insitu-backend/releases/tag/6.1.6-2) - 2026-11-12T00:31:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-1 ~ 6.1.6-2 

##### eeacms/plone-backend:[6.1.6-2](https://github.com/eea/plone-backend/releases/tag/6.1.6-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.2 ~ 14.3

* Change: Support composed image metadata and alt provenance in image blocks - refs #305021
 [razvanMiu]


## [6.1.6-1](https://github.com/eea/insitu-backend/releases/tag/6.1.6-1) - 2026-11-10T20:08:39Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.5-1 ~ 6.1.6-1 

##### eeacms/plone-backend:[6.1.6-1](https://github.com/eea/plone-backend/releases/tag/6.1.6-1)
###### Plone

###### Upgrade 6.1.5 ~ 6.1.6 

* Plone [6.1.6](https://plone.org/download/releases/6.1.6)

###### Internal

- Upgrade Plone backend to 6.1.6

Base image plone/plone-backend:6.1.6, fixing the 20261110 remote code
execution advisory. Verified on the built image: Products.CMFPlone 6.1.6,
Products.CMFEditions 4.0.7, Products.MimetypesRegistry 3.0.2,
plone.batching 2.0.8, plone.restapi 9.15.8 -- the versions named in the
advisory -- plus AccessControl 7.3 -> 7.7 and RestrictedPython 8.3 -> 9.0,
whose guarded_sorted/guarded_tuple/guarded_bytes keep bytes/sorted/tuple/zip
available to restricted code.

No conflicts between constraints.txt and the 6.1.6 dist constraints.
Full container test suite: 11/11 passed on the built image.

Held back on purpose:
- collective.taxonomy==3.1.8dev1 (collective/collective.taxonomy#172 open) - [Alin Voinea - [`3134e39`](https://github.com/eea/plone-backend/commit/3134e39fd2f1e59a0f9b56c1f5484485cd619f50)]


## [6.1.5-1](https://github.com/eea/insitu-backend/releases/tag/6.1.5-1) - 2026-10-30T11:42:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-24 ~ 6.1.5-1 

##### eeacms/plone-backend:[6.1.5-1](https://github.com/eea/plone-backend/releases/tag/6.1.5-1)
###### Plone

###### Upgrade 6.1.4 ~ 6.1.5 

* Plone [6.1.5](https://plone.org/download/releases/6.1.5)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.15 ~ 1.16

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.8.0 ~ 2.9.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.41.0 ~ 0.41.3

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.5.0 ~ 3.5.6

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.5.0 ~ 3.6.0

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.6.3 ~ 0.6.5

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.5 ~ 3.4.8

###### [requests-futures](https://pypi.org/project/requests-futures/#changelog): 1.0.2 ~ 1.1.0

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 2.58.0 ~ 2.73.0

###### Internal

- Upgrade Plone backend to 6.1.5 (#14)

* Upgrade Plone backend to 6.1.5

Base image plone/plone-backend:6.1.5 (last maintenance release of the 6.1 series).

Drop the explicit Products.isurlinportal==3.1.0 install: Plone 6.1.5 already
ships 3.1.0 (verified on the built image), so the security fix from the
20260302 advisory now comes from the base image.

* Upgrade picked pins

Patch/minor bumps within the same major:
python-ldap 3.4.5 -> 3.4.8, collective.exportimport 1.15 -> 1.16,
amqp 5.3.1 -> 5.4.1, dnspython 2.8.0 -> 2.9.1, eventlet 0.41.0 -> 0.41.3,
greenlet 3.5.0 -> 3.5.6, ijson 3.5.0 -> 3.6.0, pyasn1 0.6.3 -> 0.6.5,
requests-futures 1.0.2 -> 1.1.0, sentry-sdk 2.58.0 -> 2.73.0.

Held back on purpose:
- elasticsearch 8.x / elastic-transport 8.x (9.x requires an ES 9 server)
- yafowil stack 4.x (must be upgraded together with pas.plugins.*)
- collective.taxonomy==3.1.8dev1 (collective/collective.taxonomy#172 still open) - [Alin Voinea - [`d2f7142`](https://github.com/eea/plone-backend/commit/d2f71424773f0fc57d1e42a25df7c26e4a40536b)]


## [6.1.4-27](https://github.com/eea/insitu-backend/releases/tag/6.1.4-27) - 2026-10-30T00:32:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-23 ~ 6.1.4-24 

##### eeacms/plone-backend:[6.1.4-24](https://github.com/eea/plone-backend/releases/tag/6.1.4-24)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.1 ~ 14.2

* Feature: enrich serialized internal Image blocks with the permission-safe
 live Image title, lazily classify legacy alt provenance, and remove the
 transient title again during deserialization (issue #305021).
 [razvanMiu]


## [6.1.4-26](https://github.com/eea/insitu-backend/releases/tag/6.1.4-26) - 2026-10-02T00:11:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-22 ~ 6.1.4-23 

##### eeacms/plone-backend:[6.1.4-23](https://github.com/eea/plone-backend/releases/tag/6.1.4-23)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.0 ~ 14.1

* Change: Add children sort_order and sort_on for given portal_types to sort
 [nileshgulia1]


## [6.1.4-25](https://github.com/eea/insitu-backend/releases/tag/6.1.4-25) - 2026-10-01T00:07:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-21 ~ 6.1.4-22 

##### eeacms/plone-backend:[6.1.4-22](https://github.com/eea/plone-backend/releases/tag/6.1.4-22)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.9 ~ 14.0

* Change: Revert to no subsite logo behavior, not needed 
 [tedw87]


## [6.1.4-24](https://github.com/eea/insitu-backend/releases/tag/6.1.4-24) - 2026-09-29T23:22:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-20 ~ 6.1.4-21 

##### eeacms/plone-backend:[6.1.4-21](https://github.com/eea/plone-backend/releases/tag/6.1.4-21)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.8 ~ 13.9

* Change: Release - Restore subsite expansion adapter for subsite_logo_main
 [tedw87]


## [6.1.4-23](https://github.com/eea/insitu-backend/releases/tag/6.1.4-23) - 2026-09-26T00:30:43Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-19 ~ 6.1.4-20 

##### eeacms/plone-backend:[6.1.4-20](https://github.com/eea/plone-backend/releases/tag/6.1.4-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.7 ~ 13.8

* Change: Add Subsite Behaviour, Expose main logo setting in Subsite REST response
 [tedw87]
* Feature: Add support for sort_on and sort_order through portal_actions
 [nileshgulia1]


## [6.1.4-22](https://github.com/eea/insitu-backend/releases/tag/6.1.4-22) - 2026-09-18T14:23:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-18 ~ 6.1.4-19 

##### eeacms/plone-backend:[6.1.4-19](https://github.com/eea/plone-backend/releases/tag/6.1.4-19)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.4 ~ 6.5

* Fix: Load Publication type values in listing block selection criteria.
 Include an upgrade step to enable vocabulary fetching on existing sites.
 [refs #305522]


## [6.1.4-21](https://github.com/eea/insitu-backend/releases/tag/6.1.4-21) - 2026-08-20T00:09:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-17 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]


## [6.1.4-20](https://github.com/eea/insitu-backend/releases/tag/6.1.4-20) - 2026-08-19T00:10:54Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-16 ~ 6.1.4-17 

##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]


## [6.1.4-19](https://github.com/eea/insitu-backend/releases/tag/6.1.4-19) - 2026-08-08T00:22:37Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-15 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]


## [6.1.4-18](https://github.com/eea/insitu-backend/releases/tag/6.1.4-18) - 2026-08-07T09:56:46Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-14 ~ 6.1.4-15 

##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]


## [6.1.4-17](https://github.com/eea/insitu-backend/releases/tag/6.1.4-17) - 2026-08-06T00:32:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-13 ~ 6.1.4-14 

##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]


## [6.1.4-16](https://github.com/eea/insitu-backend/releases/tag/6.1.4-16) - 2026-07-29T00:20:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-15](https://github.com/eea/insitu-backend/releases/tag/6.1.4-15) - 2026-07-14T23:24:57Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-11 ~ 6.1.4-12 

##### eeacms/plone-backend:[6.1.4-12](https://github.com/eea/plone-backend/releases/tag/6.1.4-12)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.1 ~ 6.2

* Change: Replace the generated Publication type taxonomy field with the
 dedicated ``publication_type`` behavior and migrate its catalog and
 search configuration.
 [dobri1408]

### Internal

- fix: Add betterleaks github action - refs #304517 - [dobri1408 -  [`92cd1e1`](https://github.com/eea/insitu-backend/commit/92cd1e18ef36f5d17281dedc6514bf5892b1b1be)]

## [6.1.4-14](https://github.com/eea/insitu-backend/releases/tag/6.1.4-14) - 2026-07-14T00:04:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-10 ~ 6.1.4-11 

##### eeacms/plone-backend:[6.1.4-11](https://github.com/eea/plone-backend/releases/tag/6.1.4-11)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.3 ~ 1.4

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.6 ~ 1.7

###### [eea.api.layout](https://github.com/eea/eea.api.layout/releases): 3.4 ~ 3.5

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.banner](https://github.com/eea/eea.banner/releases): 1.7 ~ 1.8

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.0 ~ 6.1

* Feature: Add the Publication type taxonomy, search configuration,
 content-type behavior activation and CSV content migration report.
 [refs #305522]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 4.0 ~ 4.1

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.4 ~ 8.5

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.schema.slate](https://github.com/eea/eea.schema.slate/releases): 1.3 ~ 1.4

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.sentry](https://github.com/eea/eea.sentry/releases): 3.1 ~ 3.2

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.2 ~ 13.3

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.zotero](https://github.com/eea/eea.zotero/releases): 1.5 ~ 1.6

* Change: fix: SonarQube report - refs #305404
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.8 ~ 12.9

* Change: fix: SonarQube report - refs #305404
  [avoinea]


## [6.1.4-13](https://github.com/eea/insitu-backend/releases/tag/6.1.4-13) - 2026-07-11T00:12:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-9 ~ 6.1.4-10 

##### eeacms/plone-backend:[6.1.4-10](https://github.com/eea/plone-backend/releases/tag/6.1.4-10)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.1 ~ 13.2

* Fix: Delegate to collective.exportimport's image serializers when one of its
 export markers is present on the request.
 [claudiaifrim - refs #304938]


## [6.1.4-12](https://github.com/eea/insitu-backend/releases/tag/6.1.4-12) - 2026-07-07T13:18:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-8 ~ 6.1.4-9 

##### eeacms/plone-backend:[6.1.4-9](https://github.com/eea/plone-backend/releases/tag/6.1.4-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.0 ~ 13.1

* Fix: Normalize internal backend URLs (e.g. backend:8080) saved in volto blocks
 by SSR to avoid broken links. Add unit tests for URL normalizer.
 [razvanMiu - refs #305419]


## [6.1.4-11](https://github.com/eea/insitu-backend/releases/tag/6.1.4-11) - 2026-07-05T00:11:48Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-7 ~ 6.1.4-8 

##### eeacms/plone-backend:[6.1.4-8](https://github.com/eea/plone-backend/releases/tag/6.1.4-8)
###### Internal

- use postgres 14 - [valentinab25 - [`a94bc84`](https://github.com/eea/plone-backend/commit/a94bc84848c3928f235c3667030b8041a20a06be)]


## [6.1.4-10](https://github.com/eea/insitu-backend/releases/tag/6.1.4-10) - 2026-06-25T15:49:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-6 ~ 6.1.4-7 

##### eeacms/plone-backend:[6.1.4-7](https://github.com/eea/plone-backend/releases/tag/6.1.4-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.5 ~ 6.0

* Feature: Add IGeoCoverageField marker interface on geo_coverage field
 for scoped serializer adapter registration in eea.volto.policy
 [avoinea - refs #296992]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 3.0 ~ 4.0

* Feature: Add grouped geographic coverage helper methos
 [tedw87 - refs #296992]
* Change: Drop Python 2.7 and Plone 4 support.
 [avoinea - refs #296992]
* Fix: Replace lossy latin-1 encoding with explicit PATH_SEPARATOR stripping
 in taxonomy value normalization
 [avoinea - refs #296992]
* Feature: Add RAM caching (plone.memoize) to geotags, biotags and country
 mappings taxonomy parsing
 [avoinea - refs #296992]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.7 ~ 13.0

* Feature: Scope geo_coverage serializer to IGeoCoverageField marker interface
 instead of all JSON fields. Add eea.geolocation as explicit dependency.
 [avoinea - refs #296992]
* Feature: Serialize grouped geographic coverage
 [tedw87 - refs #296992]


## [6.1.4-9](https://github.com/eea/insitu-backend/releases/tag/6.1.4-9) - 2026-06-24T16:46:47Z

### Internal

- test: increase retrys on tests - [valentinab25 -  [`af3ef21`](https://github.com/eea/insitu-backend/commit/af3ef213e6633aef77996b7816fbc1a997f00614)]

## [6.1.4-8](https://github.com/eea/insitu-backend/releases/tag/6.1.4-8) - 2026-06-18T08:10:37Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-5 ~ 6.1.4-6 

##### eeacms/plone-backend:[6.1.4-6](https://github.com/eea/plone-backend/releases/tag/6.1.4-6)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.8 ~ 3.0

* New: Add EEA40 member states group (EEA38 + Ukraine + Moldova) to
 geotags taxonomy. Includes upgrade step for existing sites and
 updated VDEX profile for new installations.
 [avoinea - refs #304772]


## [6.1.4-7](https://github.com/eea/insitu-backend/releases/tag/6.1.4-7) - 2026-06-09T23:19:36Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.7 ~ 12.8

* Fix: return 404 from ``@connector-data`` for content without a connector
  data provider instead of raising ``ValueError``
  [dobri1408]


## [6.1.4-6](https://github.com/eea/insitu-backend/releases/tag/6.1.4-6) - 2026-06-04T08:48:57Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-4 ~ 6.1.4-5 

##### eeacms/plone-backend:[6.1.4-5](https://github.com/eea/plone-backend/releases/tag/6.1.4-5)
###### Internal

- Add zodbpack configuration for RelStorage - [dobri1408 - [`16651a2`](https://github.com/eea/plone-backend/commit/16651a2e6890173e965330b89f4540232c9febed)]
- Add zodbpack.conf to Dockerfile - [dobri1408 - [`1cdbfc6`](https://github.com/eea/plone-backend/commit/1cdbfc61b64b485227f3e2bb290b7c5d065da760)]


## [6.1.4-5](https://github.com/eea/insitu-backend/releases/tag/6.1.4-5) - 2026-05-27T00:00:54Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-3 ~ 6.1.4-4 

##### eeacms/plone-backend:[6.1.4-4](https://github.com/eea/plone-backend/releases/tag/6.1.4-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.6 ~ 12.7

* Fix: Override Plone search RSS template to use feed item title property
 [dobri1408]


## [6.1.4-4](https://github.com/eea/insitu-backend/releases/tag/6.1.4-4) - 2026-05-22T00:01:40Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-2 ~ 6.1.4-3 

##### eeacms/plone-backend:[6.1.4-3](https://github.com/eea/plone-backend/releases/tag/6.1.4-3)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.4 ~ 12.6

* Fix: Restore Plone 5.2 / Plone 6 compatibility for Scripts/Styles viewlets
 (try scripts/styles modules, fall back to resource)
 [valipod]

* Fix: Point Scripts/Styles viewlets to their split modules (.scripts/.styles)
 [valipod]

###### Internal

- undo Release eea.volto.policy 12.5 - [valentinab25 - [`64cbda6`](https://github.com/eea/plone-backend/commit/64cbda678c004c2ed6a14b29fab9dc69b075d59f)]


## [6.1.4-3](https://github.com/eea/insitu-backend/releases/tag/6.1.4-3) - 2026-05-08T23:16:20Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.6 ~ 12.7

* Fix: list index out of range
  [avoinea - sentry #420262]


## [6.1.4-2](https://github.com/eea/insitu-backend/releases/tag/6.1.4-2) - 2026-04-29T15:18:52Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-1 ~ 6.1.4-2 

##### eeacms/plone-backend:[6.1.4-2](https://github.com/eea/plone-backend/releases/tag/6.1.4-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.3 ~ 12.4

* Change: Cleanup printf - TeaserBlockSerializerBase._process_data called
 [avoinea]


## [6.1.4-1](https://github.com/eea/insitu-backend/releases/tag/6.1.4-1) - 2026-04-29T08:47:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-21 ~ 6.1.4-1 

##### eeacms/plone-backend:[6.1.4-1](https://github.com/eea/plone-backend/releases/tag/6.1.4-1)
###### Plone

###### Upgrade 6.1.3 ~ 6.1.4 

* Plone [6.1.4](https://plone.org/download/releases/6.1.4)

###### Dependency updates

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.40.3 ~ 0.41.0

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.2.4 ~ 3.5.0

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.4.0.post0 ~ 3.5.0

###### [odict](https://pypi.org/project/odict/#changelog): 1.9.0 ~ 2.0.0

###### [plumber](https://pypi.org/project/plumber/#changelog): 1.7 ~ 2.0.0

###### New packages

###### [authomatic](https://pypi.org/project/authomatic/#changelog): 1.3.0

###### [bda-cache](https://pypi.org/project/bda-cache/#changelog): 1.3.0

###### [hurry-filesize](https://pypi.org/project/hurry-filesize/#changelog): 0.9

###### [node-ext-ldap](https://pypi.org/project/node-ext-ldap/#changelog): 2.0.0

###### [node-ext-ugm](https://pypi.org/project/node-ext-ugm/#changelog): 2.0.0

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.6.3

###### [pyyaml](https://pypi.org/project/pyyaml/#changelog): 6.0.3

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 2.58.0

###### [yafowil-bootstrap](https://pypi.org/project/yafowil-bootstrap/#changelog): 2.0.0a2

###### [yafowil-plone](https://pypi.org/project/yafowil-plone/#changelog): 5.0.0

###### [yafowil-widget-array](https://pypi.org/project/yafowil-widget-array/#changelog): 1.8

###### [yafowil-widget-dict](https://pypi.org/project/yafowil-widget-dict/#changelog): 1.9

###### [yafowil-yaml](https://pypi.org/project/yafowil-yaml/#changelog): 2.1

###### [z3c-jbot](https://pypi.org/project/z3c-jbot/#changelog): 3.1

###### Removed packages

###### [Authomatic](https://pypi.org/project/Authomatic/#changelog): 1.3.0

###### [bda.cache](https://pypi.org/project/bda.cache/#changelog): 1.3.0

###### [five.globalrequest](https://pypi.org/project/five.globalrequest/#changelog): 99.1

###### [hurry.filesize](https://pypi.org/project/hurry.filesize/#changelog): 0.9

###### [node.ext.ldap](https://pypi.org/project/node.ext.ldap/#changelog): 1.2

###### [node.ext.ugm](https://pypi.org/project/node.ext.ugm/#changelog): 1.1

###### [plone.synchronize](https://pypi.org/project/plone.synchronize/#changelog): 1.0.4

###### [sentry.sdk](https://pypi.org/project/sentry.sdk/#changelog): 2.45.0

###### [yafowil.bootstrap](https://pypi.org/project/yafowil.bootstrap/#changelog): 2.0.0a2

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 5.0.0

###### [yafowil.widget.array](https://pypi.org/project/yafowil.widget.array/#changelog): 1.7

###### [yafowil.widget.dict](https://pypi.org/project/yafowil.widget.dict/#changelog): 1.8

###### [yafowil.yaml](https://pypi.org/project/yafowil.yaml/#changelog): 2.0

###### Internal

- Upgrade Plone backend to 6.1.4 (#13)

* Upgrade Plone backend to 6.1.4

* fix resolutionimpossible

* Upgrade picked pins

---------

Co-authored-by: Alin Voinea <contact@avoinea.com> - [Teodor Voicu - [`b931d07`](https://github.com/eea/plone-backend/commit/b931d07f32827423ddcd971d45579b8f931ccd77)]
- fix: tests - [Alin Voinea - [`29aa349`](https://github.com/eea/plone-backend/commit/29aa3491676062d1733d692dcd4c189aff5d37c0)]
- CHANGELOG.md - [valentinab25 - [`c956dcd`](https://github.com/eea/plone-backend/commit/c956dcdc2b2c4e16b7533164bca11c74cfa848f8)]
- chore: Fix calculate version, remove wrong docs - [valentinab25 - [`20d7419`](https://github.com/eea/plone-backend/commit/20d74190e6c9475c2529be39b1371e7b857d8979)]


## [6.1.3-17](https://github.com/eea/insitu-backend/releases/tag/6.1.3-17) - 2026-04-22T00:07:51Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-20 ~ 6.1.3-21 

##### eeacms/plone-backend:[6.1.3-21](https://github.com/eea/plone-backend/releases/tag/6.1.3-21)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.2 ~ 12.3

* Change: Rename header settings control panel and add @layout-blocks-duplicates endpoint
 [razvanMiu]


## [6.1.3-16](https://github.com/eea/insitu-backend/releases/tag/6.1.3-16) - 2026-04-18T00:15:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-19 ~ 6.1.3-20 

##### eeacms/plone-backend:[6.1.3-20](https://github.com/eea/plone-backend/releases/tag/6.1.3-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.1 ~ 12.2

* Change: update default registry
 [razvanMiu]


## [6.1.3-15](https://github.com/eea/insitu-backend/releases/tag/6.1.3-15) - 2026-04-17T00:14:35Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-18 ~ 6.1.3-19 

##### eeacms/plone-backend:[6.1.3-19](https://github.com/eea/plone-backend/releases/tag/6.1.3-19)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.0 ~ 12.1

* Change: Change header defaults
 [razvanMiu]


## [6.1.3-14](https://github.com/eea/insitu-backend/releases/tag/6.1.3-14) - 2026-04-16T00:18:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-17 ~ 6.1.3-18 

##### eeacms/plone-backend:[6.1.3-18](https://github.com/eea/plone-backend/releases/tag/6.1.3-18)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.4 ~ 5.5

* Change: Add unit tests for seq_strip and tuplize functions
 [avoinea]


## [6.1.3-13](https://github.com/eea/insitu-backend/releases/tag/6.1.3-13) - 2026-04-15T00:16:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-16 ~ 6.1.3-17 

##### eeacms/plone-backend:[6.1.3-17](https://github.com/eea/plone-backend/releases/tag/6.1.3-17)
###### Dependency updates

###### [eea.api.layout](https://github.com/eea/eea.api.layout/releases): 3.3 ~ 3.4

* Change: Add unit tests for serializer blocks logic
 [avoinea]

###### [eea.banner](https://github.com/eea/eea.banner/releases): 1.5 ~ 1.7

* Change: Add unit tests for isTrue function
 [avoinea]

* Change: Add unit tests for isTrue function
 [avoinea]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.7 ~ 2.8

* Change: feat: Add integration tests for @geolocation REST API views
 [avoinea]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.3 ~ 8.4

* Change: Add integration tests for captchakey and CaptchaVerify
 [avoinea]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.4 ~ 12.0

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.5 ~ 12.6

* Change: Add unit tests for queryparser and queryfilter modules
  [avoinea]


## [6.1.3-12](https://github.com/eea/insitu-backend/releases/tag/6.1.3-12) - 2026-03-26T01:22:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-15 ~ 6.1.3-16 

##### eeacms/plone-backend:[6.1.3-16](https://github.com/eea/plone-backend/releases/tag/6.1.3-16)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.3 ~ 11.4

* Change: (FIX): Fix 404 page when parent is private refs #284281
 [dobri1408]


## [6.1.3-11](https://github.com/eea/insitu-backend/releases/tag/6.1.3-11) - 2026-03-07T01:08:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-14 ~ 6.1.3-15 

##### eeacms/plone-backend:[6.1.3-15](https://github.com/eea/plone-backend/releases/tag/6.1.3-15)
###### Dependency updates

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.1.7 ~ 3.1.8dev1

###### Internal

- Patch release collective.taxonomy 3.1.8dev1 - refs #285635 - [Alin Voinea - [`4b2a920`](https://github.com/eea/plone-backend/commit/4b2a9206481b84bf70fed0b9c830ce63ad35b78d)]


## [6.1.3-10](https://github.com/eea/insitu-backend/releases/tag/6.1.3-10) - 2026-03-05T01:17:14Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-13 ~ 6.1.3-14 

##### eeacms/plone-backend:[6.1.3-14](https://github.com/eea/plone-backend/releases/tag/6.1.3-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.2 ~ 11.3

* Fix: Override titles on cards when target is selected
 [tedw87 - refs #298262]


## [6.1.3-9](https://github.com/eea/insitu-backend/releases/tag/6.1.3-9) - 2026-02-26T00:18:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-12 ~ 6.1.3-13 

##### eeacms/plone-backend:[6.1.3-13](https://github.com/eea/plone-backend/releases/tag/6.1.3-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.3 ~ 5.4

* Bug fix: Lang support for taxonomies
 [dobri1408 - refs #282886]


## [6.1.3-8](https://github.com/eea/insitu-backend/releases/tag/6.1.3-8) - 2026-02-06T01:00:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-11 ~ 6.1.3-12 

##### eeacms/plone-backend:[6.1.3-12](https://github.com/eea/plone-backend/releases/tag/6.1.3-12)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.5 ~ 1.7


## [6.1.3-7](https://github.com/eea/insitu-backend/releases/tag/6.1.3-7) - 2026-02-04T00:16:30Z

### Dependency updates

#### Removed packages

##### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.0

### Internal

- Remove addons from constraints and requirements since they are already in plone-backend - [Teodor -  [`ceb657e`](https://github.com/eea/insitu-backend/commit/ceb657e328f0d2822ec2ebb80b99179d9287a446)]

## [6.1.3-6](https://github.com/eea/insitu-backend/releases/tag/6.1.3-6) - 2026-01-28T14:18:53Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-10 ~ 6.1.3-11 

##### eeacms/plone-backend:[6.1.3-11](https://github.com/eea/plone-backend/releases/tag/6.1.3-11)
###### Dependency updates

###### Downgrades 

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.6 ~ 1.5

###### Internal

- Revert pas.plugins.eea to previous version - [Teodor - [`c6f89e2`](https://github.com/eea/plone-backend/commit/c6f89e2c0e0e8e71cf5250791c38f84f3cf54a6a)]


## [6.1.3-5](https://github.com/eea/insitu-backend/releases/tag/6.1.3-5) - 2026-01-28T00:17:56Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.4 ~ 12.5

* Change: Release
  [laszlocseh]


## [6.1.3-4](https://github.com/eea/insitu-backend/releases/tag/6.1.3-4) - 2025-12-23T00:53:30Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-9 ~ 6.1.3-10 

##### eeacms/plone-backend:[6.1.3-10](https://github.com/eea/plone-backend/releases/tag/6.1.3-10)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.1 ~ 11.2

* Fix: Index image scales with relative_path to context
 [avoinea - refs #295495]


## [6.1.3-3](https://github.com/eea/insitu-backend/releases/tag/6.1.3-3) - 2025-12-22T10:13:55Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-8 ~ 6.1.3-9 

##### eeacms/plone-backend:[6.1.3-9](https://github.com/eea/plone-backend/releases/tag/6.1.3-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.0 ~ 11.1

* Fix: Handle NoInteraction during inherited field lookup in indexing
 [avoinea - refs #295495]


## [6.1.3-2](https://github.com/eea/insitu-backend/releases/tag/6.1.3-2) - 2025-12-22T01:09:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-7 ~ 6.1.3-8 

##### eeacms/plone-backend:[6.1.3-8](https://github.com/eea/plone-backend/releases/tag/6.1.3-8)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 10.0 ~ 11.0

* Feature: Inheritable fields, for example inherit preview_image from parent if context doesn't have a preview_image
 [razvanMiu - refs #295495]


## [6.1.3-1](https://github.com/eea/insitu-backend/releases/tag/6.1.3-1) - 2025-12-20T00:18:04Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-21 ~ 6.1.3-7 

##### eeacms/plone-backend:[6.1.3-7](https://github.com/eea/plone-backend/releases/tag/6.1.3-7)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.3 ~ 10.0

###### What's Changed
* Advanced restricted block by @tedw87 in https://github.com/eea/eea.volto.policy/pull/88
* Release 10.0 by @avoinea in https://github.com/eea/eea.volto.policy/pull/89


**Full Changelog**: https://github.com/eea/eea.volto.policy/compare/9.3...10.0

###### Internal

- Release eea.volto.policy 10.0 - [Alin Voinea - [`505df34`](https://github.com/eea/plone-backend/commit/505df34459a3c50cf98ad63cdc4a6abe6f6c9c70)]
##### eeacms/plone-backend:[6.1.3-6](https://github.com/eea/plone-backend/releases/tag/6.1.3-6)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.2 ~ 9.3

* Fix: migration script to handle missing catalog entries for images
 [ichim-david refs #254622]

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.5 ~ 1.6

###### Internal

- test: updated tests for 6.1.3 - refs #288125 - [Calin Vlad - [`e9884de`](https://github.com/eea/plone-backend/commit/e9884dec97f6ec1175052ca460927b0d01bff824)]
##### eeacms/plone-backend:[6.1.3-5](https://github.com/eea/plone-backend/releases/tag/6.1.3-5)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.12 ~ 1.15

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc3 ~ 2.0.0

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3 ~ 1.8.4

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.4 ~ 3.4.5

###### [sentry.sdk](https://pypi.org/project/sentry.sdk/#changelog): 2.42.1 ~ 2.45.0

###### Downgrades 

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.4.0 ~ 3.4.0.post0

###### Removed packages

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0.2

###### [z3c.jbot](https://pypi.org/project/z3c.jbot/#changelog): 3.1

###### Internal

- Upgrade packages pins to the latest minor release - [Alin Voinea - [`515577d`](https://github.com/eea/plone-backend/commit/515577d355a2250e58d8f7765a9155106aad6c8b)]
- fix: Remove duplicate package pins - [Alin Voinea - [`24ea3ac`](https://github.com/eea/plone-backend/commit/24ea3acd606241cbc509278248ff2304f911adf0)]
##### eeacms/plone-backend:[6.1.3-4](https://github.com/eea/plone-backend/releases/tag/6.1.3-4)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.2 ~ 1.3

* Change: Release
 [avoinea]

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.5 ~ 1.6

###### [eea.api.layout](https://github.com/eea/eea.api.layout/releases): 3.2 ~ 3.3

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.banner](https://github.com/eea/eea.banner/releases): 1.4 ~ 1.5

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.6 ~ 2.7

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.2 ~ 8.3

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.schema.slate](https://github.com/eea/eea.schema.slate/releases): 1.2 ~ 1.3

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.sentry](https://github.com/eea/eea.sentry/releases): 3.0 ~ 3.1

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.1 ~ 9.2

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.zotero](https://github.com/eea/eea.zotero/releases): 1.4 ~ 1.5

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### Internal

- fix: Plone upgrades steps from 6.0.15 to 6.1.3 - refs #288125 - [Alin Voinea - [`33ab97d`](https://github.com/eea/plone-backend/commit/33ab97d0ea7aa73347273e1f512e488efb27db37)]
##### eeacms/plone-backend:[6.1.3-3](https://github.com/eea/plone-backend/releases/tag/6.1.3-3)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.1 ~ 1.2

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]
##### eeacms/plone-backend:[6.1.3-2](https://github.com/eea/plone-backend/releases/tag/6.1.3-2)
###### Internal

- chore(dev): use Plone 6.1.3 in dev environments - [nileshgulia1 - [`5357f4e`](https://github.com/eea/plone-backend/commit/5357f4e82fbd3a95ab28be14ba6a5cc0ace806c7)]
- fix: provide more retries time - [nileshgulia1 - [`a409531`](https://github.com/eea/plone-backend/commit/a409531778238b04f36be8fbd63ca7ad835a79a0)]
- fix(flaky-tests): provide more retries in tests - [nileshgulia1 - [`ea12247`](https://github.com/eea/plone-backend/commit/ea12247f43adc81b12a8d4886ab508b329314af6)]
- fix(flaky-tests): more tests - [nileshgulia1 - [`fc467af`](https://github.com/eea/plone-backend/commit/fc467afe0f927320b8759afaaca8842282103acf)]
##### eeacms/plone-backend:[6.1.3-1](https://github.com/eea/plone-backend/releases/tag/6.1.3-1)
###### Plone

###### Upgrade 6.0.15 ~ 6.1.3 

* Plone [6.1.3](https://plone.org/download/releases/6.1.3)
* Plone [6.1.2](https://plone.org/download/releases/6.1.2)
* Plone [6.1.1](https://plone.org/download/releases/6.1.1)
* Plone [6.1.1rc2](https://plone.org/download/releases/6.1.1rc2)
* Plone [6.1.1rc1](https://plone.org/download/releases/6.1.1rc1)
* Plone [6.1.0](https://plone.org/download/releases/6.1.0)
* Plone [6.1.0rc1](https://plone.org/download/releases/6.1.0rc1)
* Plone [6.1.0b2](https://plone.org/download/releases/6.1.0b2)
* Plone [6.1.0b1](https://plone.org/download/releases/6.1.0b1)
* Plone [6.1.0a5](https://plone.org/download/releases/6.1.0a5)
* Plone [6.1.0a4](https://plone.org/download/releases/6.1.0a4)
* Plone [6.1.0a3](https://plone.org/download/releases/6.1.0a3)
* Plone [6.1.0a2](https://plone.org/download/releases/6.1.0a2)
* Plone [6.1.0a1](https://plone.org/download/releases/6.1.0a1)
* Plone [6.1.0a1.dev0](https://plone.org/download/releases/6.1.0a1.dev0)

###### Dependency updates

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.7.0 ~ 2.8.0

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.39.1 ~ 0.40.3

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.1.1 ~ 3.2.4

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.3.0 ~ 3.4.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 5.0.0a2 ~ 5.0.0

###### [z3c.jbot](https://pypi.org/project/z3c.jbot/#changelog): 2.0 ~ 3.1

###### Downgrades 

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.1 ~ 3.1.7

###### New packages

###### [requests-futures](https://pypi.org/project/requests-futures/#changelog): 1.0.2

###### [sentry.sdk](https://pypi.org/project/sentry.sdk/#changelog): 2.42.1

###### Removed packages

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.4.2

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.45.0

###### Internal

- feat: Upgrade to plone 6.1.3 - [Nilesh - [`8c4663f`](https://github.com/eea/plone-backend/commit/8c4663f623dfce260c8917f025aed1907705bdd5)]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.3 ~ 12.4

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

### Internal

- update tests - [vladcalin-edw -  [`c7f1381`](https://github.com/eea/insitu-backend/commit/c7f13819e509fe858e8ecc96620eb67a28ddbbfb)]
- removed Type=classic - [vladcalin-edw -  [`8945b1e`](https://github.com/eea/insitu-backend/commit/8945b1e77229460f6be644e77164e8fa90d5c9e0)]
- Merge branch 'master' of github.com:eea/insitu-backend into update-plone-6.1.3-tests - [vladcalin-edw -  [`33d4e3a`](https://github.com/eea/insitu-backend/commit/33d4e3a0203e53e90193ebbc27c106e44a56460d)]
- updated tests - [vladcalin-edw -  [`5e9a3f0`](https://github.com/eea/insitu-backend/commit/5e9a3f00df33bb70436bd1bee5d20d2c21c76abc)]

## [6.0.15-36](https://github.com/eea/insitu-backend/releases/tag/6.0.15-36) - 2025-10-25T00:08:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-20 ~ 6.0.15-21 

##### eeacms/plone-backend:[6.0.15-21](https://github.com/eea/plone-backend/releases/tag/6.0.15-21)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.1 ~ 8.2

* Change: Fix: use plone.volto:default profile instead of default-homepage
 [nileshgulia1]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.0 ~ 9.1

* Fix: tests for Plone 5
 [ichim-david - refs #292589]


## [6.0.15-35](https://github.com/eea/insitu-backend/releases/tag/6.0.15-35) - 2025-10-23T23:58:58Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-19 ~ 6.0.15-20 

##### eeacms/plone-backend:[6.0.15-20](https://github.com/eea/plone-backend/releases/tag/6.0.15-20)
###### Internal

- fix: security CVE vulnerability on lib2xml - [nileshgulia1 - [`f7b734c`](https://github.com/eea/plone-backend/commit/f7b734c11b574ee0018c26864e4ce5e44001eb89)]


## [6.0.15-34](https://github.com/eea/insitu-backend/releases/tag/6.0.15-34) - 2025-10-08T17:10:12Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-18 ~ 6.0.15-19 

##### eeacms/plone-backend:[6.0.15-19](https://github.com/eea/plone-backend/releases/tag/6.0.15-19)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.4 ~ 9.0

* Fix: teaser block serializer to not clear href for non-http urls
 [ichim-david - refs #292589]
* Breaking: drop testing for Plone 5 that used plone.restapi 8.x
 Version 8 was deprecated in 2023
 [ichim-david - refs #292589]


## [6.0.15-33](https://github.com/eea/insitu-backend/releases/tag/6.0.15-33) - 2025-08-28T09:46:01Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.2 ~ 12.3

* Fix: Broken release


## [6.0.15-32](https://github.com/eea/insitu-backend/releases/tag/6.0.15-32) - 2025-08-27T23:13:41Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.1 ~ 12.2

* Change: fix csv file data decoding
  [razvanMiu]


## [6.0.15-31](https://github.com/eea/insitu-backend/releases/tag/6.0.15-31) - 2025-08-27T14:56:44Z

### Dependency updates

##### [eea.api.dataconnector](https://pypi.org/project/eea.api.dataconnector/#changelog): 12.0 ~ 12.1


## [6.0.15-30](https://github.com/eea/insitu-backend/releases/tag/6.0.15-30) - 2025-08-20T23:46:25Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-17 ~ 6.0.15-18 

##### eeacms/plone-backend:[6.0.15-18](https://github.com/eea/plone-backend/releases/tag/6.0.15-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.3 ~ 8.4

* Change: feat: Control Navigation Settings TTW - refs #288509
 [avoinea]


## [6.0.15-29](https://github.com/eea/insitu-backend/releases/tag/6.0.15-29) - 2025-08-20T16:13:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-16 ~ 6.0.15-17 

##### eeacms/plone-backend:[6.0.15-17](https://github.com/eea/plone-backend/releases/tag/6.0.15-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.2 ~ 8.3

* Change: Release
 [dobri1408]


## [6.0.15-28](https://github.com/eea/insitu-backend/releases/tag/6.0.15-28) - 2025-08-11T23:44:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-15 ~ 6.0.15-16 

##### eeacms/plone-backend:[6.0.15-16](https://github.com/eea/plone-backend/releases/tag/6.0.15-16)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.1 ~ 8.2

* Change: Release with an older python 3 version
 [valentinab25]


## [6.0.15-27](https://github.com/eea/insitu-backend/releases/tag/6.0.15-27) - 2025-08-05T23:45:14Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-14 ~ 6.0.15-15 

##### eeacms/plone-backend:[6.0.15-15](https://github.com/eea/plone-backend/releases/tag/6.0.15-15)
###### Internal

- the username is not eeacms - [valentinab25 - [`38093a9`](https://github.com/eea/plone-backend/commit/38093a9f5222ec3642c79fb65ebf12e836da7009)]


## [6.0.15-26](https://github.com/eea/insitu-backend/releases/tag/6.0.15-26) - 2025-08-05T08:46:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-13 ~ 6.0.15-14 

##### eeacms/plone-backend:[6.0.15-14](https://github.com/eea/plone-backend/releases/tag/6.0.15-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.0 ~ 8.1

* Change: fix(upgrade): for images, allowing also to run @@image-migrate script
 [ichim-david]


## [6.0.15-25](https://github.com/eea/insitu-backend/releases/tag/6.0.15-25) - 2025-08-01T23:49:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-12 ~ 6.0.15-13 

##### eeacms/plone-backend:[6.0.15-13](https://github.com/eea/plone-backend/releases/tag/6.0.15-13)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.2 ~ 8.0

* Create method to update all backend:8080 to resolveuid
 [dobri1408 - refs #290024]
* Feature: added migration script for `item`, `teaser` and `hero`
 to new attachedimage array of object like object_browser widget
 [ichim-david refs #254622]


## [6.0.15-19](https://github.com/eea/insitu-backend/releases/tag/6.0.15-19) - 2025-07-23T23:41:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-11 ~ 6.0.15-12 

##### eeacms/plone-backend:[6.0.15-12](https://github.com/eea/plone-backend/releases/tag/6.0.15-12)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.4 ~ 1.5
##### eeacms/plone-backend:[6.0.15-11](https://github.com/eea/plone-backend/releases/tag/6.0.15-11)
###### Dependency updates

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.2 ~ 1.5
##### eeacms/plone-backend:[6.0.15-10](https://github.com/eea/plone-backend/releases/tag/6.0.15-10)
###### Dependency updates

###### Downgrades 

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.1dev2 ~ 1.0.0

###### New packages

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel): 1.1

###### Internal

- Release eea.api.controlpanel 1.1. Revert collective.regenv to 1.0.0 - [Alin Voinea - [`4c4ecdd`](https://github.com/eea/plone-backend/commit/4c4ecddf5d188f38267a97886d4b9004568bebf4)]
##### eeacms/plone-backend:[6.0.15-9](https://github.com/eea/plone-backend/releases/tag/6.0.15-9)
###### Internal

- chore: [JENKINS] remove debug - [valentinab25 - [`120747d`](https://github.com/eea/plone-backend/commit/120747d888aafb924da8483e0e7d86b97bdd3802)]
##### eeacms/plone-backend:[6.0.15-8](https://github.com/eea/plone-backend/releases/tag/6.0.15-8)
###### Dependency updates

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.0 ~ 1.0.1dev2

###### Internal

- Release collective.regenv 1.0.1dev2 - [Alin Voinea - [`32572dd`](https://github.com/eea/plone-backend/commit/32572dd4a4f259dcbefc0159f73ddc19232fd755)]
##### eeacms/plone-backend:[6.0.15-7](https://github.com/eea/plone-backend/releases/tag/6.0.15-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.1 ~ 5.3

* Bug fix: Fix creators_fullname and contributors_fullname metadata
 [avoinea - refs #284007]

* Feature: Expose creators_fullname and contributors_fullname as read-only metadata
 [tedw87 - refs #284007]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.1 ~ 7.2

* Feature: Add email field to Users vocabulary
 [tedw87 - refs #274362]
##### eeacms/plone-backend:[6.0.15-6](https://github.com/eea/plone-backend/releases/tag/6.0.15-6)
###### Internal

- Update release_arm64.yml - [Eduard Fironda - [`3d9a41f`](https://github.com/eea/plone-backend/commit/3d9a41fb0bcb6d10528b0b3f3a6d967544ab5214)]
##### eeacms/plone-backend:[6.0.15-5](https://github.com/eea/plone-backend/releases/tag/6.0.15-5)
###### Internal

- Release plone.restapi 9.13.5 - refs #287071 - [Alin Voinea - [`8f7b0c9`](https://github.com/eea/plone-backend/commit/8f7b0c9331c1a792cd248c8fd940b7f654909d44)]
##### eeacms/plone-backend:[6.0.15-4](https://github.com/eea/plone-backend/releases/tag/6.0.15-4)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.3 ~ 1.4
##### eeacms/plone-backend:[6.0.15-3](https://github.com/eea/plone-backend/releases/tag/6.0.15-3)
###### Dependency updates

###### New packages

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc3

###### Internal

- Release pas.plugins.authomatic 2.0.0rc3 - [alin - [`6c9e42b`](https://github.com/eea/plone-backend/commit/6c9e42b009bbf8cf008030023dbeee56ff9e1ebe)]
##### eeacms/plone-backend:[6.0.15-2](https://github.com/eea/plone-backend/releases/tag/6.0.15-2)
###### Dependency updates

###### Removed packages

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc2

###### Internal

- fix: TypeError: argument of type 'bool' is not iterable - refs #286733 - [Alin Voinea - [`0909018`](https://github.com/eea/plone-backend/commit/09090185584cff84b646564b5913d8608e0716f9)]
##### eeacms/plone-backend:[6.0.15-1](https://github.com/eea/plone-backend/releases/tag/6.0.15-1)
###### Plone

###### Upgrade 6.0.14 ~ 6.0.15 

* Plone [6.0.15](https://plone.org/download/releases/6.0.15)
* Plone [6.0.15rc2](https://plone.org/download/releases/6.0.15rc2)
* Plone [6.0.15rc1](https://plone.org/download/releases/6.0.15rc1)

###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.4.0 ~ 2.0.0rc2

###### Internal

- Release Plone 6.0.15 - [Alin Voinea - [`f94d45e`](https://github.com/eea/plone-backend/commit/f94d45e833b9c204eb8654429dc0177ef9029584)]
##### eeacms/plone-backend:[6.0.14-1](https://github.com/eea/plone-backend/releases/tag/6.0.14-1)
###### Plone

###### Upgrade 6.0.13 ~ 6.0.14 

* Plone [6.0.14](https://plone.org/download/releases/6.0.14)

###### Dependency updates

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0.1 ~ 6.0.2

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.15.0 ~ 8.17.1

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.15.1 ~ 8.17.2

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.37.0 ~ 0.39.1

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.1 ~ 0.4.2

###### Internal

- Build and Push ARM Docker Image with GitHub Actions - [Eddie - [`b702fe9`](https://github.com/eea/plone-backend/commit/b702fe94ebc1a8371fc7f5bd045346987eaba225)]
- fix indentation - [Eddie - [`7d0f8ba`](https://github.com/eea/plone-backend/commit/7d0f8ba34a85f5b66c460c8148ad7158d9296c83)]
- Release plone-backend 6.0.14 - [Alin Voinea - [`f4fcf2f`](https://github.com/eea/plone-backend/commit/f4fcf2fc6d6495508c6bc7a8c9d2d3c8295fff70)]
##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2
##### eeacms/plone-backend:[6.0.13-17](https://github.com/eea/plone-backend/releases/tag/6.0.13-17)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev3 ~ 1.4.0

###### New packages

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1

###### Internal

- feat: added pas.plugins.eea - refs #281898 - [Alexandru Ghica - [`25b08d2`](https://github.com/eea/plone-backend/commit/25b08d232d01243e1b8f20eb46e3dd427083cb8d)]
##### eeacms/plone-backend:[6.0.13-16](https://github.com/eea/plone-backend/releases/tag/6.0.13-16)
###### Internal

- Install Products.CMFEditions==4.0.5 - refs #278645 - [Alin Voinea - [`f9be383`](https://github.com/eea/plone-backend/commit/f9be3838d591f0e180ea02dc4b29d6b500310003)]
- fix: Latest setuptool release 75.8.1 break Plone builds - refs #285008 - [alin - [`4dbf8e2`](https://github.com/eea/plone-backend/commit/4dbf8e2725360e6a370c1e13f16994c9206bc224)]
- setuptool workaround

refs #285008 - [Alexandru Ghica - [`51bb5d4`](https://github.com/eea/plone-backend/commit/51bb5d4936d9094d96fcb4ccca77608bdd7a9953)]
- revert - [Alexandru Ghica - [`dd9c0e4`](https://github.com/eea/plone-backend/commit/dd9c0e4740aa24f54fc7eae3377f145095adfd44)]
##### eeacms/plone-backend:[6.0.13-15](https://github.com/eea/plone-backend/releases/tag/6.0.13-15)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.4 ~ 7.0

* Feature: Improve plone.restapi controlpanel to check cp permissions
 [razvanMiu - ref #282173]
* Fix: Link getRemoteUrl for anonymous users when used as part of global navigation
 [ichim-david - refs #284346]
* Fix: navigation layer registration
 [tiberiuichim]
##### eeacms/plone-backend:[6.0.13-14](https://github.com/eea/plone-backend/releases/tag/6.0.13-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.3 ~ 6.4

* Fix: HTML, Slate serializer for resolveuid images
 [avoinea - refs #282435]
##### eeacms/plone-backend:[6.0.13-13](https://github.com/eea/plone-backend/releases/tag/6.0.13-13)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.2 ~ 6.3

* Fix: Context Navigation root_path extract from root_node
 [avoinea - refs #283961]
* Change: Fix Serializer HTML
 [dobri1408 - refs #282435]
##### eeacms/plone-backend:[6.0.13-12](https://github.com/eea/plone-backend/releases/tag/6.0.13-12)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.1 ~ 6.2

* Fix: Add serializer for slate and html blocks refs
 [dobri1408 - refs #282435]
* Feature: add block transformer for contextNavigation
 [nileshgulia1 - refs #282065]
* Feature: add block transformer for versions
 [nileshgulia1 - refs #282065]
##### eeacms/plone-backend:[6.0.13-11](https://github.com/eea/plone-backend/releases/tag/6.0.13-11)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.0 ~ 6.1

* Fix: large query on context navigation when on layout or add new item.
 We return no results when we have the `Additional files` variation set
 since it has potential to have a very large number of items.
 [ichim-david - refs #280463]
* Feature: Add `Language` querystring field in order to be able to filter by language in Search block
 [avoinea - refs #281503]
##### eeacms/plone-backend:[6.0.13-10](https://github.com/eea/plone-backend/releases/tag/6.0.13-10)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.8 ~ 6.0

* Change: Fix plone.app.vocabularies.Users to work with Creators and Contributors Field
 [avoinea - refs #274362]
* Fix: Context Navigation title becoming undefined on Edit when deleting a manually added title
 [ichim-david - refs #280463]
##### eeacms/plone-backend:[6.0.13-9](https://github.com/eea/plone-backend/releases/tag/6.0.13-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.5 ~ 5.8

* Feature: added getObjSize info for File portal_type used to get file size information
 [ichim-david - refs #280463]
* Bug fix: fixed title of the initial navigation item when `side_title_nav` isn't set 
 [ichim-david - refs #280463]

* Change: Improve svg upgrade step to know which svgs are fixed and not revisit them
 [avoinea]

* Feature: customized actions endpoint to allow passing of props to the
 actions endpoint
 [ichim-david - refs #271001]
* Feature: customized breadcrumbs endpoint to add portal_type info to the
 items served by the breadcrumbs endpoint
 [ichim-david - refs #271001]
##### eeacms/plone-backend:[6.0.13-8](https://github.com/eea/plone-backend/releases/tag/6.0.13-8)
###### Dependency updates

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3.dev3 ~ 1.8.3

###### Internal

- Release pas.plugins.ldap 1.8.3 - [Alin Voinea - [`2abae20`](https://github.com/eea/plone-backend/commit/2abae20c9f7d6883f84d39e8bf87b01cf91d1401)]
##### eeacms/plone-backend:[6.0.13-7](https://github.com/eea/plone-backend/releases/tag/6.0.13-7)
###### Internal

- Release plone.restapi 9.8.4 - refs #278606 - [alin - [`7eb5569`](https://github.com/eea/plone-backend/commit/7eb55697078203fb71c544497095a371bc9b4591)]
##### eeacms/plone-backend:[6.0.13-6](https://github.com/eea/plone-backend/releases/tag/6.0.13-6)
###### Internal

- Release plone.restapi 9.8.2 - refs #278606 - [alin - [`52f62e1`](https://github.com/eea/plone-backend/commit/52f62e155b4c3f3c1870f3ecc46b13e7ecd35d1c)]
##### eeacms/plone-backend:[6.0.13-5](https://github.com/eea/plone-backend/releases/tag/6.0.13-5)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.4 ~ 5.5

* Change: Fix broken brain error at the upgrade svg step - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-4](https://github.com/eea/plone-backend/releases/tag/6.0.13-4)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.3 ~ 5.1

* Fix: disable other_organisations behavior on all content types
 [laszlocseh]
##### eeacms/plone-backend:[6.0.13-3](https://github.com/eea/plone-backend/releases/tag/6.0.13-3)
###### Dependency updates

###### New packages

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.0

###### Internal

- Add collective.regenv 1.0.0 - refs #270766 - [Alin Voinea - [`eb10bfa`](https://github.com/eea/plone-backend/commit/eb10bfa30e666f76386a4c6862aeef52b6835915)]
##### eeacms/plone-backend:[6.0.13-2](https://github.com/eea/plone-backend/releases/tag/6.0.13-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.3 ~ 5.4

* Fix: Create a content upgrade script to fix SVGs display 
 [@dobri1408 - refs #276995]
##### eeacms/plone-backend:[6.0.13-1](https://github.com/eea/plone-backend/releases/tag/6.0.13-1)
###### Plone

###### Upgrade 6.0.11.1 ~ 6.0.13 

* Plone [6.0.13](https://plone.org/download/releases/6.0.13)
* Plone [6.0.12](https://plone.org/download/releases/6.0.12)
* Plone [6.0.11](https://plone.org/download/releases/6.0.11)
* Plone [6.0.10](https://plone.org/download/releases/6.0.10)
* Plone [6.0.9](https://plone.org/download/releases/6.0.9)
* Plone [6.0.8](https://plone.org/download/releases/6.0.8)
* Plone [6.0.7](https://plone.org/download/releases/6.0.7)
* Plone [6.0.6](https://plone.org/download/releases/6.0.6)
* Plone [6.0.5](https://plone.org/download/releases/6.0.5)
* Plone [6.0.4](https://plone.org/download/releases/6.0.4)
* Plone [6.0.3](https://plone.org/download/releases/6.0.3)
* Plone [6.0.2](https://plone.org/download/releases/6.0.2)
* Plone [6.0.1](https://plone.org/download/releases/6.0.1)
* Plone [6.0.0](https://plone.org/download/releases/6.0.0)
* Plone [6.0.0rc2](https://plone.org/download/releases/6.0.0rc2)
* Plone [6.0.0rc1](https://plone.org/download/releases/6.0.0rc1)
* Plone [6.0.0b3](https://plone.org/download/releases/6.0.0b3)
* Plone [6.0.0b2](https://plone.org/download/releases/6.0.0b2)
* Plone [6.0.0b1](https://plone.org/download/releases/6.0.0b1)
* Plone [6.0.0a6](https://plone.org/download/releases/6.0.0a6)
* Plone [6.0.0a5](https://plone.org/download/releases/6.0.0a5)
* Plone [6.0.0a4](https://plone.org/download/releases/6.0.0a4)
* Plone [6.0.0a3](https://plone.org/download/releases/6.0.0a3)
* Plone [6.0.0a2](https://plone.org/download/releases/6.0.0a2)
* Plone [6.0.0a1](https://plone.org/download/releases/6.0.0a1)
* Plone [6.0.0a1.dev0](https://plone.org/download/releases/6.0.0a1.dev0)
* Plone [5.2.15](https://plone.org/download/releases/5.2.15)
* Plone [5.2.14](https://plone.org/download/releases/5.2.14)
* Plone [5.2.13](https://plone.org/download/releases/5.2.13)
* Plone [5.2.12](https://plone.org/download/releases/5.2.12)
* Plone [5.2.11](https://plone.org/download/releases/5.2.11)
* Plone [5.2.10](https://plone.org/download/releases/5.2.10)
* Plone [5.2.9](https://plone.org/download/releases/5.2.9)
* Plone [5.2.8](https://plone.org/download/releases/5.2.8)
* Plone [5.2.7](https://plone.org/download/releases/5.2.7)
* Plone [5.2.6](https://plone.org/download/releases/5.2.6)
* Plone [5.2.5](https://plone.org/download/releases/5.2.5)
* Plone [5.2.4](https://plone.org/download/releases/5.2.4)
* Plone [5.2.3](https://plone.org/download/releases/5.2.3)
* Plone [5.2.2](https://plone.org/download/releases/5.2.2)
* Plone [5.2.1](https://plone.org/download/releases/5.2.1)
* Plone [5.2.0](https://plone.org/download/releases/5.2.0)
* Plone [5.2rc5](https://plone.org/download/releases/5.2rc5)
* Plone [5.2rc4](https://plone.org/download/releases/5.2rc4)
* Plone [5.2rc3](https://plone.org/download/releases/5.2rc3)
* Plone [5.2rc2](https://plone.org/download/releases/5.2rc2)
* Plone [5.2rc1](https://plone.org/download/releases/5.2rc1)
* Plone [5.2b1](https://plone.org/download/releases/5.2b1)
* Plone [5.2a2](https://plone.org/download/releases/5.2a2)
* Plone [5.2a1](https://plone.org/download/releases/5.2a1)
* Plone [5.1.7](https://plone.org/download/releases/5.1.7)
* Plone [5.1.6](https://plone.org/download/releases/5.1.6)
* Plone [5.1.5](https://plone.org/download/releases/5.1.5)
* Plone [5.1.4](https://plone.org/download/releases/5.1.4)
* Plone [5.1.3](https://plone.org/download/releases/5.1.3)
* Plone [5.1.2](https://plone.org/download/releases/5.1.2)
* Plone [5.1.1](https://plone.org/download/releases/5.1.1)
* Plone [5.1.0](https://plone.org/download/releases/5.1.0)
* Plone [5.1rc2](https://plone.org/download/releases/5.1rc2)
* Plone [5.1rc1](https://plone.org/download/releases/5.1rc1)
* Plone [5.1b4](https://plone.org/download/releases/5.1b4)
* Plone [5.1b3](https://plone.org/download/releases/5.1b3)
* Plone [5.1b2](https://plone.org/download/releases/5.1b2)
* Plone [5.1b1](https://plone.org/download/releases/5.1b1)
* Plone [5.1a2](https://plone.org/download/releases/5.1a2)
* Plone [5.1a1](https://plone.org/download/releases/5.1a1)
* Plone [5.0.10](https://plone.org/download/releases/5.0.10)
* Plone [5.0.9](https://plone.org/download/releases/5.0.9)
* Plone [5.0.8](https://plone.org/download/releases/5.0.8)
* Plone [5.0.7](https://plone.org/download/releases/5.0.7)
* Plone [5.0.6](https://plone.org/download/releases/5.0.6)
* Plone [5.0.5](https://plone.org/download/releases/5.0.5)
* Plone [5.0.4](https://plone.org/download/releases/5.0.4)
* Plone [5.0.3](https://plone.org/download/releases/5.0.3)
* Plone [5.0.2](https://plone.org/download/releases/5.0.2)
* Plone [5.0.1](https://plone.org/download/releases/5.0.1)
* Plone [5.0](https://plone.org/download/releases/5.0)
* Plone [5.0rc3](https://plone.org/download/releases/5.0rc3)
* Plone [5.0rc2](https://plone.org/download/releases/5.0rc2)
* Plone [5.0rc1](https://plone.org/download/releases/5.0rc1)
* Plone [5.0b4](https://plone.org/download/releases/5.0b4)
* Plone [5.0b3](https://plone.org/download/releases/5.0b3)
* Plone [5.0b2](https://plone.org/download/releases/5.0b2)
* Plone [5.0b1](https://plone.org/download/releases/5.0b1)
* Plone [5.0a3](https://plone.org/download/releases/5.0a3)
* Plone [5.0a2](https://plone.org/download/releases/5.0a2)
* Plone [4.3.20](https://plone.org/download/releases/4.3.20)
* Plone [4.3.19](https://plone.org/download/releases/4.3.19)
* Plone [4.3.18](https://plone.org/download/releases/4.3.18)
* Plone [4.3.17](https://plone.org/download/releases/4.3.17)
* Plone [4.3.16](https://plone.org/download/releases/4.3.16)
* Plone [4.3.15](https://plone.org/download/releases/4.3.15)
* Plone [4.3.14](https://plone.org/download/releases/4.3.14)
* Plone [4.3.13](https://plone.org/download/releases/4.3.13)

###### Dependency updates

###### [Authomatic](https://pypi.org/project/Authomatic/#changelog): 1.2.1 ~ 1.3.0

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.6.1 ~ 2.7.0

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.13.0 ~ 8.15.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.13.1 ~ 8.15.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.36.1 ~ 0.37.0

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.0.3 ~ 3.1.1

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.2.3 ~ 3.3.0

###### New packages

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.4.1

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.1

###### Internal

- feat: Upgrade to Plone 6.0.13 - [alin - [`021a78d`](https://github.com/eea/plone-backend/commit/021a78defa9a1392224cc3d234e90c7be53dfc26)]
##### eeacms/plone-backend:[6.0.11-15](https://github.com/eea/plone-backend/releases/tag/6.0.11-15)
###### Internal

- Upgrade to plone.volto 4.4.3 in order to fix #278170 - [alin - [`4f8a79b`](https://github.com/eea/plone-backend/commit/4f8a79b93b75c63c4012270f9adecef22d68b784)]
##### eeacms/plone-backend:[6.0.11-14](https://github.com/eea/plone-backend/releases/tag/6.0.11-14)
###### Internal

- Pinned Products.CMFCore to version 3.6 - [Alexandru Ghica - [`cb431ab`](https://github.com/eea/plone-backend/commit/cb431ab9019670d34ea2e0706a26b69711f88168)]
- Update requirements.txt - [Alexandru Ghica - [`b0edbab`](https://github.com/eea/plone-backend/commit/b0edbab923ef2cb8723ee3d36f5adc2dfc1ae013)]
- Revert "Update requirements.txt"

This reverts commit b0edbab923ef2cb8723ee3d36f5adc2dfc1ae013. - [alin - [`3e65d11`](https://github.com/eea/plone-backend/commit/3e65d11e1359c135cb10d00228283c52054663b8)]
- Revert "Pinned Products.CMFCore to version 3.6"

This reverts commit cb431ab9019670d34ea2e0706a26b69711f88168. - [alin - [`3a39d74`](https://github.com/eea/plone-backend/commit/3a39d74dc642de814b48a98cdc122189e0a68c5d)]
- Upgrade to Products.CMFCore 3.6 to fix sharing issues - refs #277938 - [alin - [`0adc80c`](https://github.com/eea/plone-backend/commit/0adc80cdc206731ecb58f0be428446fdc08fd55c)]
##### eeacms/plone-backend:[6.0.11-13](https://github.com/eea/plone-backend/releases/tag/6.0.11-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.2 ~ 4.3

* Change: Fix other organisations metadata
 [avoinea]
##### eeacms/plone-backend:[6.0.11-12](https://github.com/eea/plone-backend/releases/tag/6.0.11-12)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.2 ~ 5.3

* Change: Develop
 [tiberiuichim]
##### eeacms/plone-backend:[6.0.11-11](https://github.com/eea/plone-backend/releases/tag/6.0.11-11)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.1 ~ 5.2

* Feature: Check for permissions when serializing restricted blocks
 [razvanMiu - refs #273963]
* Feature: Customized context navigation endpoint to filter portal_type
 [ichim-david - refs #270999]
* Fix: Depth of context navigation endpoint by passing depth parameter
 [ichim-david - refs #270999]
##### eeacms/plone-backend:[6.0.11-10](https://github.com/eea/plone-backend/releases/tag/6.0.11-10)
###### Internal

- fix: Release plone.namedfile==6.3.1 - refs #272819 - [alin - [`716a725`](https://github.com/eea/plone-backend/commit/716a72537dcc66056379c723772e4e5b104ce138)]
##### eeacms/plone-backend:[6.0.11-9](https://github.com/eea/plone-backend/releases/tag/6.0.11-9)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.1 ~ 4.2

* Change: Cleanup code comments and pdb
 [iugin]
##### eeacms/plone-backend:[6.0.11-8](https://github.com/eea/plone-backend/releases/tag/6.0.11-8)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.0 ~ 4.1

* Change: Fix: Latest eea.coremetadata release has issues - refs #273093
 [avoinea]
##### eeacms/plone-backend:[6.0.11-7](https://github.com/eea/plone-backend/releases/tag/6.0.11-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.8 ~ 4.0

* Change: fix(upgrade-script): add try except for KeyError brain.getObjects()
 [ichim-david]
* Fix: Other organisations default value
 [iugin]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.0 ~ 5.1

* Change: Release
 [avoinea]
##### eeacms/plone-backend:[6.0.11-6](https://github.com/eea/plone-backend/releases/tag/6.0.11-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.7 ~ 3.8

* Change: Release
 [avoinea]
##### eeacms/plone-backend:[6.0.11-5](https://github.com/eea/plone-backend/releases/tag/6.0.11-5)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev2 ~ 1.2.1.dev3

###### Internal

- Release pas.plugins.authomatic 1.2.1.dev3 - [alin - [`59314c5`](https://github.com/eea/plone-backend/commit/59314c5807663970ba9c4b8a1042930cd1f54196)]
##### eeacms/plone-backend:[6.0.11-4](https://github.com/eea/plone-backend/releases/tag/6.0.11-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 4.1 ~ 5.0

* Breaking: Requires `plone.volto >= 4.1.0`
* Change: Add upgrade step to add block_types index to the Plone catalog
 [avoinea - refs #271233]
##### eeacms/plone-backend:[6.0.11-3](https://github.com/eea/plone-backend/releases/tag/6.0.11-3)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev1 ~ 1.2.1.dev2

###### Internal

- Release pas.plugins.authomatic==1.2.1.dev2 - [alin - [`25d3d04`](https://github.com/eea/plone-backend/commit/25d3d04621b34edf00c9157563c0b2f98ca4004b)]
##### eeacms/plone-backend:[6.0.11-2](https://github.com/eea/plone-backend/releases/tag/6.0.11-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 4.0 ~ 4.1

* Bug fix: Fix teaserGrid to gridBlock to transaction.commit every 100 items
 [avoinea - refs #265726]
##### eeacms/plone-backend:[6.0.11-1](https://github.com/eea/plone-backend/releases/tag/6.0.11-1)
###### Plone

###### Upgrade 6.0.10 ~ 6.0.11.1 


###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.5 ~ 4.0

* Feature: Migrate teaserGrid to gridBlock structure from Volto 17 core
 [avoinea - refs #265726]

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.12.0 ~ 8.13.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.1 ~ 8.13.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.35.2 ~ 0.36.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.42.0 ~ 1.45.0

###### [yafowil.bootstrap](https://pypi.org/project/yafowil.bootstrap/#changelog): 2.0.0a1 ~ 2.0.0a2

###### Internal

- Release Plone 6.0.11.1 - [alin - [`88ea69a`](https://github.com/eea/plone-backend/commit/88ea69ad37771b69b9cd4ea97eb2cce88972a153)]
##### eeacms/plone-backend:[6.0.10-9](https://github.com/eea/plone-backend/releases/tag/6.0.10-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.4 ~ 3.5

* Change: feat(serializer): added effective to the default_metadata_fields
 [ichim-david]
##### eeacms/plone-backend:[6.0.10-8](https://github.com/eea/plone-backend/releases/tag/6.0.10-8)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.0 ~ 8.1

* Change: Develop
 [alecghica]
##### eeacms/plone-backend:[6.0.10-7](https://github.com/eea/plone-backend/releases/tag/6.0.10-7)
###### Dependency updates

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.1 ~ 1.2
##### eeacms/plone-backend:[6.0.10-6](https://github.com/eea/plone-backend/releases/tag/6.0.10-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.6 ~ 3.7

* Change: updated Organizations taxonomy, added EMA.
 [alecghica refs #268171]
##### eeacms/plone-backend:[6.0.10-5](https://github.com/eea/plone-backend/releases/tag/6.0.10-5)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.5 ~ 3.6

* Change: Develop
 [alecghica]
##### eeacms/plone-backend:[6.0.10-4](https://github.com/eea/plone-backend/releases/tag/6.0.10-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.2 ~ 3.4

* Change: Develop typo
 [alecghica]

* Bug fix: fixed the ZMI styles
 [alecghica refs #267310]
##### eeacms/plone-backend:[6.0.10-3](https://github.com/eea/plone-backend/releases/tag/6.0.10-3)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.5 ~ 2.6

* Change: updated profile for the "Biogeographical Regions" taxonomy
 [alecghica refs #265225]
##### eeacms/plone-backend:[6.0.10-2](https://github.com/eea/plone-backend/releases/tag/6.0.10-2)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 7.0 ~ 8.0

* Refactor: Move Version overview related code to eea.api.controlpanel
 [avoinea - refs #264531]
##### eeacms/plone-backend:[6.0.10-1](https://github.com/eea/plone-backend/releases/tag/6.0.10-1)
###### Plone

###### Upgrade 6.0.9 ~ 6.0.10 

* Plone [6.0.10](https://plone.org/download/releases/6.0.10)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.10 ~ 1.12

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.5.0 ~ 2.6.1

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.0 ~ 8.12.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.35.1 ~ 0.35.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.40.1 ~ 1.42.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 5.0.0a1 ~ 5.0.0a2

###### Internal

- Release 6.0.10 - [alin - [`c410bf6`](https://github.com/eea/plone-backend/commit/c410bf63cbbda3b021dfa63ade3e5a1574852c80)]
##### eeacms/plone-backend:[6.0.9-4](https://github.com/eea/plone-backend/releases/tag/6.0.9-4)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.0 ~ 1.2.1.dev1

###### Internal

- feat: Patch release pas.plugins.authomatic 1.2.1.dev1 in order to fix search by fullname and email - [alin - [`2f6a6fa`](https://github.com/eea/plone-backend/commit/2f6a6fac9bcf06e3a7d9835e47dbf3d76241d34b)]
##### eeacms/plone-backend:[6.0.9-3](https://github.com/eea/plone-backend/releases/tag/6.0.9-3)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.4 ~ 3.5

* Feature: Expose rights field as metadata
 [dobri1408 - refs #159551]
##### eeacms/plone-backend:[6.0.9-2](https://github.com/eea/plone-backend/releases/tag/6.0.9-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.1 ~ 3.2

* Change: Release
 [nileshgulia1]
##### eeacms/plone-backend:[6.0.9-1](https://github.com/eea/plone-backend/releases/tag/6.0.9-1)
###### Plone

###### Upgrade 6.0.7 ~ 6.0.9 

* Plone [6.0.9](https://plone.org/download/releases/6.0.9)
* Plone [6.0.8](https://plone.org/download/releases/6.0.8)

###### Dependency updates

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.4.2 ~ 2.5.0

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.3 ~ 0.35.1

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.0.0 ~ 3.0.3

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.3 ~ 3.4.4

###### [python-memcached](https://pypi.org/project/python-memcached/#changelog): 1.59 ~ 1.62

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.32.0 ~ 1.40.1

###### [vine](https://pypi.org/project/vine/#changelog): 5.0.0 ~ 5.1.0

###### Downgrades 

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0 ~ 6.0.1

###### New packages

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.12.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.0

###### Removed packages

###### [Babel](https://pypi.org/project/Babel/#changelog): 2.12.1

###### [Mako](https://pypi.org/project/Mako/#changelog): 1.2.4

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.3

###### [PySocks](https://pypi.org/project/PySocks/#changelog): 1.7.1

###### [annotated-types](https://pypi.org/project/annotated-types/#changelog): 0.6.0

###### [backports.cached-property](https://pypi.org/project/backports.cached-property/#changelog): 1.0.2

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 41.0.3

###### [defusedxml](https://pypi.org/project/defusedxml/#changelog): 0.7.1

###### [exceptiongroup](https://pypi.org/project/exceptiongroup/#changelog): 1.1.2

###### [furl](https://pypi.org/project/furl/#changelog): 2.1.3

###### [grpcio](https://pypi.org/project/grpcio/#changelog): 1.54.2

###### [grpcio-tools](https://pypi.org/project/grpcio-tools/#changelog): 1.54.2

###### [h11](https://pypi.org/project/h11/#changelog): 0.14.0

###### [oic](https://pypi.org/project/oic/#changelog): 1.6.1

###### [orderedmultidict](https://pypi.org/project/orderedmultidict/#changelog): 1.0.1

###### [outcome](https://pypi.org/project/outcome/#changelog): 1.2.0

###### [overrides](https://pypi.org/project/overrides/#changelog): 7.3.1

###### [plone.app.robotframework](https://pypi.org/project/plone.app.robotframework/#changelog): 2.1.0

###### [plone.app.testing](https://pypi.org/project/plone.app.testing/#changelog): 7.0.1

###### [plone.testing](https://pypi.org/project/plone.testing/#changelog): 8.0.4

###### [protobuf](https://pypi.org/project/protobuf/#changelog): 4.23.1

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.19.0

###### [pydantic](https://pypi.org/project/pydantic/#changelog): 2.10.1

###### [pydantic-core](https://pypi.org/project/pydantic-core/#changelog): 2.10.1

###### [pydantic-settings](https://pypi.org/project/pydantic-settings/#changelog): 2.0.3

###### [pyjwkest](https://pypi.org/project/pyjwkest/#changelog): 1.4.2

###### [python-dotenv](https://pypi.org/project/python-dotenv/#changelog): 1.0.0

###### [robotframework](https://pypi.org/project/robotframework/#changelog): 1.0.0

###### [robotframework-assertion-engine](https://pypi.org/project/robotframework-assertion-engine/#changelog): 1.0.0

###### [robotframework-browser](https://pypi.org/project/robotframework-browser/#changelog): 16.2.0

###### [robotframework-pythonlibcore](https://pypi.org/project/robotframework-pythonlibcore/#changelog): 4.1.2

###### [robotframework-selenium2library](https://pypi.org/project/robotframework-selenium2library/#changelog): 3.0.0

###### [robotframework-seleniumlibrary](https://pypi.org/project/robotframework-seleniumlibrary/#changelog): 6.1.0

###### [robotframework-seleniumtestability](https://pypi.org/project/robotframework-seleniumtestability/#changelog): 2.1.0

###### [robotsuite](https://pypi.org/project/robotsuite/#changelog): 2.3.2

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.9.1

###### [sniffio](https://pypi.org/project/sniffio/#changelog): 1.3.0

###### [sortedcontainers](https://pypi.org/project/sortedcontainers/#changelog): 2.4.0

###### [trio](https://pypi.org/project/trio/#changelog): 0.10.3

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.10.3

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.7.1

###### [wrapt](https://pypi.org/project/wrapt/#changelog): 1.15.0

###### [wsproto](https://pypi.org/project/wsproto/#changelog): 1.2.0

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 6.1

###### Internal

- feat: Upgrade to Plone Backend 6.0.9 - [Alin Voinea - [`a7a6cbc`](https://github.com/eea/plone-backend/commit/a7a6cbca1e90eeaa3860e50969adb807471d2a80)]
- test: Upgrade to postgres 12 - [Alin Voinea - [`364302d`](https://github.com/eea/plone-backend/commit/364302d9542fe0eb23abb01e5330552a32272483)]
##### eeacms/plone-backend:[6.0.7-4](https://github.com/eea/plone-backend/releases/tag/6.0.7-4)
###### Dependency updates

###### New packages

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.1

###### Internal

- Added eea.api.glossary - [Claudia Ifrim - [`caa6d6e`](https://github.com/eea/plone-backend/commit/caa6d6e16ee4d2a6c687b1701b5a647d5caad7f9)]
##### eeacms/plone-backend:[6.0.7-3](https://github.com/eea/plone-backend/releases/tag/6.0.7-3)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.1.2 ~ 1.2.0

###### Internal

- Update pas.plugins.authomatic to version 1.2.0

refs #258877 - [Alexandru Ghica - [`8d345f1`](https://github.com/eea/plone-backend/commit/8d345f190267e4b74ff8d750c0e08115723d4981)]
##### eeacms/plone-backend:[6.0.7-2](https://github.com/eea/plone-backend/releases/tag/6.0.7-2)
###### Internal

- fix: Fix zope form mem limit also on dev environment - [Alin Voinea - [`580ba42`](https://github.com/eea/plone-backend/commit/580ba423f13365e76ef3907f216d124c2479d8b9)]
##### eeacms/plone-backend:[6.0.7-1](https://github.com/eea/plone-backend/releases/tag/6.0.7-1)
###### Plone

###### Upgrade 6.0.6 ~ 6.0.7 

* Plone [6.0.7](https://plone.org/download/releases/6.0.7)

###### Dependency updates

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.2 ~ 2.1.3

###### [annotated-types](https://pypi.org/project/annotated-types/#changelog): 0.5.0 ~ 0.6.0

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.10rc2 ~ 1.10

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 41.0.1 ~ 41.0.3

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 6.2 ~ 7.0

* Breaking: Remove pas.plugin.oidc dependency
 [avoinea - refs #258877]

###### [exceptiongroup](https://pypi.org/project/exceptiongroup/#changelog): 1.1.1 ~ 1.1.2

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 2.0.2 ~ 3.0.0

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3.dev2 ~ 1.8.3.dev3

###### [plone.app.robotframework](https://pypi.org/project/plone.app.robotframework/#changelog): 2.0.1 ~ 2.1.0

###### [plone.testing](https://pypi.org/project/plone.testing/#changelog): 8.0.3 ~ 8.0.4

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.18.0 ~ 3.19.0

###### [pydantic-core](https://pypi.org/project/pydantic-core/#changelog): 0.25.0 ~ 2.10.1

###### [pydantic-settings](https://pypi.org/project/pydantic-settings/#changelog): 1.99 ~ 2.0.3

###### [robotsuite](https://pypi.org/project/robotsuite/#changelog): 2.3.1 ~ 2.3.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.29.2 ~ 1.32.0

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.5.0 ~ 4.7.1

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a6.dev1 ~ 5.0.0a1

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 6.0 ~ 6.1

###### New packages

###### [backports.cached-property](https://pypi.org/project/backports.cached-property/#changelog): 1.0.2

###### [grpcio](https://pypi.org/project/grpcio/#changelog): 1.54.2

###### [grpcio-tools](https://pypi.org/project/grpcio-tools/#changelog): 1.54.2

###### [overrides](https://pypi.org/project/overrides/#changelog): 7.3.1

###### [protobuf](https://pypi.org/project/protobuf/#changelog): 4.23.1

###### [robotframework-assertion-engine](https://pypi.org/project/robotframework-assertion-engine/#changelog): 1.0.0

###### [robotframework-browser](https://pypi.org/project/robotframework-browser/#changelog): 16.2.0

###### [yafowil.bootstrap](https://pypi.org/project/yafowil.bootstrap/#changelog): 2.0.0a1

###### Removed packages

###### [async-generator](https://pypi.org/project/async-generator/#changelog): 1.10

###### [pas.plugins.oidc](https://pypi.org/project/pas.plugins.oidc/#changelog): 1.4

###### Internal

- Release collective.exportimport 1.10 - [Alin Voinea - [`11743ff`](https://github.com/eea/plone-backend/commit/11743ff0bc34a53f4b43617e64b67cbfcf88cac8)]
- Release plone/plone-backend 6.0.7 - [Alin Voinea - [`bc56ed7`](https://github.com/eea/plone-backend/commit/bc56ed75564a56dbde3b8da03e9863f658f858ea)]
- Release yafowil.plone 5.0.0a1 - [Alin Voinea - [`f7033ac`](https://github.com/eea/plone-backend/commit/f7033ac9af30ff9f033f5595d930c5cc8cb63715)]
- Release pas.plugins.ldap 1.8.3.dev3 - [Alin Voinea - [`b0149d2`](https://github.com/eea/plone-backend/commit/b0149d267e39041435d30dedfd1172d6df8e95a3)]
- fix: Increase default ZOPE form mem limit from 4MB to 250MB - [Alin Voinea - [`f694b9d`](https://github.com/eea/plone-backend/commit/f694b9db4cddf15da3a3e24585e2d47656ba36dd)]
- fix: Increase default ZOPE form mem limit from 4MB to 250MB - [Alin Voinea - [`203e449`](https://github.com/eea/plone-backend/commit/203e44923f5b13954aa86269e7dd37e46f8f3f32)]
##### eeacms/plone-backend:[6.0.6-6](https://github.com/eea/plone-backend/releases/tag/6.0.6-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.2 ~ 3.4

* Fix: Fix data_provenance indexer
 [avoinea - refs #258077]

* Change: Release
 [avoinea]
##### eeacms/plone-backend:[6.0.6-5](https://github.com/eea/plone-backend/releases/tag/6.0.6-5)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.0 ~ 3.1

* Change: Feature: Add content rule to unset publication date when private [dobri1408 - refs #147278]
 [avoinea]
##### eeacms/plone-backend:[6.0.6-4](https://github.com/eea/plone-backend/releases/tag/6.0.6-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.3 ~ 3.0

* Feature: Add image_scales to catalog and update list of scales to registry
 [nileshgulia1 - refs #254889]
##### eeacms/plone-backend:[6.0.6-3](https://github.com/eea/plone-backend/releases/tag/6.0.6-3)
###### Dependency updates

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3.dev0 ~ 1.8.3.dev2

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a6.dev0 ~ 4.0.0a6.dev1

###### Internal

- Update pas.plugins.ldap and yafowil.plone (wheel compatibility) - [Valentin Dumitru - [`23ca720`](https://github.com/eea/plone-backend/commit/23ca7208be04e1121e9459b172086ccc376b2093)]
- Update pas.plugins.ldap version - [Valentin Dumitru - [`24f14f7`](https://github.com/eea/plone-backend/commit/24f14f713e22eb47e94a7ef7e627a85d825ce8b0)]
##### eeacms/plone-backend:[6.0.6-2](https://github.com/eea/plone-backend/releases/tag/6.0.6-2)
###### Internal

- chore: Fix sources.ini pushurl - [valentinab25 - [`7a3a4e6`](https://github.com/eea/plone-backend/commit/7a3a4e60c0e4799d1678f417665db9d5aee963c8)]
##### eeacms/plone-backend:[6.0.6-1](https://github.com/eea/plone-backend/releases/tag/6.0.6-1)
###### Plone

###### Upgrade 6.0.5 ~ 6.0.6 

* Plone [6.0.6](https://plone.org/download/releases/6.0.6)

###### Dependency updates

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 40.0.2 ~ 41.0.1

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.3.0 ~ 2.4.2

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.2.0.post0 ~ 3.2.3

###### [oic](https://pypi.org/project/oic/#changelog): 1.6.0 ~ 1.6.1

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.2 ~ 1.8.3.dev0

###### [robotframework-seleniumlibrary](https://pypi.org/project/robotframework-seleniumlibrary/#changelog): 6.0.0 ~ 6.1.0

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.9.0 ~ 4.9.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.24.0 ~ 1.29.2

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.10.2 ~ 0.10.3

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a5 ~ 4.0.0a6.dev0

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 5.6 ~ 6.0

###### New packages

###### [Authomatic](https://pypi.org/project/Authomatic/#changelog): 1.2.1

###### [annotated-types](https://pypi.org/project/annotated-types/#changelog): 0.5.0

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.1.2

###### [plone.synchronize](https://pypi.org/project/plone.synchronize/#changelog): 1.0.4

###### [pydantic-core](https://pypi.org/project/pydantic-core/#changelog): 0.25.0

###### [pydantic-settings](https://pypi.org/project/pydantic-settings/#changelog): 1.99

###### [python-dotenv](https://pypi.org/project/python-dotenv/#changelog): 1.0.0

###### Internal

- pas.plugins.ldap 1.8.3-eea2, yafowil.plone 4.0.0a6-eea1 - [Valentin Dumitru - [`9313aff`](https://github.com/eea/plone-backend/commit/9313affeb166aed130a597fcc7613446fc46ba36)]
- Added pas.plugins.authomatic, refs #156821 - [Alexandru Ghica - [`7d98e8f`](https://github.com/eea/plone-backend/commit/7d98e8f7ff5c936f6cd2e007e156fc479b5c93bb)]
- Revert changes that made Jenkins crash, refs #256518 - [Alexandru Ghica - [`941aa8e`](https://github.com/eea/plone-backend/commit/941aa8ef298b45e2491ac143c654587758e7b4aa)]
- release of yafowil.plone-4.0.0a6.dev0 - [valentinab25 - [`b26c57c`](https://github.com/eea/plone-backend/commit/b26c57c87a11b1df3fa79634570a8d2e08988129)]
- release of pas.plugins.ldap-1.8.3.dev0 - [valentinab25 - [`a9d8333`](https://github.com/eea/plone-backend/commit/a9d83334558f8c21cda5a4172c9cf83e2929a721)]
- Upgrade to Plone 6.0.6, refs #256518 - [Alexandru Ghica - [`6db2f9a`](https://github.com/eea/plone-backend/commit/6db2f9af0e142397fd57496c44635e0ec1bc8d9b)]
- Update cryptography version

refs #256518 - [Alexandru Ghica - [`ccb658d`](https://github.com/eea/plone-backend/commit/ccb658d25a757b416e6eef7bd583fbbab3b3613b)]
- feat: Update pins to Plone 6.0.6 - [Alin Voinea - [`3b3ed87`](https://github.com/eea/plone-backend/commit/3b3ed879b0831ee4bad49ae95e83723a11902ed3)]
##### eeacms/plone-backend:[6.0.5-9](https://github.com/eea/plone-backend/releases/tag/6.0.5-9)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.10rc1 ~ 1.10rc2

###### Internal

- Release collective.exportimport==1.10.rc2 - [Alin Voinea - [`18301c5`](https://github.com/eea/plone-backend/commit/18301c553f9915e7d1920b21e513429540db519d)]
- Container access log: WARN - [Alin Voinea - [`4438caf`](https://github.com/eea/plone-backend/commit/4438caf0bf5d4de89b44b5875817fae5c57d4ee2)]
##### eeacms/plone-backend:[6.0.5-8](https://github.com/eea/plone-backend/releases/tag/6.0.5-8)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.9 ~ 1.10rc1

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.2 ~ 2.3

* Docs: Update sonarqube tags
 [valipod]

###### Internal

- Release collective.exportimport 1.10rc1 - [Alin Voinea - [`c439fad`](https://github.com/eea/plone-backend/commit/c439fade62d3f594e608bade0b0275936c3f02bf)]
- Document collective.exportimport custom version pin - [Alin Voinea - [`4551df0`](https://github.com/eea/plone-backend/commit/4551df012e92557100d70e86201ad930969c6014)]
##### eeacms/plone-backend:[6.0.5-7](https://github.com/eea/plone-backend/releases/tag/6.0.5-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.1 ~ 3.2

* Bug fix: Object is of wrong type
 [nileshgulia1 - refs #254921]
##### eeacms/plone-backend:[6.0.5-6](https://github.com/eea/plone-backend/releases/tag/6.0.5-6)
###### Dependency updates

###### [eea.graylogger](https://pypi.org/project/eea.graylogger/#changelog): 2.3 ~ 2.4
##### eeacms/plone-backend:[6.0.5-5](https://github.com/eea/plone-backend/releases/tag/6.0.5-5)
###### Internal

- Add cache ENV variables. - [Petchesi-Iulian - [`fa3dac8`](https://github.com/eea/plone-backend/commit/fa3dac81855acc486b473e6e12b406733ab1666b)]
- Change zodb cache size to 250k - [Petchesi-Iulian - [`fc2808f`](https://github.com/eea/plone-backend/commit/fc2808f9076c1027c1ecbdafed042ed6663b194c)]
##### eeacms/plone-backend:[6.0.5-4](https://github.com/eea/plone-backend/releases/tag/6.0.5-4)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 6.1 ~ 6.2

* Change: View comments permission only for authenticated
 [dobri1408 - refs #251360]

###### Internal

- Add container access/event log handlers. - [Petchesi-Iulian - [`4b7a55d`](https://github.com/eea/plone-backend/commit/4b7a55d465e319201b8cba5a9e5bc73a36ce602c)]
##### eeacms/plone-backend:[6.0.5-3](https://github.com/eea/plone-backend/releases/tag/6.0.5-3)
###### Dependency updates

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.0.1 ~ 3.1

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 6.0 ~ 6.1

* Bug fix: Hide Footer Login action if user is logged-in
 [avoinea - refs #253198]

###### Internal

- refactor: upgrade collective.taxonomy, remove eea.api.taxonomy - refs #145360 - [Nilesh - [`1cb0dca`](https://github.com/eea/plone-backend/commit/1cb0dcaa15630dba712ee93c6a414e9568d20347)]
- refactor: upgrade collective.taxonomy, remove eea.api.taxonomy - refs #145360 - [Nilesh - [`344e581`](https://github.com/eea/plone-backend/commit/344e581b4e7877b7257a0cd52af35e352c2378f5)]
##### eeacms/plone-backend:[6.0.5-2](https://github.com/eea/plone-backend/releases/tag/6.0.5-2)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 5.0 ~ 6.0
##### eeacms/plone-backend:[6.0.5-1](https://github.com/eea/plone-backend/releases/tag/6.0.5-1)
###### Plone

###### Upgrade 6.0.3 ~ 6.0.5 

* Plone [6.0.5](https://plone.org/download/releases/6.0.5)
* Plone [6.0.4](https://plone.org/download/releases/6.0.4)

###### Dependency updates

###### [Babel](https://pypi.org/project/Babel/#changelog): 2.11.0 ~ 2.12.1

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.8.3 ~ 4.9.0

###### [z3c.jbot](https://pypi.org/project/z3c.jbot/#changelog): 1.1.1 ~ 2.0

###### Internal

- Add eea.graylogger to backend. - [Petchesi-Iulian - [`fd47022`](https://github.com/eea/plone-backend/commit/fd470228aafe9489ace7dd84987c6c95d8d3336c)]
- Add eea.graylogger to requirements. - [Petchesi-Iulian - [`f02f65d`](https://github.com/eea/plone-backend/commit/f02f65d14def573d6adc33d953d869bc4cabee87)]
- Pin eea.graylogger version - [Petchesi-Iulian - [`84eec4a`](https://github.com/eea/plone-backend/commit/84eec4a7c9ea6f6fe1789c54cb4ddf93ba36afc5)]
- Use latest eea.graylogger version. - [Petchesi-Iulian - [`0f14c1c`](https://github.com/eea/plone-backend/commit/0f14c1c8cac15b4b9eb25a06b3813ee5b6fd0ce5)]
- Merge branch 'master' of https://github.com/eea/plone-backend into plone6_249331 - [Petchesi-Iulian - [`d10245a`](https://github.com/eea/plone-backend/commit/d10245ae67a64d1a437dcd0e64730a60a8434fb6)]
- Use latest grapy version. - [Petchesi-Iulian - [`15356ed`](https://github.com/eea/plone-backend/commit/15356edbefc3e4119ad46f0574a94dcaf4ee82d2)]
- Use latest grapy version. - [Petchesi-Iulian - [`21620c1`](https://github.com/eea/plone-backend/commit/21620c1d5efb780f9a528d0e6f4184ec594cf378)]
- Use latest grapy version. - [Petchesi-Iulian - [`662ec27`](https://github.com/eea/plone-backend/commit/662ec27ed60b986f6daf9474259537b281f13c9b)]
- Use grapy 3.2.0 - [Petchesi-Iulian - [`3dc4006`](https://github.com/eea/plone-backend/commit/3dc400613facb058e2296f6f5bc60278fd518489)]
- Add amqp to requirements. - [Petchesi-Iulian - [`03e9d6c`](https://github.com/eea/plone-backend/commit/03e9d6c056544938bef083c99d049bf30d0b8a69)]
- Merge branch 'master' into plone6_249331 - [Alin Voinea - [`bb0fa66`](https://github.com/eea/plone-backend/commit/bb0fa660eac0cffe84297cbd7fd737512b765111)]
- Merge branch 'master' into plone6_249331 - [Alin Voinea - [`c5281cd`](https://github.com/eea/plone-backend/commit/c5281cd6e7493464bc2d811c0cf98e798c39f014)]
- Merge branch 'master' into plone6_249331 - [alin - [`82a4acb`](https://github.com/eea/plone-backend/commit/82a4acb0ca824ebb81d62f5ea5bf4f8ebac52bfb)]
- Upgrade to Plone 6.0.5 - [alin - [`e958a77`](https://github.com/eea/plone-backend/commit/e958a77d5fb005f558abc61f9b546ef997152f29)]
- Merge branch 'plone6_249331' - [alin - [`dcbe7bb`](https://github.com/eea/plone-backend/commit/dcbe7bb12e3b3bb33c8b0acb30c100b8c917c720)]
##### eeacms/plone-backend:[6.0.4-1](https://github.com/eea/plone-backend/releases/tag/6.0.4-1)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.8 ~ 1.9

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 39.0.2 ~ 40.0.2

###### [eea.sentry](https://github.com/eea/eea.sentry/releases): 2.4 ~ 3.0

* Refactor: Drop eea.cache dependency in favor of plone.memoize
 [avoinea]

###### [oic](https://pypi.org/project/oic/#changelog): 1.5.0 ~ 1.6.0

###### [plone.app.testing](https://pypi.org/project/plone.app.testing/#changelog): 7.0.0 ~ 7.0.1

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.17 ~ 3.18.0

###### [robotframework-pythonlibcore](https://pypi.org/project/robotframework-pythonlibcore/#changelog): 4.0.0 ~ 4.1.2

###### [robotframework-seleniumtestability](https://pypi.org/project/robotframework-seleniumtestability/#changelog): 2.0.0 ~ 2.1.0

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.7.2 ~ 4.8.3

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.18.0 ~ 1.24.0

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.10.0 ~ 0.10.2

###### Internal

- refactor: Remove eea.cache dependency - refs #251471 - [Petchesi Iulian - [`920b16b`](https://github.com/eea/plone-backend/commit/920b16b796ef848b6fedcd08c941455719f72831)]
- Upgrade to Plone 6.0.4 - [Alin Voinea - [`c8e33be`](https://github.com/eea/plone-backend/commit/c8e33befa490b9da6ca6ff6b55aa1853fddca4e7)]
- add bise-backend branch plone-6 - [valentinab25 - [`424200c`](https://github.com/eea/plone-backend/commit/424200cdf44264acf22f76f7a8ed03b37ac3c77c)]
- Add ZEO missing dependency - [alin - [`e1fefba`](https://github.com/eea/plone-backend/commit/e1fefba8375f6408fcf082224ba5449b811bd1b8)]
- feat: Use eea.graylogger in backend - refs #249331 - [Petchesi Iulian - [`602c412`](https://github.com/eea/plone-backend/commit/602c41285d7f325a409c198c54c218dc034c3e1e)]
##### eeacms/plone-backend:[6.0.3-8](https://github.com/eea/plone-backend/releases/tag/6.0.3-8)
###### Internal

- add dependent dockerfiles - [valentinab25 - [`c1392ed`](https://github.com/eea/plone-backend/commit/c1392edcbf60e2b15b8d3cd0c32a38fc85afe520)]
##### eeacms/plone-backend:[6.0.3-7](https://github.com/eea/plone-backend/releases/tag/6.0.3-7)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.7 ~ 5.0

* Task: Remove eea.cache dependency from eea.kitkat
 [iulianpetchesi refs #251471]
##### eeacms/plone-backend:[6.0.3-6](https://github.com/eea/plone-backend/releases/tag/6.0.3-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.0 ~ 3.1

* Change: Develop refs #250426
 [alecghica]
##### eeacms/plone-backend:[6.0.3-5](https://github.com/eea/plone-backend/releases/tag/6.0.3-5)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.7 ~ 1.8

###### Internal

- Upgrade collective.exportimport

refs #251103 - [Alexandru Ghica - [`3d52cc8`](https://github.com/eea/plone-backend/commit/3d52cc8b87f2cfe587fe0d31c4b14976140a69d6)]
##### eeacms/plone-backend:[6.0.3-4](https://github.com/eea/plone-backend/releases/tag/6.0.3-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.1 ~ 2.2

* Bug fix: restore IVoltoSettings interface
 [alecghica refs #250564]
##### eeacms/plone-backend:[6.0.3-3](https://github.com/eea/plone-backend/releases/tag/6.0.3-3)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.0 ~ 2.1

* Bug fix: RestAPI fix DateTime timezone for ICoreMetadata fields serializer/deserializer
 [avoinea refs #250368]
##### eeacms/plone-backend:[6.0.3-2](https://github.com/eea/plone-backend/releases/tag/6.0.3-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 1.7 ~ 2.0

* Bug fix: RestAPI fix DateTime timezone for publication fields serializer/deserializer
 [avoinea refs #250368]
* Cleanup: Drop Python2/Plone4 support
 [avoinea refs #250368]
##### eeacms/plone-backend:[6.0.3-1](https://github.com/eea/plone-backend/releases/tag/6.0.3-1)
###### Plone

###### Upgrade 6.0.2 ~ 6.0.3 

* Plone [6.0.3](https://plone.org/download/releases/6.0.3)

###### Dependency updates

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.1 ~ 2.1.2

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 38.0.4 ~ 39.0.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.17.0 ~ 1.18.0

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.9.2 ~ 0.10.0

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.4.0 ~ 4.5.0

###### [wrapt](https://pypi.org/project/wrapt/#changelog): 1.14.1 ~ 1.15.0

###### Internal

- Release Plone 6.0.3 - [Alin Voinea - [`7ce519d`](https://github.com/eea/plone-backend/commit/7ce519dda6f4e144032fc336fa494e456955e582)]
##### eeacms/plone-backend:[6.0.2-2](https://github.com/eea/plone-backend/releases/tag/6.0.2-2)
###### Internal

- Add missing MEMCACHE_SERVER env - [Alin Voinea - [`960fde2`](https://github.com/eea/plone-backend/commit/960fde29fab7abef4d0f40ed8df5586ce2cfc4b2)]
##### eeacms/plone-backend:[6.0.2-1](https://github.com/eea/plone-backend/releases/tag/6.0.2-1)
###### Plone

###### Upgrade 6.0.1 ~ 6.0.2 

* Plone [6.0.2](https://plone.org/download/releases/6.0.2)

###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.5 ~ 3.0

* Change: Register indexes in portal_catalog and add indexer for temporal _coverage index
 [razvanMiu]

###### [plone.app.robotframework](https://pypi.org/project/plone.app.robotframework/#changelog): 2.0.0 ~ 2.0.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.15.0 ~ 1.17.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a5.dev0 ~ 4.0.0a5

###### Internal

- Release 6.0.2 (#1)

* Release plone/plone-backend 6.0.2

* Use pylibmc instead of python-memcached

* test(Jenkins): Build no-cache

* Add entrypoint and command - [Alin Voinea - [`ccac832`](https://github.com/eea/plone-backend/commit/ccac832f2eb89fb654a1d1104ae92bf003c35a6f)]
##### eeacms/plone-backend:[6.0.1-1](https://github.com/eea/plone-backend/releases/tag/6.0.1-1)
###### Plone

###### Upgrade 6.0.0 ~ 6.0.1 

* Plone [6.0.1](https://plone.org/download/releases/6.0.1)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.6 ~ 1.7

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.0.0 ~ 3.0.1

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 38.0.3 ~ 38.0.4

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.2.1 ~ 2.3.0

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.2 ~ 0.33.3

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 2.0.1 ~ 2.0.2

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.1.4 ~ 3.2.0.post0

###### [oic](https://pypi.org/project/oic/#changelog): 1.4.0 ~ 1.5.0

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.16.0 ~ 3.17

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.6.0 ~ 4.7.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.11.1 ~ 1.15.0

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 5.5.1 ~ 5.6

###### Internal

- Release Plone 6.0.1 - [Alin Voinea - [`314362b`](https://github.com/eea/plone-backend/commit/314362bf18dd02a95a496b9b198d30875bbabd35)]
##### eeacms/plone-backend:[6.0.0-39](https://github.com/eea/plone-backend/releases/tag/6.0.0-39)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.6 ~ 4.7

* Task: Add endpoint in order to get the captcha key from registry
 [iulianpetchesi refs #157143]
##### eeacms/plone-backend:[6.0.0-38](https://github.com/eea/plone-backend/releases/tag/6.0.0-38)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.4 ~ 4.6

* Change: Modify endpoint permission
 [iulianpetchesi refs #157143]

* Task: Return true/false for captcha post
 [iulianpetchesi refs #157143]
##### eeacms/plone-backend:[6.0.0-37](https://github.com/eea/plone-backend/releases/tag/6.0.0-37)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.3 ~ 4.4

* Task: Add missing IEeaKitkatLayer for captcha restapi
 [iulianpetchesi refs #157143]
##### eeacms/plone-backend:[6.0.0-36](https://github.com/eea/plone-backend/releases/tag/6.0.0-36)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.2 ~ 4.3

* Feature: Send captcha data as bytes, add @captchaverify endpoints
 [iulianpetchesi refs #157143]
##### eeacms/plone-backend:[6.0.0-35](https://github.com/eea/plone-backend/releases/tag/6.0.0-35)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.1 ~ 4.2

* Feature: Added friendlycaptcha settings + verify to be used with redmine
 helpdesk block
 [iulianpetchesi refs #157143]
##### eeacms/plone-backend:[6.0.0-34](https://github.com/eea/plone-backend/releases/tag/6.0.0-34)
###### Internal

- test(addons): Fix expected std out for addons test - [valentinab25 - [`8d9d6d3`](https://github.com/eea/plone-backend/commit/8d9d6d332299f58fd0aa50bf6fdb35c8d303eb82)]
##### eeacms/plone-backend:[6.0.0-33](https://github.com/eea/plone-backend/releases/tag/6.0.0-33)
###### Internal

- test(addons): Fix expected std out for addons test - [Alin Voinea - [`d15d782`](https://github.com/eea/plone-backend/commit/d15d782fd277239d4dbba8ace93d112f80b561b4)]
##### eeacms/plone-backend:[6.0.0-32](https://github.com/eea/plone-backend/releases/tag/6.0.0-32)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.4 ~ 2.5

* Change: Distinct title for taxonomies to differentiate in search criteria
 [avoinea]


## [6.0.15-11](https://github.com/eea/insitu-backend/releases/tag/6.0.15-11) - 2025-06-11T18:32:10Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-10 ~ 6.0.15-11 

##### eeacms/plone-backend:[6.0.15-11](https://github.com/eea/plone-backend/releases/tag/6.0.15-11)
###### Dependency updates

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.2 ~ 1.5


## [6.0.15-10](https://github.com/eea/insitu-backend/releases/tag/6.0.15-10) - 2025-06-03T14:28:57Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-9 ~ 6.0.15-10 

##### eeacms/plone-backend:[6.0.15-10](https://github.com/eea/plone-backend/releases/tag/6.0.15-10)
###### Dependency updates

###### Downgrades 

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.1dev2 ~ 1.0.0

###### New packages

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel): 1.1

###### Internal

- Release eea.api.controlpanel 1.1. Revert collective.regenv to 1.0.0 - [Alin Voinea - [`4c4ecdd`](https://github.com/eea/plone-backend/commit/4c4ecddf5d188f38267a97886d4b9004568bebf4)]


## [6.0.15-9](https://github.com/eea/insitu-backend/releases/tag/6.0.15-9) - 2025-05-27T09:28:34Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-8 ~ 6.0.15-9 

##### eeacms/plone-backend:[6.0.15-9](https://github.com/eea/plone-backend/releases/tag/6.0.15-9)
###### Internal

- chore: [JENKINS] remove debug - [valentinab25 - [`120747d`](https://github.com/eea/plone-backend/commit/120747d888aafb924da8483e0e7d86b97bdd3802)]


## [6.0.15-8](https://github.com/eea/insitu-backend/releases/tag/6.0.15-8) - 2025-05-21T13:56:02Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-7 ~ 6.0.15-8 

##### eeacms/plone-backend:[6.0.15-8](https://github.com/eea/plone-backend/releases/tag/6.0.15-8)
###### Dependency updates

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.0 ~ 1.0.1dev2

###### Internal

- Release collective.regenv 1.0.1dev2 - [Alin Voinea - [`32572dd`](https://github.com/eea/plone-backend/commit/32572dd4a4f259dcbefc0159f73ddc19232fd755)]


## [6.0.15-7](https://github.com/eea/insitu-backend/releases/tag/6.0.15-7) - 2025-05-07T18:20:40Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]


## [6.0.15-6](https://github.com/eea/insitu-backend/releases/tag/6.0.15-6) - 2025-04-30T23:51:58Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-6 ~ 6.0.15-7 

##### eeacms/plone-backend:[6.0.15-7](https://github.com/eea/plone-backend/releases/tag/6.0.15-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.1 ~ 5.3

* Bug fix: Fix creators_fullname and contributors_fullname metadata
 [avoinea - refs #284007]

* Feature: Expose creators_fullname and contributors_fullname as read-only metadata
 [tedw87 - refs #284007]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.1 ~ 7.2

* Feature: Add email field to Users vocabulary
 [tedw87 - refs #274362]


## [6.0.15-5](https://github.com/eea/insitu-backend/releases/tag/6.0.15-5) - 2025-04-28T16:17:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-4 ~ 6.0.15-6 

##### eeacms/plone-backend:[6.0.15-6](https://github.com/eea/plone-backend/releases/tag/6.0.15-6)
###### Internal

- Update release_arm64.yml - [Eduard Fironda - [`3d9a41f`](https://github.com/eea/plone-backend/commit/3d9a41fb0bcb6d10528b0b3f3a6d967544ab5214)]
##### eeacms/plone-backend:[6.0.15-5](https://github.com/eea/plone-backend/releases/tag/6.0.15-5)
###### Internal

- Release plone.restapi 9.13.5 - refs #287071 - [Alin Voinea - [`8f7b0c9`](https://github.com/eea/plone-backend/commit/8f7b0c9331c1a792cd248c8fd940b7f654909d44)]


## [6.0.15-4](https://github.com/eea/insitu-backend/releases/tag/6.0.15-4) - 2025-04-25T14:20:18Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-3 ~ 6.0.15-4 

##### eeacms/plone-backend:[6.0.15-4](https://github.com/eea/plone-backend/releases/tag/6.0.15-4)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.3 ~ 1.4


## [6.0.15-3](https://github.com/eea/insitu-backend/releases/tag/6.0.15-3) - 2025-04-13T23:53:15Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-2 ~ 6.0.15-3 

##### eeacms/plone-backend:[6.0.15-3](https://github.com/eea/plone-backend/releases/tag/6.0.15-3)
###### Dependency updates

###### New packages

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc3

###### Internal

- Release pas.plugins.authomatic 2.0.0rc3 - [alin - [`6c9e42b`](https://github.com/eea/plone-backend/commit/6c9e42b009bbf8cf008030023dbeee56ff9e1ebe)]


## [6.0.15-2](https://github.com/eea/insitu-backend/releases/tag/6.0.15-2) - 2025-04-11T17:03:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-1 ~ 6.0.15-2 

##### eeacms/plone-backend:[6.0.15-2](https://github.com/eea/plone-backend/releases/tag/6.0.15-2)
###### Dependency updates

###### Removed packages

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc2

###### Internal

- fix: TypeError: argument of type 'bool' is not iterable - refs #286733 - [Alin Voinea - [`0909018`](https://github.com/eea/plone-backend/commit/09090185584cff84b646564b5913d8608e0716f9)]


## [6.0.15-1](https://github.com/eea/insitu-backend/releases/tag/6.0.15-1) - 2025-04-09T16:16:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.14-1 ~ 6.0.15-1 

##### eeacms/plone-backend:[6.0.15-1](https://github.com/eea/plone-backend/releases/tag/6.0.15-1)
###### Plone

###### Upgrade 6.0.14 ~ 6.0.15 

* Plone [6.0.15](https://plone.org/download/releases/6.0.15)
* Plone [6.0.15rc2](https://plone.org/download/releases/6.0.15rc2)
* Plone [6.0.15rc1](https://plone.org/download/releases/6.0.15rc1)

###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.4.0 ~ 2.0.0rc2

###### Internal

- Release Plone 6.0.15 - [Alin Voinea - [`f94d45e`](https://github.com/eea/plone-backend/commit/f94d45e833b9c204eb8654429dc0177ef9029584)]


## [6.0.14-1](https://github.com/eea/insitu-backend/releases/tag/6.0.14-1) - 2025-04-09T13:49:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-20 ~ 6.0.14-1 

##### eeacms/plone-backend:[6.0.14-1](https://github.com/eea/plone-backend/releases/tag/6.0.14-1)
###### Plone

###### Upgrade 6.0.13 ~ 6.0.14 

* Plone [6.0.14](https://plone.org/download/releases/6.0.14)

###### Dependency updates

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0.1 ~ 6.0.2

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.15.0 ~ 8.17.1

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.15.1 ~ 8.17.2

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.37.0 ~ 0.39.1

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.1 ~ 0.4.2

###### Internal

- Build and Push ARM Docker Image with GitHub Actions - [Eddie - [`b702fe9`](https://github.com/eea/plone-backend/commit/b702fe94ebc1a8371fc7f5bd045346987eaba225)]
- fix indentation - [Eddie - [`7d0f8ba`](https://github.com/eea/plone-backend/commit/7d0f8ba34a85f5b66c460c8148ad7158d9296c83)]
- Release plone-backend 6.0.14 - [Alin Voinea - [`f4fcf2f`](https://github.com/eea/plone-backend/commit/f4fcf2fc6d6495508c6bc7a8c9d2d3c8295fff70)]


## [6.0.13-24](https://github.com/eea/insitu-backend/releases/tag/6.0.13-24) - 2025-04-01T23:47:52Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-19 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]


## [6.0.13-23](https://github.com/eea/insitu-backend/releases/tag/6.0.13-23) - 2025-03-13T01:01:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-16 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2
##### eeacms/plone-backend:[6.0.13-17](https://github.com/eea/plone-backend/releases/tag/6.0.13-17)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev3 ~ 1.4.0

###### New packages

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1

###### Internal

- feat: added pas.plugins.eea - refs #281898 - [Alexandru Ghica - [`25b08d2`](https://github.com/eea/plone-backend/commit/25b08d232d01243e1b8f20eb46e3dd427083cb8d)]


## [6.0.13-22](https://github.com/eea/insitu-backend/releases/tag/6.0.13-22) - 2025-03-07T00:15:51Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.4 ~ 11.5

* Change: Don't remove embed_content block data
  [razvanMiu]


## [6.0.13-21](https://github.com/eea/insitu-backend/releases/tag/6.0.13-21) - 2025-02-28T16:27:55Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-15 ~ 6.0.13-16 

##### eeacms/plone-backend:[6.0.13-16](https://github.com/eea/plone-backend/releases/tag/6.0.13-16)
###### Internal

- Install Products.CMFEditions==4.0.5 - refs #278645 - [Alin Voinea - [`f9be383`](https://github.com/eea/plone-backend/commit/f9be3838d591f0e180ea02dc4b29d6b500310003)]
- fix: Latest setuptool release 75.8.1 break Plone builds - refs #285008 - [alin - [`4dbf8e2`](https://github.com/eea/plone-backend/commit/4dbf8e2725360e6a370c1e13f16994c9206bc224)]
- setuptool workaround

refs #285008 - [Alexandru Ghica - [`51bb5d4`](https://github.com/eea/plone-backend/commit/51bb5d4936d9094d96fcb4ccca77608bdd7a9953)]
- revert - [Alexandru Ghica - [`dd9c0e4`](https://github.com/eea/plone-backend/commit/dd9c0e4740aa24f54fc7eae3377f145095adfd44)]


## [6.0.13-20](https://github.com/eea/insitu-backend/releases/tag/6.0.13-20) - 2025-02-18T01:01:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-14 ~ 6.0.13-15 

##### eeacms/plone-backend:[6.0.13-15](https://github.com/eea/plone-backend/releases/tag/6.0.13-15)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.4 ~ 7.0

* Feature: Improve plone.restapi controlpanel to check cp permissions
 [razvanMiu - ref #282173]
* Fix: Link getRemoteUrl for anonymous users when used as part of global navigation
 [ichim-david - refs #284346]
* Fix: navigation layer registration
 [tiberiuichim]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.3 ~ 11.4

* Change: Develop
  [tiberiuichim]


## [6.0.13-19](https://github.com/eea/insitu-backend/releases/tag/6.0.13-19) - 2025-02-04T16:39:29Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-12 ~ 6.0.13-14 

##### eeacms/plone-backend:[6.0.13-14](https://github.com/eea/plone-backend/releases/tag/6.0.13-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.3 ~ 6.4

* Fix: HTML, Slate serializer for resolveuid images
 [avoinea - refs #282435]
##### eeacms/plone-backend:[6.0.13-13](https://github.com/eea/plone-backend/releases/tag/6.0.13-13)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.2 ~ 6.3

* Fix: Context Navigation root_path extract from root_node
 [avoinea - refs #283961]
* Change: Fix Serializer HTML
 [dobri1408 - refs #282435]


## [6.0.13-18](https://github.com/eea/insitu-backend/releases/tag/6.0.13-18) - 2025-02-04T00:16:35Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.2 ~ 11.3

* Change: Disable transforms when serving html for flourish
  [tiberiuichim]


## [6.0.13-17](https://github.com/eea/insitu-backend/releases/tag/6.0.13-17) - 2025-01-30T19:24:34Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-11 ~ 6.0.13-12 

##### eeacms/plone-backend:[6.0.13-12](https://github.com/eea/plone-backend/releases/tag/6.0.13-12)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.1 ~ 6.2

* Fix: Add serializer for slate and html blocks refs
 [dobri1408 - refs #282435]
* Feature: add block transformer for contextNavigation
 [nileshgulia1 - refs #282065]
* Feature: add block transformer for versions
 [nileshgulia1 - refs #282065]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.1 ~ 11.2

* Change: Upgrade step to make provider url use resolve uid - refs #279158
  [avoinea]


## [6.0.13-16](https://github.com/eea/insitu-backend/releases/tag/6.0.13-16) - 2024-12-12T00:48:58Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-10 ~ 6.0.13-11 

##### eeacms/plone-backend:[6.0.13-11](https://github.com/eea/plone-backend/releases/tag/6.0.13-11)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.0 ~ 6.1

* Fix: large query on context navigation when on layout or add new item.
 We return no results when we have the `Additional files` variation set
 since it has potential to have a very large number of items.
 [ichim-david - refs #280463]
* Feature: Add `Language` querystring field in order to be able to filter by language in Search block
 [avoinea - refs #281503]


## [6.0.13-15](https://github.com/eea/insitu-backend/releases/tag/6.0.13-15) - 2024-12-07T00:17:34Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.0 ~ 11.1

* Change: Add serializer/deserializer for JSONField, ref #281589
  [razvanMiu]


## [6.0.13-14](https://github.com/eea/insitu-backend/releases/tag/6.0.13-14) - 2024-12-05T20:43:01Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-9 ~ 6.0.13-10 

##### eeacms/plone-backend:[6.0.13-10](https://github.com/eea/plone-backend/releases/tag/6.0.13-10)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.8 ~ 6.0

* Change: Fix plone.app.vocabularies.Users to work with Creators and Contributors Field
 [avoinea - refs #274362]
* Fix: Context Navigation title becoming undefined on Edit when deleting a manually added title
 [ichim-david - refs #280463]


## [6.0.13-11](https://github.com/eea/insitu-backend/releases/tag/6.0.13-11) - 2024-11-29T00:48:13Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-8 ~ 6.0.13-9 

##### eeacms/plone-backend:[6.0.13-9](https://github.com/eea/plone-backend/releases/tag/6.0.13-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.5 ~ 5.8

* Feature: added getObjSize info for File portal_type used to get file size information
 [ichim-david - refs #280463]
* Bug fix: fixed title of the initial navigation item when `side_title_nav` isn't set 
 [ichim-david - refs #280463]

* Change: Improve svg upgrade step to know which svgs are fixed and not revisit them
 [avoinea]

* Feature: customized actions endpoint to allow passing of props to the
 actions endpoint
 [ichim-david - refs #271001]
* Feature: customized breadcrumbs endpoint to add portal_type info to the
 items served by the breadcrumbs endpoint
 [ichim-david - refs #271001]


## [6.0.13-10](https://github.com/eea/insitu-backend/releases/tag/6.0.13-10) - 2024-11-14T00:46:26Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-7 ~ 6.0.13-8 

##### eeacms/plone-backend:[6.0.13-8](https://github.com/eea/plone-backend/releases/tag/6.0.13-8)
###### Dependency updates

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3.dev3 ~ 1.8.3

###### Internal

- Release pas.plugins.ldap 1.8.3 - [Alin Voinea - [`2abae20`](https://github.com/eea/plone-backend/commit/2abae20c9f7d6883f84d39e8bf87b01cf91d1401)]


## [6.0.13-9](https://github.com/eea/insitu-backend/releases/tag/6.0.13-9) - 2024-11-07T00:46:15Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-6 ~ 6.0.13-7 

##### eeacms/plone-backend:[6.0.13-7](https://github.com/eea/plone-backend/releases/tag/6.0.13-7)
###### Internal

- Release plone.restapi 9.8.4 - refs #278606 - [alin - [`7eb5569`](https://github.com/eea/plone-backend/commit/7eb55697078203fb71c544497095a371bc9b4591)]


## [6.0.13-8](https://github.com/eea/insitu-backend/releases/tag/6.0.13-8) - 2024-11-01T00:45:59Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-5 ~ 6.0.13-6 

##### eeacms/plone-backend:[6.0.13-6](https://github.com/eea/plone-backend/releases/tag/6.0.13-6)
###### Internal

- Release plone.restapi 9.8.2 - refs #278606 - [alin - [`52f62e1`](https://github.com/eea/plone-backend/commit/52f62e155b4c3f3c1870f3ecc46b13e7ecd35d1c)]


## [6.0.13-7](https://github.com/eea/insitu-backend/releases/tag/6.0.13-7) - 2024-10-31T00:14:55Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.6 ~ 11.0

* Change: Refactor Visualisation serializers
  [razvanMiu - refs #274326]


## [6.0.13-6](https://github.com/eea/insitu-backend/releases/tag/6.0.13-6) - 2024-10-21T23:17:04Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.5 ~ 10.6

* Change: Add embed_content block serializer
  [razvanMiu - refs #274326]


## [6.0.13-5](https://github.com/eea/insitu-backend/releases/tag/6.0.13-5) - 2024-10-18T23:50:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-4 ~ 6.0.13-5 

##### eeacms/plone-backend:[6.0.13-5](https://github.com/eea/plone-backend/releases/tag/6.0.13-5)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.4 ~ 5.5

* Change: Fix broken brain error at the upgrade svg step - refs #276995
 [avoinea]


## [6.0.13-4](https://github.com/eea/insitu-backend/releases/tag/6.0.13-4) - 2024-10-17T23:47:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-3 ~ 6.0.13-4 

##### eeacms/plone-backend:[6.0.13-4](https://github.com/eea/plone-backend/releases/tag/6.0.13-4)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.3 ~ 5.1

* Fix: disable other_organisations behavior on all content types
 [laszlocseh]


## [6.0.13-3](https://github.com/eea/insitu-backend/releases/tag/6.0.13-3) - 2024-10-15T23:47:52Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-2 ~ 6.0.13-3 

##### eeacms/plone-backend:[6.0.13-3](https://github.com/eea/plone-backend/releases/tag/6.0.13-3)
###### Dependency updates

###### New packages

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.0

###### Internal

- Add collective.regenv 1.0.0 - refs #270766 - [Alin Voinea - [`eb10bfa`](https://github.com/eea/plone-backend/commit/eb10bfa30e666f76386a4c6862aeef52b6835915)]


## [6.0.13-2](https://github.com/eea/insitu-backend/releases/tag/6.0.13-2) - 2024-10-09T23:47:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-1 ~ 6.0.13-2 

##### eeacms/plone-backend:[6.0.13-2](https://github.com/eea/plone-backend/releases/tag/6.0.13-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.3 ~ 5.4

* Fix: Create a content upgrade script to fix SVGs display 
 [@dobri1408 - refs #276995]


## [6.0.13-1](https://github.com/eea/insitu-backend/releases/tag/6.0.13-1) - 2024-10-08T23:47:55Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-15 ~ 6.0.13-1 

##### eeacms/plone-backend:[6.0.13-1](https://github.com/eea/plone-backend/releases/tag/6.0.13-1)
###### Plone

###### Upgrade 6.0.11.1 ~ 6.0.13 

* Plone [6.0.13](https://plone.org/download/releases/6.0.13)
* Plone [6.0.12](https://plone.org/download/releases/6.0.12)
* Plone [6.0.11](https://plone.org/download/releases/6.0.11)
* Plone [6.0.10](https://plone.org/download/releases/6.0.10)
* Plone [6.0.9](https://plone.org/download/releases/6.0.9)
* Plone [6.0.8](https://plone.org/download/releases/6.0.8)
* Plone [6.0.7](https://plone.org/download/releases/6.0.7)
* Plone [6.0.6](https://plone.org/download/releases/6.0.6)
* Plone [6.0.5](https://plone.org/download/releases/6.0.5)
* Plone [6.0.4](https://plone.org/download/releases/6.0.4)
* Plone [6.0.3](https://plone.org/download/releases/6.0.3)
* Plone [6.0.2](https://plone.org/download/releases/6.0.2)
* Plone [6.0.1](https://plone.org/download/releases/6.0.1)
* Plone [6.0.0](https://plone.org/download/releases/6.0.0)
* Plone [6.0.0rc2](https://plone.org/download/releases/6.0.0rc2)
* Plone [6.0.0rc1](https://plone.org/download/releases/6.0.0rc1)
* Plone [6.0.0b3](https://plone.org/download/releases/6.0.0b3)
* Plone [6.0.0b2](https://plone.org/download/releases/6.0.0b2)
* Plone [6.0.0b1](https://plone.org/download/releases/6.0.0b1)
* Plone [6.0.0a6](https://plone.org/download/releases/6.0.0a6)
* Plone [6.0.0a5](https://plone.org/download/releases/6.0.0a5)
* Plone [6.0.0a4](https://plone.org/download/releases/6.0.0a4)
* Plone [6.0.0a3](https://plone.org/download/releases/6.0.0a3)
* Plone [6.0.0a2](https://plone.org/download/releases/6.0.0a2)
* Plone [6.0.0a1](https://plone.org/download/releases/6.0.0a1)
* Plone [6.0.0a1.dev0](https://plone.org/download/releases/6.0.0a1.dev0)
* Plone [5.2.15](https://plone.org/download/releases/5.2.15)
* Plone [5.2.14](https://plone.org/download/releases/5.2.14)
* Plone [5.2.13](https://plone.org/download/releases/5.2.13)
* Plone [5.2.12](https://plone.org/download/releases/5.2.12)
* Plone [5.2.11](https://plone.org/download/releases/5.2.11)
* Plone [5.2.10](https://plone.org/download/releases/5.2.10)
* Plone [5.2.9](https://plone.org/download/releases/5.2.9)
* Plone [5.2.8](https://plone.org/download/releases/5.2.8)
* Plone [5.2.7](https://plone.org/download/releases/5.2.7)
* Plone [5.2.6](https://plone.org/download/releases/5.2.6)
* Plone [5.2.5](https://plone.org/download/releases/5.2.5)
* Plone [5.2.4](https://plone.org/download/releases/5.2.4)
* Plone [5.2.3](https://plone.org/download/releases/5.2.3)
* Plone [5.2.2](https://plone.org/download/releases/5.2.2)
* Plone [5.2.1](https://plone.org/download/releases/5.2.1)
* Plone [5.2.0](https://plone.org/download/releases/5.2.0)
* Plone [5.2rc5](https://plone.org/download/releases/5.2rc5)
* Plone [5.2rc4](https://plone.org/download/releases/5.2rc4)
* Plone [5.2rc3](https://plone.org/download/releases/5.2rc3)
* Plone [5.2rc2](https://plone.org/download/releases/5.2rc2)
* Plone [5.2rc1](https://plone.org/download/releases/5.2rc1)
* Plone [5.2b1](https://plone.org/download/releases/5.2b1)
* Plone [5.2a2](https://plone.org/download/releases/5.2a2)
* Plone [5.2a1](https://plone.org/download/releases/5.2a1)
* Plone [5.1.7](https://plone.org/download/releases/5.1.7)
* Plone [5.1.6](https://plone.org/download/releases/5.1.6)
* Plone [5.1.5](https://plone.org/download/releases/5.1.5)
* Plone [5.1.4](https://plone.org/download/releases/5.1.4)
* Plone [5.1.3](https://plone.org/download/releases/5.1.3)
* Plone [5.1.2](https://plone.org/download/releases/5.1.2)
* Plone [5.1.1](https://plone.org/download/releases/5.1.1)
* Plone [5.1.0](https://plone.org/download/releases/5.1.0)
* Plone [5.1rc2](https://plone.org/download/releases/5.1rc2)
* Plone [5.1rc1](https://plone.org/download/releases/5.1rc1)
* Plone [5.1b4](https://plone.org/download/releases/5.1b4)
* Plone [5.1b3](https://plone.org/download/releases/5.1b3)
* Plone [5.1b2](https://plone.org/download/releases/5.1b2)
* Plone [5.1b1](https://plone.org/download/releases/5.1b1)
* Plone [5.1a2](https://plone.org/download/releases/5.1a2)
* Plone [5.1a1](https://plone.org/download/releases/5.1a1)
* Plone [5.0.10](https://plone.org/download/releases/5.0.10)
* Plone [5.0.9](https://plone.org/download/releases/5.0.9)
* Plone [5.0.8](https://plone.org/download/releases/5.0.8)
* Plone [5.0.7](https://plone.org/download/releases/5.0.7)
* Plone [5.0.6](https://plone.org/download/releases/5.0.6)
* Plone [5.0.5](https://plone.org/download/releases/5.0.5)
* Plone [5.0.4](https://plone.org/download/releases/5.0.4)
* Plone [5.0.3](https://plone.org/download/releases/5.0.3)
* Plone [5.0.2](https://plone.org/download/releases/5.0.2)
* Plone [5.0.1](https://plone.org/download/releases/5.0.1)
* Plone [5.0](https://plone.org/download/releases/5.0)
* Plone [5.0rc3](https://plone.org/download/releases/5.0rc3)
* Plone [5.0rc2](https://plone.org/download/releases/5.0rc2)
* Plone [5.0rc1](https://plone.org/download/releases/5.0rc1)
* Plone [5.0b4](https://plone.org/download/releases/5.0b4)
* Plone [5.0b3](https://plone.org/download/releases/5.0b3)
* Plone [5.0b2](https://plone.org/download/releases/5.0b2)
* Plone [5.0b1](https://plone.org/download/releases/5.0b1)
* Plone [5.0a3](https://plone.org/download/releases/5.0a3)
* Plone [5.0a2](https://plone.org/download/releases/5.0a2)
* Plone [4.3.20](https://plone.org/download/releases/4.3.20)
* Plone [4.3.19](https://plone.org/download/releases/4.3.19)
* Plone [4.3.18](https://plone.org/download/releases/4.3.18)
* Plone [4.3.17](https://plone.org/download/releases/4.3.17)
* Plone [4.3.16](https://plone.org/download/releases/4.3.16)
* Plone [4.3.15](https://plone.org/download/releases/4.3.15)
* Plone [4.3.14](https://plone.org/download/releases/4.3.14)
* Plone [4.3.13](https://plone.org/download/releases/4.3.13)

###### Dependency updates

###### [Authomatic](https://pypi.org/project/Authomatic/#changelog): 1.2.1 ~ 1.3.0

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.6.1 ~ 2.7.0

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.13.0 ~ 8.15.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.13.1 ~ 8.15.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.36.1 ~ 0.37.0

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.0.3 ~ 3.1.1

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.2.3 ~ 3.3.0

###### New packages

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.4.1

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.1

###### Internal

- feat: Upgrade to Plone 6.0.13 - [alin - [`021a78d`](https://github.com/eea/plone-backend/commit/021a78defa9a1392224cc3d234e90c7be53dfc26)]


## [6.0.11-25](https://github.com/eea/insitu-backend/releases/tag/6.0.11-25) - 2024-10-08T16:16:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-14 ~ 6.0.11-15 

##### eeacms/plone-backend:[6.0.11-15](https://github.com/eea/plone-backend/releases/tag/6.0.11-15)
###### Internal

- Upgrade to plone.volto 4.4.3 in order to fix #278170 - [alin - [`4f8a79b`](https://github.com/eea/plone-backend/commit/4f8a79b93b75c63c4012270f9adecef22d68b784)]


## [6.0.11-24](https://github.com/eea/insitu-backend/releases/tag/6.0.11-24) - 2024-10-08T12:02:00Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-13 ~ 6.0.11-14 

##### eeacms/plone-backend:[6.0.11-14](https://github.com/eea/plone-backend/releases/tag/6.0.11-14)
###### Internal

- Pinned Products.CMFCore to version 3.6 - [Alexandru Ghica - [`cb431ab`](https://github.com/eea/plone-backend/commit/cb431ab9019670d34ea2e0706a26b69711f88168)]
- Update requirements.txt - [Alexandru Ghica - [`b0edbab`](https://github.com/eea/plone-backend/commit/b0edbab923ef2cb8723ee3d36f5adc2dfc1ae013)]
- Revert "Update requirements.txt"

This reverts commit b0edbab923ef2cb8723ee3d36f5adc2dfc1ae013. - [alin - [`3e65d11`](https://github.com/eea/plone-backend/commit/3e65d11e1359c135cb10d00228283c52054663b8)]
- Revert "Pinned Products.CMFCore to version 3.6"

This reverts commit cb431ab9019670d34ea2e0706a26b69711f88168. - [alin - [`3a39d74`](https://github.com/eea/plone-backend/commit/3a39d74dc642de814b48a98cdc122189e0a68c5d)]
- Upgrade to Products.CMFCore 3.6 to fix sharing issues - refs #277938 - [alin - [`0adc80c`](https://github.com/eea/plone-backend/commit/0adc80cdc206731ecb58f0be428446fdc08fd55c)]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.4 ~ 10.5

* Change: Disable Diazo Theming for flourish browser view 
  [@tiberiuichim]


## [6.0.11-23](https://github.com/eea/insitu-backend/releases/tag/6.0.11-23) - 2024-10-04T10:12:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-12 ~ 6.0.11-13 

##### eeacms/plone-backend:[6.0.11-13](https://github.com/eea/plone-backend/releases/tag/6.0.11-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.2 ~ 4.3

* Change: Fix other organisations metadata
 [avoinea]


## [6.0.11-22](https://github.com/eea/insitu-backend/releases/tag/6.0.11-22) - 2024-09-16T23:15:45Z

### Dependency updates

##### [eea.api.dataconnector](https://pypi.org/project/eea.api.dataconnector/#changelog): 10.3 ~ 10.4


## [6.0.11-21](https://github.com/eea/insitu-backend/releases/tag/6.0.11-21) - 2024-08-26T23:22:27Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 3.6 ~ 3.7

* Change: Refs #273185 - Optimize data providers table
  [GhitaB]


## [6.0.11-20](https://github.com/eea/insitu-backend/releases/tag/6.0.11-20) - 2024-08-24T23:16:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-11 ~ 6.0.11-12 

##### eeacms/plone-backend:[6.0.11-12](https://github.com/eea/plone-backend/releases/tag/6.0.11-12)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.2 ~ 5.3

* Change: Develop
 [tiberiuichim]


## [6.0.11-19](https://github.com/eea/insitu-backend/releases/tag/6.0.11-19) - 2024-08-19T23:50:14Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-10 ~ 6.0.11-11 

##### eeacms/plone-backend:[6.0.11-11](https://github.com/eea/plone-backend/releases/tag/6.0.11-11)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.1 ~ 5.2

* Feature: Check for permissions when serializing restricted blocks
 [razvanMiu - refs #273963]
* Feature: Customized context navigation endpoint to filter portal_type
 [ichim-david - refs #270999]
* Fix: Depth of context navigation endpoint by passing depth parameter
 [ichim-david - refs #270999]


## [6.0.11-18](https://github.com/eea/insitu-backend/releases/tag/6.0.11-18) - 2024-07-31T23:50:01Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-9 ~ 6.0.11-10 

##### eeacms/plone-backend:[6.0.11-10](https://github.com/eea/plone-backend/releases/tag/6.0.11-10)
###### Internal

- fix: Release plone.namedfile==6.3.1 - refs #272819 - [alin - [`716a725`](https://github.com/eea/plone-backend/commit/716a72537dcc66056379c723772e4e5b104ce138)]


## [6.0.11-17](https://github.com/eea/insitu-backend/releases/tag/6.0.11-17) - 2024-07-29T23:48:35Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-8 ~ 6.0.11-9 

##### eeacms/plone-backend:[6.0.11-9](https://github.com/eea/plone-backend/releases/tag/6.0.11-9)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.1 ~ 4.2

* Change: Cleanup code comments and pdb
 [iugin]


## [6.0.11-16](https://github.com/eea/insitu-backend/releases/tag/6.0.11-16) - 2024-07-25T23:49:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-7 ~ 6.0.11-8 

##### eeacms/plone-backend:[6.0.11-8](https://github.com/eea/plone-backend/releases/tag/6.0.11-8)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.0 ~ 4.1

* Change: Fix: Latest eea.coremetadata release has issues - refs #273093
 [avoinea]


## [6.0.11-14](https://github.com/eea/insitu-backend/releases/tag/6.0.11-14) - 2024-07-22T11:24:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-6 ~ 6.0.11-7 

##### eeacms/plone-backend:[6.0.11-7](https://github.com/eea/plone-backend/releases/tag/6.0.11-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.8 ~ 4.0

* Change: fix(upgrade-script): add try except for KeyError brain.getObjects()
 [ichim-david]
* Fix: Other organisations default value
 [iugin]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.0 ~ 5.1

* Change: Release
 [avoinea]


## [6.0.11-11](https://github.com/eea/insitu-backend/releases/tag/6.0.11-11) - 2024-06-19T23:48:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-5 ~ 6.0.11-6 

##### eeacms/plone-backend:[6.0.11-6](https://github.com/eea/plone-backend/releases/tag/6.0.11-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.7 ~ 3.8

* Change: Release
 [avoinea]


## [6.0.11-10](https://github.com/eea/insitu-backend/releases/tag/6.0.11-10) - 2024-06-17T23:48:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-4 ~ 6.0.11-5 

##### eeacms/plone-backend:[6.0.11-5](https://github.com/eea/plone-backend/releases/tag/6.0.11-5)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev2 ~ 1.2.1.dev3

###### Internal

- Release pas.plugins.authomatic 1.2.1.dev3 - [alin - [`59314c5`](https://github.com/eea/plone-backend/commit/59314c5807663970ba9c4b8a1042930cd1f54196)]


## [6.0.11-9](https://github.com/eea/insitu-backend/releases/tag/6.0.11-9) - 2024-06-12T23:16:48Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-3 ~ 6.0.11-4 

##### eeacms/plone-backend:[6.0.11-4](https://github.com/eea/plone-backend/releases/tag/6.0.11-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 4.1 ~ 5.0

* Breaking: Requires `plone.volto >= 4.1.0`
* Change: Add upgrade step to add block_types index to the Plone catalog
 [avoinea - refs #271233]


## [6.0.11-8](https://github.com/eea/insitu-backend/releases/tag/6.0.11-8) - 2024-06-04T23:19:58Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-2 ~ 6.0.11-3 

##### eeacms/plone-backend:[6.0.11-3](https://github.com/eea/plone-backend/releases/tag/6.0.11-3)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev1 ~ 1.2.1.dev2

###### Internal

- Release pas.plugins.authomatic==1.2.1.dev2 - [alin - [`25d3d04`](https://github.com/eea/plone-backend/commit/25d3d04621b34edf00c9157563c0b2f98ca4004b)]


## [6.0.11-3](https://github.com/eea/insitu-backend/releases/tag/6.0.11-3) - 2024-05-23T23:49:51Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-1 ~ 6.0.11-2 

##### eeacms/plone-backend:[6.0.11-2](https://github.com/eea/plone-backend/releases/tag/6.0.11-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 4.0 ~ 4.1

* Bug fix: Fix teaserGrid to gridBlock to transaction.commit every 100 items
 [avoinea - refs #265726]


## [6.0.11-1](https://github.com/eea/insitu-backend/releases/tag/6.0.11-1) - 2024-05-20T23:49:10Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-9 ~ 6.0.11-1 

##### eeacms/plone-backend:[6.0.11-1](https://github.com/eea/plone-backend/releases/tag/6.0.11-1)
###### Plone

###### Upgrade 6.0.10 ~ 6.0.11.1 


###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.5 ~ 4.0

* Feature: Migrate teaserGrid to gridBlock structure from Volto 17 core
 [avoinea - refs #265726]

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.12.0 ~ 8.13.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.1 ~ 8.13.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.35.2 ~ 0.36.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.42.0 ~ 1.45.0

###### [yafowil.bootstrap](https://pypi.org/project/yafowil.bootstrap/#changelog): 2.0.0a1 ~ 2.0.0a2

###### Internal

- Release Plone 6.0.11.1 - [alin - [`88ea69a`](https://github.com/eea/plone-backend/commit/88ea69ad37771b69b9cd4ea97eb2cce88972a153)]


## [6.0.10-35](https://github.com/eea/insitu-backend/releases/tag/6.0.10-35) - 2024-05-16T23:48:54Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-8 ~ 6.0.10-9 

##### eeacms/plone-backend:[6.0.10-9](https://github.com/eea/plone-backend/releases/tag/6.0.10-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.4 ~ 3.5

* Change: feat(serializer): added effective to the default_metadata_fields
 [ichim-david]

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 2.8 ~ 2.9

* Change: Add Use case content type. Update types.
  [GhitaB]


## [6.0.10-32](https://github.com/eea/insitu-backend/releases/tag/6.0.10-32) - 2024-05-09T23:46:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-7 ~ 6.0.10-8 

##### eeacms/plone-backend:[6.0.10-8](https://github.com/eea/plone-backend/releases/tag/6.0.10-8)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.0 ~ 8.1

* Change: Develop
 [alecghica]


## [6.0.10-30](https://github.com/eea/insitu-backend/releases/tag/6.0.10-30) - 2024-05-06T23:18:06Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-29](https://github.com/eea/insitu-backend/releases/tag/6.0.10-29) - 2024-05-05T23:18:39Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-28](https://github.com/eea/insitu-backend/releases/tag/6.0.10-28) - 2024-05-04T23:17:29Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-27](https://github.com/eea/insitu-backend/releases/tag/6.0.10-27) - 2024-05-03T23:18:06Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-26](https://github.com/eea/insitu-backend/releases/tag/6.0.10-26) - 2024-05-02T23:17:39Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-25](https://github.com/eea/insitu-backend/releases/tag/6.0.10-25) - 2024-05-01T23:17:55Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-24](https://github.com/eea/insitu-backend/releases/tag/6.0.10-24) - 2024-04-30T23:17:11Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-23](https://github.com/eea/insitu-backend/releases/tag/6.0.10-23) - 2024-04-29T23:16:59Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.4

* Change: Add more report categories
  [GhitaB]

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-21](https://github.com/eea/insitu-backend/releases/tag/6.0.10-21) - 2024-04-28T23:17:57Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.3

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-20](https://github.com/eea/insitu-backend/releases/tag/6.0.10-20) - 2024-04-27T23:17:21Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.3

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-19](https://github.com/eea/insitu-backend/releases/tag/6.0.10-19) - 2024-04-26T23:18:55Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.3

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-18](https://github.com/eea/insitu-backend/releases/tag/6.0.10-18) - 2024-04-25T23:17:47Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.3

* Change: CIS2 Data Providers behavior (WIP) [GhitaB]

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-16](https://github.com/eea/insitu-backend/releases/tag/6.0.10-16) - 2024-04-24T23:18:06Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.2

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-15](https://github.com/eea/insitu-backend/releases/tag/6.0.10-15) - 2024-04-23T23:16:13Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.2

* Change: Update creation date of reports
  [GhitaB]

* Change: Report layout. Components, Themes multi-select.
  [GhitaB]

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-11](https://github.com/eea/insitu-backend/releases/tag/6.0.10-11) - 2024-04-22T23:15:44Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 2.0

* Change: Migrate date for reports from old website related files.
  [GhitaB]

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-9](https://github.com/eea/insitu-backend/releases/tag/6.0.10-9) - 2024-04-21T23:17:33Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 1.9

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-8](https://github.com/eea/insitu-backend/releases/tag/6.0.10-8) - 2024-04-20T23:17:57Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 1.9

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-7](https://github.com/eea/insitu-backend/releases/tag/6.0.10-7) - 2024-04-19T23:16:46Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 1.9

* Change: Develop
  [GhitaB]

* Change: Add Copernicus  Themes and Components behaviors
  [GhitaB]

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-4](https://github.com/eea/insitu-backend/releases/tag/6.0.10-4) - 2024-04-18T23:16:05Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 1.7

* Change: TEST Update README.rst
  [GhitaB]

* Change: Add catalog indexes for insitu.report
  [GhitaB]

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-2](https://github.com/eea/insitu-backend/releases/tag/6.0.10-2) - 2024-04-17T23:16:50Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 1.5

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [6.0.10-1](https://github.com/eea/insitu-backend/releases/tag/6.0.10-1) - 2024-04-17T13:13:04Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.4 ~ 1.5

* Change: Report content type and initial import from csv content.
  [GhitaB]

### Internal

- style: fix release script versioning - [valentinab25 -  [`f96002b`](https://github.com/eea/insitu-backend/commit/f96002b4921f3bcddb0bdbcded511049f236e168)]

## [backend-14](https://github.com/eea/insitu-backend/releases/tag/backend-14) - 2024-04-16T23:44:58Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-6 ~ 6.0.10-7 

##### eeacms/plone-backend:[6.0.10-7](https://github.com/eea/plone-backend/releases/tag/6.0.10-7)
###### Dependency updates

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.1 ~ 1.2


## [backend-13](https://github.com/eea/insitu-backend/releases/tag/backend-13) - 2024-04-10T23:21:32Z

### Dependency updates

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy/releases): 1.3 ~ 1.4

* Change: dummy release
  [alecghica]


## [backend-12](https://github.com/eea/insitu-backend/releases/tag/backend-12) - 2024-04-09T23:48:17Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-5 ~ 6.0.10-6 

##### eeacms/plone-backend:[6.0.10-6](https://github.com/eea/plone-backend/releases/tag/6.0.10-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.6 ~ 3.7

* Change: updated Organizations taxonomy, added EMA.
 [alecghica refs #268171]


## [backend-11](https://github.com/eea/insitu-backend/releases/tag/backend-11) - 2024-04-03T23:46:24Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-4 ~ 6.0.10-5 

##### eeacms/plone-backend:[6.0.10-5](https://github.com/eea/plone-backend/releases/tag/6.0.10-5)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.5 ~ 3.6

* Change: Develop
 [alecghica]

### Dependency updates

#### New packages

##### [eea.insitu.policy](https://github.com/eea/eea.insitu.policy): 1.3

### Internal

- added eea.insitu.policy addon - [Alexandru Ghica -  [`9f2d8d0`](https://github.com/eea/insitu-backend/commit/9f2d8d0b2f14fc3d32c8fdeb256918f6ac5be228)]

## [backend-10](https://github.com/eea/insitu-backend/releases/tag/backend-10) - 2024-03-29T00:19:00Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-3 ~ 6.0.10-4 

##### eeacms/plone-backend:[6.0.10-4](https://github.com/eea/plone-backend/releases/tag/6.0.10-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.2 ~ 3.4

* Change: Develop typo
 [alecghica]

* Bug fix: fixed the ZMI styles
 [alecghica refs #267310]


## [backend-9](https://github.com/eea/insitu-backend/releases/tag/backend-9) - 2024-03-28T00:17:00Z

### Internal

- Remove duplicate collective.exportimport - [Ghiță Bizău -  [`840a6f1`](https://github.com/eea/insitu-backend/commit/840a6f10aa715e2e629347d2ec35ac46bd42fe00)]

## [backend-8](https://github.com/eea/insitu-backend/releases/tag/backend-8) - 2024-03-26T00:46:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-2 ~ 6.0.10-3 

##### eeacms/plone-backend:[6.0.10-3](https://github.com/eea/plone-backend/releases/tag/6.0.10-3)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.5 ~ 2.6

* Change: updated profile for the "Biogeographical Regions" taxonomy
 [alecghica refs #265225]


## [backend-7](https://github.com/eea/insitu-backend/releases/tag/backend-7) - 2024-03-20T00:15:35Z

### Internal

- Update requirements.txt - [Ghiță Bizău -  [`19d5d45`](https://github.com/eea/insitu-backend/commit/19d5d458d88ca359f8900d3b85c0bf8a45274f5c)]

## [backend-6](https://github.com/eea/insitu-backend/releases/tag/backend-6) - 2024-03-18T14:34:10Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-1 ~ 6.0.10-2 

##### eeacms/plone-backend:[6.0.10-2](https://github.com/eea/plone-backend/releases/tag/6.0.10-2)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 7.0 ~ 8.0

* Refactor: Move Version overview related code to eea.api.controlpanel
 [avoinea - refs #264531]


## [backend-5](https://github.com/eea/insitu-backend/releases/tag/backend-5) - 2024-03-15T17:58:55Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.9-4 ~ 6.0.10-1 

##### eeacms/plone-backend:[6.0.10-1](https://github.com/eea/plone-backend/releases/tag/6.0.10-1)
###### Plone

###### Upgrade 6.0.9 ~ 6.0.10 

* Plone [6.0.10](https://plone.org/download/releases/6.0.10)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.10 ~ 1.12

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.5.0 ~ 2.6.1

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.0 ~ 8.12.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.35.1 ~ 0.35.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.40.1 ~ 1.42.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 5.0.0a1 ~ 5.0.0a2

###### Internal

- Release 6.0.10 - [alin - [`c410bf6`](https://github.com/eea/plone-backend/commit/c410bf63cbbda3b021dfa63ade3e5a1574852c80)]


## [backend-4](https://github.com/eea/insitu-backend/releases/tag/backend-4) - 2024-03-15T00:19:46Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.9-3 ~ 6.0.9-4 

##### eeacms/plone-backend:[6.0.9-4](https://github.com/eea/plone-backend/releases/tag/6.0.9-4)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.0 ~ 1.2.1.dev1

###### Internal

- feat: Patch release pas.plugins.authomatic 1.2.1.dev1 in order to fix search by fullname and email - [alin - [`2f6a6fa`](https://github.com/eea/plone-backend/commit/2f6a6fac9bcf06e3a7d9835e47dbf3d76241d34b)]


## [backend-3](https://github.com/eea/insitu-backend/releases/tag/backend-3) - 2024-03-06T00:44:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.9-2 ~ 6.0.9-3 

##### eeacms/plone-backend:[6.0.9-3](https://github.com/eea/plone-backend/releases/tag/6.0.9-3)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.4 ~ 3.5

* Feature: Expose rights field as metadata
 [dobri1408 - refs #159551]


## [backend-2](https://github.com/eea/insitu-backend/releases/tag/backend-2) - 2024-02-29T00:45:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.9-1 ~ 6.0.9-2 

##### eeacms/plone-backend:[6.0.9-2](https://github.com/eea/plone-backend/releases/tag/6.0.9-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.1 ~ 3.2

* Change: Release
 [nileshgulia1]


## [backend-1](https://github.com/eea/insitu-backend/releases/tag/backend-1) - 2024-02-07T10:05:39Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.7-4 ~ 6.0.9-1 

##### eeacms/plone-backend:[6.0.9-1](https://github.com/eea/plone-backend/releases/tag/6.0.9-1)
###### Plone

###### Upgrade 6.0.7 ~ 6.0.9 

* Plone [6.0.9](https://plone.org/download/releases/6.0.9)
* Plone [6.0.8](https://plone.org/download/releases/6.0.8)

###### Dependency updates

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.4.2 ~ 2.5.0

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.3 ~ 0.35.1

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.0.0 ~ 3.0.3

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.3 ~ 3.4.4

###### [python-memcached](https://pypi.org/project/python-memcached/#changelog): 1.59 ~ 1.62

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.32.0 ~ 1.40.1

###### [vine](https://pypi.org/project/vine/#changelog): 5.0.0 ~ 5.1.0

###### Downgrades 

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0 ~ 6.0.1

###### New packages

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.12.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.0

###### Removed packages

###### [Babel](https://pypi.org/project/Babel/#changelog): 2.12.1

###### [Mako](https://pypi.org/project/Mako/#changelog): 1.2.4

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.3

###### [PySocks](https://pypi.org/project/PySocks/#changelog): 1.7.1

###### [annotated-types](https://pypi.org/project/annotated-types/#changelog): 0.6.0

###### [backports.cached-property](https://pypi.org/project/backports.cached-property/#changelog): 1.0.2

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 41.0.3

###### [defusedxml](https://pypi.org/project/defusedxml/#changelog): 0.7.1

###### [exceptiongroup](https://pypi.org/project/exceptiongroup/#changelog): 1.1.2

###### [furl](https://pypi.org/project/furl/#changelog): 2.1.3

###### [grpcio](https://pypi.org/project/grpcio/#changelog): 1.54.2

###### [grpcio-tools](https://pypi.org/project/grpcio-tools/#changelog): 1.54.2

###### [h11](https://pypi.org/project/h11/#changelog): 0.14.0

###### [oic](https://pypi.org/project/oic/#changelog): 1.6.1

###### [orderedmultidict](https://pypi.org/project/orderedmultidict/#changelog): 1.0.1

###### [outcome](https://pypi.org/project/outcome/#changelog): 1.2.0

###### [overrides](https://pypi.org/project/overrides/#changelog): 7.3.1

###### [plone.app.robotframework](https://pypi.org/project/plone.app.robotframework/#changelog): 2.1.0

###### [plone.app.testing](https://pypi.org/project/plone.app.testing/#changelog): 7.0.1

###### [plone.testing](https://pypi.org/project/plone.testing/#changelog): 8.0.4

###### [protobuf](https://pypi.org/project/protobuf/#changelog): 4.23.1

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.19.0

###### [pydantic](https://pypi.org/project/pydantic/#changelog): 2.10.1

###### [pydantic-core](https://pypi.org/project/pydantic-core/#changelog): 2.10.1

###### [pydantic-settings](https://pypi.org/project/pydantic-settings/#changelog): 2.0.3

###### [pyjwkest](https://pypi.org/project/pyjwkest/#changelog): 1.4.2

###### [python-dotenv](https://pypi.org/project/python-dotenv/#changelog): 1.0.0

###### [robotframework](https://pypi.org/project/robotframework/#changelog): 1.0.0

###### [robotframework-assertion-engine](https://pypi.org/project/robotframework-assertion-engine/#changelog): 1.0.0

###### [robotframework-browser](https://pypi.org/project/robotframework-browser/#changelog): 16.2.0

###### [robotframework-pythonlibcore](https://pypi.org/project/robotframework-pythonlibcore/#changelog): 4.1.2

###### [robotframework-selenium2library](https://pypi.org/project/robotframework-selenium2library/#changelog): 3.0.0

###### [robotframework-seleniumlibrary](https://pypi.org/project/robotframework-seleniumlibrary/#changelog): 6.1.0

###### [robotframework-seleniumtestability](https://pypi.org/project/robotframework-seleniumtestability/#changelog): 2.1.0

###### [robotsuite](https://pypi.org/project/robotsuite/#changelog): 2.3.2

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.9.1

###### [sniffio](https://pypi.org/project/sniffio/#changelog): 1.3.0

###### [sortedcontainers](https://pypi.org/project/sortedcontainers/#changelog): 2.4.0

###### [trio](https://pypi.org/project/trio/#changelog): 0.10.3

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.10.3

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.7.1

###### [wrapt](https://pypi.org/project/wrapt/#changelog): 1.15.0

###### [wsproto](https://pypi.org/project/wsproto/#changelog): 1.2.0

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 6.1

###### Internal

- feat: Upgrade to Plone Backend 6.0.9 - [Alin Voinea - [`a7a6cbc`](https://github.com/eea/plone-backend/commit/a7a6cbca1e90eeaa3860e50969adb807471d2a80)]
- test: Upgrade to postgres 12 - [Alin Voinea - [`364302d`](https://github.com/eea/plone-backend/commit/364302d9542fe0eb23abb01e5330552a32272483)]

### Internal

- chore: Fix file permissions - [valentinab25 -  [`630c138`](https://github.com/eea/insitu-backend/commit/630c13827233263704dc1fd4f20439ae16dee2b0)]
- chore: Fix file permissions - [valentinab25 -  [`c3666ef`](https://github.com/eea/insitu-backend/commit/c3666efa0e369a9db62a704f2750bbbf993130cf)]
- prepare changelog file - [valentinab25 -  [`30b47bd`](https://github.com/eea/insitu-backend/commit/30b47bd34520596e0f1dcbf8a4a68104e28b1ae1)]


