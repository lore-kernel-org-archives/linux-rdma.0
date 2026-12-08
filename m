Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770170;
	b=q16zIdWW5s/x5Ksa1Xc+CWfaT1VaXFiq4VtWuGPBILoA+JFtcXRH9bxt8GihFnCmFLUt
	 uGrv7Zeb+2/JGmdJGiQh6G/KXZW6RzcUEzfHd8tjUQ1Y93ptE11J9frFFWBic70DbhbLL
	 FVStjIssx/T4XVpQCzM6eRcZK1BzMQWZuuEb3BgxFeos3Eek0UJCtqJ9PzEkx0FCrQl6G
	 C5DfA1AVb7nyjK1sx6tz2Ho25NOn6OuFhSMBGHUg5UZdN4qup3xGpuuNnwzusY3zthfzk
	 idCYfqCq/j10WVTnamUOCalLr6frFyMC03Fw6uLYaU8ofhGWpftiKCeW4M3QI0yefUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F0ovAfq3WSxsFABmOaUyVpY6q6RblTIEzC43J/AwerU=;
	b=RoJGbtvsz3ZecHENchRtxAUYbOMhsiznk8MqBN18IxX9A8lNvfj7yqPRS0/vVQ21b2LG
	 Wi3czBNUioWnaq+Wl0czqh7woRhzh2Q3lFqkKV5E7ZG7bqxrnHq3WDR4POKa9e6B1k6a8
	 UnMf/Xur1DujfUigJArAxhREefvPwmwxkD+rpMwvodkTxtZcfTrE1p982J4+h1hyYCyM7
	 ahpVpIzxN1Ag+HPAeMIPngCNaC4EQDzK5YF+OmbPASIzb/5Mnidi4dHXfk3NFaKQQ0yJv
	 GvKDaQLCwCc4UIkLYGwJXsW1OaEA/pR2Uc7CNrUMTTS1gRag08pYI7sDAD4F4AmDxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRA2vwL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1D3606A692
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 22:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRA2vwL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6B21F0092B;
	Tue,  8 Dec 2026 22:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770170;
	bh=F0ovAfq3WSxsFABmOaUyVpY6q6RblTIEzC43J/AwerU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LRA2vwL0zDZ7zopa6nl7oFw8JbGTfXUsWRGvX6hfYTzl/hz5xw+mKeHRruMuux3aA
	 djR0o2GOi3SYiCYontxi1qfgyW3fRuPEXIk6rPh8aOcccDuS4IqZ2esqW11AdunMMJ
	 sgx2NmLg9cvRu5PfR9XjevxC7p5aikiVoQ1ZpsU7lHvgo1DyZeEqg2OAuqYoCRoa5G
	 oQazcAfzHHmY1sAmrOiQ7GVFtXPA6EoQn/qGV3nnlHK3kQKdNyLwVvogTonnwvEy2r
	 sh30+Y6l9KZbUo4N+ReGx8rU28ae9X+I+FUD+IhsTig9Eeu/R4gBI4ltyZSMSuGKXu
	 nokLJJLF+iSIg==
Message-ID: <sashiko-outbox-257645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 00/13] psp: introduce socket-less
 associations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207224731.1740952-1-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:49:29 +0000

Sashiko has finished reviewing this 13-patch series:

- Patches 1, 3, 8, and 10-12: no issues found.
- Patch 2 ("psp: take the psp nexthdr from the packet on encap"): 3
  potential issues (3 Medium)
- Patch 4 ("psp: add support for socket-less psp associations"): 4
  potential issues (1 Medium, 3 Low)
- Patch 5 ("net: add METADATA_PSP dst to carry a psp association..."): 7
  potential issues (2 High, 5 Medium)
- Patch 6 ("net/sched: add act_psp for psp transport mode"): 8 potential
  issues (6 Medium, 2 Low)
- Patch 7 ("net: drop PSP packets redirected from egress to ingress"): 3
  potential issues (1 Medium, 2 Low)
- Patch 9 ("selftests: drv-net: psp: test socket-less associatio..."): 1
  potential issue (1 Low)
- Patch 13 ("Documentation: networking: psp: document socket-less..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 4-7,
9, and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com
