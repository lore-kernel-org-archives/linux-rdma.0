Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357726;
	b=RElAoQzq/lod5JvZ8h9VxkDovlEmgYe/qsXYixIozJxiAtrsgO5/y5w7e6Q9lCq0MrtA
	 BNi+ftUoaShlzWx2FtFsPjAbzWaG1CiOdAHbiOVDV9GMlCkhyPW4GVlub2ICqcqhe5BfH
	 ibIw+1KSrPVTX40i+XqMsrlHmju+XBMgZcWC+bLsEaeibh2a8wQxtvloprlsGe+EijDod
	 v8Lf6NaL9wSes1FK9CTGvcgKpD7HbXwPiFtBWYTNszbvfVcoxJSPxYdGAyzRIdtc+oWWM
	 r472Vj15DWRTGcZxY6BNE6ZucMzpZFseDU5MKVXHOxvw29vuXKCkK6DmaE6cUsogF9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uYv+lMqdH9VazULoyD9YzPDLJEA/TuUvXr++TMZo8Vo=;
	b=4HZQLbPo9GYTcOk7yiadbOALOfPDwXac57UVrPuX5Df9cUqEJALgfJUm8/7vcj/gJAdJ
	 JNayneoL9xBMpzFJvR160XuMFXj8ah27Tx2E4iKYtMpJAs7jiubWspU2Dj9ZzFucLdXIO
	 7gTQnSwHZX986u829Ip0B1C+v1WKcn2b2mvXcFYhrDp39XBEJyTW3sLhe3qhyIwXY5eaR
	 TEzXYmAooAWlR+d9N9jQG47d07zz+PjQO+JuxHE6DZtAEMuBAQwzJFwQ1/ppA2iSicmQk
	 ZIH4do7u3ozsY+4ktxb5QFr0+nCTh7fNa9MxLCL22s38u8Rvm4Pakiqg5OLKYeiUB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndeYmt4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD288606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 18:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndeYmt4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E04B1F00936;
	Tue, 15 Dec 2026 18:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357726;
	bh=uYv+lMqdH9VazULoyD9YzPDLJEA/TuUvXr++TMZo8Vo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ndeYmt4eNZybou5uYO6TY76fp+BXxk2reRGjbJBv7lKvrrde3xfRW2hEOMUS/QxXf
	 CWk7X18Q5lxAH6vGqF0A9FySlrF/DW8bUL5A6yzmmok+dzL0yRiX4AzU497onzAw8W
	 7dmbwl7xmbIDGgTOaOX5PDy+jTHhvahU9w3uvBO8szBKphYz8cZVC8N8HNCIy8eL8G
	 X0u29Fd+wnjTlqrtwPFrfUpKL9U5XeER11J6fi9j3BgkCp+cRR/PxPHizY7gpkxb1B
	 c1vyFAo1xle/QmnTVy1lMKoA+E4bHCH9jb48Rs6yyrnFFhPXfMRQ3IrYmDHB5jEc0k
	 lg+tdN7ifrrcg==
Message-ID: <sashiko-outbox-271198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 2/6] net: flow_dissector: add a GTP-U TEID
 key
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214180145.1290933-3-acassen@corp.free.fr>
References: <20261214180145.1290933-1-acassen@corp.free.fr>
 <20261214180145.1290933-3-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 18:02:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: flow_dissector: non-GTPv1 and short UDP/2152 packets
  alias TEID 0
- [Medium] net: flow_dissector: missing UDP length check in
  __skb_flow_dissect_gtpu()
- [Low] net: flow_dissector: missing GTPv1 PT bit check in
  __skb_flow_dissect_gtpu()
--

commit 5c1aa158bb443fa77c7a0bd1f49f73d6b35ea1aa
Author: Alexandre Cassen <acassen@corp.free.fr>

net: flow_dissector: add a GTP-U TEID key

This commit adds FLOW_DISSECTOR_KEY_GTPU and flow_rule_match_gtpu() to
extract the 32-bit TEID from GTPv1-U packets arriving on UDP destination
port 2152.

> diff --git a/include/net/flow_dissector.h b/include/net/flow_dissector.h
> index ced79dc8e8560..8e5ec30e204d3 100644
> --- a/include/net/flow_dissector.h
> +++ b/include/net/flow_dissector.h
> @@ -322,6 +322,14 @@ struct flow_dissector_key_ipsec {
>  	__be32 spi;
>  };
> =20
> +/**
> + * struct flow_dissector_key_gtpu - GTP-U header key
> + * @teid: tunnel endpoint identifier of a GTP-U packet
> + */
> +struct flow_dissector_key_gtpu {
> +	__be32 teid;
> +};

[Severity: Medium]
Can non-GTPv1 or truncated UDP/2152 packets alias TEID 0 here?

struct flow_dissector_key_gtpu has only teid and no presence or version
field.  When __skb_flow_dissect_gtpu() returns early, key_gtpu->teid stays
at its caller-zeroed value of 0 while dst_port 2152 is still extracted.

TEID 0 is a valid GTPv1-U TEID (used for Echo and Error Indication
messages, as in gtp1u_build_echo_msg()), so a software cls_flower rule
with zero masked TEID bits will false-match non-GTPv1 and short UDP/2152
packets.

[ ... ]

> diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
> index 1be6c739e3c71..9fb928fc59d06 100644
> --- a/net/core/flow_dissector.c
> +++ b/net/core/flow_dissector.c

[ ... ]

> @@ -273,6 +275,32 @@ static void __skb_flow_dissect_l2tpv3(const struct s=
k_buff *skb,
>  	key_l2tpv3->session_id =3D hdr->session_id;
>  }
> =20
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
> +	hdr =3D __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hd=
r);

[Severity: Medium]
Should __skb_flow_dissect_gtpu() validate hdr->udp.len against
sizeof(_hdr)?

On TC ingress, __skb_flow_dissect() runs before ip_rcv_core() and
__udp4_lib_rcv() trim Ethernet padding, without clamping hlen to the IP
length.  A short UDP datagram (udp.len < 16) in a 60-byte Ethernet frame
then populates key_gtpu->teid from out-of-datagram padding bytes.

Checking ntohs(hdr->udp.len) < sizeof(_hdr) (while allowing udp.len =3D=3D 0
for IPv6 jumbograms) would prevent reading past the UDP datagram.

> +	if (!hdr || hdr->udp.dest !=3D htons(GTP1U_PORT) ||
> +	    (hdr->gtp.flags >> 5) !=3D GTP_V1)
> +		return;

[Severity: Low]
Should this also check the GTPv1 Protocol Type (PT) bit (0x10) in
hdr->gtp.flags?

Bit 4 distinguishes GTP (PT =3D=3D 1, 8-byte header with a TEID, as in
gtp1_push_header()) from GTP-prime (PT =3D=3D 0, 6-byte header with no TEID=
).
Without checking (hdr->gtp.flags & 0x10), a version-1 PT =3D=3D 0 packet on
port 2152 populates key_gtpu->teid with sequence number and payload bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214180145.1290=
933-1-acassen@corp.free.fr?part=3D2
