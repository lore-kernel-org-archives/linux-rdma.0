Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548278;
	b=OWk/+cmnCrtVja6nTVuhgV1V0cZcrgXIlSRrsMN7IxahWa0C9gWDqKZQ8znUDFVDCHE4
	 CSatxLgyoY15vbJ5QIYPT93L87AM19K5DSQYtJHoz6w4ccDQjLa7uOYz/MPOlxKiPJNz6
	 Y4A08KzMC+jRRjWNhHh9vzNGlPMtN7rtg1zG5PvkUlFCoSOwhjKQlDq88ZET5ytGSqGub
	 YPqLhyWJIhCgE5EPemnWuOaYBivESA6yVXpclbvdObuKnTpGQjHF8ieyfxPCxMIzFYUNj
	 X82VUFC+5tH/wytpZXed8SuMajAY5piPfDV0VvI78CIcZ9pZImXxfzw+rKUJY5I3LWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548278;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gKTY5Ndeaj/X+vHKetWiFpSVCMexYLt9bRMeL2tSdPo=;
	b=F11FfqZD0Aiej44c10Nm2Bx2jajHdzAt8VDDBpRCh9nJ7zAYOerPkolO6IAOAoFDSpa+
	 m5eAakb9Q5PWZ0zSDMSDiqZgcL+fL4FDIqf9V3q1sZQkmhIHqmdEmFhGNGSx2RSEBwsUJ
	 k7XfpYUeNbp2PjDkBwvMDAnVxZ8lzhq0lZtQ+YmORnRTBmtWciTG/aYKkx5Gf0fEiMWrJ
	 fTAGVijO4gbY9dSbKO82MgOWSkLxO7GKeTxA+omrBwu2BhH6tRFMm5sOJXFZFpJJFLrhv
	 Zm50GKCImkhUGoNx48vgUTEafAh+secuDpHL4zlRdwFobYXeYxg68Mnf1CzgeRHVMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJvK7k3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A0D606A335;
	Tue, 29 Dec 2026 12:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJvK7k3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93BEF1F000D9;
	Tue, 29 Dec 2026 12:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548278;
	bh=gKTY5Ndeaj/X+vHKetWiFpSVCMexYLt9bRMeL2tSdPo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WJvK7k3GQCBv02kRF2PuiRv1Vj1RsRAaGggejROWrPbHBncA0mSHmZOfMccaz9Yj9
	 o2E5Z2x7DAew1J/8IR4pnBOMAgkluAGkLs+qqRwtCH9vTaNZeKKqVPkb+ZptTqySr/
	 z5+n8N9jx5ATCHOcBlxwIYcxbeztHpphzPxBlwizxgH9w2N/BHB+UjDPefVIR0GxJC
	 Bs4FX/DtkYIL7hAC0HGfUxmGlbu15G/BkvTB1vLGxAYLj4bQ76jgzDHf/3L0tfaGYb
	 mSDBnKxh/O0CgH+KIXWg7LIV2AyZnaqD/Yl1jxIPUQWXy0EpXpJZemH7lWH80HJY0o
	 PlccPJB9vMwMw==
Subject: Re: [PATCH net 1/4] net/mlx5e: TC, Set the mod header action for the
 extra split
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, cratiu@nvidia.com, gal@nvidia.com,
 jianbol@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, roid@nvidia.com, saeedm@nvidia.com, shshitrit@nvidia.com
Date: Tue, 29 Dec 2026 12:44:37 +0000
Message-ID: <179854827714.2435140.1577429620424223604@kernel.org>
In-Reply-To: <20261228124217.1137271-2-tariqt@nvidia.com>
References: <20261228124217.1137271-2-tariqt@nvidia.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Setting MLX5_FLOW_CONTEXT_ACTION_MOD_HDR in
  extra_split_attr_dests() makes VLAN-push-only split flows attach a…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  makes it reachable for VLAN-push-only flows.

--

net/mlx5e: TC, Set the mod header action for the extra split

