Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639350;
	b=grKMaH1xYxoOu80B474qWj62waBoyx1noI5GWmD/KLz0Yx/pwacX4oQipagX6xPcoApv
	 TXdtcMjPX/MGmc4M9EeWqT229pDdffD9c0PBkcqT7+ZQlGGwhX1p2EFqfOuZb7qCcckqS
	 wZSs3tLXHIvX8uWSYXmvhdIPLHfgP0CrLIWwzgrDTDU2XBYiXeeBdDDs4VERJlsAO8Y/Y
	 cq8QbCsueE/CoGY/1Zb+b7omQSPhqMRK+8VHIh9K5FhFLOvPo3GxKJjCkgf4xb6x/4D0a
	 gcVKwL8YKO+2tTP/+nOgoZlCaCq58IpLqKNcy+e6xqGH9T30aF6WYc+81/PpejkWcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DCSLHy93KYiFgHkcKarAbg/5Dj1bCIF9yuwS0aXqtR4=;
	b=sOCmXFTMahTTkd2A+euLuBbhpo7XlFSjJN0Yj69EGF7oGQwA1U0KBOvgzgHrS0LLHW/d
	 9I7z+diEas8OEBVeV143SfY1Mk0RivnGtUqdvwW+QKSHsY6YmXffjLrqXFuOuup0pzYFp
	 3u9gYOKcKvok2O7+eMNyxzbw9juABROETp3D0p5M1AZ4s17niIWsd+pFazfYOFdARJlur
	 dscHleIQl9wmMGYzP7hKaATqQfLTaCr/2eXte+Sm48gMgsjaWU3CYYxAFI1KSHqf7mA97
	 wl6pY2TKLWEvnBfC8P1Y6DXGZ+zk5j57BwNyApc2coaU1mvOdWPGjqm4P4IU22RMPnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIvNyNYN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B33D606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 14:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIvNyNYN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9A111F000D9;
	Wed, 30 Dec 2026 14:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639350;
	bh=DCSLHy93KYiFgHkcKarAbg/5Dj1bCIF9yuwS0aXqtR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IIvNyNYNKCJ8RQVXFTWB3yMSNYQ3+SqSz0n5oSGobo2x4YIzLlzDFeDijp2SfTV7V
	 5cFa+3X9zJ+rWbUnACRhG8jXHGk9p6/MwUy1abXw6OdQkltYcFCxowGKRUWDeiK0zT
	 jr4e7TjB61weuYxBNYyRyP6oejP1Yl8KJCl4RQ4rLcs04OhG1VJA274f9pbV6MLNL8
	 ntVKG4yoW8eVs58qseiOByOaz697QqK9sKh/HF55Vi5259FmFAsXj8QAjYAWtDUIcL
	 bJlex8d2diRwVNjK9BUIlouh3jbWO9pEQoXmmWImOaLMxsTYOd/IsFmsv5DPqmYH/m
	 19p+iGFiqQVxQ==
Message-ID: <sashiko-outbox-292904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: kTLS, Disable TX pool resize works
 before list cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sicong Huang" <congei42@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230135313.599979-1-congei42@163.com>
References: <20261230135313.599979-1-congei42@163.com>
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
Date: Wed, 30 Dec 2026 14:02:29 +0000

> The mlx5e kTLS TX recycling pool dynamically adjusts its capacity via
> two work items, create_work and destroy_work, executed on a private
> ordered workqueue (pool->wq). Both workers serialize list mutations
> with pool->lock and requeue themselves while pool->size remains within
> their respective watermark thresholds (<=3D MLX5E_TLS_TX_POOL_LOW or
> >=3D MLX5E_TLS_TX_POOL_HIGH).
>=20
> During teardown, however, mlx5e_tls_tx_pool_cleanup() invokes
> mlx5e_tls_tx_pool_list_cleanup() without holding pool->lock before
> draining pool->wq via destroy_workqueue(). Because the final pass of
> list cleanup frees entries directly from pool->list without unlinking
> them or resetting pool->size, concurrent worker execution violates
> memory safety:
>=20
>   CPU0 (teardown)                   CPU1 (pool->wq)
> [ ... ]
> AI-assisted code review identified the race by tracing list accesses
> in the resize workers and the teardown path.
>=20
> Fixes: 624bf0992133 ("net/mlx5e: kTLS, Dynamically re-size TX recycling p=
ool")
> Signed-off-by: Sicong Huang <congei42@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230135313.5999=
79-1-congei42@163.com?part=3D1
