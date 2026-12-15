Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303609;
	b=BbA3Y7YpUtiIl46VcXCTw85laTSsBy7znmwPH4XnuElGDPd8ZkEpd/0FHNnDvf8H410U
	 C+kHEsap3DEDUe96FWtuzq4QbCS/pbbvrcl1ltxT995cNdkvXJb9hBHQ1kWvAL4FI0gt0
	 zsS022pnLfrUd/M49jHHfbUXX0kcMEhUad2NuZuVqGXV/o3KPRE87J2C0PfKGd+dR8l7Z
	 ZadLAZXHvTASdCQGE3hsisnLe+pr7L2r4ASReSPNRnBnp0pDfug4XP21y5RgYNq+QxKh3
	 NbtR2BnKIvxmv7gBpT/3/6etdXiCdbS4jbfPBHucao6ofY+EWKDnMvNpseZDeawVRIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=clwsBXe8At8CET+pOQ7JH782k/ibSYfUzmTZjFw/ph4=;
	b=tDFk2Zc96TC12p3CpmWLZBh1+iCeNpTIce26pwpnyp8nKlxenGOZY6D1i16R7auBw9nv
	 bth1EcQR3bwhqWwwdIgpU9WGVvAMK1ithr6vmu+h4Rbf9RqTfxmRMCvVd23VZzTdpHrMT
	 KJKOQ08zuATqrXkKJQPDfSpad31sFj/EQHadMffL4kyLqQZ7ClkXySkygjaqcwIRoR0iU
	 eAblyWleqW9kfGMwyj1yeVkKZ9+cAG/EMf9zmvJbzFoiYM7YDbs5PRKicPGz1QKNHTmEB
	 i96FgwjRUDFucsl+pLqNotAXNtWH2fRD+rV/LWtrFpAAKC9JvC3rCjwdOs3AdgIoThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U8//WgBn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5738606A32F;
	Tue, 15 Dec 2026 03:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8//WgBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292681F01566;
	Tue, 15 Dec 2026 03:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303609;
	bh=clwsBXe8At8CET+pOQ7JH782k/ibSYfUzmTZjFw/ph4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U8//WgBnrPwTIng/rEZfWjBlPbxkbPyjbsC4lvAA/hlw5TC18i523fql/wdPmpDoG
	 5AFWf3DP0gsIlnw/csjWIDNmme/AQvQ0mFm+zrB3hMeqy/mVkpV1fAf9GN7I73C3/w
	 bWdfl91fGyVuGsRZ+jPmXs5V5eThvOkK0r30lqqvHmdFVEI5SCuBh9JjrvV5apaGOP
	 HjrwOIuu/rNt3Qrka7PytNOc+fPdpMCoaOHUHLK4GtYImykeMjx3mBK2u/6/lWkaby
	 2Mkh5RyCbMEsdCx0sRgDxCByXS8ky8U9J/kcf/n4TebviJJUZauBigXesx9n1uPS0/
	 0/yDRf5P7yfQQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA983805CDB;
	Tue, 15 Dec 2026 03:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net V2] net/mlx5e: Drain old TX SQs before activating new
 channels
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730360765.3819725.17417643639662401715.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 03:00:07 +0000
References: <20261210091312.2494124-1-tariqt@nvidia.com>
In-Reply-To: <20261210091312.2494124-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, cratiu@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, jacob.e.keller@intel.com,
 leon@kernel.org, linux-rdma@vger.kernel.org, lirongqing@baidu.com,
 mbloch@nvidia.com, richardcochran@gmail.com, rjethwani@everpuredata.com,
 saeedm@nvidia.com, horms@kernel.org, vadim.fedorenko@linux.dev

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 11:13:12 +0200 you wrote:
> On devices with tis_tir_td_order, the old channels are closed only
> after the new ones are activated. A flow's WQEs still pending on an old
> SQ can then execute after its newer ones on a new SQ, reordering its
> packets and corrupting kTLS TX records.
> 
> Drain the old TX SQs before activating the new channels. On timeout,
> close the old channels first, as before the deferred closure.
> 
> [...]

Here is the summary with links:
  - [net,V2] net/mlx5e: Drain old TX SQs before activating new channels
    https://git.kernel.org/netdev/net-next/c/26db42b8baeb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


