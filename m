Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663808;
	b=oduvTBm38sEc+GlUDCCzPBl1D94OBxUMN29fXj8weFt00diqaqS7gPKd6elvWoeBwD+G
	 MT2e2q1S0x48y23bnmt5RDJpV5ZqanHrN346z4HMVnGxuUB+EyCSm0FVN5ZPz/DVZTC97
	 X8dUiuEjsQznKUAdScXhyB4Yl7r/W3rF0j5FAHPFHFrqrB7SSMZFYAqgvmDfZqIToDamK
	 8ifZVwhC+syKJ6TiterzMwAjrGI9uiNve8WeG+uXxwC7U89h6iS8j1L80xVU5jS78nw+X
	 Ii5KpHYeIhfXyEh/TmEUBaeMjkIT0CRkeJ1t8j0FMb9VhvEQo+uripj/c98m5y80sng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Tn/W+NV4jUv9mcALcg7Vop94HBu0wRJGZ3K4Wp9k3JA=;
	b=tnTMmox+u79T+Nhz8Z0wB4UUmq2QDB9AVJ9EF3LGwE4Zw0+ZGp9Y96DiQImbVxObL+7Q
	 Npv8+xv9mph5DzKvsQsJsOzn1qOSG2Dqp6AtybbFcdLy9TvagjnLReEaCi/6wfjdW1s8r
	 kDpZ9vfWYSX+hKKtNR6gdznNkf84NooyKi3Ys8yY79SfPgBs8H9WhqkN0+gKl3HOn4IZe
	 xe3BdDjxyAC9VsLf70/CieJpkmxQaoW5ejt+6G5OzUAo0nLxvPSxuaiI/5izpbXtUwf5v
	 zVpyT9pGQgkCpxLTh60iK6D+lJDN54GepAoSc9xt0/g6p4kHfXq+zCB7O2Qv7nJ+Gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaT8o2gF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34433606A68C;
	Wed, 30 Dec 2026 20:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaT8o2gF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966BD1F000DA;
	Wed, 30 Dec 2026 20:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663808;
	bh=Tn/W+NV4jUv9mcALcg7Vop94HBu0wRJGZ3K4Wp9k3JA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HaT8o2gFv1e5MFN9VH/x3prQ0poHkXcazTViAlYbsdnNl2NzdEzoUih7YORFwfxdQ
	 1oeVXY73jfJw9WAXaU5ZUyRcKDnoROJ7w9cmCi7s3xO5Z1LltBWsndt6v0xbJ6cKb3
	 d7DvSNmXAHEzkgD+OpvNmN4CkJzaBLVyW3AIzTLKN7FPxrdbfPLU7+Z5YFhDpn+iWE
	 BEQmcFhCOjVvoh9gtQsHEbjpOEHd9fqRi4Rs9K5wR8OONe/bUIP9sMxHg3OlyBHO3v
	 nhWSDUXImOHJ39+FTQrYDirLJ50zqJlJao3PzLIfZsvPTOxPe68gtRVPHT//Ae11fc
	 CJbB8PEvtJ8Cw==
Date: Wed, 30 Dec 2026 12:50:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, hidayath@linux.ibm.com, pasic@linux.ibm.com,
 horms@kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org
Subject: Re: [PATCH net 0/4] net/smc: harden CDC cursor handling and buffer
 accounting
Message-ID: <20261230125006.41ce1e26@kernel.org>
In-Reply-To: <20261224070622.31858-6-mjambigi@linux.ibm.com>
References: <20261224070622.31858-6-mjambigi@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 12:36:23 +0530 Mahanta Jambigi wrote:
> This series hardens the CDC receive path against a peer that sends
> cursors outside the negotiated buffers or moves them backward. It
> validates both cursors before committing them, keeps the send and
> receive accounting bounded, and limits RDMA writes to the buffers that
> were negotiated.

This needs a rebase on top of the just-applied patch from Ruofan Zhu
at the very least.
-- 
pw-bot: cr
