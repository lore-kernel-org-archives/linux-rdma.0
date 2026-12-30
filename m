Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641416;
	b=b0+0hy7eJhWuvmuR5Aw+UeL7lHqLd09zJYDVwhF3XrSYp8+WPOrMfyk/ZdlIe/UD7saF
	 J0O0vF/CrokH4T+V8NU16NLrrmDLm/2ybUMn6qddMNWqJ1OVDao3On3Fn+kt/ryQIq0bN
	 BQEG7WofTuClqyYEtrKpnlcSp/IteH9qM/aZRwc1FmM75YBK1SJHuU4MJMMqeRHZi0hoU
	 MKw685Qa6EVsYqJo2XfUdLlQLj/BCv0i4qFZPjrtdl3xTl+Z6LyDU+1asrbd6/Fy66a2L
	 1aGVcIz4rgAi5uFi4OMNDWDzO1HbmaK4APBdmuJpjmT2K+r/YwPAJ5DnbpvNlbRuHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641416;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=arzbvaPjxDO9jhG/ZGKOe6UbO+9z2IaOpfyTyurM92M=;
	b=CyoreWk3z5+5NWKdHRdimiIdkYUCAUprHpZOEj+ZiKMwrOml3qHW/oWSp1P4OrkkPnhW
	 yURv7b0P5hvPqHYeVsSQvKgE3xsZBrnLTvp/TdhHs29+1cCk2pmZVah2cWKwqTg6T5TpG
	 w56WvImdsXyCh4ekyb5JROYXzi98iZ16hUl+DBuz7mVSrh5qNO3p/1pYOQwbaEuzatUha
	 mvbsM4UMEGODMZPzVgtK89pVwqXvw84wic6NAinIiQo/vAmCsWqVmDFiljgJxcqd69HZr
	 HvXo2Km6mG6aJABtLjHsYc/Odj1px8xAF9bJB8ZniOJMvEFOvmrk39XSRZK8j7ncFzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLjJqaDu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E847606A685;
	Wed, 30 Dec 2026 14:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLjJqaDu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1271F000D9;
	Wed, 30 Dec 2026 14:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641415;
	bh=arzbvaPjxDO9jhG/ZGKOe6UbO+9z2IaOpfyTyurM92M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nLjJqaDuJ06/IHMEJKcNwy8kbRcU8BtnS8QUsnGxunBs3b9mlo4hypaMNJkcgOBXw
	 9LmQyClhMo+scLNacW/ieTfavWzKWhah2VTR4XPtWD+UJtkG3DuXIf9GKv6Qtq6BcF
	 hMObkzN6pI+jmAM03GUjpcYcgLrlvJydfWIh406QuqIbl1QrxAfluPQ3S11/CHZxud
	 Nc1hxRasFAhn8LpbGAm+44ziFy93mZ/kBlF4IIOglulZ+Ce4r3Qf8nLDG/shRGW+ML
	 /IOHqqttXFX0i2XpWXfwUgc8ht9d0oJ3vA5cDTCUpXXEqYxz8y8+iaGIfAEmRGmHHg
	 pIMKL17FMMXAQ==
Subject: Re: [PATCH net v3 2/2] net/mlx5e: IPsec, fix oops on xmit with the SA
 of another device
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, cjubran@nvidia.com, willemb@google.com,
 jarod@redhat.com, jv@jvosburgh.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Wed, 30 Dec 2026 14:36:54 +0000
Message-ID: <179864141400.2435140.11931123321976749807@kernel.org>
In-Reply-To: <20261228143421.2496980-3-acassen@corp.free.fr>
References: <20261228143421.2496980-3-acassen@corp.free.fr>
X-sashiko-severity: High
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

Critical: 0 (1) · High: 2 (3) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] A TC-redirected packet carrying another device's SA can still
  oops in mlx5e_ipsec_handle_tx_skb(), the function this patch sets out…

Confirmed issues, not fixed yet:
- [High] The patch replaces the oops with silent cleartext transmission
  of traffic that IPsec policy requires to be encrypted.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  mlx5e_ipsec_remove_trailer() (ipsec_rxtx.c:47-73) writes through stale…
- [High] This problem wasn't introduced by this patch, but the same
  invalid cast can oops in at least two other drivers.
