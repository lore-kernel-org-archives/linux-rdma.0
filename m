Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935043;
	b=3IsodUvwvVQnzPiDtc2kn5QNj6lDrAOrCx8Nq/qbUVpkknTOt8ZMtJEvquZOfA8MKmvd
	 vXuF1nVHClcDacyjacwC+ttK/o8LqxHnNmnXts3c99B4lCK7X16g5ZkcwVQ/UGVnU69fr
	 /p082rDG9eZox9J5+sJMyJMxXjxua9y79DUSgE7faCFiklkf9UtoHlDmDm1fVX8biiBzy
	 VZr9zfoeFNvAh9d58MxqcElq6doouWVycnWV3bkCOVEi/NjY1dfQD0ZChipn2qnHGIDFm
	 tkZ1qEmJRhy1+iq2XGJUQyu5v3lXQtxltGmugiq6tpTVyqTaCTTk0ew/s7cVtfRbRKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935043;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9ihKhhB+3hxnxd9IKvys6lu3e6Y5ZubSV/LOlbfs1rw=;
	b=S84/EPptp05VPZRWpeDSh2TMOOifBqXkg7i5CPq2idU2huGyoYvIhdpgyj7rV2+FwPTQ
	 e9ReQ+5DiuOxDWbk672jszs6a3DhJanZfs58/Sz4lJDLkbjnCAwGE/TLxEkkI/1O3a72T
	 faBrsC/NHguFdAZhPUY8C9eI6JsAwAg0uboVEswqzGg1bi91CuZKKVcGDqOM0xCVntQcz
	 ta44c4Hwfv2cI4sQ5LZYWPI6ubNDwlYxpTGCJjkxHjLPERYVPkR/bgmTutHpK2J7fzBOZ
	 O3RPUnv6FknVGSuLHTr47mgkNxbl/HDiQw/ycPgaVvCv0eHECcjtaZNeJw0sZ14wonQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8hEWY2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B75B60A2619;
	Thu, 10 Dec 2026 20:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8hEWY2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80A21F00A06;
	Thu, 10 Dec 2026 20:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935042;
	bh=9ihKhhB+3hxnxd9IKvys6lu3e6Y5ZubSV/LOlbfs1rw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J8hEWY2OuBHDlHh4ak50pUpyUcXKguGEFtSFobDmQLzLCmJE87TRb0TYdbG/3Z0RV
	 RKKdYXXt8OzJ47l07c+PejMMcdmCzSoE86mV141MIZoy8FngimmcOKfCDMOkb/wYe5
	 BagQnLfgXTqfFEOhMbcLRbzWHNqlFmq/IskCMUneGsH7mDddIKy1kUNBfLOJOSJkTe
	 k6Tt/7DkTC6lJUjhi93fg92DXYyymh1K4krw+gLjkWvfQhdsc9x6yzD7VVUtJiK1i2
	 zg69/Vy0LTyYAgnxRXKG/FQ/ZHzziGKpE9sOo2g943aqgILzyyC4e5UZ2f2OZSi9Fi
	 Sz/IQdsEDeUMw==
Subject: Re: [PATCH net-next V5 7/7] selftests: drv-net: Add PSP HW GRO
 conformance tests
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
 sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com, witu@nvidia.com
Date: Thu, 10 Dec 2026 20:37:20 +0000
Message-ID: <179693504047.3148.3084748591843334184@kernel.org>
In-Reply-To: <20261207203614.1309090-8-tariqt@nvidia.com>
References: <20261207203614.1309090-8-tariqt@nvidia.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] psp_gro.py does not check whether the device under test
  actually HW-decapsulates and HW-GROs PSP traffic.
- [Medium] selftests: drv-net: psp_gro enables PSP before gro_lib
  disables LRO
- [Low] The comment in _psp_variants() (psp_gro.py) says "PSP doesn't
  support IPv6 extension headers." and justifies skipping only…

--

selftests: drv-net: Add PSP HW GRO conformance tests

This adds psp_gro.py, which runs the existing gro helper binary in PSP
mode. SPIs come from a real PSP device and are passed to the sender and
receiver via --psp-assoc. The receiver's NIC is expected to decrypt,
decapsulate and HW-GRO the traffic. It also adds a few PSP-specific
cases.

> diff --git a/tools/testing/selftests/drivers/net/psp_gro.py b/tools/testing/selftests/drivers/net/psp_gro.py
> new file mode 100755
> index 0000000000000..0f82fd0102ead
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/psp_gro.py

[ ... ]

> +def _psp_variants():
> +    for ver in range(4):
> +        for proto, test_name in gro_variants():
> +            if proto not in ("ipv4", "ipv6"):
> +                continue
> +            # PSP doesn't support IPv6 extension headers.
> +            if test_name in ("ip_v6ext_same", "ip_v6ext_diff"):
> +                continue

