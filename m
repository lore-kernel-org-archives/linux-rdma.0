Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575310;
	b=lU0RtFMn6Z9zqwr/GLGqa+pjeNCj4fkRg/JZ++vkzdfY54slteqB3hLKqFB3zbaVrPn5
	 pObEd+ycPiMQPWdDVlHHFQucBN9dAKJyFnEpxABvcnDdGdGO8pThL950Wovyd8fzaiZ4N
	 6wsSLnCxeKvEWTAvumkbXT4xBaQUacTGMeqkdmYBIXiZpB/jmxWC93cj+PPiX47k/65+6
	 fMEn6HSvsv+yg2EUJc8x8Yf4fqO/QsxAnR6cpkI54KeN2l3EEkmAECBACCrjf+Zn+adC1
	 AamoMhE+HN/M6pJ5wyP0RcIYQ1SF04Lj4rSxpQlBfwPME87BVIqzDYN9V6lFdcPJ19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575310;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wIwP6DkhTCXqhuTkL/BGjMfUzbqaAzvG7WXs5RdXkjI=;
	b=3q8gl/MEC9ke3aCiZr0TepMOMrTV3yWyHtCc/thXGPEKJBsBGs65nRd1/y8gtm0F3vMb
	 5v1yhxXrMMCR7vuJ5BCv+xXvtoAotx4/8AWIteptZttH8Zx/aM/pB3Y3lSa9HN5B2n66z
	 hgis8eWDCsElzux/0tt2oHJMf0Z0obf/ADC5h02HnKY9hyppYONEnCUiRUuEk59km9pxZ
	 SqMN+DfAxlW2JCjx8ZsZi2A8IOB3Zfqul8bkA8y8FgIFjEWefWumzaH5bB8WXOcfLqb+r
	 7pYTiDryZAuh3mzXcKarLpDahKmpxJM5N9oMnTg7a+BDe4ZynT2k7ZlqacZhHFlN3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s1u39sBc;
	arc=none smtp.remote-ip=95.215.58.79
