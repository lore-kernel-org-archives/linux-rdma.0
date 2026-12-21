Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867735;
	b=er/KtcV+nLJlOk4gX2RDCsA0vlLwRRhEXIidY8ODbg2Hr7n3GMkJDbeJ1ZbTTSS/LnHM
	 OML0FSCUtky+TSaANtjqed1VZzZRabnT0LMrJyknj/at70Fkt8z7nNn3Uj0irseK99jIg
	 RCkpHZzNMC7p042DKBp2SGVn3qCSOAOZP+hOAPfS0n79klh25fGc7ZOFEYDpLhHgY/S+O
	 lrLuCRtpYTlMOedagCO/SqCunM5QWrLrZqewvALcn8LYixvtrcsvIC0oIUpBBqy/EUczd
	 nlEkqoukUfah9f/cSSy/Ve61W4U5nOI441CHVMt+nkkC2FaCuhtgaZiWlV/v/vpKDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O31tuZfat1FfEIs3+3I7S3c9bvA551g6uU8Z9Xa3hQA=;
	b=bly6yBoNxX3oWRcSUNys7q1v9ctLsYSEJf6FZb4ZGMgXST8BxPoR3OdHKYS7ejh/Gd1m
	 3A2tJsij0wfUDgZ0FSy2LOQAgXEpnLgBNz3cDpvH7DHmtLhOVRTwNQTfkfHu4Sit1KhVo
	 9Nt9lx+8G+0SDm7mUHA002SrPKAegI6k7VKbKNP/DMk9W2HgtEfLjFGoFNTpKF7gvOHge
	 353cfTfweUVgt6mQH/S6GShG0/mzmb0YQOYHvdxEAOGlI3DjwiMsfls3fkmZjpOuHp6lU
	 smUJWbZAQPigeHYsBRzd6oDcNWFPT0crXGcSw/xcc9G2Acdom0GNPhLBYl4MLmskN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/rEXFg+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC20606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/rEXFg+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277191F000DA;
	Mon, 21 Dec 2026 15:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867735;
	bh=O31tuZfat1FfEIs3+3I7S3c9bvA551g6uU8Z9Xa3hQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U/rEXFg+/XrSlteZDmqQXpMfUEuT+cTCcGQ+aqWx8ur3EYYL6h+ifF9c4Ied6soSm
	 GkU76AqhCMGZZZCLqx9wdGhT1rjmfSpMBhxEBbY9W/8jijzTfmpUUPhORlpCdVN+oo
	 GT7hIJGGii77EeLIx5Tt92zEdA4Q4Et4QfdHAsGxpnF7FLu0dH8u01lhTFcDQT2cbq
	 c6/GCc8iOBfIEpXUDRBhS4BP8wX8RvXS1n1J6b0dzAZR1Zw63nE68dp1fu5TsYKYcJ
	 +nI/psgKcKSHUM9FUzzUcsqRvnLkj7te/5V8TQfQGOBcMvdFjurSBxFmpGq2lF0Coy
	 AyNFJV5t/WFmQ==
Message-ID: <sashiko-outbox-281889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: TC, Fix sample restore modify_hdr
 sharing across flows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziyang Yang" <1762197443@qq.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
References: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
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
Date: Mon, 21 Dec 2026 15:42:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: unconditional per-flow modify_hdr alloc regresses
  sample scaling
--

commit 0ec4a9136e9171f189d386af9ace9185114d49bb
Author: Ziyang Yang <1762197443@qq.com>

net/mlx5e: TC, Fix sample restore modify_hdr sharing across flows

This commit moves the sample modify_hdr from the shared mlx5e_sample_restore
object to the per-flow mlx5e_sample_flow struct, allocating and freeing a
modify_hdr on each offloaded sampled flow while keeping the restore rule
shared per obj_id.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c b/dri=
vers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> index 93c62d3f3e5bd..b6d186d561219 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c

[ ... ]

> @@ -532,12 +519,22 @@ mlx5e_tc_sample_offload(struct mlx5e_tc_psample *tc=
_psample,
> =20
>  	/* Create sample restore context. */
>  	mod_acts =3D &attr->parse_attr->mod_hdr_acts;
> -	sample_flow->restore =3D sample_restore_get(tc_psample, obj_id, mod_act=
s);
> +	sample_flow->restore =3D sample_restore_get(tc_psample, obj_id);
>  	if (IS_ERR(sample_flow->restore)) {
>  		err =3D PTR_ERR(sample_flow->restore);
>  		goto err_sample_restore;
>  	}
> =20
> +	/* The modify header contains per-flow data (e.g. FTEID_TO_REG post
> +	 * action id and actions applied before the sample action), so it must
> +	 * not be shared between flows that reuse the same restore obj_id.
> +	 */
> +	sample_flow->modify_hdr =3D sample_modify_hdr_get(esw->dev, obj_id, mod=
_acts);
> +	if (IS_ERR(sample_flow->modify_hdr)) {
> +		err =3D PTR_ERR(sample_flow->modify_hdr);
> +		goto err_sample_modify_hdr;
> +	}

[Severity: Medium]
Does unconditionally allocating a per-flow modify_hdr here regress scaling
for sampled flows that have no per-flow rewrite or post-action entries?

When sample is the final action or runs on the non-multi-table path,
mod_acts is empty and the modify header only sets the shared restore
obj_id.

Calling sample_modify_hdr_get() and mlx5_modify_header_dealloc() for
every flow replaces one shared context per obj_id with a per-flow
hardware or firmware modify-header allocation, increasing offload latency
and risking pool exhaustion at large scale.

Could flows without unique per-flow actions keep sharing a modify_hdr on
mlx5e_sample_restore or via mlx5e_mod_hdr_attach(), following the pattern
in mlx5_tc_ct_entry_create_mod_hdr()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_C808CA81C14=
084116ED97F156E0303BB4505@qq.com?part=3D1
