Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907672;
	b=xIRr/bLee0HgAcQHqTN3UQV/F6PnJbQkDqR52oj0LtGyAyBuMQ8PeeshHxKOmmPHFKW8
	 rgzNWdctaacB8VMl3djDn5qZ5gfWrojFkGb+wxRyROpLczPaObqW/CanFWHvjhMYau2x4
	 6L2isxd14JICpU9azh0ppOgqaQSUHde8Ifc3E7/QgaUp1KM7HTJxf+TAliC+fgt7RjsB0
	 d2ZLCQYz1pVD1jCzPn9mDt4n19u8Bh/IhtgObcxr5lRhRLXI9MNw71DY7f8LsViDjeysh
	 WGkw0NZrXlDPd5FUm94xmlgwIjVIDcU26JIYZOQPTZzItVYjnm6QRP5kAYywL5jnlVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CLKPJeVymlP4UnfJJDHiLz9gkeJ327LCaNuJac9q+A0=;
	b=dyPe7bY7vDCWSpp/t2tFknfJTXjS6kWKSapPaJqOjNuOzc7ImfMS0OffaRvjEfDac2Bq
	 eYdhZjKvUznTuO4L+o1Rx8Jm5mjTQkhvFCDAgZ+DT3VA709aFb+SLxUvYSSsn5UK3c4pI
	 C5y1pCH5s7qt/RnZ/0WTpK9BNUOuUSGgX3ujckaQry1+6IB8gcFp34RlF+B29zK3W+YfJ
	 /OoKnMMf8gIKFk99Js2lnu45y4u6KlSungHBfIRk6fwY/cbVKu6Hdq8pZ0WuVFyvpbw2w
	 OP+PjUA6AOBuvLAC+4p3K/T9VmTMDVv1tQPzvKV1NJEdRGE/9GFDIbpUx3m9lI4PdlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRlxj2Qk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BFB606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 13:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRlxj2Qk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF7E1F0092B;
	Thu, 10 Dec 2026 13:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907672;
	bh=CLKPJeVymlP4UnfJJDHiLz9gkeJ327LCaNuJac9q+A0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KRlxj2QkRKq7DpGJ61ZpKYCukjGz+OzoXlGB3VKvmaO/ZnCMYT7WN//H8EyBqolD9
	 6Jrpgs6HKfeT84MRSQShMtaf7TLTvxbnqDyxTrC4247PuIe9O4eUAyvggVCIXnQOEe
	 1VbopDtv0+4axFFRkeQX6iJAzBRo+bTK2OXFq1pN6/NvuYmPGkueuk2uI6uFaxqYms
	 SoudUitBewnE9xkWUsfJ2xVdayK6I2CNoxCymCqpxxiIAiS5d1mcL7y+0jO25Coj7j
	 sveT8sEKy+CSCZMWdHfINhvnHKBNZ+Y181nkr4hwVcacpfLxmIcsBeVpGLng3whUee
	 yshxAt4jCFhrQ==
Message-ID: <sashiko-outbox-261110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx4_core: Fix potential special QP
 allocation leak on setup failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210125107.180971-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210125107.180971-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Thu, 10 Dec 2026 13:01:11 +0000

> Multi-function masters also allocate the special QP capability array.
> If later setup fails, the load error path only frees it for slaves.
>=20
> Release the array for either role, as the normal unload path does.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 47605df95398 ("mlx4: Modify proxy/tunnel QP mechanism so that gues=
ts do no calculations")
> Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210125107.1809=
71-1-liguangshuo@mail.sdu.edu.cn?part=3D1
