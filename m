Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891564;
	b=OmVPLgPfISbwtF4gGZNiP22DjxE4mau6jG6gNkoCpQDV5gZkkQcAtztTBziQBtOMNCxq
	 Z74OyM75MRebGatgmogCXaLhS+YActTzIXrC+oac6XyJoG1WYFs9htG7D+f6PUC9+ldPz
	 qrcyLcBqdBmMxF7784JUE+Nfo00f+8QkxbW+nqfYZNFgxyNi+dtuuuf8IRI6Ypai2TioV
	 6ow+xnSGXV6sBSFhmYrKglRoYMW2bI1kFxucxEZA4UjzrFBU2AkpkBSNFtJHDlTPd2LN/
	 zVL5AXPagf+JLQIBW0+nERF9Corp7x1oDoE+/ToU2165Uu/1kYbciManshFXNjAogIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891564;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lhTHht8cj+rcY6xoM04d2bwbZfcfn8UEzKOzqIWC2Yk=;
	b=VHFq0UxIq24XDaxm5Xb8IDEmf63Yu2pfTAMWUkjDar22F7Cb7mdS3BLQ/+116duhR25+
	 WcPJz0ePR6fDDOhr6D5E1tQEJjF00dLQr20+E7682PjOHdpgcqf+MGnoVU8pdlMygwaXY
	 uzAtXdyO11Ls0llxtwYnHFQccxrvnXHDykPJTMfZ8OjmB5HTgf2siA9whp0xL/L3APdq1
	 IPCW0BNsMSSqMUWztxsmAj0K0GssYh8zRhDAxgcjw1PkciIVLlbkpVWdislOlc2Z9eTOx
	 Txmux2WIhszL2FiRr3p1cLbXz3d/XbBYAqt2mZtOT0XJx/o4dEpnxWBou7RN9sRcVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5nxcW2T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38464606A330;
	Mon, 21 Dec 2026 22:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5nxcW2T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849E51F000D9;
	Mon, 21 Dec 2026 22:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891563;
	bh=lhTHht8cj+rcY6xoM04d2bwbZfcfn8UEzKOzqIWC2Yk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A5nxcW2TrEWZt2fEA8Lm4vhDO6MBRXiXA0HJSMgrN+vxZgXaOsKxlM3emP+Cbx6WZ
	 cAa8QSv2HJqEX+KEs+lnjFwEV9wtrRiQZAPFNwrW5NyXVPghGa834MbPf2mI6UlCdx
	 aZWv7ycYHG7l7naLrGNLuGjEhrSZQwFtPG22xV5SYkX61/1OTW7nAbDlIBwXhKw3Il
	 Dw07mHrlgp54Q43NdQc/2Xc3BzWSouLChriVkGlT+iNb6PlTAxBnliSt6kMo/6ajWw
	 brzQDqCLmzpjgQ0CrYbCbahc2KTBcPR6UVAOxM77sicuvQesH6Ck6ysHKl+O/Z/Jvy
	 t3HnLFYgcyMpw==
Subject: Re: [PATCH net-next v2 4/4] net/mlx5e: TC, allow filters with IPsec
 tunnel mode packet offload
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, jianbol@nvidia.com,
 borisp@nvidia.com, sd@queasysnail.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Mon, 21 Dec 2026 22:19:22 +0000
Message-ID: <179789156205.3133.17130015464770473210@kernel.org>
In-Reply-To: <20261217214412.1857499-5-acassen@corp.free.fr>
References: <20261217214412.1857499-5-acassen@corp.free.fr>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/mlx5e: concurrent TC add/delete races on tc->t and
  postdecrypt rule
- [Medium] net/mlx5e: TC and inbound IPsec policy/SA selector order
  mismatch
- [Low] In drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c,
  mlx5e_accel_ipsec_fs_add_pol() and mlx5e_accel_ipsec_fs_del_pol()…
- [Low] The block comment added above is_tc_accel_check_needed() in
  drivers/net/ethernet/mellanox/mlx5/core/en_tc.c leaves out a…

--