[Severity: Low]
Is this comment accurate, given that ip_frag6 is still in the variant list?

The commit message says the ext header tests fail "due to header ordering
(IPv6|PSP|IPv6ext|...)". ip_frag6 also sends an IPv6 extension header.

tools/testing/selftests/net/lib/gro.c:send_fragment6() {
    ...
    ip6h->nexthdr = IPPROTO_FRAGMENT;
    ip6h->payload_len = htons(ntohs(ip6h->payload_len) + extlen);
    frag->ip6f_nxt = IPPROTO_TCP;
    ...
}

psp_encapsulate() in gro.c puts that Fragment header inside the PSP
payload, which gives the same ordering. It even special-cases it to find
the ports:

    /* Take the ports from the TCP header, after any fragment header. */
    port_off = l4_off;
    if (nexthdr == IPPROTO_FRAGMENT)
        port_off += sizeof(struct ip6_frag);

If the limitation is specific to HBH/DSTOPTS, or only to cases that expect
ext header packets to coalesce, could the comment and commit message say
that? If it isn't, should ip_frag6 be excluded as well?

[ ... ]

> +def _setup(cfg, version):
> +    """Enables PSP on the device under test."""
> +    cfg.require_nsim(nsim_test=False)
> +    init_psp_dev(cfg)
> +    require_version(cfg, version)

[Severity: Medium]
What happens on a device that has a PSP device and rx-gro-hw, but does not
HW-decap and HW-GRO PSP flows?

This _setup() only checks three things: the device is not netdevsim, it
has a PSP device, and it supports the version. After that,
run_test(cfg, "hw", ...) calls gro_lib's _setup(), which turns off SW GRO:

    elif mode == "hw":
        set_ethtool_feat(cfg.ifname, cfg.feat,
                         {"generic-receive-offload": False,
                          "rx-gro-hw": True,
                          "large-receive-offload": False},
                          check=False)

The only xfail path there is for rx-gro-hw being fixed off.

