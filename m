Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762320;
	b=XMossf8radyvCtX57y+u82KhxN3pI0HH9QBd3Q9HV2PvJJWYFM46aAsIzYNrlkP9WnAx
	 5YbnUqWPTFEIDOZYtg/BjDMSwXGn1i7iWBQXK/4HHFSXACk9AQCyRQpBc0m/VRKrHRnO/
	 f6LVbvkqEImEZf/DT2n6Te7kgiYr34KlyNncMD/rNRPMeXNj7rdTyOkScbt6RTGOIeYjw
	 7quySpRYHVFd2Hs4iXR4Am5xD/7J9sXMmaxcSnXIljcc20SO9YbK5bG62macLz8JoLSSc
	 h8gNRAl8+rNtGNqsOI0GRKjrPDlfUbVEZ/krifN/K1Z/Tk4B3Am7+EuFnzSt0yJkBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZpfYP3cRXwxkAayAI5i+PmJHUXLi49IzVkiK/LsYw5M=;
	b=sOorx1Zf+D80yBVF4OW81UZT/A0Fm0iuEckCEGdqzWDhEHnzL7C1NQWv5w79H7MhCvyr
	 T4zUe9ZWeHY5y3KgfihJ63Ush6vyCLwemMYJieboKjqheIDgSO7TgaPmJNoTKlNs0KGVI
	 Cj2ZGPo+AOmwLYIr1JjltPHrR4nUlLaesjdgxucnufghbnCZuourGn1DbjUtbQaadQ3FS
	 7gJtVsQRfgBZuo6dv30npgpaiSyBOgize4/vdOcqvmCGeyyAaYzDk1rZ8H+h3AW4NlgTJ
	 Qs7NfTbqeqwQyZkHMcVHbdroUXuvNDHg62W48qm5g1NS4nhVph0zOJCNOfswuyQj8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3m2ZDn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C697E606A334
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 20:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3m2ZDn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FFBC1F00A11;
	Tue,  8 Dec 2026 20:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762320;
	bh=ZpfYP3cRXwxkAayAI5i+PmJHUXLi49IzVkiK/LsYw5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3m2ZDn6ipNzCZxG6WU3AS3/idLGNsgh4XuvVsytsTH5X0qw/RTH+DT22wHOAbiHN
	 mKpsZTt2IeHGpSLQMtGZWJFPDJHZ6re0RQ5jci/LvljUn8p70VaRB0NcNCzc604dfq
	 kMXlukN4K6H0JsWBNEZ0TVhL9Hbnu1x8Vg727mssSW3glFxR5294EGInghMVoqkTD7
	 uWZ7IIww1L1lRzEnO3UTeR1nfLyhXN71uW71bNjxg9xIAwLgiYiWSm2uOVjmGTlyhp
	 t8UBLoqoemzQHrpsnFaNubm34EDI5wpcVyVM4kyT6S9uFcVxAaac36LvLaDGh9SOR/
	 Qk0G9grnb+g1w==
Message-ID: <sashiko-outbox-257434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V5 3/7] net/mlx5e: SHAMPO: Flush session on PSP
 mismatch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207203614.1309090-4-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
 <20261207203614.1309090-4-tariqt@nvidia.com>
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
Date: Tue, 08 Dec 2026 20:38:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] net/mlx5e: SHAMPO can merge HW-decapped PSP packet into
  SW-decapped skb
--

commit 1206bfd6fa8f96b043c37d85736acf8a2dbd45d4
Author: Cosmin Ratiu <cratiu@nvidia.com>

net/mlx5e: SHAMPO: Flush session on PSP mismatch

This commit updates mlx5e_psp_shampo_can_merge() to allow SHAMPO merging
for HW-decapsulated PSP packets that share the same SPI and version, while
flushing on PSP status changes, parameter mismatches, or non-decapsulated
PSP packets.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h =
b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> index c974cd73644f3..a49655d4dae77 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> @@ -106,8 +106,23 @@ static inline __be32 mlx5e_psp_get_spi(struct mlx5_c=
qe64 *cqe)
>  static inline bool
>  mlx5e_psp_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
>  {
> -	/* PSP packets cannot be merged. */
> -	return !skb_ext_exist(skb, SKB_EXT_PSP) && !mlx5e_psp_is_rx_flow(cqe);
> +	struct psp_skb_ext *pse =3D skb_ext_find(skb, SKB_EXT_PSP);
> +	bool is_psp =3D mlx5e_psp_is_rx_flow(cqe);
> +
> +	if (likely(!is_psp && !pse))
> +		return true;
> +
> +	/* No match on PSP status change (no crypto -> crypto or vice-versa). */
> +	if (unlikely(is_psp !=3D !!pse))
> +		return false;
> +
> +	/* Non-decapsulated packets can't be merged, force a flush. */
> +	if (unlikely(!mlx5e_psp_is_decap(cqe)))
> +		return false;
> +
> +	/* No match on security parameters change. */
> +	return pse->spi =3D=3D mlx5e_psp_get_spi(cqe) &&
> +		pse->version =3D=3D mlx5e_psp_get_version(cqe);
>  }
> =20
>  bool mlx5e_psp_offload_handle_rx_skb(struct net_device *netdev, struct s=
k_buff *skb,

[Severity: Critical]
Can a HW-decapsulated PSP packet still merge into an open SHAMPO session
started by a SW-decapsulated PSP packet?

mlx5e_psp_shampo_can_merge() only checks mlx5e_psp_is_decap(cqe) on the
incoming CQE, and mlx5e_handle_rx_cqe_mpwrq_shampo() does not force a
flush when a non-decapsulated PSP packet opens a new session.

When a non-decapsulated PSP packet (for example, with header extensions)
opens a session with cqe->shampo.flush cleared, psp_dev_rcv() decapsulates
it in software, attaches SKB_EXT_PSP just like HW decap, and leaves the
inner L4 header in frags[0] with skb_headlen(skb) equal to l3_hlen.

If the next packet is a HW-decapsulated PSP packet with the same SPI and
version whose inner UDP 5-tuple matches the first packet's outer UDP
5-tuple, mlx5e_psp_shampo_can_merge() sees matching SKB_EXT_PSP metadata
and mlx5e_psp_is_decap(cqe) =3D=3D true, and allows the merge.

On flush, mlx5e_shampo_update_hdr() writes the L4 header at
skb->data + fk.control.thoff assuming linear data, which writes past
skb->tail into struct skb_shared_info (or adjacent slab memory with IPv6
extension headers), while gso_size retains the pre-SW-decap length.

Forcing flush for non-decapsulated PSP packets in
mlx5e_handle_rx_cqe_mpwrq_shampo(), or tracking non-decap state in
rq->hw_gro_data for mlx5e_psp_shampo_can_merge(), would prevent merging
onto a SW-decapsulated skb.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207203614.1309=
090-1-tariqt@nvidia.com?part=3D3
