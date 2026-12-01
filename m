Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151712;
	b=mDTmM4W00qiFXz57puRTvKntu/5ZAseu8HaqVAUxuf11bnG7TRO+CEZN6O7h5iyXrA77
	 bDlxVprYaOQ9hyEUzHswzol6MelzNz43IOi3eYBvNs9444UF+Kb7SV0qAe9PJ1HW6+cCT
	 psYaxWQps5OUQfammMXAM9z4rhiamoJL1X/rxRQVSGBF12Qj0K3E+EoaGjIsF60xenjt0
	 tx4aWJrh7Z3BANLrQal3Gx33ZDUGyZU1fzSRRyqGVLEtpJkqoyP8Ham81CNyiF7POxsRw
	 h7v3jkPWaJCehFe9fM5eXIhr8CgSUkUzxwt2R4nyIMpLupMWbsbxbXm0szFrqunnEnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151712;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=eKIk/mI0pvyMGG1LuN8nvTBekO4GtcHn850/Y1GB6KM=;
	b=OGXOFMFTc6QA02FAzSV5UPf0JxL5LFYAcrC47STnB2/agGDHFKEXfRCGyx/UGo3tL5WL
	 KfoZ6oDQ14GtxUv+ZgtkQ1y2MsvjPAGXNvOg9wz65Qu10jtm81L+TukUev/qDr4jzcgVs
	 iBvYEIKiWpbNf5x23d52oaAZB9raxLUHzo/6ZiVJ/G5XpqHtGICqH5sxuDMfGrUwt9O91
	 s+i262yTLbCQLeMYhoRfZzRca+D39RQqgXMkIQbMn1lIXCdButU/b/mn54xeA3ZjQjWZD
	 3hK0FcpKtxm8jK+MoR8w0NtXarNOTSsYswxd+bAHczhGmXBfyRICp1wRsgN0a8w6Uuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IENFgiBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB116606A32E;
	Tue,  1 Dec 2026 19:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IENFgiBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9661F00897;
	Tue,  1 Dec 2026 19:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151712;
	bh=eKIk/mI0pvyMGG1LuN8nvTBekO4GtcHn850/Y1GB6KM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IENFgiBvOim8sPAvBMScrEylI5/4XEKGwhqeIWPsw59c3JcnE3vMLqna0iSNZnihH
	 FCy7Tj1yBTI+rD2zK1TKuzK2ZpBdV8TYsD+R6L21nrDkYproHG4WA80dDi0Xafzt6H
	 fo/8qMk/hNi+jxyg3SzMelxFEe8D4KdDVlBoCJbEH2f+GD30+JCB9CrrpB0eCbnVnl
	 dNTEi+T+ml25G7cJXjfIraXmeTTK8WDw5WnNJOj4PeayDeqMKihk8TYckqr5+LKxz1
	 9pMHaKaueY4ThLznnlds7HVFeeUe4ofjzDyeOmL9jABgWbY/qJR+RmUPsn2b38ykVO
	 QjGuXHoYRC1Xg==
From: Leon Romanovsky <leon@kernel.org>
To: jgg@ziepe.ca, Serhat Kumral <serhatkumral1@gmail.com>
Cc: bharat@chelsio.com, larrystevenwise@gmail.com, 
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, 
 rolanddreier@rivian.com
In-Reply-To: <20261126170841.11048-1-serhatkumral1@gmail.com>
References: <20261126170841.11048-1-serhatkumral1@gmail.com>
Subject: Re: [PATCH v2] RDMA/cxgb4: Use dealloc_driver op to fix ioremap
 leak on alloc failure
Message-Id: <179615170873.439137.13368758181276038688.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:01:48 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Thu, 26 Nov 2026 20:08:41 +0300, Serhat Kumral wrote:
> In c4iw_alloc(), if c4iw_rdev_open() fails, the previously ioremapped
> BAR2/on-chip memory (bar2_kva / oc_mw_kva) is leaked because
> ib_dealloc_device() does not unmap it.
> 
> Refactor c4iw_dealloc() to take struct ib_device * and register it as the
> .dealloc_driver callback in c4iw_dev_ops. Move ib_set_device_ops() and
> the xarray/mutex/waitqueue initializations earlier in c4iw_alloc() so
> that all ib_dealloc_device() error paths invoke c4iw_dealloc(). Guard
> c4iw_rdev_close() with dev->rdev.free_workq so it is only called when
> c4iw_rdev_open() succeeded.
> 
> [...]

Applied, thanks!

[1/1] RDMA/cxgb4: Use dealloc_driver op to fix ioremap leak on alloc failure
      https://git.kernel.org/rdma/rdma/c/3a1a51eef83971

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

