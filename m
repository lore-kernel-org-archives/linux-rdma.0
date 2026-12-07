Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628112;
	b=UrizIEoJ8FhV002mA7f/AD+Zo0cpj0qzHCVnwILINLRXe1Y6lrCqT6GuyvFN3dlL9xZI
	 pFtnOfqqIeYct2Psx2e12oBPYecVvoERT6okrWvpwckrLGp97LnUyhW/2rAYEma+cdkjk
	 yMH9+kjx3d0IPnhgq6HXmk8Z2YW7yV11cyTGGmVgOlktPxsPrjgbZvq8wNbi2uQdnVnWL
	 tH/VzW2KXu4+qUz1wrs3kEvz/x4vYIyeBGi8IZn4HbEmaDkDD28r2iPhSJINvf1cjQD9c
	 8hVEdPRBhBAi/sYOmVFW+7oy2xgFpVVtOZPfYckzpD/QnxkX5A7bkdp5obgZ79OcyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KPMkcQo6wahuu984JeAEZM0Ew21Zom1Jx2kGNZW6cXw=;
	b=Fz2Tb1vOUU1ra+zysoue8qb2MwEolasY9bqP8dEXUVrRgGIFMx7JnKHF2L4ArEMLPtG5
	 oXK/O2XUenueSAMKRnDDviyO+5onDfn4Vkqc/Nyd1Ga27Io2mDVM6KCS+3GfhZkbRJ4zc
	 UFWatQdGJJ/eqtS5h3YAGshaGRwrZgxold+aXQpeEussQft0W/gC8N1tKkbOmasMt/BPh
	 o3GLrW4KakanSzn0Bt2dULk06cTNRaqZItvx47E2IeAIX/jIFuO9QdxT8GLc68h5kv9Su
	 3noOfopFWgbUWQQuVbaASn3pP2qPLKhtPB6ihF3otMuPEgAuFyFnknTZUR8zb/G+Slg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUBuqQQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4E5606A33B;
	Mon,  7 Dec 2026 07:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUBuqQQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 632601F00A17;
	Mon,  7 Dec 2026 07:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628112;
	bh=KPMkcQo6wahuu984JeAEZM0Ew21Zom1Jx2kGNZW6cXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUBuqQQzqPiioOgtHWMbv2kJPMudyS6E7Wk1HxvXQIdv6pw7HmpoqsrzeAdqsHpRI
	 ewDpdu1tfO5YeaP8+uo33siwhFJMNxoc4uQuTQ4ba6tvkdP9Xrfj8rLQ151PZOnqEQ
	 IVGnwCI3nxR1JELtloQDUd0n62aLNdiI0ieDJaxb735jw8+J3Rp7te2xf5NziFc2ul
	 TFktzzTlSfHdSusmoXfv+PwVmSZ4TwhZRR9tSMRKPabOQS49U0igyxp/5qBKLCFOtc
	 f7sLt99O+gfGNC1XiZLBv4AIbYM+MQhyP/JDQW9VyY26XEhIpUeysFTAevVJhGqzga
	 zJSimVvdMu91w==
Message-ID: <sashiko-outbox-253483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 0/8] net/smc: fix the failover cursor switch and
 wrap rollover
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
References: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:21:52 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 1-6: no issues found.
- Patch 7 ("net/smc: skip the urgent byte when it is the next un..."): 2
  potential issues (2 Medium)
- Patch 8 ("net/smc: switch the cursors of a connection in SMC_A..."): 3
  potential issues (2 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 7 and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-b4-disp-7a=
a83bc6-v4-0-90de285008a0@proton.me
