Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431053;
	b=oZgdqWuJGOFl5ZvM/muapsWUOzWXZ0+8ZxltOxuiI6FVScKKCDc2/xALhj0VR4i7hakk
	 xpuKV07CSYalcaDFrUxVovLtJOxf14VV1dRd4tzrjQmrW5j0q7fxTa1mM3X554wHgps+Y
	 jdusdkdo2K4nketcUh5tOMs+oVKKo4ZLQ7c3vb5bEM3fdJnQoFLgZZ9hdoxqm7RkoWROa
	 MaEUAcaRkPPOYe/+6GWD0rhNwIXYTgZaWNzy0IKT8QcXqFQ+UDIqackNrQNArbuEUGQX2
	 jIG/946yIVtoLPFlZ/pm1gXb3i1Et4J7BhYYwjdHr55OKWbzlsG76Po9x67ysuZu1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431053;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1Y4bf2GMqWHxCIzHCRcW/5JWxhLy2vgrBZdyGGpr6AA=;
	b=QOYNc2xEFHpgaUmWFIqXQ+ABmgo7eJLyvzOwAXNg9isypAJU4CRl+MKjGBKF+yRbnJKb
	 EBAerp1MMMiLwj4MALvNEGAALUgkb83DwWEc08U8GiVljNqMwuFk9uhFDoxZBQK2NBhSe
	 +0Uemen1wcwi6Sbf6EeqdQLbefpvEiqeGwxnbnGzjFZUuiXIxJUO4jFcRnoC2xG7sw2qR
	 9kDO47UGlghzoLT9J+OI2hqfafD4XILEro+c6Jn2IVxYG6iVX75EBhST/EwdJQVTpUI0B
	 /M8C//sUK2qYFJiSdlVPPGe15VL7zM2X7VF4c/Oy1HCLSq0wFdwlGOB+yQiqB51KB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjNTex0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3153D606A682;
	Sat,  5 Dec 2026 00:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjNTex0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21181F00A17;
	Sat,  5 Dec 2026 00:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431052;
	bh=1Y4bf2GMqWHxCIzHCRcW/5JWxhLy2vgrBZdyGGpr6AA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BjNTex0e2R+prXV5a8eTAqkqIt4yjLRuP29qAGDXqoGJ43aUSRATRia6loYeE6J8R
	 FZi1UurL5TK/a5gYF0cmpY0kr2Th8foE89JsAl/OIVH1DKrZUtCdP31Ud6AugpJukh
	 olasgEMYyNqHIJcJwV8IbYDge+qtY0/0JpqMhgaevoMvR8nD4X9BH/b1qHlV9RqbsF
	 eMXT6tYe2XAiTr0Y9XVDhBYMsBXPYKesOU3l94QHIOX1pgQ2XYMSqeZq++dgG9aIFH
	 Bga+FxgP0BSXbNeJ6vwFFjTKkt2KbWz7rtjdG5uGTc+Z8qOxbeKxuTDWOmbaFgQ0WD
	 jqB66FGMz8Kng==
Subject:
 Re: [PATCH v2 3/3] RDMA/core: Use the CM source port in IP route lookups
From: netdev-bot+sashiko@kernel.org
To: tmenninger@everpuredata.com
Cc: leon@kernel.org, jgg@ziepe.ca, bharat@chelsio.com, dsahern@kernel.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
 slingappa@everpuredata.com, rpatil@everpuredata.com,
 linux-rdma@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 05 Dec 2026 00:37:31 +0000
Message-ID: <179643105116.3146.11951961371618442363@kernel.org>
In-Reply-To: <20261203234720.2428689-4-tmenninger@everpuredata.com>
References: <20261203234720.2428689-4-tmenninger@everpuredata.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes rdma_cm's nexthop choice depend on the
  connection.

--

RDMA/core: Use the CM source port in IP route lookups

This patch fills in fl4_sport and fl6_sport in addr4_resolve() and
addr6_resolve() from the source port that rdma_cm assigned. With an
L4-aware fib_multipath_hash_policy, rdma_cm connections to the same
destination then spread across the ECMP nexthops.

> diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/addr.c
> index bdaa3eb83bccd..6b80cc2c84c88 100644
> --- a/drivers/infiniband/core/addr.c
> +++ b/drivers/infiniband/core/addr.c
> @@ -382,6 +382,7 @@ static int addr4_resolve(struct sockaddr *src_sock,
>  	memset(&fl4, 0, sizeof(fl4));
>  	fl4.daddr = dst_ip;
>  	fl4.saddr = src_ip;
> +	fl4.fl4_sport = src_in->sin_port;
>  	fl4.flowi4_oif = addr->bound_dev_if;
>  	rt = ip_route_output_key(addr->net, &fl4);
>  	ret = PTR_ERR_OR_ZERO(rt);
> @@ -411,6 +412,7 @@ static int addr6_resolve(struct sockaddr *src_sock,
>  	memset(&fl6, 0, sizeof fl6);
>  	fl6.daddr = dst_in->sin6_addr;
>  	fl6.saddr = src_in->sin6_addr;
> +	fl6.fl6_sport = src_in->sin6_port;
>  	fl6.flowi6_oif = addr->bound_dev_if;
>  
>  	dst = ip6_dst_lookup_flow(addr->net, NULL, &fl6, NULL);

[Severity: Medium]
Can this lead the iWARP drivers to resolve the destination MAC of a
different nexthop than the one rdma_cm picked?

With this change, the nexthop chosen in addr4_resolve() and addr6_resolve()
depends on the CM port. That choice decides the egress netdev, the
src_dev_addr, the ib_device the cm_id binds to and the resolved source
address.

irdma and qedr then do their own route and neighbour lookup for the same
connection. They key it only on (saddr, daddr), with no ports and no oif:

drivers/infiniband/hw/irdma/cm.c:irdma_addr_resolve_neigh() {
    ...
	rt = ip_route_output(&init_net, dst_ipaddr, src_ipaddr, 0, 0,
			     RT_SCOPE_UNIVERSE);
    ...
}

drivers/infiniband/hw/irdma/cm.c:irdma_get_dst_ipv6() {
    ...
		dst = ip6_route_output(&init_net, NULL, &fl6);
    ...
}

qedr_addr4_resolve() and qedr_addr6_resolve() in qedr_iw_cm.c do the
same thing.

The neigh->ha from that second lookup is then written into the context of
the device that rdma_cm selected:

  - irdma_add_arp() stores it, and irdma_make_cm_node() copies it into
    cm_node->rem_mac.
  - qedr_iw_connect() resolves it into in_params.remote_mac_addr.

The CM now hashes on (saddr, daddr, sport), while the drivers hash on
(saddr, daddr, 0).

For IPv4 legacy multipath, fib_select_multipath() prefers the nexthop
whose nh_saddr matches fl4->saddr. So the driver lookup should still end
up on the CM's nexthop.

IPv4 nexthop-object groups skip that preference and select on the hash
alone:

net/ipv4/fib_semantics.c:fib_select_multipath() {
	...
	if (unlikely(res->fi->nh)) {
		nexthop_path_fib_result(res, hash);
		return;
	}
	...
}

IPv6 has no such preference either. fib6_select_path() selects only on
the value from rt6_multipath_hash().

In those cases, with hash policy 1 (or 3 with the source port field
selected), could the driver pick up the other path's gateway MAC? Or a
neighbour that hasn't been resolved, so irdma returns an error and qedr
programs a zero MAC? The QP would still transmit on the CM-selected port.

Before this patch both lookups were fixed per destination, so a
destination either always worked or always failed. Now a destination
that used to work might fail intermittently, depending on the CM port.

cxgb4 doesn't seem to be affected. cxgb_find_route() already hashes on
sport, dport and IPPROTO_TCP, and it checks cxgb_our_interface().

The commit message says:

    The normal RoCE CM route setup retains the selected interface and
    destination MAC.

Should it also cover the iWARP drivers that do their own L2 resolution?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203234720.2428689-1-tmenninger%40everpuredata.com
