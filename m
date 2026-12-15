Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342867;
	b=wzQQ3ZuSvbqF47wHff2fNvw8tcgcnFpc0KSEH0iz3rRF4fUp2RPo1iBKWzI9yRETqCkB
	 To3Wv/vNen1RdZ+INgNaeFXaPFw+XbeV1c5cOQfAW14M9aufagXgc+WVt4UzSDnNjPhpP
	 mMgemuQhiHEzuXBk9kRyVrOJzscUIonF3OSzYRhooeT7qDdo3W234lQ9MQAijc9GtY4pY
	 6U+5e+wY/kjmV4bBTVRi5MLXjbKn7bkt+ncqA25JwMuhiaaiOyOmjVLlWMGPSGQIP/kTd
	 iWUqMbGdMRq7fjySRy9kqm9UyJ24pQf8gKKbhI4wj35odOczGSPZjfJVvKyNAssKNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342867;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4ljMvSHNNoYylHkYd2ShAMFOch7cw/CUvpR3+xRE7a0=;
	b=lAw0JQEZzChLzFvfENuNgRSPLY0dibC6DpCUQ6eHUtf2+ZGQIvIenvzUmq67MSAOR0QI
	 WOcf2Fp2dqPaqQnoDkCZVfvZc3awn556Cj78e0wD6BhUlwIZxXEY7iwHOnN8xBZlRmqUs
	 LJOPt6uQDlLIjuZW83kH1T3H0TeacPogyTrlh1TqG57sP3s9ncTGVVy87fuGJWCMjp1kr
	 epwBCnPH7W0VfdNNBCOvfbtdwfW1+gHgwm+yLXkPjRgJFH4j39yg74CEQtVBhhX3RQWeV
	 roBVkmpthYzfcVkV9Ar2q0UxzEV0KRQGCotX5PQwlCpTNLQ4jpwC9MmxS3ykj3+VqVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QY6SIDSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5B3606A31D;
	Tue, 15 Dec 2026 13:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QY6SIDSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E3E1F0156A;
	Tue, 15 Dec 2026 13:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342867;
	bh=4ljMvSHNNoYylHkYd2ShAMFOch7cw/CUvpR3+xRE7a0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QY6SIDSZX+sCEe1WPLsle8O8GzcS5PXChSGdQub6+3U/Z63RYv6iQ7f7u4POfsxT3
	 BMl54TrpQfiaKGjKypNJiUgeMPa5OPpDEDjirJB3vLLE7QpDLHfGeCAgkIm0qEzug7
	 KZ6nIIUkXid/fJA++mII6hcIKvt3q9f6R1jQS3bQdI3T4A2xb9x0jOt4E0lhCsSSx1
	 OykZwb/Kupgq9zbH8g63Aaht1G8/Pg2+c7yEXZIIgpEOWLljf8hnuQIjkhnc9rxMUm
	 Lq+yyfQ2hNDBTvyST4W2oy1AN8/s/s8e+281Ne7pXkbVDu3nlP7xub7eWNEhA6Rv69
	 M49KXaQgIwAxA==
Date: Tue, 15 Dec 2026 15:54:22 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	linux-rdma@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] RDMA/bnxt_re: clear sq->swq pointer on error in
 bnxt_re_setup_qp_swqs()
Message-ID: <20261215135422.GC32164@unreal>
References: <20261205145220.1712012-1-0xbeac@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205145220.1712012-1-0xbeac@gmail.com>

On Sat, Dec 05, 2026 at 10:52:20PM +0800, Yuansheng Yang wrote:
> In bnxt_re_setup_qp_swqs(), which only runs for kernel QPs
> (!qplqp->is_user; user QPs return early at the top of the function), if
> rq->swq allocation fails when !qplqp->srq after sq->swq has already been
> allocated, the error path frees sq->swq via kfree(sq->swq) without
> resetting sq->swq to NULL.
> 
> Both callers, bnxt_qplib_create_qp1() and bnxt_qplib_create_qp(), destroy
> the firmware QP and propagate the error back to bnxt_re_create_qp(),
> whose free_hwq unwind label calls bnxt_qplib_free_qp_res(). Because
> qp->sq.swq is still non-NULL, bnxt_qplib_free_qp_res() calls
> kfree(qp->sq.swq) a second time on the already-freed buffer:
> 
>   BUG: KASAN: double-free in bnxt_qplib_free_qp_res
>   Call Trace:
>    kfree
>    bnxt_qplib_free_qp_res
>    bnxt_re_create_qp
> 
> Clear sq->swq to NULL after freeing it in bnxt_re_setup_qp_swqs() so
> subsequent cleanup via bnxt_qplib_free_qp_res() is safe.
> 
> Fixes: 13f9a813eee5 ("RDMA/bnxt_re: Refactor bnxt_qplib_create_qp() function")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Compiled drivers/infiniband/hw/bnxt_re/qplib_fp.o with W=1 on x86_64
> (0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU
> guest via bnxt_qplib_create_qp() failing on rq->swq allocation followed
> by bnxt_qplib_free_qp_res(): before this fix, KASAN reports a
> double-free in bnxt_qplib_free_qp_res(); after this fix, 10/10
> iterations unwind cleanly with qp->sq.swq == NULL and 0 KASAN, BUG, or
> WARNING diagnostics.

I have no idea what you tested without hardware. Please add full kernel
panic stack and resend.

Thanks
