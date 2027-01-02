Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904764;
	b=2NoY3v7pW/jG+Ag9HeCar5H3eKdMQYtEKptAMqZoVy3++C4/vYtxTW3QTCeIBLD6J5C3
	 ab0W6QoRd+bhM0EUl4HW+wQF/1ZE7DPAipeb/0Y+XKXvAzM+cdR/i6okVFSkLkLNhhrqk
	 vBh76YXMpzM86P+Qgw5GLeDi43MZ/VoUfSq3mUKCEREpvNQ8GdrdzRLDKWXZW0QX5IsgP
	 wsS455fClSc7O9iJLV+bwN7wvED0wM1iWD/eHFxJAzoZAd8e+VHTje8epjEHIRdE9ktNc
	 URKL7zRMRzVTYvbeAWdQ/1pt065w5tzklmIJsvyByoG1gJFJynVlGJVAVQIcLTjj4xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JfTlYxFiE/UGoQu2e3lbtWPzsUtUVvuR8X5J0d76yVc=;
	b=KXT1hpQV8BrLfy4PeBh9raGGef4HE/JUy+PGnVf4b5dbdCUmEw0g/WNBb1qh9OAAyk+M
	 eel68wGjoFSBGsGxEUlbRpb0tXLHldxI3+4TjYHb54ImR5QUMnmdPp0eGkbRL7cb/VHYY
	 3gYIPMQHqQpBvoWoeuAAghNNYbfldcCAVjA4DYDyYcv7+b8I9eR5q9WwjzkUa5keSnHhx
	 oVSQj04UAGVyPmQuGFkQLtSMkzq9+SLjwuOwk3wUt9w4K21nSER4VStlgzsWW+/jDHFTq
	 axAdSn5160nnwtyn1m+WbDij4fuB941dV7reaJlHtmEpE2BAcU+WJkIByeSNXJOThrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmLRGPw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0943606A683
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 15:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmLRGPw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318821F000C4;
	Sat,  2 Jan 2027 15:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798904764;
	bh=JfTlYxFiE/UGoQu2e3lbtWPzsUtUVvuR8X5J0d76yVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JmLRGPw3fitDD//O0/B7kI7SCtu6gig1RWTVdlIgHe8HRBC0bTDK6DryuecPzN02Y
	 68JCwohwJQW+ixu2+Rk2QQ1dyH+HXG3b5Xw1vs9EFvoJw/uRTBugk0bUw21aekSws2
	 ljnCqshXpqlhFqAT9CnQgyDQeNheEBWN/1mwKLo9Ry0i/eXQowsexCAw2xSqAO0+yv
	 JW3Q+d9bhDkr3BM7fSFw0ODJZxQNzLK0gTPJhUJMB1Hk7GzeMLljtJL9gPjvKj8W+L
	 TQhuOy3klxd7VmfpJACm5hx7xzDUEZGeVWWFLq8Nx5zITxvixK3Q/2jWCQrT/OvOSj
	 IBzzOPbT+t9FQ==
Message-ID: <sashiko-outbox-295595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/cxgb4: Clear max_ird on all rdma_init() failure
 paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Li" <haoxiang_li2024@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20270102153507.1625295-1-haoxiang_li2024@163.com>
References: <20270102153507.1625295-1-haoxiang_li2024@163.com>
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
Date: Sat, 02 Jan 2027 15:46:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/cxgb4: missing Fixes trailer for rdma_init() max_ird bug
--

commit 5fca4d0e6f61b9b3d7b6398121d2b978b531f285
Author: Haoxiang Li <haoxiang_li2024@163.com>

> RDMA/cxgb4: Clear max_ird on all rdma_init() failure paths
>
> c4iw_destroy_qp() returns qhp->attr.max_ird to the device's avail_ird
> pool, so max_ird must be zero if the QP holds no IRD. rdma_init() only
> ensures this when alloc_ird() fails. Clear max_ird on these two paths
> as well.
>
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

[Severity: Low]
This fixes a double free of dev->avail_ird when rdma_init() fails on
alloc_skb() or c4iw_ref_send_wait().  Should this include a Fixes tag?

  Fixes: 4c2c5763227a ("cxgb4/iw_cxgb4: use firmware ord/ird resource limit=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102153507.1625=
295-1-haoxiang_li2024@163.com?part=3D1
