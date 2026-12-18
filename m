Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637715;
	b=2EoOEFRk2I8U9liDk27s2q0UjnaPXODAZjIVt8t65ZNxXcT2YbRLwpny3Od7tkLJfQah
	 9IVgAkKhyt/0W/dvZEFCWGMrEY782GwCCQxNnnJZd/FFaVl+c/Oi9yfontg+M0Q+NDzpW
	 QOvoezkGNORXVYcbf/J7juJymhgzEHwWtfreNYlFh9CUQdTko5PrhOnHYE+K0Kbb5/yGP
	 aXI760CBdjBIk3V6UcPrKgC9OyRSUlbFvflqIjnt8QnHdPOrX3+zXili+b+ixIxEGf683
	 AYicjPGqGPXV4qIt5gQ/V4GAbSHOjBJhiRvtfz9a2xC6yo+EExk74plwobzQ3xab95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cD2bxQIDWyD/LMRGIWjMgMlZwbIbDvPwsmDcwcVS3pw=;
	b=h67y2CMGKVjCTKHKiY8HCB1w4DJI0eC81xxxno5VQHRcbJIyQHF5+WuuarvpCanCrHNB
	 w7IVo0qm17GImV3fRDfCkqK+B45QrZtUZgZdlG5OYTPZKiQPMB6tcuIQrmrpGlsLg8UVK
	 0VvjRQyZKBDvqj6cP4QIY+V/3HmH40vHI3OhI9lN130jqKPBx3a7HHJO6DprP62Ec7CN0
	 f2sTvlANorAyBQL9IDdV12gV3Khg8HjjxLX4odCac3JBMC0cduf9uc/0GKjtN4KicV8AY
	 adtydTYJF/6Z0bvv5hhgUoSJtvlDvBKlb4wr/5OHd4n6PMzpxtG3pnJQJr+cTvIFyiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiFXPaVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A99606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiFXPaVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BC91F000D9;
	Fri, 18 Dec 2026 23:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637715;
	bh=cD2bxQIDWyD/LMRGIWjMgMlZwbIbDvPwsmDcwcVS3pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eiFXPaVyhs5i+9oLDk8VDUlPA8nQD6KXmYS9Wg+OD+4BNGCPmO2rzD9xsKhpFUVSe
	 vk2/PY2Uqqh5EfF17XzQ7Naigr30/ja4uL5XSisUIwkUAmOJxhIWOdjf8AuWzi8XQl
	 H1Xlor7jxeaclPkURJ+0NcMRqGo0TiYcz3N0GT8M8oROS+kHNr9h/Wg0i3V3zKW5rf
	 iiJTUynLo4uLNfAGLDxaDpZGyIIBbg09B6l96tAGKp3e6Kf800PSG82HJ6PNIgZWgB
	 mHy1GYwRE+2Z0qXDut16UQ9YZpCgxjAJcZ2jT3H6fJ8Jp08f6O7meFCWgV7igVIlLb
	 NuM5a6rCFUUqA==
Message-ID: <sashiko-outbox-278833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 06/12] net/sched: limit PSP offload to
 opted-in drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-6-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-6-toddfreed@meta.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/sched: cls_u32 and cls_bpf pass psp=3Dfalse despite raw
  act_psp exts
- [Low] net/sched: tc_setup_cb_destroy() and tc_setup_cb_call() ignore
  psp gating
--

commit 2a5c544d6c9a44d0e7878c7d7c8cba5d9a0d359f
Author: Todd Freed <toddfreed@meta.com>

net/sched: limit PSP offload to opted-in drivers

This commit adds a psp_offload opt-in flag to struct flow_block_offload
and records it on flow_block_cb so that PSP rules are only dispatched to
drivers that explicitly opt in.  It updates tc_setup_cb_add() and
tc_setup_cb_reoffload() to gate PSP rules on this flag and updates
cls_flower to pass whether a rule matches on PSP.

[ ... ]

> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index deea46ff4ad16..1805f80e98555 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c

[ ... ]

> @@ -3694,7 +3715,7 @@ int tc_setup_cb_call(struct tcf_block *block, enum =
tc_setup_type type,
>  		goto retry;
>  	}
> =20
> -	ok_count =3D __tc_setup_cb_call(block, type, type_data, err_stop);
> +	ok_count =3D __tc_setup_cb_call(block, type, type_data, err_stop, false=
);
> =20
>  	up_read(&block->cb_lock);
>  	if (take_rtnl)

[ ... ]

> @@ -3834,7 +3864,7 @@ int tc_setup_cb_destroy(struct tcf_block *block, st=
ruct tcf_proto *tp,
>  		goto retry;
>  	}
> =20
> -	ok_count =3D __tc_setup_cb_call(block, type, type_data, err_stop);
> +	ok_count =3D __tc_setup_cb_call(block, type, type_data, err_stop, false=
);
> =20
>  	tc_cls_offload_cnt_reset(block, tp, in_hw_count, flags);
>  	if (tp->ops->hw_del)

[Severity: Low]
Should tc_setup_cb_destroy() and tc_setup_cb_call() also take a psp flag
instead of passing false to __tc_setup_cb_call()?

The comment in tc_setup_cb_reoffload() says a PSP rule is never given to
or removed from a driver that does not handle PSP.  Deleting or dumping a
PSP flower rule still sends FLOW_CLS_DESTROY and FLOW_CLS_STATS to every
non-psp_ok callback on the block.

Drivers that never installed the rule then log spurious errors or pollute
extack on a successful delete, such as otx2_tc_del_flow() logging a
netdev_err or efx_tc_flower_destroy() setting extack.

[ ... ]

> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index 2c1dd926f6c0c..4b464b0ae16a2 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -575,7 +575,7 @@ static int u32_replace_hw_knode(struct tcf_proto *tp,=
 struct tc_u_knode *n,
>  		cls_u32.knode.link_handle =3D ht->handle;
> =20
>  	err =3D tc_setup_cb_add(block, tp, TC_SETUP_CLSU32, &cls_u32, skip_sw,
> -			      &n->flags, &n->in_hw_count, true);
> +			      false, &n->flags, &n->in_hw_count, true, extack);
>  	if (err) {
>  		if (new_handle)
>  			u32_remove_hw_knode(tp, n, NULL);

[Severity: Medium]
Can cls_u32 and cls_bpf filters carrying an act_psp action still be
offloaded to drivers that did not opt in?

Unlike cls_flower and cls_matchall, cls_u32 and cls_bpf pass raw tcf_exts
to drivers and hardcode psp=3Dfalse in u32_replace_hw_knode(),
u32_reoffload_knode(), cls_bpf_offload_cmd(), and cls_bpf_reoffload().
tc_setup_cb_replace() also passes false without checking tcf_block_psp_ok().

In-tree drivers such as ixgbe (parse_tc_actions()) return 0 on the first
recognized action and ignore trailing ones, so a cls_u32 rule with a
redirect followed by act_psp can be offloaded without PSP and forward
packets in clear text.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D6
