Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053369;
	b=LJpKNsBo89mQiKbwH4yHdMB4olk9qsT4NKUCD+v8xObCYFvaACTmIVs16Klim1rAxdWa
	 DGtMuh0EQIIRcIRzL1IlPHdWAqaze7tL4L27Tt5HZZ0zxYTjTwJ+hJZH0uD5tZ/JFk1qa
	 g2ZIqi0kV1yw4xPmm4/Yw8RjNVR26q61TjsQZ5/C7blbBuJvh48pirYZfdEVbQojJEmbU
	 kncXsjdXmDnJVD5SIFMwB9lurVEZFk96S2AFHYH9Aw6V2Me/3FfCzE0VZ882Rh6JYdzck
	 uBKniEVSmXH/vRbnNu+kxUw/O01rIp9X3ss5Cr/5EbBhzkm2liT4QkKmm/qIjGqHRsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xlWnYi2OtUCURuiGVDUjBstnjKa8u/4YMFTCNJnRlHA=;
	b=pZYGW/1yql1Z7rtOSBYIrE0PcmJFoJF2DO+8EayRiy6Dr2dQTZhR0v/ADghVA8nuV7bs
	 g2dP3oFyO2JvMvw5JhcDeE5uUSETZC5cSXqrignY4yZRJue97gPzbsecbSrOpYJYMX5Io
	 LJ0uD1N0+3FNpmCWnhhqBogbzJfWLiC/4zpZprW6lobSx97NQOXYSVZxnIVioLba1Jswv
	 IBHDdZjpkT3rGgLaRfkc6hJCJkTAeb3ZTSKP7+sl1nyj1mTrzDw7tZDFhZJNSk+qJm3E/
	 WiOEltk5/MOL7jVhNaGkp4bkZLBYkIEr2KL9ReyaayuxupxoPXqBxR3OfRH/RE1ZwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuxKBSs9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D29606A31A;
	Wed, 23 Dec 2026 19:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuxKBSs9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3571F000D9;
	Wed, 23 Dec 2026 19:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053368;
	bh=xlWnYi2OtUCURuiGVDUjBstnjKa8u/4YMFTCNJnRlHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JuxKBSs9iLrXbRjfw2pbl/G6Qx6OFzdCDYbDpJm77e2OG3pZ4W94Q8VBWj2fPV5Qi
	 WNrpi6oc4pqox1djXwC2kMRPHK+0EVxmQiyQBCSTHSNktjrqgs9qG5xeAKgOciw6oK
	 JmaWM96QEBij248vNoFV0wdDO3wQpm88BoAvRbd35trz0exXRDkGD8tiPgPcDlAXwj
	 fmREhqkgEsv0QidJqsl75mYXCx1NZIMMfERJVl9YmbzNNlCzxnDtYi2NbK0d63vCE+
	 xlgEzctwTK9AHD9eDd/mN3ks+bh9j2CG47n/J1GrvvtABk1WqQgqXWaPisx2cmcdIT
	 14aVodXvvnQZA==
Message-ID: <sashiko-outbox-286544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/smc: reject CDC messages after connection
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223190050.2063989-2-bestswngs@gmail.com>
References: <20261223190050.2063989-2-bestswngs@gmail.com>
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
Date: Wed, 23 Dec 2026 19:16:08 +0000

> smc_cdc_rx_handler() drops lgr->conns_lock after looking up a
> connection, while smc_conn_free() calls smc_buf_unuse() before removing
> the connection from lgr->conns_all. Because smc_conn_free() only holds
> lock_sock() (sk_lock.owned) and smc_cdc_msg_recv() only takes
> sk_lock.slock via bh_lock_sock(), smc_cdc_msg_recv_action() can
> dereference conn->rmb_desc after smc_buf_unuse() returned or freed it.
>=20
> Update conn->freed under sk_lock.slock in smc_conn_free() and
> smc_conn_create(), and skip smc_cdc_msg_recv_action() in
> smc_cdc_msg_recv() when conn->freed is set. Found with LLM-assisted
> review, reproduced over Soft-RoCE (rxe) with a test delay before
> smc_lgr_unregister_conn(), and tested in QEMU with KASAN and lockdep.
>=20
> Fixes: a6920d1d130c ("net/smc: handle unregistered buffers")
> Fixes: 69cb7dc0218b ("net/smc: add common buffer size in send and receive=
 buffer descriptors")
> Cc: stable@vger.kernel.org
> Reported-by: Xiang Mei <xmei5@asu.edu>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223190050.2063=
989-2-bestswngs@gmail.com?part=3D1
