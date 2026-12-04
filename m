Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389655;
	b=5Pt4zZvquyIRRmw01KW6snn3/8A61zPqSpbDtG2+FW/85AJQcPVgvnZaLdj8JkvIUYxi
	 KyEJ80hzdnU3hulkHiIystpdyGkVJTmzgtv6gCC53GhIyMTTzRAvjeRr3HuR6+uOkKFHw
	 Lx1LNbbLTJ2sMOVgPjQmMj4PPkqHMtl6cgiKoXy+4HP1lMJFeFBgZ0J5n9+xhtdZJ+xls
	 D8xsewA6S51FQw0BbyC/J+qkRaXqIa6sorkNaFKBFGZ+vn32cX3CKqs8p8fpTZYiYckce
	 u0Z/RYPUQCHWLGpelMvhPWfRpvrQ6qBw2eK46Jlt7H0kDiqxrvbpIPplwPmhVKUu9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=XJD7WL49rcgvxYby2fHXyBRXFAx7jF3/+PfYclV9vShXvg60SejunBUCcww4oe7Wlo/l
	 ouBksRkyFKD2satu+4fnAsu9B7dqy8UUamC1qLgZZH/POc5iaKxhCrOKNQgrHz1rP16kE
	 yBpey63yl32bSiEffbXScDsRk0P+pc1rlxayvSstAouqPdZ1A+flcpzsvsln8mw1buLBF
	 o/NweTB/VRxrUrMUZhOcjr/i/GLSNH2nb4o24diYVMASX7gOUn76CjjcNN47lCqkAc54N
	 y1AolE7XxqrTm7dXeKWI0ZL6QO7kWlMw5tZGW4e3vL4jbceUctqx3uJ70JR+FUf1DzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZCLA6B/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624D0606A335;
	Fri,  4 Dec 2026 13:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCLA6B/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245E61F00897;
	Fri,  4 Dec 2026 13:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389654;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZCLA6B/JkWfsvjYFXtZ2oneZVFLJ6U28gUVUx+g8mYfuUYy3EE/8TpmJX5ie/6YlW
	 suyT4OwccqBvyWk9cGFkCeNZrb17N8Pxx1co8vi5NKKJms2Zt1J8IaFIE4+WsROhkI
	 vuYMPwBZ9RLxI/kaPpC4sC9tShxRuFM9HV6REA4XlfnH+LT6XenvckQlsxSljlSNUo
	 lM06sVNpHbSYdlaaNsozGlirbAs2JeiDVhUveuC3nCKrBbRvi4vEFRm1u/c3O8e0Yp
	 NLre7sa+uSp35nuIQqnQzpSDYR8LJy9hjEK+mgPJS3rZ8TLcykZs6oYappGI7/RIh3
	 I6MQCH8e/cHeg==
From: netdev-bot+sinfo@kernel.org
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, eranbe@mellanox.com,
 saeedm@mellanox.com, talal@mellanox.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/mlx4_core: Fix potential special QP allocation
 leak on setup failure
Date: Fri, 04 Dec 2026 13:07:33 +0000
Message-ID: <179638965365.3305.8303461893327456272@kernel.org>
In-Reply-To: <20261204130524.2418940-1-liguangshuo@mail.sdu.edu.cn>
References: <20261204130524.2418940-1-liguangshuo@mail.sdu.edu.cn>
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
