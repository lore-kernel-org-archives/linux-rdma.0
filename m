Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961264;
	b=LuZUo6L69B+4mVNxZa9dKZM5a5mjk8iDf7hs5mhxci4YiYtDKWXfbSa043vHhIyIL0Ci
	 m5ETPWN+NGRulF66DCZstv74tVAoG3H2MedKqVxvqgELLAIkxwARU1No75TjuBjoQDjcS
	 sz59B0hi1yV9ZEP0HQFExKlr9G55e0WvLJR3CxdkEThmN3mqzIvzv+D0u3XFOZ+2igM4Y
	 8MnDuwcGaey4t4VjS1CNrhuR1I5BVCAGlhMgSqwLsnkbM/eTEriQgnIZwEck7vPgT6pqp
	 OuhlBYpHagaTwKvfo3vmqzxgW25FYExkA8z2OGRRpMbt6PpygFvXgTRgBjRJ/JCMvDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=c84urnlzk4mXxp9+lUDCBYyI1S2lz2qr3/3UGbkHAIs=;
	b=sj6wizoTm/7z1ub7niHBkkR2v+7IGzzMGuDSJI1+l7am3VFUEw6U9jkQ5RqyeYLtsVeN
	 cnu7kbKJ6aOgOjCaAKnCRbWz1gDUQwYMwh+/0k0D0wNGutH0OV8gOQiV3HW5MhFCfPiGm
	 VC9elok1VGtFNbnL3UhK3pzdlreJEodpicGExSXiejofT39VrDtuO+CWXhe4KF/eKrCt8
	 vqGT+4jWkpV6mz8BaMYI9/k33n/cxUDPUc1xpB9Fpb6r4x3vR9e9HKCBySndgGldHTSW3
	 pbXlLApQH+V+Mrr12kEdu58K/9iYAKi/OC3v7EyoH7O2lzX7cbR9fd9vywKfiUR6pFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY8lQO48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB29C606A32A
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 14:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY8lQO48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4BB41F000C1;
	Sun, 29 Nov 2026 14:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795961264;
	bh=c84urnlzk4mXxp9+lUDCBYyI1S2lz2qr3/3UGbkHAIs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IY8lQO48BYvBShiHJQWkiShDFCzeLvkHNgm0UT0nKGJevXdaRJS5Isy/aqDg2P1cG
	 YNbc3YDpVx62oEvdjZDP0YVcg8v/cgYeeA7EAlKvmXTxSYMKVCIqVhULdN93TJusK4
	 N6sslzSjDdI5uU4X27/nzuSBUNicPv2ZTd31LEa4r3RI4HdyKRWezLt2qGWlwTjCOp
	 f7bQllqpuBQYWJKspxIPgmGcZwNNriaX8temVucs8Yc1YcJMok4bJo/3Dx1LIZ5Dgl
	 YEkHXO142GZX3LlXnxzu2yah5fF4NW73oXU9eGwMfzFAwJOt4yPiutuAXJRhlagFf9
	 nup1rRQXzlO+A==
Message-ID: <sashiko-outbox-239684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 0/2] net: keep the TCP fixed-ID flags on the
 header they describe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <cover.1795869698.git.julius@bairaktaris.de>
References: <cover.1795869698.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 14:07:44 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("net: keep the TCP fixed-ID flags on the header they..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1795869698.gi=
t.julius@bairaktaris.de
