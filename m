Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665326;
	b=Yjv3MnU23+EaYMAmeFkatNjdznzb/As7j/t3AIW063LT5izuGouokkuufXKwfeweAMHe
	 qFhsCqc37CXFSQ1466X8+XEKaI4hR37GX/lWp9hatDRNqLkkAFoMYt7yROK8IEanIWQYh
	 O0lyVTYf/gdPkwmgFWHA3ByS5ap1HKumPGWnbBhOWyyxmVADSC+J3S5qjEc00CYjwEaly
	 dgRBASWedES3lovRwhsbrGEUDSbp2r2bL7pZDf1BqZ3nkxRVEFOAj526GIxESHMkspZQU
	 KGSJc4jIeGM7yKUiYlnohN6Pjz8KfPWLCJreBDbYBSE1tuc0bw9DQA4/7wZM47nGKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665326;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hh1gAcKqepT0TcKQOmkqa6RAKwYgdfaLKSEuzjsmaWU=;
	b=ep3tRQoaDt2McRHFFy4LrsGI6/fXlfyoW2C5TlnM9iH0SNa2RwpXQEiOEKvWbh+p52q8
	 AtDhrX/Y+zaCNT1L6nioMuyRDcjZQo1J+ZK2y+6N1jEBxifcay2glLx+VrUiiy3Y9t5or
	 NELYmfkGFcvc5JMvV6eHBBg0vPBJSeDAIOEg46UiA57g2f7IOyRKYdwEUVnf2R1bmwyka
	 3IE9b5enLWHaALSonY+1xpXYcpHmyHZzyX/uHM7lDn8U5sTlwlRJPW5fDga7l7Je6U4oP
	 Ln17Hnp2zfmqZnw0/RKOrN/72gCLMKrJjZMk2SCaLPYTsXWq4WT4vH68unziriHnVuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKQD+ddQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96747606A31F;
	Wed, 30 Dec 2026 21:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKQD+ddQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCD801F000DB;
	Wed, 30 Dec 2026 21:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798665326;
	bh=hh1gAcKqepT0TcKQOmkqa6RAKwYgdfaLKSEuzjsmaWU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mKQD+ddQXZqHIzxdJPQNSKwLM+ycHOtdxc65SU2V+azmefgw9a7AOGZbMYt/yywtW
	 WJnotOj1NUwbDgkrLBIiyy/ADYD24lvNpc7e/0VLKApFzDUh5isQI97YKXxX4xA/R4
	 RvBBesrxi05tqACzWFpj18JOR/BXqaD6fTjo0IhUZJPhAhtZspEVt0ZctOUhghgF4v
	 5+OiDD0MP26XEpKZZWPqbj3Q4N3WBs74TOMxRfKXc1lRIpcnTtLpq+tXBXYKwBVuby
	 ds33oB9qwvR8W6Rsh+jBey8rAk0CW9dBQDHYBD8Wj7ixl1J4bb+hrJVOhude19znZr
	 qVkcuocYTg/2Q==
Date: Wed, 30 Dec 2026 13:15:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Eren Chou <manbing3@gmail.com>
Cc: netdev@vger.kernel.org, Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Stanislav
 Fomichev <sdf.kernel@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH net v4 0/2] net: annotate data-races around dev->flags
Message-ID: <20261230131525.6a553c6a@kernel.org>
In-Reply-To: <20261227145811.1464203-1-manbing3@gmail.com>
References: <20261227145811.1464203-1-manbing3@gmail.com>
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

On Sun, 27 Dec 2026 22:58:09 +0800 Eren Chou wrote:
> syzbot reported a KCSAN data-race on dev->flags between __dev_open()
> and the RoCE GID code. Patch 1 fixes the reported race by annotating the
> net/core writers and the bond helpers that read dev->flags. Patch 2
> annotates the bonding writers of IFF_MASTER and IFF_SLAVE, the bits that
> those helpers test.
> 
> Compile-tested only; not verified against the syzbot reproducer.

Sending LLM-generated fixes based on syzbot reports is not helpful.
This is not fixing any practical issues.
