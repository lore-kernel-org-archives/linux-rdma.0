Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717091;
	b=RWKoYYYcKZ3gYOZtOWu6jdQ16hFbz819dgLxcbaiSoOJrpa3WSpfFG9wvMJ5Alwv2GJW
	 ux2vRL85FxUN4lqNOFtgYUNznO7OtQd6Ap7fe5bSPUNqvw5+4g0E/qVT2e8rq+xi9Ty1K
	 MVs75loku95BTWRql3SayAuDeqoWByH1sUgstFhb4wne4bctWxK46GKfGAd8/AMjAP6ez
	 knBBPtDB0yF5qayXo2SvW3TlqJsRbze/guxiXNi+4Gmpvm+EHVJbORWiKIJ9P0dIY21PS
	 SQC8c2pUvv/pmfIM6oZl4OR7l062B1g+2w/VVkBggqj2ppWhFwjnDMbmyb9MmxVgUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717091;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=e3mA1B2weIOfGaMZ81qH1HrFaroKrBFdj8j8jtRUVMY=;
	b=ApY9ZLW2KhVlsfxfAG8by4nOc7AMp7YYUHcLveuF94RXfnreFTDHRm0zbSBJ6TwkPD/9
	 +Tw7RUib2k+a4UrCe3c5CgH2jzEC8n6v4stRXABTeqJlWgfhrQTasL+ffp7C7b42mIRvX
	 HNHjPS3yJxYYn3KNuObor9WTiCNAJn3yV3RcD31D2iAdacB4JgmMbvAMm8JvG4qm92OsW
	 QEmboDAucndCaA9EUEFt+PmHwoObkviUvipVMcTkgcdLjecBqGMidzQvqrODGDTNj0CDG
	 mxJhUT/dBh2ot3reyYlVXp30OM3TUh5KdGAuN0RWSWv52oz0ZRZJblU1kN7mA/M+w+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3G7qpZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8DD606A32D;
	Tue,  8 Dec 2026 08:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3G7qpZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA3B1F0092B;
	Tue,  8 Dec 2026 08:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717090;
	bh=e3mA1B2weIOfGaMZ81qH1HrFaroKrBFdj8j8jtRUVMY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C3G7qpZUL+EKfsbnuLtVy6cR2NWuA6Ib22HozCSsfjaPGDfQs8pzTFn3s2f+Jg/BW
	 jtqBJKjY1SJ7LNLiyRe0nIiKYqx9U2cSrt2EFYvVDFv79ExrA10Z2KI9SIZUwTsRPG
	 SZgXqGv8Yb4W+KiuasQRhZY0vdFw5AFGqPnNcJNQmIogFxSh4Iy/drFWCDPuURG2uH
	 +V5883Lk4Fo8Uw6PQE9UzHSNqN2rWSbsMmf+4MFsrXfOE7g5RwSFwsRj9xW/aw+FwY
	 9hmiu5X94l+6LQWwOyvX1s/jAxaofOgN0M4pIIVIomnhJcdiKEwTxYlwOlTRWfeIAP
	 zfdULKYwoQk2w==
Date: Tue, 8 Dec 2026 08:04:45 +0000
From: Lee Jones <lee@kernel.org>
To: Selvin Xavier <selvin.xavier@broadcom.com>
Cc: Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 01/10] RDMA/bnxt_re: Validate SGE count in
 bnxt_re_post_srq_recv()
Message-ID: <20261208080445.GJ12361@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-2-lee@kernel.org>
 <CA+sbYW3q49U0_RZp_MM4bK3qweYkjHAiy-4o-iO4Zd2zus_qXQ@mail.gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+sbYW3q49U0_RZp_MM4bK3qweYkjHAiy-4o-iO4Zd2zus_qXQ@mail.gmail.com>

On Mon, 07 Dec 2026, Selvin Xavier wrote:

> On Mon, Dec 7, 2026 at 5:22 PM Lee Jones <lee@kernel.org> wrote:
> >
> > bnxt_re_post_srq_recv() copies wr->num_sge entries into the fixed-size
> > stack array wqe.sg_list without validating wr->num_sge against
> > srq->qplib_srq.max_sge.  Posting an SRQ receive work request with more
> > SGEs than supported overflows the kernel stack.
> >
> > Reject negative or oversized wr->num_sge values with -EINVAL and set
> > *bad_wr before calling bnxt_re_build_sgl(), matching bnxt_re_post_recv().
> >
> > Fixes: 37cb11acf1f7 ("RDMA/bnxt_re: Add SRQ support for Broadcom adapters")
> > Closes: https://sashiko.dev/#/bug/linux-226287cf-d29a-408d-acc1-de866781e4c7
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >  drivers/infiniband/hw/bnxt_re/ib_verbs.c | 7 +++++++
> >  1 file changed, 7 insertions(+)
> >
> > diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> > index 92d8995b5895..2237d6d37280 100644
> > --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> > +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> > @@ -2394,6 +2394,13 @@ int bnxt_re_post_srq_recv(struct ib_srq *ib_srq, const struct ib_recv_wr *wr,
> >                 /* Transcribe each ib_recv_wr to qplib_swqe */
> >                 wqe.flags = 0;
> >                 wqe.num_sge = wr->num_sge;
> > +               if (wr->num_sge < 0 || wr->num_sge > srq->qplib_srq.max_sge) {
> > +                       ibdev_err(&srq->rdev->ibdev,
> > +                                 "Limit exceeded for SRQ Receive SGEs");
> > +                       rc = -EINVAL;
> > +                       *bad_wr = wr;
> > +                       break;
> > +               }
> Similar changes were done in 7.4 cycle (commit 1894ed9a664d). Only the
> wr->num_sge < 0 is missing in the commit. Can you update?

Sure.  Bear with me.

-- 
Lee Jones
