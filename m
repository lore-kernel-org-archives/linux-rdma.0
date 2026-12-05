Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460182;
	b=a/YW2t+fvX3kRRmZLFZ3FTMykum2b+9gsqP0Pr76WCoLQNcvtKSr4aFZUT0zuqNLeCkF
	 Xufckm3YV1Y/I3erFk46No8TM812uhiJblf0WM2pxxTNyCmjfM4L1o+teQaMin8WWvmdU
	 joMU6y4kZ8qVt1OCY7d39ZHU0Cv9smJ38kbBrghqSpapVsIxL+RPLuZcZLDpx/tU+lev2
	 dc99snr2AEDbMsrYRTIt96MpGWpD1vBM/7wSKQt1Dh5R2OGyzeLAs5sz4YttEJsMZ4Ipa
	 PMGIgYJ9+MFAGdxX2YClpYn5Fl6E37iFBicBpNe2O5f4ijN1szFunUGOwLnwow1HOJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uhluMtel3iaGMRAS2vjKOvRO0hK2APKXyooXz0tNpgE=;
	b=YN9IdC43RPJRA0pdgkP0lD2mvjtNgGsqsvYvdTtzPdh4tz3j8T6B3xqh1ukMx5S5VthT
	 HY8QZpddoS0//Z62UQjV8H4DqFmL9/QInywgBd4+fS5g+KW6FKPQv7Yc5up7Besd/FC68
	 FoSxS7ilDZSNz5R9X6GJK8QZwTGCDUDoJMVX0gBqvKG7JOgvTyGnxQyFawW4EMl/LiiHF
	 d7i4Y9FL0vRebmkyKuYrDEJIlghYcmA4qUZjD9yG5bTxF69ySb60uSMevKNYSKPFALz+U
	 OnX57WJ6FT+3YgQ32PiVeGudO3psTYdNLx95dm+UQhi47aQZC79nTZZWaRMyP0dQwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCYrKziF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10085606A33B;
	Sat,  5 Dec 2026 08:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCYrKziF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1ED1F00A22;
	Sat,  5 Dec 2026 08:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796460181;
	bh=uhluMtel3iaGMRAS2vjKOvRO0hK2APKXyooXz0tNpgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bCYrKziFmPbRgVjSbbCIlXV2tIz/4VUHWeJ/C87IjICufWXNyQOK0xm9NbReZZSxQ
	 XNmQgdJsQx+9D5P/eDNuIH1zA1HczMvqAIPrUBag+T5a+CugGQLwze7HoLemqJvcvV
	 QZLtPgOfBbroGaorinjjlrjP420UHuMVrZOE5JP69IO8HFOt8OTiL3yMGd9qtMFALq
	 B9xFbzwVMN9wiKKOQsJT6I5y0rUkfRv66qV/ktOcz+aQUmQqbJYS3ihuSyCooe5nQo
	 f/Lwtf3veyq0RaNDJgWBxS6onrPriDKKNAyOO7wKn7v2mjI9bQHHGnCP+tKg3YvJCG
	 NlvokNk8qzExA==
Message-ID: <sashiko-outbox-251292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net/smc: close non-accepted sockets without
 holding the listen lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261205082648.3076069-1-zhangjiayi1014@gmail.com>
References: <20261205082648.3076069-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 08:43:00 +0000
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
> Fixes: 39f41f367b08 ("net/smc: common release code for non-accepted socke=
ts")
> Reported-by: syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D621fd56ba002faba6392
> Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205082648.3076=
069-1-zhangjiayi1014@gmail.com?part=3D1