net/mlx5e: TC, allow filters with IPsec tunnel mode packet offload

This patch splits the TC/IPsec offload blocking counters into an exclusive
class and a coexist class. Tunnel mode packet offload SAs and all packet
offload policies go into the coexist class. So do NIC mode TC filters
without goto, ct or mark. Transport mode SAs and inbound crypto offload SAs
stay mutually exclusive with TC offload.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> index 7e26758c128b3..a6798700b066d 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> @@ -2589,13 +2589,24 @@ static bool accel_ipsec_should_block_tc(struct mlx5e_ipsec_sa_entry *sa_entry)
>  		sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_IN;
>  }
>  
> +/* In SW, the inner packet of a tunnel mode SA goes back to TC ingress */
> +static enum mlx5_offload_class
> +accel_ipsec_offload_class(struct mlx5e_ipsec_sa_entry *sa_entry)
> +{
> +	return sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET &&
> +	       sa_entry->attrs.mode == XFRM_MODE_TUNNEL ?
> +	       MLX5_OFFLOAD_COEXIST : MLX5_OFFLOAD_EXCL;
> +}
> +

[ ... ]

> @@ -2683,7 +2695,8 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
>  {
>  	int err;
>  
> -	err = mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev);
> +	err = __mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev,
> +					     MLX5_OFFLOAD_COEXIST);
>  	if (err)
>  		return err;

[Severity: Medium]
Is the software and hardware order really aligned once inbound
policies or SA selectors are involved?

The comment above is_tc_accel_check_needed() says TC and IPsec are
exclusive because their order differs between software and hardware.
With this patch, these may all coexist: a tunnel mode packet offload
SA, every policy, and any filter without goto, ct or mark. That still
includes filters with pedit, redirect, drop or counting actions.

In software, xfrm_input() decapsulates the tunnel mode packet and hands
the inner packet to gro_cells_receive(), so TC ingress chain 0 runs
first. The SA selector match and the inbound policy lookup in
__xfrm_policy_check() run later at the IP layer. They see the packet as
TC left it.

In hardware, the decrypted packet goes through these tables:

    rx->ft.sa -> rx->ft.status -> rx->ft.sa_sel -> rx->ft.pol ->
    rx->pol_miss_ft -> tc->postdecrypt.t -> tc->t

rx_add_rule_sa_selector() drops on an upspec mismatch, and
rx_add_policy() drops on XFRM_POLICY_BLOCK. Both happen before chain 0.

So a filter that redirects or rewrites the inner headers gives
different results. In software, the policy and the selector see the
rewritten packet, or never see a redirected one. In hardware, they see
the original headers and may drop the packet before the filter runs or
counts it.

Should inbound policies, and SAs with attrs.upspec.proto set, stay in
MLX5_OFFLOAD_EXCL? Or should filters with rewrite or redirect actions
also stay exclusive? If this difference is acceptable, could the commit
message and the comment say so?

[Severity: Low]
Should every packet offload policy go into the coexist class, whatever its
mode?

On the SA side, accel_ipsec_offload_class() returns MLX5_OFFLOAD_COEXIST
only for packet offload in tunnel mode. On the policy side,
mlx5e_accel_ipsec_fs_add_pol() and mlx5e_accel_ipsec_fs_del_pol() always
use MLX5_OFFLOAD_COEXIST. struct mlx5_accel_pol_xfrm_attrs has no mode
field, so a transport mode policy can be installed while a coexist TC
filter is offloaded, and the other way around.

This seems to conflict with the new comment in include/linux/mlx5/driver.h:

    /* TC filters only coexist with IPsec tunnel mode packet offload */

The commit message says policies are meant to coexist. A transport mode SA
is still MLX5_OFFLOAD_EXCL, so mlx5e_offload_blocked() makes it fail with
-EBUSY while any TC filter exists. RX policies are only reached after SA
decryption (SA -> status -> pol). So this doesn't seem to let transport
mode decrypted traffic reach TC chain 0. The impact looks limited to the
mismatch between the two classifications and the comment.

