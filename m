Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357727;
	b=sm7vDLCzp8bZ/o/c9113uJl2YS6tSMcluvjs97T2U+scz68j219QsGyuGWAueLWN8dv/
	 N1BwYE+iHl/qdrMnik40Jlu7NdtJfbwc7SSsfyPazEE8Tk/BTZcIUx3KnJkBdBHraAYqd
	 sK1YvZTgVW1IfRWK/hmXGUfwkBcEXVDat7SRffhpfWC2rXzcG3jaq42rRyMokETxUetjb
	 sWVgI1bt7OQgNVcm4zrNXwXrWC9gG8dRf7wbMxOiNq0EuAMpPlZYG0iUhCK/PBuiJa14k
	 euSY8RxPPkpiFx6T88BoXa+fB/KdZCVz18pdLLot7PY697WBTerwr6d/LOaGPOQBETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fjisztf8r9rPR6W7KJKvlGUCDL7BTzNCQCBRVujoYm8=;
	b=ec256/pwqeqqxZ9g7slvyBncYJLz6fytUr6PXATk79EVsYjPizrIrv/+bhDha+mJXB69
	 XnJeuQ21eRlrxl7pKrO6Enw6ONCT4l9g2Uc3zIu/LKa0IagGH/JPzL+yv2HTV50zgVLl4
	 PdUl/TIvkE1tV+9/28ISr/yC42lOwk+zuFY07AqGACS02BuF4I1eeffxcOGMEgu2vdhHk
	 OwDmYuLYpO1/Pyp1LS/o/r4u4oqnhhRYTK8ZSNHnb9Y8dSqn9QYjCExlwGxJWv0JTe1iS
	 SsObvcTzgg+TTFUQDSp9S79X8ZCrL5X4wL/aoTKr2zWzZFAAdVMr6aetpJyGU1wDhVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKrmiiZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CB1606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 18:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKrmiiZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A0B1F00936;
	Tue, 15 Dec 2026 18:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357727;
	bh=fjisztf8r9rPR6W7KJKvlGUCDL7BTzNCQCBRVujoYm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKrmiiZJ5R9UiwzhdvQkR9tD2ZFww3KenokVqcgSmdWJeZQItWOvFcsnIf+K+Gm1L
	 mdYnrYSgRp82DojW9d/Ip7jFTUuM8/QmlfBgzdN8J/CWtmmhdvAud+EuwglflN+0OM
	 nAfFwB5B3F0wOetr3VRmGKic8FeT3kYXLvIzIrbeqA0wCGSCBBQs+tgTVsKKurRfIS
	 5GixWfz9waCRGVnli+f+VJodmdOuUi2hSXHAlYXxXJ+NHMGq4GnXGnB1nXoxPkHlUf
	 QAEGgv2XY+XTuENDs+k2tx093u5DFTEYw9zNCSne8CL21GkMMBceqX9b6zzfGsfAsi
	 g+HxXVyOm9efQ==
Message-ID: <sashiko-outbox-271201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 5/6] net/mlx5e: TC, match the GTP-U TEID in
 NIC flows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214180145.1290933-6-acassen@corp.free.fr>
References: <20261214180145.1290933-1-acassen@corp.free.fr>
 <20261214180145.1290933-6-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 18:02:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: __parse_cls_flower() omits GTPv1 version check on
  GTPU offload
--

commit 52bf2a3f2dd312755df2e5ce8d934dc1c4e7eb53
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, match the GTP-U TEID in NIC flows

This commit adds TC flower offload support for matching on the GTP-U TEID
in mlx5e NIC flows by programming fte_match_set_misc3.gtpu_teid when
MLX5_FLEX_PARSER_GTPU_TEID_ENABLED is supported.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index 336b3c8bbb5bd..12a7847c6d0f8 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -3142,6 +3143,28 @@ static int __parse_cls_flower(struct mlx5e_priv *p=
riv,
>  			spec->match_criteria_enable |=3D MLX5_MATCH_MISC_PARAMETERS_3;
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
> +		spec->match_criteria_enable |=3D MLX5_MATCH_MISC_PARAMETERS_3;
> +	}

[Severity: Medium]
Should this also enforce GTP version 1 via fte_match_set_misc3.gtpu_dw_0?

In software, __skb_flow_dissect_gtpu() only populates key_gtpu->teid for
GTP_V1 and leaves it zero otherwise.  Since cls_flower offloads rules by
default and mlx5e NIC TC supports actions like drop and redirect, non-GTPv1
UDP/2152 packets with matching payload bytes 4..7 will falsely hit the rule.

Conversely, a skip_sw rule matching a masked TEID of zero will miss
non-GTPv1 UDP/2152 packets with non-zero bytes 4..7 even though software
matches them.

Checking MLX5_FLEX_PARSER_GTPU_DW_0_ENABLED and matching bits 31..29 of
gtpu_dw_0 against GTP_V1, or returning -EOPNOTSUPP when unavailable, would
keep hardware offload aligned with software cls_flower semantics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214180145.1290=
933-1-acassen@corp.free.fr?part=3D5
