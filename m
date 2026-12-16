Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393622;
	b=fy+ox9494EKAY28eWqqkxE7OYNdMlOfPHQ5SDkHRn8zoLi/Z8EJ1166uPgMl9dT4bQZV
	 pxX5lFdSKxYe/oNqDBLUwZyBCGnAeGKbGU0h5ncEAvdmL9U+f353NMU9jiSIIHFVTuPlD
	 CMVyK+uccS/M9iYqHth4mMZVWV+8tHP2BpxSBurji73GORt3FT1oi1t02iciTTdh+uK/V
	 7usY7PmFz/h1+dHzaAqHjzulw1eElZqe3gu0TmLH449rZ1MlcUASmV8X73yqDZBgpVCW+
	 r8VHakR5ncon05k7TOpNAlg4vJZWQ+KwqwjXzRT7uSMtWQB5rkTYYHINJpLKTtM0dZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393622;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=N4vtC8dWb2P5QN2IQLwqyZXaIzmzwpQzzrJ5i8nRXOY=;
	b=EbreIXWCD21gEZoE2JYzF3JhVkTwCC2Y6BJ+9bsnw2CaGOMJ5MKTou3lwt0ttDDhyEqe
	 FGkJoDLWXmOBsnSdEsOBqSJPzhuvcMQqj4WreSVXGTiuCEmM3XtAbAwX9Q+0ZD8XmSoR1
	 9cbZZd3YLx1yBOwvkOWzEX83pHlIaaiQ7RwIadHh7T089ty4lc0pBFynaOV424Vi9ZlWM
	 Zc4ZuLOdsBTfKgUaiWDdsqkQpNXXg3vyVvpiBsy/Lemuvv8JRwmDrLhzI32gxDIqBVwaX
	 1vxIYud1RYr410HB8TbJSvZ7AcTCrJZdG/peLZCUbyquOT8IHJpoCuh9PG+QV4zgtaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs4qakDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79D4606A327;
	Wed, 16 Dec 2026 04:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs4qakDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6337F1F01568;
	Wed, 16 Dec 2026 04:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393622;
	bh=N4vtC8dWb2P5QN2IQLwqyZXaIzmzwpQzzrJ5i8nRXOY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Bs4qakDNmB2Le+po6M/WxM76wP7i+BPQlUPta+VJFLNVzEG6Zxdx3I+KYEawBd5QE
	 Vf2tz2HH/Sp6D69TyGjD0Qfimu8ntqlFLQsl5rkiX7v9BEw8tqFHChWgfBTedoklQk
	 7xwzUZ/XripJSSEaf8+MI8BF2SX+vxFwUMO+XaUpmc+cQ3D+G3HX28YcFy8FsB2ZlV
	 x+m1VmNcZzbNvNsLPfkzLGLUwnZFl8z0ZlOSl6BgvV7UUhDtmrIC3ksQkABkBntekV
	 eMR29nnLnSRizHvLY+ktdzNT7clJQoOI4tbfruGJoPMAPUC2dspeBcHVZRcgCnCI4l
	 GvmPdWJQre62w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599C5392ED48;
	Wed, 16 Dec 2026 04:00:22 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2 0/3] flower offload: refuse a tunnel key wider
 than the VNI
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739362089.846116.16514977346637867476.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:20 +0000
References: <20261211072315.1733689-1-acassen@corp.free.fr>
In-Reply-To: <20261211072315.1733689-1-acassen@corp.free.fr>
To: Alexandre Cassen <acassen@corp.free.fr>
Cc: bharat@chelsio.com, saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com,
 mbloch@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, oss-drivers@corigine.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 08:23:11 +0100 you wrote:
> cxgb4, nfp and mlx5e match the enc_key_id of a VXLAN or GENEVE flow as a
> 24 bit VNI. They truncate a key above bit 23, and the rule then matches
> another VNI in hardware. Software never matches such a key. Refuse it.
> 
> These were patches 2 to 4 of the tunnel key partitioning series up to v3
> [1]. Its v4 [2] drops the enc_key_id mask they prepared for. They now go
> on their own.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] cxgb4: flower: refuse a tunnel key wider than the VNI
    https://git.kernel.org/netdev/net-next/c/108945c6a3f0
  - [net-next,v2,2/3] nfp: flower: refuse a tunnel key wider than the VNI
    https://git.kernel.org/netdev/net-next/c/42a556c8a9a6
  - [net-next,v2,3/3] net/mlx5e: TC, refuse a tunnel key wider than the VNI
    https://git.kernel.org/netdev/net-next/c/31038dca422c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


