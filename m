Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183685;
	b=GIFkxIZ8TiFEpi5LTbJtYx7QhibkJhYJJmQQnIPikgqR+JO44Chy7qAE33P6f3ZrdfSm
	 ucwqxxNd3NmGwbPHurjZ7d2HS67kDl2EntgRrHumzc4SjAmRG+mbMIjgPuebF0Pzd7Y1r
	 8g5456dDWn+gWth0Du49luXMxm3DCVhX/G5F/w+Egi55lfxZ2P+jZCn6PxY/Aw2Q61qC3
	 mUNsS0Q/TumlXNkOFAZFif6F3nwJi5xuFOBYfl5zHxRvUZWO1UzWMXtKbocxCFpVkKDBu
	 Y9e40jTXtwOT2un5BfEtMS0AjuLhNhalRn+9eR3TDO/hJaGbMhgZoVCJb/cYIYCAh1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183685;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QFt84uBMHnupRLNTcQXmJbHJygz5cU4MiE9u3ipxM34=;
	b=miRcX/g6BLN10v6Hi9o6UI0flftB7+jXtfFU9IdanUK2VJK5NXUkfd9U+TaJVsCJ80Oo
	 79Z3pFtJGhKAGSKM8OGX3lLGVb2MMfppclDmDA9RStM43s6oLPluJ+YjQQLlAjKC1LMOY
	 utu1EEesr/ar9zUacOX0advbhDCaK915C7Vd/TBgkpggcuauM7X1PHEWopRkzCu5Wq4I5
	 Vu7lDAEU6mQBpmetHF6hw3BY3wiU1oDy6+NhbyLxPlYtPaCRmxJzP4SMB3E+dFtkbCdQ9
	 RWEceoY0VVbLcrEgzJfqo5FWh+06UtxSZMSoOvx1620iQze1+6OVa8l5HMkgT5XLmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2WYHxj7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C81606A31D;
	Sun, 13 Dec 2026 17:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2WYHxj7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331FB1F01566;
	Sun, 13 Dec 2026 17:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183685;
	bh=QFt84uBMHnupRLNTcQXmJbHJygz5cU4MiE9u3ipxM34=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P2WYHxj71v+cj5DZyd2NMgCK7xvTCiSDoZLmabo/GoZ9zIyc9JCSIXjfLRZ4IIZDK
	 +IXpPWJH4kxzAuWjGvr7NmWCeIZQGOK75y4FG+UG3BZOkYPaB+2N31bWPuY9tsAkWm
	 p6Jj6hi79tnkFhVyQ03wioCA4s1wnABbc0WEl7knzRijkefwadU4KDVv9iCmqJR+/x
	 J25Ubrzw+nICkCXydM5y9rUJ/XMfwppISfbMYuNucRoVjUEQvWW12PqimcsnJ1QM1F
	 gCU4I4q9cVdENqt+pw62bRQmfSOR1bLiQmedxY2JaJA2uvM9+YtoHSnImaDG2Tg1zG
	 jnGw/WR9mYqgQ==
Subject: Re: [PATCH net-next v4 2/6] net: flow_dissector: add a GTP-U TEID key
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Sun, 13 Dec 2026 17:41:23 +0000
Message-ID: <179718368375.3136.15203943544416167925@kernel.org>
In-Reply-To: <20261209160921.274900-3-acassen@corp.free.fr>
References: <20261209160921.274900-3-acassen@corp.free.fr>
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

- [Low] __skb_flow_dissect_gtpu() in net/core/flow_dissector.c accepts
  any UDP packet sent to destination port 2152 as GTP-U.

--

net: flow_dissector: add a GTP-U TEID key

This commit adds a flow dissector key, FLOW_DISSECTOR_KEY_GTPU, that holds
the GTP-U TEID. The new __skb_flow_dissect_gtpu() reads the TEID from the
GTP-U header of UDP packets sent to destination port 2152. It also adds a
flow_rule_match_gtpu() helper for drivers.

