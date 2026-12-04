Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360419;
	b=bwFNHP+qMxRZ6riaIIlx4h9amcPxvcfFdzaSksIb8CcXXHhy8neuwNLhGZq7XrPfVdsL
	 KkRta8arhaEg893XtHyhFkbd/PxX0NajVSwEk4nTmZ3WdZFXOHgsOGUODCAGQjmW1bw9+
	 4hWWCbPfeG1QUvQPYpQSHIHPlsCuVRvgfYW7Uk72SippP9df+nRIMwOPshfrzbhrf45G6
	 A84pRhD+jc8Op9uHk29kUw/KAoArdVfcoDfNRBuY/2E2zUodQ2PjCVd/NBTmuTOa6qech
	 6z9RTh6v336TCygkom1bgpqs0Huaa8Ez483yy57XG2r7siX3c8C/IHPQQL2uJvjT3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360419;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eJCwDuhqS+WgeIQ3UTvdZCGTETqcuqKxGauvV0rm1hM=;
	b=bDlcSNAko2wTocGYw+YGq0mQ0oJDIOaKikJzY+zKXIan6C/31vRodzfJ7k3stDos0IOA
	 w4ikRvdYIPYy+Mtj11UqUqluxI5E8a6lLpTBJ3/I9DBAHG7yFoZGjfd7eonwDvgCBomZh
	 Ffu62m1adZ0s9YHyR4G93113QXfRYmPvCkev9FKiDjph7PVZZ9/Lc+hPnvZ6dfsowi5L7
	 +YxEc1YNqZASMElSAGOImIH90OmbE4638zf9nPQHAZZxfdgy3QKIYnwqEkdLAIgJdZ1pN
	 dkBHEpxmkLHSZVgWOH5ITlStLDUHHbloyeilOpkXklAxT98BrrWNLSKMlUXJFf8Ic7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaKMZirE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A57B606A69E;
	Fri,  4 Dec 2026 05:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaKMZirE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C5D1F00934;
	Fri,  4 Dec 2026 05:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360418;
	bh=eJCwDuhqS+WgeIQ3UTvdZCGTETqcuqKxGauvV0rm1hM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FaKMZirEsHAvz6Ig0dxRlaE1sFV5xHByF4gonMPglPpKa5e+AitlCGx6DzjpWv+Up
	 62NVr/drSpBgxLfEqPkY5A5v7pkJDgbbW7U4DSiW4+YtobZ4s13aujDkcKyp/l8Guo
	 xYkfq4IFlhWQyHSWk0I962SC+Ml7gz3BUtw4pptw38vk1a6/ox5CPE15zxlNS/4Hn7
	 B6SqJPZd2HYgy1dAahdEUVzldQM9C1Umn7FxfT0j4KJg+/Bd45yZa2xvFxsloc0wFR
	 vtPVdt7JOpQqqo0rk5/IfGYjbf/paL3y2Ar6YQl/25EEg6GSr1nONp3EKtiUu44SSJ
	 qXIFYpbDIBx1w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CB53924A7A;
	Fri,  4 Dec 2026 05:00:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next V5 0/7] net/mlx5e: Prepare for PSP decapsulation
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636041714.834438.13307899062221737519.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:17 +0000
References: <20261129120331.1910180-1-tariqt@nvidia.com>
In-Reply-To: <20261129120331.1910180-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 sd@queasysnail.net, willemb@google.com, aleksandr.loktionov@intel.com,
 parri.andrea@gmail.com, borisp@nvidia.com, cjubran@nvidia.com,
 lcy8047@gmail.com, cratiu@nvidia.com, daniel.zahka@gmail.com,
 davem@davem-thinkpadp1gen8.ibmlond.csb, doruk@0sec.ai, dtatulea@nvidia.com,
 gal@nvidia.com, jianbol@nvidia.com, joasantonio108@gmail.com,
 leon@kernel.org, linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, phaddad@nvidia.com, ralf@mandelbit.com, saeedm@nvidia.com,
 horms@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 29 Nov 2026 14:03:24 +0200 you wrote:
> Hi,
> 
> This series by Cosmin adds mutual exclusion between mlx5e features which
> won't be able to coexist (TC vs. accel protocols) and refactors accel
> protocol packet markers away from cqe.ft_metadata into flow_tag to allow
> for future decapsulation of PSP and handing off the SPI via
> cqe.ft_metadata.
> 
> [...]

Here is the summary with links:
  - [net-next,V5,1/7] net/mlx5e: Generalize TC <-> IPsec mutual exclusion
    https://git.kernel.org/netdev/net-next/c/94000ee4029b
  - [net-next,V5,2/7] net/mlx5e: ipsec: Block TC offload when IPsec is enabled
    https://git.kernel.org/netdev/net-next/c/4559350e0186
  - [net-next,V5,3/7] net/mlx5e: psp: Block TC offload when PSP is enabled
    https://git.kernel.org/netdev/net-next/c/e6e1c926cd3c
  - [net-next,V5,4/7] net/mlx5e: macsec: Block TC offload when MACsec is enabled
    https://git.kernel.org/netdev/net-next/c/b6cb4997e6f7
  - [net-next,V5,5/7] net/mlx5e: psp: Move RX marker from ft_metadata to flow_tag
    https://git.kernel.org/netdev/net-next/c/04ba50720454
  - [net-next,V5,6/7] net/mlx5e: ipsec: Move RX marker from ft_metadata to flow_tag
    https://git.kernel.org/netdev/net-next/c/95a4108c07a8
  - [net-next,V5,7/7] net/mlx5e: macsec: Move RX marker from ft_metadata to flow_tag
    https://git.kernel.org/netdev/net-next/c/1726524d5bb4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


