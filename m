Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933725;
	b=g1CINZ4S+C9l0qiJ+M8ivHjyxZsxGK73vQKqTuvapiM/MkXOSTGXicoA8rI+fnFN0DPO
	 uB2c3lhy6z31QefRfHvE/HuEl7F+GRE5fsTvgY+hr5fgihGE0RfW/xX7smzqwr/ZpGCCF
	 xPahw7sb10HP34OSXkjN8OhwNWERsZNpWgB5/KtY+Tz2D2DxxEifEeB0TjeSk3SXeWf8V
	 nQYGdXIIeFz3BM39+jELCCXBQf/wg0lJ/ikhArqndNz850pAO+uGNEKNxlR8N47utHfrK
	 /PsrOSPdyjHWuBDnxx/xhnazai0sX8kIUV8P53mmFKLCK+ORMMVirc9m71F9CsifsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YiWJ3ZgdSGk0YM9A2QlS5YPYDGbbfuzm+aQXz/37X/4=;
	b=i28kJRgxLGtTaLw+1SFg3P0VC+jWLYoU7vIAmlb/ySh96MMIxyQvjESKzM/mndfKbygY
	 OQTrjKifkw00Cw1hUoag7V4nKzcbyvAgS/29rHs09hpec0IgL1TZbpT0Uf9xtJcmK7rad
	 ZiUn79kYUVSppXdKm6eadjEst7qK3H8pz7mZA5hdne8TZ9C8LY9GkN4fNC/06fCIiPIdX
	 vTCkugecetka+4ypWRb/4MCJF8ZWu+3CxY17QVj73eToEG2JCXPGwSQrrybA9BAx/Dhry
	 xPj3JwsGGE4tlSJ2ekRwhEymYZOhMniF+EdUpFK4PsNUB7d8rIfwFqhthDfvUTB/25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+KO30Rn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AF6606A333
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 10:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+KO30Rn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66ABD1F000D9;
	Tue, 22 Dec 2026 10:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933725;
	bh=YiWJ3ZgdSGk0YM9A2QlS5YPYDGbbfuzm+aQXz/37X/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C+KO30Rnb5UlHk0NB0lxVBpbGdlPGwYt4+AUrwqYgEM78fBbTRC9gTEmc9IfCKQql
	 4+9mzAED+Su6XeWqrMqPt4BS5vHhHrXpN+ixIievVfpmtayFysU+wkWaiLXJ9Zl9i/
	 RvD45z0DJqlNwrjZJoz+DSMBYtlR1vM0k3ME2nkN11x19EwTfwal+ZAPTR3eaq146G
	 7vrJ1Acbuhoamt5tozOstsudrd62eBUyh+xB+XJMm8UXpIn3gVrxKW88zN98E0isND
	 qlX3xy5jawTJCCAX9W3GrFhgOAnbW8hanJTMag9AfY3axzIk13T8hzCTfY8eWNj526
	 je6lbWJEL5gRg==
Message-ID: <sashiko-outbox-284109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5: LAG, flush the LAG workqueue before
 freeing a member's devcom
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221100106.3190051-1-tariqt@nvidia.com>
References: <20261221100106.3190051-1-tariqt@nvidia.com>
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
Date: Tue, 22 Dec 2026 10:02:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/mlx5: Fixes trailer cites 5a977b5833b7 instead of
  b430c1b4f63b
--

commit 1a9e627a37a4af4d84ac515d154e04d7a5377b7b
Author: Shay Drory <shayd@nvidia.com>

> net/mlx5: LAG, flush the LAG workqueue before freeing a member's devcom
>
> mlx5_do_bond_work() and mlx5_mpesw_work() get the HCA devcom handle of
> the first LAG member from mlx5_lag_get_devcom_comp(), drop ldev->lock
> and then lock the handle. Since the handle is registered by the LAG
> layer, a member unregisters it right after it leaves the ldev, while the
> ldev and its workqueue live on for the remaining members. A work that
> looked up the handle of the member being removed can then lock a freed
> handle.
>
> Flush ldev->wq after the member leaves the ldev and before its handle is
> unregistered. Works look the handle up under ldev->lock, so once the
> member left, only works already queued can hold its handle. Fix the
> comment of mlx5_lag_get_devcom_comp(), which assumed the handle lives
> until the last member unregisters.
>
> Fixes: 5a977b5833b7 ("net/mlx5: Lag, move devcom registration to LAG laye=
r")
> Signed-off-by: Shay Drory <shayd@nvidia.com>
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

[Severity: Low]
Should the Fixes tag point to b430c1b4f63b ("net/mlx5: Replace global
mlx5_intf_lock with HCA devcom component lock") instead?

That commit introduced mlx5_lag_get_devcom_comp() and the broken lifetime
assumption.  Already then, mlx5_uninit_one() removed a PF without flushing
ldev->wq and freed its per-device handle in mlx5_cleanup_once() ->
mlx5_unregister_hca_devcom_comp() while peer PFs kept ldev->wq alive.

Commit 5a977b5833b7 ("net/mlx5: Lag, move devcom registration to LAG
layer") only moved the unregistration into mlx5_lag_remove_mdev(), so
citing it causes automated stable backports to miss older affected LTS
kernels such as 6.12.y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100106.3190=
051-1-tariqt@nvidia.com?part=3D1