The mlx5 commit in this series ("net/mlx5e: psp: Decapsulate RX PSP
packets in HW") describes this kind of configuration: "Without FW support
for PSP decap, the decap table isn't created and all PSP packets take the
non-decapsulated (SW) path, as before" and "Non-decapped packets don't
benefit from HW GRO."

On such a device, would every case that expects coalescing (data_same,
data_burst, flags_*, tcp_*, large_*, big_tcp_* and so on) fail instead of
skipping, for every supported version?

These failures are not over-coalescing (ret != 42), so run_test() retries
each one max_retries = 6 times. _psp_variants() yields 4 x (33 + 24) = 228
cases. gro_lib.py already notes that a full sweep "takes too long to fit
in a single test's timeout", and drivers/net/settings uses timeout=900.
Could this run past the timeout too?

Would it make sense to probe for PSP HW decap/GRO support first, and skip
or xfail when it is missing?

[ ... ]

> @@ -0,0 +1,127 @@
> +#!/usr/bin/env python3
> +# SPDX-License-Identifier: GPL-2.0
> +
> +"""
> +PSP HW GRO conformance tests.
> +
> +This reuses the gro binary in PSP mode:
> +The sender crafts encapsulated & SW-encrypted PSP packets with receiver's PSP
> +rx-assoc, and the receiver's device decrypts and decapsulates the packets
> +before an AF_PACKET tap gets to analyze them.
> +
> +All GRO conformance tests which could run with PSP are included.
> +"""
> +
> +from gro_lib import gro_variants, run_test
> +from psp_lib import init_psp_dev, make_lo_conn, require_version
> +
> +from lib.py import ksft_run, ksft_exit
> +from lib.py import ksft_variants, KsftNamedVariant
> +from lib.py import NetDrvEpEnv, PSPFamily
> +from lib.py import defer
> +
> +
> +def _psp_variants():
> +    for ver in range(4):
> +        for proto, test_name in gro_variants():
> +            if proto not in ("ipv4", "ipv6"):
> +                continue
> +            # PSP doesn't support IPv6 extension headers.
> +            if test_name in ("ip_v6ext_same", "ip_v6ext_diff"):
> +                continue
> +            yield KsftNamedVariant(f"v{ver}_{proto}_{test_name}",
> +                                   ver, proto, test_name)
> +
> +
> +def _ip_variants():
> +    """IPv4/IPv6."""
> +    for proto in ("ipv4", "ipv6"):
> +        yield KsftNamedVariant(proto, proto)
> +
> +
> +def _psp_assoc(cfg, version=0):
> +    # Loopback conn receives no traffic, exists solely to own the rx assoc.
> +    # rx-assoc requires an established socket.
> +    conn = make_lo_conn()
> +    s = conn.__enter__()
> +    defer(conn.__exit__, None, None, None)
> +    return cfg.pspnl.rx_assoc({"version": version, "dev-id": cfg.psp_dev_id,
> +                               "sock-fd": s.fileno()})['rx-key']
> +
> +
> +def _setup(cfg, version):
> +    """Enables PSP on the device under test."""
> +    cfg.require_nsim(nsim_test=False)
> +    init_psp_dev(cfg)
> +    require_version(cfg, version)
> +
> +
> +def _psp_args(cfg, versions):
> +    """Produces PSP associations as gro binary --psp-assoc arguments."""
> +    keys = [_psp_assoc(cfg, ver) for ver in versions]
> +    return [f"--psp-assoc {ver},{key['spi']:x},{key['key'].hex()}"
> +            for ver, key in zip(versions, keys)]
> +
> +
> +def _run(cfg, test_name, protocol, versions):
> +    """Sets up, associates and runs one gro test case under PSP + HW GRO."""
> +    _setup(cfg, max(versions))
> +
> +    run_test(cfg, "hw", protocol, test_name,
> +             common_args=_psp_args(cfg, versions))
> +
> +
> +@ksft_variants(_psp_variants())
> +def test_psp_gro(cfg, version, protocol, test_name):
> +    """Runs one gro conformance case with PSP encapsulation."""
> +    _run(cfg, test_name, protocol, [version])
> +
> +
> +# PSP-specific GRO tests
> +
> +@ksft_variants(_ip_variants())
> +def test_psp_spi_diff(cfg, protocol):
> +    """Frames from two different SPIs must not coalesce."""
> +    _run(cfg, "psp_spi_diff", protocol, [0, 0])
> +
> +
> +@ksft_variants(_ip_variants())
> +def test_psp_ver_diff(cfg, protocol):
> +    """Frames from two different PSP versions are decapped and not coalesced."""
> +    _run(cfg, "psp_ver_diff", protocol, [0, 1])
> +
> +
> +@ksft_variants(_ip_variants())
> +def test_psp_mixed(cfg, protocol):
> +    """A PSP frame must not coalesce with a clear text one."""
> +    _run(cfg, "psp_mixed", protocol, [0])
> +
> +
> +@ksft_variants(_ip_variants())
> +def test_psp_after_reconfig(cfg, protocol):
> +    """Verifies that decap still works after PSP off + on."""
> +    _setup(cfg, 0)
> +
> +    cap = cfg.psp_info['psp-versions-cap']
> +    defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
> +    cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': []})
> +    cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
> +
> +    run_test(cfg, "hw", protocol, "data_same",
> +             common_args=_psp_args(cfg, [0]))
> +
> +
> +def main() -> None:
> +    """ Ksft boiler plate main """
> +
> +    with NetDrvEpEnv(__file__) as cfg:
> +        cfg.pspnl = PSPFamily()
> +
> +        ksft_run(cases=[test_psp_gro, test_psp_spi_diff, test_psp_ver_diff,
> +                        test_psp_mixed, test_psp_after_reconfig],
> +                 args=(cfg, ))
> +    ksft_exit()
> +
> +
> +if __name__ == "__main__":
> +    main()

[Severity: Medium]
Does this ordering work on a DUT that starts out with LRO enabled?

_setup() calls init_psp_dev(). Unless PSP is already enabled with all
supported versions, that calls dev_set() to enable PSP and defers the
restore. LRO is only turned off later, when run_test(cfg, "hw", ...)
reaches gro_lib's _setup() and calls set_ethtool_feat() with
large-receive-offload set to False.

The mlx5 PSP patch earlier in this series refuses to enable PSP in
that state. In drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c:

accel_psp_fs_create() {
    ...
    if (mlx5e_psp_rx_decap_supported(priv->mdev) &&
        (priv->netdev->features & NETIF_F_LRO)) {
        NL_SET_ERR_MSG(extack, "PSP is incompatible with LRO");
        return -EBUSY;
    }
    ...
}

On mlx5 with LRO on, would every case fail with an NlError from
dev_set() before any traffic is sent?

The teardown order also looks inverted. ksft_flush_defer() runs
deferred calls in LIFO order. The ethtool restore that re-enables LRO
therefore runs while PSP RX decap is still active, and only then does
the PSP restore from init_psp_dev() run. In that window
mlx5e_fix_features() warns "LRO is incompatible with PSP" and clears
NETIF_F_LRO, so the interface is not left in the state the test found
it in.

test_psp_after_reconfig() has the same problem. It calls _setup() and
does the dev_set() off/on toggle before run_test(), so it hits the
-EBUSY even when PSP was already enabled at the start.

Could LRO be disabled, and its restore deferred, before
init_psp_dev() runs? One option would be to let gro_lib's feature
setup be called separately from run_test(). That should fix both the
setup failure and the restore order at teardown.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203614.1309090-1-tariqt%40nvidia.com
