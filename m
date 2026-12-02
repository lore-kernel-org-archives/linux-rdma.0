Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241396;
	b=ZTaICSXbteBNYT4PFhaEFdC8j0BUBm5/crrRq2EaixXkIcTeQA71QPovUhv4eYkmDxLP
	 DteczZed/AwlZGqnvMzU3i38nu5QubantQyf//xDpepJa7PMNBaOtwax9P3wWt5tUZ4Ft
	 XCKqyWjkrLj1B0FBibygYE+tTStAuCE/MqrOObzwqhuhEKdOv8oa16H2d5S2t5A1QzsP6
	 QYZGcBE2Wj+giqppdmzHh7AQmkp4/rc5fCGWJNpm8p5QO13v9Z2cgNxWlxR6k9oGni2pX
	 dR7KIsuV5qBh8xYkzO5/DvNSgzVz7+5dNNpCkk9b+qg4FYgNvQNgQvEvbmpDIRikI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ohzwmexLCv3ZyTH5VvqODSlhF3h0E6723roFCRMMUX0=;
	b=xe8yW1RLosJEyoDKx6yONvr8W6aOt5x2IFJ3yzFaCa2owvk1NFhWM00Z7Xe5RD0gC7d/
	 nFyuCSV4hpKl28Qesc/Fkcqw5RavyYyiixbeCdDdmizfYBRDZY9SwpSQT/i1tnwWHq+4w
	 atPSyzJRgCG7A6UNEid+8I2X9Zcg4dS71JLe1UncCxMF1gbOesgIbDv7zSoTb2aphAo7f
	 Am5/go9DBL9CVJm7lvi8RcQB6qHv2Vu3nVTydkMV21tnLeFAakDD3F2VMSOdV1fDNGxPS
	 PAe4OkoAEiitawGRsKRrw9T49+pysk81GKHMl+Wivx07WZPyaJ959VvE46N/O01VdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opFkLaML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5510A606A32C
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 19:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opFkLaML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD091F00896;
	Wed,  2 Dec 2026 19:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241395;
	bh=ohzwmexLCv3ZyTH5VvqODSlhF3h0E6723roFCRMMUX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opFkLaML+SVtJxeuZHd1eqo0DPoSlmLnBWE8nyxj/FDMzAhuEEC2V+3b3EvnDMsPK
	 1J/uQAriHjp8KbW1OELykCQUfWtXsBTb/d6EFTDJx09B7CtZriXLnYs+nXfg8RBi9Z
	 Gf3QiEvaijwYVAmQpHZexk1F+HTErujOx0XqIFTCrTVDWLlMmZ7MAFnvlxItXSwFYQ
	 oBKkagi0CEtgGcjApYJLxypehny7DlyfIpGPdlsiOCA00S51w/NxsVxYYJ//5mel0a
	 4EJ1COx4tG8HEKsOdjkWx1oz9b+GxpAaKFVCkjoeBnRTb8GqzHURQk2OfdBtw4ky1d
	 /9/1l1UT40RZQ==
Message-ID: <sashiko-outbox-246567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5: Serialize command interface flush
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202194338.3593396-1-tariqt@nvidia.com>
References: <20261202194338.3593396-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 19:56:35 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Uri Dar <udar@nvidia.com>
>=20
> mlx5_cmd_flush() takes the command semaphore permits one at a time and
> holds them until it has all of them. Two flushes running at the same
> time can split the permits between them, and then both spin forever.
>=20
> This can happen as the fatal health work calls enter_error_state()
> without intf_state_mutex, for example while the PCI error handler
> enters error state.
>=20
> Serialize mlx5_cmd_flush() with a mutex. A second flush now waits for
> the first one, then finds all permits free and returns at once.
>=20
> Fixes: 51d138c2610a ("net/mlx5: Fix health error state handling")
> Signed-off-by: Uri Dar <udar@nvidia.com>
> Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202194338.3593=
396-1-tariqt@nvidia.com?part=3D1
