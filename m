Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985818;
	b=N7XqrqqCg+ZqAblJFM7AnSmKA1R8hxAaa/4eSSw4afOL5Nik7bRFMYgaUxxtDJpX7SY5
	 wRLXIl6Gf/Fh7Rn6KcmnVhQUyLxMBhE2LZ7sFt0VNxPL5VpPXsLnrN3GK4Y1zdYdhLpSW
	 w/kE+O/uvU90gtzZSzx2E+/XPTyyty19KyWYnR/c/2nu1Tqc9NVRvVhoEfpw/ETqrWt+l
	 r5zzD5AT6gS/S5Nsa94iMOZZstLMkReetbUAG6JzI8eXhmMVIRsFGkcos5EZ2ARzIWif0
	 zAW/zQ9x0mrnIvVSIf5oVYwx8+KiZXbr3SdJNckzgHZ2dhfRYtgr1YJFErvvUerGfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985818;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NhDG8FxTYy/K+C/DHGSamIRG7ijkgxCHmmkUbz+SNFE=;
	b=zoZ7OEpgtWALqrvA3G6rGKiARWh7/ivdlkXKGiff1JtLbVTnoaMOMVYvYem/vvaE7+Fu
	 3P9xXBAJMSdUCk/78BP8XojQZzCS9OcbBwaTquFRG2TPAhHiOEA+fZr49j+0KhryHEgo+
	 QPgjUUmewiV+Or0Ig0uY+AmoYTWsrxG3MliUt3AHateCtFVzkiPA9wkYbbVu1jQJMseTi
	 xQGLWAdmbWBDrxcRx6wjpWs5/QTppyxPcg2gY4rmjoXoIfhJ9diNsoUs1ZkmBAgS6H6Qt
	 t/jSnkLFe/Oow+YWcg4/sr+nPk4H2Y9Tm2XVlFIuBOyI8HeqvbMmgtMIPC6XngDC/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0pp6Npm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269BA606A33E;
	Wed, 23 Dec 2026 00:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0pp6Npm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007891F000DB;
	Wed, 23 Dec 2026 00:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985818;
	bh=NhDG8FxTYy/K+C/DHGSamIRG7ijkgxCHmmkUbz+SNFE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g0pp6NpmiQAkD5XUJiflHDee5bX5EklpeOUZLfGwdo480ISLgWed5Fl0rcqhu1ChM
	 Oj9N3a6hLJjTKovweGy6rM93SyH20SbK9K3ZwN/+mtJJU5X2+V/Xa4ti3T1A2vlPMs
	 30cM96bAMjO4JtCrK0f57o8V0PbzjIc+fD03XSzMtI8ylVHaBxrQQ5oHmTqd8AIKn8
	 W/yVEwSXa9b8zH7HwST7Iuk1Ud8LIFpi5conTDS53Jd9l35070ip7znzS0MQMAun1w
	 PkwKEVL4/iWP0zdq0Xqj5oBN+jlqcjWAcNc1CTARvc7HbAzlWAnsX8tl05gGJ4+Scn
	 2nbRRC+gEiN8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D9B3808236;
	Wed, 23 Dec 2026 00:30:17 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: LAG,
 flush the LAG workqueue before freeing a member's devcom
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798581649.1371170.8894082581547764260.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:16 +0000
References: <20261221100106.3190051-1-tariqt@nvidia.com>
In-Reply-To: <20261221100106.3190051-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, ohartoov@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com, horms@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 12:01:06 +0200 you wrote:
> From: Shay Drory <shayd@nvidia.com>
> 
> mlx5_do_bond_work() and mlx5_mpesw_work() get the HCA devcom handle of
> the first LAG member from mlx5_lag_get_devcom_comp(), drop ldev->lock
> and then lock the handle. Since the handle is registered by the LAG
> layer, a member unregisters it right after it leaves the ldev, while the
> ldev and its workqueue live on for the remaining members. A work that
> looked up the handle of the member being removed can then lock a freed
> handle.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: LAG, flush the LAG workqueue before freeing a member's devcom
    https://git.kernel.org/netdev/net/c/da2d50955d10

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