If this is intended, could the enum comment say that policies always
coexist and that only the SA mode decides?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index cc99d3d9fb7d7..5cde13e4802fa 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -4938,6 +4939,8 @@ static bool is_flow_rule_duplicate_allowed(struct net_device *dev,
>   * same interface.
>   * Additionally, as IPsec and TC order is not aligned between software and
>   * hardware-offload, only one is allowed for a specific interface.
> + * A filter without goto, ct or mark coexists with IPsec tunnel mode packet
> + * offload. In SW and HW, chain 0 also matches the decrypted inner packet.
>   */

[Severity: Low]
This isn't a bug, but does this comment leave out the condition that the
postdecrypt table must exist?

mlx5e_tc_offload_class() returns MLX5_OFFLOAD_EXCL unless that table
exists:

    if (!mlx5e_tc_postdecrypt_get_ft(priv->fs) ||
        flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_CT))
            return MLX5_OFFLOAD_EXCL;

Only mlx5e_tc_postdecrypt_init() creates that table. It is called only from
the NIC mode TC init path, and it returns early unless all of these are
present:

    if (!mlx5_ipsec_device_caps(mdev) ||
        !MLX5_CAP_FLOWTABLE_NIC_RX(mdev, ignore_flow_level) ||
        !mlx5_ttc_has_esp_flow_group(ttc))
            return;

Without the table, ipsec_rx_decrypted_pkt_def_dest() sends decrypted
packets to the TTC table instead of TC chain 0. The same is true for the
switchdev uplink representor, which uses rx_esw. In those cases, a filter
without goto, ct or mark is still exclusive and gets -EBUSY.

The commit message says "In NIC mode". Could the in-code comment say the
same, so that "In SW and HW" is not read as covering switchdev mode or
devices without the postdecrypt table?

[ ... ]

> @@ -5027,6 +5054,8 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
>  	if (err)
>  		goto out;
>  
> +	flow->offload_class = class;
> +
>  	/* Flow rule offloaded to non-uplink representor sharing tc block,
>  	 * set the flow's owner dev.
>  	 */

[Severity: Medium]
Can a concurrent add and delete leave a newly offloaded NIC filter
installed while tc->postdecrypt.rule no longer points at chain 0?

mlx5e_setup_tc() sets unlocked_driver_cb, and flower sets
TCF_PROTO_OPS_DOIT_UNLOCKED. So mlx5e_configure_flower() and
mlx5e_delete_flower() can run in parallel without rtnl.

Take flow A as the only NIC filter, with a tunnel mode packet offload
SA installed:

1. CPU0 is in mlx5e_delete_flower(). It removes A from tc_ht with
   rhashtable_remove_fast(), so tc->ht.nelems drops to 0. It then
   enters mlx5e_flow_put().
2. CPU1 is in mlx5e_configure_flower() for flow B and reaches
   mlx5e_add_offloaded_nic_rule(). It sees that tc->t is set under
   tc->t_lock, drops the lock and installs B's rule. B is not in tc_ht
   yet.
3. CPU0 is in mlx5e_tc_del_nic_flow(). It takes tc->t_lock and sees
   that mlx5e_tc_num_filters() is 0. It points the postdecrypt rule
   back at the TTC table, puts the chain 0 table and sets tc->t to
   NULL.
4. CPU1 calls rhashtable_lookup_insert_fast() and returns success.

B is now in tc_ht and reported as offloaded. But decrypted inner
packets now go from tc->postdecrypt.rule straight to TTC and skip B.
B may be a drop or pedit filter. This lasts until another filter is
added and recreates tc->t.

The window between tc->t and tc->ht.nelems looks older than this
patch. Until now, though, TC filters and IPsec packet offload could not
be active on the same netdev, so the postdecrypt redirection did not
matter. With MLX5_OFFLOAD_COEXIST this race becomes reachable.

Would it be better to count NIC filters under tc->t_lock in
mlx5e_add_offloaded_nic_rule() and mlx5e_tc_del_nic_flow()? That would
avoid relying on tc->ht.nelems, which only changes after the HW rule is
already installed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217214412.1857499-1-acassen%40corp.free.fr