- [High] This problem wasn't introduced by this patch, but a bonding
  failover can also free an mlx5 SA entry under the RX path.
- [High] This problem wasn't introduced by this patch, but
  mlx5e_ipsec_set_iv_esn() (ipsec_rxtx.c:153-173) can write an IV with…
- [Medium] This problem wasn't introduced by this patch, but the same
  redirected packet produces an inconsistent WQE on an mlx5 netdev whose…

--

net/mlx5e: IPsec, fix oops on xmit with the SA of another device

This commit removes the set_iv_op callback from the mlx5 SA entry and tests
XFRM_STATE_ESN on the xfrm state in the TX path instead. The TX path then no
longer dereferences x->xso.offload_handle, which can belong to another device
after a TC redirect or can be stale after a bonding failover.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr [1]
Link: https://lore.kernel.org/netdev/6ede0306-4e26-4f5f-815f-bb50294159b1@corp.free.fr/ [2]

> TX data-path casts the handle of the SA in the secpath to an mlx5
> SA entry and calls its set_iv_op. xfrm sets XFRM_XMIT on a packet at
> the bonding device of an offloaded SA. validate_xmit_xfrm() returns a
> packet with this flag as it is, on any device. A TC egress filter of
> the active slave can then redirect the packet to an mlx5 netdev.

[Severity: High]
This is a pre-existing issue, but can the same redirect also oops in the
cxgb4 and cn10k drivers?

ch_ipsec_xmit() in chcr_ipsec.c only checks that the handle is non-zero
before casting it:

	if (!x->xso.offload_handle)
		return NETDEV_TX_BUSY;

	sa_entry = (struct ipsec_sa_entry *)x->xso.offload_handle;

calc_tx_sec_flits() then reads sa_entry->kctx_len. Redirecting the packet
from the reproducer to a cxgb4 netdev with ch_ipsec loaded would dereference
the netdevsim handle value there.

cn10k_ipsec_transmit() in cn10k_ipsec.c has a similar pattern:

	sa_info = (struct qmem *)x->xso.offload_handle;
	if (!sa_info)
		goto drop;
	...
	inst.cptr = sa_info->iova;

This is reachable on a cn10k netdev with IPsec offload enabled while a cn10k
SA exists.

Both drivers need their SA entry on TX, so the approach used here for mlx5
does not carry over. Would they need an ownership check, or the drop in
validate_xmit_xfrm()? Could the commit message mention that they remain
exposed?

> A bonding failover also frees the mlx5 SA entry while the old slave
> can still have packets of this SA in its queue.

[Severity: High]
This isn't a bug introduced by this patch, but can the same failover also
free the SA entry under the mlx5 RX path?

bond_ipsec_del_sa_all() in bond_main.c calls the slave's
xdo_dev_state_delete() and then xdo_dev_state_free() with no RCU grace period
in between. mlx5e_xfrm_free_state() in ipsec.c ends with a plain
kfree(sa_entry).

RX CPU
mlx5e_ipsec_offload_handle_rx_skb()
    rcu_read_lock();
    sa_entry = xa_load(&ipsec->sadb, sa_handle);

Failover CPU
bond_ipsec_del_sa_all()
    mlx5e_xfrm_del_state()
        xa_erase_bh()
    mlx5e_xfrm_free_state()
        kfree(sa_entry);

RX CPU
    xfrm_state_hold(sa_entry->x);

If the reader completes xa_load() before the xa_erase_bh(), does it then read
sa_entry->x from freed memory and take a reference through that value?

mlx5e_ipsec_netevent_event() walks the same xarray and dereferences
sa_entry->work, which mlx5e_xfrm_free_state() also frees.

