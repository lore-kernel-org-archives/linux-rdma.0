Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717008;
	b=3Cu97qGui6eA1SVGEhVHuMx9agbcRuJM6yAfyV6PjSRKXF94oowJ4ym2UcsRMa2Sl2F2
	 6LMm+UO/uloAteOjCVq8DHOEp4AfvGeF36jkPEZiP26yZRaYrncxu0032OojXRLblEFYj
	 6Q9WWe/scorB+tpBwINx4j5UWenswNuvHYBmPGoQHznZHb81vCwXmSexFcu0Y0x2VhwZC
	 5Sijw41w7xiTiG/8k4UT0WMIdU67HLv44Ns6dVoBTqAk180V3/4fAr6npm4SiOpLnz4yJ
	 nwxp6hijoArXAy16Y9QkxgR0qDRJTDOefi5LncYlAKOsbI9/QNnLZgtNcZ5INBll3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qYZBPQAJZBwBh/x6kXPETSofsZ8SnjwNJZoLubQOzo0=;
	b=RGoFy2if0/G7a955dbfU+lJQzjI5FpPHTJv0s1EwQR88MM5xabh8jDY9YsWmgeWMV8/6
	 GqWD6i08MQyQG8VfOTHWOcIzPRBTeB6Lf6mmZc6n54pvqDU8DI1ve2sv8VFo0nTwL+uQ+
	 n9cwvxneBvnI+vbf3eVB+PEiQVbYOanwLnTQGO72okbCpf8c67d0ChVB3jcfbjeN4idz4
	 UieQFPeMzLvnGKHIi+oDCrn9MNWaf5CdCOyo7IJdx75T5CQeVr+bjO1Ams6Hn+KGu4vYI
	 F2hjSfal1ZPQt6l/shM4NljU7Dw1aSLCmYpldDpf6dVmo3c5l6YcYBBY0XUvXq6wZcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+GmA2gD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00A5606A32F;
	Sat, 19 Dec 2026 21:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+GmA2gD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF521F000D9;
	Sat, 19 Dec 2026 21:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717007;
	bh=qYZBPQAJZBwBh/x6kXPETSofsZ8SnjwNJZoLubQOzo0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=I+GmA2gDUZMMZ44yQ1RBSNHw5NuDwOseD8vt0AmnX4Kgf5Jjoz/DY675nk/CD6wER
	 tXyGL13t8EVCC2NBGWrCuKyxFMXKA3a8Z7ebH9JsfEF1N6VZSPoXJTIdClufBsY1ME
	 oKnLzbh0MM58L/7MBb7GQ6pAHMGlb63G32JSrVgkU0BvegRc0wk2T9t3ak50+iXswQ
	 yhw20cp0OgjjT4k30wKYevbxPnYEkVvyR24yd9zshIvbFmFc7G6io7IoCw8y6sm9LU
	 22zni2toCaIRc8/EKoFRYhipZszE26ThsxKgiWoTk5t7ozBtQKdQn6WaU9siMMpH+F
	 Bw85pGzf/zGow==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBB739D237B;
	Sat, 19 Dec 2026 21:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next V2 0/2] net/mlx5: Add controller number to SF and
 VF
 phys_port_name
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771700625.2488735.6603020133425725591.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 21:50:06 +0000
References: <20261215085734.835083-1-tariqt@nvidia.com>
In-Reply-To: <20261215085734.835083-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, cmi@nvidia.com, cratiu@nvidia.com,
 gal@nvidia.com, kees+treewide@kernel.org, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 ohartoov@nvidia.com, parav@nvidia.com, saeedm@nvidia.com, shayd@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 10:57:32 +0200 you wrote:
> Hi,
> 
> This series by Chris adds the controller number to the phys_port_name of
> SF and VF representors on the non-master PCI link of a BlueField-4
> Socket-Direct topology.
> 
> Today the controller number is omitted from phys_port_name when it is 0.
> In a BlueField-4 Socket-Direct topology there are two PCI links under a
> single eswitch, and they have duplicate function numbers (pf num) and
> SF/VF numbers. As a result, SFs/VFs on the two links end up with the
> same phys_port_name, for example pf0sf0 on both, and cannot be told
> apart.
> 
> [...]

Here is the summary with links:
  - [net-next,V2,1/2] net/mlx5: SF, Pass pfnum through the SF hardware-table allocation path
    https://git.kernel.org/netdev/net-next/c/2a736be426a1
  - [net-next,V2,2/2] net/mlx5: Add controller number for SF and ECVF phys_port_name
    https://git.kernel.org/netdev/net-next/c/9ce951ae7a63

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


