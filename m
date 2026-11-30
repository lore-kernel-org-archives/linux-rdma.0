Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047431;
	b=Ec47upuJUBMo4TsNzjpBRB5xLLGPon8LaRl9tyoNsb+Uo61pWf3yz+pe8rH8FcruZb7P
	 dkFWi0ww0VBTBqmh/FxdpMwCRqYeWeoqf1mprOzDO/SuOGCD9qV063i/8TLC5WPgmFFwQ
	 CsQFFuMfz4LhxGySOA93AjKfOKd8WaCdJMvFUS7f2CXxBi171Uh01uOe3m3mrR2j2t3He
	 zpvk56eWQl3bR0iLk2eZiISxur9+pYIOK8Jz0U7gp9ioTsEZGn9EfWeIBFD9Vnx4/N2w1
	 bXL2TLbRgZkvEBJBeItHJt6Iik1Fq7hJ5YrLsJo7hRHyny16x9x3VRzB/F+fV0jP9KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=U0FdGm1EvNU9FIN1hUENLGDarB+ibtotUk3IyxHG7Nvrl5LjNHgybgorWxA6rvThB4ki
	 SkeP/W/deXz1jnPDCIX8nqEYwAk+0GvLernp66fk4JGggvGlcWYYioiqmHLqIXe3Zlnva
	 dtKMzm8OY2t7AwNaHh6dfXeTwc7mDlTjThm/tjSQuzAfpTxr46eXibzZS2EDURt9Cye5A
	 70LpGaktSkJTj/2hZNeFkHI64RCmb7bSwMTxcSnPIkFaEwwt2gK3KGzyXbucfuoUj7H5A
	 mJ5SRvFTXPywXPUNCABU0dvAA1sTOGscQjLlsQYrkToCasEcekydYd1pag0D1dByRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCxUDR7Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E382606A327;
	Mon, 30 Nov 2026 14:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCxUDR7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E0A1F00898;
	Mon, 30 Nov 2026 14:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047430;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RCxUDR7YwkWTmRYj537h++lzA7h3I7aX/HfQIkeCHFjkWQmQbIv+jVFHJZrERszde
	 +g7nA4jsfhyjNs2Pv0hRS9au9rZYREva9GjrQVp0WGKXHrGtkCdJe2Rdgzu0FYUy4c
	 K2RKebfLaXTGiiOEd38SMWZwAOSGBDQVeqj3EmIn7pIsLar7T63teQf9+aftAJz1Vk
	 TWaEbZ12tZUOeQzWtIN+EdiAb6o7onyDZ20IJyptb1eXNgiVZEZVNPZt59pOJyM4Ba
	 n56MWEFJBc7U2L7jILGnC1Dti5VDMEcbhrWkYgPXCu0MI9GqkboFGyvVdjjrmBcolT
	 RVPe3YxhOX2RA==
From: netdev-bot+sinfo@kernel.org
To: Ziyu Zhang <ziyuzhang201@gmail.com>
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, roid@nvidia.com,
 baijiaju1990@gmail.com
Subject: 
 Re: [PATCH net v3] net/mlx5e: Wait for flow setup outside encap_tbl_lock
Date: Mon, 30 Nov 2026 14:03:49 +0000
Message-ID: <179604742955.3305.14806519989220505727@kernel.org>
In-Reply-To: <20261130140215.66953-1-ziyuzhang201@gmail.com>
References: <20261130140215.66953-1-ziyuzhang201@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
