Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935033;
	b=leKbOqTW0Xc1TtX8i6tJr9vZacaAPpTC7qQOOYG402/FdvEkRxow5C0MKmAOJMspIxzm
	 3PnqGn2tV81vc8lAv9RhQpf41XbcBUVpf4lPdTs0pX95Y6fkSq6SrM2Sn1nAWqCD9ILFN
	 Rthu03t4QhvYRJIUELhp/jSV8uQ0SCIdooA2KA++ViDjBNU0KfhnMINgkgXQmUc+124KL
	 iEUx6s07hftVyPJOmTUcYS1C3UsT8O8+DCPkx8MHYzwEQOWNlZbcecjMqEKOey9+1WDex
	 AUcbBhShaRiVx2xvQZ0qhKrYB0L8lEVS3Sms3yK/c7KsOZhGoG0o3spRjW+DrClovXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935033;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=a+ybB3a+OwbuygKdT+U/6Xzg6Rcn35ktylsmsDM6iHU=;
	b=WpmEvxSm8qZKIAz+My0vjeb/K6iMZ8PK2BNweJbgfQfe3RNhoCqnkG7/ltPHUk6x1MkC
	 7vBEXOL89BH5nZLY0mQcbnsgmwXDM6YCs0mnrMULonBJgnpVvLoi8DiB1x5PZNhBq+v+H
	 QSrBVBdZspAm+4/0e69BJ+NyuO2Paf2Fq/AI9NY+oySJm6xz8rNGnflPZ6RHFKTpY+dbV
	 Li2MeO31r4eDimqdTaVYy5FdqYLA84T6EgpPP/UAMl6RFu5BhXuKNZNe8KGiv/hq1SZ+E
	 zVfz4IpzMtwZHfOVGkbWNloDsvjoPM3uS/zO9td4Ql0S+Kz4HY3z4bFHheeOxBZnG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi+LtFzW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5293A606A68C;
	Thu, 10 Dec 2026 20:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi+LtFzW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3002E1F00A1C;
	Thu, 10 Dec 2026 20:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935032;
	bh=a+ybB3a+OwbuygKdT+U/6Xzg6Rcn35ktylsmsDM6iHU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Pi+LtFzWaSQCzOEyjATpOAnJGzybebzF+Ht3od3aGBPmTdADTC+6HhPXQjNqw/K2S
	 pOQKuhCl5eEQgqQQGZRRf6iI54/nc8PEbnPTioieG9Wlk9sW2GHNi42cGK1n0Sr2Mn
	 W7ETZrMVvowD8UQwHOXrVqZFwr+7hA5lxegPFe2uEGW8FPJzJX2NXmutNu8KNhmNX7
	 EeVnK6dYP9hNug1CBGHfDZeFOocMLfzrQrkFvCJGBt3JYF2xG3lhntagpqyHDyP4ZQ
	 URibN6Hlx72200xFndc0m8u7XFRWd/T5YvMWzuuyQi5m3eH3r2YOEK3MbJR+T+pg3r
	 P7NvecSZdHMCA==
Subject:
 Re: [PATCH net-next V5 3/7] net/mlx5e: SHAMPO: Flush session on PSP mismatch
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com, witu@nvidia.com
Date: Thu, 10 Dec 2026 20:37:10 +0000
Message-ID: <179693503074.3148.2354963743767749295@kernel.org>
In-Reply-To: <20261207203614.1309090-4-tariqt@nvidia.com>
References: <20261207203614.1309090-4-tariqt@nvidia.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 1 · High: 0 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] net/mlx5e: SHAMPO can merge HW-decapped PSP packet into SW-
  decapped skb
- [Low] The commit message for "net/mlx5e: SHAMPO: Flush session on PSP
  mismatch" describes the change as adding flush conditions.

--

net/mlx5e: SHAMPO: Flush session on PSP mismatch

This commit reworks mlx5e_psp_shampo_can_merge() so that a SHAMPO session
is flushed when the PSP status changes, when the SPI or version differ, or
when a PSP packet was not decapsulated. Otherwise, decapsulated PSP packets
with matching SPI and version are reported as mergeable.

