Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659009;
	b=Pp4hz0Rl7mVv6iidcE3ELrCcM8BNImUkw5jB2f6epv1ox+50VSRu1/5rIfFjcB+07VOb
	 lsXDFeyGLtZi1+F8q3aGstbisMw4yILOMP7DTE05BJynGrdGXMXFssKiGX+S3c0zF3KM8
	 8Z5gvBELvMCSF7Ibn8Rcsxqbr1N3a1exArSsFIlxaRYHJ/XPOQcRSBRRzAhZ428tga5w3
	 4XChPI2CpKbV9MTMkjjwRbMrVMXeYhjlhKBmOB1MMhPtKUBlaACYHCtbb5v15jjgrf9IC
	 CEGBW/8kSCbHZU/2N5qTHDY1ncnCcLTLRJEQAfS43ufsOPFiCJgtrZey9zJsy2iLsAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UaTukwjV5AX/ARpigXYU1ZmewjeJ3taW6V7Yii4EvkU=;
	b=Q8JM43hYSEicVrSMLWDjkCGvUoTzVqTpDW/06FePy3h6QfUp4eTt8acUtUMO7DgCo5nK
	 xfmMuZPTouDpl4z4MFccw3SrlB+ufyrudt/8xWhJN9Mn3J5GqEee3dOpyh+jdVAcMLqW4
	 gFO5DGcuDLhy4M+fK17JGncrSlZZ30pBz2SRBQFl8a47XbAqt88BCr5/C/glpZG2c9lKG
	 tm2CcxO8wQOe2UVZO80DXeI0mMSNeFBn4KeDa16X7t1/hQaCGhWk5m8A8FVm7yZmhCRmu
	 PSk1SfauaBNZPiuWB7tKG05e4gGNIKy1I9T/HnFnsO+a4NZkMFvZkcwYg+tMytLBASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRA81rot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C057606A685;
	Wed, 30 Dec 2026 19:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRA81rot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFE7D1F000DD;
	Wed, 30 Dec 2026 19:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659008;
	bh=UaTukwjV5AX/ARpigXYU1ZmewjeJ3taW6V7Yii4EvkU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RRA81rotYJJ/xwKVjE8iny2w8xac0uUdzFhGbhFEJekr6ipO/3g10Pxt3gscP2bs2
	 EOQb4ud5yaFKRHbOJUN9wgR9XCcUZJUApNix+vZl/cDD7tCH5+9b7Li66IzEfwDK4/
	 wP8Q1RhRlvr5C+ANQj7NIslKcxbT2fLPKty1CMexht8kZfc7HDHJZ9KqoBnjSynSvb
	 c/P07Aw7GEG+5WGh5pGXg+CUtOW4kyLrdallWjXEIE2qJkAH6p7O367oSCeFAkVpoS
	 du+0h4CIPjk0nSAybM5iFQ5lMTFhDF+f0pRpNcocoxhibkqyXhxN6KStIOJIW2wioR
	 KI8ppVABJvE+w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C60380820F;
	Wed, 30 Dec 2026 19:30:08 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net/mlx5e: Fix the error flow of opening the XSK
 queues
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865900728.3646847.1787318699468484011.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:07 +0000
References: <20261228124731.1138185-1-tariqt@nvidia.com>
In-Reply-To: <20261228124731.1138185-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, ast@kernel.org, ayal@nvidia.com, bjorn@kernel.org,
 bpf@vger.kernel.org, cjubran@nvidia.com, daniel@iogearbox.net,
 dtatulea@nvidia.com, gal@nvidia.com, hawk@kernel.org, joe@dama.to,
 john.fastabend@gmail.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, dev@nalramli.com, noren@nvidia.com,
 rrameshbabu@nvidia.com, saeedm@nvidia.com, shshitrit@nvidia.com,
 sdf@fomichev.me

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 28 Dec 2026 14:47:29 +0200 you wrote:
> Hi,
> 
> This series fixes two bugs in the error flow of opening the XSK queues
> of a channel. An XSK pool can be enabled on an open channel, so the
> channel stays open after such a failure, and the next enable on the same
> queue runs on what the failed one left behind.
> 
> [...]

Here is the summary with links:
  - [net,1/2] net/mlx5e: Unregister the XDP RXQ info when the RQ allocation fails
    https://git.kernel.org/netdev/net/c/bd99b0ee46d2
  - [net,2/2] net/mlx5e: XSK, Zero the queue structs when the open fails
    https://git.kernel.org/netdev/net/c/aa58902043f7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


