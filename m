Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770160;
	b=TtoSsC7Z0Tu9lgsMiR+QLKBohv7ht9sP+Z6s40/ULvc6pKy8WBSs2nbuYHawQNOMVVl5
	 HXd6hC+qlZuPt3VE0bvc1LMrjVfUQWOdOavg3PyhNlVfjujCec0IVO3AjS5sM8DIpZAMy
	 8kN7M1H2LNRp7aMwrBXCbObPmn+19y3x2f7i6FbnA5oF3ExZ4fGexnxoLbZSeKryn35/Y
	 0tqMEmFlT8Gf84uJdTvkGqv3rcysM7mObnKPePtAVVQ89e1uHVpqWboH943IyTcR/4Pon
	 Mf+qmUmQAR6hahb4/YYHYr17OspAdEPqUB4yVUhZrjZ7dGeCaWPAh7dSh/OLsjVQm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0upQUEatU0FuZtJ7fmgYrtNJKYUbr57JpJfqKjgVzTI=;
	b=IcLcLNMVNAXWNCbZ2DkllnpYwxZ5KzHu49fy2MWyzwunuNR9p8Cx5tFa3h1fjDfsb10y
	 XrYyYUUykI++SiJfTUJTcHjeHJQ10C2kqT9coLGPRdcSQr3YgqPU4JrcNQuYL9vYnGQa7
	 r4yyb2DjFmbsGom1yVCyP2cFYs8BaLn7UhAQbVR+baw014mPSWJ1K127njmKU/mvJMk2e
	 yoI6EIwnDFs6hXscZYyHI2QF6wQcFwtCaklXhvJHMZL/awUQum0ENZuQy6LX7kvZpTK8A
	 oNNbvSSUvu/VZAadfxHkUhifMG1z4vUSvLb6SZ4juGOyQAod56tBLaigbS2sRyBHuVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvvCznIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DFE606A31D;
	Tue,  8 Dec 2026 22:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvvCznIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 315201F0092B;
	Tue,  8 Dec 2026 22:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770160;
	bh=0upQUEatU0FuZtJ7fmgYrtNJKYUbr57JpJfqKjgVzTI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LvvCznIp4WEwDUA5HaQtTOyzUVM+VEb36ZyMgjSbP8gMRB8TR1duTqcJMMb0mqDN1
	 HR6uJiUlNmpwhWuYDRjz+FlwKxbb/XZ9mffI88/ST94e9bD+QKaJBNJTVh49PqfiHe
	 KDoiEJgBwXa2fg62nBtYW9OqbX22bOLh+s7Q7rwXgalVpnWxnuXg78gndSxxYvRmfh
	 detNnCOxQmLzJasafr41ewaXxCxbje9+mkkdz2/V4VjSrMsFj3aT0o7xPEQB+pvQf1
	 /QBWd7vh3ci6r80WX05B5qG054j6+CTsU/uTBlSQPgsKWgMtuTUdRa6ik6GigMSnPz
	 2OqC4wR6+1x/g==
Message-ID: <sashiko-outbox-257633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 02/13] psp: take the psp nexthdr from the
 packet on encap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207224731.1740952-3-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-3-toddfreed@meta.com>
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
Date: Tue, 08 Dec 2026 22:49:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net/mlx5e: per-packet RCU lock/unlock in
  mlx5e_features_check()
- [Medium] net/mlx5e: OOB read past skb->tail in mlx5e_psp_l4_csum_ok()
- [Medium] psp: missing linear/ihl checks in psp_dev_encap_ok() and
  mlx5e
--

commit ccd5c457a8352c9142e03cd88314fd669b72e75e
Author: Todd Freed <toddfreed@meta.com>

psp: take the psp nexthdr from the packet on encap

