Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985816;
	b=u56dcuF4FkYW96MVvDg57fGh6o1PH0tPxEm0aT4zwTKqFJ9j0xDjniJJRHTjLnC8wjw2
	 NBPuMoyawXb0hqXFjrdrRvstoRPcvKSlFyyAJwT9S9qJcE0SaYbnSJ6CEH19YKJgzcyOO
	 XCl/X025T7FTD+mg4T5d2ONqUjMi4raJbCkI7AoIvUmhDZDVWKKvJHkSkPu1MXx9BYrFt
	 YpWyq3PTje5mcs7d/H0sEavsVmtDfLha8SICplo669ni/lZJ2toOV4tbGx9cmNhnyLIWO
	 O+1Irn0z/hytOaj1vRJt2Mjum/2G5Ju/Fc6D5E8QBensx/u/jHUk1IHWUCrB21MGN6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=y4/DHAGcD/ILYD78+ou6Qiyz3HiAolD3ap4jcVOeioE=;
	b=qw69DqC8o5msiHF3OxKR3twun2LmCmW9trhF9T28drRhgZ8FD5HkWqHdzxOL1dk2EBBT
	 0oeUNihUtqAUoVWnm7XZi0zTzVSTuH35HBE79/kQNnsAGWFuTtBlIxrlDqa4nXKpUSU2+
	 cVpblktoIo92/GlelZYQhy0+I+i+Be5hAhKxWb0Z6TnItUiDf2QjVh3kf92yyZYXU2SMN
	 JJj6eVZ3FI9oJvxqRbZYGih4M3P9gKIG83Oj4SM2pyxPVMfN3z1bWyVaJEH6TvvzetmX5
	 M0KuJefGljaCiqxMiRAwcrNLqYCUVRiAIsZkKNmr/u577gDvz7Qu+W/5KYfsO+gS7vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/jwBrMC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01C6606A334;
	Wed, 23 Dec 2026 00:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/jwBrMC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4891F000DC;
	Wed, 23 Dec 2026 00:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985816;
	bh=y4/DHAGcD/ILYD78+ou6Qiyz3HiAolD3ap4jcVOeioE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K/jwBrMCTAGKO0z+3mo69dS51xJfv+lX81wVJ8fKH27JdD8cl0tNkHYZ1HDz88Dab
	 uh21vFoAzBU/NjRmn4+qo3WtyYwao9xUrt6649JP3t6b2g7VKOb4Dap6Fy3MIDFJKs
	 7bjFMeXpnYzT20GT0LlMk1nACjEC/JlkbXkygPGI/03cvc5XuQlRblCePhCXmLT7EC
	 y/1mGFKSlK129U0zcyu/4OCZsPCRurLBikuBEhjfYOfNAugiFK7VDwaQEznuEsmNBr
	 cb3fFVjQ90bHCJNMyow8GxkGstVuzdpwVij2pikFllqVfI9aiKH1mHG5BK8JHmUK/o
	 /y5EgtvNWEVVA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB493808236;
	Wed, 23 Dec 2026 00:30:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: Fix promisc state when the promisc table
 creation fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798581499.1371170.6619200225372149793.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:14 +0000
References: <20261221074249.3076978-1-tariqt@nvidia.com>
In-Reply-To: <20261221074249.3076978-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, ayal@nvidia.com, cratiu@nvidia.com, gal@nvidia.com,
 leon@kernel.org, linux-rdma@vger.kernel.org, maorg@nvidia.com,
 mbloch@nvidia.com, moshe@nvidia.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 09:42:49 +0200 you wrote:
> When mlx5e_create_promisc_table() fails, mlx5e_fs_set_rx_mode_work()
> clears enable_promisc, which is not used after that point, instead of
> promisc_enabled. ea->promisc_enabled is then set although there is no
> promisc table and rule, and the NIC vport context is updated to
> promiscuous. As the promisc state is considered enabled, the table
> creation is not retried on later RX mode updates.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: Fix promisc state when the promisc table creation fails
    https://git.kernel.org/netdev/net/c/4bac3f0b62b2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


