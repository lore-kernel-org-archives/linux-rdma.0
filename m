Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505354;
	b=AS5UFY4DZP9r73WNx/NU8pf+p6Aa8A965YgxAKeJm83d0h4oyFiIVDnFfPaHf+hUTN5k
	 FRxfcdBM1TVM3QtRn690E+6XqWfnTIvjhG5HeyhbNU3IGOMdvv1r4n5J3kHqzaSyazJM+
	 DL3DdhT9Te2ckU0liJK++5LIzKw07/g84nnGpLwJEUSMoxskeyyiLxmdch/6QnxdMeTdC
	 pOjK4APM5f24yeh3Q+HuJ7JkHXlfUkSOt6mpKfAv88b7RI+/v55NJN94BmQRGvV+ieijY
	 O8joHGEgyOw/L1IpmP3ivBr0quEf2jurkSh2ZiHncuw3jA2xpbiGqXszL5RjowT/i+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505354;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-TUID;
	bh=3XphLDo1KFlUvNjKmNccrkS+TDD0vFVUuCnEMT2QNIo=;
	b=wh+qrUzvSjYJAULlta/yZ5WoL3zgVW3NZXlFPNo2Swl9XClyaFG0RekEOsCji96uv0Hy
	 e9kQ8RLteUutJssoQpKlyNREyv7lWeKUK7hHKvsV7ezzc5yR3D8gwbhSBJGU1yXFy9f8h
	 9QwfDur0f3IGFmb3d1tZkToveQF/8wSfMY1Z1wmRiCiHsuYZNeAUuPt0YYcYU17eTxOBz
	 qbL364lnoi4e6fWLCS6l7fpTmehu4a+8ja+xCyJm/m1llMxyHU7cQExS3NsAkWHIRoGBe
	 iQSMsQtbjRO3jwIssWiIrsP/e02NUSGsZA7GutsJLsnCqPECG1rmqVg5pN0TiatfN2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyBz4u1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B951606A31D;
	Thu, 17 Dec 2026 11:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyBz4u1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D921F00936;
	Thu, 17 Dec 2026 11:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505353;
	bh=3XphLDo1KFlUvNjKmNccrkS+TDD0vFVUuCnEMT2QNIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YyBz4u1LuQjJlcZbCGBnMWJ389KqGnKG8Wf2dTC5tfs95+Wavg0L6LGb35I6F40x1
	 sdePjyFvlRc7lmHmYpZv5cVFpAyHxDmtNvGG8eynoGJxr28cPC50XphZlXi2bWmOFY
	 7DPSxJZift3NWPCZ6VYXt8m301mUenf12roC96qFoXRjHvCwY7ugo3i1Faj8aItdt7
	 5k7rSW0WyD0lDJ3iCMmGojd5u78P9YJCMZi7eLspEt6mTuxRhH+56F4iNw/MOIfdJT
	 PiU5Yc0j47u0kmZuiW2Tqf5QNJC1nFX9ZO73Jf4PKbRU7Z5uRClJMSR1Vl4zPS9EqK
	 Di79lbKcc9Tow==
Date: Thu, 17 Dec 2026 11:02:29 +0000
From: Lee Jones <lee@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/10] RDMA/bnxt_re: Validate SGE count in
 bnxt_re_post_srq_recv()
Message-ID: <1796910395.1.rdma-draft-01@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-2-lee@kernel.org>
 <20261209174418.GA1817689@nvidia.com>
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
In-Reply-To: <20261209174418.GA1817689@nvidia.com>
X-TUID: 92lgj2cYpCkL

On Wed, 09 Dec 2026, Jason Gunthorpe wrote:

> This is an in-kernel API we don't validate in kernel users are using
> it correctly on a fast path like this. If we did mis-using a kapi
> should be flagged with a WARN_ON assertion to cover the function call
> invarient.
>
> If there is a real issue here it is outside this function...

Isn't this reachable directly from userspace via uverbs?

bnxt_re sets:

  .post_srq_recv = bnxt_re_post_srq_recv

... which exposes:

  IB_USER_VERBS_CMD_POST_SRQ_RECV -> ib_uverbs_post_srq_recv()

Looking at ib_uverbs_unmarshall_recv(), it never validates
user_wr->num_sge against the SRQ's max_sge before handing it straight to
the driver.  bnxt_re_post_srq_recv() then copies wr->num_sge entries onto
the stack in wqe.sg_list via bnxt_re_build_sgl().

Other drivers (mlx5_ib_post_srq_recv(), qedr_post_srq_recv(),
hns_roce_v2_post_srq_recv() and bnxt_re's own bnxt_re_post_recv()) all
check wr->num_sge > max_sge in the driver for this reason.

Fair point on keeping the fast path clean though.  I'd be happy to
respin with unlikely() and drop the ibdev_err() (matching mlx5) if you
agree this belongs here rather than in uverbs core.

-- 
Lee Jones
