Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774008;
	b=b7cbtVrE+H0LAT//aKkal35SBBJXyi7+YC1Y5Y1WPs6hD91U2M3kitKaCSo4PxhGDLVc
	 /RLhelM/VjUdMwEKPiqv0xH8rFfpn16HmtXsTx02Vz3U9qd4VW/FvVMUwXNhDjAAz5duW
	 8hk3/kljKDPsHaQpeim/cxHkL7Jy58j1Y8VJXFLcSwec+A7QTfU0ja1ov567vNeEgkYWu
	 wvfV8w4Z4+DZ3IZjpgqfkK67DwvMfVHxRc4RHWZUfwDA9NQo7yveNDJEe4tT1wc0F5Dpf
	 MEOE2nyj9B4UoxVVAAqFZS1D7hXSLr6eO9iYo6xhdyYzysE0CKf8X62fhRPkdO2gKdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6zojxJTWjBHo8Jh3SJe/suf7tA2gwAhVbVmtCic7YB0=;
	b=EutppYwl4p7XJ7HufxAw9EcQaM7fzI4DnDvDy6aQcnheh1BrYIjzaDcbVF8ZTndh8uhs
	 QHYJI3nMHmmJwvc06wwThkVq26hZxrUSq15sQgw7dkY6vjfwxDKict1u5E+z61QS/sX3x
	 J9Nf49dbvPAiGVvOGArL/KaLZB/Nij3ZL2vctV0Wc6kO9HSFEvxDisZ4+9jMpLPAl0sxD
	 Q8ZPRjcuEw6WKTQy6mYOEbw53BW8CXeEQJW19U0Bt0hZdtfgWKVX95bqWKlulH3CX0cwL
	 A7SCqSqjDJwSNlQEV9ux3zoskWnJGS2mzQUvpUUqLpEecM6NZYAYrHzW2tAH37O9qnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTkqL2Uw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2607606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 13:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTkqL2Uw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C091F000D9;
	Sun, 20 Dec 2026 13:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774008;
	bh=6zojxJTWjBHo8Jh3SJe/suf7tA2gwAhVbVmtCic7YB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KTkqL2UwUa6SdNyIYkc+VLPOSe8dqWNBCa90iNLi64yQcMXeHh6g7fZcGtQGLUkft
	 hipNC4LhkvhKrPKEhtNboXC7/xXVBfKtQ18W/XvhcT18fAykHt9F3wSSrwhtFirXw3
	 Qg95R3H293Ox6uEiuHXpr56rlucsUAFTLn2qeRyNTo1Yl9H8IYIT1S4ePTeK7nubqc
	 3h4OiK/XLmSGpOcW5TbJQ4Sdhf5vSxae4HoU89TWuga2EPwMS5tV+cPFS+rwkwb4PH
	 k1HRVcz276p8LRQS8TEJsMgLBkmo+3rEBy7LK9xZ9aaeQCI+JCtKrSx/eGVdRhu3xA
	 V62GjKkY2U/mw==
Message-ID: <sashiko-outbox-280380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] IB/rdmavt: Fix lock order inversion in
 rvt_ruc_loopback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261220132840.1715711-1-sashal@kernel.org>
References: <20261220132840.1715711-1-sashal@kernel.org>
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
Date: Sun, 20 Dec 2026 13:40:07 +0000

> rvt_ruc_loopback() takes the sending QP's s_lock and then its r_lock
> around rvt_send_complete() and rvt_error_qp(). rvt_modify_qp(),
> rvt_reset_qp(), rvt_qp_mr_clean() and rvt_rc_timeout() take the same
> two locks in the opposite order. A looped send that completes while
> another thread modifies or destroys the QP, or deregisters an MR of its
> PD, can leave both CPUs spinning with interrupts disabled: a hard
> lockup. On hfi1 this path handles every RC and UC QP whose destination
> is the local port, unless the loopback module parameter is set.
>=20
> Take r_lock before s_lock where a looped send is completed or fails.
> In the error state, drop s_lock, take r_lock and then s_lock, and
> recheck the send queue and the QP state before flushing each work
> request. The send queue scan and the RNR retry still take only s_lock.
>=20
> Found with slockdep.
>=20
> Fixes: 22cbc6c2681a ("IB/rdmavt: add missing locks in rvt_ruc_loopback")
> Fixes: 4d809f69695d ("IB/rdmavt: add lock to call to rvt_error_qp to prev=
ent a race condition")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220132840.1715=
711-1-sashal@kernel.org?part=3D1
