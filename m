Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568545;
	b=FlMHcbauJjc4SF/3CjXipdyyrRBiYDkzAuv9nYqRJ0pDY2vxathaq+Omi8YESEznaqnL
	 hhrouW/lo3N6qpRmFFZ56Vrpn2YyATTXytrA4njLLX7pp/QSLTvtuhCiMaKpypNaBGn10
	 eTgqjUlqnt6BiTn/Lu3mBoz+vKNCCuS9jYf8mhM6OHvPBQyYPAcOW5IVUyjHgT5eZqEvN
	 U1Uby602EKtFbifwr4UF0F8Pcq7BrLbiBN3yKNjAMqt/HrIG5NimsrrRdgNwG2IGdu5Yu
	 wpHd/ec2GQ7NVR4JZLGDE74N6y0PHDGiO2mWiWTeEfvSmyDG26WlXxjcm4W/jlancJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568545;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EQSCwwlX9BDZIWdqu2Fkjld7IwL9p90QbT6k1xML8HA=;
	b=i2MaKmRCrj3wX+qP8r8Mt0oGVeJJI4aYGwZurAviaYdSmQzoOpZ0TaK0Zn9xI/neVTdv
	 HeaFLqHUNiI7U+YtzyYDCpbBTOWDXNdWuzdiM7Vy5aWV6smpKqnz9PLlHoYOsXAheJbMI
	 ep/mHD3N5oIo8y07w63lxxQ6Rs4eY+T3LlY6Qy+HZ0PlnaxrWwf6y2C4bbkcERwt+oCRM
	 d4/fsL0rji/s6WziniDFRfg4JthdLyIRFPUFUWaT82l/O4XWsZAkJzrVBwUiSh+4AVCL2
	 UUI5x3qkzL8t0L7RotQVwsmm6k2gq3cCf6bKwEvolYNjby6WRg7xEvFnh4LMOzUfe8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JTc/cYWB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72673606A31D;
	Fri, 18 Dec 2026 04:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTc/cYWB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A9C1F000DA;
	Fri, 18 Dec 2026 04:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568545;
	bh=EQSCwwlX9BDZIWdqu2Fkjld7IwL9p90QbT6k1xML8HA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JTc/cYWBgn9pViU+sykOgQ5xdGsAgOMx5yO/XknDL4hH3K6SBuv1ST6zfVaSBmiun
	 iImQFI8kE8ZxgJM531fVkmJQtuXpPh60kQj9RM+57JYHgVnM2FLjxhvWu7jP4AkmMJ
	 x9J5SdZ8sbft8eAk0CERVguQS7bqiJuZ69tUnCYm74s87lua+j9rH9CtICLHu4/aXO
	 BpHBHF3GQkjybh40ZI47R0fweIo12q5uOBh+yajHfvlz6lFr1Q3Kjact9l+xTwHCyW
	 9UF7CCp//EK5YEUawiE5Ld6mbwP9p5wj5WcYbe2WNuebrGci4vrvkUJ3nTdRRISAyR
	 o76nQsb28MBSA==
Subject: Re: [RFC net 1/4] net: rtnetlink: Pass the request skb to
 rtnl_link_ops::changelink()
From: netdev-bot+sashiko@kernel.org
To: samsun1006219@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org,
 bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev,
 jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de,
 mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net,
 razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org,
 steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 maoyixie.tju@gmail.com, xmei5@asu.edu
Date: Fri, 18 Dec 2026 04:35:43 +0000
Message-ID: <179756854321.3144.7071581838975162212@kernel.org>
In-Reply-To: <20261216151816.29692-2-samsun1006219@gmail.com>
References: <20261216151816.29692-2-samsun1006219@gmail.com>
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

- [Low] Two kernel-doc entries in include/net/rtnetlink.h now disagree
  about whether the new changelink skb can be NULL.

--

net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()

This patch adds a const skb argument to rtnl_link_ops::changelink() and an
skb field to struct rtnl_newlink_params. rtnl_changelink() passes the
request skb, and newlink implementations that call their changelink
directly forward params->skb. The params field is left NULL for in-kernel
creation without a netlink request.

> diff --git a/include/net/rtnetlink.h b/include/net/rtnetlink.h
> index 2bff41aacc987..58fc8f60ed7e5 100644
> --- a/include/net/rtnetlink.h
> +++ b/include/net/rtnetlink.h
> @@ -72,6 +72,7 @@ static inline int rtnl_msg_family(const struct nlmsghdr *nlh)
>  /**
>   * struct rtnl_newlink_params - parameters of rtnl_link_ops::newlink()
>   *
> + * @skb: Netlink skb of the request, NULL for in-kernel creation
>   * @src_net: Source netns of rtnetlink socket
>   * @link_net: Link netns by IFLA_LINK_NETNSID, NULL if not specified
>   * @peer_net: Peer netns

[ ... ]

> @@ -162,7 +164,8 @@ struct rtnl_link_ops {
>  	int			(*newlink)(struct net_device *dev,
>  					   struct rtnl_newlink_params *params,
>  					   struct netlink_ext_ack *extack);
> -	int			(*changelink)(struct net_device *dev,
> +	int			(*changelink)(const struct sk_buff *skb,
> +					      struct net_device *dev,
>  					      struct nlattr *tb[],
>  					      struct nlattr *data[],
>  					      struct netlink_ext_ack *extack);

[Severity: Low]
This isn't a bug, but should the @changelink kernel-doc in struct
rtnl_link_ops also be updated? It still says only:

 *	@changelink: Function for changing parameters of an existing device

and doesn't mention the new skb argument.

The new @skb field in struct rtnl_newlink_params is documented as "NULL
for in-kernel creation". ipoib_new_child_link(), bond_newlink(),
vlan_newlink() and br_dev_newlink() pass params->skb straight into their
changelink implementations, for example:

	err = br_changelink(params->skb, dev, tb, data, extack);

rtnl_changelink() always passes the real request skb, so skb can only be
NULL when the call comes through one of these newlink paths.
wwan_create_default_link() in drivers/net/wwan/wwan_core.c is an existing
in-kernel initializer that leaves .skb unset. Its newlink doesn't call a
changelink, though.

None of the current changelink implementations dereference skb when it is
NULL, so nothing breaks today. However, a changelink that called
netlink_ns_capable(skb, ...) directly, rather than a NULL-tolerant helper,
would dereference NULL if it were reached this way.

Could the @changelink kernel-doc say that skb may be NULL when the
callback is called from ->newlink()?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216151816.29692-1-samsun1006219%40gmail.com
