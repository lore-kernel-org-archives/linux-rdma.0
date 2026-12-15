Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326211;
	b=2LUWIFlLvbXF2GVEAi7jj2cXE7dX9FujD6oIE9HCT+XiaPNgEWY+O7P1GvLXZFBvh0tC
	 aqyN8YlhjiBvVm8aRnjL4ghUgcrBjp0PnlMAOSmp+BtAft7swHK/z4PStvKw1/p0CIX4N
	 u2LR5hYVtohBBsIoRMX4EdWuLIWGC3oSevdPFSCWR2RNk3Cqg7MmwPW4sA45iPgb4PAAK
	 L6629hPG4BKg2OWtuDkVeKJ1a20kf/UmwiltC+iTipPbjHsQvlrSosdluCqPwtNd1Uyus
	 WTR85LkzQqMzMr6ExU4Y3Avkhs7oaic52LZDzW/2mV1/kx8Apx3ILCjREPXsOrGHtUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326211;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=tWB3VALsJm2Yd2LA+HK3+hQiwNJCwPBGwynE8/oKboM=;
	b=b1OsGSoiozV6yfVJm6GV+tM/2yPqnXRnFZ46Fz6RYCBQrdLlcUGWDdsMFGDiNhMj7E4O
	 hM0FFQHuSZ0/j0sSJdQKfs0Ots9sF4yqT2D/kwuO6RbsrFbPNjzd4q+Q42I+GrWM8B63h
	 nfAGQzy2kY+r1ymZbjM9wx98z0HgR7Q9c++m5f006i5HeTVcc8ZKtdVlPT2FkQVTJgekq
	 5Vt4m9aKHNEyIp8UVWiTzyHaeZUH2HaDsWSnXXqUO/Dz7t4/Go2Iuc2yk+/n+IstE4rDy
	 0NDgdp3ccGu2zApCfwd8P4dVhMJfD9XNG2yaIgwMSTAdriCFwRmynzIlQ+D+BhyhEfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4pRt0+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA958606A683;
	Tue, 15 Dec 2026 09:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4pRt0+J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575561F01564;
	Tue, 15 Dec 2026 09:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326211;
	bh=tWB3VALsJm2Yd2LA+HK3+hQiwNJCwPBGwynE8/oKboM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=K4pRt0+JP3QnnpuyUfIk+R4TcoCEzI0aVfUkGMBS6sYK77jdiUNoprOIQVdCsduE3
	 cmibgyQYKFphTZ3V6HF1hTLyu3VH/lQB35S250VFKO7FkcBpCZHM5sp5MnsGrvwxDO
	 FnCSmKN1Nj9Lt+XHuAFfMynIr3BjH/rG8wCnTEMGr1kK0EfOPUgvsH7I+ISvxvcmPu
	 NnvvGc94bT264nKIIBdPYhOJesRb8BtRnHBKTvaSlgMn5q0BqsT8ONMYE/K7YlBf9w
	 IjYUnlcIywWUBluvEpwzjOHDWc04gxNScf7ZqZR1GceZt09A6IzymsZoY1Q7eDZZUd
	 Hd4WZ82YSqGBg==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Mark Bloch <mbloch@nvidia.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>, netdev@vger.kernel.org, 
 Or Gerlitz <gerlitz.or@gmail.com>, 
 Junxian Huang <huangjunxian6@hisilicon.com>, 
 Maher Sanalla <msanalla@nvidia.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202123010.3914123-1-mbloch@nvidia.com>
References: <20261202123010.3914123-1-mbloch@nvidia.com>
Subject: Re: [PATCH rdma-next] RDMA: Preserve fixed-MAC bond GIDs across
 failover
Message-Id: <179732620663.34439.13449005101321824520.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:16:46 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Wed, 02 Dec 2026 14:30:05 +0200, Mark Bloch wrote:
> NETDEV_BONDING_FAILOVER deletes the bond's GIDs and adds them back.
> The delete clears the hardware entry even if a live QP still holds
> a reference to the GID. That reference keeps the old slot occupied,
> so re-adding the GID cannot restore the entry used by the QP.
> 
> Some providers can move existing QPs to the new physical port without
> replacing their GIDs. Add RDMA_CORE_CAP_BONDING_FAILOVER so providers
> can advertise this, and set it for mlx5 RoCE LAG.
> 
> [...]

Applied, thanks!

[1/1] RDMA: Preserve fixed-MAC bond GIDs across failover
      https://git.kernel.org/rdma/rdma/c/015562850a487b

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

