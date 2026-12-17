Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507717;
	b=r+W2ivxRc8nroTbejwM1dKjAUSdmQa8ksvX+Zd9qwBsh+b+Iv/T8LDK9U0pbChR+SHGo
	 6pyFQ+yRiyj2cXwy6+Xw3IczRUNiKlgNsbqBlG1QziJqXXBQ3S4GtnI3l5oNilTqEKreD
	 ryWNHqBBxBT1oXwu9tuLK2kQSA1R2Ad+N0STJI2Rw6ivfpskhIlUNck2xY9ZeNDTPZvkF
	 H0GlMrTFYSRYo3Q2d9CYusO3ZhjpxZiHEy8ggUvgDdtUitEif3wn/7UYb8BiRSPSHwXOU
	 TWs99SYK9kbvT7MiK7Hua+KUTjsiYtOJ//ZOb/twdeAO4S3eJxBxvGVccAIogTxXDFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507717;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-TUID;
	bh=YQKbVE5Niiu2VWN5cxbZUn32WCXiBiCPal/5uzHnvdc=;
	b=uzM3dQbwrJhPLf89y0EIpgyL5HIj9qsex4B0w8BYKGJW7UnwDFBRu5gwxtj96s6G6t4t
	 oldWYdHfn2P9+FJ7FDbnqHMHoqo7ocyGQF8vU4WtB5/nVDJgCTyX9TLkeIdK5wdCm0A1M
	 mgyPmGtPCBTdSBJZLp7pvxvraE/BxCfvvnMkbvzQg7Xqb3Kqi2rUMP1zpr8SXrlhLLagG
	 JgY9/3Ip+azV7lXPmKjU1nXQ5DTBSlxyiWNfN7K+ev9v5leGSbLnn0ZDV4AL9TuKYT6lH
	 K6Vs0ShbQOCi/C/ZaYKdl307cTEcxitdUL1ytQSxDLZwb0Ixbigij77Sk0pevAZjMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxGXOZIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAA4606A31D;
	Thu, 17 Dec 2026 11:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxGXOZIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75F31F01565;
	Thu, 17 Dec 2026 11:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507717;
	bh=YQKbVE5Niiu2VWN5cxbZUn32WCXiBiCPal/5uzHnvdc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bxGXOZIc57iLT3Z5cfR1LaLZ341Sx5+0LWS7TYTqO6NkGeyRXz5SFYAL3KGXAF125
	 V53AlooizZAuReEZ20C7qA/tdx3hdnD7FXyH1Rr97xpoYSMm8oClmuQOd88pEBklXy
	 3Y5vWcyrQI+l99REbDIWcPBUCvepALTMHP48DdbeJJxM9r6teLxwNacNBCtMjMow+f
	 eMSJR+I5jRaElLmhfgVmkWyvkovWdOVxPdQjgzEfksTDCiX47OCRag/dMxUlB6aYn9
	 p39XfZZOtfANUBsLbVV+4uu7c5jfJpf5QxmhVof6Xtl3rHhGIcM+pfWCOJL1/why2B
	 /wwF+oNgF5T7Q==
Date: Thu, 17 Dec 2026 11:41:52 +0000
From: Lee Jones <lee@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Eddie Wai <eddie.wai@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Chandramohan Akula <chandramohan.akula@broadcom.com>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/10] RDMA/bnxt_re: Clear en_info->rdev on
 bnxt_re_dev_init() failure
Message-ID: <1796910395.2.rdma-draft-02@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-3-lee@kernel.org>
 <20261209175517.GB1817689@nvidia.com>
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
In-Reply-To: <20261209175517.GB1817689@nvidia.com>
X-TUID: P7k5JUxFMvYK

On Wed, 09 Dec 2026, Jason Gunthorpe wrote:

> If you keep following this you'll see:
>
> 	rc = bnxt_re_add_device(adev, BNXT_RE_COMPLETE_INIT);
> 	if (rc)
> 		kfree(en_info);
>
> And zeroing memory before freeing it is not something we do in the
> kernel. If something is touching en_info->rdev after en_info is freed,
> the issue is not the rdev pointer not being NULL.

Fair enough on the probe() path.

Also agree that the commit log was too vague.

What I should have pointed at is the other caller, bnxt_re_resume():

	bnxt_re_add_device(adev, BNXT_RE_POST_RECOVERY_INIT);
	rdev = en_info->rdev;
	ibdev_info(&rdev->ibdev, "Device resume completed");

There en_info stays alive and the return value isn't checked at all, so
if bnxt_re_dev_init() fails during recovery resume, en_info->rdev is
left dangling and immediately dereferenced on the next line (and again
on remove/shutdown).

Obviously just clearing en_info->rdev without also checking the return
value in bnxt_re_resume() would only turn that UAF into a NULL deref, so
v1 was incomplete either way.  Again, I'd be happy to send a proper v2
covering both if you think it's worth fixing.

-- 
Lee Jones