Received: from out-79.mta1.migadu.com (out-79.mta1.migadu.com [95.215.58.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FBB606A335
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 20:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FBB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s1u39sBc
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=opAJHyDBlDdhuAnrxZ8J8Gx3H+Jgze+KGsnl2PMuAO0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798575307; v=1; x=1799180107;
 b=s1u39sBcYeEauy1Qx9bf/Dn6mCePDVUYpKA/1hT3nySJ9WJv4SweSCV9iBngfmYab/vnXT6P
 UdjIWCFFm9YTBVG5BusTunezgrxi7N2zlqjzYh7r5GGXn6c5H+ZzBghjAs32wrzY12TBsBGKCbg
 +WZS+kXFIx8gRGbbDnkRf2iE=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 93f790dace619737;
	Tue, 29 Dec 2026 20:15:06 +0000
X-Mizu-Trace-ID: 93f790dace619737
X-Migadu-Flow: FLOW_OUT
Message-ID: <b0eb06bf-004b-4781-af1f-e36a1b43d55a@linux.dev>
Date: Tue, 29 Dec 2026 12:15:02 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-next] RDMA/rxe: do not bind a type 2 MW to a QP that
 is being destroyed
To: smorag@akamai.com, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Youngsung Ahn <ays511.kr@gmail.com>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 Arad Cohen <arcohen@akamai.com>
References: <20261229-p-03-v1-1-836f5e84cfce@akamai.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261229-p-03-v1-1-836f5e84cfce@akamai.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/29 4:52, Shahak Morag via B4 Relay 写道:
> From: Shahak Morag <smorag@akamai.com>
> 
> Commit 9e61a2ac6590 ("RDMA/rxe: refuse to destroy a QP with type 2 MWs
> still bound") made rxe_destroy_qp() fail with -EBUSY while
> qp->mw_bind_num is not zero, because each bound type 2 MW holds a
> reference on the QP and points to it.
> 
> The bind itself runs later in the send task, which destroy does not
> stop. A type 2 bind that was posted before the destroy can therefore
> run after rxe_qp_chk_destroy() has seen a zero count. It takes a new
> QP reference, __rxe_cleanup() times out waiting for it and the QP is
> freed anyway, with mw->qp still pointing to it. Invalidating or
> deallocating the MW later uses the freed QP.
> 
> Make the check and the bind exclusive: rxe_qp_chk_destroy() sets
> mw_bind_num from 0 to -1 with atomic_cmpxchg(), and rxe_bind_mw() only
> binds a type 2 MW if atomic_inc_unless_negative() succeeds, otherwise
> the bind fails like any other invalid bind. A failed destroy does not
> change the count, so the QP stays usable.
> 
> Stopping the send task in destroy was not used instead: response
> packets queued for the QP hold a QP reference and are only consumed by
> that task, so destroy could then wait for its own timeout.
> 
> Found with an AI-assisted code review (Claude Code).
> 
> Tested on a KASAN kernel in QEMU with a reproducer that queues many
> binds ending with a type 2 bind, rings the doorbell and destroys the
> QP at once: before this patch the destroy hit the 50 s timeout WARN in
> __rxe_cleanup() and deallocating the MW then caused a KASAN
> slab-use-after-free in rxe_mw_cleanup(); with it the destroy returned
> within seconds, without the WARN, and there was no KASAN report in 4
> runs (127 rounds); destroying a QP with a bound type 2 MW still fails
> with -EBUSY and the QP stays usable: it binds another type 2 MW,
> invalidating or deallocating the MWs works, and then the destroy
> succeeds.

Thanks a lot. In the commit log, you mentioned that a reproducer can 
trigger this issue. Would you be able to share it with us? If there are 
any privacy concerns, feel free to share it with me offline.

Thanks,
Yanjun.Zhu
> 
> Fixes: 9e61a2ac6590 ("RDMA/rxe: refuse to destroy a QP with type 2 MWs still bound")
> Co-developed-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Shahak Morag <smorag@akamai.com>
> ---
> Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
> reproduces without this patch and does not with it.
> A reproducer is available to the maintainers on request.
> ---
>   drivers/infiniband/sw/rxe/rxe_mw.c | 12 +++++++++++-
>   drivers/infiniband/sw/rxe/rxe_qp.c |  5 ++++-
>   2 files changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/infiniband/sw/rxe/rxe_mw.c b/drivers/infiniband/sw/rxe/rxe_mw.c
> index 82a20a96a351..151cd44a251f 100644
> --- a/drivers/infiniband/sw/rxe/rxe_mw.c
> +++ b/drivers/infiniband/sw/rxe/rxe_mw.c
> @@ -160,8 +160,8 @@ static void rxe_do_bind_mw(struct rxe_qp *qp, struct rxe_send_wqe *wqe,
>   	}
>   
>   	if (mw->ibmw.type == IB_MW_TYPE_2) {
> +		/* qp->mw_bind_num was raised by rxe_bind_mw() */
>   		rxe_get(qp);
> -		atomic_inc(&qp->mw_bind_num);
>   		mw->qp = qp;
>   	}
>   }
> @@ -214,6 +214,16 @@ int rxe_bind_mw(struct rxe_qp *qp, struct rxe_send_wqe *wqe)
>   	if (ret)
>   		goto err_unlock;
>   
> +	/* A negative count means that the QP is being destroyed, see
> +	 * rxe_qp_chk_destroy(). Do not bind a type 2 MW to it then.
> +	 */
> +	if (mw->ibmw.type == IB_MW_TYPE_2 &&
> +	    unlikely(!atomic_inc_unless_negative(&qp->mw_bind_num))) {
> +		rxe_dbg_mw(mw, "attempt to bind a type 2 MW to a QP being destroyed\n");
> +		ret = -EINVAL;
> +		goto err_unlock;
> +	}
> +
>   	rxe_do_bind_mw(qp, wqe, mw, mr, access);
>   err_unlock:
>   	spin_unlock_bh(&mw->lock);
> diff --git a/drivers/infiniband/sw/rxe/rxe_qp.c b/drivers/infiniband/sw/rxe/rxe_qp.c
> index 7c095fe3b73c..256549fde06e 100644
> --- a/drivers/infiniband/sw/rxe/rxe_qp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_qp.c
> @@ -865,8 +865,11 @@ int rxe_qp_chk_destroy(struct rxe_qp *qp)
>   	 * bound type 2 memory windows will fail immediately.  Otherwise the
>   	 * QP is freed with those references outstanding and the windows are
>   	 * left pointing at freed memory (use-after-free).
> +	 *
> +	 * The send task can still bind a type 2 MW after this check, so
> +	 * make the count negative to make rxe_bind_mw() refuse that.
>   	 */
> -	if (atomic_read(&qp->mw_bind_num)) {
> +	if (atomic_cmpxchg(&qp->mw_bind_num, 0, -1)) {
>   		rxe_dbg_qp(qp, "Attempt to destroy while type 2 MWs are bound\n");
>   		return -EBUSY;
>   	}
> 
> ---
> base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
> change-id: 20261228-p-03-6b3cfc6297a4
> 
> Best regards,
> --
> Shahak Morag <smorag@akamai.com>
> 
> 