extra_split_attr_dests() moves internal and external destinations to a post
action rule and adds a mod header action that sets the id this rule matches
on. This commit also sets MLX5_FLOW_CONTEXT_ACTION_MOD_HDR there, so that the
modify header is attached for flows whose only header change is a VLAN push.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 3635579717327..cc19931b3a53c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1841,6 +1841,7 @@ extra_split_attr_dests(struct mlx5e_tc_flow *flow,
>  	if (err)
>  		goto err_post_act_set_handle;
>  
> +	attr->action |= MLX5_FLOW_CONTEXT_ACTION_MOD_HDR;

[Severity: Medium]
Can this leak a reference on the mlx5e_mod_hdr_handle when an unready
multipath flow is retried?

With this bit set in extra_split_attr_dests() (en_tc.c), post_process_attr()
now attaches a modify header for flows that only push a VLAN. If a later step
in mlx5e_tc_add_fdb_flow() fails, such as alloc_flow_attr_counter() or the
rule installation, nothing on the error path detaches it.

For a flow on the unready list, the worker then keeps the same flow object
and tries it again on the next port affinity event:

mlx5e_tc_reoffload_flows_work()
	if (!mlx5e_tc_add_fdb_flow(flow->priv, flow, NULL))
		unready_flow_del(flow);

On that retry the split is not repeated, because out_count was already
reduced, but attr->action still has the bit set. mlx5e_tc_attach_mod_hdr()
would run a second time:

	WARN_ON(attr->modify_hdr);
	attr->modify_hdr = mlx5e_mod_hdr_get(mh);
	attr->mh = mh;

This triggers the warning and takes another reference on the same handle.
mlx5_free_flow_attr_actions() detaches only once when the flow is deleted, so
would the handle and its hardware modify header object ever be freed?

The missing unwind already affected flows that had the bit set before this
patch, but the modify header attach is new for flows that only push a VLAN.

The patch "net/mlx5e: TC, Free the mod header actions of every flow attr"
mentions an unwind added later, but it does not appear to be in this series.
Should the modify header, and the other state acquired by the failed attempt,
be released when mlx5e_tc_add_fdb_flow() fails for a flow that is kept?

>  	esw_attr->out_count = split_count;
>  	attr->extra_split_ft = mlx5e_tc_post_act_get_ft(post_act);
>  	flow->extra_split_attr = attr2;

[Severity: High]
This isn't a bug introduced by this patch, but does the extra split rule ever
get updated when the encap state of its destinations changes? Flows with a
pedit could already reach this rule, and this patch makes it reachable for
flows that only push a VLAN.

extra_split_attr_dests() (en_tc.c) copies the destinations by value,
including the encap flags and the pkt_reformat pointer, and offloads the rule
once:

	for (i = split_count, j = 0; i < esw_attr->out_count; i++, j++)
		esw_attr2->dests[j] = esw_attr->dests[i];
	...
	err = mlx5e_tc_post_act_offload(post_act, handle);

attr2 is then stored only in flow->extra_split_attr and is not on
flow->attrs. The handlers in en/tc_tun_encap.c, mlx5e_tc_encap_flows_add(),
mlx5e_tc_encap_flows_del(), mlx5e_invalidate_encap() and
mlx5e_reoffload_encap(), update the attr from mlx5e_tc_get_encap_attr() and
re-offload only flow->attr and the attrs on flow->attrs.

Consider a flow that mirrors, pushes a VLAN, then forwards to a plain uplink
and a tunnel device.

If the tunnel neighbour is unresolved when the flow is added, the copy lacks
MLX5_ESW_DEST_ENCAP_VALID, and esw_setup_dest_fwd_vport() programs the
destination with no reformat and no error. When the neighbour resolves,
mlx5e_tc_encap_flows_add() restores the main rule, which forwards to
extra_split_ft.

Would the tunnel copy then be lost or sent without encapsulation?

If the neighbour was valid and its MAC or state changes,
mlx5e_tc_encap_flows_del() removes the main rule and the post actions on
flow->attrs, then releases the reformat:

	mlx5_packet_reformat_dealloc(priv->mdev, e->pkt_reformat);

The extra split rule is still installed and still uses that reformat.
mlx5e_invalidate_encap() has the same sequence.

Once the flow returns to the fast path, can packets go out with the stale
encap header? With HW steering the header slot goes back to a shared pool, so
from reading the code it looks like another tunnel could have reused it by
then.

The later patch "net/mlx5e: TC, Reject encap destinations in more than one
flow attr" does not seem to cover this, as all the encap destinations here
are parsed into a single attr.

Could these handlers unoffload the extra split rule before the reformat is
released, and offload it again with the updated destinations?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228124217.1137271-1-tariqt%40nvidia.com
