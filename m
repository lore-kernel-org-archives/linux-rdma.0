Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465723;
	b=yvblC45zuBS8T6VeDUJPOWwVSwu41H0I5/liwq5+AG70+iJlmdA9gU1t+Kzyi1i/Qi8y
	 etLR7wGJFFIf3aotUSy98nc1rS6DmBAjsaxHILZtdE6g488YF0Me9psuSaO1wSomQo9q2
	 68P6mbRxgMbIZkzdZePaqjbiNWWCKRspNGgFEb2EesA3YHTXQF3LdhZbkAceb03ahFjwR
	 oSY0S4TceHFbySq5gUX9Ziq17iCtodE1sce6E8ZC5mqXpiIXJfCO+3VePqgBxBp9LGRcc
	 53k/Gur2dDFKYDpb1tegJXr1NimrY3p/zhnYA0f67KWRd3vvEClGlu0enZ5PaR3biKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465723;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eVLYPA7HzJoTiYXrJs2mESh6N3hiEsYjcDjneK1Ylh0=;
	b=kUNAqa3H9vZb2CYOpdYnFJ4R5SQYzlp4T0nElz5DrDYezadNCkfSiLWj3ZwWNHzTYabj
	 HwxODqNStkxthPKoU+7MtlMe7xmEro4bz8IPIlzdNHMjGmXN2DLXjsIR+4lViuB/fZxVO
	 rhuDLZLuwoXdkzBy2/fJ6BdcnZaJjBBwURUgDFjPZfcxn3QFltT3Oq5P0jgBqcj3EOjGM
	 Kbst5+J5YnciOFGTID9XOpFiFUkJruQ6gVG7ylJYw33J7ocGzhCY2OuKZzEXeq/esxLvo
	 fM1laPta3/S+264NSLrRB4/ErW1l3PZpzj6xM1t8Eir+BNhrbu225tFs82gXnvAtQcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTPXktlK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6B7606A321;
	Thu, 17 Dec 2026 00:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTPXktlK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEB431F01564;
	Thu, 17 Dec 2026 00:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465723;
	bh=eVLYPA7HzJoTiYXrJs2mESh6N3hiEsYjcDjneK1Ylh0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CTPXktlKCG9pvoIVZ7tfdq1zgI2AA1MCB/qpATfa5FfiH1teTlopz9WHwWDp3cFZR
	 Inkk6pZfDQUErcmi0bQ7Kex53d2hImgwYQBM8vOfYuvZ4XGAiOX+3IM/rDdXiE1ioU
	 tlpWaMnoCa1xdau7xh38vrYRXl8E3UAYn66paXjzlyXBFUgd8lvmuGVp1Of9oy6PBz
	 mbkWHK4iQVn8p9OaMOHDl8q5fexKHS7D0dXPq3N46OtACl+H2/mBwcGCvKhmYxdL1p
	 aQhE1dypNGc6TGUf0KoqS8Dz5GanSU/FPrlVJPq0vLRDhq6XVp5fnD2hFaQ7WfD281
	 Dfi//7kjbQ+SQ==
Subject:
 Re: [PATCH net-next v5 3/6] net/sched: cls_flower: match the GTP-U TEID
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
Date: Thu, 17 Dec 2026 00:02:01 +0000
Message-ID: <179746572129.3147.14909368961286671677@kernel.org>
In-Reply-To: <20261214180145.1290933-4-acassen@corp.free.fr>
References: <20261214180145.1290933-4-acassen@corp.free.fr>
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

- [Low] The new gtpu_teid key cannot tell 'a GTPv1-U header was parsed
  and its TEID is 0' apart from 'no GTP-U header was parsed'.

--

net/sched: cls_flower: match the GTP-U TEID

This commit adds a flower key for the GTP-U TEID, with an optional mask,
so that a single rule can match a block of TEIDs. A TEID match is only
accepted when the rule also matches ip_proto udp and an exact UDP
destination port of 2152.

> diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
> index 23eba4a00a947..e2cc4d624f74e 100644
> --- a/net/sched/cls_flower.c
> +++ b/net/sched/cls_flower.c

[ ... ]

> @@ -843,6 +846,25 @@ static int fl_set_key_spi(struct nlattr **tb, struct fl_flow_key *key,
>  	return 0;
>  }
>  
> +static int fl_set_key_gtpu(struct nlattr **tb, struct fl_flow_key *key,
> +			   struct fl_flow_key *mask,
> +			   struct netlink_ext_ack *extack)
> +{
> +	/* Any other packet reads a TEID of zero */
> +	if (key->basic.ip_proto != IPPROTO_UDP ||
> +	    key->tp.dst != htons(GTP1U_PORT) ||
> +	    mask->tp.dst != htons(U16_MAX)) {

[Severity: Low]
Is the port 2152 requirement enough to tell a parsed TEID of 0 apart from
a packet where no GTPv1-U header was parsed?

fl_classify() zeroes the skb key before dissection. For UDP,
__skb_flow_dissect_gtpu() in net/core/flow_dissector.c then returns
without writing key_gtpu->teid in these cases:

net/core/flow_dissector.c:__skb_flow_dissect_gtpu() {
    ...
	hdr = __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hdr);
	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
	    (hdr->gtp.flags >> 5) != GTP_V1)
		return;
    ...
}

So a UDP packet to port 2152 with fewer than 8 bytes of payload, or with
GTP version bits other than 1 (GTPv0, GTPv2, GTP' or garbage), still
passes the required dst_port match and is classified with TEID 0.

When a BPF flow dissector is attached, __skb_flow_dissect() returns after
__skb_flow_bpf_to_target(). That never fills FLOW_DISSECTOR_KEY_GTPU, so
in that case every UDP/2152 packet reads TEID 0.

Any rule whose TEID/mask block contains 0, such as gtpu_teid 0/0xf00,
would then match these packets. Flower has no "GTP-U header present"
indicator, so userspace can't exclude them.

The commit message says:

  "It requires UDP destination port 2152, as spi requires ESP or AH. Any
   other packet reads a TEID of zero and would match a block holding
   zero."

This seems to cover only packets on other ports. Packets on port 2152
without a valid GTPv1 header behave the same way.

The companion commit "net: flow_dissector: add a GTP-U TEID key" says
that a header with another GTP version is "ignored". For a block that
contains 0, wouldn't such headers match it instead?

The selftest in "selftests: forwarding: tc_flower: test the GTP-U TEID
key" checks the other-version case only against block 256/0xf00. That
block doesn't contain 0, so the test would not catch this.

Could the commit messages describe this, or could the key record whether
a GTPv1-U header was actually parsed?

> +		NL_SET_ERR_MSG(extack,
> +			       "GTP-U TEID requires UDP destination port 2152");
> +		return -EINVAL;
> +	}
> +
> +	fl_set_key_val(tb, &key->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID,
> +		       &mask->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID_MASK,
> +		       sizeof(key->gtpu.teid));
> +	return 0;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214180145.1290933-1-acassen%40corp.free.fr