> diff --git a/include/net/flow_dissector.h b/include/net/flow_dissector.h
> index ced79dc8e8560..8e5ec30e204d3 100644
> --- a/include/net/flow_dissector.h
> +++ b/include/net/flow_dissector.h
> @@ -322,6 +322,14 @@ struct flow_dissector_key_ipsec {
>  	__be32 spi;
>  };
>  
> +/**
> + * struct flow_dissector_key_gtpu - GTP-U header key
> + * @teid: tunnel endpoint identifier of a GTP-U packet
> + */
> +struct flow_dissector_key_gtpu {
> +	__be32 teid;
> +};

[ ... ]

> diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
> index 1be6c739e3c71..f6233524865af 100644
> --- a/net/core/flow_dissector.c
> +++ b/net/core/flow_dissector.c

[ ... ]

> @@ -273,6 +274,31 @@ static void __skb_flow_dissect_l2tpv3(const struct sk_buff *skb,
>  	key_l2tpv3->session_id = hdr->session_id;
>  }
>  
> +static void __skb_flow_dissect_gtpu(const struct sk_buff *skb,
> +				    struct flow_dissector *flow_dissector,
> +				    void *target_container, const void *data,
> +				    int nhoff, int hlen)
> +{
> +	struct flow_dissector_key_gtpu *key_gtpu;
> +	struct {
> +		struct udphdr udp;
> +		struct gtp1_header gtp;
> +	} *hdr, _hdr;
> +
> +	if (!dissector_uses_key(flow_dissector, FLOW_DISSECTOR_KEY_GTPU))
> +		return;
> +
> +	hdr = __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hdr);
> +	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT))
> +		return;
> +
> +	key_gtpu = skb_flow_dissector_target(flow_dissector,
> +					     FLOW_DISSECTOR_KEY_GTPU,
> +					     target_container);
> +
> +	key_gtpu->teid = hdr->gtp.tid;

[Severity: Low]
Should this check the GTPv1 header before treating hdr->gtp.tid as a TEID?

Here the only test is the UDP destination port. hdr->gtp.flags (version
and PT bits) and hdr->gtp.type are never looked at. So any UDP packet sent
to port 2152 has bytes 4-7 of its UDP payload stored in key_gtpu->teid. In
the software path, such a packet can then match a TEID rule in flower.

The kernel-doc for struct flow_dissector_key_gtpu describes the field as
the "tunnel endpoint identifier of a GTP-U packet", but the parser does
not check for that.

The in-tree GTP-U receiver checks the version before it trusts tid:

drivers/net/gtp.c:gtp1u_udp_encap_recv() {
    ...
	if ((gtp1->flags >> 5) != GTP_V1)
		return 1;
    ...
}

Other parsers in flow_dissector.c do the same kind of check. For example,
__skb_flow_dissect_gre() bails out when gre_ver > 1, and the PPPoE path
uses is_pppoe_ses_hdr_valid().

Would it make sense to add a similar (hdr->gtp.flags >> 5) == GTP_V1 check
here, and possibly a PT bit check as well?

Packets that are not sent to port 2152, or whose header read fails, leave
the TEID at zero. The later cls_flower patch in this series handles that
case: fl_set_key_gtpu() requires ip_proto UDP and an exact dst_port of 2152.
The remaining gap is a packet to port 2152 that is not GTPv1 or is
truncated.

> +}
> +

[ ... ]

> @@ -1648,6 +1674,11 @@ bool __skb_flow_dissect(const struct net *net,
>  				       data, nhoff, hlen);
>  		break;
>  
> +	case IPPROTO_UDP:
> +		__skb_flow_dissect_gtpu(skb, flow_dissector, target_container,
> +					data, nhoff, hlen);
> +		break;
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209160921.274900-1-acassen%40corp.free.fr
