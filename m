Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465725;
	b=JqAKRz04fnG6kjw341E9XclRrdDKIPWPCfu6LE0ywLqK3zaveZBOIYYdbMPFPLgYIqeg
	 gm0j4WA9tOIwZkMxew477CxRU8O8FXNy2cWc5r4CuaoC7F4O6yACD/4DgLflcKdinEcXh
	 hUCbixvSlLTZnOrqwuOFvlCNRNy/hvGCkQetf5xKmR5t0/vWnBmonYcL5HIhVWZNhDUdG
	 4KlkH4U5uQbW9hdgkMaYn4Blk/zIYiuH2YnRK94tpFxXo9XXA/z7h8RotCZ82MUJiiXD5
	 vRPHIfXJ+9xhPXMxCLfgQPLz2Lwui9tXIkvYLrCiUXowQWRQZld5H25gZ0/ORZtRjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465725;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZS5v6Go+ohySPotWEYcc5o9yvwDCwLf6kBPzBv8BeiU=;
	b=vlliEaQVeIpJ90RtzI7i7Gt7KeQVlcixu0G3O6vK6tbj8vfmT8dln3peECWkgON9hD++
	 nUijDrD44X3Tqh9PxKD5mvZP4uJ5FmKhI+6JaeD2EiJkT9mtWI1b+ApkvAcClgULaR4HK
	 j9wkoPb9X6frmfKrLlSlPU16j56oE/K3TvG05pakcxzVBF0+cM2kosp2Z4CXyLbpiC89A
	 PAAgFO+r+7/9Ieq6306y/X7aLrEuHK5AmjrKIbky6/di4gRKBLLH0Z1WlU/W59WgnzCpu
	 6adqPEo14jyEtpCX8ujjl2ZBPPfw+v3KP6KL7TvwU0Nji/Onr6NH+FsvKeP++eQUf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+CHVWju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA05606A332;
	Thu, 17 Dec 2026 00:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+CHVWju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92DB1F00936;
	Thu, 17 Dec 2026 00:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465725;
	bh=ZS5v6Go+ohySPotWEYcc5o9yvwDCwLf6kBPzBv8BeiU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z+CHVWjuUnvsvuGuPf0tLl5pThBUt62EW5QnhxphGnCIJZcEmKuEbsgBpF4LC07DG
	 cU7S+//V9CEAUGrvZFTjkeVdyyBdSTqYfQUP8yH+kQ+7yeFgTMwVMpmt4gVhWI460Y
	 9hegjVoZg+tqv3+FXfMSQX1bE9iHWW9msz0s4nrHI9gIeUgKQDEpsu0VzaSvTvFQK0
	 LVjNr1PtXPByJRA7ghKEt7b/At8IQz9lravNv0qIFpD3s34nsBwe50beZgsabM+uMN
	 ywBaAyJpAUgqofU0wxO5h0AGWfZNZcU9mpEeWDC7G0GJJv03nwI0wrn61J6hZ3SI4/
	 RfUzGhWH0fBeQ==
Subject:
 Re: [PATCH net-next v5 5/6] net/mlx5e: TC, match the GTP-U TEID in NIC flows
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 00:02:03 +0000
Message-ID: <179746572334.3147.4116355059288917353@kernel.org>
In-Reply-To: <20261214180145.1290933-6-acassen@corp.free.fr>
References: <20261214180145.1290933-6-acassen@corp.free.fr>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In __parse_cls_flower()
  (drivers/net/ethernet/mellanox/mlx5/core/en_tc.c), the new…

--

net/mlx5e: TC, match the GTP-U TEID in NIC flows

This patch lets NIC-mode TC flower rules match on the GTP-U TEID. The key
is programmed into the gtpu_teid field of misc_parameters_3, and the
existing ip_proto and dst_port keys stay in the match. Eswitch flows are
rejected, and so are devices without MLX5_FLEX_PARSER_GTPU_TEID_ENABLED.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 336b3c8bbb5bd..12a7847c6d0f8 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -3142,6 +3143,28 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>  			spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
>  		}
>  	}
> +	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_GTPU)) {
> +		struct flow_match_gtpu match;
> +
> +		if (mlx5e_is_eswitch_flow(flow)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Matching on GTP-U TEID is only supported in NIC flows");
> +			return -EOPNOTSUPP;
> +		}
> +		if (!(MLX5_CAP_GEN(priv->mdev, flex_parser_protocols) &
> +		      MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Matching on GTP-U TEID is not supported");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		flow_rule_match_gtpu(rule, &match);
> +		MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_teid,
> +			 be32_to_cpu(match.mask->teid));
> +		MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_teid,
> +			 be32_to_cpu(match.key->teid));
> +		spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;

[Severity: Medium]
Can the offloaded rule match a different set of packets than software
flower? Only gtpu_teid goes into the misc3 criteria and value, so the
hardware match has no GTP version check.

In software, __skb_flow_dissect_gtpu() fills in the TEID only for GTPv1:

net/core/flow_dissector.c:__skb_flow_dissect_gtpu() {
    ...
	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
	    (hdr->gtp.flags >> 5) != GTP_V1)
		return;
    ...
}

For any other packet the dissected TEID stays 0. That leaves two cases
where the hardware and software results differ:

  - With a non-zero masked TEID X, hardware matches any UDP/2152 packet
    whose raw TEID bytes match X, whatever the version bits. Software
    matches only GTPv1 packets.

  - With key & mask equal to 0, software matches every non-v1 UDP/2152
    packet. Hardware matches only the ones whose raw bytes happen to match.

The commit message says:

    Unlike software, the card does not check the GTP version.

Is that accurate? fte_match_set_misc3 has a gtpu_msg_flags field, which
holds the first GTP header byte, including the version bits. The driver's
steering code already programs it when MLX5_FLEX_PARSER_GTPU_ENABLED is
set:

drivers/net/ethernet/mellanox/mlx5/core/steering/hws/definer.c:hws_definer_conv_misc3() {
    ...
	if (HWS_IS_FLD_SET(match_param, misc_parameters_3.gtpu_msg_flags)) {
		cd->match_flags |= MLX5HWS_DEFINER_MATCH_FLAG_TNL_GTPU;

		if (!(caps->flex_protocols & MLX5_FLEX_PARSER_GTPU_ENABLED)) {
    ...
}

The sws steering code handles it the same way in
dr_mask_is_tnl_gtpu_set() and dr_matcher_supp_tnl_gtpu().

When that capability is present, could __parse_cls_flower() also set
gtpu_msg_flags with mask 0xe0 and value 0x20? That would make hardware
agree with software for non-zero keys.

This block also accepts the key for any NIC flow action, and for rules
without skip_sw, not only for skbedit queue_mapping with skip_sw. With a
drop, mark, pedit, mirred or goto action, could crafted non-v1 UDP/2152
traffic get a different verdict in hardware than in software?

The code is unchanged by the end of the series. The last patch, "docs:
networking: describe GTP-U TEID partitioning in TC queue filtering", only
adds documentation.

> +	}
>  	/* Currently supported only for MPLS over UDP */
>  	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_MPLS) &&
>  	    !netif_is_bareudp(filter_dev)) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214180145.1290933-1-acassen%40corp.free.fr
