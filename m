Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637716;
	b=W42AbtyPhwIo03OOeXRipfR4vmeYnBvw6pc57vlX9NgRFPpljiHIfY9saB7CdNKGItrT
	 6te+hGXVlbwH5cFEZ4D0kBE84T4x0LdrZG/sUDZZUX3qlCa44QxXF8u3Kkpn6oP3SV5qZ
	 2uOywrIJnc8J1vPPLdYJLxvx+YSaXIetrIIDRUi3a7qIP7DxAKALBmH/QOAB3kItfC5s4
	 7kATOony5MB2RZvfA2IonRyEtA3DHAgD55aijxXwkHU3BvqY9B8Y9cHK+/Yttt7rvx9D/
	 0ThMgAGGxJ2TNGg2wnqViQcaZ1NAZX+K+IF3QyDNue7inWIxgVmZ+ygxxXnyOGomICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PKWLHLs7b6zTjsb3iqAMF7ATrGDOetbLBjg7ZlVM70I=;
	b=jqdaImZMrN1T66Z8jGiVO7qQFxTrmqZioMM/OWqGXVDxzFoFqYVCULqFZfDR6tNA3gbN
	 qOuiubiQCg9CA6C1eE6jh89nZ5swwfXxzoJSEYOa9naJlJCgje4p7w6SSFTLiV1thCiQu
	 RH3+nPh8cjobG3lwkAYqCfYqrBCEgtYd1RzgJmj2k+RGwRRRp4KATjkAAm0UXU2ptc+zX
	 ahbsPpWVqlaIn0+7qufFv/5zMISQepANgtrQsYJ5mzJy09wF2s+tsIFGxQTru2aT990dM
	 VZESIgayE82CRScieE8e4MAMPBN1U7dfCm14Jnx6G5KgmVzTKNv7rhmSzbm7/q3xd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+K7WP5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6ED606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+K7WP5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B6B1F000D9;
	Fri, 18 Dec 2026 23:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637716;
	bh=PKWLHLs7b6zTjsb3iqAMF7ATrGDOetbLBjg7ZlVM70I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i+K7WP5Zp6wpJFVE5HVZBai2VnqJcj5fGByNX3Nx0+fJKA/m+Sq6tqDVa1DjBMakM
	 5Anyl52PFGWdZv1yChnrZ6w3WkRCKj6WcP6MeYi8U/VMwn8GS9JAYWd8YnG9N3EK50
	 1CybwBGE4z9GLgDOeSFI6AghzRsee7WlynMY+EYAjkKxfmaVNbZ/27rPE9GNPiXRWL
	 rdv+P3OcoB+slDAfx6wQJuSxc2aA9zwLPdTqZZ5A97IRIvGzjijFA+784o1cD5hQt8
	 Tta2fUENM3TqD7hGjuu1Vdy9cYcyTaiJmBAwLjlHcWETUa3aDQV3/7wD63+CdftuOw
	 5bRfoCey0b4gg==
Message-ID: <sashiko-outbox-278836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 09/12] net/sched: act_psp: report hardware
 stats
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-9-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-9-toddfreed@meta.com>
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
- [Low] net/sched: act_psp: data race on tm->lastuse in
  tcf_psp_stats_update()
--

commit 2864f51dc13f322379a5bede07fb42b15023d798
Author: Todd Freed <toddfreed@meta.com>

net/sched: act_psp: report hardware stats

This commit adds a stats_update callback to act_psp so offloaded psp actions
report hardware packet, byte, drop, and lastuse counters.

> diff --git a/net/sched/act_psp.c b/net/sched/act_psp.c
> index 41847e4131255..60e96a5377573 100644
> --- a/net/sched/act_psp.c
> +++ b/net/sched/act_psp.c
> @@ -355,6 +355,16 @@ static size_t tcf_psp_get_fill_size(const struct tc_=
action *act)
>  		+ nla_total_size(sizeof(u8)); /* TCA_PSP_ENC_TTL */
>  }
> =20
> +static void tcf_psp_stats_update(struct tc_action *a, u64 bytes, u64 pac=
kets,
> +				 u64 drops, u64 lastuse, bool hw)
> +{
> +	struct tcf_psp *p =3D to_psp(a);
> +	struct tcf_t *tm =3D &p->tcf_tm;
> +
> +	tcf_action_update_stats(a, bytes, packets, drops, hw);
> +	tm->lastuse =3D max_t(u64, tm->lastuse, lastuse);
> +}

[Severity: Low]
Can this plain read-modify-write on tm->lastuse race with concurrent updates
and move the timestamp backwards?

On an unlocked cls_flower ingress/clsact dump, fl_dump() releases tp->lock
with rtnl_held =3D=3D false before calling fl_hw_update_stats(), which reac=
hes
tcf_psp_stats_update() with no lock held.  Meanwhile, tcf_psp_act() updates
p->tcf_tm.lastuse locklessly via tcf_lastuse_update() in softirq context
when a decap packet hits the software path, and tcf_psp_dump() reads it
locklessly via tcf_tm_dump().

CPU0 (unlocked dump)              CPU1 (softirq)
fl_dump()
  spin_unlock(&tp->lock)
  fl_hw_update_stats()
    ...
      tcf_psp_stats_update()
        load tm->lastuse (T0)
                                  tcf_psp_act()
                                    tcf_lastuse_update()
                                      WRITE_ONCE(tm->lastuse, T2)
        tm->lastuse =3D max(T0, T1)  <-- regresses tm->lastuse (T2 > T0, T1)

This is a data race on the 64-bit tm->lastuse field (allowing load/store
tearing on 32-bit architectures).  Because max_t() writes unconditionally
even when lastuse is older, tm->lastuse can also regress backwards, causing
stale lastuse values in dumps and allowing tcf_dump_walker() jiffy_since
filtering to skip an active action.

Updating tm->lastuse with a try_cmpxchg64() loop only when lastuse is newer
would avoid both the data race and backwards regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D9
