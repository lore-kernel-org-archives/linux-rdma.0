Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116814;
	b=Cl1EKZ3TcQAzKJboGBMV7KO2q35eEsUf4nIlecV+vesz9YjLK/duDOBA38FkgGgf7I9m
	 MV2jRZDgDMLELVaS1pnTD1odFbvPK46XdV+QSdtf15lj6GVMavSpFI8MUhsV3bJSiJxNM
	 IzsqXuTKn+8fTaUUStzYOb8o16+nN6Ilj1K2QWB+xxxAMW8hJX9MeqnXxr8lCOGb2hhTw
	 OviFCM61T12O8Dfr4VJeANJOloogWEdb6LfD748dzZrtrAaTfWWZ9ilPVEX4glPlF1uKp
	 HHCrdYIzUhPi6PjcCf7i8sMBLl4fIcuVeZhZNFTijvl3lrXwx6amp52Lw2fMYvYcLkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8N6tV+SbHvrGMKfiJt9nssEfs+m91ZwxKIbi7CWo6wE=;
	b=hmhowGisFFoO6rvwxJdtfMhpW1kyp5IJiqhFI6tnLTsKhDhKeUxI4pz/YK4fbtx3gFdQ
	 DP/y2p5Mqp8KTvzS7uqq5WxYXRS6h1oTsjEWazgcv2KWMJ8rQh0fctTtIneb3OqO0IzUA
	 sPZSLoPUe7oRMuQaS/+Q1ffVilIf7f87MAXQIKY1RgXmLGDAqcEg9O9gQCpZ9KvrHAJVW
	 duAM1H1RwPd2UaePJFjobpN+wOWiV3Z2I7+OqVyXqYwwDJYzwuLa2C8+3jfU38tYxw2+z
	 QznUDFn2210u5Fs7D4vjGWBTDet6rFxQrdm2wFnhcvBsNzZjCMjOPTR25jJaLnGcUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxc5oqSU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745CF606A32D;
	Tue,  1 Dec 2026 09:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxc5oqSU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41FB1F00898;
	Tue,  1 Dec 2026 09:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116814;
	bh=8N6tV+SbHvrGMKfiJt9nssEfs+m91ZwxKIbi7CWo6wE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kxc5oqSUqt6PZdY8rwn89qZb1jhntTan5u9R8vbWTrkg9+7oalQ/Ch5P5SPyLRjvo
	 zZ7GrbxtjxpXehrm00QJyroz6CliDcKlZS/uiJyJQGv0RE7YLV1oqmTbYsBakKIq9k
	 z0ewXxX5BqPVAIX0LC0vzKbdwt3xowiCbF84PgnBrkwORMzjHzG486950ThCMypbW1
	 /2LuJX5aDbx3wvTBLU31ULxw3wwBdri3M4SMVTEpwQwC47LeQAtN0fzL3act810W1+
	 dHO1kHBRC0WyrCJo1e0707lWw4GegcWMfLZ1nvj3YdwRKIJ1+APbtyk0pfV8GIaUlp
	 x57lcUiM3CblQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB86D38068C0;
	Tue,  1 Dec 2026 09:20:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net/smc: fix sock reference leak on abort_work cancel
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179611681249.134962.9942220690257547009.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 09:20:12 +0000
References: <20261124073602.2341904-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261124073602.2341904-1-mjambigi@linux.ibm.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 08:36:02 +0100 you wrote:
> smc_cdc_msg_validate() takes a reference on the socket before queueing
> conn->abort_work, and smc_conn_abort_work() drops it when it runs. When
> smc_conn_free() cancels the work while it is still pending, for example
> because a close races with a failed CDC validation, the handler never
> runs and the reference is leaked, so the SMC socket is never freed.
> 
> Drop the reference when cancel_work_sync() reports that it cancelled a
> pending work.
> 
> [...]

Here is the summary with links:
  - [net] net/smc: fix sock reference leak on abort_work cancel
    https://git.kernel.org/netdev/net-next/c/34d30f9e1f2d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


