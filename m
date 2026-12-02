Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234788;
	b=FrTJAi0J/uYGtnpRpmpauiqFg88w1KTud6IlD87u4AfwzdhhhlZdPPxTSqjN9cp1kiKR
	 mDiXL+vbdvweJt9PKdvMKLqeqMmTHwX5ePXoeYwJntvYU6FEXC48yyiDr2Fqs7oyt9vjO
	 Mo0lnT+pPle1FKfy9SitLz1T+i/LqXsjDkZdvcPXUrZ0ZMCbK38ItnqGD+Ft3489lqL9e
	 uwHcD6RwUQW0wCNKeyk5+P26qQQKtAqr10S0Mo0npa0ge/wgmQp4YwH7rXs7Jc1E0rbaS
	 UVRANOngaTEu+DRAduPL12f21zbOKrx8D84eKaXtGrlE8aG5YBLrZ7UG2WfDkQZo2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ncvnjyCI5eIXGYRWBa6FxpUmaSxfmFo/GySC3PoEdHk=;
	b=MUrb+nZMMMIWR5+B88BL7kOfhpWW7BXNQjqkbYhdkupjYDBsXTDgFhBLr6ejZUh5oF3k
	 Oqn9Hu0T7RtSE/rvoGYC5rL4VK9Ws9ouaLaBSw/hqbcowZNQi0vE4AsDIN7mab1VAxCZT
	 xuSGA4gNpaXGsfMUECaNu6hsLs1fjT2qgMh0CqHn9dWSHRS5vMhBszk1uGCoa80kz2QG+
	 MGRRB1BThHgokh0YOWutmlmNJ5riucJvMrApnmT8acQISvVFBNJ7Kz3GRJ99d3uODYlV1
	 pFKEuqVCqS2vhMEnYms+ViXxElXCGYL+OSvklZurjjVxZjl5DiK9yJzeEHkYmK46eow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCHOdUXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715CA606A696;
	Wed,  2 Dec 2026 18:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCHOdUXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E2A1F000C1;
	Wed,  2 Dec 2026 18:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234788;
	bh=ncvnjyCI5eIXGYRWBa6FxpUmaSxfmFo/GySC3PoEdHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kCHOdUXS22DRU63BFqmthuRLMmMfDtMoC7/e3+gCLmVexvFmwrY77tKoYdGEAugov
	 kB7GCsv+Njno5oSFrik2x5KuJ3oukWIDsDFNIn0PosgemecVvh/MmE8Rtv278ZPNST
	 9LCAGV0n2HnxHmuwsXN8hhLe3SjmvSzaK501cPTkd2DzdIqqpZ1HN8S7lnHlcA6KZ9
	 d4vtrTqCGWA3AkD4PPJnYs13/8xl8h09/UlfXdsxo5+HwB62Yvc1vu0wLXauO0iBw6
	 UsvhWpm6654ceaMS1J+m84b63+B/10v/t0h4rwcqv8Hhi3LopRKbE8fCsXkERA/l2B
	 M4TtgGwckxL1Q==
Message-ID: <sashiko-outbox-246404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: close non-accepted sockets without holding
 the listen lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261202175908.4136866-1-zhangjiayi1014@gmail.com>
References: <20261202175908.4136866-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:06:27 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> syzbot reports a possible deadlock when a listening SMC socket is
> closed:
>=20
>   WARNING: possible circular locking dependency detected
>   ...
>   is trying to acquire lock:
>   ((work_completion)(&new_smc->smc_listen_work)), at: __flush_work
>   but task is already holding lock:
>   (sk_lock-AF_SMC/1), at: smc_release+0x3a5/0x620 net/smc/af_smc.c:353
>   ...
>   -> #1 (sk_lock-AF_SMC/1):
>          lock_sock_nested+0x41/0xf0 net/core/sock.c:3909
>          smc_listen_out+0xf2/0x4b0 net/smc/af_smc.c:1941
>          ...
>          smc_listen_work+0x445/0x5040 net/smc/af_smc.c:2595
> [ ... ]
>=20
> Fixes: fd57770dd198 ("net/smc: wait for pending work before clcsock relea=
se_sock")
> Reported-by: syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D621fd56ba002faba6392
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202175908.4136=
866-1-zhangjiayi1014@gmail.com?part=3D1
