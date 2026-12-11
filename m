Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019161;
	b=JFCKQHhvR3iWBbzaXdKzCCfBZ+c+w67DKn6/bA6fABCi/JyfyGgPu54vPHbTdeO6NWep
	 h684UrBdvn1GIdKx61JuvKR/SA+ssKxrOEtQbTXkdrT3eCXgkQSivFRNNfUfYml2QfW14
	 kgrUc90yYreut3IPAZ7yxnop99v3pL4/BFdXDEOJpx6CKR13xHDyYa63rW0xs9TP0T7+O
	 29TVmkgl2e5udWBBlUF3elYmDAMZZSxkADvVFn/FKwJ5j2yrTtTtJwEaJND3Qu8ger32w
	 D0bTiUK28vwdMgDpj6tdO8ipudfZNh0YIMY4InTHtcPhIfE+orJIToZpZWnXIIRF65Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Ufh69eBCMfNGgVa6VFPHPKCZPl+w6Nektyjvllu5EM=;
	b=EyaWE8QoCOd3CE1pL6ZP+GFSFer3YGJbpCvT2z+GM0Z2bQWBhBWC1CKCMi3stQ1ca2QB
	 V1FDXQLhHfE+FUJUfAxGDhmN7A3XrMvSTlqDijh0T27Gj1js6VhN1/Z7JbI6M7ln81qtL
	 b/5ojc5ztI7XN2ynZp/mhiuvgo647/EpLax5AmcBJ7UfepyQPvoUp6HEaBvpfR2OEfBbh
	 aiWZ00AeO5Snz/a/EaQwvHe2xLid/LNfoe8fM2kXWSnDjitjsRPKf4mM54r7Ej9So1aNN
	 I1HCeQlh+kNZdAtCkPgBy3MuzDPyXIx/CJp6CNsg3LJ+GD8mnHLswc35YorCO+YEFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlUV0kkg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20F5606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 19:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlUV0kkg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9BE1F01562;
	Fri, 11 Dec 2026 19:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019160;
	bh=8Ufh69eBCMfNGgVa6VFPHPKCZPl+w6Nektyjvllu5EM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JlUV0kkgoy1fhUo8Ba+u3YanoSVMG0o7T45JXZY3BiQwZVcMiHKkiLIlaGt9oKmG0
	 vCbkeqleOqdusePx5PkAnVDMVVQ0/czVSkCtaD4uqCyUQEJHa3b/71m5XHIMq6cRq1
	 Y8ZNS8FIhL3Wvq2BRlikhnbxGOtgJ+94rntEAFYibgPdN1RdfQ5KBEqIq47X11TaSL
	 AcLls9hfIWVhNcuQX6Qd3NgYT1zbT/s8xIKmP0Kx8bIdBPnuz5fKByVYwpQwkCJWfM
	 RyyBtRPFZdJq+RrbPcuoBQijMrX66/bPsRAJ1tqhq4cn/W5rIojnr0W4DUZ6EsHy5W
	 n1tUY8bCkA/kA==
Message-ID: <sashiko-outbox-264484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V6 RESEND 7/7] selftests: drv-net: Add PSP
 HW-GRO conformance tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210195717.2766996-8-tariqt@nvidia.com>
References: <20261210195717.2766996-1-tariqt@nvidia.com>
 <20261210195717.2766996-8-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:59:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests: drv-net: psp.py fails to disable remote LRO before
  psp_responder
- [Medium] selftests: drv-net: psp_gro.py lacks HW PSP decap capability
  check
- [Low] selftests: drv-net: _setup() and _run() configure PSP/LRO before
  skipping
- [Low] selftests: drv-net: psp_gro.py 236 HW-GRO cases risk 900s
  timeout
--

commit ec4c81b0c470a89b86ece59e414e85f175ea85a9
Author: Cosmin Ratiu <cratiu@nvidia.com>

selftests: drv-net: Add PSP HW-GRO conformance tests

This commit adds PSP HW-GRO conformance tests in psp_gro.py reusing the gro
helper binary, and updates init_psp_dev() in psp_lib.py to disable LRO
before enabling PSP.

> diff --git a/tools/testing/selftests/drivers/net/psp_gro.py b/tools/testi=
ng/selftests/drivers/net/psp_gro.py
> new file mode 100755
> index 0000000000000..8d0e2b4b4889a
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/psp_gro.py

[ ... ]

> +def _psp_variants():
> +    """PSP versions x GRO conformance cases which apply to PSP."""
> +    for ver in range(4):
> +        for proto, test_name in gro_variants():
> +            if proto not in ("ipv4", "ipv6"):
> +                continue
> +            # IPv6 ext headers aren't supported by gro in PSP mode, and =
PSP
> +            # doesn't really use them anyway.
> +            if test_name in ("ip_v6ext_same", "ip_v6ext_diff"):
> +                continue
> +            yield KsftNamedVariant(f"v{ver}_{proto}_{test_name}",
> +                                   ver, proto, test_name)

