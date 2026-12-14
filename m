Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235340;
	b=dJWiX1Dik+AzWwFW2P3ndRpVThp7kjvOtLYSBY5TqBJFM7IixaD3R7VGwOV73SlPOKHV
	 84UEHUOXHniNsPL/mTmBttpDnL4muYRV/iutOuyR6SxZHdK7tIR3VUYHVKBizMgYPti7W
	 G171Gwoo3TabCcvwSkm1gjyzpE3l/nRFijSK7UW1RLCCl05m/TjogZ4YgbFveOlfcl7xO
	 iYN8OSSl/uw67xKjGVzj2HUoq1SXhJPSFUfRpQqzKjQS5HzNmS2fmdcY+iCS4bjMuaRp3
	 pnmGCjjBo2ZQhi0tYy51W/u7dMJUlXzkDb7JX7TuGQs5a2XzR5t4HwgLf+0aFiJ5vPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rOsrvwfu1b3+fHTGAULBLyGogBx2q+1BaHnNeQPR+E8=;
	b=ASFzG9MNkdoAr5yTNbRX3haY/e2vIHS+AjFUYuQMSwGbC3y/oE0G1f2MpO5pIi37XsSW
	 /JcLfckm8+Jw6+gYg8+H6XTbvzCHfblbm/snO0PXWsJLrcMz1fVHzfqbikl3Qrm1PvuLp
	 +2MnRHMlNPDQLJwtuZcrbwyUTPC8ybEmsVA62kuFUNZaXvcAQFjqyGrR6cYTI9hPWDejf
	 yVU8lg7aWVmR51WOQWolFlytIwH8YJ+QOTLb33SRqJTk+3fjXHe7MolzaRQlbQaT3WW1E
	 YQAgBct9dtmqAKhFv4H2TH8pgvpYmODz5te1s02fUu0Ua7wXx0WSSmZRRuKf8BJ5OyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQJhH2H8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B31606A31D;
	Mon, 14 Dec 2026 08:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQJhH2H8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4049A1F00936;
	Mon, 14 Dec 2026 08:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235339;
	bh=rOsrvwfu1b3+fHTGAULBLyGogBx2q+1BaHnNeQPR+E8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oQJhH2H85UC7iSW0x2fRkIzY5IdXsfcfZeHE/QX1jUEICzmTKK5ziowgfguS4CS3e
	 l3D1nVLjktcj5aTgAMnqHC0ETv3QkKY31VSn06NvoAEVhJCHdabGarqDJ0os8FCSBI
	 xzpI4n0R9M2katwGX47tiYGWeV4lDxnLJd9f1WcsIvm6W0oWWNVyfy/iTxrZDQ0Ty3
	 GVtw8JmB5cWzzUPrxJG4HHxYjWo8VpR5bjn//CQiUbn9ixFEGashKFA2Nb8+Ho4T8w
	 wPWd/7QyuQlRwty/bUw0yfvVqoIPFcxAPforYYoleoZepU76FMmp+3vwuAHg+blu9N
	 yPJXCB3UOYlxQ==
Message-ID: <sashiko-outbox-268054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/smc: kill the SMC-D receive tasklet when
 terminating a link group
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214075303.39352-2-mjambigi@linux.ibm.com>
References: <20261214075303.39352-2-mjambigi@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 08:02:18 +0000

> smc_conn_kill() waits for the SMC-D receive tasklet with
> tasklet_unlock_wait() when a link group is terminated immediately, for
> example when an ISM device is removed. That only waits for a running
> tasklet and leaves a scheduled one pending. The connection is then
> unregistered, which clears alert_token_local, so the later
> smc_conn_free() on socket release skips tasklet_kill(). If the pending
> tasklet runs after the socket has been released, it reads conn->killed
> from freed memory.
>=20
> Use tasklet_kill() for the immediate termination as well. It runs in
> process context under the socket lock, and a tasklet that has not
> started yet returns immediately because conn->killed is already set. The
> soft flag selected only between the two tasklet calls, so drop it.
>=20
> Found by manual code inspection, not from a reported crash. The race was
> not reproduced at runtime and no selftest covers it.
>=20
> Fixes: 5421ec281df9 ("net/smc: abnormal termination of SMCD link groups")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214075303.3935=
2-2-mjambigi@linux.ibm.com?part=3D1
