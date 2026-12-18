Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588606;
	b=cUafwQrZ/PgNt87/T/oq/u3LaiGS8bYczyVviP7Hh6mvfhv4uOy/uTIcBE9Y2N4q13gD
	 536iS5JMoUeehpmTekB4SBxQqJqTzw4+5mghDCcPi0toCVQVnuTKOlRZ3fp0qXME7XSeg
	 +u490lc8rkroIqlx91irmc1HgKfXpXFVXssCNBAP4kqytKqSD/6zuFwUeVtRUewsFlCC0
	 bLgeuzJdHDmBNaiWODitT4Lt3Zt1+0ZJ/SM7N8by1TjLNi2R2YSsug+CEGfLkDJ5XdnXH
	 N1Perh+LD8/MqL7+5ZNL4wv9XuQX4me/SSG2kGfJXdrhTs5h5A7jDqSUVLcHbnCrW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CwFbtXNxHO21WLULoOMvj59aEoC/fIjckG3Kne3ef8I=;
	b=OWyNpnKxIPxD2NHeYjMd1HVbnCnK5nG4XjZOAQ54DRX85bhzs6DV+tXTj0UjTjehJdj+
	 damRE5gfzJK6ZrPey/n96Wqx5GnOptjVrwSL5oWSd2uDXFiwOTaaihPRzF5qkw2rfHrF2
	 n9wYH7C3nj95Y2L2ZJ3Yihk+QQwpoGJIjB7e+UVzUo7VbYRmzhVxgM1+TDAB3KPMQgmwC
	 atHagHynHk3dHFe9xj5j8aldgTJs2zzx66DASAZ2qKYXLKJzwTw3N+C/14LzOaq5Op4UT
	 a2gWy45ofhhRSu40nGxdo4wkgkeXKUKeG2eUdkk95jjxBamXJNuYFE5UfHifQ6Syo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrbXLeac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA01606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 10:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrbXLeac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E4E1F000DB;
	Fri, 18 Dec 2026 10:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588606;
	bh=CwFbtXNxHO21WLULoOMvj59aEoC/fIjckG3Kne3ef8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nrbXLeaciQdI4DXEZAOajlI3zE8jbM6rAq+0XG6ft69tp087WUkTh8ERXOxqxoyaT
	 J1zJM8Bk6mr+nWVGTwu6teHg1nozIcRR/fauUGHU+3B/FI5Hdb6jMePLex6gbKSl+e
	 9MX39a1PaB5/xQeWtenzVzv8+EdXfHWhvnXuk8EFwSh6M2sIECDfMGAW1r3u2Ellgr
	 ncsbep5K2ek0figgJHElS+QNPahrndz6KC3UdTqcfqZi+cRarw8pHYWUcQ+omil0SD
	 o4RrKl7pRAlFPYE8lC9axa/ACcNAo5rDtm2KYyR2Mz8cpTkRFN8b8QwZSYwCSIlkOY
	 hv4oJl1KgWzHw==
Message-ID: <sashiko-outbox-277265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 4/7] net/sched: cls_flower: match the GTP-U
 TEID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217100953.1155893-5-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
 <20261217100953.1155893-5-acassen@corp.free.fr>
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
Date: Fri, 18 Dec 2026 10:10:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: flow_dissector: missing UDP length check in
  __skb_flow_dissect_gtpu()
--

commit df98a5c7b8cb3a6274c555708f62aac8b9cf44ed
Author: Alexandre Cassen <acassen@corp.free.fr>

net/sched: cls_flower: match the GTP-U TEID

This commit adds TCA_FLOWER_KEY_GTPU_TEID and TCA_FLOWER_KEY_GTPU_TEID_MASK
to cls_flower so rules can match masked GTP-U TEID values on UDP destination
port 2152, along with the corresponding netlink spec entries.

> diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
> index 23eba4a00a947..0c7c1c2d6966f 100644
> --- a/net/sched/cls_flower.c
> +++ b/net/sched/cls_flower.c

[ ... ]

> @@ -843,6 +847,28 @@ static int fl_set_key_spi(struct nlattr **tb, struct=
 fl_flow_key *key,
>  	return 0;
>  }
> =20
> +static int fl_set_key_gtpu(struct nlattr **tb, struct fl_flow_key *key,
> +			   struct fl_flow_key *mask,
> +			   struct netlink_ext_ack *extack)
> +{
> +	if (key->basic.ip_proto !=3D IPPROTO_UDP ||
> +	    key->tp.dst !=3D htons(GTP1U_PORT) ||
> +	    mask->tp.dst !=3D htons(U16_MAX)) {
> +		NL_SET_ERR_MSG(extack,
> +			       "GTP-U TEID requires UDP destination port 2152");
> +		return -EINVAL;
> +	}
> +
> +	/* A packet without a GTP-U header reads a TEID of zero */
> +	key->gtpu.version =3D GTP_V1;
> +	mask->gtpu.version =3D U8_MAX;
> +
> +	fl_set_key_val(tb, &key->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID,
> +		       &mask->gtpu.teid, TCA_FLOWER_KEY_GTPU_TEID_MASK,
> +		       sizeof(key->gtpu.teid));
> +	return 0;
> +}

[Severity: Medium]
Can a short UDP packet forge a GTP-U header and match a gtpu_teid rule?

fl_set_key_gtpu() relies on __skb_flow_dissect_gtpu() (introduced in commit
"net: flow_dissector: add a GTP-U TEID key") leaving key->gtpu.version zero
when no GTP-U header is present.  However, __skb_flow_dissect_gtpu() only
checks the skb length and destination port, not hdr->udp.len:

net/core/flow_dissector.c:__skb_flow_dissect_gtpu() {
	...
	hdr =3D __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hdr);
	if (!hdr || hdr->udp.dest !=3D htons(GTP1U_PORT))
		return;
	...
}

A remote peer can send an IP packet to UDP port 2152 with udp.len =3D=3D 8
followed by 8 trailing IP payload bytes carrying flags 0x30 (GTP_V1) and a
forged TEID.  __skb_flow_dissect_gtpu() reads those trailing bytes and
matches the rule, while __udp4_lib_rcv() later trims the skb to udp.len.

Validating ntohs(hdr->udp.len) >=3D sizeof(_hdr) in __skb_flow_dissect_gtpu=
()
(accounting for IPv6 jumbograms where udp.len is 0 if applicable) would
prevent reading past the UDP payload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100953.1155=
893-1-acassen@corp.free.fr?part=3D4
