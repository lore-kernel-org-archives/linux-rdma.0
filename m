Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507809;
	b=Y3DGrotjqf83yDYOEjgr4S+RZwQ5UBM34pVsXTplPX3hqRIEDtcbWU/iHldJQTrQWZUz
	 utfpQK+9qnMaumVYNNrxEJJIbQ5lEW0ALXOK3ocwm9OiR3SOhDMRrAi9ecCOnzHSEvGXv
	 X1Exgcs8jsE1OpzMnd66O9PIDlhRyz4fxXa/n4ZIfDG7meuXX03PgbhjWSP/lg4l2Vl/V
	 q6tpMgVV4XmEHTxUHlaVyLxksZGpQYUb9DfCrY29Cn6jTE1pk4hctEFf3P3+hEawArZWG
	 7Ii99OfFL3mSiayG5zBhQh0yJOk0I5Vm9F0XWGEIUrpH831KpEP0zY+lGQ/l829QO+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1Egk9Zew07F1SRVzhsrkpFKb4RrGa8SKUnafoIETuZE=;
	b=4Cae6ButAZOgOCyMbi6a7yJVv08MlOa2koxb2IVLdfSAiVd+1P6MX+k/z0/Tvs3TS5TO
	 jjojzStPfzaM6/FJdafK4ukUOosC1cM/hUWPi29IX3JDAMP1NZa9D2skSYnuSqPHXEaYK
	 4CyFZjATuWeLjhYocp+Ual77luIaWOWPVurSKUgG4bOeXCA60h3zqDgH39Xfp6Y99jv4x
	 xGUi8NhEk1ktsJ1onIceboyfu3iLIhjzpHERyU1tZYOvIP2JTuh52jWxAZ8WCcQhJCFve
	 8mAPjG0FBcfCZ7KXQtoCn7FCAR9vrv9ZwoR/pWkPMNyhFd1a9icJ7VVGsoq3yjt2RFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiGqQm3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0621606A330;
	Tue, 29 Dec 2026 01:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiGqQm3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881801F000DA;
	Tue, 29 Dec 2026 01:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507808;
	bh=1Egk9Zew07F1SRVzhsrkpFKb4RrGa8SKUnafoIETuZE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GiGqQm3eb6GfLbd2x+4XIXc/pa/T8PtHrMRAdDiyvlhvr9r72XuhWrVzloj/iMPyo
	 5jML+0mQxHDQ2xt46HtZRLTZWs746CndqqCHYNN1b5e79MVhpepgo7vZhFR/CGk0mv
	 8qCiQsyA2AWF+YYix/sJeNsspAb+T6DYjFA/GVAhljfk3j5TYyuysvPV6cKVjJojHu
	 hby7qbAspotFoj+6AbmhMfcBnZMijatWPmpUU+X7ZPyXimCsQsLe9tZdl1PbtKJiUJ
	 aZBNblTclGZSU/TWj5/FEn+kjycKztUTMb3dguhPFGAISgbeZGNAsGLRp+y0fIp974
	 uKGAbwWZDu9Wg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BC4393106A;
	Tue, 29 Dec 2026 01:30:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net/mlx5: Destroy the completion EQ if
 xa_store()
 fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850780730.2102887.15381251789212366021.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 01:30:07 +0000
References: <20261217111001.3839958-1-fuwh1120@163.com>
In-Reply-To: <20261217111001.3839958-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, shayd@nvidia.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 19:10:01 +0800 you wrote:
> If xa_store() fails, the completion EQ is not added to table->comp_eqs.
> Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
> firmware and leaking its buffer.
> 
> Call destroy_unmap_eq() under a common destroy_eq label if either
> mlx5_eq_enable() or xa_store() fails.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net/mlx5: Destroy the completion EQ if xa_store() fails
    https://git.kernel.org/netdev/net/c/4d0b6f9470cc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


