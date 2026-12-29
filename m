Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554891;
	b=raENSg/DI9/F0gUXuz4GBD/fw3pE20VONn9BBLMs3EMKVJBzWFjj5jyqWnu7lzU/q8V8
	 5Qf3a/5wDWqKLAioCzdOvG1I4X4gtKiRvpluhwEgG/9VBjZGoXGSZ/MA6zUEDUh65CMQ7
	 RJx7ERHPDGDvrRmz+W4msMIx/5sw+y12u5fAEgrI/gv9/zrm3ee78v1yAE3YkFjJmKD50
	 DXk6IBrSG8OH/VzN9OFcjZEU33pVlx9tMZS3P/oUxdw0UgTObeh15p2ZqX+LqvxIxoKJO
	 AWYYs7xYjmGjsTOpI89JbBLyyP811C9KMwLS+s2M5Uh4OuLIv2URlAIA00oPbcACZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9fCwGSJTFoQN+W/h4An4gdMYkyeH/gbcmh06hBMN2Lw=;
	b=mxXP0rWlEzwdAFDXk3He32msHhiCKnZknvqyBiCpqURFv0bC5rrgSrvsHVNKHAaM+l9u
	 6qf1EbPBf7btm3hKlA1HugnWg4MSjgjoAFjpavGqJ16ir2y2fVswotOSK9mMhkJ+HxF6I
	 TTuKvMwaY+5zaFYWWVVZin6+/Qxy9zVI4Dafy263ll0e64oM9SGwXIm7ZMdTqDT2SLHNJ
	 oAhClx+lqjNOhNsn4WZ6XHCZDW1oVc2FZv1sUdk8dZzXiKexaAZv4oXYZOiKrOX2HPZje
	 25iG7CpN8I5U3m54s48Pu4/PeDJzLn+irx+Ob+cZEVWvOSEbGbOVpH1bDybhKTqBPRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amM6WRpt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F22606A684
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 14:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amM6WRpt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CBE81F000D9;
	Tue, 29 Dec 2026 14:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554891;
	bh=9fCwGSJTFoQN+W/h4An4gdMYkyeH/gbcmh06hBMN2Lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=amM6WRptJOCeZV0S8JAbKuFQdHDcuopsxJq/O/i+GT1Xe1Xr3lZHYpz7NxXFpQQ5i
	 jLtGrkBV20n5A8iiFII722U9GYCOGJt7smtXBDDQBfLvOj6ay3a1MDan03rqasq2Vu
	 +28rldmaF3WzAbRw8+3FRZkSMZqOSGHZBXJr5sQSyrt23pCYhtcQRlFF6djuvQZd0n
	 riIkt1in1sCKBcKnK2Hi8F0w+JfKX9P/bf1es/DAZCYlWbgwL8JMmJNxc4dyhQvYDz
	 BhAobHNpsA37PjCEVaBEwll+Hql1keBrdbsh/EQmQQUc5aA3NN+wB7rLZ9bh2pH4/D
	 fPGhI3N/5wwRA==
Message-ID: <sashiko-outbox-291656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 0/2] net/mlx5e: IPsec, fix invalid derefs on xmit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228143421.2496980-1-acassen@corp.free.fr>
References: <20261228143421.2496980-1-acassen@corp.free.fr>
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
Date: Tue, 29 Dec 2026 14:34:51 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net/mlx5e: IPsec, fix oops on xmit with the SA of an..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228143421.2496=
980-1-acassen@corp.free.fr
