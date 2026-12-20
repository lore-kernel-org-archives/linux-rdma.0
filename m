Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759950;
	b=5sLMZUPg+D4NvYbqkqjLrdFzCSuqzgAuFxt7nya8RukuUAM23Exev+/FVc+UPRen5mYi
	 o6JMnbgFBTa9lbpVpr8kMJ7Q5P6LyEpPErFsWbvlv1VR095UkzztEt6icwYvAaAe9w4eO
	 Seq8kO3eg7Wf5q1lQaYkn9+nzQBMu4KXU8sWN6sGpoaLzLKR7IEfkLLYg6KgUBNnrz5ls
	 rVu+w6hmfNmvMXX/QZ6VDzMq4cIFQoLjvzcc/Y6JwvoO+GdvSUGM2vRH9fD45lU0aZ5dx
	 UMALRBB0GJwZyhadwO6pzx+hD3/rSULeiZpmp0BLAvw5ab03up64bA1kZaQoi2luj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cT80TFi7OA+CLNNzk5tUHGwatB8Vi+b53zlLWFADDxg=;
	b=S4shLej5V22aOmW30x/QU5zD0S42esa4RVG9hZtmCLiMtYT85MWXGb8AQq3yxZzwLyLB
	 3wviyKw7wYyBKh6ICKQ1IU692sQI8c5hzvDYMUORAvK5GyzxDimB7TY3TXrNw2cW9ru1U
	 +X33wXNmkiLsSse/7Kyi/Q+5erR6C1Yaj+VYECjfXMK6fZiX0fzlnigrW/zZkblWxppY0
	 Bk3eDz1131NC/5RbTSdKzgcxdOnxK7tu8VC9V8q1vrb8Exr6lTvV/cEPZY/QOV80bdJi0
	 38XvtQUZ8jpV/OnSmop7sBgJPoky7OH072agKqf3cs1BGQbYRzx66m3A+bJfmN0tSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3uvfrDD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1412A606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 09:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3uvfrDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D241F000DA;
	Sun, 20 Dec 2026 09:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797759949;
	bh=cT80TFi7OA+CLNNzk5tUHGwatB8Vi+b53zlLWFADDxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P3uvfrDDr75wo0qjXwa1ALWZk/VqAUNOf1P8g8f3LyEvWBcBxvqKzS39Q5zfUDun/
	 aRXLDpjOAdGOTy9zZ4lkWYPlyaYN+3IQtTpHNVxBObbSB7NYun03xbtO8Wd1MJa464
	 EaDqg8LfalP57qAcgPtOam6OskDb29qOsLQucIAEU6dvWjmnf+N395pFlZzm1ihtE8
	 42RgwPyJzO1N5+JzCEYv+WD3Yb+eySN5KxdPZZp0ckIbaROm8SikTLeB034WnwRfey
	 5ZmUNeNw9Ch83a4K9J7cF55nNJ2i+NhLSrOZIiHmRTns64uCsNuLlCab5xqnYMhDzG
	 GQ9TDcEx4jHnw==
Message-ID: <sashiko-outbox-280236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: save NIC TC table error before unlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261220093510.183504-1-junlin_0118@163.com>
References: <20261220093510.183504-1-junlin_0118@163.com>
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
Date: Sun, 20 Dec 2026 09:45:45 +0000

> mlx5e_add_offloaded_nic_rule() creates the NIC TC root table while
> holding tc->t_lock. If creation fails, it drops the lock and then
> reads tc->t again to form the error return. mlx5e_setup_tc() sets
> unlocked_driver_cb, and tc_setup_cb_add() skips rtnl_lock() when
> lockeddevcnt is zero, so flower replace can run concurrently. A
> second add can replace the saved error pointer with a valid table,
> and the failed caller then returns that table pointer as a rule
> handle.
>=20
> Save ERR_CAST(tc->t) before mutex_unlock() and return that value.
>=20
> Fixes: b6fac0b46a1a ("net/mlx5e: Protect tc flow table with mutex")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220093510.1835=
04-1-junlin_0118@163.com?part=3D1
