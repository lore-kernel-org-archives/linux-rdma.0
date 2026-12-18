Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637713;
	b=Jha+dl89SxBP3ChZSiSN90m77xAHJGoqAC5KKTRPFt2yWmzmOJz/CAx9y7D2S6y73qGz
	 ARHg+4VYck4mHQ0mkn5sKi8W0H2u2dpaLgiw5mvXdKTwcN68xI7UYZMmfdVT7NcNcbAOg
	 V2L9W1oSGTCjKMcJPUZ79lyYlfJZii1Cdr6eGpIsCyVDgojiUgE+RCh4tyMa9sDhDMwfT
	 TPdkbJvwK22uG9KmRWEy7HxAqg5lfVBEvGneQFBf8EbD8f09iw29l1toHMISRFmDp7vdV
	 GpDe1lWb81H8VwO5uNkVky5xUVwiv1+MMazyk3h1GghzhuR5yoM6bQDFUWsvsZJh0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k1UeQp44x42VC6OaQcq9BSvdECpQnOhgzr3NO0dvwUs=;
	b=WduE1FUKuIb7XMuoLFjzQ4CcPO0vD+yxKEhMRofyw30/sQoAPw0o3NMp6SQqV81BvUFk
	 zAEG8pqJKqtbP2Gsa0kN3TJQa40J9tWUf36jTu34fk8qARKRS6hq39Tfy1ORJWAiMWaEK
	 WkXVaTZEo4qPfgduGFnOu/WkXcbcjcXJRAJsMrXooHYx3wThoj22UqqBJiUQt28wiLjDH
	 KLG5l7GRpQDxyjoJaH4t1TvlDA31xytytLFNLsxb8gHkgB60mG3H4REz6KQf67hFluPAa
	 V7FTFz24AKP6a38x6ydDILR+AuBLJ4hylva4fk6awxwYJvcX3Y4fx4TU0K+HriJ3Tig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUET6aar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A897606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUET6aar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6243D1F000DA;
	Fri, 18 Dec 2026 23:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637713;
	bh=k1UeQp44x42VC6OaQcq9BSvdECpQnOhgzr3NO0dvwUs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TUET6aarAg1UTVob0KLRCfRq5VeKTeuV3x8hjRBmcFA2+WaN1myEmErJ216kdzVV4
	 P+wtnkz4DxnXdOMypsXcKIFtaKTxPERx1Ry0ahu2lSJTVU/ZHKVfvXihqKv+Ut89LB
	 c+2lHcM1/BWWUm9m7XjSZj7tiFAXLcCPH+Zof+Mztf0TDhr+Lsylc+hDSdPQX6wQ1m
	 bk2jEomND5n/67fR9wXxT6yQYpCNuUDHpYEqGP4ciAUJtXecpgHYSkumtztWew49b6
	 ttz66wV5TDe2awePvGDJ5bgBwD0L6asmlcxmlAw0I8fGjOrtqzbWnvh+Dt1X1cTGmZ
	 Lw1oXR57A1esg==
Message-ID: <sashiko-outbox-278830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 03/12] psp: add a psp tunnel device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-3-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-3-toddfreed@meta.com>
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
Date: Fri, 18 Dec 2026 23:48:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] psp: psp_tun_rcv() mutates ECN bits on cloned skbs in place
- [Medium] psp: per-device synchronize_net() in psp_tun_uninit() under
  rtnl_lock()
- [Low] psp: psp_tun_rcv() misses SKB_EXT_PSP loss in
  iptunnel_pull_header()
--

commit 5d3cbb0875b41bf5ac47ec2cb4bb47f6185ec06e
Author: Todd Freed <toddfreed@meta.com>

psp: add a psp tunnel device

This commit adds a collect_md PSP tunnel device (type "psp", one per netns)
that receives decrypted IP-in-IP packets via tunnel4/tunnel6 handlers for
tc ingress processing and drops packets on transmit or after tc ingress.

> diff --git a/net/psp/psp_tunnel.c b/net/psp/psp_tunnel.c
> new file mode 100644
> index 0000000000000..35c3e6086a520
> --- /dev/null
> +++ b/net/psp/psp_tunnel.c
> @@ -0,0 +1,361 @@

[ ... ]

> +	/* keeps the PSP Rx state and skb->decrypted */
> +	if (iptunnel_pull_header(skb, 0, inner_proto, false))
> +		goto drop_dst;

[Severity: Low]
Can iptunnel_pull_header() silently strip SKB_EXT_PSP here?

When another extension (such as TC_SKB_EXT) is present alongside
SKB_EXT_PSP, skb_scrub_packet() -> skb_ext_scrub() resets extensions and
re-adds SKB_EXT_PSP via skb_ext_add().  If that GFP_ATOMIC allocation
fails, SKB_EXT_PSP is dropped while iptunnel_pull_header() still returns 0.

The skb is then passed to netif_rx() and counted in rx stats without
SKB_EXT_PSP, bypassing flower rules matching psp_spi, psp_ver, or psp_dev
before falling through to psp_tun_handle_frame().  Checking
skb_ext_exist(skb, SKB_EXT_PSP) and jumping to drop_dst would prevent this.

> +	skb_reset_mac_header(skb);
> +	skb_reset_network_header(skb);
> +
> +	/* An outer CE mark goes to the inner header (RFC 6040), and a not-ECT
> +	 * inner packet with an outer CE mark is dropped
> +	 */
> +	if (inner_proto =3D=3D htons(ETH_P_IP))
> +		inner_tos =3D ip_hdr(skb)->tos;
> +	else
> +		inner_tos =3D ipv6_get_dsfield(ipv6_hdr(skb));
> +	if (INET_ECN_decapsulate(skb, outer_tos, inner_tos) > 1)
> +		goto drop_dst;

[Severity: Medium]
Should the inner IP header be made writable before INET_ECN_decapsulate()
modifies it?

A non-GSO skb cloned by an AF_PACKET tap on the physical device stays
cloned here, since iptunnel_pull_header() -> iptunnel_pull_offloads() only
calls skb_unclone() for GSO skbs.  INET_ECN_decapsulate() overwrites the
inner IPv4 tos/check or IPv6 traffic class directly in place.

That creates a data race and corrupts the header seen by the tap.  Calling
skb_unclone() (as xfrm4_remove_tunnel_encap() does) or
skb_ensure_writable() before INET_ECN_decapsulate() avoids mutating a
shared buffer.

[ ... ]

> +/* After dev_close() and flush_all_backlogs(): until then, a packet which
> + * psp_tun_rcv() queued can still be received on the device.
> + */
> +static void psp_tun_uninit(struct net_device *dev)
> +{
> +	netdev_rx_handler_unregister(dev);
> +}

[Severity: Medium]
Does calling netdev_rx_handler_unregister() from ndo_uninit turn batch
teardown into O(N) synchronize_net() stalls under rtnl_lock()?

unregister_netdevice_many_notify() invokes ndo_uninit() per device between
two batched synchronize_net() calls, while netdev_rx_handler_unregister()
calls synchronize_net() unconditionally.

During batch netns exit via default_device_exit_batch(), this stalls
rtnl_lock() for one RCU grace period per device across all exiting
namespaces.  Since rx_handler_data is NULL and the caller already runs
synchronize_net() around ndo_uninit(), the per-device wait is avoidable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D3
