Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385215;
	b=kYatpN4VRakE4VwRA5l2m4oA+/Xx/CXpNQIsRhjpMMA5jhRM6kEgHjCUWeP4lsshHW+N
	 qsiqlmWj17YW9vzQo73H1pqzGFiSBkwKV6O+GrsiUMFPbQCNbFa39QPMjlCS3OAtlDIx8
	 s9OwJ3pp3q0ZC/GDLAaqxiw8SUjE/X86wy0kushfe1L4Cwwm+szrIkJ+Q6KNj4JysZ97W
	 Znr/dFMAXxm91dnrX0k/16GfXbMsH+5rNhcipVqQ/YKvU72cdrKq3agd4olnS7p5AUtmU
	 +X/jhoNFzD03OPv9kwhyOz0GJhWQmnYctHjNGYZgYsIoxWba+iRSaDA7W7GmiG4ijkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385215;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2sE8+UgxV6c3x7HEoHEW1bVNx7jSfUNZsnEDWDW5Pm8=;
	b=zKsOlw1eMiogvNGuz62wgo7deMTBP8k/NYEUlo96SVvbq8A+d3D+MpoLLRF/gXeE5GBG
	 dGepdo0tKTSmMVqgoUg1V/iAbz43nDEQ/UvBVu9u9p57Mn0Mqj34tdiPLUyYtPOMc2EWF
	 f60S11mw1xSkpfgXR9RpoQKki9H/x632L2UnW/O0oHcLxPNJ9CJspVS7EUa9brS81Rt3v
	 EYhYKo3dBaIqia0MxPK7Ggv2DBtUy09zrTHY3Oi//0AcJykX1osn7jTBpTH6dOMIhzTUj
	 FXtJO1yse6xq6y1GBURiDqbcy14dSZCCFdt5uEcOvgNiigEuZnWNQNEE0A1mGkBv+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhb6OMkl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52721606A32C;
	Wed, 16 Dec 2026 01:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhb6OMkl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDEF11F01562;
	Wed, 16 Dec 2026 01:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385214;
	bh=2sE8+UgxV6c3x7HEoHEW1bVNx7jSfUNZsnEDWDW5Pm8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mhb6OMklHFCCfZhe/R3RreTTmICI2blIcaa0JfknmIGIBrJtY61MJ3nvtdAL5JASj
	 rwX/AFg+PTXZInw/Gr170hWVHVG2Mh5m0A13DaCBUGtzHMUl4EKYVd+ZVxGoDcC6yE
	 hTDOZhVtQwR+wy0pkAU2SC4qlT8DHvrnn/odhg/nC0wQ3/QCzoSs4+Uyt/kGLHwwOX
	 RacHO+29zwBBA3RXWzBfhS0qzuyLvI6QrK/Pmf4Ria0k2cEPAFV+7a5S149t9sPLXz
	 /4Ga0NuRxPk9LElIuzEToXc1X6nuY5wWAK7/xnStv7vL9Dr2FIGjR6U6KH96jQcwdr
	 WZHMwmg7fpe5g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B89392ED32;
	Wed, 16 Dec 2026 01:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/mlx5e: TC,
 reject tunnel keys without a tunnel device
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738521339.786282.9139630378519454851.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 01:40:13 +0000
References: <20261211071934.1730398-1-acassen@corp.free.fr>
In-Reply-To: <20261211071934.1730398-1-acassen@corp.free.fr>
To: Alexandre Cassen <acassen@corp.free.fr>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, vladbu@nvidia.com, roid@nvidia.com,
 jianbol@nvidia.com, netdev@vger.kernel.org, linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 08:19:33 +0100 you wrote:
> The list of supported keys accepts the tunnel ones but only tunnel devices
> parse them. On any other device these keys are silently dropped from the
> match. Following rule is offloaded as a match on all IPv4 traffic:
> 
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>       enc_key_id 5 action drop
> 
> [...]

Here is the summary with links:
  - [net,v2] net/mlx5e: TC, reject tunnel keys without a tunnel device
    https://git.kernel.org/netdev/net-next/c/d2039357c18a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


