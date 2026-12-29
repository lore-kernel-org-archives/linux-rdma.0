Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580660;
	b=p8fIBOk5bGqheLaVWsHzzHe9I0vYXXoWcegD1ICcC7Z7k8DTm8lmdcvepajhsA/+iT1T
	 sW5rwmCMFtvWoAXafeRtLUO58mWSOZWfPRmEVc8fRI3hZsqTDLBaj/Cb/+ZTRlT/DGyff
	 6IC6qvPNuecGrX0hOIk372VkUAeaLLWLSG8fug1EHzxuabIXeh/ElMDm2YPaczFzD0Qnn
	 Soipd1zu/3AXS2tdsROGh++xmC9GBRk5/FeYOUlx1Ul8R5nmvKSq9AxC/+1BN3bFymfi8
	 0qX7SZ7bq22L5BVDxOdRifj1aySnmfP6fkiBZ4fIyAoAgDKmhsi1TjwBU7onjW5t1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y53E5rPmDIP7MPb7xcKPKSWblH+jWpF4QIczrgzVvX4=;
	b=rgiH6eBDnEii5Gms8BxJ+6ioCiTJtMvoDXo5tYnvnNYujE9bjoOq3TI7+ZX1bYASLidm
	 r+QjWyCbJGFYtWdwSKO8rndJmyxVhUYktpHWVKcOYI4VtC38Zw+twX7+xqxaBFpv2jxER
	 yUUoGxurg+XgPGYXUb4nH9GWr64bWReUvlHYKURuPyBH5RM9BwD2jtmV6y+aTyhrSRGc7
	 UxV9zD8HMMopXGKqkf+bBNr08e4Q4lXeGCoGewZQhmgs5ti8f9aeDqIEXvbqLP7K5vvXd
	 8OgRkS9+3nxt8PsaIkYINt3FrTAab/8OBcefn4XnUsjiC8xDl5GwJFnCstkrRpv+hQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt+Gha2p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6376606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 21:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt+Gha2p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB081F000D9;
	Tue, 29 Dec 2026 21:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798580660;
	bh=Y53E5rPmDIP7MPb7xcKPKSWblH+jWpF4QIczrgzVvX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mt+Gha2prhNODga8FQlT4Hjc6iT2rYxF99Gt/o0uyhGnJEbukXKh3QTsNlCGW+NAz
	 QHiGoSwTOdAMTBT5I7ThoRJ0qSveRXndPjo8uhkDbgTxcL8mYp6Ut8NJ4go4t8C9KE
	 LSM4KDXGavMBy0VXCFxHOuPB0tTiwDqqQrOUkXx5USSrVB6/tLxqme/GU4/6J6vOei
	 cp7HKlcAPFDEAfV9/rPQxxzaYT15H1Hs1rgUEJ7f2pzCUnH5qC6MFP0atpczsY88ag
	 p0vFdXsm0/RB8DkjMXljS3RdjenGhuHt0+t5Dr0urWkZFl6mxul3rj/zB7pA486sIi
	 jf8sawxwuMj3w==
Message-ID: <sashiko-outbox-292108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx4: avoid devl_lock deadlock with
 catastrophic error work on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229213245.9845-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261229213245.9845-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Tue, 29 Dec 2026 21:44:19 +0000

> Commit 60d7ceea4b2a ("net/mlx4: Lock mlx4 devlink reload callback")
> changed mlx4_handle_error_state() on persist->catas_wq to acquire the
> devlink instance lock around mlx4_restart_one(), and also wrapped the
> body of mlx4_remove_one() in devl_lock(). While holding devl_lock(),
> mlx4_remove_one() flushes persist->catas_wq via mlx4_unload_one() ->
> mlx4_unregister_device() -> mlx4_stop_catas_poll() and destroys it in
> mlx4_catas_end(). If catas_reset() is already running on catas_wq and
> waiting for devl_lock(), both threads deadlock.
>=20
> After devlink_unregister(), mark interface_state with
> MLX4_INTERFACE_STATE_DELETION (and MLX4_INTERFACE_STATE_NOWAIT on a
> slave) under persist->interface_state_mutex and call
> disable_work_sync(&persist->catas_work) before acquiring devl_lock().
> This permanently prevents poll_catas() from queueing new work while
> allowing any in-flight catas_reset() to acquire devl_lock(), observe
> [ ... ]
> catas_reset() work item without deadlock or lockdep warnings.
>=20
> Link: https://lore.kernel.org/r/179120246587.434549.3026247098770560135@k=
ernel.org
> Fixes: 60d7ceea4b2a ("net/mlx4: Lock mlx4 devlink reload callback")
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229213245.9845=
-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
