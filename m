Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857095;
	b=Jn8W+QMoCT3Op4x9K0NTeDZSwk/JplUZ2UgJZD0BzRMhknvWczMgcYREtjV/A8tL64of
	 L/8JGSj+kACgLf6k5jYn2nIYaVxrHUIIKDqMkA69TTrmxOTiOujXV9c2Pmhd7A+1UmP3R
	 2aCAx+iYShASJr6DWoyCoGet6aJJ1a2CEI4jHbYbq0SNFUEj/GaKb+/B1vF9QSZZOCgp5
	 btnQKDcWoxM/+2PLMyJSNNGuEev000iC4n+hU/9N23APNUqrcHPQz0CMrAJKBZxtnWDca
	 VRUa+tENqcciCc4O+zeL3A+YpJY0hBWJbkuCM2triKhC81zlTpA5OVDIMbCzavWxrZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857095;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fj/3RLEdRSZ9XX+p0tZtkmcXljrAhzx4No50KDZ4s4U=;
	b=zOm74R9W+QOreMq2rIST+tE/yAGlPKT3l+kB+7m01D98nSnMG8FNc0zNFukx+UgbFacW
	 +Fp4mxlfyC7z6kh65p9s5bJer+c3+qA9FZU4nvPRVvsDv1GO4YzwfXqdDeKHYRKVkLixL
	 NUYv0JjUmPl9m0qDBKGWp9We7BTp7iqwJT5Ol1knYLW5y/ZYMZM908+haXI8F/RMurrcL
	 3uE8Qzq0RwrmXGc7iiJ/P0PB2VsFDgkCCzBzrR32t+9SZ50+usWkFKs1OctgLlPUEogP6
	 HOXpx32dV8pYQFyFspmbNr/e1iKpqAbPLLBV0nFwDLcH90LJqVecilpMEvelLN/t4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtZ+19SB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E70606A31F;
	Sat,  2 Jan 2027 02:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtZ+19SB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4031F1F000CA;
	Sat,  2 Jan 2027 02:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798857095;
	bh=fj/3RLEdRSZ9XX+p0tZtkmcXljrAhzx4No50KDZ4s4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MtZ+19SBoSmAecz4bNQoX1xUIKykqPLPCHuYMFjy/ZOFIkOTmRlxFUGvdBaO5zE5C
	 DeVkuxr5CZH4Kom1X93BzzjplUjdyrc38Mclrf7YMA6ilMD23k2eV011xPeL1BO1UA
	 1f5xtN0IE9V3bLXxi0ePmxTAvvxuAn5bTAS3hWWnf4ek+44AtIIo5SgnGQV797aSx9
	 U49ZhPaXs5DeHAPYcNiKtFRzsxsp6s+kCnRemVlCOVdx2m2mK8EV1n/ec15RgGqa+8
	 m7SCBIZEDPTPMbQ1+ukl5EVaDZ9Zl24kgGL8BNjIV809lh4ygkw+d19Mk886ZRaePp
	 NJxnfV7nHVGlg==
Message-ID: <sashiko-outbox-295140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: count pages per iovec for MSG_ZEROCOPY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guicai Ma" <maguicai@kylinos.cn>
Cc: virtualization@lists.linux.dev, linux-rdma@vger.kernel.org, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20270102022051.1489499-1-maguicai@kylinos.cn>
References: <20270102022051.1489499-1-maguicai@kylinos.cn>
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
Date: Sat, 02 Jan 2027 02:31:34 +0000

> mm_account_pinned_pages() estimates the charge from the byte count
> and adds two pages.  A send of 17 one-byte iovecs on separate pages
> is charged just two pages, while a page-aligned 64 KiB buffer is
> charged 18 pages with 4 KiB pages.
>=20
> Pass the caller's iov_iter and count pages with iov_iter_npages_cap(),
> capped at one page past RLIMIT_MEMLOCK.  IP output paths fall back to
> the old estimate when getfrag is not ip_generic_getfrag.  CAP_IPC_LOCK
> and RLIM_INFINITY still skip accounting, and ITER_UBUF stays O(1).
> Per-segment counting can overcharge iovecs that share a page, even
> when their fragments can be merged: under a 64 KiB limit, sending 20
> one-byte iovecs in one page used to succeed and now fails with ENOBUFS.
>=20
> I found this while trying to reproduce another issue.  With a 64 KiB
> RLIMIT_MEMLOCK and SO_ZEROCOPY enabled on a TCP socket, I could send
> all 17 bytes as uid 1000 using sendmsg(MSG_ZEROCOPY).  This required
> no kernel changes or error injection.
>=20
> With the fix, that send fails with ENOBUFS and the aligned 64 KiB send
> succeeds.  The IPv4 and IPv6 TCP and UDP msg_zerocopy selftests passed
> on loopback, including the mixed-fragment UDP cork tests.
>=20
> Fixes: a91dbff551a6 ("sock: ulimit on MSG_ZEROCOPY pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guicai Ma <maguicai@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102022051.1489=
499-1-maguicai@kylinos.cn?part=3D1
