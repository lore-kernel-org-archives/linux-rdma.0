Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500006;
	b=ejr7LaqPr1G5u4SshSARndnFgXMii62luZDqI/RZgtqYpN3dtim+HcNxr3EFoOBUXtIc
	 GDxMJH2wnNcneUg+NjMT8QloSu3JIPUTtZ/JmgzaMCkBa9DYHkYLsbV3La1L0lpNNyYbs
	 iutYJ04MUE5SD8TBhSeG2qXkN4Vwa1B1RDYPHYpN5j3dSBwRtNffVfLz9N3pgIe4D1Avc
	 H7H9ECN6+ekDDo7k3j8N04pPaiuRlL0jHF3yeiMJoMuVCgsR0ZosLcUcPkwEsyDujPnzq
	 cvwwl009hZA/6u0OhVT8cDCsARFeCmqHy/Obhqcy2/Pdxc6q2DCOht6bYoao1qU5ouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EoF3gYRHxHgg2jAQvdJfno4r2rKHLUN6/wnNG1P02cg=;
	b=Gp19ODUWTas0aNC12xZAQc80AcvuDEgicu72RtyLIeQOnppOLA6UuGM9iUCTEvkEoTPl
	 DaYyoRhdyWb7kDppPt/yJsHnd2jbccopKKG6sg4sphJb/1LDSI0P5gvxqmCuvt05wXb5t
	 Ch2O12ep59r7tIfYVChlgZshHOOBZCz/OV12EtU0hwHVZ+m3doEuJ6YoMsiKXmEX1jDjL
	 aKGuNS/Sez16BfuHnhk7MYI+3Oftn+fa1DYju81/Loy8gvXyYat69vmflyVXqNTXgONcf
	 PFTlPXHWiJ27Vht8b/Bh1z6gDvMMbZUXYOHxJAWptzQTy9sXelf/p3/o6qFLwa4CTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmoEGysq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFB0606A31F;
	Mon, 28 Dec 2026 23:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmoEGysq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83DD31F000D9;
	Mon, 28 Dec 2026 23:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500006;
	bh=EoF3gYRHxHgg2jAQvdJfno4r2rKHLUN6/wnNG1P02cg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LmoEGysqfxX+nxbGOAuRjTZPeBcs77NuQNBW4w4+A/yRxTP07fKu57V8XWcO/oyO8
	 nLTvIvQb0YKa4No6vNR6K5BDemeMdkOZ6An5MKJo/Xrp1Hg7Fxiwl8eiyQrTOIprkC
	 0+RBGOSFPnJkOShh4MSko1xDW/yMi8aoEEXMKkNpYpjKjkz1IPkTQOuTWXJwecHjvb
	 E3V6Yo9dJr0T+xA63E2NCNCh1OmbJ7kZ4nkbF3spUYY7pZc6eEICpts+tHeM3UWr33
	 pjWcSSf+fzAg7qCO5HvxnK0P0egntDiZaM687t15IPuETKaVBXhHLChfjk6whG1INy
	 8a13eLJ5dB96g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BFE393106A;
	Mon, 28 Dec 2026 23:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: Fix unbalanced fmsg binary nest on dump
 create
 error
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850000530.2058907.10013283705389434443.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:20:05 +0000
References: <20261221235657.1021300-1-bailuyao1997@gmail.com>
In-Reply-To: <20261221235657.1021300-1-bailuyao1997@gmail.com>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, michaelgur@nvidia.com, horms@kernel.org,
 shayd@nvidia.com, jiri@resnulli.us, jbrandeb@kernel.org,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 23:56:57 +0000 you wrote:
> mlx5e_health_rsc_fmsg_dump() starts a binary pair nest with
> devlink_fmsg_binary_pair_nest_start() and then creates the resource
> dump command. If mlx5_rsc_dump_cmd_create() fails, with -EOPNOTSUPP
> when the resource dump menu of the firmware does not list the requested
> segment type or with -ENOMEM, the code jumps to free_page and skips
> devlink_fmsg_binary_pair_nest_end().
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: Fix unbalanced fmsg binary nest on dump create error
    https://git.kernel.org/netdev/net/c/48e16472a3ed

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