[Severity: Low]
Can running 236 PSP HW-GRO cases in a single test program exceed the
900-second timeout in tools/testing/selftests/drivers/net/settings?

Commit f225a7317c18 ("selftests: drv-net: split gro.py into one test per
coalescing mode") already had to split 318 plain GRO cases (12m30s on mlx5
with a debug kernel) into ~102-case programs.

Here, _psp_variants() generates 228 cases across 4 PSP versions plus 8
PSP-specific cases.  Because ksft_run() flushes defer() after every case,
each executed case toggles rx-gro-hw (two NIC channel resets on mlx5),
creates and destroys PSP hardware steering tables, and allocates an RX SPI.

On a 4-version PSP NIC or a debug kernel, especially with retries, this
risks timing out.  Splitting the test or avoiding per-case HW-GRO and PSP
teardown would keep the runtime comfortably below the limit.

[ ... ]

> +def _setup(cfg, version):
> +    """Enables PSP on the device under test."""
> +    cfg.require_nsim(nsim_test=3DFalse)
> +    init_psp_dev(cfg)
> +    require_version(cfg, version)

[Severity: Medium]
Should _setup() skip devices that lack HW PSP decapsulation instead of
letting coalescing cases fail?

Devices can advertise both PSP and rx-gro-hw while still decapsulating PSP
in software, such as mlx5 when firmware lacks reformat_del_psp_transport.
_setup() only checks for a non-netdevsim PSP device and version support,
and gro_lib._setup() only checks rx-gro-hw.

On such NICs, psp_gro.py proceeds, receives uncoalesced frames on the
AF_PACKET tap, and fails every coalescing test case after 6 retries instead
of skipping as kselftest policy requires.

[ ... ]

> +def _run(cfg, test_name, protocol, versions):
> +    """Sets up, associates and runs one gro test case under PSP + HW GRO=
."""
> +    _setup(cfg, max(versions))
> +
> +    run_test(cfg, "hw", protocol, test_name,
> +             common_args=3D_psp_args(cfg, versions))

[Severity: Low]
Is it necessary to toggle LRO, enable PSP, and allocate SPIs before
checking whether the PSP version and IP version are supported?

_setup() calls init_psp_dev() before require_version(), and _run() calls
both _setup() and _psp_args() before run_test() checks
cfg.require_ipver().

When PSP starts disabled, every skipped case still runs ethtool -k,
toggles LRO, and creates and destroys PSP hardware steering tables (114
skipped v2/v3 cases on 2-version mlx5), even though psp_nl_rx_assoc_doit()
checks psd->caps->versions without PSP enabled.

On single-stack testbeds, _psp_args() also creates loopback TCP sockets
and allocates hardware RX SPIs before cfg.require_ipver() skips.  Checking
IP version and device PSP version capability first would avoid this
per-skip reconfiguration churn.

> diff --git a/tools/testing/selftests/drivers/net/psp_lib.py b/tools/testi=
ng/selftests/drivers/net/psp_lib.py
> index 9e31047963e41..6790527a4d026 100644
> --- a/tools/testing/selftests/drivers/net/psp_lib.py
> +++ b/tools/testing/selftests/drivers/net/psp_lib.py

[ ... ]

> @@ -65,6 +65,11 @@ def init_psp_dev(cfg, use_psp_ifindex=3DFalse):
>      cap =3D cfg.psp_info['psp-versions-cap']
>      ena =3D cfg.psp_info['psp-versions-ena']
>      if cap !=3D ena:
> +        # Devices decapsulating PSP in HW may not support LRO. Disable L=
RO
> +        # before enabling PSP, so that LRO is restored after PSP is disa=
bled.
> +        ifname =3D cfg.psp_ifname if use_psp_ifindex else cfg.ifname
> +        feat =3D ethtool(f"-k {ifname}", json=3DTrue)[0]
> +        set_ethtool_feat(ifname, feat, {"large-receive-offload": False})
>          cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap=
})
>          defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id,
>                                    'psp-versions-ena': ena})

[Severity: Medium]
Does psp.py also need to disable LRO on the remote interface before
starting psp_responder?

init_psp_dev() only disables large-receive-offload locally, but psp.py
launches psp_responder on cfg.remote before running any test cases, and
psp_responder enables PSP via psp_dev_set_ena() before listening on
cfg.comm_port.

With commit "net/mlx5e: psp: Decapsulate RX PSP packets in HW" rejecting
PSP enablement with -EBUSY when NETIF_F_LRO is set, a remote peer NIC with
LRO enabled causes psp_responder to exit early and wait_port_listen() in
psp.py to time out, aborting the entire psp.py suite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210195717.2766=
996-1-tariqt@nvidia.com?part=3D7
