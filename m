Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283837;
	b=RYpxv1eM2Zk2//Y+lV0y+WvNR40CGKBO/+KAe5ZeJhRZF04Sc5PYOh614imuEruFcUUR
	 0CY3JmMdkJNxh2u8A/MlnVfbihrnxqTevr3lGGLQh9E0NLxhPQv50f8Wu7GkdEM7fv4D/
	 Y5PiAKx8P8/Tp5aPSUNh2AJSi+lnDJWgYk8EHlcxKgM4RpNUNgrwc4OBrDXdlXywEfY5+
	 FJmr2H76/es/uOnUjqY5ag6vtB5mT30LFUlS6hNbyIXMZjLvKdpBqQIw8T8SEbnLYsCh4
	 1xOUIFQ//n6+3exUpC1YTr9K82W12A0ga02Khrj769L6cteNUIpheq07YlVEraGewyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283837;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qoMWUCptIMGzmmaLys7wqnIXP8Eql27+/ksKsET5I3o=;
	b=e05e0upYR09eqeClgyMdduJJyVw2Ez5/EQZvhVZq+4HcbxZ+jGKP2Fv/ZejL/5A4nTku
	 vM4kMYdKa+yBawkCzISeNtai+5/EqBow45N9xKlUyrh5zyv6tGww01j1ugsk3cvJpf56J
	 VvM50RlkrtJOTwaQhl1L1HltmxaUp8krGLmavsBbvaQBBxjJGkwyG2H2qfJRm2CFOwC3J
	 H8cnvztevpR+UmItQeTVMtSOXHvio5+r60SzLzx0Th6hPIzjNEGunKvE5lk3V2wGT4qwZ
	 UcDTrr6xXGULDqXoYe3gYH+GPXylmaJdQb5ggI+rQv8nUUM+/43BTxd6mArAa10V47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5ehWfPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD6E606A332;
	Mon, 14 Dec 2026 21:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5ehWfPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EE81F0156B;
	Mon, 14 Dec 2026 21:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283837;
	bh=qoMWUCptIMGzmmaLys7wqnIXP8Eql27+/ksKsET5I3o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i5ehWfPCdvfAjvBH/56Mun3CrNOTp2pJ8lSu4BGMFIzg3gTypI3oTFgDZNWOXsfkG
	 MTADMt97BUDyc/ShNuiKMML5RJoVlmP0dT9QspkdhdTRiIl4NbaVS4q2xtDzL6myoj
	 sWblwsCOmyG2j6eqh3SB55k3eYcOXvsFdfMo0k5jMcHfT4ol4wiAzVbnM4LdQVYFgo
	 wih6sgHMzmpgQiEkU98LLcjtB7+xeCRTabKglT4NTZpHdtt4EfNjYjl68WhBnOpNzU
	 OEIpA69sR+BmvWhAe4UyThRvojj5kHrIq71E3c0dFcGDRq0PgJnODM+QOgNzYMZY0T
	 8nG16oUKMXkMw==
Subject: Re: [PATCH net-next V6 RESEND 5/7] selftests: drv-net: psp: Extract
 shared helpers into psp_lib.py
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf@fomichev.me, sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com,
 witu@nvidia.com
Date: Mon, 14 Dec 2026 21:30:35 +0000
Message-ID: <179728383546.3136.16186191530134102411@kernel.org>
In-Reply-To: <20261210195717.2766996-6-tariqt@nvidia.com>
References: <20261210195717.2766996-6-tariqt@nvidia.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says "No functional change for psp.py", but
  two tests in psp.py now behave differently.
- [Low] In psp.py, the '# Test case boiler plate' section header (lines
  184-186) is now empty.

--

selftests: drv-net: psp: Extract shared helpers into psp_lib.py

This commit moves init_psp_dev(), make_lo_conn() and the PSP version
check out of psp.py and into a new shared psp_lib.py, and adds that file
to TEST_FILES. The old _require_version() and the inline version probe in
_establish_psp_conn() are merged into a single require_version() helper.

> diff --git a/tools/testing/selftests/drivers/net/psp.py b/tools/testing/selftests/drivers/net/psp.py
> index 67577f722b3b8..dfb4e1dc3233d 100755
> --- a/tools/testing/selftests/drivers/net/psp.py
> +++ b/tools/testing/selftests/drivers/net/psp.py

[ ... ]

> @@ -203,34 +185,13 @@ def _get_stat(cfg, key):
>  # Test case boiler plate
>  #
>  
> -def _init_psp_dev(cfg, use_psp_ifindex=False):
> -    if not hasattr(cfg, 'psp_dev_id'):

[ ... ]

> -        defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id,
> -                                  'psp-versions-ena': ena })
> -
>  #
>  # Test cases
>  #

[Severity: Low]
This isn't a bug, but _init_psp_dev() has moved to psp_lib.py, so the
"Test case boiler plate" section header is now empty. It is followed
directly by the "Test cases" header.

Should this header be removed, or changed to point at psp_lib.py? It is
still there at the end of the series.

[ ... ]

> @@ -635,8 +586,8 @@ def rekey_tx_incomplete(cfg):
>  
>  def rekey_rx_version_mismatch(cfg):
>      """Test rejecting an Rx rekey whose version does not match socket state"""
> -    _init_psp_dev(cfg)
> -    _require_version(cfg, 1)
> +    init_psp_dev(cfg)
> +    require_version(cfg, 1)

[Severity: Low]
The commit message says:

    No functional change for psp.py.

Does that hold for rekey_rx_version_mismatch() and
rekey_tx_version_mismatch()?

The old _require_version() only checked the capability list:

    name = cfg.pspnl.consts["version"].entries_by_val[version].name
    if name not in cfg.psp_info['psp-versions-cap']:
        raise KsftSkipEx("PSP version not supported", name)

The rx_assoc probe was only in _establish_psp_conn(). The new
require_version() in psp_lib.py always runs that probe before it skips:

    with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
        with ksft_raises(NlError) as cm:
            cfg.pspnl.rx_assoc({"version": version,
                                "dev-id": cfg.psp_dev_id,
                                "sock-fd": s.fileno()})
        ksft_eq(cm.exception.nl_msg.error, -errno.EOPNOTSUPP)
    raise KsftSkipEx("PSP version not supported", name)

On a device without PSP v1, both rekey version mismatch tests now send
an extra rx_assoc request and run an extra ksft_eq() before they skip.
If that request ever returned a different errno, or succeeded, these
tests would report a failure instead of a skip.

With the current kernel, psp_nl_rx_assoc_doit() returns -EOPNOTSUPP in
this case, so the tests still skip.

There is also a smaller difference. require_version(cfg, 0) never skips,
but the old _require_version(cfg, 0) could. No caller passed 0 to the
old helper, so this has no effect.

The extra coverage may well be intended, and this is unchanged at the
end of the series. Could the commit message mention it instead of saying
there is no functional change?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210195717.2766996-1-tariqt%40nvidia.com
