Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357727;
	b=oY8praQ4fU4wN6t1K+H06r+/OV9dVJXn27wwQr6ur4CfzU39jhM9BQdfLx8Yy8eIWZ9X
	 reGofVst4zE5IxvMnnTVe35A73jJc0f8TcHRE1YI/1aX/K/55z9jAwI3nw0VBL1e1DMDh
	 6EYT3P/jhXnG9Z+10/JbmTLRf5deAFrQ2Go8c6LnmvkZdXjhMTMQ+5LUuD4er8IARw8EU
	 glj4aBiOFlbaJzrq5sMp22WRnGlHNE9oi3hmAdYRa10r56Zbi6eGlmcks448xWIARAb8F
	 dtLYfYxvpQVFlhtTfgcugusTle3XjOyZ6+WyMAp54Zmv8nivWpeitsC/BImzWq6YNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+yFFu9QVmJNO7eHtG+81SprTA8yyrx+0mu+FxNJQMhk=;
	b=OtVcmVm/h0TVTw9ZEsn5dcHQevLlH6mlkuqAKZssiwpdoilKw/aKD296sW3nSLKJ5T/6
	 LGZGg0JzlqHLQFw6EIcZ5FY87KENICv4g1UkFpOxg9knTZxcQq0KTjG0B5BIBjB1ZQsuo
	 U/krGdZ+WHmgyiowmx0EA3MlBy5uUs34X7hGBIqK8FKBamp6G4hLWDBgo9nYlk0YrlqxL
	 WxOcIHN1oHksPxXgyMKFeuXdHzzd0x6ka4DFD3Lb3v/dfboLtljWTfvYVCaOtg+vxjYR8
	 1vlv619Bu8XMEyYznKoRR5ACnYJcl0ow9W/xESQd88ODatPfMKWpgUpKRsnE6mSnlWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpUxNBAC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EECE606A321
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 18:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpUxNBAC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F021F01564;
	Tue, 15 Dec 2026 18:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357727;
	bh=+yFFu9QVmJNO7eHtG+81SprTA8yyrx+0mu+FxNJQMhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JpUxNBACxq5ohUogzqx6k+1qstiQgZ7X31f8otv8gSS1Bk6mlK75SO5icgmHXu4aU
	 rXBBVhhlIQ2q34VLnC4Cadt8r1PiZGgAtXOo+INac5vIQoNdIx2SW0n4bxNyueXqM/
	 IXKoAMCbYRiJpvWi/OdfKBOVBFx/cqPxjOwq68XdJxVnZOXQJczu9B8QWCB4qwfos9
	 ITCA4w3muyctaW6m7v1CuJ23C2kkNYbYZsX5uspkdt/5PjffQavE96/73lHcv8MN06
	 EpIxpjG/Bl8KkaQKnbuv6q6DtRUlj2Cz6yXhx6k8WWzcmEqwl0llWuS2GF2KrGms0z
	 gVwmflHidINNg==
Message-ID: <sashiko-outbox-271199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 3/6] net/sched: cls_flower: match the GTP-U
 TEID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214180145.1290933-4-acassen@corp.free.fr>
References: <20261214180145.1290933-1-acassen@corp.free.fr>
 <20261214180145.1290933-4-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 18:02:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/sched: cls_flower: non-GTPv1/short UDP/2152 packets
  falsely match TEID 0
--

commit 2eba992bacdd0cdf03b07d4c09f206bbd9c0aee9
Author: Alexandre Cassen <acassen@corp.free.fr>

net/sched: cls_flower: match the GTP-U TEID

This commit adds the TCA_FLOWER_KEY_GTPU_TEID and
TCA_FLOWER_KEY_GTPU_TEID_MASK flower classifier attributes to match the
GTP-U TEID on UDP destination port 2152, along with the corresponding tc
netlink YAML specification entries.

> diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
> index 23eba4a00a947..e2cc4d624f74e 100644
> --- a/net/sched/cls_flower.c
> +++ b/net/sched/cls_flower.c

[ ... ]

> @@ -843,6 +846,25 @@ static int fl_set_key_spi(struct nlattr **tb, struct=
 fl_flow_key *key,
>  	return 0;
>  }
> =20
> +static int fl_set_key_gtpu(struct nlattr **tb, struct fl_flow_key *key,
> +			   struct fl_flow_key *mask,
> +			   struct netlink_ext_ack *extack)
> +{
> +	/* Any other packet reads a TEID of zero */
> +	if (key->basic.ip_proto !=3D IPPROTO_UDP ||
> +	    key->tp.dst !=3D htons(GTP1U_PORT) ||
> +	    mask->tp.dst !=3D htons(U16_MAX)) {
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

[Severity: Medium]
Can non-GTPv1 or truncated UDP packets sent to destination port 2152 still
match a flower rule covering TEID 0?

In fl_classify(), fl_clear_masked_range() zeroes skb_key.gtpu.teid before
calling skb_flow_dissect().  When __skb_flow_dissect_gtpu() encounters a
UDP/2152 packet with fewer than 8 bytes of payload or a version other than
GTP_V1, it returns early without writing key_gtpu->teid:

net/core/flow_dissector.c:__skb_flow_dissect_gtpu() {
    ...
	hdr =3D __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hdr);
	if (!hdr || hdr->udp.dest !=3D htons(GTP1U_PORT) ||
	    (hdr->gtp.flags >> 5) !=3D GTP_V1)
		return;
    ...
}

__skb_flow_dissect_ports() still populates skb_key.tp.dst with 2152, so
fl_mask_lookup() sees UDP port 2152 with gtpu.teid 0.  Such packets then
falsely match any rule whose masked gtpu_teid block includes zero (for
example 0x00000000/0xc0000000), applying the rule's action to them.

Tracking whether a valid GTPv1-U header was dissected in
struct flow_dissector_key_gtpu (or matching on a version/present bit)
would prevent these false matches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214180145.1290=
933-1-acassen@corp.free.fr?part=3D3
