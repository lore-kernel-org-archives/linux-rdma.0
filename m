Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637714;
	b=edaXo1Olm3sQTXt5xZPnKcRPJJKbGr0MZtYq9X4Z7NRMnnLVyExbDPcdRqDFJQmpf2k7
	 X1+u+LjT+ytg/QckV7/Fvq/gF+MzWMSR8bdClYgTiwiSelFCh0l0KZWq7TLc/c80Qo7BI
	 AWsrgi975NXui+X94SdIQ2ECp9TWAMvAAOEP0PpA9vKGdsuJ6cE+RPS8gIgtRGp/++7n5
	 lDFk34dCk/G+6DEW4h1u4TEDsO4zsubpDpTSqA5t5nmCNeh69mxRvq7O4i+4Cpi35rmqu
	 Crfb4O8LV6JJqfNArk3pgZxfwqCDgXVxL70ek/ZB/vWgVQVs8P/WAhn8qAMXCo8HTig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xB6ccXpCz4Edb01LMmP07cDKVjtXdg/2+MAJ10GBdxw=;
	b=om8A37XwZXwyJhiiLnDNgtNW45SAjseFpk9eSx5ggcICv3Hr8IFh/wz6SogNBDUpCO4T
	 jng8SUAed69Nm3Fje0YPDUG1fM0+CEcumsu0O+9NUMlH+cPNIe8rTv5sDNuq5/PMVZw8h
	 6L/ycCdcri32ExaRH4EY3/wPhNrfg50E+TwMEcJZYtZ88JKDCzkh1gbmr8usOrn8fZHYX
	 +IEJSjXPx2+b1UZyRFi4j6iluTE5mHg1HFqeqBHSRcgvCv8/ZiYi6O6ZNvWSyeg7drbgt
	 zvLhLYIxIHxcBjNA5CWTjbbRjBmls2ys5OVeKpOXQXqkSA5G0aRfaTiCJC/BFbupHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR4Pp6oZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A683A606A339
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR4Pp6oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724941F000DA;
	Fri, 18 Dec 2026 23:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637714;
	bh=xB6ccXpCz4Edb01LMmP07cDKVjtXdg/2+MAJ10GBdxw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZR4Pp6oZbAki1c2nF/cltijgO55LumrnAgJrD+nEE/XZ0WH5xa4nFP2qAxSzofrqb
	 DN0yIbF7KepOhvfMsRm1Lvmu2CJoV2aBTjeY3s+Rznk3+ieuE9UxwtXYRz/pYJCLVS
	 a+nJhfMa0IBbvbvSnzYWIgUFfG1ZbN4Skkh1YVOfXahOk8dKDez11P6m02VwvPXSaW
	 3ykjOVEA29uM0Wrnd4Z6UB820Q+GKQHUgmlaXfllmXgk0iKf5myM3lAiAqNF91m3n7
	 b+oXnlH40bJsL3VLOK2hu1rgQvCrYCZIjMHhnp0PCM1Y3fi2pYSYsI+bHd7B9hIH6e
	 sIAVuBbQhWPgg==
Message-ID: <sashiko-outbox-278832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 05/12] net/sched: flower: add psp_spi,
 psp_ver, and psp_dev matches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-5-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-5-toddfreed@meta.com>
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
Date: Fri, 18 Dec 2026 23:48:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/sched: flower: PSP templates still offloaded by
  fl_hw_*_tmplt()
--

commit c00255602b1cfc5a9c63162e9bfba3861c303585
Author: Todd Freed <toddfreed@meta.com>

net/sched: flower: add psp_spi, psp_ver, and psp_dev matches

This commit adds a FLOW_DISSECTOR_KEY_PSP dissector key populated from
SKB_EXT_PSP and corresponding flower classifier matches for PSP SPI,
version, and device ID, while blocking hardware offload of rules using
the new key.

> diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
> index 23eba4a00a947..744efd01e77fe 100644
> --- a/net/sched/cls_flower.c
> +++ b/net/sched/cls_flower.c

[ ... ]

> @@ -465,6 +468,16 @@ static int fl_hw_replace_filter(struct tcf_proto *tp,
>  	bool skip_sw =3D tc_skip_sw(f->flags);
>  	int err =3D 0;
> =20
> +	/* No driver offloads the PSP matches yet, and some offload a rule
> +	 * without checking which keys it uses: it would match without them
> +	 */
> +	if (dissector_uses_key(&f->mask->dissector, FLOW_DISSECTOR_KEY_PSP)) {
> +		if (!skip_sw)
> +			return 0;
> +		NL_SET_ERR_MSG_MOD(extack, "PSP matches can't be offloaded");
> +		return -EOPNOTSUPP;
> +	}
> +
>  	cls_flower.rule =3D flow_rule_alloc(tcf_exts_num_actions(&f->exts));
>  	if (!cls_flower.rule)
>  		return -ENOMEM;

[Severity: Medium]
Should fl_hw_create_tmplt(), fl_hw_destroy_tmplt(), and
fl_tmplt_reoffload() also skip offloading templates that use
FLOW_DISSECTOR_KEY_PSP?

fl_tmplt_create() calls fl_set_key() and fl_init_dissector(), so chain
templates with PSP attributes set FLOW_DISSECTOR_KEY_PSP in
tmplt->dissector.  The template offload paths still dispatch
FLOW_CLS_TMPLT_CREATE and FLOW_CLS_TMPLT_DESTROY to drivers.

On mlxsw, mlxsw_sp_flower_tmplt_create() rejects FLOW_DISSECTOR_KEY_PSP
before taking a ruleset reference, and fl_hw_create_tmplt() ignores the
error.  On teardown, mlxsw_sp_flower_tmplt_destroy() then puts the
ruleset twice, causing a refcount underflow and use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D5