This patch populates the PSP next header from the packet's IP header instead
of hardcoding TCP, adds header validation and flow-based source port
selection in psp_dev_encapsulate(), and restricts mlx5e GSO and checksum
offload for non-TCP/UDP PSP packets.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/=
net/ethernet/mellanox/mlx5/core/en_main.c
> index 8be8810659596..b761142fe8810 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -5248,6 +5248,23 @@ static netdev_features_t mlx5e_tunnel_features_che=
ck(struct mlx5e_priv *priv,
>  	return features & ~(NETIF_F_CSUM_MASK | NETIF_F_GSO_MASK);
>  }
> =20
> +/* The L4 protocol right after the IP header (and its IPv4 options), whi=
ch
> + * the PSP Tx path requires, is one the device can complete the checksum=
 of
> + */
> +static bool mlx5e_psp_l4_csum_ok(const struct sk_buff *skb)
> +{
> +	u8 proto;
> +
> +	if (skb->protocol =3D=3D htons(ETH_P_IP))
> +		proto =3D ip_hdr(skb)->protocol;
> +	else if (skb->protocol =3D=3D htons(ETH_P_IPV6))
> +		proto =3D ipv6_hdr(skb)->nexthdr;
> +	else
> +		return false;
> +
> +	return proto =3D=3D IPPROTO_TCP || proto =3D=3D IPPROTO_UDP;
> +}

[Severity: Medium]
Can mlx5e_psp_l4_csum_ok() read past skb->tail when the IP header is not in
the linear area?

validate_xmit_skb() invokes ndo_features_check() before linearizing, so a
nonlinear CHECKSUM_PARTIAL PSP skb whose linear data was shrunk to ETH_HLEN
(for example by an egress TC BPF program calling bpf_skb_adjust_room() with
BPF_ADJ_ROOM_MAC) reaches this with skb_network_header(skb) at skb->tail.
Directly dereferencing ip_hdr(skb)->protocol or ipv6_hdr(skb)->nexthdr then
reads past skb->tail into uninitialized tailroom or struct skb_shared_info
and misclassifies the protocol.

Reading the IP header with skb_header_pointer() (as gso_features_check()
does) would handle paged headers safely.

