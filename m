Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099504;
	b=Ulrp2FovrOdqL4IKj4XfCxijxwRkU7MjCUmv5WPjO78zYMq2VXRmkkl9mFth0GMyzUzi
	 Bfji75NGxw29+xeALfrq+RRiVqsw3AFCY7wLtU00PM03l2UWNNb7f/SyKmBJ9v4w+WN/4
	 iL6lZCKPia9EM63bKyRARlpp6iMgxArJ6Tyge8IDpy/KaWZ8TVzjmCISi73Rn0Z6TvOUs
	 B0XeKoGLp3lftl82KrHq7tLEJz3F1IwejMsdzATKszirlNYkSrEvIGgbnNjg/BZfcDQKO
	 wcGCPV8F6XVqbfhaK00BW2xYSansDDO7+xcXQgkIlTiuHWTVYu6mxigd7kCpSwLL3zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=4632J0AMXZH4MtP4WrTJUMkZgSHu57KaDDaeOZigU7N3ENxnjAyRFtI8ltUy43jd9e6O
	 RFUz7NOx9z7UnQOyIDe0nxBvLMhMYnETcSYXpBSokQlXH4qDS1N/rLtRcTiEwUZ2oPavX
	 +KQLOsXhN9nz5vqcoPNHKu0CgcSxn/aO4mnOlMXiGiXNFt5GpTico8NpBs8FIkdQ18Vdt
	 cMtue33YOA4/hemgPSFxAM/NzpFLQTphpyCnFK47GWJsXDXwtyPsYMe/W0C6lOV7FZwmR
	 FTGKYYW5mBDZt17JeY7Wy0ON+rXkrIAnIHt13OnHPzC/yIBoQzuMIcRgETNlHGrO1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3O93xkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8434B606A31A;
	Sat, 12 Dec 2026 18:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3O93xkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FF41F00936;
	Sat, 12 Dec 2026 18:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099504;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b3O93xkPehEXEvcbUi3h/ufmZpVdN+7+bjE+fQCVUTeavIovoHviGknDPbYIdbeFT
	 Mc+LTC6skDC5+wAAh/s1TziC8MH07xEXx5xTUQceFjgk+l/VmFpoM5BVFGraXT7pgx
	 Rk2ejaF3JWGx04aKYn+C6MmIXs2uJlLlOqUfQd8TM4pZQY6m+5o7CnNoax8YQwiMNE
	 5iN6xVJxwQ0A48yNVPkjzwf4zBp0T9nRhsqaySYNP1vbECDzAf+cxaYpYytS6QQpcz
	 nAS705R15M23s8Oszq7fcflCi3w6yH+mdM3pliVi5OudtVoeVLcPlgrQgdLUiBbSLt
	 hcaVhf5w4tlQQ==
From: netdev-bot+sinfo@kernel.org
To: Yun Wang <arsenova@a7snv.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, Simon Horman <horms@kernel.org>,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 furina.see.fun@gmail.com
Subject: 
 Re: [PATCH net] net/smc: reject CLC ACCEPT with version greater than SMC_V2
Date: Sat, 12 Dec 2026 18:18:22 +0000
Message-ID: <179709950272.3307.1518948944190340555@kernel.org>
In-Reply-To: <20261212181528.2778191-1-arsenova@a7snv.com>
References: <20261212181528.2778191-1-arsenova@a7snv.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
