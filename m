Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283842;
	b=XRaMtREZJIlceE+uh0cHh47vNBraZ/wOwdx59AOE3vPIGxtdnGLC02jVA9ULI6w0ZNg8
	 Fgo9BeIo6uJ8J4NCMHUBkkVmKQ6zDrljgP7rBRPiO1qF9tFF7U1Te+KmbRa7gpvvXHQBL
	 od33nK8sZjy8SDmesOiYiNFkiC3dCyboP9LDX9SVtvq1pO4zQSg9lSlD/KmFhk5FABkLs
	 LmUkjpzFyBRfUmMgKwI4MSqAv00iqu12qYUbY3TiUs9CfRXPKj7L81r+z8dCXF+fQLLYg
	 SEVhmclBsp3xbOMzqLYtdJU4eDk2sUJo8IctITeIdQr1JYV3VeJXE7FmTVhtx9Ub1Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283842;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PxNTFnSJU5Q15ZebAK0l+DNZ+rwc3K6llaE8yqq3xl4=;
	b=4/AqPBdlt5v9SipX8iQGirZ/2mRc/yKonE8+NCZgYo5bjtVHmoGn0gfiKFF2F/fEYOf4
	 7GCLjgIWOEEeri4tOrLSWmQUKtwLl3pyVZXnAUE6DVe5CTUUhOcbauhpt76keCqjPd5+F
	 mGWcjRQ6QGoW9QjWUHuOxZ6mKw0q+ql9myUs/OHpizh+kc+7RlLlIu96cngUPfSTLoxzR
	 w3Cz12GiVTIo5BKjHlUtCmfkfu7doad9uw+LKSAP2zTOziSZSAmsi00Yb5xhUYF34tSwn
	 9PG65o9xnKgapsMspUD2KxRfy3KIj5tyhLhfF8m2JpfUYHmHAPG5mudiuK66kVh5fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA9ef94P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A60606A681;
	Mon, 14 Dec 2026 21:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA9ef94P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A8E1F01573;
	Mon, 14 Dec 2026 21:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283842;
	bh=PxNTFnSJU5Q15ZebAK0l+DNZ+rwc3K6llaE8yqq3xl4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MA9ef94Px3ydJrsQ57fxPiytSWMCdhAmp2zawTgpsFqCMzHv4eP/cO5VdGy0IIAC4
	 i9+TRs4+VoAMFPJJBoUKXMFw1Uh1XdFRTG0UiRay9c64OeKicnW8bLcBmduKflr7dv
	 ozKybU9zsmXTtNdSLIcFZHIiNl4lUiGyLzhrTnIPuNqtxVt2Gu6DDD98sfIW3OmVhT
	 7eHN80Qf6Ykm6Sg7Mb1g5ETVOqfQXSqgFtiDw2EXm1lVv+x5oKJOnlrE8RXsssOCFq
	 bhyPQcSZPtA2j5sZGORg57qk1eS4a7WgVkcM7AnTBSC8oJVnp4P7xkbf4fVLTZOpx2
	 QeqkSyJYBvl2w==
Subject: Re: [PATCH net-next V6 RESEND 7/7] selftests: drv-net: Add PSP HW-GRO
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
 sdf@fomichev.me, sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com,
 witu@nvidia.com
Date: Mon, 14 Dec 2026 21:30:40 +0000
Message-ID: <179728384007.3136.15925157610230516590@kernel.org>
In-Reply-To: <20261210195717.2766996-8-tariqt@nvidia.com>
References: <20261210195717.2766996-8-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests: drv-net: psp_gro.py lacks HW PSP decap capability
  check
- [Medium] selftests: drv-net: psp.py fails to disable remote LRO before
  psp_responder
- [Low] The commit message says the PSP-specific tests "check that GRO
  doesn't merge packets across PSP versions, SPIs, encryption-status".
- [Low] _psp_variants() in tools/testing/selftests/drivers/net/psp_gro.py
  excludes only ip_v6ext_same and ip_v6ext_diff.
- [Low] selftests: drv-net: psp_gro.py 236 HW-GRO cases risk 900s timeout

--

selftests: drv-net: Add PSP HW-GRO conformance tests

This adds psp_gro.py. It runs the existing gro binary in PSP mode with rx
associations taken from a real PSP device, so the HW has to decrypt,
decapsulate and coalesce the frames. It also adds PSP-specific cases for
SPI, version and clear text mixing, and makes init_psp_dev() disable LRO
before enabling PSP.

> diff --git a/tools/testing/selftests/drivers/net/psp_gro.py b/tools/testing/selftests/drivers/net/psp_gro.py
> new file mode 100755
> index 0000000000000..8d0e2b4b4889a
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/psp_gro.py
> @@ -0,0 +1,130 @@

