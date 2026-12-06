Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530817;
	b=fJLyQl0zinFEzrx+TMriyLEWhFy9KtxUjkUu/FyLumJn2whJ8vkBWkAszKpyQXs44Bl8
	 ekQ44HS1AAKm8Kq+SZpers075gxbW3TTO6UgRTAtlaIKlLGD5v+DUAXK/d8XPSnGZHlQV
	 RfXwmZ6umidc2/0nN2pMBYO2xM9jkYOu3BoyTrMxL1WS9JKpdWCBhMS4HsAjVizJ/fWEm
	 +ItSCa3u9t3XXW8PopXJd8oa7ZMkUcsaLXSoWoZbSTADACrh8AzYLAwTAj4qI9b5iK2Cw
	 03evwQHYta1JUITA7fqTP+NuT5XBYbsnfR3/aDT53WRXcwnAMS+/a7PlsPMB/Rwl5qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530817;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=u9oKD8xXS5R7FEhMuo/23ZhNiHPQWjCtIFhqWxwF9AQ=;
	b=ruHDzwZ1mVu/OcUs0HlhQ5P7nD69DhEq9eyBX/DhDpWZ3Qp2hIdBf2i52lbBFpTY6NNQ
	 WxEpW7a50DU2BkfBDse7kzc50kjg7Gn4sTu2b32IvTGUjnlhdIZiU62Z966/u+PzUKH1m
	 UuZ8ThedR3jR65PjIXPNzHZWjcG55eYveiucrVFlHVtAUDLqZyXvU7mw2lS5/6bw5vJD9
	 beJgmRhqx8UE3DzbEEo4emQWWxQ9TpPHVEO8cEmJAyn02rILGhwOvLsETr4K6xORxH3xD
	 xh2RYGosm4DsGtDPCMhCYj//9lx+JuDGu92JXsQKQgtNJQ+sHVMIPUlpk9Q/Kk3jTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6GtMCKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8599606A321;
	Sun,  6 Dec 2026 04:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6GtMCKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631C31F00A1D;
	Sun,  6 Dec 2026 04:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530817;
	bh=u9oKD8xXS5R7FEhMuo/23ZhNiHPQWjCtIFhqWxwF9AQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=n6GtMCKkLGANhlRXFpE7EwZeWPBytPB7FSm7iHupyZOurTqPVg7nbHrNx3dUBLLSM
	 P59o3+hx1eTDfo42JHZf5k59KkK384jLmOiXQiXraCB5n9WiqlS3IpwfBiE1pCany/
	 uJO5afvwWCvBQrT70wVEPWt5iSTXk/DjaRoeD2ano48U/b0SgrPsHa0xNojjmZxHyG
	 6Gx753d8hfJAN38snUiViq0cTcLW4OvRxCWuvEzaMI0I2Sj6uQjz2CEL6W3SNfeOW9
	 Y+9aBdAUBg6HDMSn6YuOCcygALllsr/zkUIwVXSVFvEUuCOYhfU+6qZTBuiW6FmpWu
	 jJfyBmhK9WyBg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A713808236;
	Sun,  6 Dec 2026 04:20:17 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/mlx5e: Report a down device as -ENETDOWN to
 queue
 restarts
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653081590.2477196.18103818571859064679.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:15 +0000
References: <20261201155304.1437280-1-bjorn@kernel.org>
In-Reply-To: <20261201155304.1437280-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, sdf@fomichev.me,
 dtatulea@nvidia.com, almasrymina@google.com, linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 16:53:03 +0100 you wrote:
> Unbinding a memory provider from a queue of an mlx5 device that is
> down triggers the WARN_ON() in __netif_mp_close_rxq(). The core asks
> the driver for queue memory before it checks netif_running(), and
> takes only -ENETDOWN as nothing to restart, see commit 34f71de3f548
> ("net: avoid false positive warnings in __net_mp_close_rxq()").
> mlx5e_queue_mem_alloc() refuses a device that is not open with
> -ENODEV:
> 
> [...]

Here is the summary with links:
  - [net,v2] net/mlx5e: Report a down device as -ENETDOWN to queue restarts
    https://git.kernel.org/netdev/net-next/c/87898ec64ca3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


