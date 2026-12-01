Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112308;
	b=Lm4iLjUpOSWPvLtQgQmLp3tPU5yTWfIx5l3MJxppJlx6Svr7Ty+iP8cTxLfpwXXs8dLa
	 5OgZB2QN3d+ecVweNzhEgsFdC41jhhS7GWj9JmrFP5bvnBj4+PjOJAoPoftcXaRrlkW3Z
	 dFy5m3x2/gEvRrqyfplaVVGEQ4BKXciIQ8RNOMoNL5Nb7G1uiWRBu4h7yvFQ4TOiQ8oNd
	 cE5RVx86GFX4qK6F2SK/YDmtUABADInIkDWAsyYdfgRHlQ6o/iIUqC5mHjaMRCTf8HxWi
	 cbxU3gL79/6/IjJ0Oe9I2rkFDEvgaJBvbM0c/U/RaaBNFpayvTYAvS9hn8mLWEhhvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=uFXA3Faph7vxeJQ30j+Ymr3FtUp+7QBHJrxA42pk5XUKp35BKMxky8/NLyFkEPy3bVZ3
	 F647scYvnQ+P9nKRR34N6DsMObMd8nl3AZ3geODnhCCFQHcUvqLhqAwuxOG4aIseQ4hMt
	 39XGXnPTFKNILxfK1fmajMv88eQ2JUS1mlHez3P+iQMHqBG8u2XjeApmYgJDvyXqvj3HN
	 OYRsylKAr6uVmvGWXIPeQ5TWcYdE2nm6RcT/D5K6UA9R8ljGt2o2qO8sV9JokSuBDoZFB
	 WOfJ0JIFGXQJ8kTkp6Xneys3U5zqbu1GbHptl/pcurX65DyOAFXgXf4XtY0Y/+JZkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oB9cDti1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA845606A327;
	Tue,  1 Dec 2026 08:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oB9cDti1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87AB91F00893;
	Tue,  1 Dec 2026 08:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796112308;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oB9cDti1hEs5KmGXJepTNR1tvICbFwrH3g81Cw16zr1TuThtPyfm1gFqqpZWbnWqc
	 dTGTD9ntoRzkJulgnIOV3rZv9D/PJGYQJDS3aB07lDMYXgrg/C/z6v9l+MmFnPhNu0
	 0fAFpSOgQ6AMQBwdMXr8q1P5r31VRUbnQyM8Kt+UnA+aO5BcgnGQp4Yz+spaSJzqMh
	 ZmoFsTDntW/X0I3lXy13AxWBegto37wujTUyvZEzip7NW832w9BRKtd/YYoNN7GGAI
	 D5z6wd3VBt+CIBjGhZF1naFNDZ0AqfUPnTs3V4WxF39WMQAGoNxlqTEuXgmvGalyAq
	 F+YHziDHPTaGg==
From: netdev-bot+sinfo@kernel.org
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next v3 0/3] net/smc: fix clcsock lifetime vs
 asynchronous paths
Date: Tue, 01 Dec 2026 08:05:07 +0000
Message-ID: <179611230702.3305.15475764568238710454@kernel.org>
In-Reply-To: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
References: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