> net/mlx5e: SHAMPO: Flush session on PSP mismatch
>
> Flush SHAMPO session on PSP status change (no PSP -> PSP or vice-versa)
> or on SPI/version mismatch. HW aggregates by 5-tuple but is unaware of
> PSP fields, so sessions must be terminated when security parameters
> change to avoid mixing packets from different PSP associations.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> index c974cd73644f3..a49655d4dae77 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> @@ -106,8 +106,23 @@ static inline __be32 mlx5e_psp_get_spi(struct mlx5_cqe64 *cqe)
>  static inline bool
>  mlx5e_psp_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
>  {
> -	/* PSP packets cannot be merged. */
> -	return !skb_ext_exist(skb, SKB_EXT_PSP) && !mlx5e_psp_is_rx_flow(cqe);
> +	struct psp_skb_ext *pse = skb_ext_find(skb, SKB_EXT_PSP);
> +	bool is_psp = mlx5e_psp_is_rx_flow(cqe);

[ ... ]

> +	/* No match on security parameters change. */
> +	return pse->spi == mlx5e_psp_get_spi(cqe) &&
> +		pse->version == mlx5e_psp_get_version(cqe);
>  }

[Severity: Critical]
Does this decap check also need to cover the session head skb, not
only the incoming CQE?

mlx5e_psp_is_decap() is only evaluated for the new CQE. Returning false
here flushes the previous session, but the non-decapsulated packet then
opens a new session in mlx5e_handle_rx_cqe_mpwrq_shampo(), and nothing
flushes that one unless HW set cqe->shampo.flush. HW is unaware of PSP
and sees an ordinary outer UDP packet, so it can leave the session
open. The "force a flush" in the comment only applies to the previous
session.

The open skb then goes through mlx5e_psp_offload_handle_rx_skb(), which
falls back to psp_dev_rcv() for SW decap. psp_dev_rcv() attaches an
SKB_EXT_PSP with the same spi and version fields the HW decap path
would produce, and skb->decrypted is set in both cases. If the next CQE
is HW-decapsulated with the same SPI and version, and HW reports
shampo.match (its inner 5-tuple matching the outer UDP 5-tuple HW saw
for the first packet), every check in mlx5e_accel_shampo_can_merge()
passes and the packet is appended to the SW-decapsulated skb.

That head skb doesn't have the layout the SHAMPO code assumes:

- psp_dev_rcv() only pulled up to the end of the PSP header before
  stripping the outer UDP and PSP headers, so after eth_type_trans()
  skb_headlen() covers just the L3 header and the inner L4 header
  sits in frags[0].
- skb_shinfo(skb)->gso_size was computed from cqe_bcnt - head_size
  before the outer UDP header, PSP header and ICV were removed.

On flush, mlx5e_shampo_update_hdr() writes the L4 length and checksum
at skb->data + fk.control.thoff on the assumption that the L4 header is
linear. For this skb that offset is at or past skb->tail, and depending
on how much tailroom was left it can land in the skb_shared_info at
skb->end. If the first packet carried inner TCP and the merged one is
UDP, mlx5e_shampo_update_fin_psh_flags() also reads a struct tcphdr
from a SHAMPO header slot that only holds a UDP header, and the
payloads of two different flows end up spliced together.

Before this patch none of this was reachable, since any skb carrying
SKB_EXT_PSP was refused as a merge target. Once the HW decap rules from
later in the series are installed, a remote peer with a valid PSP
association can trigger this by sending a packet with PSP header
extensions (so HW skips decap) followed by a regular one.

How would you like to handle this? One option is to force flush in
mlx5e_handle_rx_cqe_mpwrq_shampo() when mlx5e_psp_is_rx_flow(cqe) is
true and mlx5e_psp_is_decap(cqe) is false, so a non-decapsulated
packet never stays open as a session head. Another is to record in
rq->hw_gro_data that the head was SW-decapsulated and refuse merges
onto it here.

[Severity: Low]
Does the commit message describe what this change actually does?

Before this patch, mlx5e_psp_shampo_can_merge() returned false for every
PSP CQE and for every session whose head skb had a PSP extension. So PSP
packets were never aggregated, and packets from different PSP associations
could not be mixed.

After this patch, the function returns true when the CQE is PSP, the
session head has a PSP extension, mlx5e_psp_is_decap(cqe) is true, and
the SPI and version match. mlx5e_accel_shampo_can_merge() in en_accel.h
then allows the merge:

	return mlx5e_accel_rx_is_decrypted(cqe) == skb_is_decrypted(skb) &&
	       mlx5e_psp_shampo_can_merge(skb, cqe) &&
	       mlx5e_ktls_shampo_can_merge(cqe);

The earlier commit in this series, "net/mlx5e: SHAMPO: Check the decrypted
state for all protocols", also notes that PSP "does not merge its packets
yet".

The new SPI, version and status checks only limit a merge path that this
patch adds. As written, though, the commit message reads like a hardening
fix that adds flush conditions.

Could the message say that this patch enables HW-GRO (SHAMPO) aggregation
of decapsulated PSP packets? Could it also say that the path stays inactive
until "net/mlx5e: psp: Decapsulate RX PSP packets in HW" adds the steering
rule that sets the decap marker?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203614.1309090-1-tariqt%40nvidia.com
