Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637715;
	b=0TJ6ulUjM/+qSLNfz9Enwo80aTQw30E6EuBvUf9Le6YPTzJTDuJw6FdCQVKtC/ppoE5A
	 fhT0UpZzRGzxcXSUJJ48JjlurgMdOlOBnKBqyWQuA6Zr9KMKIlog7fcdIXlmZJYziZLGc
	 XvLVAb8RrVj7Br1W1FBgfoLA6ZXRNAbz32ZyoEDOQxMKmuSNBQMWNGcWRJbt0V7WksvEa
	 Vqy5pyrCvoiBFUw3bCbL5iSm8TWJK+95GopSmbAmVKT3eSLR1BsYyiD/BNC5Nh8+4da4q
	 1gbfp8cy5gr4QXWkcn0Qw3AGYZeie1fSZVpUUeHseUbORAp/F0sxePxBbiuL7qGunUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7+vUny232YVa4a0RvsdaRKhEliIQQ63cYH6UF2Xtjkw=;
	b=w+yhT3q213VLKzpeoyAKkCifHhGPiWpmIC5yl9vQ5feBoDtfdCXSbUpYYhojW7X+gebx
	 RBJ4Hrf9Mst3PvqsqJhpbJmGusHTNCRhSnlclO3JSM0fW4ZI8WIyKojiyJH6ZoHhmuB8d
	 nyKk1udpaM8ElzWJ+xhUxOgE6cI9uKJMX9RlQhfXxkb+EvTNHIrn7st05JjV0CzJe4xVW
	 sAcMHdDNuORLE0tsMfYfs1lVHrJs53ZBFUM/iSzus7yhXJhA8hk7jZvAFuJWpKggl0lBz
	 9QclbW3yqGu2lwHJq01lyLF2eliaR6nyHlt3vSQpONflvKwg2S/WT4iJsVlRSLo2xhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moaUrgnM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC6C606A331
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moaUrgnM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862971F000DA;
	Fri, 18 Dec 2026 23:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637715;
	bh=7+vUny232YVa4a0RvsdaRKhEliIQQ63cYH6UF2Xtjkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=moaUrgnM/x5vzQV4mPBL1q5yitm44Dtx5ZYBTayu1U93O3cOa7dtEm5J/cREs6tCv
	 zuXw44wx07Sdvx8RWNp7doRXBlsJNkjicBf6xTcKIQG1CwAJ7jNiB/6m9XOR+PEdhW
	 5FTN3LXiHuH+TfssaJXx2NJhQIdUkHIsdrUZHlnkVWbOQMGoB8yqA6bcK1ksYS4UMj
	 p7am67ZpL9h4OHuQF2UNsv20/E+VsNTLxtRrnPgNx04+kox052hDph1BlFruROszbD
	 pKb+++CC33NEjirFNu9r9sOSkRPModf5D///lIwKneTJcyT50xvMzWlHEA202ExsEd
	 +x2H+Doyx9fcA==
Message-ID: <sashiko-outbox-278835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 08/12] net/sched: act_psp: add hardware
 offload
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-8-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-8-toddfreed@meta.com>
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
Date: Fri, 18 Dec 2026 23:48:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/sched: non-flower classifiers bypass psp_offload opt-in
  gate for act_psp
--

commit 734a7b1eb3973f387186e87e904776c04f375e93
Author: Todd Freed <toddfreed@meta.com>

net/sched: act_psp: add hardware offload

This commit adds FLOW_ACTION_PSP_ENCAP and FLOW_ACTION_PSP_DECAP hardware
offload support to act_psp and gates cls_flower rules using these actions on
drivers that opt into PSP offload.

> diff --git a/net/sched/act_psp.c b/net/sched/act_psp.c
> index 7251fa1179f38..41847e4131255 100644
> --- a/net/sched/act_psp.c
> +++ b/net/sched/act_psp.c
> @@ -355,6 +355,68 @@ static size_t tcf_psp_get_fill_size(const struct tc_=
action *act)
[ ... ]
> +static int tcf_psp_offload_act_setup(struct tc_action *act, void *entry_=
data,
> +				     u32 *index_inc, bool bind,
> +				     struct netlink_ext_ack *extack)
> +{
> +	struct flow_action_entry *entry =3D entry_data;
> +	struct tcf_psp *p =3D to_psp(act);
> +	struct tcf_psp_offload *o =3D NULL;
> +	struct tcf_psp_params *params;
> +	bool encap;
> +
> +	/* Only in a filter, which goes to drivers which handle PSP */
> +	if (!bind) {
> +		NL_SET_ERR_MSG_MOD(extack, "psp can only be offloaded in a filter");
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Can non-flower filters with act_psp bypass the flow_block_offload.psp_offlo=
ad
opt-in gate and reach drivers that do not support PSP?

Only cls_flower updates its call to tc_setup_cb_add() via fl_rule_uses_psp(=
).
cls_matchall (mall_replace_hw_filter() and mall_reoffload()) now emits
FLOW_ACTION_PSP_ENCAP and FLOW_ACTION_PSP_DECAP via tc_setup_offload_action=
(),
yet still passes psp=3Dfalse to tc_setup_cb_add() and tc_setup_cb_reoffload=
().

cls_u32 (u32_replace_hw_knode()) and cls_bpf (cls_bpf_offload_cmd()) also
pass psp=3Dfalse (including during reoffload) when exts contains act_psp.
Drivers such as ixgbe (parse_tc_actions()) return on the first recognized
action and ignore a trailing act_psp, silently offloading cleartext traffic.

This bypasses the opt-in gate added in commit "net/sched: limit PSP offload
to opted-in drivers".  Should cls_matchall pass
flow_action_has_psp(&cls_mall.rule->action), and cls_u32 and cls_bpf check
exts for act_psp before calling tc_setup_cb_add() and tc_setup_cb_reoffload=
()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D8
