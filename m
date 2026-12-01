Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152469;
	b=vgpPlWahHu95mjlIPn89X+t/sutKAGrdfnfYb5uALxSjU5g3cPd1nllQSFiutzQO3kWW
	 cTF42BBrurx5TPC6NE9JdsQCR7VU9nKpwo3ADfd9d0+IiC8fQfiMyJG0bRUTSdvp+yxe8
	 /W4fJgL4m5dNuDHWVt1q7Byj9KUh2Kj270PiyS5L7mRtJ1rDcvwouCAOtaN9pURpYb0k7
	 u6voPFu74Co1B8IDrvKwo2CUhfGwdPZMrfvKHNJqSuXdtmsgZge6o7wIYGTDbL4AX7TvL
	 4k8PxBCKTc0pm5zRmq3lt4kRWcqDIi3VoVVvZMIJP8+03dkEShtPXGlX2wY5m444Z9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152469;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=V7lxnMIriXniyg0ZGbX3+sF7s3X+IrB6CHn19fzAoYg=;
	b=5Dti/PurPoI+0hpJXu3kCWu5cC80v6QDq84hHO9g/StTQWhbD9Pdt657gwBsiyZBEWPk
	 4XrfW2DuBlpxKW2h8RZDdiuRHDaqztZNCG69UMNMxN3d0V1oq4TyFXy+g9J+KxTKy83Ew
	 2NkDHD3dXxb01VdN4RItffJWOExdD0JqsmwS5zbmdF/B75VWM4xXQYfR3vRNnpGgANo0H
	 lY8A1dxJR1vNN9QOaLKgAz850Q3ix5PJ04K1omi6sz5YhyYMU7MBXj+z39p5jjOP63+6H
	 hLD9AMbaqizQ1nj9gNTa0i69l3fuKB/60RD6g/n/iyH6jbkfRJidIhHsDjM8twlaKIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XAN/vEqG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130D9606A322
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 19:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAN/vEqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB72D1F00919;
	Tue,  1 Dec 2026 19:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152468;
	bh=V7lxnMIriXniyg0ZGbX3+sF7s3X+IrB6CHn19fzAoYg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XAN/vEqGzcXpaJDAGx3Fq7uvx16pe4VV2oviIDZfTYA38DQ6KfKv/4S6RQ6LA0FNR
	 syEoGCA7Jp8vHuC4ksEJPZBE11pKo0JrmUDsFsXhebeWqaDN9GbWYqkNZg9yZ9Bkke
	 2Gc3t6aEKwGbMW4DlpBF1ZX1J6sj3ByKWHfpKOWpt+1lv3skFNiPl6ZOXocl6i4Kju
	 hbw+0rbZJoN8sYbsDufLj/q59LOX6LxutmWwnzez0+kreDhhlANghK554beiaK2FmK
	 r/VAULahoR2d//xr1qDePMSRlXJpWgBnWKvVmTSCv94yrzCrN1Tk9EfAD1u/XMRFQg
	 T5MlyuMiIvmeQ==
From: Leon Romanovsky <leon@kernel.org>
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, 
 Jack Wang <jinpu.wang@ionos.com>, Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-rdma@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
In-Reply-To: <20261129024708.279044-1-zhenwenliang@google.com>
References: <20261129024708.279044-1-zhenwenliang@google.com>
Subject: Re: [PATCH] RDMA/rtrs-clt: Fix a lost wakeup in
 rtrs_clt_put_permit()
Message-Id: <179615246435.444380.13171212813194430901.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:14:24 +0200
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


On Sun, 29 Nov 2026 02:47:08 +0000, Zhenwen Liang wrote:
> rtrs_clt_put_permit() releases a permit with clear_bit_unlock() and then
> calls waitqueue_active() without holding the wait queue lock.
> clear_bit_unlock() is a release operation: it orders earlier accesses
> before the clear, but it does not order the clear before the later
> waitqueue_active() load. The comment on waitqueue_active() in
> include/linux/wait.h requires a full barrier on the waker side for this
> lockless check.
> 
> [...]

Applied, thanks!

[1/1] RDMA/rtrs-clt: Fix a lost wakeup in rtrs_clt_put_permit()
      https://git.kernel.org/rdma/rdma/c/7255edf9367014

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

