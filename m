Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918983;
	b=qWjF+krAvEiI9bCKOjwDI6du17qipRzoKJJ0+OdoDnm/x8fT0KKeeHuBDI19ZoYJrpT3
	 gk3++OEZsQphgutDwCcTybe6yB+61VAkQxjShUIOxRkMKObaGdskKdOu6S91ADhDXvlMx
	 8ReBK1h0f7M39ZULRPnaNmZWg59rkjF5FIsrIS54wHgtIpblURMCNsKdexKbBQnsOQSv/
	 NY6/RgaQ3EZgQOUgtts+CHiC6VJxv4axudZUs1ms+PiooNB7v8/ND9InL0sF8eEcTptNp
	 6TgaF7FicsDxjiBdkTAgG8+Yh6peOwFQItcDoS6Mb045HZCYKYQRHeKxHH12o3yt0zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u6QEE3tIPjBeu9dA6XWbSXI+UBWtNLe4acD+LW+Nw0A=;
	b=Qf4g5XlF4+jJ9aLt+qwbCm1xTDrTAyUnfzeMURDH3ZRJNvJ/TM9nLzUWBDEW1DcXAtWM
	 Ha8C4qtjoP8iUuiAKGRg0CQPzt3dXD9i+2shmh8vQZesiTvv5bHJ9wj20PPJ2pDSUQAQy
	 yx++kzr5TrPAIHNvRHFB4+qVu67M2JCO3jL9Zi1fqoUN9JnCyXTpVIYFd9wP0RFJpQnqU
	 /zebNpgDw5rsXq+tniIl5+1vV5mv9SN4Cpucs3gtAYmA2rE4rkYDegwqytFAzfDxj+lSM
	 6cMwS1NmRld08VbZtz5fr0B0mcvooXPOH7kiaCZX7zapJg3ucMOsyMANBVxTXg8AV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1QEExbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81915606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1QEExbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C556F1F00936;
	Thu, 10 Dec 2026 16:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918982;
	bh=u6QEE3tIPjBeu9dA6XWbSXI+UBWtNLe4acD+LW+Nw0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1QEExbH+TMJaKuRTJ4CYn7OfbqHDWh9ZjQM/l8c3+e9OzjvhZkk7KP8CC72ApIGO
	 gvUdF00SPiEdBQN8HRn55uUvV9PpKoVJ/3hLYKp+oFfDk/o8yks5QwReIE044Buob4
	 5DJxAbr+Gdf2BHfRli/vS3zDz6QHc1OPTIAPkmZ81FwJB/g2kcB8mnlvtD0fVPqOwp
	 gVtCztn1fiiQ8Ux+CjxFnB39yfHrv63o7kIxPYijTOVfX4d0rNsvxh/Fsp3BcYeDkx
	 apVRvxA3+3yUAUbtEqbyhR5kOzsipFMYXaN1G2I66/a3At/1o+e75FDjn22tniS/ON
	 OsnhocdQazOiw==
Message-ID: <sashiko-outbox-261551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 2/6] net: flow_dissector: add a GTP-U TEID
 key
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209160921.274900-3-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
 <20261209160921.274900-3-acassen@corp.free.fr>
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
Date: Thu, 10 Dec 2026 16:09:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: flow_dissector: missing GTPv1-U flags check in
  __skb_flow_dissect_gtpu()
- [Medium] net: flow_dissector: missing UDP length check in
  __skb_flow_dissect_gtpu()
--

commit 61d5721df22d94a3e5ed9e54a3f25583be6ed7dc
Author: Alexandre Cassen <acassen@corp.free.fr>

net: flow_dissector: add a GTP-U TEID key

This commit adds FLOW_DISSECTOR_KEY_GTPU and flow_rule_match_gtpu() to
extract the TEID from GTP-U packets arriving on UDP destination port 2152.

> diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
> index 1be6c739e3c71..f6233524865af 100644
> --- a/net/core/flow_dissector.c
> +++ b/net/core/flow_dissector.c

[ ... ]

> @@ -273,6 +274,31 @@ static void __skb_flow_dissect_l2tpv3(const struct s=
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
> +	if (!hdr || hdr->udp.dest !=3D htons(GTP1U_PORT))
> +		return;

[Severity: Medium]
Should this check hdr->udp.len against sizeof(_hdr) before reading
hdr->gtp.tid?

__skb_flow_dissect() does not clamp hlen to the IP payload length, and TC
ingress runs before ip_rcv_core() and __udp4_lib_rcv() trim padding.  A
short UDP packet to port 2152 in a 60-byte Ethernet frame can pass
__skb_header_pointer() and populate key_gtpu->teid from trailing padding.

Rejecting ntohs(hdr->udp.len) < sizeof(_hdr) (while allowing udp.len =3D=3D=
 0
for IPv6 jumbograms) would prevent reading past the UDP datagram.

> +
> +	key_gtpu =3D skb_flow_dissector_target(flow_dissector,
> +					     FLOW_DISSECTOR_KEY_GTPU,
> +					     target_container);
> +
> +	key_gtpu->teid =3D hdr->gtp.tid;
> +}

[Severity: Medium]
Can non-GTPv1-U packets on UDP port 2152 be misclassified here because
hdr->gtp.flags is not checked?

Valid GTPv1-U headers set version 1 and PT=3D1 ((hdr->gtp.flags & 0xf0) =3D=
=3D
0x30), and gtp1u_udp_encap_recv() validates the version bits.  Without
checking hdr->gtp.flags, GTPv0 or arbitrary UDP payloads on port 2152 copy
non-TEID bytes into key_gtpu->teid and diverge from the GTP-U receiver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209160921.2749=
00-1-acassen@corp.free.fr?part=3D2
