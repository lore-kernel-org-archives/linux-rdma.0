Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637714;
	b=SMyew7AtxJtpQaAZuvzoSFAK5LbVEdV89m+Vb03UdJ7JyMnQhiiB3lw7HKLyi+mGD++k
	 EUlJU8BOtC1+p49wkbasr3FERz7o+HwLZA3ORKX4E9h/uvaZhlybG1BHxISHVSWBqsgcw
	 TuWgyaJfyKU9oGg+ijZaTa4ezOD1xra5J6f0uHJeJDu47mzd0JptQxe+t42AtBP6Yjeoa
	 vjecuCD9iF82JVJPNDWc+fhCY4bNbNpHz4NS9baCmDmGAfowi71x9OgVsdclP82G7fa3n
	 OTz+LFPMSlhQ9lSpjgNXkzq+2BIxbzerdkS3X+8lHT695c5zetmyjFuSAAhICSJQigQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DGavazWgn/0HTvNwdrUIBlzbHiyeVQ7Eg6R4vU3eIcw=;
	b=UM1jiqIJ3myhSWYx/uC3YGJ2pDsm2ctLHSyewwLRIL+n94/b0AuAC/y9gKW8qJGTIjAy
	 iLAOM5gNwRtauHUjG/ZGTtnjJ8PiNe2dGITqd4zq7QSRhR5/UQvkhE6lfgNZQiEERM6Kr
	 SI7qYE7hmBNaSRdNiRhZk3tf68U+mLDf8JrIEfO1twrYjotKU2EZZQnrAGJ246DOJGaA3
	 YNBjB7D50oXg5Um6izxMfheWLvTciQK4gZ4WitA5vRkJunsoksujJCxHgpjY5LIXrp72l
	 TVdFO6qkcqUcf/ywdPT8U0qQhok1PbiSFjc/15Aztu1ttQ92f8o2fB4UzSqcTtV9Blg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmQ57ZKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9CC606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmQ57ZKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66DD1F000D9;
	Fri, 18 Dec 2026 23:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637714;
	bh=DGavazWgn/0HTvNwdrUIBlzbHiyeVQ7Eg6R4vU3eIcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gmQ57ZKTO9TQExShVzBYURHlky+95U5d45gTPUsMRjpoOkv6k1pOTAOE+WWRIU6FZ
	 PRvoIV68CjNqJ+ICXUJIpPbamOl5Q8LAu0p/X8Ae/DBryvmSlzGbCL1Ro2aiWyq82Z
	 7qroLTIi+FcMcV5XslTmvRJrK9iW7XeZkd2KYIk6OE08NIdvdgrobM9UxNLP19eKDL
	 IzFmiBGewtBEjGywA1WiKin4rkjGAckTiziqHWKGqgWgYKhwdqNhu7GZw1q9PrqRhD
	 RZS9yuliY6+U8qv9dms4DqNHKhOGGWwgUmuEnk+3L+f391hdbhxOrI2v+wKKyIgKLF
	 n2/8O9aDzmp4g==
Message-ID: <sashiko-outbox-278831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 04/12] net/sched: add act_psp for psp tunnel
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-4-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-4-toddfreed@meta.com>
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
Date: Fri, 18 Dec 2026 23:48:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/sched: act_psp unnecessarily wired into tc_wrapper.h
  fast-path dispatch
--

commit 0e99be8efa9b9d6f7466ec114f06e63c9095738e
Author: Todd Freed <toddfreed@meta.com>

net/sched: add act_psp for psp tunnel mode

This commit adds the act_psp tc action for PSP tunnel mode encap and decap,
along with its netlink YAML specification and tc_wrapper.h entries.

> diff --git a/include/net/tc_wrapper.h b/include/net/tc_wrapper.h
> index 4ebb053bb0dd6..440907ab5f0fb 100644
> --- a/include/net/tc_wrapper.h
> +++ b/include/net/tc_wrapper.h

[ ... ]

> @@ -126,6 +127,10 @@ static inline int tc_act(struct sk_buff *skb, const =
struct tc_action *a,
>  	if (a->ops->act =3D=3D tcf_sample_act)
>  		return tcf_sample_act(skb, a, res);
>  #endif
> +#if IS_BUILTIN(CONFIG_NET_ACT_PSP)
> +	if (a->ops->act =3D=3D tcf_psp_act)
> +		return tcf_psp_act(skb, a, res);
> +#endif
> =20
>  skip:
>  	return a->ops->act(skb, a, res);

[ ... ]

> @@ -231,7 +236,8 @@ static inline void tc_wrapper_init(void)
>  		IS_BUILTIN(CONFIG_NET_ACT_VLAN) +
>  		IS_BUILTIN(CONFIG_NET_ACT_IFE) +
>  		IS_BUILTIN(CONFIG_NET_ACT_SIMP) +
> -		IS_BUILTIN(CONFIG_NET_ACT_SAMPLE);
> +		IS_BUILTIN(CONFIG_NET_ACT_SAMPLE) +
> +		IS_BUILTIN(CONFIG_NET_ACT_PSP);
> =20
>  	if (cpu_feature_enabled(X86_FEATURE_RETPOLINE))
>  		return;

[Severity: Low]
Does act_psp need to be wired into tc_wrapper.h when it has no software
fast path?

TCA_PSP_ACT_ENCAP requires skip_sw and never enters tc_act(), while
TCA_PSP_ACT_DECAP only drops stray un-offloaded packets in tcf_psp_act().

Counting CONFIG_NET_ACT_PSP in cnt_act pushes cnt_act above 1 when built
alongside a single hot built-in action such as CONFIG_NET_ACT_BPF=3Dy.  That
enables tc_skip_wrapper_act on non-retpoline x86 CPUs and demotes
per-packet tc_act() calls from direct calls back to indirect calls.

On retpoline CPUs, the extra check in tc_act() also runs on every fallback
action call without helping a fast path.  Leaving tcf_psp_act() static and
omitting CONFIG_NET_ACT_PSP from tc_wrapper.h avoids both costs while
letting rare software decap drops use the indirect fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D4
