Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283833;
	b=knqqj2CGp+hETGqdSmEJOwdpNFi8uVtBR5GpfKEdtYTtI2IqSvzSOKIpdUVkXZa2hf9q
	 mLrNvsVSk4OOiF6XljVY44lDR45ZE8RKFF6o9CfSskPUUXCO1VxEJdv9LFa+b/56KfdFu
	 ztD+itmg/C25/7kQ+uWftvZGyFOjd2lSzDGW8suS8PUuSbXdtzmVXz4oM3nGUTMU5N4pM
	 gxMrtgnC8kks7ncKwu7pB5YDo4DgmGXPi8XHrTOh4TrGOFn/XO26f93qz3OtGhObooiAl
	 vR8Np6gRxFqinOlakPLPwTC4D7imxlENV5PNCuds8+A5wwOojddA5VIue1j5OvWQeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283833;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cqQFkn7gdo04g6CUT+QuDUOilNS1xTGDgF1/T+zcrWk=;
	b=MNzKpULeNerIwZwsa3C/DhpAPikyagA7aLwMYZlZ/dymUqp92fO5R9ZZQVYm+SlHDO7+
	 9+vn1MSuq+kKwBX+RWplIfO5N0iQPHnuf3RFXfkxFNy0jxF6r9qq8n9ylX8Mx3CUg1qsA
	 L4Dtnu8ri1oq5M9dN4kWnOcJ57et02mVOqXS/MEJLYf91HHaSa/jbBDq6MJDeTUGXcviv
	 qxWdA2P0H3cZDmCy23S9yidixnP8vMjJ3buN0HbP4oosm609Ab2/Vn33Kzgzsc57Tfr1p
	 CCFTReJImC0O2Hh/KREurgXyAvzvmga5fy0NoOATSU/k5JaME83nrSAGevI07UMpTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkWHuwu2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D3E606A31F;
	Mon, 14 Dec 2026 21:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkWHuwu2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205D71F00936;
	Mon, 14 Dec 2026 21:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283832;
	bh=cqQFkn7gdo04g6CUT+QuDUOilNS1xTGDgF1/T+zcrWk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YkWHuwu2Hb4tu2FgvKQ56TPiU5ucmxL51ooLofJzijuCx4ScKcttwM9uquUvR8KBO
	 A7J0XlbP95Xv/FQ1YvmHch+DqaCrJ/XWxbaCWHuFhCcl690MMKBT/qtWMpTxyBgt6r
	 142gCCJCpa5MoyJJPvpv8zKybCawQ181IbZScFF/xcvdu041OBsBhFOPjFaasF4kjs
	 sASJONMWLGohL5ZwMfGTbQuNp0epJrH59nDgl2lxAItNEttd6ZtPnhwIuqaFbd8oMy
	 h3uwQmcnSHB7WbzWpU2p8JeK8a0cbhal0PIJpJ+bnGKn7BvdC6job5LRWoiZ97kJLK
	 gDuY7NyUpFsSQ==
Subject: Re: [PATCH net-next V6 RESEND 3/7] net/mlx5e: SHAMPO: Flush session
 on PSP mismatch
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
 sdf@fomichev.me, sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com,
 witu@nvidia.com
Date: Mon, 14 Dec 2026 21:30:30 +0000
Message-ID: <179728383064.3136.4703103439390622466@kernel.org>
In-Reply-To: <20261210195717.2766996-4-tariqt@nvidia.com>
References: <20261210195717.2766996-4-tariqt@nvidia.com>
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

- [Low] Concern: the commit message frames the patch as adding flush
  conditions ("Flush SHAMPO session on PSP status change ... or on…

--

net/mlx5e: SHAMPO: Flush session on PSP mismatch

This commit flushes the current SHAMPO HW-GRO session when a packet's
PSP status changes, or when its SPI or version differs from the
session's. PSP packets that HW did not decapsulate are now flagged by
mlx5e_accel_shampo_must_flush(). mlx5e_handle_rx_cqe_mpwrq_shampo()
then flushes them instead of merging them.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> index c974cd73644f3..f8d4b5ed9d37c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
> @@ -106,8 +106,19 @@ static inline __be32 mlx5e_psp_get_spi(struct mlx5_cqe64 *cqe)
>  static inline bool
>  mlx5e_psp_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
>  {
> -	/* PSP packets cannot be merged. */
> -	return !skb_ext_exist(skb, SKB_EXT_PSP) && !mlx5e_psp_is_rx_flow(cqe);
> +	struct psp_skb_ext *pse = skb_ext_find(skb, SKB_EXT_PSP);
> +	bool is_psp = mlx5e_psp_is_rx_flow(cqe);
> +
> +	if (likely(!is_psp && !pse))
> +		return true;
> +
> +	/* No match on PSP status change (no crypto -> crypto or vice-versa). */
> +	if (unlikely(is_psp != !!pse))
> +		return false;
> +
> +	/* No match on security parameters change. */
> +	return pse->spi == mlx5e_psp_get_spi(cqe) &&
> +		pse->version == mlx5e_psp_get_version(cqe);
>  }

[Severity: Low]
This isn't a bug, but could the commit message say more directly that
mlx5e_psp_shampo_can_merge() no longer follows the "PSP packets cannot
be merged" rule?

With this hunk, two PSP CQEs with the same SPI and version can merge.
The commit message describes the change like this:

  Flush SHAMPO session on PSP status change (no PSP -> PSP or vice-versa)
  or on SPI/version mismatch.

That reads mostly as adding flush conditions. The fact that PSP packets
can now be aggregated only comes through indirectly, in "sessions must
be terminated when security parameters change".

As far as I can tell, nothing changes at runtime with this commit.
psp.c only programs MLX5E_ACCEL_FLOW_TAG_PROTO_PSP, so
mlx5e_psp_is_decap() is never true. That means
mlx5e_accel_shampo_must_flush() returns true for every PSP CQE.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> index 6362a4e352232..b35121ccc82a1 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> @@ -2263,7 +2263,8 @@ static void mlx5e_handle_rx_cqe_mpwrq_shampo(struct mlx5e_rq *rq, struct mlx5_cq
>  
>  	data_offset = wqe_offset & (page_size - 1);
>  	page_idx = wqe_offset >> rq->mpwqe.page_shift;
> -	if (unlikely(cqe_bcnt <= ETH_ZLEN + 2 * VLAN_HLEN)) {
> +	if (unlikely(cqe_bcnt <= ETH_ZLEN + 2 * VLAN_HLEN ||
> +		     mlx5e_accel_shampo_must_flush(cqe))) {
>  		match = false;
>  		flush = true;
>  	}

Here match is set to false, so the match check is short-circuited and
mlx5e_accel_shampo_can_merge() is never called for PSP packets:

	if (*skb &&
	    !(match &&
	      mlx5e_hw_gro_skb_has_enough_space(*skb, data_bcnt, page_size) &&
	      mlx5e_accel_shampo_can_merge(*skb, cqe))) {

PSP merging only seems to start with the later patch "net/mlx5e: psp:
Decapsulate RX PSP packets in HW".

A smaller wording point is "they flush the current session and don't
open a new one". In practice, the packet is still placed in
rq->hw_gro_data->skb, and it is flushed at the end of the same
mlx5e_handle_rx_cqe_mpwrq_shampo() call:

	if (flush && rq->hw_gro_data->skb)
		mlx5e_shampo_flush_skb(rq, cqe, match);

So no later CQE can join it, and the statement holds in effect. Would
it help to make both of these points explicit in the commit message?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210195717.2766996-1-tariqt%40nvidia.com