> @@ -5256,6 +5273,22 @@ netdev_features_t mlx5e_features_check(struct sk_b=
uff *skb,
> =20
>  	features =3D vlan_features_check(skb, features);
> =20
> +	/* The PSP tx path fixes up the TCP checksum of a GSO skb for the
> +	 * device, which is only valid for TCP, and the device only completes
> +	 * a TCP or UDP checksum behind the PSP header. Have the stack segment
> +	 * and checksum other skbs.
> +	 */
> +	if ((skb_is_gso(skb) || skb->ip_summed =3D=3D CHECKSUM_PARTIAL) &&
> +	    mlx5e_psp_is_offload(skb, netdev)) {

[Severity: Medium]
As reported by Bj=C3=B6rn T=C3=B6pel on v3 [1], does this add unnecessary p=
er-packet
rcu_read_lock()/rcu_read_unlock() overhead on the TX hot path for non-PSP
traffic?

Virtually every TCP and UDP TX packet has GSO or CHECKSUM_PARTIAL set, and
mlx5e_psp_is_offload() ignores netdev (never checking priv->psp) and
unconditionally enters and exits rcu_read_lock() before checking
skb->decrypted.  On CONFIG_PREEMPT_RCU kernels these are out-of-line calls
with barriers, doubling the per-packet RCU read-lock overhead on TX even on
NICs without PSP enabled.

Guarding the check on priv->psp or testing !skb->decrypted before taking
rcu_read_lock() would avoid this regression for non-PSP traffic.

[ ... ]

> diff --git a/net/psp/psp_main.c b/net/psp/psp_main.c
> index 964749a865b1c..438390f3d3427 100644
> --- a/net/psp/psp_main.c
> +++ b/net/psp/psp_main.c

[ ... ]

> @@ -270,20 +281,63 @@ static void psp_write_headers(struct net *net, stru=
ct sk_buff *skb, __be32 spi,
>  	memset(&psph->iv, 0, sizeof(psph->iv));
>  }
> =20
> -/* Encapsulate a TCP packet with PSP by adding the UDP+PSP headers and f=
illing
> - * them in.
> +/* UDP+PSP goes in at the transport header, the protocol of the IP header
> + * becomes UDP, and the PSP next header takes the protocol it had. The
> + * transport header must directly follow the IP header: IPv4 options are=
 fine,
> + * IPv6 extension headers aren't.
> + */
> +static bool psp_dev_encap_ok(const struct sk_buff *skb)
> +{
> +	u32 network_len =3D skb_network_header_len(skb);
> +
> +	/* inner headers already set up */
> +	if (skb->encapsulation)
> +		return false;
> +	/* fragments not supported for transport mode */
> +	if (skb->protocol =3D=3D htons(ETH_P_IP))
> +		return network_len =3D=3D ip_hdrlen(skb) &&
> +		       !ip_is_fragment(ip_hdr(skb));
> +	if (skb->protocol =3D=3D htons(ETH_P_IPV6))
> +		return !ipv6_ext_hdr(ipv6_hdr(skb)->nexthdr) &&
> +		       network_len =3D=3D sizeof(struct ipv6hdr);
> +	return false;
> +}
> +
> +/* Encapsulate a packet with PSP by adding the UDP+PSP headers and filli=
ng
> + * them in. The PSP next header is taken from the IP header: packets with
> + * IPv6 extension headers, or whose transport header isn't right after t=
he IP
> + * header, are refused, as are IP fragments, packets already encapsulated
> + * for a tunnel, and packets with a checksum to complete for a protocol =
other
> + * than TCP or UDP.
>   */
>  bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 sp=
i,
> -			 u8 ver, __be16 sport)
> +			 u8 ver)
>  {
>  	u32 network_len =3D skb_network_header_len(skb);
>  	u32 ethr_len =3D skb_mac_header_len(skb);
>  	u32 bufflen =3D ethr_len + network_len;
> +	__be16 sport;
> +	u8 nexthdr;
> +
> +	if (!psp_dev_encap_ok(skb))
> +		return false;
> =20
> -	if (skb->protocol !=3D htons(ETH_P_IP) &&
> -	    skb->protocol !=3D htons(ETH_P_IPV6))
> +	if (skb->protocol =3D=3D htons(ETH_P_IP))
> +		nexthdr =3D ip_hdr(skb)->protocol;
> +	else
> +		nexthdr =3D ipv6_hdr(skb)->nexthdr;

[Severity: Medium]
Can psp_dev_encap_ok() and psp_dev_encapsulate() read past skb->tail on
paged skbs, and accept truncated IPv4 headers with ihl < 5?

Neither function calls pskb_may_pull() before dereferencing ip_hdr(skb) or
ipv6_hdr(skb) and calling memmove() over ethr_len + network_len bytes.  On a
paged skb whose linear area was shrunk to ETH_HLEN (for instance by an
egress TC BPF program calling bpf_skb_adjust_room() with BPF_ADJ_ROOM_MAC),
this reads past skb->tail into uninitialized tailroom or skb_shared_info.

Separately, psp_dev_encap_ok() checks network_len =3D=3D ip_hdrlen(skb) wit=
hout
requiring ip_hdrlen(skb) >=3D sizeof(struct iphdr).  If an egress pipeline
using commit "net/sched: add act_psp for psp transport mode" and act_pedit
sets ihl =3D 2 on a CHECKSUM_PARTIAL skb with csum_start =3D ETH_HLEN + 8
(which validate_xmit_skb() assigns to transport_header), psp_dev_encap_ok()
passes and psp_dev_encapsulate() calls ip_fast_csum() with ihl < 5 and
overwrites bytes ip_hdrlen..19 of the IPv4 header with the UDP+PSP header.

Pulling the L2+L3 headers with pskb_may_pull() and requiring
ip_hdrlen(skb) >=3D sizeof(struct iphdr) would prevent both issues.

[1] https://lore.kernel.org/r/87h5h3irxp.fsf@all.your.base.are.belong.to.us

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com?part=3D2