[ ... ]

> +All GRO conformance tests which could run with PSP are included.
> +"""

[ ... ]

> +def _psp_variants():
> +    """PSP versions x GRO conformance cases which apply to PSP."""
> +    for ver in range(4):
> +        for proto, test_name in gro_variants():
> +            if proto not in ("ipv4", "ipv6"):
> +                continue
> +            # IPv6 ext headers aren't supported by gro in PSP mode, and PSP
> +            # doesn't really use them anyway.
> +            if test_name in ("ip_v6ext_same", "ip_v6ext_diff"):
> +                continue

[Severity: Low]
Will this fit in the 900 second timeout from drivers/net/settings?

_psp_variants() crosses the IPv4/IPv6 gro cases with four PSP
versions. That gives 228 cases, plus 8 PSP-specific ones, all in a
single TEST_PROGS entry. gro.py was split into gro_sw.py, gro_hw.py
and gro_lro.py because about 318 cases took 12m30s on mlx5 with a
debug kernel. gro_hw.py alone is around 110 cases today.

Each executed case here also costs more than a gro_hw.py case,
because ksft_run() flushes the defers after every case:

- gro_lib._setup() enables rx-gro-hw and the defer disables it again.
  On mlx5, where it is off by default, each toggle goes through
  mlx5e_safe_switch_params() with a channel reset.
- On a device where PSP starts out disabled, init_psp_dev() takes the
  cap != ena branch every time, because the previous case's defer
  restored psp-versions-ena. So it runs ethtool -k, possibly toggles
  LRO, and enables and then disables PSP. That creates and destroys
  the steering tables through accel_psp_fs_create() and
  accel_psp_fs_destroy().
- _psp_args() opens a loopback connection and allocates a new SPI
  via rx_assoc for every case.
- run_test() still allows up to 6 attempts, each with a 3 second
  receive timeout.

On top of that, _setup() calls init_psp_dev() before
require_version(). The v2 and v3 cases on a device that only
supports v0 and v1 therefore still pay for the ethtool call and the
PSP enable/disable cycle before they are skipped.

On a NIC that supports all four versions, or with a debug kernel,
this seems likely to exceed the limit. Could require_version() be
checked before init_psp_dev()? And could the program be split, for
example per PSP version, the same way gro.py was?

[Severity: Low]
Should ip_frag4 be excluded here as well?

In gro.c, send_fragment4() sets DF and MF on the second frame:

    iph->frag_off = htons(0x6000); // DF = 1, MF = 1

The IPv4 branch of psp_encapsulate() only rewrites tot_len, protocol and
check, so frag_off stays on the shared outer header:

    iph->tot_len = htons(ntohs(iph->tot_len) + PSP_ENCAP_LEN);
    iph->protocol = IPPROTO_UDP;
    iph->check = 0;

So the frame on the wire is an IPv4 first fragment carrying UDP/PSP.
ip_frag6 is different: its fragment header ends up inside the PSP payload,
so the outer IPv6 packet is not fragmented.

Some PSP NICs may not decrypt IP fragments, since PSP expects reassembly
before decryption. On those, this frame reaches the host still as UDP.
setup_sock_filter() only accepts IPPROTO_TCP, so the tap drops the frame
and check_recv_pkts() sees one segment instead of two.

On such hardware, would the v0..v3 _ipv4_ip_frag4 cases fail after all
retries even though HW-GRO works correctly? This depends on the device,
and mlx5 may well decrypt these frames. Still, it seems to conflict with
the "could run with PSP" statement in the module docstring.

> +            yield KsftNamedVariant(f"v{ver}_{proto}_{test_name}",
> +                                   ver, proto, test_name)

[ ... ]

> +@ksft_variants(_ip_variants())
> +def test_psp_ver_diff(cfg, protocol):
> +    """Frames from different PSP versions are decapsulated, not coalesced."""
> +    _run(cfg, "psp_ver_diff", protocol, [0, 1])

[Severity: Low]
Does this test actually check non-coalescing across PSP versions? The
commit message says:

    Additional PSP-specific tests are defined to check that GRO doesn't
    merge packets across PSP versions, SPIs, encryption-status, etc.

_psp_args() calls _psp_assoc() once per version. Each call creates a new
rx_assoc, so the two SPIs always differ. The comment above
send_psp_assoc_switch() in gro.c says the same thing:

    /* PSP packets don't coalesce across associations. Two RX associations
     * always have distinct SPIs, so the SPI mismatch alone terminates the
     * session; psp_ver_diff additionally checks that frames of two PSP
     * versions, decapsulated by separate steering rules, interleave on one
     * flow without merging. It cannot isolate the version comparison.
     */

So HW-GRO that ignores the PSP version but compares SPIs would still pass
psp_ver_diff. The only extra coverage over psp_spi_diff is that frames of
both versions get decapsulated on one flow.

Could the commit message, and maybe the test name or docstring, say that
the version comparison is not isolated?

A smaller wording point: the commit message says "The sender crafts and
encrypts packets in software". _psp_variants() iterates range(4), which
includes the AES-GMAC versions 2 and 3. For those versions, psp_crypt()
does:

    uint8_t *crypt_data = psp_version_is_gmac(assoc->version) ? NULL : data;

so those frames are only authenticated, not encrypted.

[ ... ]

> @@ -0,0 +1,130 @@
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
> +    """PSP versions x GRO conformance cases which apply to PSP."""
> +    for ver in range(4):
> +        for proto, test_name in gro_variants():
> +            if proto not in ("ipv4", "ipv6"):
> +                continue
> +            # IPv6 ext headers aren't supported by gro in PSP mode, and PSP
> +            # doesn't really use them anyway.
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
> +    """Creates a PSP rx-assoc on the device under test, returns its key."""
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
> +    """Frames from different PSP versions are decapsulated, not coalesced."""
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
What happens on a PSP device that advertises rx-gro-hw but doesn't
decapsulate PSP in HW?

On mlx5, the PSP device is registered and NETIF_F_GRO_HW is
advertised independently of the reformat_del_psp_transport firmware
capability. When that capability is missing, accel_psp_fs_rx_create()
skips the decap table:

    /* Without HW decap, all PSP packets are decapsulated in SW. */
    if (decap) {

The decrypted frames are then steered to the UDP TIRs and decapsulated
in software by mlx5e_psp_offload_handle_rx_skb() via psp_dev_rcv().
They never go through SHAMPO, so the AF_PACKET tap in the gro
receiver sees them uncoalesced.

_setup() only checks require_nsim(), init_psp_dev() and
require_version(), and gro_lib._setup() in hw mode only checks that
rx-gro-hw can be enabled. Neither the PSP netlink family nor ethtool
tells user space whether the device decapsulates PSP in HW, so
nothing here skips. check_recv_pkts() then fails with "incorrect
number of packets" on every coalescing case in test_psp_gro() and
test_psp_after_reconfig(), each one after all the retries.

psp_gro.py is now part of TEST_PROGS. Doesn't that turn the
drivers/net run into hard failures on such NICs rather than skips?
Is there something the test could check to skip on these devices, or
does this need a new capability exposed through the PSP family?

[ ... ]

> diff --git a/tools/testing/selftests/drivers/net/psp_lib.py b/tools/testing/selftests/drivers/net/psp_lib.py
> --- a/tools/testing/selftests/drivers/net/psp_lib.py
> +++ b/tools/testing/selftests/drivers/net/psp_lib.py
> @@ -65,6 +65,11 @@ def init_psp_dev(cfg, use_psp_ifindex=False):
>      cap = cfg.psp_info['psp-versions-cap']
>      ena = cfg.psp_info['psp-versions-ena']
>      if cap != ena:
> +        # Devices decapsulating PSP in HW may not support LRO. Disable LRO
> +        # before enabling PSP, so that LRO is restored after PSP is disabled.
> +        ifname = cfg.psp_ifname if use_psp_ifindex else cfg.ifname
> +        feat = ethtool(f"-k {ifname}", json=True)[0]
> +        set_ethtool_feat(ifname, feat, {"large-receive-offload": False})
>          cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
>          defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id,
>                                    'psp-versions-ena': ena})

[Severity: Medium]
The commit message says this also benefits psp.py. What about the
remote side?

main() in psp.py starts psp_responder on cfg.remote before any case
runs, then waits for it in wait_port_listen(). psp_responder's main()
enables PSP on the remote device before it starts listening:

    if (devid >= 0 && ver_ena != ver_cap) {
        ret = psp_dev_set_ena(ys, devid, ver_cap);
        if (ret)
            goto err_close;
    }

Nothing disables LRO on cfg.remote_ifname beforehand. With the mlx5
change earlier in this series, accel_psp_fs_create() refuses to
enable PSP with -EBUSY and "PSP is incompatible with LRO" when HW
decap is supported and NETIF_F_LRO is set.

Take a setup where the remote NIC is also a PSP-capable mlx5 with
LRO on. psp_responder exits through err_close without listening,
wait_port_listen() times out, and psp.py fails before a single case
has run. The LRO change in init_psp_dev() only helps the local side.

Should psp.py also turn off LRO on cfg.remote_ifname, and restore it
afterwards, before launching psp_responder? Or would it be better for
psp_responder to handle this itself?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210195717.2766996-1-tariqt%40nvidia.com
