Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787815;
	b=dJDsHfuoSktiYG+2+osRsiZYgrJRlWWTpJOQ+pvXbxJnyl+AGXKslW1iF7zPc6FOUYGx
	 UFT5dyaJmMHD+/9WHKKLtYztJ8lzPoCORiJzBeIww25Cc0Xwldy023ynBFw04asQQnaez
	 u0sYktyTl1uhWiQRyCQmUSbr/7j5KEucoCak/pDvTzSg0ygwzWWgKyIzmmVChagahg/tv
	 d0timgNLHVyJybIezgDVfcKdzraXUmwcBQuZ+bANMU9sH6+grcEooIoitpLbgTnmrMWa/
	 XTSsH/g2AoVXFkqcMPhx73UBEONapY98IMnoOuIcPlxLl0Sy4NxVVkIN3i1fG/qiV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9P4tjXVubXI6hBZKWcNArEpZ2caomwHzMak+MXmCfSc=;
	b=vF6+z/GflI6KHwOLhtG1GS72KmyNDRUy9jOiIwi6UhgV7rD+00SbS9Pfuviv5kvKFdrE
	 ZOQVEWzRrjx1PrwY25VPqXX8Po4joP38CzI+23+t9Bi+It1nhvYAHpOjuwDvtiZqtgWeC
	 uB35Dkjt6JN0BVqnnOqTc9rIpjF/2hStY9oFebYs6KOCOzr0OPyrr4BWPf7MWRQxO6tDx
	 Y4xQit1hipRL5I5WGwjwbKjZhXo3GK1jfCKS24bfM82iOYf6ESdcMil1HeuW5vwqkYJxR
	 +tWN4LiWVQXh1tkJz7QghcQN4Sa4tosECRcRls663QJE1HyQI8JQPR9NMMWCpcAx2gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NSe/BAmp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21E0606A683;
	Fri,  1 Jan 2027 07:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSe/BAmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423471F000C4;
	Fri,  1 Jan 2027 07:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798787815;
	bh=9P4tjXVubXI6hBZKWcNArEpZ2caomwHzMak+MXmCfSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NSe/BAmp97Tc1SYSvIvoUnKBDa+FlwpBpb+HdJEgMIzTc5X0epQ1UTHeIIpprz1l+
	 P+swU1zOTPkZ/jyzv/1B48C/ijz23fpLvZatx9RRPIyD1wtElu9mpc02KiQSuaea1b
	 vnGvJpPmnT43vYSsccgrJgooI9KnH1BwCZ/iKHSgGu9c7rbmEQgLOEoX3teOAjRTdm
	 1WXeuctZYn2FRn2iO0zc0pw5ZTS6RqMWZhWckqTfozLKGQKhYWNu4IbO3322VdwEGX
	 WO7Gzg5OgHHf6urx3fRu5CZdODbGhRHVmgdDY4tO0838Q4KczSM9apnZeyBLmSimFu
	 ekdPxR/tsJR8g==
Message-ID: <sashiko-outbox-294542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zay Yar Htet" <zayy4699@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20270101065211.22132-1-zayy4699@gmail.com>
References: <20270101065211.22132-1-zayy4699@gmail.com>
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
Date: Fri, 01 Jan 2027 07:16:47 +0000

> A peer can send a DELETE_LINK request over the SMC-R link selected for
> removal. smc_llc_process_srv_delete_link() gets the receiving link from
> qentry->link and independently selects the deletion target by link ID.
> Both pointers can refer to the same struct smc_link.
>=20
> When smcr_link_clear() drops the final reference, __smcr_link_clear()
> zeros the link, including its lgr pointer. If the group still has a
> connection and one usable link, the handler transitions to SINGLE and
> starts local ADD_LINK recovery through the original receiving link.
> smc_llc_add_link_local() then dereferences link->lgr while initializing
> the LLC header, causing a NULL pointer dereference.
>=20
> After clearing the target, select a usable link from the group for the
> recovery request. This avoids reusing the cleared receiving link and
> preserves ADD_LINK recovery over the surviving path.
>=20
> An unmodified, KASAN-enabled Linux 7.3.9 target panicked during a two-VM
> SMC-Rv2/RXE test when an instrumented peer sent the crafted same-link
> DELETE_LINK request. With this fix, the target survived the same request,
> returned to SINGLE, and retained its connection. Normal link operations
> and connection teardown were also tested without KASAN reports. The
> crafted request required the instrumented peer; a stock peer was not
> shown to generate it.
>=20
> Fixes: 4dadd151b265 ("net/smc: enqueue local LLC messages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zay Yar Htet <zayy4699@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101065211.2213=
2-1-zayy4699@gmail.com?part=3D1
