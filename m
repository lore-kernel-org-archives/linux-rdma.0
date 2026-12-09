Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806956;
	b=4Dj50j/brmFODovmOo0R13hky08EYAj/cjjH96ZFmhpDKE7ubuuc+fcJFcJgGoUAM934
	 7tc6c3q60hi87vuPklNbMCqAqv2eugBMsrfkci0tbn/G7A5YU4A2lHX2/UX1szKOHqSg1
	 JyBrkZpgPPlNx0rl/iuwt50E+spprUhBqorwq88vP7ZAbnI4Sbd2/1Zokdov93ISJK7YF
	 GazpxPg6eUixYF3UCwUvf67vAb6MWA9CPnF4urc4iIJN+I/dCUXKgwheGBDRLoMgivhUi
	 zORStRUxWv54PehRbfSFHD5CwRTU0voakE1aafn7RL2iBxgOyRqgDgj5ZdTHlvNJq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xJw5ffNvBrhRtN5iecifIZwHKa5A6cl+7QW2mt6h4KE=;
	b=pKx7mk1UqS03GNrNKNiNn4fZ2HQ9WCL659+KiKEADYU3ZUz7y1Tet0waE3RD42ixWE13
	 9EbAnxhzqPwO0WTC5P987OGYLb9DM5pht9S/nly+khnYlLMWyt3E+5OnHkjG9SNKdn1if
	 j9q4LociK3OPx6PF/s/2cL3TnSi6EXcB3pVPE87j0Na2IwY+RtaS50mb5uNfrZT0sBe5W
	 /1Tmj5KGrK5DeNzDjlDkTXNDAjKF4dSwMKgdSNYX3z9Cn+TQAh4C9Kj4YbqSoGj1r4XUX
	 FIKM6zHty9nJMFkUUT1Wzt/hPvRBCOeuegWgLoTOOKcM5XEpB4dL3Io4cnhKYx31iHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLHtW6hP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0851C606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 09:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLHtW6hP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80DD11F0092B;
	Wed,  9 Dec 2026 09:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806955;
	bh=xJw5ffNvBrhRtN5iecifIZwHKa5A6cl+7QW2mt6h4KE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HLHtW6hPIwOscSqo3u+YdZbbsylD9/6CrhZ/X6BkzC7eb/X2zrEu47rDpstNtiT7x
	 22yOjetUdJudp2l3f6jz2e8PBA0uRL9AwUAkHhA9w9fpyrhUzBGUynhv1M/QMfEyRK
	 gzUyh4vzGLUM8pIPeo8vQh7V1AK1sDX/fL8PR5adB5f64YfPHjK+q3pKgIooIIGDaT
	 Ui1lHrDXbAJG7jTjNa4Ooy/ALfcQeOhDyDuZqdNupokXY1zOy6xOf/o6wgk+jrgOgM
	 koRAoAXzr0epJRv6eMph4XxeYjT9KyLCd1JMdq/e2RDFUEY2ttAZ9pC1Q6yUtL8n/Y
	 NCa7V/La1QGmw==
Message-ID: <sashiko-outbox-258322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/cma: handle a concurrent device
 removal in rdma_resolve_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261209080848.3230692-1-mjambigi@linux.ibm.com>
References: <20261209080848.3230692-1-mjambigi@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 09:02:35 +0000

> resolve_prepare_src() calls cma_bind_addr(), which attaches the ID to
> the device's id_list when a non-wildcard source address is given. A
> concurrent device removal can move the state from RDMA_CM_ADDR_BOUND to
> RDMA_CM_DEVICE_REMOVAL before the second cma_comp_exch() runs, so the
> WARN_ON() fires and rdma_resolve_addr() returns -EINVAL.
>=20
> The removal path sets RDMA_CM_DEVICE_REMOVAL before it delivers
> RDMA_CM_EVENT_DEVICE_REMOVAL, and cma_cancel_operation() is a no-op for
> the captured ADDR_BOUND state. Recognize the removal and return -ENODEV
> without warning. Keep the warning, now once, for any other state. A
> concurrent destroy is not handled: it means the ID is being freed and
> the ULP has raced rdma_destroy_id() against the call.
>=20
> The warning fires in rdma_resolve_addr() through
> rds_ib_conn_path_connect() when RDS resolves an address while the device
> [ ... ]
>=20
> Reported-by: syzbot+6699995b421c8ec7d2fe@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D6699995b421c8ec7d2fe
> Fixes: 732d41c545bb ("RDMA/cma: Make the locking for automatic state tran=
sition more clear")
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080848.3230=
692-1-mjambigi@linux.ibm.com?part=3D1
