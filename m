Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352010;
	b=FZb7GfCAq7Knpg/aCBzno1XUr41oZAWzbuOAcETmQTik9zqy6XPKYdl/v/OGVXh3jE5H
	 cKctRJ+5iOwhMqu3JF7+jVR6BhRGU7nM252R/QZHxNTqVZ95zvQK6fOZO5O/ZpvCO5KE9
	 JLaevUa3PzJz6b/9ENK+osiT+yKXQdPrmmCq3skfEdcFjLDqwuh/HDK2aJGJn+iJTjUvx
	 9Tei/Mfz5i34Hu0vFTSV3zRCvDOkaEAe3IaspYw5IfmCia2rDc/2vXWBR8GSddHmrWwfZ
	 4xTTRmfA4NHZx6zkuiBeHzSkEgsb1ut89p7IcC/yopf5nVVffARPREiZaWQH0MKFhrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=h+6QfC5aNFdLy55yjvr2LhCZs3zhFe9yVMi90Qjk1+4=;
	b=UohSymmSNeqAjjBu7GvGWUc5YQSKMRzbAsqdfp4si6hZ1t4UmZ+MBzRfhC5//XpHqCCW
	 ubJzGNn6XDlGcAC3PBaUqbPRQRfYgpF5zsgs6RO28eNFuBi8vOhl3VT+dbp0Tiyps5AdS
	 byQ5acB8NwIApsJvWMhoCiSaAxg7AGb/OJmD3mr4D8zBj1v8GVsllgPRV2KXBscqwNZd1
	 i401/p8iDAJ9Pn7Krr+EYdUvE5WtC3uwiVeykijuhfkM9CE738Vn+4M3t4kvh65I7tGRH
	 cAu4JZ0bXEVHZXjZLzoImb9369a0AKbyIz/gE0iD0KhXD8e2ae6on4lWW+SfxG1k05A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GJ/3Od14";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF099606A32D;
	Fri,  4 Dec 2026 02:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ/3Od14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6544A1F00931;
	Fri,  4 Dec 2026 02:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352010;
	bh=h+6QfC5aNFdLy55yjvr2LhCZs3zhFe9yVMi90Qjk1+4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GJ/3Od14Uma1HQKz6OHD5jQuGw41EVevk7TyjTcM2kvQnxsuoaiOuHqRyUVfGil/C
	 3e3Z+mfNAZZzLBNY/8qMVTPhixt9SUYGpX6XD2P6Pj6nHrRdPwbUvzeCBkh5p0t4SW
	 khor6D9cTGkYAybMLmA4R9idrhlbIwBOicTYKKcOqMQpZwHeD5iext8dytYkeSLH/C
	 51cKBa1fdemTQLf29F6u82lIYN/gw+8nxPTKAALpMgIIxfPok50ZzIKNOgCr7lcGg9
	 Jbq0XtVuJLKmO4TH3ltTz+i0qUm7gce6Y1spC9f7m9M+RFqO9g3hw7Q8A8kKm/fp3+
	 aDanyKItd8wYQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A8A3924A6F;
	Fri,  4 Dec 2026 02:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/2] net/mlx5: Speed up device teardown by
 avoiding
 RCU grace periods
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179635200889.779478.7815644814498178036.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:40:08 +0000
References: <20261129112706.1797994-1-tariqt@nvidia.com>
In-Reply-To: <20261129112706.1797994-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com,
 shayd@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 29 Nov 2026 13:27:04 +0200 you wrote:
> Hi,
> 
> This series by Carolina reduces the time it takes to tear down an mlx5
> device, which is dominated by repeated waits for RCU grace periods
> during notifier unregistration.
> 
> EQ teardown unregisters IRQ notifiers one by one, and the core event
> handling registers 18 separate EQ notifiers that are unregistered
> individually in mlx5_events_stop(). Each unregister waits for an RCU
> grace period, which adds significant latency when destroying multiple
> EQs and when stopping the device.
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] net/mlx5: Avoid RCU synchronization when detaching IRQ notifiers
    https://git.kernel.org/netdev/net-next/c/34b0575c87c1
  - [net-next,2/2] net/mlx5: Use a single EQ notifier for core events
    https://git.kernel.org/netdev/net-next/c/099c0ea0c5d6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