Would kfree_rcu() for sa_entry and its work, or a synchronize_rcu() between
delete and free in bonding, close this?

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> index 6056106edcc64..251430a96dd87 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> @@ -150,8 +150,8 @@ static void mlx5e_ipsec_set_swp(struct sk_buff *skb,
>  
>  }
>  
> -void mlx5e_ipsec_set_iv_esn(struct sk_buff *skb, struct xfrm_state *x,
> -			    struct xfrm_offload *xo)
> +static void mlx5e_ipsec_set_iv_esn(struct sk_buff *skb, struct xfrm_state *x,
> +				   struct xfrm_offload *xo)
>  {
>  	struct xfrm_replay_state_esn *replay_esn = x->replay_esn;
>  	__u32 oseq = replay_esn->oseq;

[Severity: High]
This is a pre-existing issue, but can mlx5e_ipsec_set_iv_esn() in
ipsec_rxtx.c write an IV with the wrong high 32 bits for a GSO packet near
the ESN wrap?

The function reads the current oseq of the SA without x->lock, and uses it to
adjust the per-packet value in xo->seq.hi:

	if (unlikely(skb_is_gso(skb) && oseq < MLX5E_IPSEC_ESN_SCOPE_MID &&
		     MLX5E_IPSEC_ESN_SCOPE_MID < (oseq - skb_shinfo(skb)->gso_segs))) {
		seq_hi = xo->seq.hi - 1;

xfrm_replay_overflow_offload_esn() already sets xo->seq.hi correctly for the
first segment. Two cases appear to subtract 1 from a correct value.

The first needs no race. If oseq is 0xffffffff when a GSO skb is sequenced,
xo->seq.low is 0 and xo->seq.hi is already incremented. The driver then sees
oseq = gso_segs - 1, so oseq - gso_segs is 0xffffffff and 1 is subtracted.

The second is a race. A GSO skb is sequenced with low = 0xffffff01 and
gso_segs = 10, then queued. Other CPUs advance the SA until oseq wraps to 5.
The driver evaluates 5 - 10 = 0xfffffffb and subtracts 1.

Does the resulting IV belong to the previous ESN epoch, so that an AES-GCM
nonce can repeat under the same key?

GSO packets that straddle the wrap are already segmented in software through
xmit_xfrm_check_overflow(). Could seq_hi simply be xo->seq.hi here?

[ ... ]

> @@ -264,7 +263,6 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
>  {
>  	struct mlx5e_priv *priv = netdev_priv(netdev);
>  	struct xfrm_offload *xo = xfrm_offload(skb);
> -	struct mlx5e_ipsec_sa_entry *sa_entry;
>  	struct xfrm_state *x;
>  	struct sec_path *sp;
>  

[Severity: High]
Can a redirected packet with the SA of another device still oops in
mlx5e_ipsec_handle_tx_skb() in ipsec_rxtx.c, through a NULL priv->ipsec?

All four drop branches increment a counter without checking priv->ipsec, for
example:

	if (unlikely(!x->xso.offload_handle ||
		     (skb->protocol != htons(ETH_P_IP) &&
		      skb->protocol != htons(ETH_P_IPV6)))) {
		atomic64_inc(&priv->ipsec->sw_stats.ipsec_tx_drop_not_ip);
		goto drop;
	}

priv->ipsec is NULL on VF/SF representors, because only mlx5e_nic_enable()
and mlx5e_uplink_rep_enable() call mlx5e_ipsec_init(). It is also NULL on a
netdev where mlx5e_ipsec_init() failed.

The gate into this function, MLX5E_SQ_STATE_IPSEC, is set in
mlx5e_alloc_txqsq() from the device capabilities only.

One way to get there is the bonding setup from the commit message with this
action on the active slave:

  action vlan push id 10 pipe \
      action mirred egress redirect dev <mlx5 VF representor>

The representor does not advertise NETIF_F_HW_VLAN_CTAG_TX, so the tag is
pushed into the packet and skb->protocol becomes ETH_P_8021Q. The
ipsec_tx_drop_not_ip branch then dereferences the NULL pointer.

Should the function drop early when priv->ipsec is NULL, or should the
counters get a NULL-safe path? A drop for an SA ownership mismatch added here
would hit the same pointer.

> @@ -293,8 +291,10 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
>  			goto drop;
>  		}
>  

[Severity: Critical]
This isn't a bug introduced by this patch, but does
mlx5e_ipsec_remove_trailer() in ipsec_rxtx.c, called just above for non-GSO
packets, write through stale header pointers?

It caches the header pointers before the trim and uses them afterwards:

	struct ipv6hdr *ipv6hdr = ipv6_hdr(skb);
	struct iphdr *ipv4hdr = ip_hdr(skb);
	...
	ret = pskb_trim(skb, skb->len - trailer_len);
	if (unlikely(ret))
		return ret;
	if (skb->protocol == htons(ETH_P_IP)) {
		ipv4hdr->tot_len = htons(ntohs(ipv4hdr->tot_len) - trailer_len);
		ip_send_check(ipv4hdr);

For a cloned, non-linear skb, the trim replaces skb->head:

pskb_trim()
    ___pskb_trim()
        pskb_expand_head()

The transmitted packet then keeps the untrimmed IP length and checksum. The
write goes to the header shared with the other clone, or to freed memory if
that clone was released in the meantime.

Cloned skbs can arrive from tcf_mirred_to_dev(), which always clones on TC
egress as in the reproducer, and from dev_queue_xmit_nit() when a packet tap
is active.

Should this function make the header writable and re-read ip_hdr() and
ipv6_hdr() after the trim?

> -	sa_entry = (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
> -	sa_entry->set_iv_op(skb, x, xo);
> +	if (x->props.flags & XFRM_STATE_ESN)
> +		mlx5e_ipsec_set_iv_esn(skb, x, xo);
> +	else
> +		mlx5e_ipsec_set_iv(skb, xo);

[Severity: High]
With this change, can mlx5e_ipsec_handle_tx_skb() in ipsec_rxtx.c send
packets in cleartext that the IPsec policy requires to be encrypted?

The only SA check left is that x->xso.offload_handle is non-zero. A handle
from another device or a stale handle passes it. The function then strips the
ESP trailer, writes the IV and returns true.

mlx5e_ipsec_tx_build_eseg() sets these bits, which do not select a key:

	eseg->flow_table_metadata |= cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
	eseg->trailer |= cpu_to_be32(MLX5_ETH_WQE_INSERT_TRAILER);

Encryption depends on the per-SA steering rule from tx_add_rule() in
ipsec_fs.c. If this device has no such rule, does the packet leave with an
ESP header and a plaintext, unauthenticated payload?

Both cases from the commit message seem to reach this:

- the TC egress redirect of an XFRM_XMIT packet to an mlx5 netdev

- the bonding failover, where bond_ipsec_del_sa_all() removes the rule and
  the hardware SA of the old slave while packets of that SA are still in its
  qdisc

The commit message says this for the redirected packet only:

  "The device has no SA for the redirected packet and sends it without
  encryption (focus here is to fix the oops, the drop is proposed in
  validate_xmit_xfrm() [2])."

It does not state the outcome for the failover case, and validate_xmit_xfrm()
in this tree still returns XFRM_XMIT packets unchanged.

Could the driver drop and count the packet when the current offload device of
the SA (xso.real_dev for bonding, otherwise xso.dev) is not this netdev?
Otherwise, should this patch be ordered after or together with [2]?

>  	mlx5e_ipsec_set_state(priv, skb, x, xo, ipsec_st);
>  
>  	return true;

[Severity: Medium]
This is a pre-existing issue, but what happens when the redirected packet
reaches an mlx5 netdev whose device has no IPsec capability?

mlx5e_alloc_txqsq() leaves MLX5E_SQ_STATE_IPSEC clear in that case, so
mlx5e_accel_tx_begin() in en_accel.h never calls this function and
mlx5e_accel_tx_ids_len() returns 0. No trailer state is prepared and no
inline trailer segment is reserved or written.

mlx5e_accel_tx_eseg() in en_accel.h does not test the same bit:

	if (mlx5e_ipsec_skb_is_offload(skb))
		mlx5e_ipsec_tx_build_eseg(priv, skb, eseg);

Does this post a WQE with MLX5_ETH_WQE_INSERT_TRAILER and
MLX5_ETH_WQE_FT_META_IPSEC set but no trailer in it? The device's response to
such a WQE is not visible from the source.

With no inline trailer length, mlx5e_tx_skb_supports_mpwqe() can also accept
the skb into a multi-packet WQE session.

Testing MLX5E_SQ_STATE_IPSEC in mlx5e_accel_tx_eseg() would remove the
mismatch, but should the packet be dropped instead, since this device cannot
encrypt it?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228143421.2496980-1-acassen%40corp.free.fr
