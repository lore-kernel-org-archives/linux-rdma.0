Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122319;
	b=Fg7koYHTU4CnsBmI2QaNHpbxTXOF+a+2Oqo8T6dzDU4NQ4WYsj4ETxhts3TePCAFpOtF
	 zN8EnWAbeJfTrY+9lLLogkWs4n2IuIIsZaLgR6gSLb03YAwv/dKigEcYfu+xg5tEgOGVe
	 5U7/rU+kR3HcR8YhxSiEAKt67fCgmcUGe1oDnbBjWraeM1s07VSOeaauR7mMnG6YchZ11
	 hBhSYZ+lL0eYuAlKXVEjtNkK0jhc4xjX1m3pWyXmP7gpyiJS4Q8AL5nJFWNAQjZX1A++K
	 vBinMFsiYNRyH4VUn2N1N4P6noQLjby3qEGWpdt0YlC+ON+2ER/ghKdNlBli2E1s0ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c0iKhIWtcqhj7rO1Spl0Pe9F/CitFNSq9loZZ5/SIXY=;
	b=4TVkEHlepWheObqA+2Zg/J8i3VELPyJYYfdESSH1tvPyE1Hw1rFNoD2cBk6Dtqny0dG6
	 MqzBTHlkFUaIAdczcOIFlSG7+P8dEGGfm/LqFBzs/0dJynNzvakp0qqhpiIohkrwMF7+R
	 5umXVjkRFByQirgDSrLV5mw07ztB3maf6T++nO6naDoezA0oOoQp67pRgp+aP1DTMjJ1o
	 AM/m3BBv2M87+8rRHIf53nIVLpari7UukH4tJsy9pJnU2Pqwyry2OgkHIOpxeo9luIQWw
	 zDhIxc3MXvTEZvQ9W37R7w3ONHl9CaFtR7M0Kus7d5NUwFRVmNbVTSyRQsj7kcomHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZZAcnyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56716606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 14:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZZAcnyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67A71F000D9;
	Thu, 24 Dec 2026 14:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122318;
	bh=c0iKhIWtcqhj7rO1Spl0Pe9F/CitFNSq9loZZ5/SIXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bZZAcnyEO8cvbw8hWuragIZaFK4sneqCO70zOGNKpPCPtrFeNpRvVzgvgLSbzP2tg
	 JHPuqkYBJIfRzuV4/3MMkp7bZzNGiXwR839JG9w9Xk6t+LSy+6arNl6VRejkrLLvoX
	 eL9sHUkb8w6oZTruw2vspW2atcs92lycLO1SGleJzLYFVkRUP97tj6tumYBWHuU4WT
	 o8izRf/kR0SNJhUenQM3/WdWbRVEFi+Ei07FPWI7X052QmtBdr/sEn5/Ox+mmocTCC
	 VoMaNAfRlpxqYVwACAw6kTSsG+VccrifuOQ+X/osJcuUUZ51y6wzpCMvrV1yYq0dQm
	 q1ulKICiPXhkw==
Message-ID: <sashiko-outbox-287425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] IB/hfi1: Fix TX ring memory leak on queue
 initialization failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224141857.1265719-1-liguangshuo@mail.sdu.edu.cn>
References: <20261224141857.1265719-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Thu, 24 Dec 2026 14:25:18 +0000

> In hfi1_ipoib_txreq_init(), the free_txqs error path starts unwinding at
> i - 1, skipping the queue whose sdma_hdr allocation failed and leaking
> its tx_ring.items buffer along with any sdma_hdr entries already
> allocated for that queue.
>=20
> Register TX NAPI before allocating the ring buffer so netif_napi_del()
> applies uniformly to the failing queue, start the rollback loop at the
> current queue index i, and skip the sdma_hdr walk when tx_ring.items
> allocation itself failed.
>=20
> Fixes: c874ad879c2f ("IB/hifi1: add a null check of kzalloc_node in hfi1_=
ipoib_txreq_init")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224141857.1265=
719-1-liguangshuo@mail.sdu.edu.cn?part=3D1
